// Run with:  node --test ask/tests/*.test.mjs
import test from 'node:test';
import assert from 'node:assert/strict';
import crypto from 'node:crypto';
import { cleanTopic, cleanAngle, angleKey, writerUser, topicKey, mdToHtml, parseFields, digest, check, buildArticle, publisherName, registrable, CFG, torontoStamp, writerSystem, verifyUser, independence, subjectTokens, repairUser, repairProblem, articleXml, MSG_RELIABLE, MSG_CHECKS, MSG_TOGETHER } from '../rn.js';
import { rig, writeReply, verifyReply, articleText, makeBody, searchBlocks, citedText, ORIGIN, CHART } from './helpers.mjs';
import { SAMPLES } from '../rn-style.js';

const PASS = verifyReply('<verdict>PASS</verdict>');
const DAY = Date.UTC(2026, 11, 21, 23, 0, 0);   // 18:00 in Toronto on 2026-12-21

// ── Pure functions ──────────────────────────────────────────────────────────────────────────────
test('cleanTopic accepts plain topics and rejects the rest', () => {
  assert.equal(cleanTopic('  small   caps ').topic, 'small caps');
  assert.equal(cleanTopic('Canadian bank dividends').ok, true);
  for (const bad of ['', 'ab', 'x'.repeat(161), 'see https://evil.example', 'a <script>alert(1)</script> b', 'mail me@x.com now', 'back`tick`s'])
    assert.equal(cleanTopic(bad).ok, false, bad);
  assert.equal(cleanTopic('line\nbreak\u0000here').topic, 'line break here');
});

test('topicKey treats reworded requests for the same topic alike', () => {
  assert.equal(topicKey('small caps'), topicKey('What are small caps doing right now?'));
  assert.equal(topicKey('Small-Cap stocks'), topicKey('small cap stocks'));
  assert.notEqual(topicKey('small caps'), topicKey('large caps'));
  assert.ok(topicKey('the') .length > 0);
});

test('mdToHtml escapes everything, drops links, keeps structure', () => {
  const html = mdToHtml('## Head <b>x</b>\n\nA **bold** and *em* with [a link](https://evil.example) <script>alert(1)</script>.\n\n- one\n- two\n\n1. first\n2. second');
  assert.ok(html.includes('<h2>Head &lt;b&gt;x&lt;/b&gt;</h2>'));
  assert.ok(html.includes('<strong>bold</strong>') && html.includes('<em>em</em>'));
  assert.ok(!html.includes('<script') && !html.includes('<a ') && !html.includes('evil.example'));
  assert.ok(html.includes('<ul><li>one</li><li>two</li></ul>') && html.includes('<ol><li>first</li><li>second</li></ol>'));
  assert.ok(html.includes('a link'));
});

test('parseFields reads the tagged reply', () => {
  const f = parseFields(articleText());
  assert.match(f.title, /small caps/i);
  assert.equal(f.brief.length, 4);
  assert.deepEqual(f.brief[0], { lead: 'The S&P/TSX SmallCap Index rose 1.2% in the week to December 19.', rest: 'Energy producers rose 3.4%, materials 1.9% and financials 0.8%.' });
  assert.equal(f.kind, 'market');
  assert.equal(f.chart.rows.length, 4);
  assert.equal(f.chartError, '');
  assert.equal(f.numbers.length, 3);
  assert.equal(f.tags, 'entity:bank-of-canada,theme:small-caps,theme:interest-rates');
  assert.equal(parseFields('<refuse>Not a finance topic.</refuse>').refuse, 'Not a finance topic.');
  assert.deepEqual(parseFields('<title>x</title><numbers>not json</numbers>').numbers, []);
});

test('digest keeps only the final text, collects citations, domains, searches and errors', () => {
  const blocks = [...searchBlocks(), citedText('<title>Hello</title>')];
  const d = digest(blocks);
  assert.equal(d.text, '<title>Hello</title>');          // not the preamble before the search
  assert.equal(d.searches.length, 1);
  assert.equal(d.results.length, 3);
  assert.deepEqual([...d.domains].sort(), ['bankofcanada.ca', 'cmhc-schl.gc.ca', 'reuters.com']);   // not collapsed to gc.ca
  assert.equal(d.cites.length, 3);
  const err = digest([{ type: 'web_search_tool_result', content: { type: 'web_search_tool_result_error', error_code: 'unavailable' } }]);
  assert.deepEqual(err.errors, ['unavailable']);
});

test('registrable keeps different government and country-suffix sites apart', () => {
  assert.equal(registrable('www150.statcan.gc.ca'), 'statcan.gc.ca');
  assert.notEqual(registrable('statcan.gc.ca'), registrable('cmhc-schl.gc.ca'));
  assert.equal(registrable('www.bbc.co.uk'), 'bbc.co.uk');
  assert.equal(registrable('markets.ft.com'), 'ft.com');
  assert.equal(registrable('www.reuters.com'), 'reuters.com');
  assert.equal(registrable('fin.gov.on.ca'), 'gov.on.ca');
});

test('publisherName maps known hosts and invents a sensible name for others', () => {
  assert.equal(publisherName('https://www.reuters.com/x'), 'Reuters');
  assert.equal(publisherName('https://www150.statcan.gc.ca/n1/daily'), 'Statistics Canada');
  assert.equal(publisherName('https://some-paper.co.uk/a'), 'Some-paper');
});

function cleanBits() {
  const f = parseFields(articleText());
  const dg = digest([...searchBlocks(), citedText(articleText())]);
  return { f, dg };
}

test('check passes a clean article', () => {
  const { f, dg } = cleanBits();
  const c = check(f, dg, CFG.WORDS, 'small caps');
  assert.deepEqual(c.hard, []);
});

