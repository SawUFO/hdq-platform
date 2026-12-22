/**
 * Fund Intel — src/pages/fund-intel-requests.js
 * Routes: /fund-intel (the section page and its request box) and /fund-intel/<article>
 * (The earlier Ask HDQ page that used this address is still served, unlinked, at /ask.)
 *
 * A reader names a topic; the hdq-ask Worker (ask/rn.js) searches the web for what is happening now and writes an
 * ordinary HDQ news article. It is shown with the standard article template, so it looks like every other article:
 * the one difference is the hero, a large headline on solid navy instead of a photo.
 *
 * A new article is a draft only its requester can see. Pressing "Get link", or anyone else opening the link, makes it
 * permanent and lists it here. This file only draws pages; all state lives in the Ask Worker, reached through the RN
 * service binding (or its public address when the binding is absent).
 */
import { pageShell, escHtml, fmtDate, fmtDateShort, DESK_CAT_CLASS, getIssueNo, htmlResponse } from '../shell.js';
import { PAGE_CSS, membershipFooterBand } from './news.js';
import { renderArticle } from './article.js';

export const RN_API = 'https://hdq-ask.jpatherton1.workers.dev';
export const SECTION = 'Fund Intel';
const PATH = '/fund-intel';
const OG_IMAGE = 'https://hdq.ca/rn-og.png';
// Shared articles are kept out of search engines until the first batch has been read by an editor.
// Flip to true to let search engines index them; links, previews and the section page work either way.
export const INDEX_SHARED = false;

async function rnFetch(env, path) {
  try {
    return env.RN ? await env.RN.fetch('https://hdq-ask.internal' + path) : await fetch(RN_API + path);
  } catch { return null; }
}
async function rnJson(env, path) {
  const res = await rnFetch(env, path);
  if (!res || !res.ok) return null;
  try { return await res.json(); } catch { return null; }
}

const CSS = `
.rn-lede { font-size:16px; line-height:1.7; color:var(--n600); margin:0 0 22px; max-width:640px; }
.rn-form { display:flex; gap:10px; margin:0 0 10px; }
.rn-input { flex:1; font:16px 'DM Sans',sans-serif; padding:14px 16px; border:1.5px solid var(--n200); border-radius:6px; background:#fff; color:var(--navy-900); min-width:0; }
.rn-input:focus { outline:none; border-color:var(--gold-400); }
.rn-btn { font:700 15px 'DM Sans',sans-serif; padding:0 24px; border:0; border-radius:6px; background:var(--navy-900); color:#fff; cursor:pointer; white-space:nowrap; }
.rn-btn:hover { background:var(--navy-700); }
.rn-btn:disabled { opacity:.55; cursor:default; }
.rn-hint { font-size:12px; color:var(--n600); margin:0 0 6px; }
.rn-status { display:none; margin:18px 0 6px; padding:14px 16px; background:var(--n50); border-left:3px solid var(--gold-400); font-size:14px; line-height:1.6; color:var(--navy-900); }
.rn-status.err { background:#fdf3f3; border-left-color:#b3261e; }
.rn-status small { display:block; color:var(--n600); margin-top:4px; font-size:12px; }
.rn-list { margin-top:8px; }
.rn-list .news-item { grid-template-columns:1fr; }
.rn-empty { padding:28px 0; color:var(--n600); font-size:14px; line-height:1.7; }
.rn-search { display:flex; gap:8px; }
.rn-search input { flex:1; min-width:0; font:14px 'DM Sans',sans-serif; padding:9px 11px; border:1px solid var(--n200); border-radius:4px; }
.rn-search button { font:600 13px 'DM Sans',sans-serif; padding:0 14px; border:1px solid var(--n200); background:#fff; border-radius:4px; cursor:pointer; }
.rn-how { font-size:13px; line-height:1.7; color:var(--n600); }
.rn-how p { margin:0 0 10px; }
@media(max-width:560px){ .rn-form{flex-direction:column;} .rn-btn{padding:13px;} }

/* Article hero: the headline, large, on solid navy. Replaces the photo block. */
.article-hero--rn { aspect-ratio:auto; min-height:230px; background:var(--navy-900); border-top:4px solid var(--gold-400); display:flex; align-items:flex-end; padding:40px 44px 38px; margin-bottom:22px; }
.article-hero--rn .article-headline { color:#fff; margin:0; font-size:clamp(28px,4.4vw,46px); line-height:1.08; }
@media(max-width:600px){ .article-hero--rn { min-height:180px; padding:28px 22px 26px; } }

/* Draft banner */
.rn-banner { background:var(--navy-900); color:#fff; border-bottom:3px solid var(--gold-400); position:sticky; top:0; z-index:50; }
.rn-banner-in { max-width:1200px; margin:0 auto; padding:12px 24px; display:flex; gap:16px; align-items:center; flex-wrap:wrap; font-size:14px; line-height:1.5; }
.rn-banner-text { flex:1; min-width:240px; }
.rn-banner-text strong { color:var(--gold-400); }
.rn-banner button { font:700 14px 'DM Sans',sans-serif; padding:10px 20px; border:0; border-radius:5px; background:var(--gold-400); color:var(--navy-900); cursor:pointer; }
.rn-banner button:disabled { opacity:.6; cursor:default; }
.rn-banner input { font:13px ui-monospace,Menlo,monospace; padding:8px 10px; border-radius:4px; border:0; min-width:260px; flex:1; }
.rn-notice { background:var(--n50); border:1px solid var(--n200); border-radius:4px; padding:14px 16px; margin-top:32px; font-size:12px; color:var(--n800); line-height:1.55; }
.rn-notice strong { font-weight:600; }
`;

