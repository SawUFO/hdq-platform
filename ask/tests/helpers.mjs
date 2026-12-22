// Test doubles for ask/rn.js: an in-memory R2 bucket, a scripted Anthropic API, and canned model output.
// Nothing here touches the network.
import { createRn } from '../rn.js';

export class FakeR2 {
  constructor(clock) { this.m = new Map(); this.clock = clock; }
  async get(key) {
    const e = this.m.get(key); if (!e) return null;
    return { key, json: async () => JSON.parse(e.body), text: async () => e.body, customMetadata: e.meta, uploaded: new Date(e.t) };
  }
  async head(key) { const e = this.m.get(key); return e ? { key, customMetadata: e.meta } : null; }
  async put(key, body, opts) { this.m.set(key, { body: String(body), meta: opts?.customMetadata, t: this.clock() }); }
  async delete(keys) { for (const k of [].concat(keys)) this.m.delete(k); }
  async list({ prefix = '', cursor, limit = 1000 } = {}) {
    const all = [...this.m.keys()].filter(k => k.startsWith(prefix)).sort();
    const start = cursor ? +cursor : 0, slice = all.slice(start, start + limit);
    return { objects: slice.map(k => ({ key: k, customMetadata: this.m.get(k).meta, uploaded: new Date(this.m.get(k).t) })),
      truncated: start + limit < all.length, cursor: String(start + limit) };
  }
  keys(prefix = '') { return [...this.m.keys()].filter(k => k.startsWith(prefix)); }
}

export function fakeLimiter(max) {
  const seen = new Map();
  return { limit: async ({ key }) => { const n = (seen.get(key) || 0) + 1; seen.set(key, n); return { success: n <= max }; } };
}

// Deterministic "randomness" so ids and slugs are predictable.
export function seqRand() { let i = 1; return n => Uint8Array.from({ length: n }, () => (i++ * 37) % 256); }

// A scripted Anthropic API: each call takes the next reply (a function or a value). Every request body is kept.
export function fakeApi(replies) {
  const calls = [];
  const fetch = async (url, init) => {
    const body = JSON.parse(init.body);
    calls.push({ url, headers: init.headers, body, raw: init.body });
    const next = replies.shift();
    if (!next) throw new Error('fakeApi: no scripted reply left');
    const r = typeof next === 'function' ? next(body, calls.length) : next;
    if (r.status && r.status !== 200) return { ok: false, status: r.status, json: async () => r.json || { error: { message: r.message || 'error' } } };
    return { ok: true, status: 200, json: async () => r };
  };
  return { fetch, calls };
}

// ── Canned model output ─────────────────────────────────────────────────────────────────────────
const SENTENCES = [
  'Statistics Canada reported that the index moved by a modest amount over the period.',
  'The Bank of Canada said on Wednesday that it would keep its policy rate unchanged at its next announcement.',
  'Reuters reported that trading volume on the Toronto Stock Exchange was above its recent average.',
  'The Financial Post noted that energy producers accounted for the largest share of the gain.',
  'According to TMX Group, the number of advancing issues exceeded decliners by a wide margin.',
  'The Globe and Mail reported that several banks raised their quarterly dividends this month.',
  'CIRO data published this month showed no change to the margin rules for the period.',
  'Canada Mortgage and Housing Corporation said housing starts were little changed from the prior month.',
];
export function makeBody(words = 620) {
  const paras = []; let n = 0, i = 0;
  while (n < words) {
    const p = [SENTENCES[i++ % SENTENCES.length], SENTENCES[i++ % SENTENCES.length], SENTENCES[i++ % SENTENCES.length]].join(' ');
    paras.push(p); n += p.split(/\s+/).length;
  }
  const third = Math.ceil(paras.length / 3);
  return [`## What moved`, ...paras.slice(0, third), `## Why it matters for Canadian markets`, ...paras.slice(third, 2 * third), `## What to watch next`, ...paras.slice(2 * third)].join('\n\n');
}

// The default chart: values the default article states, so it passes the same checks a real one must.
export const CHART = { type: 'bars', title: 'Weekly change by TSX group', headline: '+1.2%', subtitle: 'S&P/TSX SmallCap Index', unit: '% change', asof: 'Dec. 19, 2026', noun: 'groups', decimals: 1, highlight: 'Energy',
  rows: [{ label: 'Energy', value: 3.4 }, { label: 'Materials', value: 1.9 }, { label: 'SmallCap Index', value: 1.2 }, { label: 'Financials', value: 0.8 }] };

export function articleText(over = {}) {
  const a = {
    subject: 'market',
    chart: CHART,
    nonIndependent: '',
    title: 'Canadian small caps gain 1.2% in a week as the Bank of Canada holds its rate at 2.25%',
    dek: 'The S&P/TSX SmallCap Index rose 1.2% in the week to December 19, led by energy producers. The Bank of Canada held its policy rate at 2.25% on December 10.',
    brief: [
      'The S&P/TSX SmallCap Index rose 1.2% in the week to December 19. :: Energy producers rose 3.4%, materials 1.9% and financials 0.8%.',
      'The Bank of Canada held its policy rate at 2.25% on December 10. :: It was the second straight hold.',
      'Housing starts were little changed in November. :: CMHC reported a seasonally adjusted annual pace of 245,000 units.',
      'Advancing issues outnumbered decliners on the TSX by 2 to 1. :: TMX Group data showed higher than average volume.',
    ].join('\n'),
    body: makeBody(),
    advantage: "When a client asks whether the small-cap rally is broad, compare the 1.2% weekly gain in the index with the 3.4% for energy producers and 0.8% for financials. Ask how much of the client's Canadian equity exposure sits in the groups that led before the next Bank of Canada decision, with the policy rate at 2.25%.",
    numbers: JSON.stringify([
      { value: '1.2%', label: 'S&P/TSX SmallCap Index, week to Dec 19' },
      { value: '2.25%', label: 'Bank of Canada policy rate, Dec 10' },
      { value: '245,000', label: 'Housing starts, annual pace, November' },
    ]),
    tags: 'entity:bank-of-canada,theme:small-caps,theme:interest-rates',
    ...over,
  };
  const chart = typeof a.chart === 'string' ? a.chart : JSON.stringify(a.chart);
  return `<subject>${a.subject}</subject>\n<title>${a.title}</title>\n<dek>${a.dek}</dek>\n<brief>\n${a.brief}\n</brief>\n<body>\n${a.body}\n</body>\n<advantage>${a.advantage}</advantage>\n<numbers>${a.numbers}</numbers>\n<chart>${chart}</chart>\n<non_independent>${a.nonIndependent}</non_independent>\n<tags>${a.tags}</tags>`;
}

