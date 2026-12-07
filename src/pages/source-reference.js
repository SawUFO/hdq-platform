import { escHtml, htmlResponse, pageShell } from '../shell.js';
import { citationCard, documentaryActions, sourceDetails } from './documentary-citation.js';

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
  if (!/^https?:\/\//.test(href || '') || href.length > 1800 || /[\u0000-\u0020\u007f]/.test(href)) return null;
  const url = URL.parse(href);
  if (!url || url.username || url.password || url.port) return null;
  return url;
}

function documentaryUrl(href) {
  const url = originalUrl(href);
  if (!url || url.protocol !== 'https:') return null;
  const rule = Object.hasOwn(registry, url.hostname) && registry[url.hostname];
  if (!rule || !rule[0].test(url.pathname)) return null;
  if (url.search && !/^\?culture=(en-CA|fr-CA)$/.test(url.search)) return null;
  if (url.hash && !/^#[a-z0-9_.=-]{1,96}$/i.test(url.hash)) return null;
  return { url: url.href, publisher: rule[1] };
}

function database(env, fr = false) {
  const db = (fr && env.DB_FR) || env.DB_EN || env.DB;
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

// Bibliographic registration is limited to links already published by HDQ.
// This path stores metadata only and never requests the linked document.
function bibliographicUrl(href) {
  const url = originalUrl(href);
  if (!url || !/^[a-z0-9.-]+[.][a-z]{2,}$/i.test(url.hostname)
      || /(?:^|[.])(?:hdq[.]ca|hdqca[.]com)$/i.test(url.hostname)) return null;
  return { url: url.href, publisher: documentaryUrl(href)?.publisher || '' };
}

function listedSources(text) {
  return (text || '').split(/\r?\n|\s+\|\s+(?=[^\n|]+https?:\/\/)/).map(line => {
    const match = line.match(/^(?:(.*?)\s*(?:\|\s*|\s+))?(https?:\/\/\S+)\s*$/);
    const ref = match && bibliographicUrl(match[2]);
    return { line, ref, label: match?.[1]?.trim() || '', href: match?.[2] };
  });
}

async function citations(body, identify, listed) {
  const refs = new Map();
  const remember = ref => {
    if (!refs.has(ref.url)) refs.set(ref.url, ref);
  };
  for (const { ref, label } of listed) if (ref) remember({ ...ref, label });
  let current;
  await new HTMLRewriter().on('a[href]', {
    element(el) {
      const document = identify(el.getAttribute('href'));
      if (!document || refs.has(document.url)) return;
      current = { ...document, label: '' };
      remember(current);
      el.onEndTag(() => { current = undefined; });
    },
    text(chunk) {
      if (current && current.label.length < 240) current.label += chunk.text.slice(0, 240 - current.label.length);
    },
  }).transform(htmlResponse(body)).text();
  return Promise.all([...refs.values()].map(async ref => ({
    ...ref, id: await sourceId(ref.url), label: ref.label.replace(/\s+/g, ' ').trim().slice(0, 240),
  })));
}

export async function sourceLinkedArticle(article, env, interactive = false) {
  const body = article.body_html || '';
  const fallback = { body, sources: escHtml(article.sources_text || '') };
  const opening = interactive ? article.brief_html || '' : '';
  const advantage = interactive ? article.respond_html || '' : '';
  if (!body || !/^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}$/.test(article.published_at)
      || article.published_at < firstPublication) return fallback;
  const now = new Intl.DateTimeFormat('sv-SE', {
    timeZone: 'America/Toronto', dateStyle: 'short', timeStyle: 'medium',
    hourCycle: 'h23',
  }).format(new Date()).replace(' ', 'T');
  if (article.published_at > now) return fallback;

  try {
    const identify = interactive ? bibliographicUrl : documentaryUrl;
    const listed = interactive ? listedSources(article.sources_text) : [];
    const references = await citations([body, opening, advantage].join('\n'), identify, listed);
    if (!references.length) return fallback;
    const fr = env.LANG === 'fr';
    const db = database(env, interactive && fr);
    const links = new Map();
    for (let i = 0; i < references.length; i += 50) {
      const group = references.slice(i, i + 50);
      const known = await persist(db, group);
      for (const ref of group) {
        if (known.get(ref.id) === ref.url) {
          links.set(ref.url, { ...ref, path: `${fr ? '/fr' : ''}/sources/${ref.id}` });
        }
      }
    }
    const rewrite = html => new HTMLRewriter().on('a[href]', {
      element(el) {
        const doc = identify(el.getAttribute('href'));
        const reference = doc && links.get(doc.url);
        if (!reference) return;
        el.setAttribute('href', reference.path);
        if (interactive) {
          el.setAttribute('data-hdq-source', '');
          el.setAttribute('target', '_blank');
          el.setAttribute('rel', 'noopener');
          el.after(citationCard(reference, reference.path, fr), { html: true });
        }
      },
    }).transform(htmlResponse(html)).text();
    const sources = interactive ? listed.map(({ line, ref, href }) => {
      const link = ref && links.get(ref.url);
      if (!link) return escHtml(line);
      const index = line.lastIndexOf(href);
      return escHtml(line.slice(0, index)) + `<a href="${link.path}" target="_blank" rel="noopener">${escHtml(href)}</a>`
        + escHtml(line.slice(index + href.length));
    }).join('\n') : fallback.sources;
    const [rewrittenBody, rewrittenOpening, rewrittenAdvantage] = await Promise.all([
      rewrite(body),
      opening ? rewrite(opening) : opening,
      advantage ? rewrite(advantage) : advantage,
    ]);
    return { body: rewrittenBody, opening: rewrittenOpening, advantage: rewrittenAdvantage, sources };
  } catch (error) {
    console.warn('HDQ source references unavailable', String(error).slice(0, 160));
    return fallback;
  }
}

export async function sourceReferencePage(env, id, lang) {
  const fr = lang === 'fr';
  const missing = fr ? 'Référence introuvable.' : 'Source reference not found.';
  if (!idPattern.test(id)) return new Response(missing, { status: 404 });
  let row;
  try {
    for (const alternate of [fr, !fr]) {
      try {
        row = await getById(database(env, alternate), id);
      } catch (error) {
        if (!String(error).includes('no such table')) throw error;
      }
      if (row) break;
    }
  } catch (error) {
    return new Response(fr ? 'Référence temporairement indisponible.' : 'Source reference temporarily unavailable.', {
      status: 503, headers: { 'Retry-After': '60' },
    });
  }
  if (!row || !originalUrl(row.original_url)) return new Response(missing, { status: 404 });

  const info = sourceDetails(row.original_url, row.publisher, row.citation_label, fr);
  const heading = fr ? 'Référence documentaire' : 'Source reference';
  const counterpart = (fr ? '' : '/fr') + '/sources/' + id;
  const detail = (label, value) => value ? `<dt>${label}</dt><dd>${escHtml(value)}</dd>` : '';
  const body = `<main class="source-reference">
    <p class="source-kicker">${heading}</p>
    <h1>${escHtml(info.title || new URL(row.original_url).hostname)}</h1>
    <dl>
      ${detail(fr ? 'Éditeur original' : 'Original publisher', info.publisher)}
      ${detail(fr ? 'Date de publication' : 'Publication date', info.date)}
      ${detail(fr ? 'Repère dans le document' : 'Document locator', info.locator)}
      <dt>${fr ? 'Référence créée le' : 'Reference created'}</dt><dd><time datetime="${escHtml(row.recorded_at)}">${escHtml(row.recorded_at.slice(0, 10))}</time></dd>
    </dl>
    ${info.evidence ? `<p>${escHtml(info.evidence)}</p>` : ''}
    <div class="source-original">${documentaryActions(row.original_url, info.publicCopy, fr)}</div>
  </main>`;
  return htmlResponse(pageShell(body, {
    title: `${heading} | HDQ`, lang, toggleHref: counterpart,
    canonical: 'https://hdq.ca' + (fr ? '/fr' : '') + '/sources/' + id,
    robots: 'noindex, follow',
    extraStyle: `.source-reference{max-width:760px;margin:0 auto;padding:clamp(32px,7vw,90px) 24px}
      .source-reference h1{font-size:clamp(1.8rem,5vw,3.1rem);line-height:1.1;margin:8px 0 24px;overflow-wrap:anywhere}
      .source-kicker,.source-reference dt{font-weight:700;color:var(--navy-700)}
      .source-reference dd{margin:0 0 12px;overflow-wrap:anywhere}
      .source-original{display:flex;flex-wrap:wrap;gap:12px;margin-top:14px}
      .source-original a{text-decoration:underline;color:var(--navy-700)}`,
  }));
}
