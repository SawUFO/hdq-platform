// hdq-ask: backend for the Ask HDQ page (hdq.ca/fund-intel).
//
//   GET  /health                   index build, record count, whether answers are enabled
//   GET  /search?q=&sources=       archive evidence + HDQ reporting for one query (no AI)
//   POST /plan    {question}       Claude turns an advisor's question into archive searches
//   POST /answer  {question, build, docs[], hdq[] (HDQ item ids)}
//                                  Claude answers from those records only, citing them
//   PUT  /ingest/<build>/<file>    nightly index upload from SawUFO/hdq-delivery (GitHub OIDC, no stored key)
//   POST /ingest/<build>/commit    switch to a fully uploaded build, drop old ones
//
// The browser runs plan → searches → answer as separate calls so each stays inside the
// Workers Free CPU budget. Evidence is always re-read here from R2 by record number.
import { openIndex, search, record, prepareHdq, searchHdq, HDQ_LABEL } from './engine.js';
import { rn } from './rn.js';

const MODEL = 'claude-sonnet-4-6';
const ORIGINS = ['https://hdq.ca', 'https://www.hdq.ca'];
const OIDC_ISSUER = 'https://token.actions.githubusercontent.com';
const OIDC_AUDIENCE = 'hdq-ask';
const OIDC_WORKFLOW = 'SawUFO/hdq-delivery/.github/workflows/ask-index.yml@refs/heads/main';
const FILE = /^(manifest\.json|dict-\d\d\.txt|post-\d+\.bin|docs-\d+\.jsonl|docmeta\.bin|docoff\.bin)$/;
const BUILD = /^\d{8}T\d{6}Z$/;
// Private editorial material is never served, even if an older index build still holds it.
const PRIVATE_SOURCES = new Set(['memory']);
// Cost boundary: Claude calls per UTC day across all visitors (one question = plan + answer = 2 calls).
// Counted in R2 (usage/<date>.json); a soft cap, so a burst can overshoot it by a few calls.
const DAILY_CLAUDE_CALLS = 200;

let state = { checked: 0, build: null, ix: null, hdq: null, hdqEtag: null };
let jwks = null;

export default {
  async fetch(request, env, ctx) {
    const url = new URL(request.url);
    const origin = request.headers.get('Origin') || '';
    const cors = {
      'Access-Control-Allow-Origin': ORIGINS.includes(origin) ? origin : ORIGINS[0],
      'Access-Control-Allow-Methods': 'GET, POST, OPTIONS',
      'Access-Control-Allow-Headers': 'Content-Type',
      'Vary': 'Origin',
    };
    const json = (body, status = 200) => new Response(JSON.stringify(body), {
      status, headers: { 'Content-Type': 'application/json; charset=utf-8', ...cors },
    });
    if (request.method === 'OPTIONS') return new Response(null, { headers: cors });
    try {
      const path = url.pathname;
      if (path.startsWith('/ingest/')) return await ingest(request, env, path, json);
      // "Fund Intel": news articles written on request (ask/rn.js). Needs no archive index, so it comes first.
      if (path.startsWith('/rn/')) return await rn.handle(request, env, ctx, url, { json, origin, cors, origins: ORIGINS });
      if (path === '/health') {
        const ready = await load(env);
        return json({ ok: !!ready, build: state.build, records: state.ix?.n || 0,
                      as_of: state.ix?.manifest.as_of || null, hdq_items: state.hdq?.length || 0,
                      answers: !!env.ANTHROPIC_API_KEY });
      }
      if (!(await load(env))) return json({ error: 'The archive index is not loaded yet.' }, 503);
      const ip = request.headers.get('CF-Connecting-IP') || 'unknown';
      if (path === '/search' && request.method === 'GET') {
        if (!(await allowed(env.SEARCH_LIMIT, ip))) return json({ error: 'Too many searches. Wait a minute and try again.' }, 429);
        const q = (url.searchParams.get('q') || '').slice(0, 300);
        const sources = (url.searchParams.get('sources') || '').split(',').filter(Boolean);
        const limit = Math.min(10, +url.searchParams.get('limit') || 6);
        const evidence = await search(state.ix, q, { limit, sources });
        // Public endpoint: record references only. Record data is used server-side for answers.
        evidence.results = evidence.results.filter(r => !PRIVATE_SOURCES.has(r.source)).map(({ data, ...r }) => r);
        return json({ build: state.build, as_of: state.ix.manifest.as_of, ...evidence,
                      hdq: searchHdq(state.ix, state.hdq || [], q), hdq_label: HDQ_LABEL });
      }
      if ((path === '/plan' || path === '/answer') && request.method === 'POST') {
        if (!ORIGINS.includes(origin)) return json({ error: 'Not allowed from this site.' }, 403);
        if (!(await allowed(env.ASK_LIMIT, ip))) return json({ error: 'Too many questions. Wait a minute and try again.' }, 429);
        const body = await request.json();
        const question = String(body.question || '').trim().slice(0, 600);
        if (question.length < 4) return json({ error: 'Ask a question.' }, 400);
        return path === '/plan' ? json(await plan(env, question)) : json(await answer(env, question, body));
      }
      return json({ error: 'Not found' }, 404);
    } catch (err) {
      return json({ error: String(err && err.message || err) }, 500);
    }
  },
};

