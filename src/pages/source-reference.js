import { escHtml, htmlResponse, pageShell } from '../shell.js';

const firstPublication = '2026-12-07T00:00:00';
const table = 'hdq_source_references_v1';
const registry = {
  'news.ontario.ca': [/^\/(?:en\/release|fr\/communique)\/\d+\//, 'Government of Ontario'],
  'www.ontario.ca': [/^\/laws\/(?:statute|regulation)\//, 'King’s Printer for Ontario'],
  'iaac-aeic.gc.ca': [/^\/050\/evaluations\/(?:proj|document)\/\d+\/?$/, 'Impact Assessment Agency of Canada'],
  'www.iaac-aeic.gc.ca': [/^\/050\/evaluations\/(?:proj|document)\/\d+\/?$/, 'Impact Assessment Agency of Canada'],
  'laws-lois.justice.gc.ca': [/^\/(?:eng|fra)\/(?:acts|lois|regulations|reglements)\//i, 'Department of Justice Canada'],
  'www.bankofcanada.ca': [/^\/\d{4}\/\d{2}\//, 'Bank of Canada'],
  'www.banqueducanada.ca': [/^\/\d{4}\/\d{2}\//, 'Banque du Canada'],
  'www.osfi-bsif.gc.ca': [/^\/(?:en|fr)\/(?:guidance|orientations|news|nouvelles)\//, 'Office of the Superintendent of Financial Institutions'],
  'www150.statcan.gc.ca': [/^\/n1\/(?:daily-quotidien|pub)\//, 'Statistics Canada'],
  'www.canada.ca': [/^\/(?:en|fr)\/[^/]+\/(?:news|nouvelles)\//, 'Government of Canada'],
  'troilusmining.com': [/^\/_resources\/financials\/[^/]+\.pdf$/i, 'Troilus Mining Corporation'],
  'www.troilusmining.com': [/^\/_resources\/financials\/[^/]+\.pdf$/i, 'Troilus Mining Corporation'],
  'www.finnvera.fi': [/^\/eng\/export-and-internationalisation\/.*\/category-a-/, 'Finnvera'],
};
const idPattern = /^[a-f0-9]{32}$/;
const schema = `CREATE TABLE IF NOT EXISTS ${table} (
  id TEXT PRIMARY KEY, original_url TEXT NOT NULL, publisher TEXT NOT NULL,
  citation_label TEXT NOT NULL, recorded_at TEXT NOT NULL
)`;

function originalUrl(href) {
  if (!href?.startsWith('https://') || href.length > 1600) return null;
  const url = URL.parse(href);
  if (!url || url.username || url.password || url.port) return null;
  return url;
}

function documentaryUrl(href) {
  const url = originalUrl(href);
  if (!url) return null;
  const rule = Object.hasOwn(registry, url.hostname) && registry[url.hostname];
  if (!rule || !rule[0].test(url.pathname)) return null;
  if (url.search && !/^\?culture=(en-CA|fr-CA)$/.test(url.search)) return null;
  if (url.hash && !/^#[a-z0-9_.=-]{1,96}$/i.test(url.hash)) return null;
  return { url: url.href, publisher: rule[1] };
}

function database(env) {
  const db = env.DB_EN || env.DB;
  return db.withSession ? db.withSession('first-primary') : db;
}

async function sourceId(url) {
  const bytes = new TextEncoder().encode(url);
  const hash = await crypto.subtle.digest('SHA-256', bytes);
  return [...new Uint8Array(hash).slice(0, 16)].map(byte => byte.toString(16).padStart(2, '0')).join('');
}

function getById(db, id) {
  return db.prepare(`SELECT id, original_url, publisher, citation_label, recorded_at
    FROM ${table} WHERE id = ?`).bind(id).first();
}

async function persist(db, references) {
  const placeholders = references.map(() => '?').join(',');
  const query = () => db.prepare(`SELECT id, original_url FROM ${table}
    WHERE id IN (${placeholders})`).bind(...references.map(ref => ref.id)).all();
  let existing;
  try {
    existing = await query();
  } catch (error) {
    if (!String(error).includes('no such table')) throw error;
    await db.prepare(schema).run();
    existing = await query();
  }
  const known = new Map(existing.results.map(row => [row.id, row.original_url]));
  const pending = references.filter(ref => !known.has(ref.id));
  if (pending.length) {
    const recorded = new Date().toISOString();
    await db.batch(pending.map(ref => db.prepare(`INSERT OR IGNORE INTO ${table}
      (id, original_url, publisher, citation_label, recorded_at) VALUES (?, ?, ?, ?, ?)`)
      .bind(ref.id, ref.url, ref.publisher, ref.label, recorded)));
    for (const row of (await query()).results) known.set(row.id, row.original_url);
  }
  return known;
}

async function citations(body) {
  const refs = new Map();
  let current;
  await new HTMLRewriter().on('a[href]', {
    element(el) {
      const document = documentaryUrl(el.getAttribute('href'));
      if (!document || refs.size >= 24 || refs.has(document.url)) return;
      const ref = { ...document, label: '' };
      refs.set(document.url, ref);
      current = ref;
      el.onEndTag(() => { current = undefined; });
    },
    text(chunk) {
      if (current && current.label.length < 240) current.label += chunk.text.slice(0, 240 - current.label.length);
    },
  }).transform(htmlResponse(body)).text();
  return Promise.all([...refs.values()].map(async ref => ({
    ...ref, id: await sourceId(ref.url), label: ref.label.replace(/\s+/g, ' ').trim(),
  })));
}

export async function sourceLinkedBody(article, env) {
  const body = article.body_html || '';
  if (!body || !/^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}$/.test(article.published_at)
      || article.published_at < firstPublication) return body;
  const now = new Intl.DateTimeFormat('sv-SE', {
    timeZone: 'America/Toronto', dateStyle: 'short', timeStyle: 'medium',
    hourCycle: 'h23',
  }).format(new Date()).replace(' ', 'T');
  if (article.published_at > now) return body;

  try {
    const references = await citations(body);
    if (!references.length) return body;
    const known = await persist(database(env), references);
    const links = new Map(references.filter(ref => known.get(ref.id) === ref.url)
      .map(ref => [ref.url, `${env.LANG === 'fr' ? '/fr' : ''}/sources/${ref.id}`]));
    return await new HTMLRewriter().on('a[href]', {
      element(el) {
        const doc = documentaryUrl(el.getAttribute('href'));
        const reference = doc && links.get(doc.url);
        if (reference) el.setAttribute('href', reference);
      },
    }).transform(htmlResponse(body)).text();
  } catch (error) {
    console.warn('HDQ source references unavailable', String(error).slice(0, 160));
    return body;
  }
}

export async function sourceReferencePage(env, id, lang) {
  const fr = lang === 'fr';
  const missing = fr ? 'Référence introuvable.' : 'Source reference not found.';
  if (!idPattern.test(id)) return new Response(missing, { status: 404 });
  let row;
  try {
    row = await getById(database(env), id);
  } catch (error) {
    if (String(error).includes('no such table')) return new Response(missing, { status: 404 });
    return new Response(fr ? 'Référence temporairement indisponible.' : 'Source reference temporarily unavailable.', {
      status: 503, headers: { 'Retry-After': '60' },
    });
  }
  if (!row || !originalUrl(row.original_url)) return new Response(missing, { status: 404 });

  const original = new URL(row.original_url);
  const fragment = original.hash.slice(1);
  const locator = /^page=\d+$/.test(fragment) ? fragment.slice(5) : fragment;
  const heading = fr ? 'Référence documentaire' : 'Source reference';
  const counterpart = (fr ? '' : '/fr') + '/sources/' + id;
  const body = `<main class="source-reference">
    <p class="source-kicker">${heading}</p>
    <h1>${escHtml(row.citation_label || row.publisher)}</h1>
    <dl>
      <dt>${fr ? 'Éditeur original' : 'Original publisher'}</dt><dd>${escHtml(row.publisher)}</dd>
      <dt>${fr ? 'Référence créée le' : 'Reference created'}</dt><dd><time datetime="${escHtml(row.recorded_at)}">${escHtml(row.recorded_at.slice(0, 10))}</time></dd>
      ${locator ? `<dt>${fr ? 'Page ou section citée' : 'Cited page or section'}</dt><dd>${escHtml(locator)}</dd>` : ''}
    </dl>
    <p>${fr ? 'Aucune copie distribuable n’est accessible ici.' : 'No distributable copy is available here.'}</p>
    <a class="source-original" href="${escHtml(row.original_url)}" rel="noreferrer">${fr ? 'Consulter la source originale' : 'Open the original source'}</a>
  </main>`;
  return htmlResponse(pageShell(body, {
    title: `${heading} | HDQ`, lang, toggleHref: counterpart,
    canonical: 'https://hdq.ca' + (fr ? '/fr' : '') + '/sources/' + id,
    robots: 'noindex, follow',
    extraStyle: `.source-reference{max-width:760px;margin:0 auto;padding:clamp(32px,7vw,90px) 24px}
      .source-reference h1{font-size:clamp(1.8rem,5vw,3.1rem);line-height:1.1;margin:8px 0 24px;overflow-wrap:anywhere}
      .source-kicker,.source-reference dt{font-weight:700;color:var(--navy-700)}
      .source-reference dd{margin:0 0 12px;overflow-wrap:anywhere}
      .source-original{display:inline-block;margin-top:14px;text-decoration:underline;color:var(--navy-700)}`,
  }));
}
