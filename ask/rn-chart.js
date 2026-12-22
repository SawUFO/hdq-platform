// Fund Intel charts. The writer supplies data only; this file checks it and draws it.
// Used by the Ask Worker (checks, counts) and by the site Worker (drawing). Pure functions: no network, no storage.
//
// The drawing copies the card on HDQ's Daily charts (white card, grey header strip with title, big figure, subtitle and
// date tag, slate bars with a gold value pill, light grid, italic source line), but it is plain SVG with no script, so
// nothing a model writes can ever run in a reader's browser. Daily charts are drawn one at a time; these come in three
// fixed shapes: ranked bars, a line over time, and two periods side by side.

export const CHART_TYPES = ['bars', 'line', 'compare'];
const LIMITS = { bars: [3, 12], line: [4, 24], compare: [2, 8] };

const clean = (s, n) => String(s ?? '').replace(/[\u0000-\u001f\u007f<>]/g, ' ').replace(/\s+/g, ' ').trim().slice(0, n);
const esc = s => String(s ?? '').replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;');
const isNum = v => typeof v === 'number' && Number.isFinite(v) && Math.abs(v) < 1e12;
const decimalsOf = v => Math.min(5, (String(v).split('.')[1] || '').replace(/e.*$/i, '').length);

// 1234.5 with 2 decimals -> "1,234.50"; negatives use a true minus sign.
export function fmt(v, d = 0) {
  const s = Math.abs(v).toFixed(d), [i, f] = s.split('.');
  return (v < 0 && Number(s) !== 0 ? '\u2212' : '') + i.replace(/\B(?=(\d{3})+(?!\d))/g, ',') + (f ? '.' + f : '');
}

// ── Checking the writer's chart data ────────────────────────────────────────────────────────────
// Returns {chart} (cleaned, safe to draw) or {error} in words the writer can act on.
export function normalizeChart(raw) {
  if (!raw || typeof raw !== 'object' || Array.isArray(raw)) return { error: 'the chart is missing or is not a JSON object' };
  const type = String(raw.type || '').toLowerCase();
  if (!CHART_TYPES.includes(type)) return { error: `the chart type must be one of ${CHART_TYPES.join(', ')}` };
  const [lo, hi] = LIMITS[type];
  const inRows = Array.isArray(raw.rows) ? raw.rows : [];
  if (inRows.length < lo || inRows.length > hi) return { error: `a ${type} chart needs ${lo} to ${hi} rows; this one has ${inRows.length}` };
  const rows = [];
  for (const r of inRows) {
    const label = clean(r?.label, 28);
    if (!label) return { error: 'every chart row needs a label' };
    if (type === 'compare') {
      if (!isNum(r.a) || !isNum(r.b)) return { error: `the row "${label}" needs numeric a and b values` };
      rows.push({ label, a: r.a, b: r.b });
    } else {
      if (!isNum(r.value)) return { error: `the row "${label}" needs a numeric value` };
      rows.push({ label, value: r.value });
    }
  }
  if (type !== 'line') {
    const seen = new Set();
    for (const r of rows) { const k = r.label.toLowerCase(); if (seen.has(k)) return { error: `the label "${r.label}" appears twice in the chart` }; seen.add(k); }
  }
  const vals = type === 'compare' ? rows.flatMap(r => [r.a, r.b]) : rows.map(r => r.value);
  if (new Set(vals).size < 2) return { error: 'every value in the chart is the same, so it shows nothing' };
  let names = [];
  if (type === 'compare') {
    names = (Array.isArray(raw.names) ? raw.names : []).map(n => clean(n, 16));
    if (names.length !== 2 || names.some(n => !n)) return { error: 'a compare chart needs "names" for its two series, for example ["Dec. 2025","Dec. 2026"]' };
  }
  const decimals = Number.isInteger(raw.decimals) && raw.decimals >= 0 && raw.decimals <= 6 ? raw.decimals : Math.max(...vals.map(decimalsOf));
  const chart = {
    type, rows, names, decimals,
    title: clean(raw.title, 80), headline: clean(raw.headline, 40), subtitle: clean(raw.subtitle, 70),
    unit: clean(raw.unit, 24), asof: clean(raw.asof, 24), noun: clean(raw.noun, 20).toLowerCase(), highlight: clean(raw.highlight, 28),
  };
  if (chart.title.length < 6) return { error: 'the chart needs a title of at least 6 characters' };
  if (chart.headline.length > 14) return { error: `the chart headline "${chart.headline}" is longer than 14 characters; give just the key figure, such as "$24.5B" or "3.1%"` };
  if (type !== 'line' && !/^[a-z][a-z -]*$/.test(chart.noun)) return { error: 'the chart needs a "noun" for what its rows are, in lower-case plural words such as "series" or "banks"' };
  if (chart.highlight && !rows.some(r => r.label.toLowerCase() === chart.highlight.toLowerCase())) chart.highlight = '';
  return { chart };
}