const RESULTS = [
  ['https://www.reuters.com/markets/canada/small-caps-2026-12-19/', 'Canadian small caps edge higher'],
  ['https://www.bankofcanada.ca/2026/12/fad-press-release-2026-12-10/', 'Bank of Canada maintains policy rate'],
  ['https://www.cmhc-schl.gc.ca/media-room/housing-starts-november-2026', 'Housing starts in November'],
];
export function searchBlocks(id = 1) {
  return [
    { type: 'text', text: 'I will search for the latest reporting.' },
    { type: 'server_tool_use', id: `srvtoolu_${id}`, name: 'web_search', input: { query: 'Canadian small caps this week' } },
    { type: 'web_search_tool_result', tool_use_id: `srvtoolu_${id}`, content: RESULTS.map(([url, title], k) => ({
      type: 'web_search_result', url, title, encrypted_content: `ENCRYPTED-${id}-${k}==`, page_age: 'December 19, 2026' })) },
  ];
}
export function citedText(text, urls = RESULTS.map(r => r[0])) {
  return { type: 'text', text, citations: urls.map((url, k) => ({ type: 'web_search_result_location', url, title: RESULTS[k]?.[1] || 'x',
    encrypted_index: `EI${k}`, cited_text: 'The S&P/TSX SmallCap Index rose 1.2% in the week; energy producers rose 3.4%, materials 1.9% and financials 0.8%; the policy rate stayed at 2.25%; housing starts were 245,000.' })) };
}
export const writeReply = (over, usage = { input_tokens: 20000, output_tokens: 1800, server_tool_use: { web_search_requests: 3 } }) =>
  ({ role: 'assistant', stop_reason: 'end_turn', content: [...searchBlocks(), citedText(articleText(over))], usage });
export const verifyReply = (text, usage = { input_tokens: 15000, output_tokens: 400, server_tool_use: { web_search_requests: 0 } }) =>
  ({ role: 'assistant', stop_reason: 'end_turn', content: [{ type: 'text', text }], usage });

// ── A ready-to-use rig ──────────────────────────────────────────────────────────────────────────
export const ORIGIN = 'https://hdq.ca';
export function rig({ replies = [], now = Date.UTC(2026, 11, 21, 23, 0, 0), env = {}, limiterMax = 100 } = {}) {
  const clock = { t: now };
  const api = fakeApi(replies);
  const INDEX = new FakeR2(() => clock.t);
  const rn = createRn({ fetch: api.fetch, now: () => clock.t, rand: seqRand(), sleep: async () => {} });
  const E = { INDEX, ANTHROPIC_API_KEY: 'test-key', RN_LIMIT: fakeLimiter(limiterMax), ...env };
  const pending = [];
  const ctx = { waitUntil: p => pending.push(p) };
  const cors = { 'Access-Control-Allow-Origin': ORIGIN };
  const json = (b, status = 200) => new Response(JSON.stringify(b), { status, headers: { 'Content-Type': 'application/json', ...cors } });
  const c0 = { json, origin: ORIGIN, cors, origins: [ORIGIN] };
  async function call(method, path, { body, ip = '203.0.113.7', origin = ORIGIN } = {}) {
    const url = new URL('https://hdq-ask.example' + path);
    const req = new Request(url, { method, headers: { 'CF-Connecting-IP': ip, 'Content-Type': 'application/json', Origin: origin }, body: body ? JSON.stringify(body) : undefined });
    const res = await rn.handle(req, E, ctx, url, { ...c0, origin });
    const text = await res.text();
    if ((res.headers.get('Content-Type') || '').includes('ndjson')) {
      const lines = text.split('\n').filter(Boolean).map(l => JSON.parse(l));
      await Promise.all(pending.splice(0));
      return { status: res.status, lines, last: lines[lines.length - 1] };
    }
    await Promise.all(pending.splice(0));
    return { status: res.status, body: text ? JSON.parse(text) : null };
  }
  // The whole reader journey: start, write, verify.
  async function generate(topic, opts = {}) {
    const s = await call('POST', '/rn/start', { body: typeof topic === 'string' ? { topic } : topic, ...opts });
    if (!s.body.id) return { s };
    const w = await call('POST', '/rn/write', { body: { id: s.body.id, owner: s.body.owner }, ...opts });
    if (!w.last?.ok) return { s, w };
    const v = await call('POST', '/rn/verify', { body: { id: s.body.id, owner: s.body.owner }, ...opts });
    return { s, w, v, owner: s.body.owner, part: v.last?.slug };
  }
  return { rn, env: E, api, clock, call, generate, INDEX, ctx, pending };
}
