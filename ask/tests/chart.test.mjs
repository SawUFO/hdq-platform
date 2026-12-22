// Run with:  node --test ask/tests/*.test.mjs
// The Fund Intel chart: what the writer may supply, what the code counts for it, and the card it draws.
import test from 'node:test';
import assert from 'node:assert/strict';
import { normalizeChart, renderChart, chartFacts, fillPlaceholders, handCounts, chartGrounding, fmt, PLACEHOLDERS } from '../rn-chart.js';

const bars = (over = {}) => ({ type: 'bars', title: 'Distributions by series', headline: '$0.012', subtitle: 'The largest is A', unit: '$ per unit', asof: 'Dec. 21, 2026', noun: 'series', decimals: 3,
  rows: [{ label: 'A', value: 0.012 }, { label: 'B', value: 0 }, { label: 'C', value: 0.004 }, { label: 'D', value: 0 }], ...over });
const line = (over = {}) => ({ type: 'line', title: 'Share of new vehicle sales', headline: '15.8%', subtitle: 'Up on the year', unit: '% of sales', asof: 'Sept. 2026', decimals: 1,
  rows: [7.7, 8.8, 10.1, 8.9, 11.3].map((value, i) => ({ label: `M${i + 1}`, value })), ...over });
const compare = (over = {}) => ({ type: 'compare', title: 'Inflation, year over year', headline: '3.1%', subtitle: 'Headline and core', unit: '%', asof: 'Sept. 2026', noun: 'measures', names: ['August', 'September'],
  rows: [{ label: 'Headline', a: 3.0, b: 3.1 }, { label: 'Trim', a: 1.9, b: 1.8 }, { label: 'Median', a: 2.0, b: 1.9 }], ...over });

test('normalizeChart accepts each shape and is idempotent', () => {
  for (const c of [bars(), line(), compare()]) {
    const r = normalizeChart(c);
    assert.ok(r.chart, JSON.stringify(r));
    assert.deepEqual(normalizeChart(r.chart).chart, r.chart);
  }
  assert.equal(normalizeChart(bars()).chart.decimals, 3);
  assert.equal(normalizeChart(bars({ decimals: undefined })).chart.decimals, 3);   // read from the values when not given
  assert.equal(normalizeChart(compare()).chart.names.length, 2);
});

test('normalizeChart says what is wrong in words the writer can act on', () => {
  const cases = [
    [null, /missing/], [[], /missing/], [bars({ type: 'pie' }), /type must be/],
    [bars({ rows: bars().rows.slice(0, 2) }), /needs 3 to 12 rows/],
    [bars({ rows: Array.from({ length: 13 }, (_, i) => ({ label: 'L' + i, value: i })) }), /needs 3 to 12 rows/],
    [line({ rows: line().rows.slice(0, 3) }), /needs 4 to 24 rows/],
    [compare({ rows: compare().rows.slice(0, 1) }), /needs 2 to 8 rows/],
    [bars({ rows: [{ label: 'A', value: 1 }, { label: 'B', value: 'x' }, { label: 'C', value: 2 }] }), /numeric value/],
    [bars({ rows: [{ label: 'A', value: 1 }, { label: 'B', value: Infinity }, { label: 'C', value: 2 }] }), /numeric value/],
    [bars({ rows: [{ label: '', value: 1 }, { label: 'B', value: 2 }, { label: 'C', value: 3 }] }), /needs a label/],
    [bars({ rows: [{ label: 'A', value: 1 }, { label: 'a', value: 2 }, { label: 'C', value: 3 }] }), /appears twice/],
    [bars({ rows: [{ label: 'A', value: 5 }, { label: 'B', value: 5 }, { label: 'C', value: 5 }] }), /shows nothing/],
    [compare({ names: ['Only one'] }), /names/],
    [compare({ rows: [{ label: 'A', a: 1 }, { label: 'B', a: 1, b: 2 }] }), /numeric a and b/],
    [bars({ headline: '$24.5 billion in assets' }), /longer than 14/],
    [bars({ title: 'x' }), /title/],
    [bars({ noun: undefined }), /noun/], [bars({ noun: 'Series 2!' }), /noun/],
  ];
  for (const [input, re] of cases) { const r = normalizeChart(input); assert.ok(r.error && re.test(r.error), `${JSON.stringify(input)?.slice(0, 80)} -> ${JSON.stringify(r)}`); }
});