// ── Section page ────────────────────────────────────────────────────────────────────────────────
function listItem(i) {
  return `
<div class="news-item">
  <div>
    <span class="cat-tag ${DESK_CAT_CLASS.fundintel}">${SECTION}</span>
    <a href="${PATH}/${escHtml(i.part)}" class="news-title">${escHtml(i.title)}</a>
    <div class="news-desc">${escHtml(i.dek)}</div>
    <div class="news-meta"><span>${fmtDateShort((i.published_at || '').slice(0, 10))}</span><span class="meta-dot"></span><span>${i.read_time || 3} min</span></div>
  </div>
</div>`;
}

const FORM_SCRIPT = `
<script>
(function(){
  var API=${JSON.stringify(RN_API)};
  var form=document.getElementById('rn-form'),input=document.getElementById('rn-topic'),btn=document.getElementById('rn-go'),box=document.getElementById('rn-status');
  if(!form)return;
  function say(html,err){box.className='rn-status'+(err?' err':'');box.innerHTML=html;box.style.display='block';}
  function last(res){
    var reader=res.body.getReader(),dec=new TextDecoder(),buf='',out=null;
    function eat(line){line=line.trim();if(!line)return;try{out=JSON.parse(line);}catch(e){}}
    return (function pump(){return reader.read().then(function(r){
      if(r.done){eat(buf);return out;}
      buf+=dec.decode(r.value,{stream:true});var parts=buf.split('\\n');buf=parts.pop();parts.forEach(eat);return pump();
    });})();
  }
  function post(path,body){return fetch(API+path,{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(body)});}
  function fail(e){
    btn.disabled=false;input.disabled=false;clearInterval(timer);
    say(((e&&e.error)||'Something went wrong. Try again in a minute.')+'',true);
  }
  var timer=null;
  form.addEventListener('submit',function(ev){
    ev.preventDefault();
    var topic=input.value.trim();
    if(topic.length<3){say('Name a topic first, for example small caps or Canadian bank dividends.',true);return;}
    btn.disabled=true;input.disabled=true;
    var t0=Date.now(),stage='Reading today\\u2019s news';
    function tick(){say(stage+'\\u2026 '+Math.round((Date.now()-t0)/1000)+'s<small>This usually takes about a minute. Keep this page open.</small>');}
    tick();timer=setInterval(tick,1000);
    post('/rn/start',{topic:topic}).then(function(r){return r.json().then(function(j){if(!r.ok||j.error)throw j;return j;});})
    .then(function(s){
      if(s.existing){location.href=s.existing;throw null;}
      stage='Searching current reporting and writing the article';
      return post('/rn/write',{id:s.id,owner:s.owner}).then(last).then(function(w){if(!w||w.error)throw w||{};return s;});
    })
    .then(function(s){
      stage='Checking every figure and date against its source';
      return post('/rn/verify',{id:s.id,owner:s.owner}).then(last).then(function(v){if(!v||v.error)throw v||{};return {s:s,v:v};});
    })
    .then(function(x){
      document.cookie='rno_'+x.v.slug+'='+x.s.owner+'; Max-Age=604800; Path=${PATH}; SameSite=Lax; Secure';
      location.href=x.v.url;
    })
    .catch(function(e){if(e===null)return;fail(e);});
  });
})();
</script>`;