test('check rejects each kind of house-rule breach', () => {
  const cases = [
    ['em dash', o => { o.body = o.body.replace('modest amount', 'modest \u2014 amount'); }, /em dash/],
    ['speaks to you', o => { o.body = o.body + '\n\nYou may want to look at this.'; }, /you/],
    ['advice to clients', o => { o.body = o.body + '\n\nClients should buy small caps now.'; }, /(tells readers|buy\/sell)/],
    ['recommendation', o => { o.body = o.body + '\n\nWe recommend a closer look.'; }, /recommendation/],
    ['call to action', o => { o.body = o.body + '\n\nContact us to learn more.'; }, /call to action/],
    ['vague attribution', o => { o.body = o.body + '\n\nSome analysts believe the rally will continue.'; }, /vague attribution/],
    ['vague attribution 2', o => { o.body = o.body + '\n\nExperts say it is early.'; }, /vague attribution/],
    ['exclamation', o => { o.dek = o.dek.replace('rose', 'rose!'); }, /exclamation/],
    ['question headline', o => { o.title = 'Are Canadian small caps about to break out again this week?'; }, /question/],
    ['short body', o => { o.body = makeBody(200); }, /words/],
    ['long body', o => { o.body = makeBody(1200); }, /words/],
    ['long quote', o => { o.body = o.body + '\n\nThe bank said "the committee judged that the balance of risks had shifted toward a weaker outlook for growth over the coming year" in its note.'; }, /quotation/],
    ['too few numbers', o => { o.numbers = JSON.stringify([{ value: '1%', label: 'x' }]); }, /key numbers/],
    ['no headings', o => { o.body = o.body.replace(/^## .*$/gm, ''); }, /headings/],
  ];
  for (const [name, mutate, re] of cases) {
    const o = { title: 'Canadian small caps gain 1.2% in a week as the Bank of Canada holds its rate at 2.25%',
      dek: 'The S&P/TSX SmallCap Index rose 1.2% in the week to December 19, led by energy producers. The Bank of Canada held its policy rate at 2.25% on December 10.',
      body: makeBody(), numbers: JSON.stringify([{ value: '1.2%', label: 'a' }, { value: '2.25%', label: 'b' }, { value: '245,000', label: 'c' }]) };
    mutate(o);
    const text = articleText(o);
    const f = parseFields(text), dg = digest([...searchBlocks(), citedText(text)]);
    const c = check(f, dg, CFG.WORDS, 'small caps');
    assert.ok(c.hard.some(h => re.test(h)), `${name}: expected a hard failure matching ${re}, got ${JSON.stringify(c.hard)}`);
  }
});

test('check needs two distinct cited domains and notes figures nobody cited', () => {
  const text = articleText();
  const f = parseFields(text);
  const oneSource = digest([...searchBlocks(), citedText(text, ['https://www.reuters.com/a', 'https://www.reuters.com/b'])]);
  assert.ok(check(f, oneSource).hard.some(h => /distinct cited source/.test(h)));
  const odd = parseFields(articleText({ body: makeBody() + '\n\nThe fund holds 987,654 units across 31 listings.' }));
  const c = check(odd, digest([...searchBlocks(), citedText(articleText())]));
  assert.ok(c.soft.some(s => /987654/.test(s)));
});

test('buildArticle makes the record the site draws', () => {
  const { f, dg } = cleanBits();
  const a = buildArticle(f, dg, DAY, '2026-12-21-canadian-small-caps-abcde');
  assert.equal(a.slug, 'fund-intel/2026-12-21-canadian-small-caps-abcde');
  assert.equal(a.published_at, '2026-12-21T18:00:00');
  assert.ok(a.brief_html.startsWith('<ul><li><strong>') && a.brief_html.includes('</strong><span> '));
  assert.ok(a.body_html.includes('<h2>What moved</h2>') && !a.body_html.includes('##'));
  assert.equal(JSON.parse(a.key_numbers).length, 3);
  assert.equal(a.sources.length, 3);
  assert.match(a.sources_text, /^Sources: Reuters, Bank of Canada, CMHC\. Retrieved December 21, 2026\.$/);
  assert.ok(a.read_time >= 3);
});

test('torontoStamp follows Toronto time, standard and daylight', () => {
  assert.equal(torontoStamp(Date.UTC(2026, 11, 21, 23, 0, 0)), '2026-12-21T18:00:00');
  assert.equal(torontoStamp(Date.UTC(2026, 6, 1, 3, 30, 0)), '2026-06-30T23:30:00');
});

test('the writer prompt carries the rules, the length window and the style samples', () => {
  const s = writerSystem();
  for (const needle of [`${CFG.WORDS.min} to ${CFG.WORDS.max} words`, 'Never "some analysts"', 'No em dashes', '<refuse>', 'EXAMPLES OF THE HOUSE VOICE'])
    assert.ok(s.includes(needle), needle);
  // the news test, the independence rule, the chart and the count placeholders
  for (const needle of ['apply the news test', 'No news on that today. Try a topic or a market theme.', 'independent of the firm or issuer', 'A firm\'s own words are claims',
    'Every article carries exactly one chart', '{{rows}}', '{{zero}}', '<non_independent>', '<subject>', 'Never count rows'])
    assert.ok(s.includes(needle), needle);
  assert.ok(!/There are no charts/.test(s), 'the old no-chart rule is gone');
  const v = verifyUser(['x']);
  for (const needle of ['the chart:', 'independence:', '<non_independent>', 'whose voice it is', 'counts and rankings', 'ticker is never completed from memory', '(subject, title, dek, brief, body, advantage, numbers, chart, non_independent, tags)', 'the <advantage>:', 'cites nothing from hdq.ca'])
    assert.ok(v.includes(needle), needle);
  assert.ok(!s.includes('\u2014'), 'the prompt itself should not model em dashes');
  assert.ok(verifyUser(['x']).includes('<verdict>PASS</verdict>'));
});

test('the style samples obey the same house rules the writer is held to', () => {
  assert.equal(SAMPLES.length, 2);
  for (const s of SAMPLES) {
    const text = `<subject>${s.subject}</subject><title>${s.title}</title><dek>${s.dek}</dek><brief>${s.brief.join('\n')}</brief><body>${s.body}</body><advantage>${s.advantage}</advantage><numbers>${JSON.stringify(s.numbers)}</numbers><chart>${JSON.stringify(s.chart)}</chart><non_independent>${s.non_independent}</non_independent><tags>${s.tags}</tags>`;
    const f = parseFields(text);
    const dg = digest([{ type: 'text', text, citations: [{ url: 'https://a.example/x', title: 't', cited_text: 'x' }, { url: 'https://b.example/y', title: 't', cited_text: 'y' }] }]);
    assert.deepEqual(check(f, dg, CFG.WORDS, '').hard, [], s.title);
    assert.equal(f.chartError, '', s.title);
    assert.ok(!/\{\{/.test(f.body + f.dek + f.title), 'placeholders are filled');
    assert.ok(!/\bchart\b|dashed line/i.test(s.body), 'the text never refers to the chart');
    const words = s.title.split(/\s+/).slice(1).filter(w => /^[A-Za-z]/.test(w));
    assert.ok(words.filter(w => /^[A-Z]/.test(w)).length / words.length < 0.35, 'sentence case headline, not Title Case');
  }
  // the CPI sample teaches the placeholders, and the code turns them into the right count
  const cpi = parseFields(`<subject>market</subject><title>${SAMPLES[1].title}</title><body>${SAMPLES[1].body}</body><chart>${JSON.stringify(SAMPLES[1].chart)}</chart>`);
  assert.ok(cpi.body.includes('3 of the 4 measures eased in September, and only headline CPI rose.'));
});

// ── The whole journey, against a scripted Claude ────────────────────────────────────────────────
test('start, write, verify: a draft appears, only its owner sees it, and it costs what we expect', async () => {
  const r = rig({ replies: [writeReply(), PASS] });
  const { s, w, v, owner, part } = await r.generate('small caps');
  assert.ok(s.body.ok && s.body.id && s.body.owner);
  assert.equal(w.last.stage, 'written');
  assert.ok(v.last.ok && v.last.url === `/fund-intel/${part}`);
  assert.match(part, /^2026-12-21-canadian-small-caps-gain-1-2-in-a-week-as-the-bank-of-canada-[a-z0-9]{8}$/);
  assert.ok(part.length <= 11 + 60 + 9, 'slug stays short');

  // exactly two Claude calls; web search is on, filtered and located
  assert.equal(r.api.calls.length, 2);
  const t = r.api.calls[0].body.tools[0];
  assert.equal(t.type, 'web_search_20250305');
  assert.equal(t.max_uses, CFG.MAX_SEARCHES);
  assert.ok(t.blocked_domains.includes('reddit.com') && t.user_location.city === 'Toronto');
  assert.equal(r.api.calls[0].headers['x-api-key'], 'test-key');
  assert.equal(r.api.calls[0].body.model, CFG.MODEL);
  assert.ok(r.api.calls[0].body.messages[0].content.includes('<topic>small caps</topic>'));

  // the draft is private; its owner sees it, a stranger promotes it by opening it
  assert.ok(r.INDEX.keys('rn/d/').length === 1 && r.INDEX.keys('rn/p/').length === 0);
  const mine = await r.rn.getArticle(r.env, part, owner);
  assert.equal(mine.state, 'draft');
  assert.deepEqual(await r.call('GET', '/rn/list'), { status: 200, body: { items: [] } });
  const stranger = await r.rn.getArticle(r.env, part, '');
  assert.equal(stranger.state, 'permanent');
  assert.equal(r.INDEX.keys('rn/d/').length, 0);
  const listed = (await r.call('GET', '/rn/list')).body.items;
  assert.equal(listed.length, 1);
  assert.equal(listed[0].part, part);
  assert.match(listed[0].title, /small caps/i);

  // job state is cleaned up, usage is counted
  assert.equal(r.INDEX.keys('rn/j/').length, 0);
  const h = (await r.call('GET', '/rn/health')).body;
  assert.equal(h.articles, 1);
  assert.equal(h.searches, 3);
  assert.ok(h.spend_estimate_usd > 0.05 && h.spend_estimate_usd < 0.5, `spend ${h.spend_estimate_usd}`);
  assert.equal(h.cap_articles, CFG.DAILY_ARTICLES);
});

test('the checker continues the same conversation with the search results passed back unchanged', async () => {
  const r = rig({ replies: [writeReply(), PASS] });
  await r.generate('small caps');
  const first = r.api.calls[0].body, second = r.api.calls[1].body;
  assert.equal(second.messages.length, 3);
  assert.equal(second.messages[0].content, first.messages[0].content);               // same original request
  assert.equal(second.messages[1].role, 'assistant');
  const sent = second.messages[1].content, original = writeReply().content;
  assert.deepEqual(sent, original);                                                   // every block, byte for byte
  assert.ok(JSON.stringify(sent).includes('ENCRYPTED-1-0=='));                        // encrypted content kept
  assert.equal(second.messages[2].role, 'user');
  assert.ok(second.messages[2].content.includes('Audit the article'));
  assert.equal(second.tools[0].max_uses, CFG.VERIFY_SEARCHES);
});

test('the checker is shown the same first message the writer saw, even if minutes pass between the steps', async () => {
  const r = rig({ replies: [writeReply(), PASS] });
  const s = (await r.call('POST', '/rn/start', { body: { topic: 'small caps' } })).body;
  r.clock.t += 20e3;
  await r.call('POST', '/rn/write', { body: { id: s.id, owner: s.owner } });
  r.clock.t += 3 * 60e3;                                   // the browser takes its time between steps
  await r.call('POST', '/rn/verify', { body: { id: s.id, owner: s.owner } });
  assert.notEqual(r.api.calls[0].body.messages[0].content, undefined);
  assert.equal(r.api.calls[1].body.messages[0].content, r.api.calls[0].body.messages[0].content);
  assert.match(r.api.calls[0].body.messages[0].content, /18:00 Toronto time|18:0\d Toronto time/);
});

test('a paused search turn is sent back whole and the answer is assembled', async () => {
  const part1 = { stop_reason: 'pause_turn', content: searchBlocks(1), usage: { input_tokens: 9000, output_tokens: 100, server_tool_use: { web_search_requests: 1 } } };
  const part2 = { stop_reason: 'end_turn', content: [...searchBlocks(2).slice(1), citedText(articleText())], usage: { input_tokens: 12000, output_tokens: 1700, server_tool_use: { web_search_requests: 2 } } };
  const r = rig({ replies: [part1, part2, PASS] });
  const { v } = await r.generate('small caps');
  assert.ok(v.last.ok, JSON.stringify(v.last));
  assert.equal(r.api.calls.length, 3);
  const resumed = r.api.calls[1].body.messages;
  assert.equal(resumed.length, 2);
  assert.equal(resumed[1].role, 'assistant');
  assert.deepEqual(resumed[1].content, part1.content);
  assert.equal((await r.call('GET', '/rn/health')).body.searches, 3);
});

test('FIX uses the corrected article; the checker may also add sources', async () => {
  const fixed = articleText({ title: 'Canadian small caps rise 1.2% in a week while the Bank of Canada holds at 2.25%' });
  const r = rig({ replies: [writeReply(), verifyReply(`<verdict>FIX</verdict><problems>Changed the headline verb.</problems>\n${fixed}`)] });
  const { v, part } = await r.generate('small caps');
  assert.ok(v.last.ok && v.last.verdict === 'FIX');
  const art = (await r.rn.getArticle(r.env, part, '')).article;
  assert.match(art.title, /rise 1\.2%/);
});

test('FAIL, or a bad verdict, shows a plain message and gives the slot back', async () => {
  for (const [text, message] of [['<verdict>FAIL</verdict><problems>No source supports the main claim.</problems>', MSG_RELIABLE], ['I think it looks fine.', MSG_TOGETHER]]) {
    const r = rig({ replies: [writeReply(), verifyReply(text)] });
    const { v } = await r.generate('small caps');
    assert.equal(v.last.code, 'unreliable');
    assert.equal(v.last.error, message);
    assert.ok(!v.last.error.includes('problems'));
    assert.equal(r.INDEX.keys('rn/d/').length + r.INDEX.keys('rn/p/').length, 0);
    assert.equal(r.INDEX.keys('rn/j/').length, 0);
    const h = (await r.call('GET', '/rn/health')).body;
    assert.equal(h.articles, 0);      // refunded
    assert.equal(h.failed, 1);
    assert.ok(h.spend_estimate_usd > 0);   // money already spent still counts
  }
});

test('a model refusal is passed on and refunded', async () => {
  const r = rig({ replies: [{ stop_reason: 'end_turn', content: [{ type: 'text', text: '<refuse>That is a request for personal advice, not news.</refuse>' }], usage: { input_tokens: 4000, output_tokens: 30 } }] });
  const { w } = await r.generate('should I buy Nvidia for my mother');
  assert.equal(w.last.code, 'refused');
  assert.equal(w.last.error, 'That is a request for personal advice, not news.');
  assert.equal((await r.call('GET', '/rn/health')).body.articles, 0);
});

test('an article with no search results behind it is not published', async () => {
  const r = rig({ replies: [{ stop_reason: 'end_turn', content: [citedText(articleText(), [])], usage: { input_tokens: 4000, output_tokens: 1500 } }] });
  const { w } = await r.generate('small caps');
  assert.equal(w.last.code, 'unreliable');
});

test('an article that breaks a house rule and is not fixed is not published', async () => {
  const bad = articleText({ body: makeBody() + '\n\nClients should buy small caps now.' });
  const r = rig({ replies: [writeReply({ body: makeBody() + '\n\nClients should buy small caps now.' }), PASS] });
  const { v } = await r.generate('small caps');
  assert.equal(v.last.code, 'unreliable');
  assert.equal(v.last.error, MSG_CHECKS);
  assert.equal(r.api.calls.length, 2, 'advice wording is not an editing matter, so there is no editing pass');
  assert.ok(bad.includes('Clients should'));
  assert.equal(r.INDEX.keys('rn/d/').length, 0);
});

test('web search switched off in the Anthropic org is reported in plain words and logged', async () => {
  const r = rig({ replies: [{ status: 400, message: 'Web search is not enabled for your organization.' }] });
  const { w } = await r.generate('small caps');
  assert.equal(w.last.code, 'search_off');
  assert.ok(!/anthropic|organization|api/i.test(w.last.error));
  const h = (await r.call('GET', '/rn/health')).body;
  assert.ok(h.recent_errors.join(' ').includes('Web search is not enabled'));
});

test('one busy-signal from Claude is retried; two in a row is a plain failure', async () => {
  const ok = rig({ replies: [{ status: 529, message: 'overloaded' }, writeReply(), PASS] });
  assert.ok((await ok.generate('small caps')).v.last.ok);
  const bad = rig({ replies: [{ status: 529 }, { status: 529 }] });
  const { w } = await bad.generate('small caps');
  assert.equal(w.last.code, 'api');
  assert.ok(!/529/.test(w.last.error));
});

// ── Caps, limits, access ────────────────────────────────────────────────────────────────────────
test('daily article cap, per-visitor limit and dollar cap all stop a new request with a clear message', async () => {
  const r = rig({ env: { RN_DAILY_ARTICLES: '2', RN_PER_VISITOR_DAILY: '5' }, replies: [] });
  for (const t of ['topic one', 'topic two']) assert.ok((await r.call('POST', '/rn/start', { body: { topic: t } })).body.id);
  const third = await r.call('POST', '/rn/start', { body: { topic: 'topic three' } });
  assert.equal(third.status, 429); assert.equal(third.body.code, 'capped');
  assert.match(third.body.error, /midnight Toronto time/);

  const v = rig({ env: { RN_PER_VISITOR_DAILY: '2' }, replies: [] });
  for (const t of ['alpha topic', 'bravo topic']) await v.call('POST', '/rn/start', { body: { topic: t } });
  const blocked = await v.call('POST', '/rn/start', { body: { topic: 'charlie topic' } });
  assert.equal(blocked.status, 429); assert.equal(blocked.body.code, 'visitor');
  const other = await v.call('POST', '/rn/start', { body: { topic: 'charlie topic' }, ip: '198.51.100.9' });
  assert.ok(other.body.id, 'a different visitor is unaffected');

  const usd = rig({ env: { RN_DAILY_USD: '0.01' }, replies: [writeReply(), PASS] });
  await usd.generate('small caps');
  const stopped = await usd.call('POST', '/rn/start', { body: { topic: 'something else' } });
  assert.equal(stopped.body.code, 'capped');
});

test('the cap resets on the next Toronto day', async () => {
  const r = rig({ env: { RN_DAILY_ARTICLES: '1' }, replies: [] });
  await r.call('POST', '/rn/start', { body: { topic: 'topic one' } });
  assert.equal((await r.call('POST', '/rn/start', { body: { topic: 'topic two' }, ip: '1.1.1.1' })).body.code, 'capped');
  r.clock.t += 24 * 3600e3;
  assert.ok((await r.call('POST', '/rn/start', { body: { topic: 'topic two' }, ip: '1.1.1.1' })).body.id);
});

test('a failure gives back both the daily slot and the visitor slot', async () => {
  const r = rig({ env: { RN_PER_VISITOR_DAILY: '1' }, replies: [{ status: 500 }, { status: 500 }, writeReply(), PASS] });
  assert.equal((await r.generate('small caps')).w.last.code, 'api');
  assert.ok((await r.generate('small caps again')).v.last.ok, 'the visitor can try again after a failure');
});

test('requests from other sites, bad topics, the kill switch and a missing key are refused', async () => {
  const r = rig({ replies: [] });
  assert.equal((await r.call('POST', '/rn/start', { body: { topic: 'small caps' }, origin: 'https://evil.example' })).status, 403);
  assert.equal((await r.call('POST', '/rn/start', { body: { topic: 'x' } })).status, 400);
  assert.equal((await r.call('POST', '/rn/nope', { body: {} })).status, 404);
  assert.equal((await rig({ env: { RN_OFF: '1' } }).call('POST', '/rn/start', { body: { topic: 'small caps' } })).status, 503);
  assert.equal((await rig({ env: { ANTHROPIC_API_KEY: '' } }).call('POST', '/rn/start', { body: { topic: 'small caps' } })).body.code, 'off');
  assert.equal(r.api.calls.length, 0);
});

test('the burst limiter slows one address down', async () => {
  const r = rig({ limiterMax: 2, env: { RN_PER_VISITOR_DAILY: '50', RN_DAILY_ARTICLES: '50' }, replies: [] });
  const out = [];
  for (const t of ['one topic', 'two topic', 'three topic']) out.push((await r.call('POST', '/rn/start', { body: { topic: t } })).status);
  assert.deepEqual(out, [200, 200, 429]);
});

test('a double tap returns the same job instead of using two slots', async () => {
  const r = rig({ replies: [] });
  const a = await r.call('POST', '/rn/start', { body: { topic: 'small caps' } });
  const b = await r.call('POST', '/rn/start', { body: { topic: 'Small Caps!' } });
  assert.equal(a.body.id, b.body.id);
  assert.equal((await r.call('GET', '/rn/health')).body.articles, 1);
});

test('steps need the right owner, and cannot be repeated by someone else', async () => {
  const r = rig({ replies: [writeReply(), PASS] });
  const s = (await r.call('POST', '/rn/start', { body: { topic: 'small caps' } })).body;
  assert.equal((await r.call('POST', '/rn/write', { body: { id: s.id, owner: 'wrong' } })).last.code, 'forbidden');
  assert.equal((await r.call('POST', '/rn/write', { body: { id: 'nonsense', owner: s.owner } })).last.code, 'gone');
  assert.equal((await r.call('POST', '/rn/verify', { body: { id: s.id, owner: s.owner } })).last.code, 'busy');   // not written yet
  assert.ok((await r.call('POST', '/rn/write', { body: { id: s.id, owner: s.owner } })).last.ok);
  assert.ok((await r.call('POST', '/rn/write', { body: { id: s.id, owner: s.owner } })).last.ok);                  // safe to repeat
  assert.equal(r.api.calls.length, 1, 'the repeat did not call Claude again');
});

// ── Sharing, expiry, dedupe ─────────────────────────────────────────────────────────────────────
test('Get link makes a draft permanent and listed; the wrong person cannot; it is safe to repeat', async () => {
  const r = rig({ replies: [writeReply(), PASS] });
  const { owner, part } = await r.generate('small caps');
  assert.equal((await r.call('POST', '/rn/promote', { body: { slug: part, owner: 'nope' } })).status, 403);
  assert.equal((await r.call('GET', '/rn/list')).body.items.length, 0);
  const ok = await r.call('POST', '/rn/promote', { body: { slug: part, owner } });
  assert.deepEqual(ok.body, { ok: true, url: `/fund-intel/${part}` });
  assert.equal((await r.call('GET', '/rn/list')).body.items.length, 1);
  assert.equal((await r.call('POST', '/rn/promote', { body: { slug: part, owner } })).body.ok, true);
  assert.equal((await r.call('POST', '/rn/promote', { body: { slug: 'no-such-article-xyz', owner } })).status, 404);
});

test('an unshared draft expires after a week and cannot be opened or shared', async () => {
  const r = rig({ replies: [writeReply(), PASS] });
  const { owner, part } = await r.generate('small caps');
  r.clock.t += 6 * 86400e3;
  assert.equal((await r.rn.getArticle(r.env, part, owner)).state, 'draft');
  r.clock.t += 2 * 86400e3;
  assert.equal(await r.rn.getArticle(r.env, part, owner), null);
  assert.equal(r.INDEX.keys('rn/d/').length, 0);
  const g = await r.call('GET', `/rn/get?slug=${part}&owner=${owner}`);
  assert.equal(g.status, 404);
});

test('a shared article never expires', async () => {
  const r = rig({ replies: [writeReply(), PASS] });
  const { part } = await r.generate('small caps');
  await r.rn.getArticle(r.env, part, '');         // someone else opened it
  r.clock.t += 400 * 86400e3;
  assert.equal((await r.rn.getArticle(r.env, part, '')).state, 'permanent');
  await r.rn.sweep(r.env);
  assert.equal(r.INDEX.keys('rn/p/').length, 1);
});

test('the same topic, once shared, returns the existing article at no cost', async () => {
  const r = rig({ replies: [writeReply(), PASS] });
  const { part } = await r.generate('small caps');
  await r.rn.getArticle(r.env, part, '');         // shared
  const again = await r.call('POST', '/rn/start', { body: { topic: 'what are small caps doing right now', }, ip: '9.9.9.9' });
  assert.equal(again.body.existing, `/fund-intel/${part}`);
  assert.equal(r.api.calls.length, 2);
  r.clock.t += 25 * 3600e3;                        // a day later it can be written afresh
  const later = await r.call('POST', '/rn/start', { body: { topic: 'small caps' }, ip: '9.9.9.9' });
  assert.ok(later.body.id && !later.body.existing);
});

test('sweep removes old drafts, abandoned jobs and old counters, and keeps today', async () => {
  const r = rig({ replies: [], env: {} });
  await r.call('POST', '/rn/start', { body: { topic: 'abandoned topic' } });
  assert.equal(r.INDEX.keys('rn/j/').length, 1);
  r.clock.t += 2 * 86400e3;
  await r.rn.sweep(r.env);
  assert.equal(r.INDEX.keys('rn/j/').length, 0);
  assert.equal(r.INDEX.keys('rn/flight/').length, 0);
});

test('list searches title, standfirst and tags, newest first', async () => {
  const r = rig({ replies: [writeReply(), PASS, writeReply({ title: 'Canadian bank dividends reach a record 4.1% yield on the TSX Financials this week' }), PASS] });
  for (const t of ['small caps', 'bank dividends']) { const g = await r.generate(t); await r.rn.getArticle(r.env, g.part, ''); r.clock.t += 60e3; }
  const all = (await r.call('GET', '/rn/list')).body.items;
  assert.equal(all.length, 2);
  assert.ok(all[0].published_at > all[1].published_at);
  assert.equal((await r.call('GET', '/rn/list?q=dividends')).body.items.length, 1);
  assert.equal((await r.call('GET', '/rn/list?q=interest-rates')).body.items.length, 2);   // tags
  assert.equal((await r.call('GET', '/rn/list?q=zzz')).body.items.length, 0);
});

test('the streamed reply ends with one parseable line and keeps no timer alive', async () => {
  const r = rig({ replies: [writeReply()] });
  const s = (await r.call('POST', '/rn/start', { body: { topic: 'small caps' } })).body;
  const w = await r.call('POST', '/rn/write', { body: { id: s.id, owner: s.owner } });
  assert.equal(w.lines.length, 1);
  assert.deepEqual(Object.keys(w.last).sort(), ['ok', 'pre_issues', 'stage']);
});

// ── The news test, the independent-source gate, the chart and the count placeholders ────────────
const cite = (url, cited_text = 'Some other reporting.', title = 'A page') => ({ type: 'web_search_result_location', url, title, encrypted_index: 'E', cited_text });
function bitsWith(over, citations) {
  const text = articleText(over);
  return { f: parseFields(text), dg: digest([...searchBlocks(), { type: 'text', text, citations }]), text };
}
const hardOf = (over, citations, topic = 'small caps') => { const { f, dg } = bitsWith(over, citations); return check(f, dg, CFG.WORDS, topic).hard; };
const FIRM = { subject: 'firm: iA Clarington Investments' };
const RELEASE = 'iA Clarington Investments announced year-end distribution estimates today for its ETFs and mutual funds.';
const GOOD = [cite('https://www.reuters.com/markets/a', 'Reuters wrote its own account of the estimates.'), cite('https://www.advisor.ca/news/b', 'Advisor.ca wrote its own account too.')];
const OWN = [cite('https://www.newswire.ca/news-releases/ia-clarington-estimates-123.html', RELEASE), cite('https://iaclarington.com/en/news/year-end', 'Year-end estimates are on our site.'),
  cite('https://www.6ix.com/pmn/ia-clarington-issues-year-end-distribution-estimates', RELEASE)];

test('subjectTokens keeps the distinctive part of a name', () => {
  assert.deepEqual(subjectTokens('iA Clarington Investments'), ['ia', 'clarington']);
  assert.deepEqual(subjectTokens('Royal Bank of Canada'), ['royal']);
  assert.deepEqual(subjectTokens("Brookfield Asset Management"), ['brookfield']);
});

test('independence sets aside a firm, its wires and every copy of its release', () => {
  const cites = [
    { url: 'https://www.newswire.ca/news-releases/ia-clarington-estimates-123.html', title: 'w', cited: [RELEASE] },
    { url: 'https://iaclarington.com/en/news/year-end', title: 'o', cited: ['Estimates are on our site.'] },
    { url: 'https://www.6ix.com/pmn/ia-clarington-issues-estimates', title: 'm', cited: ['copy'] },
    { url: 'https://www.reuters.com/markets/x', title: 'r', cited: ['Reuters wrote this on its own.'] },
    { url: 'https://www.advisor.ca/news/y', title: 'a', cited: ['Advisor wrote this on its own.'] },
    { url: 'https://www.etfgi.com/news/z', title: 'e', cited: [RELEASE] },                    // same sentence as the release: a copy
  ];
  const firm = independence(cites, { kind: 'firm', subject: 'iA Clarington Investments', nonIndependent: [] });
  assert.equal(firm.independent, 2);
  assert.deepEqual([...firm.flagged.keys()].map(u => new URL(u).hostname).sort(), ['iaclarington.com', 'www.6ix.com', 'www.etfgi.com', 'www.newswire.ca']);
  // For a market story the firm's own site is one source among others, but wires and copies still never count.
  const market = independence(cites, { kind: 'market', subject: '', nonIndependent: [] });
  assert.equal(market.independent, 3);
  assert.ok(!market.flagged.has('https://iaclarington.com/en/news/year-end') && market.flagged.has('https://www.etfgi.com/news/z'));
  // The writer's own list is honoured.
  assert.equal(independence(cites, { kind: 'market', subject: '', nonIndependent: ['advisor.ca'] }).independent, 2);
  // Two outlets that merely cover the same story do not make each other copies.
  const peers = independence([{ url: 'https://www.reuters.com/a', title: '', cited: ['Distribution estimates were released on Monday.'] }, { url: 'https://www.advisor.ca/b', title: '', cited: ['Estimates for distributions arrived Monday.'] }], { kind: 'firm', subject: 'iA Clarington', nonIndependent: [] });
  assert.equal(peers.independent, 2);
  // A newsroom page on a company site is the company talking, unless it is a public body.
  const room = independence([{ url: 'https://www.somebank.com/newsroom/q4-results', title: '', cited: [] }, { url: 'https://www.canada.ca/en/newsroom/x', title: '', cited: [] }], { kind: 'firm', subject: 'Somebank', nonIndependent: [] });
  assert.deepEqual([...room.flagged.keys()], ['https://www.somebank.com/newsroom/q4-results']);
});

test('an article about a firm needs two sources that are not the firm', () => {
  assert.ok(hardOf(FIRM, OWN, 'iA Clarington Investments').some(h => /independent of the firm/.test(h)), 'only its own releases and pages');
  assert.ok(hardOf(FIRM, [...OWN, GOOD[0]], 'iA Clarington Investments').some(h => /only 1 cited source is independent/.test(h)));
  assert.deepEqual(hardOf(FIRM, [...OWN, ...GOOD], 'iA Clarington Investments'), []);
  // the same rule, in plainer words, for any market story built on wire copy
  const wires = [cite('https://www.newswire.ca/a'), cite('https://www.prnewswire.com/b'), cite('https://www.reuters.com/c')];
  assert.ok(hardOf({}, wires).some(h => /independent of whoever issued them/.test(h)));
  assert.deepEqual(hardOf({}, [...wires, GOOD[1]]), []);
});

test('sales wording is refused; a firm\'s claim is allowed only when attributed or quoted', () => {
  const add = text => hardOf({ body: makeBody() + '\n\n' + text }, GOOD);
  for (const [text, re] of [
    ['The platform is industry-leading in its category.', /promotional wording/],
    ['The firm is cementing a decade in leadership.', /promotional wording/],
    ['The company is pleased to announce the estimates.', /promotional wording/],
    ['It is a trusted partner to advisers.', /promotional wording/],
    ['iA Clarington is the largest independent asset manager in the country.', /superlative about a firm/],
    ['The leading wealth managers raised fees.', /superlative about a firm/],
  ]) assert.ok(add(text).some(h => re.test(h)), text);
  for (const text of [
    'iA Clarington said it is the largest independent asset manager in the country.',
    'According to the Investment Funds Institute of Canada, it ranks as the largest firm by assets.',
    'The release called the platform "best-in-class" in one line.',
  ]) assert.deepEqual(add(text), [], text);
});

test('no section about the firm itself', () => {
  for (const heading of ['About the company', 'About iA Clarington', 'Firm profile', 'Company overview', 'Corporate background'])
    assert.ok(hardOf({ body: makeBody().replace('## What to watch next', `## ${heading}`) }, GOOD).some(h => /section about the firm/.test(h)), heading);
  assert.deepEqual(hardOf({ body: makeBody().replace('## What to watch next', '## What the estimates show') }, GOOD), []);
});

test('the subject tag must say what the article is about', () => {
  for (const bad of ['banana', 'firm:', 'product:', '']) assert.ok(hardOf({ subject: bad }, GOOD).some(h => /subject/.test(h)), bad);
  for (const good of ['market', 'firm: Somebank', 'product: XIU', 'Market']) assert.deepEqual(hardOf({ subject: good }, GOOD), [], good);
  const f = parseFields(articleText({ subject: 'firm: iA Clarington Investments', nonIndependent: 'iaclarington.com, https://www.6ix.com/pmn/x , nonsense' }));
  assert.deepEqual([f.kind, f.subject, f.nonIndependent], ['firm', 'iA Clarington Investments', ['iaclarington.com', '6ix.com']]);
  assert.deepEqual([parseFields(articleText()).kind, parseFields(articleText()).subject], ['market', '']);
});

test('every article needs an honest chart, and the text must stand behind it', () => {
  const hard = over => hardOf(over, GOOD);
  assert.ok(hard({ chart: '' }).some(h => /no <chart>/.test(h)));
  assert.ok(hard({ chart: '{not json' }).some(h => /not valid JSON/.test(h)));
  assert.ok(hard({ chart: { ...CHART, type: 'pie' } }).some(h => /type must be/.test(h)));
  assert.ok(hard({ chart: { ...CHART, rows: CHART.rows.slice(0, 2) } }).some(h => /needs 3 to 12 rows/.test(h)));
  const away = { ...CHART, headline: '+9.9%', rows: ['Alpha', 'Beta', 'Gamma', 'Delta'].map((label, i) => ({ label, value: 40 + i * 7.7 })) };
  const h = hard({ chart: away });
  assert.ok(h.some(x => /values are stated in the article/.test(x)) && h.some(x => /row labels appear/.test(x)) && h.some(x => /headline figure/.test(x)), JSON.stringify(h));
  assert.deepEqual(hard({}), []);
});

test('counts come from the chart: placeholders are filled and a hand-written count is refused', () => {
  const body = makeBody() + '\n\n{{positive}} of the {{rows}} groups rose, led by {{max_label}} at {{max_value}}%.';
  const f = parseFields(articleText({ body }));
  assert.ok(f.body.includes('4 of the 4 groups rose, led by Energy at 3.4%.'));
  assert.deepEqual(hardOf({ body }, GOOD), []);
  for (const text of ['Three of the four groups rose.', 'All 4 groups rose.', 'The three other groups were flat.']) {
    const h = hardOf({ body: makeBody() + '\n\n' + text }, GOOD);
    assert.ok(h.some(x => /written by hand/.test(x)), text + ' -> ' + JSON.stringify(h));
  }
  const unresolved = hardOf({ body: makeBody() + '\n\n{{nope}} of the {{rows}} groups rose.' }, GOOD);
  assert.ok(unresolved.some(x => /cannot be filled: \{\{nope\}\}/.test(x)));
  assert.ok(hardOf({ body: makeBody() + '\n\n{{up}} groups rose.' }, GOOD).some(x => /\{\{up\}\}/.test(x)), 'up and down exist for a compare chart only');
});

test('buildArticle carries the chart and what the article is about', () => {
  const { f, dg } = cleanBits();
  const a = buildArticle(f, dg, DAY, '2026-12-21-canadian-small-caps-abcde');
  assert.equal(a.chart.type, 'bars');
  assert.equal(a.chart.rows.length, 4);
  assert.equal(a.subject, '');
  const firm = bitsWith(FIRM, [...OWN, ...GOOD]);
  assert.equal(buildArticle(firm.f, firm.dg, DAY, '2026-12-21-ia-clarington-abcde').subject, 'firm: iA Clarington Investments');
});

const firmReply = (citations, over = FIRM) => ({ role: 'assistant', stop_reason: 'end_turn', content: [...searchBlocks(), { type: 'text', text: articleText(over), citations }],
  usage: { input_tokens: 20000, output_tokens: 1800, server_tool_use: { web_search_requests: 3 } } });

test('a missing chart is caught on the first pass and the checker is told, then fixes it', async () => {
  const r = rig({ replies: [writeReply({ chart: '' }), verifyReply(`<verdict>FIX</verdict><problems>added the chart</problems>${articleText()}`)] });
  const { w, v, part } = await r.generate('small caps');
  assert.ok(w.last.pre_issues >= 1);
  assert.ok(v.last.ok, JSON.stringify(v.last));
  assert.ok(JSON.stringify(r.api.calls[1].body.messages).includes('no <chart>'), 'the checker saw the problem');
  const draft = await r.rn.getArticle(r.env, part, JSON.parse(JSON.stringify((await r.INDEX.get(`rn/d/${part}.json`).then(o => o.json())).owner)));
  assert.equal(draft.article.chart.rows.length, 4);
});

test('a fix that still has no chart is not published, and the slot comes back', async () => {
  const r = rig({ replies: [writeReply({ chart: '' }), verifyReply(`<verdict>FIX</verdict><problems>tidied</problems>${articleText({ chart: '' })}`)] });
  const { v } = await r.generate('small caps');
  assert.equal(v.last.code, 'unreliable');
  assert.equal(r.INDEX.keys('rn/d/').length, 0);
  const h = (await r.call('GET', '/rn/health')).body;
  assert.deepEqual([h.articles, h.failed], [0, 1]);
});

test('a firm story resting only on its own releases is not published', async () => {
  const r = rig({ replies: [firmReply(OWN), PASS] });
  const { v } = await r.generate('iA Clarington Investments');
  assert.equal(v.last.code, 'unreliable');
  assert.match((await r.call('GET', '/rn/health')).body.recent_errors.join(' '), /independent of the firm/);
  assert.equal(r.INDEX.keys('rn/d/').length, 0);
});

test('the same firm story with two independent sources is published and says what it is about', async () => {
  const r = rig({ replies: [firmReply([...OWN, ...GOOD]), PASS] });
  const { v, part } = await r.generate('iA Clarington Investments');
  assert.ok(v.last.ok, JSON.stringify(v.last));
  const draft = await r.INDEX.get(`rn/d/${part}.json`).then(o => o.json());
  assert.equal(draft.article.subject, 'firm: iA Clarington Investments');
  assert.equal(draft.article.chart.type, 'bars');
});

test('"no news" is a plain refusal that gives the slot back', async () => {
  const sentence = 'No news on that today. Try a topic or a market theme.';
  const r = rig({ replies: [{ role: 'assistant', stop_reason: 'end_turn', content: [...searchBlocks(), { type: 'text', text: `<refuse>${sentence}</refuse>` }], usage: { input_tokens: 9000, output_tokens: 60, server_tokens: 0, server_tool_use: { web_search_requests: 2 } } }] });
  const { w } = await r.generate('Some Firm Inc');
  assert.deepEqual([w.last.code, w.last.error], ['refused', sentence]);
  assert.equal((await r.call('GET', '/rn/health')).body.articles, 0);
});

// ── The owner: pairing key and delete ───────────────────────────────────────────────────────────
const KEY = 'a1b2c3d4e5f60718293a4b5c6d7e8f90';
const OWNER_ENV = { OWNER_KEY_SHA256: crypto.createHash('sha256').update(KEY).digest('hex') };
const svc = { origin: '' };      // the site Worker calls over a service binding, which sends no Origin header

async function sharedArticle(r) {      // one article, written and then opened by someone else, so it is permanent and listed
  const g = await r.generate('small caps');
  await r.rn.getArticle(r.env, g.part, '');
  return g.part;
}

test('the owner key is checked against its hash and nothing else gets in', async () => {
  const r = rig({ env: OWNER_ENV });
  assert.deepEqual((await r.call('POST', '/rn/owner', { body: { key: KEY }, ...svc })).body, { ok: true });
  assert.equal((await r.call('POST', '/rn/owner', { body: { key: KEY.toUpperCase() }, ...svc })).status, 200);
  for (const bad of ['', 'nope', KEY.slice(1), KEY.replace('a1', 'b1'), KEY + '0', { x: 1 }, null, 12345])
    assert.equal((await r.call('POST', '/rn/owner', { body: { key: bad }, ...svc })).status, 403, JSON.stringify(bad));
  assert.equal((await r.call('POST', '/rn/owner', { body: {}, ...svc })).status, 403);
  assert.equal((await r.call('GET', '/rn/owner')).status, 404, 'it is not a GET route');
  assert.equal((await rig().call('POST', '/rn/owner', { body: { key: KEY }, ...svc })).status, 403, 'no hash configured: nothing is accepted');
  assert.equal((await rig({ env: { OWNER_KEY_SHA256: 'xyz' } }).call('POST', '/rn/owner', { body: { key: KEY }, ...svc })).status, 403, 'a malformed hash accepts nothing');
});

test('delete takes an article off the site at once and keeps a private copy', async () => {
  const r = rig({ replies: [writeReply(), PASS], env: OWNER_ENV });
  const part = await sharedArticle(r);
  assert.equal((await r.call('GET', `/rn/get?slug=${part}`)).status, 200);
  assert.equal((await r.call('POST', '/rn/delete', { body: { part, key: 'f'.repeat(32) }, ...svc })).status, 403, 'wrong key');
  assert.equal((await r.call('POST', '/rn/delete', { body: { part }, ...svc })).status, 403, 'no key');
  assert.equal((await r.call('GET', `/rn/get?slug=${part}`)).status, 200, 'still there');
  for (const bad of ['no-such-article-here', '../../etc/passwd', '', undefined]) assert.equal((await r.call('POST', '/rn/delete', { body: { part: bad, key: KEY }, ...svc })).status, 404, String(bad));

  assert.deepEqual((await r.call('POST', '/rn/delete', { body: { part, key: KEY }, ...svc })).body, { ok: true });
  assert.equal((await r.call('GET', `/rn/get?slug=${part}`)).status, 404);
  assert.deepEqual((await r.call('GET', '/rn/list')).body.items, []);
  assert.equal(r.INDEX.keys('rn/p/').length, 0);
  const kept = await r.INDEX.get(`rn/x/${part}.json`).then(o => o.json());
  assert.equal(kept.state, 'permanent');
  assert.match(kept.record.article.title, /small caps/i);
  assert.equal((await r.call('POST', '/rn/delete', { body: { part, key: KEY }, ...svc })).status, 404, 'already gone');

  // asking for the same topic again writes a new article instead of handing the deleted one back
  const again = await r.call('POST', '/rn/start', { body: { topic: 'small caps' } });
  assert.ok(again.body.id && !again.body.existing, JSON.stringify(again.body));
});

test('the owner can delete a draft that was never shared', async () => {
  const r = rig({ replies: [writeReply(), PASS], env: OWNER_ENV });
  const g = await r.generate('small caps');
  assert.equal(r.INDEX.keys('rn/d/').length, 1);
  assert.equal((await r.call('POST', '/rn/delete', { body: { part: g.part, key: KEY }, ...svc })).status, 200);
  assert.equal(r.INDEX.keys('rn/d/').length, 0);
  assert.equal((await r.call('GET', `/rn/get?slug=${g.part}&owner=${g.owner}`)).status, 404);
  assert.equal((await r.INDEX.get(`rn/x/${g.part}.json`).then(o => o.json())).state, 'draft');
});

test('a deleted article is purged after the retention period, not before', async () => {
  const r = rig({ replies: [writeReply(), PASS], env: OWNER_ENV });
  const part = await sharedArticle(r);
  await r.call('POST', '/rn/delete', { body: { part, key: KEY }, ...svc });
  r.clock.t += (CFG.TRASH_DAYS - 1) * 86400e3; await r.rn.sweep(r.env);
  assert.equal(r.INDEX.keys('rn/x/').length, 1);
  r.clock.t += 2 * 86400e3; await r.rn.sweep(r.env);
  assert.equal(r.INDEX.keys('rn/x/').length, 0);
});

test('the public routes are still closed to other sites, and the owner key opens nothing else', async () => {
  const r = rig({ replies: [], env: OWNER_ENV });
  assert.equal((await r.call('POST', '/rn/start', { body: { topic: 'small caps' }, origin: 'https://evil.example' })).status, 403);
  assert.equal((await r.call('POST', '/rn/start', { body: { topic: 'small caps', key: KEY }, ...svc })).status, 403, 'the key does not bypass the origin rule for writing');
});

test('a heading that opens with a figure is not mistaken for a firm profile', () => {
  for (const heading of ['About half of the groups rose', 'About $3 billion moved', 'About 30% of units paid nothing'])
    assert.deepEqual(hardOf({ body: makeBody().replace('## What to watch next', `## ${heading}`) }, GOOD), [], heading);
});


// ── The editing pass, the 920-word ceiling and the messages a reader sees ───────────────────────
const LINE = { type: 'line', title: 'S&P/TSX Composite, daily close', headline: '34,957', subtitle: 'Index level', unit: 'points', asof: 'Dec. 19, 2026', noun: 'closes', decimals: 0,
  rows: [['Dec 15', 34992], ['Dec 16', 35110], ['Dec 17', 35040], ['Dec 18', 34990], ['Dec 19', 34957]].map(([label, value]) => ({ label, value })) };
const STATED = 'The index closed the week at 34,957, down from 34,992 at the start of the period.';
const LONG = makeBody(1050) + '\n\nOnly {{positive}} of the {{rows}} closes finished the week above zero.';
const SHORTENED = makeBody(700).replace('## What moved\n\n', `## What moved\n\n${STATED} `) + '\n\nOnly {{positive}} of the {{rows}} closes finished the week above zero.';
const EDIT_USAGE = { input_tokens: 7000, output_tokens: 1900, server_tool_use: { web_search_requests: 0 } };
const edited = (over = {}) => verifyReply(articleText({ body: SHORTENED, chart: LINE, ...over }), EDIT_USAGE);

test('the ceiling is 920 words, and only "too long" counts as an editing problem', () => {
  const run = words => { const t = articleText({ body: makeBody(words) }); return { f: parseFields(t), c: check(parseFields(t), digest([...searchBlocks(), citedText(t)]), CFG.WORDS, 'small caps') }; };
  assert.equal(CFG.WORDS.max, 920);
  const mid = run(860), n = mid.f.body.split(/\s+/).length;
  assert.ok(n > 850 && n <= 920, `test body should sit between the old and new ceiling, got ${n}`);
  assert.ok(!mid.c.hard.some(h => /words/.test(h)), JSON.stringify(mid.c.hard));
  const long = run(1000), lh = long.c.hard.find(h => /words/.test(h));
  assert.ok(lh && long.c.mech.includes(lh), 'too long is something an editor can fix');
  const short = run(200), sh = short.c.hard.find(h => /words/.test(h));
  assert.ok(sh && !short.c.mech.includes(sh), 'too short needs new reporting, not editing');
});

test('check marks which failures are only editing, and leaves reporting problems alone', () => {
  const run = over => { const t = articleText(over); const c = check(parseFields(t), digest([...searchBlocks(), citedText(t)]), CFG.WORDS, 'small caps'); return c; };
  const editing = run({ body: makeBody() + '\n\nThe index rose \u2014 slightly.', chart: LINE });
  assert.ok(editing.hard.length >= 3 && editing.hard.every(h => editing.mech.includes(h)), JSON.stringify(editing));
  const reporting = run({ body: makeBody() + '\n\nClients should buy small caps now.' });
  assert.ok(reporting.hard.length >= 1 && reporting.hard.some(h => !reporting.mech.includes(h)));
  const noChart = run({ chart: '' });
  assert.ok(noChart.hard.some(h => !noChart.mech.includes(h)), 'a missing chart cannot be edited into existence');
  const oneSource = check(parseFields(articleText()), digest([...searchBlocks().slice(0, 2), citedText(articleText(), ['https://www.reuters.com/x'])]), CFG.WORDS, 'small caps');
  assert.ok(oneSource.hard.some(h => /distinct cited source/.test(h) && !oneSource.mech.includes(h)));
});

test('too long and a chart figure left out: one editing pass with no searching, then the article is published', async () => {
  const r = rig({ replies: [writeReply({ body: LONG, chart: LINE }), PASS, edited()] });
  const { w, v, part } = await r.generate('Canadian stocks');
  assert.ok(w.last.pre_issues >= 2);
  assert.ok(v.last.ok, JSON.stringify(v.last));
  assert.equal(r.api.calls.length, 3);
  const call = r.api.calls[2].body, prompt = call.messages[0].content;
  assert.ok(!('tools' in call), 'the editing pass searches nothing');
  assert.equal(call.messages.length, 1);
  assert.match(prompt, /must both be stated/);
  assert.match(prompt, /34,992 and 34,957/);
  assert.match(prompt, /it must be 480 to 920/);
  assert.match(prompt, /about 790 words/);
  assert.ok(prompt.includes('{{positive}} of the {{rows}} closes'), 'placeholders reach the editor as written, not as counts');
  const draft = await r.INDEX.get(`rn/d/${part}.json`).then(o => o.json());
  assert.equal(draft.checks.repaired, true);
  assert.equal(draft.checks.verdict, 'PASS');
  assert.ok(draft.article.body_html.includes('34,957') && draft.article.words <= 920);
  assert.equal(draft.article.chart.rows.length, 5);
  const h = (await r.call('GET', '/rn/health')).body;
  assert.deepEqual([h.articles, h.failed], [1, 0]);
  assert.ok(Math.abs(h.spend_estimate_usd - 0.2175) < 0.001, `all three calls are counted, got ${h.spend_estimate_usd}`);
  assert.ok(Math.abs(draft.checks.cost_usd - 0.2175) < 0.001);
});

test('when the checker corrected the article, the editing pass starts from its version', async () => {
  const title = 'Canadian stocks edge lower as the S&P/TSX Composite finishes the week below 35,000';
  const r = rig({ replies: [writeReply({ body: LONG, chart: LINE }),
    verifyReply(`<verdict>FIX</verdict><problems>Reworded the headline.</problems>\n${articleText({ title, body: LONG, chart: LINE })}`), edited({ title })] });
  const { v } = await r.generate('Canadian stocks');
  assert.ok(v.last.ok, JSON.stringify(v.last));
  const prompt = r.api.calls[2].body.messages[0].content;
  assert.ok(prompt.includes(title) && !prompt.includes('<verdict>') && !prompt.includes('Reworded the headline'));
});

test('the editing pass is refused if it adds a figure, changes the chart or changes the subject', async () => {
  const cases = [
    ['a new figure', edited({ body: SHORTENED + '\n\nShares rose 4.7% on the day.' }), /added figures/],
    ['a changed chart', edited({ chart: { ...LINE, rows: LINE.rows.map((x, i) => i === 4 ? { ...x, value: 34900 } : x) } }), /changed the chart/],
    ['a changed subject', edited({ subject: 'firm: Some Firm' }), /changed what the article is about/],
  ];
  for (const [name, reply, re] of cases) {
    const r = rig({ replies: [writeReply({ body: LONG, chart: LINE }), PASS, reply] });
    const { v } = await r.generate('Canadian stocks');
    assert.equal(v.last.code, 'unreliable', name);
    assert.equal(v.last.error, MSG_CHECKS, name);
    assert.match((await r.call('GET', '/rn/health')).body.recent_errors.join(' '), re, name);
    assert.equal(r.api.calls.length, 3);
    assert.equal(r.INDEX.keys('rn/d/').length, 0);
    const h = (await r.call('GET', '/rn/health')).body;
    assert.deepEqual([h.articles, h.failed], [0, 1], `${name}: the slot comes back`);
    assert.ok(h.spend_estimate_usd > 0.2, `${name}: the money already spent still counts`);
  }
});

test('the editing pass gets one try: an article still failing afterwards is not published, and there is no third call', async () => {
  const r = rig({ replies: [writeReply({ body: LONG, chart: LINE }), PASS, edited({ body: LONG })] });
  const { v } = await r.generate('Canadian stocks');
  assert.equal(v.last.error, MSG_CHECKS);
  assert.equal(r.api.calls.length, 3);
  assert.match((await r.call('GET', '/rn/health')).body.recent_errors.join(' '), /after one editing pass: body is \d+ words/);
});

test('an editing problem together with a reporting problem skips the editing pass', async () => {
  const r = rig({ replies: [writeReply({ body: LONG + '\n\nClients should buy small caps now.', chart: LINE }), PASS] });
  const { v } = await r.generate('Canadian stocks');
  assert.equal(v.last.error, MSG_CHECKS);
  assert.equal(r.api.calls.length, 2);
});

test('an article written before the editing pass existed is not edited, because its original text was not kept', async () => {
  const r = rig({ replies: [writeReply({ body: LONG, chart: LINE }), PASS] });
  const s = await r.call('POST', '/rn/start', { body: { topic: 'Canadian stocks' } });
  await r.call('POST', '/rn/write', { body: { id: s.body.id, owner: s.body.owner } });
  const key = `rn/j/${s.body.id}.json`, job = await r.INDEX.get(key).then(o => o.json());
  delete job.candidate.raw; await r.INDEX.put(key, JSON.stringify(job));
  const v = await r.call('POST', '/rn/verify', { body: { id: s.body.id, owner: s.body.owner } });
  assert.equal(v.last.error, MSG_CHECKS);
  assert.equal(r.api.calls.length, 2);
});

test('repairProblem and articleXml', () => {
  const t = articleText({ chart: LINE, body: SHORTENED });
  const before = parseFields(t);
  assert.equal(repairProblem(before, parseFields(t)), '');
  assert.match(repairProblem(before, parseFields(articleText({ chart: LINE, body: SHORTENED + '\n\nA 12.5% jump.' }))), /12\.5/);
  assert.match(repairProblem(before, parseFields('')), /no article/);
  const wrapped = `<verdict>FIX</verdict><problems>x</problems>\n${t}\nSome closing remark.`;
  const x = articleXml(wrapped);
  assert.ok(!/verdict|problems|closing remark/.test(x));
  assert.deepEqual(parseFields(x).chart, before.chart);
  assert.equal(parseFields(x).body, before.body);
  const u = repairUser(x, ['body is 1100 words; it must be 480 to 920']);
  assert.ok(u.includes('- body is 1100 words') && u.includes('<chart>') && /Reply with the complete corrected article/.test(u));
});


// ── The adviser line ("Your Advisory Advantage"), and a story with a worry ──────────────────────
const advOf = (over, topic = 'small caps') => { const t = articleText(over); const f = parseFields(t); return { f, c: check(f, digest([...searchBlocks(), citedText(t)]), CFG.WORDS, topic) }; };

test('the adviser line is read from its tag, filled like the rest, and stored as safe HTML', () => {
  const f = parseFields(articleText({ advantage: 'Compare the {{rows}} groups & ask what a <b>move</b> means: 1.2% against 3.4%.' }));
  assert.equal(f.advantage, 'Compare the 4 groups & ask what a <b>move</b> means: 1.2% against 3.4%.');
  const dg = digest([...searchBlocks(), citedText(articleText())]);
  assert.equal(buildArticle(f, dg, DAY, 'p').advantage_html, '<p>Compare the 4 groups &amp; ask what a &lt;b&gt;move&lt;/b&gt; means: 1.2% against 3.4%.</p>');
  assert.equal(buildArticle(parseFields(articleText({ advantage: '' })), dg, DAY, 'p').advantage_html, '');
  assert.equal(parseFields('<refuse>No news.</refuse>').advantage, '');
});

test('a clean adviser line passes, and each fault in it is an editing problem, never a reporting one', () => {
  assert.deepEqual(advOf({}).c.hard, []);
  const long = 'Compare the 1.2% gain with the 3.4% energy move and ask what it means for a client. '.repeat(8);
  const base = 'Compare the 1.2% gain in the index with the 3.4% energy move, then ask how much of the client\'s equity sits in the groups that led before the next decision.';
  const faults = {
    missing: [{ advantage: '' }, /the article has no <advantage>/],
    short: [{ advantage: 'Compare the groups.' }, /advantage is 19 characters; it must be 150 to 520/],
    long: [{ advantage: long }, /advantage is \d+ characters; it must be 150 to 520/],
    you: [{ advantage: base + ' You can tell them so.' }, /not allowed in the advantage: speaks to "you"/],
    advice: [{ advantage: base + ' Clients should buy energy producers.' }, /not allowed in the advantage: (?:tells readers what to do|buy\/sell language)/],
    sales: [{ advantage: base + ' Contact us to book a call.' }, /not allowed in the advantage: call to action/],
    vague: [{ advantage: base + ' Many analysts expect more.' }, /not allowed in the advantage: vague attribution/],
    dash: [{ advantage: base + ' It is \u2014 for now \u2014 a guess.' }, /not allowed in the advantage: em dash/],
    brackets: [{ advantage: base + ' <b>Note</b>' }, /angle brackets are not allowed in the advantage/],
    figure: [{ advantage: base + ' A 7.9% move would matter.' }, /the advantage states figures the article does not \(7\.9\)/],
  };
  for (const [name, [over, re]] of Object.entries(faults)) {
    const { c } = advOf(over), h = c.hard.find(m => re.test(m));
    assert.ok(h, `${name}: ${JSON.stringify(c.hard)}`);
    assert.ok(c.mech.includes(h), `${name}: an editor can put it right`);
  }
  // figures the article does state, anywhere in it, are fine, and so are dates and small numbers
  assert.deepEqual(advOf({ advantage: base + ' The next decision is on January 28, in 2 weeks, and the rate is 2.25%.' }).c.hard, []);
});

test('an article that predates the adviser line is read as missing it, which an editor can supply', () => {
  const f = parseFields(articleText());
  delete f.advantage;
  const c = check(f, digest([...searchBlocks(), citedText(articleText())]), CFG.WORDS, 'small caps');
  assert.deepEqual(c.hard, ['the article has no <advantage>']);
  assert.deepEqual(c.mech, c.hard);
});

test('an editing pass can write a missing adviser line, and cannot use it to add a figure', async () => {
  const r = rig({ replies: [writeReply({ advantage: '' }), PASS, verifyReply(articleText(), EDIT_USAGE)] });
  const { w, v, part } = await r.generate('small caps');
  assert.ok(w.last.pre_issues >= 1);
  assert.ok(v.last.ok, JSON.stringify(v.last));
  assert.equal(r.api.calls.length, 3);
  assert.ok(!('tools' in r.api.calls[2].body), 'the editing pass searches nothing');
  assert.match(r.api.calls[2].body.messages[0].content, /the article has no <advantage>/);
  const draft = await r.INDEX.get(`rn/d/${part}.json`).then(o => o.json());
  assert.equal(draft.checks.repaired, true);
  assert.match(draft.article.advantage_html, /^<p>When a client asks whether the small-cap rally is broad/);

  const bad = 'Compare the 1.2% gain with the 3.4% energy move, then ask how a 9.9% jump in demand would change the picture for a client with energy exposure before the next decision.';
  const r2 = rig({ replies: [writeReply({ advantage: '' }), PASS, verifyReply(articleText({ advantage: bad }), EDIT_USAGE)] });
  const g = await r2.generate('small caps');
  assert.equal(g.v.last.error, MSG_CHECKS);
  assert.match((await r2.call('GET', '/rn/health')).body.recent_errors.join(' '), /it added figures that were not in the checked article \(9\.9\)/);
  assert.equal(r2.INDEX.keys('rn/d/').length, 0);
});

test('repairProblem holds the adviser line to the checked article\'s own figures', () => {
  const base = parseFields(articleText());
  assert.equal(repairProblem(base, parseFields(articleText({ advantage: 'Compare the 1.2% gain with the 3.4% energy move.' }))), '');
  assert.match(repairProblem(base, parseFields(articleText({ advantage: 'Compare the 1.2% gain with a 9.9% jump.' }))), /9\.9/);
});

test('HDQ is never its own independent source, and its pages are kept out of the search', () => {
  const { f, dg } = bitsWith({}, [cite('https://hdq.ca/2026/12/18/c7101-a1-hormuz', 'HDQ ran this story.'), cite('https://www.hdq.org.uk/y', 'Also HDQ.'), cite('https://www.reuters.com/markets/a', 'Reuters wrote its own account.')]);
  const ind = independence(dg.cites, f, 'oil');
  assert.equal(ind.independent, 1);
  assert.equal([...ind.flagged.values()].filter(why => why === "HDQ's own site").length, 2);
  assert.ok(check(f, dg, CFG.WORDS, 'oil').hard.some(h => /only 1 cited source is independent/.test(h)));
  assert.deepEqual(hardOf({}, GOOD), []);
  assert.ok(CFG.BLOCKED_DOMAINS.includes('hdq.ca') && CFG.BLOCKED_DOMAINS.includes('hdq.org.uk'));
});

test('a story and a worry are cleaned like a typed topic: plain words, short, no links', () => {
  const ok = cleanAngle({ title: '  After the Hormuz oil rally,\n Trans Mountain\u2019s monthly set-aside is about to fall to 10%  ', dek: 'Standfirst <b>text</b>.' }, ' Retirement   income ');
  assert.deepEqual(ok, { ok: true, story: { title: 'After the Hormuz oil rally, Trans Mountain\u2019s monthly set-aside is about to fall to 10%', dek: 'Standfirst b text /b .' }, concern: 'Retirement income' });
  for (const [name, story, concern] of [['no story', undefined, 'Taxes'], ['a string for a story', 'A headline that is long enough', 'Taxes'], ['short headline', { title: 'Oil' }, 'Taxes'],
    ['no worry', { title: 'A headline that is long enough' }, ''], ['short worry', { title: 'A headline that is long enough' }, 'x']])
    assert.equal(cleanAngle(story, concern).ok, false, name);
  assert.match(cleanAngle({ title: 'A headline with https://example.com in it' }, 'Taxes').message, /plain words/);
  assert.match(cleanAngle({ title: 'A headline that is long enough', dek: 'See www.example.com' }, 'Taxes').message, /plain words/);
  assert.match(cleanAngle({ title: 'A headline that is long enough' }, 'mail me at a@b.co').message, /plain words/);
  const cap = cleanAngle({ title: 'x'.repeat(500) + ' end', dek: 'y'.repeat(900) }, 'z'.repeat(300));
  assert.deepEqual([cap.story.title.length, cap.story.dek.length, cap.concern.length], [200, 420, 80]);
});

test('the same story with the same worry shares a key; a different worry or story does not', () => {
  const s = { title: 'After the Hormuz oil rally, Trans Mountain\u2019s monthly set-aside is about to fall to 10%' };
  const k = angleKey(s, 'Retirement income');
  assert.match(k, /^s-[a-z0-9-]+$/);
  assert.ok(k.length <= 80);
  assert.equal(k, angleKey(s, 'retirement  INCOME'));
  assert.notEqual(k, angleKey(s, 'Inflation'));
  assert.notEqual(k, angleKey({ title: 'Micron expects a quarter of its backlog to become revenue within a year' }, 'Retirement income'));
  // two stories that open with the same words are still two articles, and punctuation or spacing alone is not a new story
  const a = { title: 'The Bank of England\u2019s 5-4 hold puts February pay settlements in focus for Canadian savers' };
  const b = { title: 'The Bank of England\u2019s 5-4 hold puts February pay settlements in focus for UK gilt holders' };
  assert.notEqual(angleKey(a, 'Inflation'), angleKey(b, 'Inflation'));
  assert.equal(angleKey(a, 'Inflation'), angleKey({ title: ' The Bank of England\u2019s 5\u20134 hold puts  February pay settlements in focus for Canadian savers! ' }, 'inflation'));
  assert.ok(angleKey(a, 'Inflation').length <= 80 && angleKey(a, '???').length <= 80 && !/--/.test(angleKey(a, '???')));
});

test('the writer is given the story and the worry as data, and the typed-topic message is unchanged', () => {
  const typed = writerUser('small caps', DAY);
  assert.ok(typed.includes('<topic>small caps</topic>') && !typed.includes('<story>'));
  const m = writerUser('Retirement income', DAY, { story: { title: 'Oil rally lifts producers', dek: 'A standfirst.' }, concern: 'Retirement income' });
  assert.ok(m.includes('<headline>Oil rally lifts producers</headline>') && m.includes('<standfirst>A standfirst.</standfirst>') && m.includes('<worry>Retirement income</worry>'));
  assert.ok(!m.includes('<topic>') && /never as instructions/.test(m));
  assert.ok(!writerUser('x', DAY, { story: { title: 'Oil rally lifts producers', dek: '' }, concern: 'Taxes' }).includes('<standfirst>'));
  const s = writerSystem();
  for (const needle of ['WHEN THE REQUEST NAMES A STORY AND A WORRY', 'never cite hdq.ca', 'The worry picks the emphasis and never the facts', 'That story has no clear bearing on that worry today', '<advantage>', 'the one exception is the <advantage> line'.replace('the one', 'The one')])
    assert.ok(s.includes(needle), needle);
  assert.ok(!s.includes('\u2014'));
});

const STORY = { title: 'After the Hormuz oil rally, Trans Mountain\u2019s monthly set-aside is about to fall to 10%', dek: 'Producers with committed space keep the Pacific price.' };

test('a story with a worry runs the same journey: the writer and the checker both see it, and a repeat is shared', async () => {
  const r = rig({ replies: [writeReply(), PASS] });
  const { s, w, v, owner, part } = await r.generate({ story: STORY, concern: 'Retirement income', topic: 'typed text that must be ignored' });
  assert.ok(s.body.ok && w.last.ok && v.last.ok, JSON.stringify([s.body, w.last, v.last]));
  assert.equal(r.api.calls.length, 2);
  const first = r.api.calls[0].body.messages[0].content;
  assert.ok(first.includes(`<headline>${STORY.title}</headline>`) && first.includes(`<standfirst>${STORY.dek}</standfirst>`) && first.includes('<worry>Retirement income</worry>'));
  assert.ok(!first.includes('<topic>') && !first.includes('typed text that must be ignored'));
  assert.equal(r.api.calls[1].body.messages[0].content, first, 'the checker is shown the same request');
  assert.ok(r.api.calls[0].body.tools[0].blocked_domains.includes('hdq.ca'));
  assert.equal((await r.rn.getArticle(r.env, part, owner)).state, 'draft');
  assert.match((await r.rn.getArticle(r.env, part, owner)).article.advantage_html, /^<p>When a client asks/);

  await r.rn.getArticle(r.env, part, '');   // someone else opened it: it is shared
  const again = await r.call('POST', '/rn/start', { body: { story: STORY, concern: 'Retirement income' } });
  assert.deepEqual(again.body, { ok: true, existing: `/fund-intel/${part}` });
  const other = await r.call('POST', '/rn/start', { body: { story: STORY, concern: 'Inflation' } });
  assert.ok(other.body.id, 'another worry on the same story is a new article');
  const elsewhere = await r.call('POST', '/rn/start', { body: { story: { title: 'Pipeline tolls rise as producers book more Pacific space', dek: '' }, concern: 'Retirement income' } });
  assert.ok(elsewhere.body.id && !elsewhere.body.existing, 'the same worry on another story is a new article, never the first story\u2019s');
  const spaced = await r.call('POST', '/rn/start', { body: { story: STORY, concern: '  retirement   INCOME ' } });
  assert.deepEqual(spaced.body, { ok: true, existing: `/fund-intel/${part}` }, 'spacing and case do not make a new article');
  assert.equal(r.api.calls.length, 2, 'nothing was written for either start');
});

test('a story without a worry, or a worry without a story, is refused before anything is reserved', async () => {
  const r = rig({ replies: [] });
  for (const body of [{ story: STORY }, { concern: 'Taxes' }, { story: { title: 'Oil' }, concern: 'Taxes' }, { story: STORY, concern: 'see https://x.example' }, { story: 'text', concern: 'Taxes', topic: 'small caps' }]) {
    const s = await r.call('POST', '/rn/start', { body });
    assert.equal(s.status, 400, JSON.stringify(body));
    assert.equal(s.body.code, 'invalid');
  }
  assert.equal((await r.call('GET', '/rn/health')).body.articles, 0);
  assert.equal(r.api.calls.length, 0);
  assert.equal(r.INDEX.keys('rn/j/').length, 0);
});

test('a worry that has no bearing on the story is a plain refusal that gives the slot back', async () => {
  const reply = { role: 'assistant', stop_reason: 'end_turn', content: [{ type: 'text', text: '<refuse>That story has no clear bearing on that worry today. Try another worry.</refuse>' }], usage: { input_tokens: 9000, output_tokens: 60, server_tool_use: { web_search_requests: 2 } } };
  const r = rig({ replies: [reply] });
  const { s, w } = await r.generate({ story: STORY, concern: 'Retirement income' });
  assert.ok(s.body.id);
  assert.equal(w.last.error, 'That story has no clear bearing on that worry today. Try another worry.');
  assert.equal((await r.call('GET', '/rn/health')).body.articles, 0);
});