// ── index from R2 ───────────────────────────────────────────────────────────
function r2Store(env, prefix) {
  const get = async (name, options) => {
    const obj = await env.INDEX.get(prefix + name, options);
    if (!obj) throw new Error(`missing index file ${name}`);
    return obj;
  };
  return {
    text: async name => (await get(name)).text(),
    bytes: async name => (await get(name)).arrayBuffer(),
    range: async (name, offset, length) => (await get(name, { range: { offset, length } })).arrayBuffer(),
  };
}

async function load(env) {
  if (state.ix && Date.now() - state.checked < 60000) return true;
  state.checked = Date.now();
  const current = await env.INDEX.get('current.json');
  if (!current) return !!state.ix;
  const { build } = await current.json();
  if (build !== state.build) {
    state.ix = await openIndex(r2Store(env, `builds/${build}/`));
    state.build = build;
  }
  const hdq = await env.INDEX.get('hdq.json');
  if (hdq && hdq.etag !== state.hdqEtag) {
    state.hdq = prepareHdq((await hdq.json()).items || []);
    state.hdqEtag = hdq.etag;
  }
  return true;
}

// ── Limits ──────────────────────────────────────────────────────────────────
async function allowed(limiter, key) {
  if (!limiter) return true;
  const { success } = await limiter.limit({ key });
  return success;
}

// Reserve one Claude call against today's cap. Returns false once the cap is reached.
async function spend(env) {
  const key = `usage/${new Date().toISOString().slice(0, 10)}.json`;
  const obj = await env.INDEX.get(key);
  const used = obj ? ((await obj.json()).claude_calls || 0) : 0;
  if (used >= DAILY_CLAUDE_CALLS) return false;
  await env.INDEX.put(key, JSON.stringify({ claude_calls: used + 1, cap: DAILY_CLAUDE_CALLS }));
  return true;
}

// ── Claude ──────────────────────────────────────────────────────────────────
async function claude(env, system, user, maxTokens) {
  const res = await fetch('https://api.anthropic.com/v1/messages', {
    method: 'POST',
    headers: { 'x-api-key': env.ANTHROPIC_API_KEY, 'anthropic-version': '2023-06-01', 'content-type': 'application/json' },
    body: JSON.stringify({ model: MODEL, max_tokens: maxTokens, system, messages: [{ role: 'user', content: user }] }),
  });
  if (!res.ok) throw new Error(`Claude request failed (${res.status})`);
  const data = await res.json();
  return (data.content || []).filter(c => c.type === 'text').map(c => c.text).join('');
}