export async function renderFundIntelIndex(env, request) {
  const url = new URL(request.url);
  const q = (url.searchParams.get('q') || '').trim().slice(0, 80);
  const data = await rnJson(env, `/rn/list?limit=24&q=${encodeURIComponent(q)}`);
  const items = data?.items || [];
  const issueNo = await getIssueNo(env);
  const listHtml = items.length
    ? `<div class="news-list rn-list">${items.map(listItem).join('')}</div>`
    : `<div class="rn-empty">${data === null ? `${SECTION} is not available right now. Please try again shortly.`
      : q ? `Nothing here matches &ldquo;${escHtml(q)}&rdquo;.` : 'No articles here yet. Name a topic above and the first one is yours.'}</div>`;

  const body = `
<div class="content-area"><div class="container">
  <div class="content-grid">
    <div style="min-width:0;">
      <div class="block-header"><h1>${SECTION}</h1></div>
      <p class="rn-lede">Name a fund, a market, a sector or a topic. HDQ searches current reporting and data and writes the news article on what is moving it today, with its sources, then gives you a link.</p>
      <form class="rn-form" id="rn-form" autocomplete="off">
        <input class="rn-input" id="rn-topic" maxlength="160" placeholder="For example: Canadian small caps, dividend funds, the 10-year yield" aria-label="Topic">
        <button class="rn-btn" id="rn-go" type="submit">Write it</button>
      </form>
      <p class="rn-hint">News, not advice. The article is written the same way for everyone.</p>
      <div class="rn-status" id="rn-status" role="status" aria-live="polite"></div>
      <div class="block-header" style="margin-top:34px;"><h6>${q ? `Search — ${escHtml(q)}` : `Recent — ${SECTION}`}</h6></div>
      ${listHtml}
    </div>
    <aside style="display:flex;flex-direction:column;gap:28px;min-width:0;">
      <div>
        <div class="sidebar-label">Search ${SECTION}</div>
        <form class="rn-search" method="get" action="${PATH}"><input name="q" value="${escHtml(q)}" maxlength="80" aria-label="Search articles" placeholder="Search"><button type="submit">Go</button></form>
      </div>
      <div>
        <div class="sidebar-label">How it works</div>
        <div class="rn-how">
          <p>Each article is written on request from current reporting and data, checked automatically against its sources, and published in the same format as every other HDQ article.</p>
          <p>It is general market news. It is not tailored to anyone and is not investment advice.</p>
        </div>
      </div>
    </aside>
  </div>
</div></div>
${membershipFooterBand('en')}`;

  return noStore(htmlResponse(pageShell(body, {
    title: `${SECTION} | HDQ Publishing Canada`,
    activePage: 'fund-intel',
    activeDesk: 'fundintel',
    issueNo,
    canonical: `https://hdq.ca${PATH}`,
    metaDescription: 'Name a fund, market, sector or topic and HDQ writes the news article on what is moving it today, from current reporting and data.',
    robots: q ? 'noindex, follow' : 'index, follow',
    ogImage: OG_IMAGE,
    extraStyle: PAGE_CSS + CSS,
    extraScript: FORM_SCRIPT,
  })));
}

// ── One article ─────────────────────────────────────────────────────────────────────────────────
const NOTICE = `<div class="rn-notice"><strong>Written on request.</strong> HDQ&rsquo;s AI-assisted editorial framework wrote this article from the sources listed, which it searched on the date shown, and checked it automatically against them. It has not had editorial review by a person. See <a href="/editorial-standards" style="color:var(--navy-700);text-decoration:underline;">Editorial Standards</a>.</div>`;

export function sourcesHtml(sources, fallbackText) {
  if (!sources || !sources.length) return escHtml(fallbackText || '');
  const seen = new Set();
  const links = sources.filter(s => /^https?:\/\//.test(s.url) && !seen.has(s.url) && seen.add(s.url)).map(s =>
    `${escHtml(s.name)}: <a href="${escHtml(s.url)}" target="_blank" rel="nofollow noopener noreferrer" style="color:inherit;text-decoration:underline;">${escHtml(s.title || s.url)}</a>`);
  return links.join('; ') + (fallbackText ? `. ${escHtml(String(fallbackText).replace(/^Sources:[^.]*\.\s*/, ''))}` : '');
}

function bannerHtml(part, expires) {
  const days = Math.max(1, Math.ceil((expires - Date.now()) / 86400e3));
  return `
<div class="rn-banner" id="rn-banner"><div class="rn-banner-in">
  <div class="rn-banner-text" id="rn-banner-text"><strong>This is your draft.</strong> Only you can see it. Press Get link to keep it and copy the link to send. If you do not, it is deleted in ${days} day${days === 1 ? '' : 's'}.</div>
  <button type="button" id="rn-get">Get link</button>
</div></div>`;
}

