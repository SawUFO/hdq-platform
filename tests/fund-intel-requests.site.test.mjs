// Run with:  node --test tests/fund-intel-requests.site.test.mjs
// Renders the Fund Intel pages with the real site code, a fake D1 and a fake Ask Worker. No network.
import test from 'node:test';
import assert from 'node:assert/strict';
import { fakeD1 } from './fake-d1.mjs';
import { renderFundIntelIndex, renderFundIntelArticle, sourcesHtml, RN_API, INDEX_SHARED } from '../src/pages/fund-intel-requests.js';
import worker from '../src/index.js';
import { buildArticle, parseFields, digest } from '../ask/rn.js';
import { articleText, searchBlocks, citedText } from '../ask/tests/helpers.mjs';

const S = new URL('../scripts/', import.meta.url).pathname;
const D1 = () => fakeD1([S + 'schema.sql', S + 'migrate-add-caption.sql', S + 'migrate-add-sources.sql']);
const PART = '2026-12-21-canadian-small-caps-gain-1-2-in-a-week-abcde';
const NOW = Date.UTC(2026, 11, 21, 23, 0, 0);

function sample(over = {}) {
  const text = articleText(over);
  return buildArticle(parseFields(text), digest([...searchBlocks(), citedText(text)]), NOW, PART);
}
// A fake Ask Worker. `state` decides what /rn/get returns; every request is recorded.
function fakeRn({ state = 'permanent', article = sample(), items, status = 200, expires = NOW + 5 * 86400e3 } = {}) {
  const seen = [];
  return {
    seen,
    fetch: async (url) => {
      const u = new URL(url); seen.push(u.pathname + u.search);
      if (status !== 200) return new Response('{}', { status });
      if (u.pathname === '/rn/get') return new Response(JSON.stringify({ state, article, expires }));
      if (u.pathname === '/rn/list') return new Response(JSON.stringify({ items: items ?? [{ part: PART, title: article.title, dek: article.dek, published_at: article.published_at, tags: article.tags, read_time: article.read_time }] }));
      return new Response('{}', { status: 404 });
    },
  };
}
const env = rn => ({ DB: D1(), RN: rn });
const get = (path, headers = {}) => new Request('https://hdq.ca' + path, { headers });
const count = (s, needle) => s.split(needle).length - 1;
const notFound = () => new Response('nf', { status: 404 });

test('the section page: form, recent list, search, preview image, no caching', async () => {
  const rn = fakeRn();
  const res = await renderFundIntelIndex(env(rn), get('/fund-intel'));
  const html = await res.text();
  assert.equal(res.status, 200);
  assert.equal(res.headers.get('Cache-Control'), 'private, no-store');
  assert.ok(html.includes('id="rn-form"') && html.includes('id="rn-topic"'));
  assert.ok(html.includes(`href="/fund-intel/${PART}"`));
  assert.ok(html.includes('Canadian small caps gain 1.2%'));
  assert.ok(html.includes('<link rel="canonical" href="https://hdq.ca/fund-intel"'));
  assert.ok(html.includes('https://hdq.ca/rn-og.png'));
  assert.ok(html.includes('content="index, follow"'));
  assert.ok(html.includes(JSON.stringify(RN_API)) && html.includes('Path=/fund-intel'));
  assert.ok(rn.seen[0].startsWith('/rn/list?limit=24&q='));
});

test('searching sets noindex and cannot inject markup', async () => {
  const q = '"><script>alert(1)</script>';
  const rn = fakeRn({ items: [] });
  const html = await (await renderFundIntelIndex(env(rn), get('/fund-intel?q=' + encodeURIComponent(q)))).text();
  assert.ok(html.includes('content="noindex, follow"'));
  assert.ok(!html.includes('<script>alert(1)</script>'));
  assert.ok(rn.seen[0].includes(encodeURIComponent(q)));
  assert.ok(html.includes('Nothing here matches'));
});

test('if the Ask Worker is down the page still loads and says so', async () => {
  const res = await renderFundIntelIndex(env(fakeRn({ status: 500 })), get('/fund-intel'));
  assert.equal(res.status, 200);
  assert.ok((await res.text()).includes('not available right now'));
  const broken = await renderFundIntelIndex({ DB: D1(), RN: { fetch: async () => { throw new Error('boom'); } } }, get('/fund-intel'));
  assert.equal(broken.status, 200);
});

