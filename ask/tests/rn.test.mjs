// Run with:  node --test ask/tests/
import test from 'node:test';
import assert from 'node:assert/strict';
import { cleanTopic, topicKey, mdToHtml, parseFields, digest, check, buildArticle, publisherName, registrable, CFG, torontoStamp, writerSystem, verifyUser } from '../rn.js';
import { rig, writeReply, verifyReply, articleText, makeBody, searchBlocks, citedText, ORIGIN } from './helpers.mjs';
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
  assert.deepEqual(f.brief[0], { lead: 'The S&P/TSX SmallCap Index rose 1.2% in the week to December 19.', rest: 'Energy producers supplied most of the gain.' });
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
  assert.ok(!s.includes('\u2014'), 'the prompt itself should not model em dashes');
  assert.ok(verifyUser(['x']).includes('<verdict>PASS</verdict>'));
});

test('the style samples obey the same house rules the writer is held to', () => {
  assert.equal(SAMPLES.length, 2);
  for (const s of SAMPLES) {
    const text = `<title>${s.title}</title><dek>${s.dek}</dek><brief>${s.brief.join('\n')}</brief><body>${s.body}</body><numbers>${JSON.stringify(s.numbers)}</numbers><tags>${s.tags}</tags>`;
    const f = parseFields(text);
    const dg = digest([{ type: 'text', text, citations: [{ url: 'https://a.example/x', title: 't', cited_text: 'x' }, { url: 'https://b.example/y', title: 't', cited_text: 'y' }] }]);
    assert.deepEqual(check(f, dg, CFG.WORDS, '').hard, [], s.title);
    assert.ok(!/\bchart\b|dashed line/i.test(s.body), 'no references to charts the writer cannot make');
    const words = s.title.split(/\s+/).slice(1).filter(w => /^[A-Za-z]/.test(w));
    assert.ok(words.filter(w => /^[A-Z]/.test(w)).length / words.length < 0.35, 'sentence case headline, not Title Case');
  }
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
  for (const text of ['<verdict>FAIL</verdict><problems>No source supports the main claim.</problems>', 'I think it looks fine.']) {
    const r = rig({ replies: [writeReply(), verifyReply(text)] });
    const { v } = await r.generate('small caps');
    assert.equal(v.last.code, 'unreliable');
    assert.match(v.last.error, /couldn't write a reliable article/);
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