const draftScript = part => `
<script>
(function(){
  var part=${JSON.stringify(part)},API=${JSON.stringify(RN_API)};
  var btn=document.getElementById('rn-get'),text=document.getElementById('rn-banner-text');
  if(!btn)return;
  function owner(){var m=document.cookie.match(new RegExp('(?:^|; )rno_'+part+'=([^;]+)'));return m?m[1]:'';}
  btn.addEventListener('click',function(){
    btn.disabled=true;btn.textContent='One moment\\u2026';
    fetch(API+'/rn/promote',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({slug:part,owner:owner()})})
    .then(function(r){return r.json().then(function(j){if(!r.ok||j.error)throw j;return j;});})
    .then(function(j){
      var link='https://hdq.ca'+j.url;
      var done=function(copied){
        text.innerHTML='<strong>'+(copied?'Link copied.':'Your link:')+'</strong> This article is now permanent and listed on Fund Intel.';
        btn.outerHTML='<input readonly value="'+link+'" onclick="this.select()" aria-label="Link">';
      };
      if(navigator.clipboard&&navigator.clipboard.writeText){navigator.clipboard.writeText(link).then(function(){done(true);},function(){done(false);});}
      else done(false);
    })
    .catch(function(e){btn.disabled=false;btn.textContent='Get link';text.innerHTML='<strong>That did not work.</strong> '+((e&&e.error)||'Try again in a moment.');});
  });
})();
</script>`;

export async function renderFundIntelArticle(env, request, part, notFound) {
  const cookie = request.headers.get('Cookie') || '';
  const m = cookie.split(';').map(s => s.trim()).find(s => s.startsWith(`rno_${part}=`));
  const owner = m ? m.slice(`rno_${part}=`.length) : '';
  const got = await rnJson(env, `/rn/get?slug=${encodeURIComponent(part)}&owner=${encodeURIComponent(owner)}`);
  if (!got || !got.article) return notFound ? notFound() : new Response('Not found', { status: 404 });
  const a = got.article, draft = got.state === 'draft';

  // The store is written by another Worker from model output. The page template puts the headline and standfirst
  // into JSON-LD without escaping angle brackets, so strip them here as well, whatever the writer's own checks did.
  const plain = v => String(v ?? '').replace(/[<>]/g, '');
  const row = {
    slug: a.slug, desk: 'fundintel', article_type: 'request', title: plain(a.title), dek: plain(a.dek),
    brief_html: a.brief_html, body_html: a.body_html, respond_html: '', prospect_html: '',
    key_numbers: a.key_numbers, hero_image: '', hero_caption: '', read_time: a.read_time,
    published_at: a.published_at, tags: plain(a.tags), toolkit_gated: 0, sources_text: plain(a.sources_text),
  };

  // "More from Fund Intel": the newest other shared articles, in the sidebar where other articles show "Also today".
  const more = (await rnJson(env, '/rn/list?limit=5'))?.items?.filter(i => i.part !== part).slice(0, 4) || [];
  const sidebarHtml = more.length ? `
<div class="related-box">
  <div class="related-label">More from ${SECTION}</div>
  ${more.map(r => `
  <a href="${PATH}/${escHtml(r.part)}" class="related-item">
    <div class="related-item-tag" style="color:var(--gold-600);">${SECTION}</div>
    <div class="related-item-title">${escHtml(r.title)}</div>
  </a>`).join('')}
</div>` : '';

  const res = await renderArticle(env, a.slug, true, {
    article: row,
    sidebarHtml,
    plainSources: true,
    sourcesHtml: sourcesHtml(a.sources, a.sources_text),
    heroHtml: `<div class="article-hero article-hero--rn"><h1 class="article-headline" id="article-headline">${escHtml(row.title)}</h1></div>`,
    heroOwnsTitle: true,
    ogImage: OG_IMAGE,
    robots: draft ? 'noindex, nofollow' : (INDEX_SHARED ? 'index, follow' : 'noindex, follow'),
    bannerHtml: draft ? bannerHtml(part, got.expires) : '',
    noticeHtml: NOTICE,
    footerScript: draft ? draftScript(part) : '',
    pageStyle: CSS,
  });
  // A draft page is for one person (it changes when they press Get link): never let a cache keep it.
  return draft ? noStore(res) : res;
}

function noStore(res) {
  const headers = new Headers(res.headers);
  headers.set('Cache-Control', 'private, no-store');
  return new Response(res.body, { status: res.status, headers });
}