test('normalizeChart cleans text and drops an unknown highlight', () => {
  const r = normalizeChart(bars({ title: 'A <script>alert(1)</script> title', rows: [{ label: 'X'.repeat(60), value: 1 }, { label: 'B"><img src=x>', value: 2 }, { label: 'C', value: 3 }], highlight: 'nobody' })).chart;
  assert.ok(!/[<>]/.test(JSON.stringify(r)));
  assert.equal(r.rows[0].label.length, 28);
  assert.equal(r.highlight, '');
  assert.equal(normalizeChart(bars({ highlight: 'c' })).chart.highlight, 'c');
});

test('fmt uses thousands separators, a true minus and no negative zero', () => {
  assert.equal(fmt(1234567.891, 2), '1,234,567.89');
  assert.equal(fmt(-3.4, 1), '\u22123.4');
  assert.equal(fmt(-0.04, 1), '0.0');
  assert.equal(fmt(0, 0), '0');
  assert.equal(fmt(0.00061, 5), '0.00061');
});

test('chartFacts counts and ranks from the rows, never from the writer', () => {
  const f = chartFacts(normalizeChart(bars()).chart);
  assert.deepEqual([f.rows, f.zero, f.positive, f.negative], ['4', '2', '2', '0']);
  assert.deepEqual([f.max_label, f.max_value, f.min_label, f.min_value], ['A', '0.012', 'B', '0.000']);
  const g = chartFacts(normalizeChart(compare()).chart);          // compare uses the second series
  assert.deepEqual([g.rows, g.up, g.down, g.max_label, g.max_value, g.first_value, g.last_value, g.change], ['3', '1', '2', 'Headline', '3.1', '3.1', '1.9', '\u22121.2']);
  const l = chartFacts(normalizeChart(line()).chart);
  assert.deepEqual([l.first_value, l.last_value, l.change, l.max_label], ['7.7', '11.3', '3.6', 'M5']);
  assert.ok(!('up' in f) && !('down' in f), 'up and down exist for compare charts only');
  for (const k of Object.keys(g)) assert.ok(PLACEHOLDERS.includes(k), k);
});

test('fillPlaceholders fills what exists and reports what does not', () => {
  const facts = chartFacts(normalizeChart(bars()).chart);
  const ok = fillPlaceholders('{{zero}} of the {{ rows }} series paid nothing; top was {{MAX_LABEL}}.', facts);
  assert.equal(ok.text, '2 of the 4 series paid nothing; top was A.');
  assert.deepEqual(ok.unknown, []);
  const bad = fillPlaceholders('{{up}} rose, {{bogus}} fell, {{rows', facts);
  assert.deepEqual(bad.unknown.sort(), ['(malformed)', 'bogus', 'up']);
  assert.equal(fillPlaceholders('plain text', facts).text, 'plain text');
});

test('handCounts finds counts the writer typed, and leaves placeholders alone', () => {
  const hits = t => handCounts(t, 'series');
  assert.equal(hits('Three of the nine series paid nothing.').length, 1);
  assert.equal(hits('Five of the 9 series dropped.').length, 1);
  assert.equal(hits('All 9 series are listed.').length, 1);
  assert.equal(hits('The six other series were flat.').length, 1);
  assert.equal(hits('Two remaining ETF series rose.').length, 1);
  assert.deepEqual(hits('{{zero}} of the {{rows}} series paid nothing.'), []);
  assert.deepEqual(hits('The index rose in nine sessions.'), []);
  assert.deepEqual(handCounts('Three of the nine series', ''), []);
  assert.equal(handCounts('Four of the six banks cut rates.', 'banks').length, 1);
  assert.equal(handCounts('Two of the three companies', 'companies').length, 1);
});

test('chartGrounding makes the article stand behind what is plotted', () => {
  const c = normalizeChart(bars()).chart;
  const text = 'A paid $0.012 and C paid $0.004. B and D paid nothing. The largest payment was $0.012.';
  assert.deepEqual(chartGrounding(c, text), []);
  assert.ok(chartGrounding(c, 'Nothing here.').length >= 2);
  assert.ok(chartGrounding(c, 'A paid $0.012. B and D paid nothing.').length === 0);
  assert.match(chartGrounding(normalizeChart(bars({ headline: '$9.9' })).chart, text).join(), /headline figure/);
  const l = normalizeChart(line()).chart;
  assert.ok(chartGrounding(l, 'The share was 7.7% at first and 11.3% at the end. It reached 15.8%.').length === 0);
  assert.match(chartGrounding(l, 'The share was 7.7% at first.').join(), /first and last/);
  const cmp = normalizeChart(compare()).chart;
  assert.deepEqual(chartGrounding(cmp, 'Headline rose to 3.1% from 3.0%; Trim fell to 1.8% from 1.9%; Median 1.9% from 2.0%.'), []);
});

