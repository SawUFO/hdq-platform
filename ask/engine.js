// Ask HDQ search engine: the v2 archive ranking, over the static index written by ask_index.py.
// Runs in a Cloudflare Worker (store = R2) or in Node (store = files) for testing.
// Tokenizing must match ask_index.py exactly.

const DICT_PARTS = 64;
const POOL = [];

export function normalized(text) {
  return String(text).toLowerCase().normalize('NFD').replace(/\p{Mn}/gu, '');
}
export function tokens(text) {
  return normalized(text).match(/[\p{L}\p{N}]+/gu) || [];
}
export function stem(t) {
  if (t.length > 4 && (t.endsWith('ies') || t.endsWith('ied'))) return t.slice(0, -3) + 'y';
  if (t.length > 4 && t.endsWith('sses')) return t.slice(0, -2);
  if (t.length > 3 && t.endsWith('s') && !(t.endsWith('ss') || t.endsWith('us') || t.endsWith('is'))) return t.slice(0, -1);
  return t;
}
export function fnv1a(text) {
  let h = 0x811c9dc5;
  for (const b of new TextEncoder().encode(text)) h = Math.imul(h ^ b, 0x01000193) >>> 0;
  return h >>> 0;
}

// ── index loading (cached per isolate) ──────────────────────────────────────
export async function openIndex(store) {
  const manifest = JSON.parse(await store.text('manifest.json'));
  // docmeta.bin: per record u16 source, u16 event day (since 1900), u32 title hash (8 bytes), read in place.
  const metaBuffer = await store.bytes('docmeta.bin');
  const u16 = new Uint16Array(metaBuffer), u32 = new Uint32Array(metaBuffer);
  const offsets = new Uint32Array(await store.bytes('docoff.bin'));
  const n = manifest.docs;
  const sourceTokens = manifest.sources.map(s =>
    new Set([...tokens(s.name.split('-').join(' ')), ...tokens(s.description), ...tokens(s.samples.join(' '))].map(stem)));
  return {
    store, manifest, n, u16, u32, offsets, sourceTokens,
    stop: new Set(manifest.stop), ubiquitous: new Set(manifest.ubiquitous),
    synonyms: manifest.synonyms, dicts: new Map(), bitsetBytes: (n + 7) >> 3,
  };
}

async function lookup(ix, term) {
  const part = fnv1a(term) % DICT_PARTS;
  let dict = ix.dicts.get(part);
  if (!dict) {
    dict = await ix.store.text(`dict-${String(part).padStart(2, '0')}.txt`);
    ix.dicts.set(part, dict);
  }
  const at = dict.indexOf('\n' + term + '\t');
  if (at < 0) return null;
  const line = dict.slice(at + 1, dict.indexOf('\n', at + 1)).split('\t');
  return { term, part: +line[1], offset: +line[2], length: +line[3], df: +line[4], kind: +line[5] };
}

// A posting list: iterate all (doc, field) pairs, or ask the field of one doc.
async function loadToken(ix, term) {
  const entry = await lookup(ix, term);
  if (!entry) return null;
  const bytes = new Uint8Array(await ix.store.range(ix.manifest.post_parts[entry.part].name, entry.offset, entry.length));
  if (entry.kind === 1) {
    const B = ix.bitsetBytes;
    const sets = [bytes.subarray(0, B), bytes.subarray(B, 2 * B), bytes.subarray(2 * B, 3 * B)];
    return {
      df: entry.df,
      field(doc) {
        const byte = doc >> 3, bit = 1 << (doc & 7);
        return sets[0][byte] & bit ? 3 : sets[1][byte] & bit ? 2 : sets[2][byte] & bit ? 1 : 0;
      },
      each(cb) {
        for (let byte = 0; byte < B; byte++) {
          const any = sets[0][byte] | sets[1][byte] | sets[2][byte];
          if (!any) continue;
          for (let k = 0; k < 8; k++) if (any & (1 << k)) { const d = byte * 8 + k; cb(d, this.field(d)); }
        }
      },
    };
  }
  let docs = null, fields = null, marks = null;
  const decode = () => {
    docs = new Uint32Array(entry.df); fields = new Uint8Array(entry.df);
    let doc = -1, v = 0, shift = 0, i = 0;
    for (let p = 0; p < bytes.length; p++) {
      const b = bytes[p];
      v |= (b & 0x7f) << shift;
      if (b & 0x80) { shift += 7; continue; }
      doc += v >>> 2; docs[i] = doc; fields[i++] = v & 3; v = 0; shift = 0;
    }
  };
  return {
    df: entry.df,
    each(cb) { if (!docs) decode(); for (let i = 0; i < docs.length; i++) cb(docs[i], fields[i]); },
    field(doc) {
      if (!marks) {
        if (!docs) decode();
        marks = POOL.pop() || new Uint8Array(ix.n);
        for (let i = 0; i < docs.length; i++) marks[docs[i]] = fields[i];
        this.release = () => { for (let i = 0; i < docs.length; i++) marks[docs[i]] = 0; POOL.push(marks); marks = null; };
      }
      return marks[doc];
    },
    release() {},
  };
}