async function plan(env, question) {
  const fallback = { searches: [{ query: question }], planned: false };
  if (!env.ANTHROPIC_API_KEY) return fallback;
  if (!(await spend(env))) return { ...fallback, capped: true };
  const catalogue = state.ix.manifest.sources.filter(s => s.records)
    .map(s => `${s.name} (${s.records}): ${s.description} | e.g. ${s.samples.slice(0, 2).join(' ; ')}`.slice(0, 260))
    .join('\n');
  const system = `You plan searches of HDQ's archive of Canadian (and some US/global) public financial records for a financial advisor's question.
The search is keyword-based: it matches words in record titles, dataset descriptions and record text. It does not understand questions.
Return JSON only: {"angle": "<one line: what the advisor actually needs to know>", "searches": [{"query": "<3-7 keywords likely to appear in the records>", "sources": ["<optional dataset names from the catalogue>"]}]}
Give 1 to 3 searches. Use official terms (e.g. "Stage III expected credit losses" not "bad loans", "OAS recovery tax" not "clawback"). Restrict to sources only when you are confident.
Dataset catalogue (name (records): description | sample titles):
${catalogue}`;
  try {
    const text = await claude(env, system, question, 500);
    const parsed = JSON.parse(text.slice(text.indexOf('{'), text.lastIndexOf('}') + 1));
    const names = new Set(state.ix.manifest.sources.map(s => s.name));
    const searches = (parsed.searches || []).slice(0, 3).map(s => ({
      query: String(s.query || '').slice(0, 200),
      sources: (s.sources || []).filter(n => names.has(n)).slice(0, 6),
    })).filter(s => s.query);
    return { angle: String(parsed.angle || '').slice(0, 300), searches: [{ query: question }, ...searches], planned: true };
  } catch (err) {
    return { ...fallback, error: String(err.message || err) };
  }
}

async function answer(env, question, body) {
  if (body.build && body.build !== state.build) return { error: 'The archive was refreshed. Please ask again.', stale: true };
  const docs = [...new Set((body.docs || []).map(Number).filter(d => Number.isInteger(d) && d >= 0 && d < state.ix.n))].slice(0, 24);
  const records = (await Promise.all(docs.map(d => record(state.ix, d)))).filter(e => !PRIVATE_SOURCES.has(e.source));
  // Redistribution rights are not yet classified per source, so the browser gets references only:
  // record data is read here for Claude and never returned.
  const evidence = records.map(({ data, ...e }) => e);
  const wanted = new Set((body.hdq || []).slice(0, 6));
  const hdq = (state.hdq || []).filter(h => wanted.has(h.id)).map(({ _t, _b, ...h }) => h);
  if (!env.ANTHROPIC_API_KEY) {
    return { answer: null, note: 'Written answers are not switched on yet. The records below are what the archive holds.', evidence, hdq };
  }
  if (!records.length) {
    return { answer: 'The archive has no record that matches this question. Try naming the institution, program or dataset.', evidence, hdq };
  }
  if (!(await spend(env))) {
    return { answer: null, note: "Ask HDQ has reached today's limit for written answers. The records below are what the archive holds; written answers resume tomorrow.", evidence, hdq };
  }
  const blocks = records.map((e, i) =>
    `[E${i + 1}] ${e.source} | ${e.title} | dated ${e.event || 'n/a'} | ${e.locator}\n${e.data}`).join('\n\n');
  const reporting = hdq.map((h, i) =>
    `[H${i + 1}] ${h.kind === 'chart' ? 'HDQ chart' : 'HDQ article'}, ${String(h.published).slice(0, 10)}: ${h.title}. ${h.dek || h.chart_value || ''}`).join('\n');
  const system = `You are HDQ's research desk. A Canadian financial advisor asked a question. Answer from the archive records provided, nothing else.
Rules:
- Every fact or number must come from an evidence record and carry its tag, like [E2]. Never invent or estimate numbers. You may compute a simple ratio or change from cited figures if you show the inputs.
- Check units and periods in the record data before comparing figures; say when records cover different periods.
- [H#] items are HDQ's own earlier articles and charts. You may point to them as further reading ("HDQ covered this on <date> [H1]"), never as evidence for a fact.
- If the records do not answer the question, say so in the first sentence, then say what the closest records do show.
- Say how current the data is (record dates), and flag when records are old.
- State facts and figures in your own words with their tag. Never reproduce record text: no quotation longer than a short phrase (under 15 words), and at most one per record.
- Write for an advisor: lead with the answer in one or two sentences, then what it means for clients, then caveats. 250 words at most. Markdown with short paragraphs or bullets, no headings.`;
  const user = `Question: ${question}\n\nEvidence records:\n${blocks}\n\n${reporting ? 'HDQ reporting:\n' + reporting : ''}`;
  return { answer: await claude(env, system, user, 900), evidence, hdq };
}