// ── Counts and extremes, computed here so the writer never counts by hand ───────────────────────
export const PLACEHOLDERS = ['rows', 'zero', 'positive', 'negative', 'up', 'down', 'max_label', 'max_value', 'min_label', 'min_value', 'first_value', 'last_value', 'change'];
export function chartFacts(c) {
  const d = c.decimals, main = c.type === 'compare' ? c.rows.map(r => r.b) : c.rows.map(r => r.value);
  let mx = 0, mn = 0;
  main.forEach((v, i) => { if (v > main[mx]) mx = i; if (v < main[mn]) mn = i; });
  const f = {
    rows: String(c.rows.length),
    zero: String(main.filter(v => v === 0).length), positive: String(main.filter(v => v > 0).length), negative: String(main.filter(v => v < 0).length),
    max_label: c.rows[mx].label, max_value: fmt(main[mx], d), min_label: c.rows[mn].label, min_value: fmt(main[mn], d),
    first_value: fmt(main[0], d), last_value: fmt(main[main.length - 1], d), change: fmt(main[main.length - 1] - main[0], d),
  };
  if (c.type === 'compare') { f.up = String(c.rows.filter(r => r.b > r.a).length); f.down = String(c.rows.filter(r => r.b < r.a).length); }
  return f;
}
// Replace {{name}} with its computed value. `unknown` lists names that are not available for this chart.
export function fillPlaceholders(text, facts) {
  const unknown = new Set();
  let out = String(text ?? '').replace(/\{\{\s*([A-Za-z_]+)\s*\}\}/g, (m, k) => {
    const key = k.toLowerCase();
    if (Object.prototype.hasOwnProperty.call(facts, key)) return facts[key];
    unknown.add(key); return m;
  });
  if (/\{\{|\}\}/.test(out.replace(/\{\{\s*[A-Za-z_]+\s*\}\}/g, ''))) unknown.add('(malformed)');
  return { text: out, unknown: [...unknown] };
}

// A count of "the others", "N of the M" or "all N" things in the chart, written by hand. Those are the counts that can
// silently go wrong when a row is overlooked; the writer is told to use {{zero}}, {{rows}} and the like instead.
const NUM = '(?:\\d+|one|two|three|four|five|six|seven|eight|nine|ten|eleven|twelve|thirteen|fourteen|fifteen|sixteen|seventeen|eighteen|nineteen|twenty)';
export function handCounts(text, noun) {
  const base = String(noun || '').trim().split(/\s+/).pop().replace(/[^a-z]/g, '').replace(/(?:ies|s)$/, '');
  if (base.length < 3) return [];
  const n = `${base}(?:s|ies|y)?`, w = '(?:[a-z-]+\\s+){0,2}';
  const res = [
    new RegExp(`\\b${NUM}\\s+(?:other|remaining|further|additional|more)\\s+${w}${n}\\b`, 'gi'),
    new RegExp(`\\b${NUM}\\s+of\\s+(?:the\\s+)?${NUM}\\s+${w}${n}\\b`, 'gi'),
    new RegExp(`\\ball\\s+${NUM}\\s+${w}${n}\\b`, 'gi'),
  ];
  const hits = [];
  for (const re of res) for (const m of String(text ?? '').matchAll(re)) hits.push(m[0]);
  return [...new Set(hits)].slice(0, 3);
}