// ── query → concept groups (port of hdq_search_v2.concepts) ─────────────────
export function concepts(ix, query) {
  let text = ' ' + tokens(query).join(' ') + ' ';
  const groups = [];
  for (const group of ix.synonyms) {
    const hit = group.filter(p => text.includes(' ' + tokens(p).join(' ') + ' '));
    if (hit.length) {
      for (const p of hit) text = text.split(' ' + tokens(p).join(' ') + ' ').join(' ');
      groups.push({ terms: group, domain: true });
    }
  }
  const seen = new Set();
  for (const word of text.split(' ')) {
    if (!word || seen.has(word)) continue;
    seen.add(word);
    if (word.length >= 2 && !ix.stop.has(word)) groups.push({ terms: [word], domain: false });
  }
  return groups.slice(0, 12);
}

function alternatives(ix, group) {
  const alts = [];
  for (const term of group.terms) {
    const toks = tokens(term);
    const kept = toks.length > 2 ? toks.filter(t => !ix.stop.has(t)) : toks;
    const stems = [...new Set(kept.map(stem).filter(t => t.length >= 2 && t.length <= 24))];
    if (stems.length) alts.push(stems);
  }
  return alts;
}

// ── search ──────────────────────────────────────────────────────────────────
const SCRATCH = {};
function scratch(n) {
  if (SCRATCH.n !== n) Object.assign(SCRATCH, {
    n, count: new Uint8Array(n), covered: new Float32Array(n), score: new Float32Array(n), strong: new Uint8Array(n),
  });
  return SCRATCH;
}