test('a shared article uses the standard article template with a headline hero', async () => {
  const rn = fakeRn();
  const res = await renderFundIntelArticle(env(rn), get(`/fund-intel/${PART}`), PART, notFound);
  const html = await res.text();
  assert.equal(res.status, 200);
  assert.equal(count(html, '<h1'), 1, 'one headline only');
  assert.ok(html.includes('article-hero article-hero--rn'));
  const assets = html.match(/assets\.hdq\.ca\/[^"'\s]*/g) || [];
  assert.deepEqual(assets, ['assets.hdq.ca/HDQ_LOGO_Gold.svg'], 'only the site logo in the organisation data: no photo, no empty image field');
  assert.ok(html.includes('https://hdq.ca/rn-og.png'));
  assert.ok(html.includes(`<link rel="canonical" href="https://hdq.ca/fund-intel/${PART}"`));
  assert.equal(INDEX_SHARED, false);
  assert.ok(html.includes('content="noindex, follow"'));
  assert.ok(!html.includes('rn-banner"'), 'no draft banner on a shared article');
  assert.ok(html.includes('<h2>What moved</h2>'));
  assert.ok(/article-body/.test(html) && /edu-disclaimer/.test(html));
  assert.ok(html.includes('Written on request.') && html.includes('has not had editorial review by a person'));
  assert.ok(html.includes('href="https://www.reuters.com/markets/canada/small-caps-2026-12-19/"') && html.includes('rel="nofollow noopener noreferrer"'));
  assert.ok(html.includes(`https://hdq.ca/fund-intel/${PART}`));      // the share row uses the article's own address
  const markup = html.replace(/<style[\s\S]*?<\/style>/g, '').replace(/<script[\s\S]*?<\/script>/g, '');
  assert.ok(!markup.includes('toolkit-panel') && !markup.includes('class="toolkit'), 'no adviser toolkit panels');
  assert.ok(html.includes('More from Fund Intel') === false, 'no "more" box when there is nothing else to show');
});

test('the structured data is valid and has no image', async () => {
  const html = await (await renderFundIntelArticle(env(fakeRn()), get(`/fund-intel/${PART}`), PART, notFound)).text();
  const blocks = [...html.matchAll(/<script type="application\/ld\+json">([\s\S]*?)<\/script>/g)].map(m => JSON.parse(m[1]));
  const j = blocks.find(b => b['@type'] === 'NewsArticle');
  assert.ok(j, 'article JSON-LD present');
  assert.equal(j.url, `https://hdq.ca/fund-intel/${PART}`);
  assert.equal(j.datePublished, '2026-12-21T18:00:00');
  assert.ok(!('image' in j));
  assert.equal(j.articleSection, 'Fund Intel');
});

test('"More from Fund Intel" lists other shared articles', async () => {
  const other = { part: '2026-12-20-another-article-zzzzz', title: 'Another one', dek: 'd', published_at: '2026-12-20T10:00:00', tags: '', read_time: 4 };
  const html = await (await renderFundIntelArticle(env(fakeRn({ items: [{ part: PART, title: 't' }, other] })), get(`/fund-intel/${PART}`), PART, notFound)).text();
  assert.ok(html.includes('More from Fund Intel') && html.includes('/fund-intel/2026-12-20-another-article-zzzzz'));
  assert.equal(count(html, `href="/fund-intel/${PART}"`), 0, 'it does not list itself');
});

test('a draft shows the banner and Get link, passes the owner cookie on, and is never cached or indexed', async () => {
  const rn = fakeRn({ state: 'draft' });
  const res = await renderFundIntelArticle(env(rn), get(`/fund-intel/${PART}`, { Cookie: `a=b; rno_${PART}=abc123def; z=9` }), PART, notFound);
  const html = await res.text();
  assert.equal(res.headers.get('Cache-Control'), 'private, no-store');
  assert.ok(html.includes('content="noindex, nofollow"'));
  assert.ok(html.includes('This is your draft.') && html.includes('id="rn-get"') && html.includes('deleted in 5 days'));
  assert.ok(html.includes(`rno_'+part+'=`) && html.includes('/rn/promote'));
  assert.ok(rn.seen[0].includes(`owner=abc123def`) && rn.seen[0].includes(`slug=${PART}`));
  assert.ok(!rn.seen[0].includes('a=b'), 'only the one cookie is forwarded');
  // a draft with no cookie is still asked for with an empty owner; the Ask Worker decides
  const rn2 = fakeRn({ state: 'permanent' });
  await renderFundIntelArticle(env(rn2), get(`/fund-intel/${PART}`), PART, notFound);
  assert.ok(rn2.seen[0].endsWith('owner='));
});

test('unknown or expired articles are a 404', async () => {
  const res = await renderFundIntelArticle(env(fakeRn({ status: 404 })), get(`/fund-intel/${PART}`), PART, notFound);
  assert.equal(res.status, 404);
  const none = await renderFundIntelArticle({ DB: D1() }, get(`/fund-intel/${PART}`), PART, notFound);   // no binding, public fetch fails
  assert.equal(none.status, 404);
});

test('without the service binding it falls back to the public address', async () => {
  const urls = [], real = globalThis.fetch;
  globalThis.fetch = async u => { urls.push(String(u)); return new Response(JSON.stringify({ state: 'permanent', article: sample() })); };
  try {
    const res = await renderFundIntelArticle({ DB: D1() }, get(`/fund-intel/${PART}`), PART, notFound);
    assert.equal(res.status, 200);
    assert.ok(urls[0].startsWith(RN_API + '/rn/get?slug='));
  } finally { globalThis.fetch = real; }
});

test('hostile text in a stored article cannot break out of the page or the structured data', async () => {
  const evil = sample();
  evil.title = 'Evil </script><script>alert(1)</script> "quote" <img src=x onerror=alert(2)> headline that is long enough';
  evil.dek = 'Dek </script><script>alert(3)</script> with "quotes" and <b>tags</b>.';
  evil.tags = 'entity:x"><script>alert(4)</script>';
  evil.sources = [{ name: 'Bad <b>', title: '<script>alert(5)</script>', url: 'https://ok.example/a?x="><script>alert(6)</script>' }, { name: 'Js', title: 'js', url: 'javascript:alert(7)' }];
  evil.sources_text = 'Sources: Bad <b>.';
  evil.key_numbers = JSON.stringify([{ value: '<i>1</i>', label: '<script>alert(8)</script>' }]);
  const html = await (await renderFundIntelArticle(env(fakeRn({ article: evil })), get(`/fund-intel/${PART}`), PART, notFound)).text();
  for (const n of [1, 2, 3, 4, 5, 6, 7, 8]) assert.ok(!html.includes(`alert(${n})</script>`), `payload ${n}`);
  assert.ok(!html.includes('<img src=x'));
  assert.ok(!html.includes('href="javascript:'));
  for (const m of html.matchAll(/<script type="application\/ld\+json">([\s\S]*?)<\/script>/g)) assert.doesNotThrow(() => JSON.parse(m[1]));
  assert.equal(count(html, '<script>alert'), 0);
  assert.equal(count(html, '</script><script>'), 0);
});

test('sourcesHtml links only http(s), once each, with the publisher first', () => {
  const h = sourcesHtml([{ name: 'Reuters', title: 'A', url: 'https://reuters.com/a' }, { name: 'Reuters', title: 'A', url: 'https://reuters.com/a' }, { name: 'X', title: 'B', url: 'ftp://x' }], 'Sources: Reuters. Retrieved December 21, 2026.');
  assert.equal(count(h, '<a '), 1);
  assert.ok(h.startsWith('Reuters: <a href="https://reuters.com/a"'));
  assert.ok(h.endsWith('Retrieved December 21, 2026.'));
  assert.equal(sourcesHtml([], 'plain <text>'), 'plain &lt;text&gt;');
});

// ── Through the real router ─────────────────────────────────────────────────────────────────────
test('the router sends /fund-intel and /fund-intel/<article> to the new pages and rejects look-alike paths', async () => {
  const E = env(fakeRn());
  const ok = await worker.fetch(get('/fund-intel'), E, {});
  assert.equal(ok.status, 200); assert.ok((await ok.text()).includes('id="rn-form"'));
  assert.equal((await worker.fetch(get('/fund-intel/'), E, {})).status, 200, 'trailing slash');
  const art = await worker.fetch(get(`/fund-intel/${PART}`), E, {});
  assert.equal(art.status, 200); assert.ok((await art.text()).includes('article-hero--rn'));
  for (const bad of ['/fund-intel/abc', '/fund-intel/ABCDEFGHIJKL', '/fund-intel/a/b', '/fund-intel/..%2f..%2fadmin', '/fund-intel/-abcdefgh', '/fund-intelx', '/fund-intel/' + 'a'.repeat(200)])
    assert.equal((await worker.fetch(get(bad), E, {})).status, 404, bad);
});

test('existing routes are untouched', async () => {
  const E = env(fakeRn());
  for (const [path, status] of [['/editorial-standards', 200], ['/about', 200], ['/no-such-page', 404]])
    assert.equal((await worker.fetch(get(path), E, {})).status, status, path);
});

test('the menu and the About card say Fund Intel, and the earlier Ask HDQ page is still served at /ask', async () => {
  const E = env(fakeRn());
  const about = await (await worker.fetch(get('/about'), E, {})).text();
  assert.ok(about.includes('<a href="/fund-intel" class="nav-link">Fund Intel</a>'), 'menu label');
  assert.ok(about.includes('<div class="division-name">Fund Intel</div>'), 'About card');
  assert.ok(!about.includes('Ask HDQ'), 'no Ask HDQ left in the shared chrome');

  const section = await (await worker.fetch(get('/fund-intel'), E, {})).text();
  assert.ok(section.includes('class="nav-link active">Fund Intel</a>'), 'menu highlights Fund Intel on its own page');
  assert.ok(section.includes('<title>Fund Intel | HDQ Publishing Canada</title>'));
  assert.ok(!section.includes('Ask HDQ'));

  const ask = await worker.fetch(get('/ask'), E, {});
  const askHtml = await ask.text();
  assert.equal(ask.status, 200);
  assert.ok(askHtml.includes('<h1>Ask HDQ</h1>'), 'the old page is intact');
  assert.ok(!askHtml.includes('id="rn-form"'), 'and it is not the new one');
});

test('French pages have no Fund Intel entry, as before', async () => {
  const E = { ...env(fakeRn()), DB_FR: D1() };
  const res = await worker.fetch(get('/fr'), E, {});
  assert.equal(res.status, 200);
  assert.ok(!(await res.text()).includes('href="/fund-intel"'));
});