// ── Does the article stand behind the chart? ────────────────────────────────────────────────────
const numbersIn = text => {
  const s = new Set();
  for (const m of String(text ?? '').matchAll(/(?<![\w.])\$?\d[\d,]*(?:\.\d+)?/g)) { const v = Number(m[0].replace(/[$,]/g, '')); if (Number.isFinite(v)) s.add(v); }
  return s;
};
// The chart may carry more figures than the prose repeats, but the prose must state at least half of them (and a line's
// first and last), name at least half of the rows, and state the chart's headline figure. The checker verifies the rest.
export function chartGrounding(c, pool) {
  const out = [], nums = numbersIn(pool), low = String(pool ?? '').toLowerCase(), d = c.decimals;
  const stated = v => v === 0 || nums.has(Math.abs(v));
  const half = k => Math.max(2, Math.ceil(k / 2));
  if (c.type === 'line') {
    const first = c.rows[0].value, last = c.rows[c.rows.length - 1].value;
    if (!stated(first) || !stated(last)) out.push(`the first and last values of the chart (${fmt(first, d)} and ${fmt(last, d)}) must both be stated in the article`);
  } else {
    const vs = c.type === 'compare' ? c.rows.flatMap(r => [r.a, r.b]) : c.rows.map(r => r.value);
    const got = vs.filter(stated).length;
    if (got < half(vs.length)) out.push(`only ${got} of the chart's ${vs.length} values are stated in the article; at least ${half(vs.length)} must be`);
    const named = c.rows.filter(r => low.includes(r.label.toLowerCase())).length;
    if (named < half(c.rows.length)) out.push(`only ${named} of the chart's ${c.rows.length} row labels appear in the article; at least ${half(c.rows.length)} must`);
  }
  if (/\d/.test(c.headline)) { const hn = [...numbersIn(c.headline)]; if (hn.length && !hn.some(x => nums.has(x))) out.push(`the chart's headline figure "${c.headline}" is not stated in the article`); }
  return out;
}

// ── Drawing ─────────────────────────────────────────────────────────────────────────────────────
const FF = '-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif';
const K = { ink: '#4a5568', label: '#56585b', soft: '#8895a3', grid: '#ececec', axis: '#c8ced6', bar: '#4a5568', neg: '#9ca3af', hi: '#1a3560', gold: '#e8a825', pill: '#111111', prior: '#b9c0cb' };
const r1 = x => Math.round(x * 10) / 10;
const txt = (x, y, s, o = {}) => `<text x="${r1(x)}" y="${r1(y)}" text-anchor="${o.a || 'start'}" font-size="${o.s || 12}" font-family="${FF}" fill="${o.f || K.label}"${o.w ? ` font-weight="${o.w}"` : ''}>${esc(s)}</text>`;
const ln = (x1, y1, x2, y2, stroke, w = 1, dash) => `<line x1="${r1(x1)}" y1="${r1(y1)}" x2="${r1(x2)}" y2="${r1(y2)}" stroke="${stroke}" stroke-width="${w}"${dash ? ` stroke-dasharray="${dash}"` : ''}/>`;
const cut = (s, n) => (s.length > n ? s.slice(0, n - 1) + '\u2026' : s);

function niceTicks(lo, hi, count = 4) {
  const span = hi - lo || 1, raw = span / count, mag = Math.pow(10, Math.floor(Math.log10(raw))), n = raw / mag;
  const step = (n < 1.5 ? 1 : n < 3 ? 2 : n < 7 ? 5 : 10) * mag, ticks = [];
  for (let v = Math.ceil(lo / step - 1e-9) * step; v <= hi + step * 1e-9 && ticks.length < 12; v += step) ticks.push(+v.toFixed(10));
  return { ticks, step };
}
const tickDecimals = step => Math.min(6, Math.max(0, -Math.floor(Math.log10(step) + 1e-9)));
const pillRect = (x, y, w, h = 18) => `<rect x="${r1(x)}" y="${r1(y)}" width="${r1(w)}" height="${h}" rx="3" fill="${K.gold}"/>`;
const aria = (c, parts) => esc(`${c.title}. ${parts.join('; ')}`);