export async function search(ix, query, { limit = 8, sources = null } = {}) {
  let groups = concepts(ix, query);
  if (!groups.length) return { query, concepts: [], confidence: 'none', results: [] };
  const tokenCache = new Map();
  const tok = async t => {
    if (!tokenCache.has(t)) tokenCache.set(t, await loadToken(ix, t));
    return tokenCache.get(t);
  };
  // Resolve every alternative's tokens (in parallel), then each concept's document count.
  await Promise.all(groups.flatMap(g => alternatives(ix, g).flat()).map(tok));
  for (const g of groups) {
    g.alts = [];
    for (const stems of alternatives(ix, g)) {
      const lists = stems.map(t => tokenCache.get(t));
      if (lists.every(Boolean)) g.alts.push(lists);
    }
    g.estimate = g.alts.reduce((sum, lists) => sum + Math.min(...lists.map(l => l.df)), 0);
  }
  // "canada" is in 87% of records: ignore such words when the question has anything more specific.
  const common = g => ix.ubiquitous.has(g.terms[0]) && g.estimate > ix.n / 2;
  const specific = groups.filter(g => !common(g));
  const ignored = specific.length ? groups.filter(common).map(g => g.terms[0]) : [];
  if (specific.length) groups = specific;

  const s = scratch(ix.n);
  const touched = [];
  const altField = (lists, doc) => {
    let f = 3;
    for (const l of lists) { const x = l.field(doc); if (!x) return 0; if (x < f) f = x; }
    return f;
  };
  const conceptField = (g, doc) => {
    let best = 0;
    for (const lists of g.alts) { const f = altField(lists, doc); if (f > best) best = f; if (best === 3) break; }
    return best;
  };
  // Small concepts are enumerated; big ones (bitsets) are only checked against those candidates.
  const SMALL = 60000;
  const live = groups.filter(g => g.alts.length);
  if (!live.length) {
    return { query, concepts: groups.map(g => ({ concept: g.terms[0], records: 0 })), ignored,
             confidence: 'none', results: [], note: 'No archive record contains any of the question\'s terms.' };
  }
  const enumerated = [], checked = [];
  for (const g of live) (g.estimate <= SMALL ? enumerated : checked).push(g);
  if (!enumerated.length) enumerated.push(checked.sort((a, b) => a.estimate - b.estimate).shift());
  const marks = POOL.pop() || new Uint8Array(ix.n);
  for (const g of enumerated) {
    const docs = [];
    for (const lists of g.alts) {
      const rarest = lists.reduce((a, b) => (a.df <= b.df ? a : b));
      rarest.each((doc) => {
        const f = altField(lists, doc);
        if (!f) return;
        if (!marks[doc]) docs.push(doc);
        if (f > marks[doc]) marks[doc] = f;
      });
    }
    g.docs = docs.length;
    g.cw = (1 / Math.sqrt(docs.length || 1)) * (g.domain ? 1.5 : 1);
    for (const doc of docs) {
      const w = marks[doc];
      marks[doc] = 0;
      if (!s.count[doc]) touched.push(doc);
      s.count[doc]++; s.covered[doc] += g.cw; s.score[doc] += w * g.cw;
      if (w >= 2) s.strong[doc] = 1;
    }
  }
  POOL.push(marks);
  for (const g of checked) {
    g.docs = g.estimate;
    g.cw = (1 / Math.sqrt(g.estimate || 1)) * (g.domain ? 1.5 : 1);
    for (const doc of touched) {
      const w = conceptField(g, doc);
      if (!w) continue;
      s.count[doc]++; s.covered[doc] += g.cw; s.score[doc] += w * g.cw;
      if (w >= 2) s.strong[doc] = 1;
    }
  }
  for (const t of tokenCache.values()) t && t.release && t.release();
  for (const g of groups) if (g.docs === undefined) { g.docs = 0; g.cw = 0; }
  const allWeight = groups.reduce((sum, g) => sum + (1 / Math.sqrt(Math.max(1, g.docs || 1))) * (g.domain ? 1.5 : 1), 0);

  // Dataset routing: sources whose name, description or sample titles contain the question's words.
  const S = ix.manifest.sources.length;
  const routeScore = new Float64Array(S);
  for (const g of live) {
    const words = alternatives(ix, g);
    let sf = 0; const hits = [];
    for (let i = 0; i < S; i++) {
      if (words.some(stems => stems.every(t => ix.sourceTokens[i].has(t)))) { sf++; hits.push(i); }
    }
    const idf = Math.log(1 + S / (1 + sf));
    for (const i of hits) routeScore[i] += idf;
  }
  const routed = [...routeScore.keys()].filter(i => routeScore[i] > 0).sort((a, b) => routeScore[b] - routeScore[a]).slice(0, 8);
  const boost = new Float64Array(S).fill(1);
  routed.forEach((i, rank) => { boost[i] = 1 + 0.6 / (1 + rank); });
  let allowed = null;
  if (sources && sources.length) {
    allowed = new Set(sources.map(n => ix.manifest.sources.findIndex(x => x.name === n)).filter(i => i >= 0));
  }

  const n = groups.length;
  const keys = new Float64Array(touched.length);
  let m = 0;
  const cand = new Uint32Array(touched.length);
  for (const doc of touched) {
    const src = ix.u16[(doc) * 4];
    if (allowed && !allowed.has(src)) continue;
    const b = boost[src];
    const complete = s.count[doc] === n;
    keys[m] = (complete ? 1e9 + s.score[doc] * b * 1e6 : s.covered[doc] * b * 1e6 + s.score[doc] * b * 1e2) + ix.u16[(doc) * 4 + 1] * 1e-5;
    cand[m++] = doc;
  }
  // Top 400 without sorting everything (CPU budget).
  let order = [...Array(m).keys()];
  if (m > 400) {
    const sorted = keys.slice(0, m).sort();
    const cut = sorted[m - 400];
    order = order.filter(i => keys[i] >= cut);
  }
  order.sort((a, b) => keys[b] - keys[a]);

  // At most 3 per dataset when searching everything; a search aimed at datasets may fill up from them.
  const perSourceCap = allowed ? limit : 3;
  const out = [], overflow = [], folded = new Map(), perSource = new Map();
  for (const i of order) {
    const doc = cand[i];
    const key = ix.u16[(doc) * 4] + ':' + ix.u32[(doc) * 2 + 1];
    if (folded.has(key)) { folded.set(key, folded.get(key) + 1); continue; }
    folded.set(key, 0);
    if ((perSource.get(ix.u16[(doc) * 4]) || 0) >= perSourceCap) { overflow.push(doc); continue; }
    perSource.set(ix.u16[(doc) * 4], (perSource.get(ix.u16[(doc) * 4]) || 0) + 1);
    out.push(doc);
    if (out.length >= limit) break;
  }
  const picked = out.concat(overflow).slice(0, limit);
  const snapshot = picked.map(doc => ({ doc, k: s.count[doc], covered: s.covered[doc], strong: s.strong[doc] }));
  for (const doc of touched) { s.count[doc] = 0; s.covered[doc] = 0; s.score[doc] = 0; s.strong[doc] = 0; }
  if (!snapshot.length) return { query, concepts: groups.map(g => ({ concept: g.terms[0], records: g.docs })), ignored, confidence: 'none', results: [] };

  const top = snapshot[0];
  const cover = allWeight ? top.covered / allWeight : 0;
  const complete = top.k === n;
  const confidence = complete && top.strong ? 'strong' : (complete || cover >= 0.5) ? 'partial' : 'weak';
  const records = await Promise.all(snapshot.map(x => record(ix, x.doc)));
  const results = snapshot.map((x, i) => ({
    doc: x.doc,
    ...records[i],
    match: allWeight ? Math.round((x.covered / allWeight) * 100) / 100 : 0,
    all_terms: x.k === n,
    similar: folded.get(ix.u16[(x.doc) * 4] + ':' + ix.u32[(x.doc) * 2 + 1]) || 0,
  }));
  let note = null;
  if (confidence === 'weak') {
    const missing = groups.filter(g => !g.docs).map(g => g.terms[0]);
    note = 'No record matches the whole question.' + (missing.length ? ` Not in the archive at all: ${missing.join(', ')}.` : '') +
      ' Results below are partial matches only.';
  }
  return { query, concepts: groups.map(g => ({ concept: g.terms[0], records: g.docs })), ignored, confidence, note, results };
}