test('renderChart draws the HDQ card as plain SVG with no script', () => {
  for (const c of [bars(), line(), compare()]) {
    const html = renderChart(c, { source: 'Reuters, Bank of Canada' });
    assert.ok(html.startsWith('<div class="hdq-chart">'), html.slice(0, 60));
    for (const needle of ['background:#f5f5f5', 'border:1px solid #d0d0d0', '<svg viewBox=', 'role="img"', 'aria-label=', 'Sources: Reuters, Bank of Canada', 'font-style:italic'])
      assert.ok(html.includes(needle), needle);
    assert.ok(!/<script|\son\w+=|javascript:|NaN|undefined|Infinity/i.test(html), 'no script and no stray values');
    assert.ok(html.includes(c.title.toUpperCase().slice(0, 12)));
  }
  assert.ok(renderChart(bars()).includes('#e8a825'), 'a gold value pill on the lead bar');
  assert.ok(renderChart(compare()).includes('>August<') && renderChart(compare()).includes('>September<'));
  assert.ok(renderChart(line()).includes('<path d="M'));
});

test('renderChart escapes hostile text and draws nothing for bad data', () => {
  const hostile = '"><script>alert(1)</script><img src=x onerror=alert(2)>';
  const html = renderChart({ ...bars(), title: 'Safe title ' + hostile, subtitle: hostile, unit: hostile, rows: [{ label: hostile, value: 1 }, { label: 'B', value: 2 }, { label: 'C', value: 3 }] }, { source: hostile });
  // Every tag is one we drew, every attribute is quoted, none is an event handler, and nothing is left outside a tag.
  const tagRe = /<\/?([a-z0-9]+)((?:\s+[a-z0-9:-]+="[^"]*")*)\s*\/?>/gi, allowed = new Set(['div', 'span', 'svg', 'text', 'line', 'rect', 'path', 'circle']);
  for (const m of html.matchAll(tagRe)) {
    assert.ok(allowed.has(m[1].toLowerCase()), 'unexpected element ' + m[1]);
    for (const a of m[2].matchAll(/\s+([a-z0-9:-]+)="/gi)) assert.ok(!/^on/i.test(a[1]), 'event handler ' + a[1]);
  }
  assert.ok(!/[<>]/.test(html.replace(tagRe, '')), 'stray angle bracket');
  for (const bad of [undefined, null, 'x', {}, bars({ rows: [] }), bars({ type: 'x' })]) assert.equal(renderChart(bad), '');
});

test('negative values, a zero and wide labels still draw sensibly', () => {
  const html = renderChart({ type: 'bars', title: 'Weekly returns', headline: '+0.5%', subtitle: 'x', unit: '%', asof: 'Nov. 6', noun: 'indexes', decimals: 1,
    rows: [{ label: 'S&P/TSX', value: 0.5 }, { label: 'Nasdaq Composite Index with a long name', value: -3.4 }, { label: 'Flat', value: 0 }] });
  assert.ok(html.includes('\u22123.4') && html.includes('#9ca3af'), 'a grey bar and a true minus');
  assert.ok(html.includes('S&amp;P/TSX') && html.includes('\u2026'), 'ampersand escaped, long label cut');
  assert.ok(!/NaN/.test(html));
});

test('a lot of random charts always draw', () => {
  let seed = 7; const rnd = () => (seed = (seed * 16807) % 2147483647) / 2147483647;
  for (let i = 0; i < 300; i++) {
    const type = ['bars', 'line', 'compare'][i % 3];
    const n = type === 'bars' ? 3 + Math.floor(rnd() * 10) : type === 'line' ? 4 + Math.floor(rnd() * 20) : 2 + Math.floor(rnd() * 6);
    const scale = [0.001, 1, 100, 1e6][Math.floor(rnd() * 4)], shift = rnd() < 0.5 ? 0 : -scale / 2;
    const val = () => +(rnd() * scale + shift).toFixed(4);
    const rows = Array.from({ length: n }, (_, k) => type === 'compare' ? { label: 'Row ' + k, a: val(), b: val() } : { label: 'Row ' + k, value: val() });
    const html = renderChart({ type, title: 'Random chart ' + i, headline: '1', subtitle: 's', unit: 'u', asof: 'x', noun: 'rows', names: ['A', 'B'], rows });
    if (!html) continue;   // all equal by chance is rejected, which is fine
    assert.ok(!/NaN|undefined|Infinity/.test(html), `${type} ${i}`);
  }
});