function barsSvg(c) {
  const W = 500, n = c.rows.length, dense = n > 8, rowH = dense ? 26 : 32, barH = dense ? 14 : 18, d = c.decimals;
  const vals = c.rows.map(r => r.value), lo = Math.min(0, ...vals), hi = Math.max(0, ...vals);
  const labelW = Math.max(56, Math.min(180, Math.max(...c.rows.map(r => Math.min(r.label.length, 27))) * 6.9 + 14));
  const valW = Math.max(...vals.map(v => fmt(v, d).length)) * 7.4 + 18;
  const x0 = labelW + 10 + (lo < 0 ? valW : 0), x1 = W - (hi > 0 ? valW : 14);
  const xs = v => x0 + (v - lo) / (hi - lo || 1) * (x1 - x0), xz = xs(0);
  const top = 12, plotH = n * rowH, H = top + plotH + 30;
  const { ticks, step } = niceTicks(lo, hi, 4), td = tickDecimals(step);
  const star = c.highlight ? c.rows.findIndex(r => r.label.toLowerCase() === c.highlight.toLowerCase()) : vals.indexOf(Math.max(...vals));
  const g = [];
  for (const v of ticks) { const x = xs(v); g.push(ln(x, top, x, top + plotH, v === 0 ? K.axis : K.grid), txt(x, top + plotH + 18, fmt(v, td), { a: 'middle', s: 11.5, f: K.soft })); }
  c.rows.forEach((r, i) => {
    const cy = top + i * rowH + rowH / 2, v = r.value, xv = xs(v), s = fmt(v, d);
    g.push(txt(labelW, cy + 4, cut(r.label, 27), { a: 'end', s: 13 }));
    g.push(`<rect x="${r1(Math.min(xz, xv))}" y="${r1(cy - barH / 2)}" width="${r1(Math.max(1.5, Math.abs(xv - xz)))}" height="${barH}" rx="1" fill="${i === star ? K.hi : v < 0 ? K.neg : K.bar}"/>`);
    const right = v >= 0, tx = right ? xv + 7 : xv - 7;
    if (n <= 4 || i === star) {
      const pw = s.length * 7.4 + 14, px = right ? tx - 7 : tx - pw + 7;
      g.push(pillRect(px, cy - 9, pw), txt(px + pw / 2, cy + 4, s, { a: 'middle', s: 12.5, f: K.pill, w: 700 }));
    } else g.push(txt(tx, cy + 4, s, { a: right ? 'start' : 'end', s: 12, f: K.ink, w: 700 }));
  });
  return `<svg viewBox="0 0 ${W} ${H}" width="100%" role="img" aria-label="${aria(c, c.rows.map(r => `${r.label}: ${fmt(r.value, d)}`))}">${g.join('')}</svg>`;
}

function compareSvg(c) {
  const W = 500, n = c.rows.length, rowH = 46, barH = 13, d = c.decimals;
  const vals = c.rows.flatMap(r => [r.a, r.b]), lo = Math.min(0, ...vals), hi = Math.max(0, ...vals);
  const labelW = Math.max(56, Math.min(180, Math.max(...c.rows.map(r => Math.min(r.label.length, 27))) * 6.9 + 14));
  const valW = Math.max(...vals.map(v => fmt(v, d).length)) * 7 + 16;
  const x0 = labelW + 10 + (lo < 0 ? valW : 0), x1 = W - (hi > 0 ? valW : 14);
  const xs = v => x0 + (v - lo) / (hi - lo || 1) * (x1 - x0), xz = xs(0);
  const top = 34, plotH = n * rowH, H = top + plotH + 30;
  const { ticks, step } = niceTicks(lo, hi, 4), td = tickDecimals(step);
  const star = c.highlight ? c.rows.findIndex(r => r.label.toLowerCase() === c.highlight.toLowerCase()) : -1;
  const g = [`<rect x="${x0}" y="8" width="11" height="11" fill="${K.prior}"/>`, txt(x0 + 17, 18, c.names[0], { s: 12 }),
    `<rect x="${r1(x0 + 24 + c.names[0].length * 6.6 + 14)}" y="8" width="11" height="11" fill="${K.bar}"/>`, txt(x0 + 24 + c.names[0].length * 6.6 + 31, 18, c.names[1], { s: 12 })];
  for (const v of ticks) { const x = xs(v); g.push(ln(x, top, x, top + plotH, v === 0 ? K.axis : K.grid), txt(x, top + plotH + 18, fmt(v, td), { a: 'middle', s: 11.5, f: K.soft })); }
  const bar = (v, y, fill, w, bold) => {
    const xv = xs(v), right = v >= 0;
    return `<rect x="${r1(Math.min(xz, xv))}" y="${r1(y)}" width="${r1(Math.max(1.5, Math.abs(xv - xz)))}" height="${barH}" rx="1" fill="${fill}"/>` +
      txt(right ? xv + 6 : xv - 6, y + barH - 2.5, fmt(v, d), { a: right ? 'start' : 'end', s: 11.5, f: bold ? K.ink : K.label, w: bold ? 700 : 0 });
  };
  c.rows.forEach((r, i) => {
    const cy = top + i * rowH + rowH / 2;
    g.push(txt(labelW, cy + 4, cut(r.label, 27), { a: 'end', s: 13 }), bar(r.a, cy - barH - 1.5, K.prior, 0, false), bar(r.b, cy + 1.5, i === star ? K.hi : K.bar, 0, true));
  });
  return `<svg viewBox="0 0 ${W} ${H}" width="100%" role="img" aria-label="${aria(c, c.rows.map(r => `${r.label}: ${c.names[0]} ${fmt(r.a, d)}, ${c.names[1]} ${fmt(r.b, d)}`))}">${g.join('')}</svg>`;
}