export async function record(ix, doc) {
  const parts = ix.manifest.docs_parts;
  let p = parts.length - 1;
  while (p > 0 && parts[p].first > doc) p--;
  const part = parts[p];
  const start = ix.offsets[doc];
  const end = doc + 1 < part.first + part.count ? ix.offsets[doc + 1] : part.bytes;
  const row = JSON.parse(new TextDecoder().decode(await ix.store.range(part.name, start, end - start)));
  return {
    source: row.s, title: row.t, event: row.e, url: row.u, locator: row.l,
    pack: row.p, ordinal: row.o, id: row.i, version: row.v, data: row.d,
  };
}

// ── HDQ reporting lane: HDQ's own articles and charts (memory and links, never evidence) ──
export const HDQ_LABEL = "HDQ reporting: HDQ's own published analysis. Use for memory, follow-ups and links, never as evidence.";

export function prepareHdq(items) {
  for (const it of items) {
    it._t = new Set(tokens(it.title + ' ' + (it.chart_label || '')).map(stem));
    it._b = new Set(tokens([it.dek, it.key_numbers, it.client_talk, it.chart_value, it.chart_source, it.tags].join(' ')).map(stem));
  }
  return items;
}

export function searchHdq(ix, items, query, { limit = 4, cutoff = null } = {}) {
  const groups = concepts(ix, query).filter(g => !ix.ubiquitous.has(g.terms[0]));
  if (!groups.length) return [];
  const alts = groups.map(g => alternatives(ix, g));
  const scored = [];
  for (const it of items) {
    if (cutoff && it.published > cutoff) continue;
    let k = 0, score = 0;
    alts.forEach((list, i) => {
      const inTitle = list.some(stems => stems.every(t => it._t.has(t)));
      const inBody = inTitle || list.some(stems => stems.every(t => it._b.has(t) || it._t.has(t)));
      if (inBody) { k++; score += inTitle ? 3 : 1; if (groups[i].domain) score += 0.5; }
    });
    if (k && k >= Math.min(2, groups.length)) scored.push({ it, k, score });
  }
  scored.sort((a, b) => b.k - a.k || b.score - a.score || (b.it.published > a.it.published ? 1 : -1));
  return scored.slice(0, limit).map(({ it }) => {
    const { _t, _b, ...rest } = it;
    return rest;
  });
}