// ── nightly upload from GitHub Actions (OIDC: GitHub signs who is calling, nothing to store) ──
async function ingest(request, env, path, json) {
  const claims = await verifyGithub(request);
  if (!claims) return json({ error: 'Not authorised' }, 401);
  const [, , build, file] = path.split('/');
  if (!BUILD.test(build || '')) return json({ error: 'Bad build id' }, 400);
  if (request.method === 'PUT' && FILE.test(file || '')) {
    await env.INDEX.put(`builds/${build}/${file}`, request.body);
    return json({ ok: true, file });
  }
  if (request.method === 'POST' && file === 'commit') {
    const manifestObj = await env.INDEX.get(`builds/${build}/manifest.json`);
    if (!manifestObj) return json({ error: 'manifest missing' }, 409);
    const m = await manifestObj.json();
    const needed = ['docmeta.bin', 'docoff.bin', ...m.post_parts.map(p => p.name), ...m.docs_parts.map(p => p.name),
      ...Array.from({ length: m.dict_parts }, (_, i) => `dict-${String(i).padStart(2, '0')}.txt`)];
    const missing = [];
    for (const name of needed) if (!(await env.INDEX.head(`builds/${build}/${name}`))) missing.push(name);
    if (missing.length) return json({ error: 'incomplete build', missing }, 409);
    const previous = await env.INDEX.get('current.json');
    const keep = new Set([build]);
    if (previous) keep.add((await previous.json()).build);
    await env.INDEX.put('current.json', JSON.stringify({ build, docs: m.docs, as_of: m.as_of }));
    // Drop builds older than the previous one.
    const listed = await env.INDEX.list({ prefix: 'builds/', delimiter: '/' });
    let removed = 0;
    for (const prefix of listed.delimitedPrefixes || []) {
      const id = prefix.split('/')[1];
      if (keep.has(id)) continue;
      let cursor;
      do {
        const page = await env.INDEX.list({ prefix, cursor });
        if (page.objects.length) await env.INDEX.delete(page.objects.map(o => o.key));
        removed += page.objects.length;
        cursor = page.truncated ? page.cursor : undefined;
      } while (cursor);
    }
    state.checked = 0;
    return json({ ok: true, build, docs: m.docs, removed });
  }
  return json({ error: 'Bad ingest request' }, 400);
}

const b64url = s => Uint8Array.from(atob(s.replace(/-/g, '+').replace(/_/g, '/') + '==='.slice((s.length + 3) % 4)), c => c.charCodeAt(0));

async function verifyGithub(request) {
  const auth = request.headers.get('Authorization') || '';
  const parts = auth.startsWith('Bearer ') ? auth.slice(7).split('.') : [];
  if (parts.length !== 3) return null;
  const [h, p, sig] = parts;
  const header = JSON.parse(new TextDecoder().decode(b64url(h)));
  const claims = JSON.parse(new TextDecoder().decode(b64url(p)));
  if (claims.iss !== OIDC_ISSUER || claims.aud !== OIDC_AUDIENCE) return null;
  if (claims.workflow_ref !== OIDC_WORKFLOW || claims.repository !== 'SawUFO/hdq-delivery') return null;
  if (!claims.exp || claims.exp * 1000 < Date.now()) return null;
  if (!jwks || !jwks.keys.some(k => k.kid === header.kid)) {
    jwks = await (await fetch(`${OIDC_ISSUER}/.well-known/jwks`)).json();
  }
  const jwk = jwks.keys.find(k => k.kid === header.kid);
  if (!jwk || header.alg !== 'RS256') return null;
  const key = await crypto.subtle.importKey('jwk', jwk, { name: 'RSASSA-PKCS1-v1_5', hash: 'SHA-256' }, false, ['verify']);
  const ok = await crypto.subtle.verify('RSASSA-PKCS1-v1_5', key, b64url(sig), new TextEncoder().encode(`${h}.${p}`));
  return ok ? claims : null;
}