function lineSvg(c) {
  const W = 500, H = 300, m = { l: 58, r: 46, t: 30, b: 42 }, d = c.decimals;
  const vals = c.rows.map(r => r.value), n = vals.length, lo = Math.min(...vals), hi = Math.max(...vals);
  const pad = (hi - lo) * 0.14 || Math.abs(hi) * 0.05 || 1;
  const yMin = lo >= 0 && lo - pad < 0 ? 0 : lo - pad, yMax = hi + pad;
  const xs = i => m.l + (n === 1 ? 0 : i / (n - 1)) * (W - m.l - m.r), ys = v => m.t + (yMax - v) / (yMax - yMin) * (H - m.t - m.b);
  const { ticks, step } = niceTicks(yMin, yMax, 4), td = Math.max(tickDecimals(step), 0), base = H - m.b;
  const g = [];
  for (const v of ticks) g.push(ln(m.l, ys(v), W - m.r, ys(v), K.grid), txt(m.l - 8, ys(v) + 4, fmt(v, td), { a: 'end', s: 11.5, f: K.soft }));
  g.push(ln(m.l, base, W - m.r, base, K.axis));
  const pts = vals.map((v, i) => `${r1(xs(i))} ${r1(ys(v))}`);
  g.push(`<path d="M${r1(xs(0))} ${r1(base)} L${pts.join(' L')} L${r1(xs(n - 1))} ${r1(base)} Z" fill="${K.hi}" opacity="0.08"/>`);
  g.push(`<path d="M${pts.join(' L')}" fill="none" stroke="${K.hi}" stroke-width="2.25" stroke-linejoin="round" stroke-linecap="round"/>`);
  const marks = new Set([0, n - 1, vals.indexOf(hi), vals.indexOf(lo)]);
  for (const i of marks) g.push(`<circle cx="${r1(xs(i))}" cy="${r1(ys(vals[i]))}" r="${i === n - 1 ? 4.2 : 3.2}" fill="${K.hi}" stroke="#ffffff" stroke-width="1.5"/>`);
  const s = fmt(vals[n - 1], d), pw = s.length * 7.4 + 14, px = Math.min(W - pw - 4, Math.max(m.l, xs(n - 1) - pw / 2)), py = Math.max(2, ys(vals[n - 1]) - 28);
  g.push(pillRect(px, py, pw), txt(px + pw / 2, py + 13, s, { a: 'middle', s: 12.5, f: K.pill, w: 700 }));
  const every = Math.max(1, Math.ceil((n - 1) / 5)), idx = [];
  for (let i = 0; i < n; i += every) idx.push(i);
  if (idx[idx.length - 1] !== n - 1) { if (n - 1 - idx[idx.length - 1] < every * 0.6) idx.pop(); idx.push(n - 1); }
  for (const i of idx) g.push(txt(xs(i), base + 18, cut(c.rows[i].label, 12), { a: i === 0 ? 'start' : i === n - 1 ? 'end' : 'middle', s: 11, f: K.soft }));
  return `<svg viewBox="0 0 ${W} ${H}" width="100%" role="img" aria-label="${aria(c, c.rows.map(r => `${r.label}: ${fmt(r.value, d)}`))}">${g.join('')}</svg>`;
}

// The finished card. `opts.source` is the publishers' names for the italic line under the chart.
export function renderChart(raw, opts = {}) {
  const { chart } = normalizeChart(raw);
  if (!chart) return '';
  const svg = chart.type === 'line' ? lineSvg(chart) : chart.type === 'compare' ? compareSvg(chart) : barsSvg(chart);
  const head = [`<span style="font-size:13px;font-weight:700;color:#111;letter-spacing:0.02em;">${esc(chart.title.toUpperCase())}</span>`];
  if (chart.headline) head.push(`<span style="font-size:20px;font-weight:700;color:#111;">${esc(chart.headline)}</span>`);
  if (chart.subtitle) head.push(`<span style="font-size:13px;color:#6b7280;">${esc(chart.subtitle.toUpperCase())}</span>`);
  const tag = [chart.unit, chart.asof].filter(Boolean).join(' \u00b7 ');
  if (tag) head.push(`<span style="font-size:11px;color:#888;margin-left:auto;">${esc(tag.toUpperCase())}</span>`);
  const src = opts.source ? `<div style="font-family:${FF};font-size:10px;color:#888;padding:4px 14px 10px;font-style:italic;">Sources: ${esc(opts.source)}</div>` : '';
  return `<div class="hdq-chart">\n<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:${FF};">\n` +
    `<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">${head.join('')}</div>\n` +
    `<div style="padding:12px 14px 8px;">${svg}</div>\n${src}</div>\n</div>`;
}
