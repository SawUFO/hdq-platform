/**
 * Fund Intel — src/pages/fund-intel-requests.js
 * Routes: /fund-intel (the section page and its request box) and /fund-intel/<article>
 * (The earlier Ask HDQ page that used this address is still served, unlinked, at /ask.)
 *
 * An adviser taps one of HDQ's current stories and what a client is worried about (or names a topic of their own); the
 * hdq-ask Worker (ask/rn.js) searches the web for what is happening now and writes an ordinary HDQ news article on it.
 * The stories come straight from the article table, so the page costs nothing to draw. The article is shown with the
 * standard article template: the one difference is the hero, a large headline on solid navy instead of a photo.
 *
 * A new article is a draft only its requester can see. Pressing "Get link", or anyone else opening the link, makes it
 * permanent and lists it here. This file only draws pages; all state lives in the Ask Worker, reached through the RN
 * service binding (or its public address when the binding is absent).
 *
 * The owner: opening /fund-intel/owner#<key> once on a phone stores the key in an HttpOnly cookie. A phone that holds
 * it sees a Delete control on every Fund Intel article and list row, and nothing else about the site changes. Visitors
 * never get any of that markup. There is no admin panel: the key is checked by the Ask Worker (ask/rn.js).
 */
import { pageShell, escHtml, fmtDate, fmtDateShort, DESK_CAT_CLASS, DESK_DISPLAY, getIssueNo, htmlResponse } from '../shell.js';
import { PAGE_CSS, membershipFooterBand } from './news.js';
import { renderArticle } from './article.js';
import { renderChart } from '../../ask/rn-chart.js';

export const RN_API = 'https://hdq-ask.jpatherton1.workers.dev';
export const SECTION = 'Fund Intel';
const PATH = '/fund-intel';
const OG_IMAGE = 'https://hdq.ca/rn-og.png';
// Shared articles are kept out of search engines until the first batch has been read by an editor.
// Flip to true to let search engines index them; links, previews and the section page work either way.
export const INDEX_SHARED = false;

async function rnFetch(env, path, init) {
  try {
    return env.RN ? await env.RN.fetch('https://hdq-ask.internal' + path, init) : await fetch(RN_API + path, init);
  } catch { return null; }
}
const rnPost = (env, path, body) => rnFetch(env, path, { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(body) });

// ── The owner ───────────────────────────────────────────────────────────────────────────────────
const KEY_RE = /^[a-f0-9]{32}$/;
const cookieOf = (request, name) => {
  const m = (request.headers.get('Cookie') || '').split(';').map(s => s.trim()).find(s => s.startsWith(name + '='));
  return m ? m.slice(name.length + 1) : '';
};
// The key a paired phone holds, but only if the Ask Worker still accepts it (it may have been replaced).
async function ownerKey(env, request) {
  const key = cookieOf(request, 'fi_key');
  if (!KEY_RE.test(key)) return '';
  const res = await rnPost(env, '/rn/owner', { key });
  return res && res.ok ? key : '';
}
const OWNER_COOKIE = (v, maxAge) => `fi_key=${v}; Path=${PATH}; Max-Age=${maxAge}; Secure; HttpOnly; SameSite=Strict`;
const json = (obj, status = 200, extra = {}) => new Response(JSON.stringify(obj), { status, headers: { 'Content-Type': 'application/json; charset=utf-8', 'Cache-Control': 'private, no-store', ...extra } });
const jsonRequest = request => /^application\/json/i.test(request.headers.get('Content-Type') || '');
async function rnJson(env, path) {
  const res = await rnFetch(env, path);
  if (!res || !res.ok) return null;
  try { return await res.json(); } catch { return null; }
}

const CSS = `
[hidden] { display:none !important; }
.rn-set { border:0; margin:0; padding:0; min-width:0; }
.rn-q { display:block; padding:0; margin:0 0 14px; font:700 clamp(21px,3.4vw,28px)/1.22 'Bricolage Grotesque',sans-serif; letter-spacing:-.012em; color:var(--navy-900); }
.rn-stories { border-top:1px solid var(--n100); margin:0 0 30px; }
.rn-story { position:relative; display:flex; gap:12px; align-items:flex-start; padding:15px 6px; border-bottom:1px solid var(--n100); cursor:pointer; }
.rn-story:hover { background:var(--n50); }
.rn-story input, .rn-chip input { position:absolute; opacity:0; width:1px; height:1px; margin:0; }
.rn-mark { flex:none; width:19px; height:19px; margin-top:2px; border:1.5px solid var(--n400); border-radius:50%; background:#fff; box-sizing:border-box; }
.rn-story input:checked ~ .rn-mark { border-color:var(--gold-400); background:var(--gold-400); box-shadow:inset 0 0 0 3.5px #fff; }
.rn-story input:focus-visible ~ .rn-mark, .rn-chip input:focus-visible + span { outline:2px solid var(--navy-700); outline-offset:2px; }
.rn-story:has(input:checked) { background:var(--n50); }
.rn-story-body { min-width:0; }
.rn-story-title { display:block; margin-top:6px; font:700 15px/1.35 'Bricolage Grotesque',sans-serif; color:var(--n900); }
.rn-step { margin:0 0 6px; }
.rn-worries { display:flex; flex-wrap:wrap; gap:9px; margin:0 0 14px; }
.rn-chip { position:relative; display:inline-block; }
.rn-chip span { display:inline-block; padding:12px 17px; border:1.5px solid var(--n200); border-radius:999px; background:#fff; color:var(--navy-900); font:600 14.5px/1.2 'DM Sans',sans-serif; cursor:pointer; }
.rn-chip:hover span { border-color:var(--navy-700); }
.rn-chip input:checked + span { background:var(--navy-900); border-color:var(--navy-900); color:#fff; }
.rn-own-worry { display:block; width:100%; box-sizing:border-box; margin:0 0 18px; }
.rn-btn.rn-go { padding:15px 32px; font-size:16px; }
.rn-or { margin:34px 0 12px; padding-top:22px; border-top:1px solid var(--n100); font:700 12px/1 'DM Sans',sans-serif; letter-spacing:.09em; text-transform:uppercase; color:var(--n600); }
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
@media(max-width:560px){ .rn-form{flex-direction:column;} .rn-btn{padding:13px;} .rn-btn.rn-go{width:100%;} }

/* Article hero: the headline, large, on solid navy. Replaces the photo block. */
.article-hero--rn { aspect-ratio:auto; min-height:230px; background:var(--navy-900); border-top:4px solid var(--gold-400); display:flex; align-items:flex-end; padding:40px 44px 38px; margin-bottom:22px; }
.article-hero--rn .article-headline { color:#fff; margin:0; font-size:clamp(28px,4.4vw,46px); line-height:1.08; }
@media(max-width:600px){ .article-hero--rn { min-height:180px; padding:28px 22px 26px; } }

.hdq-chart svg { display:block; }

/* Draft banner */
.rn-banner { background:var(--navy-900); color:#fff; border-bottom:3px solid var(--gold-400); position:sticky; top:0; z-index:50; }
.rn-banner-in { max-width:1200px; margin:0 auto; padding:12px 24px; display:flex; gap:16px; align-items:center; flex-wrap:wrap; font-size:14px; line-height:1.5; }
.rn-banner-text { flex:1; min-width:240px; }
.rn-banner-text strong { color:var(--gold-400); }
.rn-banner button { font:700 14px 'DM Sans',sans-serif; padding:10px 20px; border:0; border-radius:5px; background:var(--gold-400); color:var(--navy-900); cursor:pointer; }
.rn-banner button:disabled { opacity:.6; cursor:default; }
.rn-banner input { font:13px ui-monospace,Menlo,monospace; padding:8px 10px; border-radius:4px; border:0; min-width:260px; flex:1; }
.rn-advantage { margin-top:34px; border-top:2px solid var(--gold-400); padding-top:16px; scroll-margin-top:100px; }
.rn-notice { background:var(--n50); border:1px solid var(--n200); border-radius:4px; padding:14px 16px; margin-top:32px; font-size:12px; color:var(--n800); line-height:1.55; }
.rn-notice strong { font-weight:600; }
`;

// ── Section page ────────────────────────────────────────────────────────────────────────────────
// Styles for the owner's controls travel with the controls, so a visitor's page carries no trace of them.
const OWNER_CSS = `<style>
.rn-owner { position:fixed; left:0; right:0; bottom:0; z-index:70; background:#3a3f4b; color:#fff; border-top:3px solid #b3261e; }
.rn-owner-in { max-width:1200px; margin:0 auto; padding:10px 18px calc(10px + env(safe-area-inset-bottom)); display:flex; gap:14px; align-items:center; justify-content:space-between; font-size:13px; }
.rn-owner button, .rn-del { font:700 14px 'DM Sans',sans-serif; padding:11px 18px; border:0; border-radius:5px; background:#b3261e; color:#fff; cursor:pointer; }
.rn-owner button.sure, .rn-del.sure { background:#7f1810; outline:2px solid #fff; }
.rn-owner button:disabled, .rn-del:disabled { opacity:.6; cursor:default; }
.rn-del { padding:6px 12px; font-size:12px; margin-top:8px; }
body.rn-has-owner { padding-bottom:76px; }
</style>`;

const listItem = owner => i => `
<div class="news-item" data-part="${escHtml(i.part)}">
  <div>
    <span class="cat-tag ${DESK_CAT_CLASS.fundintel}">${SECTION}</span>
    <a href="${PATH}/${escHtml(i.part)}" class="news-title">${escHtml(i.title)}</a>
    <div class="news-desc">${escHtml(i.dek)}</div>
    <div class="news-meta"><span>${fmtDateShort((i.published_at || '').slice(0, 10))}</span><span class="meta-dot"></span><span>${i.read_time || 3} min</span></div>
    ${owner ? '<button type="button" class="rn-del" data-del>Delete</button>' : ''}
  </div>
</div>`;

// Delete, in two taps so a stray touch cannot remove anything. Shared by the article bar and the list rows.
const DELETE_JS = `
function rnDelete(btn,part,done){
  if(!btn.classList.contains('sure')){
    btn.classList.add('sure');var was=btn.textContent;btn.textContent='Tap again to delete';
    setTimeout(function(){btn.classList.remove('sure');btn.textContent=was;},5000);return;
  }
  btn.disabled=true;btn.textContent='Deleting\u2026';
  fetch(${JSON.stringify(PATH)}+'/'+part+'/delete',{method:'POST',headers:{'Content-Type':'application/json'},body:'{}',credentials:'same-origin'})
  .then(function(r){return r.json().then(function(j){if(!r.ok||!j.ok)throw j;return j;});})
  .then(function(){done();})
  .catch(function(e){btn.disabled=false;btn.classList.remove('sure');btn.textContent='Delete';alert((e&&e.error)||'That did not work. Try again.');});
}`;
const listDeleteScript = `${OWNER_CSS}<script>${DELETE_JS}
document.addEventListener('click',function(ev){
  var b=ev.target.closest&&ev.target.closest('[data-del]');if(!b)return;
  var row=b.closest('.news-item');rnDelete(b,row.getAttribute('data-part'),function(){row.remove();});
});
</script>`;

// What a client may be worried about, by the desk that ran the story: topics for the news, never anyone's circumstances.
// Six at most. The link to a story is never forced; the writer says so when it is indirect.
const WORRIES = {
  market:    ['A market drop', 'Retirement income', 'Rates and mortgages', 'Dividends and yield', 'Inflation', 'Fund performance'],
  geo:       ['Oil and gas prices', 'A market drop', 'Tariffs and trade', 'Inflation', 'The Canadian dollar', 'Retirement income'],
  economy:   ['Rates and mortgages', 'Inflation', 'Jobs and the economy', 'Housing', 'Retirement income', 'A market drop'],
  tax:       ['Taxes on investments', 'RRSPs and TFSAs', 'Retirement income', 'Estate and inheritance', 'Tax rule changes', 'Inflation'],
  behaviour: ['A market drop', 'Missing out on gains', 'Retirement income', 'Inflation', 'Rates and mortgages', 'Savings and cash'],
  default:   ['A market drop', 'Retirement income', 'Rates and mortgages', 'Taxes', 'Inflation', 'Oil and geopolitics'],
};
const worryKey = desk => (Object.hasOwn(WORRIES, desk) && desk !== 'default' ? desk : 'default');

// The newest stories HDQ has run, as the home page lists them, but never one dated ahead of now. A story's date is Toronto
// time as text, so the comparison is made with a Toronto stamp. Nothing here costs a model call.
const torontoNow = () => new Intl.DateTimeFormat('sv-SE', { timeZone: 'America/Toronto', dateStyle: 'short', timeStyle: 'medium', hourCycle: 'h23' }).format(new Date()).replace(' ', 'T');
async function currentStories(env) {
  try {
    const { results = [] } = await env.DB.prepare(
      `SELECT slug, desk, title, dek FROM articles WHERE article_type = 'article' AND published_at <= ? ORDER BY published_at DESC, id DESC LIMIT 6`).bind(torontoNow()).all();
    return results.filter(r => r && r.title);
  } catch { return []; }
}

const FORM_SCRIPT = `
<script>
(function(){
  var API=${JSON.stringify(RN_API)};
  var pick=document.getElementById('rn-pick'),own=document.getElementById('rn-form'),box=document.getElementById('rn-status');
  if(!own)return;
  var topic=document.getElementById('rn-topic'),timer=null;
  var step2=document.getElementById('rn-step2'),go=document.getElementById('rn-go'),ownWorry=document.getElementById('rn-own-worry');
  var panels=pick?[].slice.call(pick.querySelectorAll('[data-worry-panel]')):[];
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
  function story(){return pick?pick.querySelector('input[name=rn-story]:checked'):null;}
  function worry(){var typed=ownWorry?ownWorry.value.trim():'';if(typed.length>=3)return typed;var c=pick&&pick.querySelector('input[name=rn-worry]:checked');return c?c.value:'';}
  function sync(){if(go)go.disabled=!(story()&&worry());}
  function lock(on){[].forEach.call(document.querySelectorAll('#rn-pick input,#rn-pick button,#rn-form input,#rn-form button'),function(e){e.disabled=on;});if(!on)sync();}
  function fail(e){clearInterval(timer);lock(false);say(((e&&e.error)||'Something went wrong. Try again in a minute.')+'',true);}
  function run(payload){
    lock(true);
    var t0=Date.now(),stage='Reading today\\u2019s news';
    function tick(){say(stage+'\\u2026 '+Math.round((Date.now()-t0)/1000)+'s<small>This usually takes about a minute. Keep this page open.</small>');}
    tick();timer=setInterval(tick,1000);
    post('/rn/start',payload).then(function(r){return r.json().then(function(j){if(!r.ok||j.error)throw j;return j;});})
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
  }
  if(pick){
    pick.addEventListener('change',function(ev){
      var t=ev.target;
      if(t.name==='rn-story'){
        var key=t.getAttribute('data-panel');
        panels.forEach(function(p){p.hidden=p.getAttribute('data-worry-panel')!==key;});
        [].forEach.call(pick.querySelectorAll('input[name=rn-worry]'),function(i){i.checked=false;});
        ownWorry.value='';step2.hidden=false;
        if(step2.scrollIntoView)step2.scrollIntoView({behavior:'smooth',block:'nearest'});
      } else if(t.name==='rn-worry'){ownWorry.value='';}
      sync();
    });
    ownWorry.addEventListener('input',function(){
      if(ownWorry.value.trim())[].forEach.call(pick.querySelectorAll('input[name=rn-worry]'),function(i){i.checked=false;});
      sync();
    });
    pick.addEventListener('submit',function(ev){
      ev.preventDefault();
      var s=story(),w=worry();
      if(!s||!w){say('Pick a story, then what they are worried about.',true);return;}
      var title=s.getAttribute('data-title'),dek=s.getAttribute('data-dek')||'';
      // The plain topic is for an older Ask Worker. A current one reads the story and the worry and ignores it.
      var plain=(w+': '+title).replace(/[<>{}\\[\\]\`\\\\]/g,' ').replace(/\\s+/g,' ').slice(0,160);
      run({topic:plain,story:{title:title,dek:dek},concern:w});
    });
    sync();
  }
  own.addEventListener('submit',function(ev){
    ev.preventDefault();
    var t=topic.value.trim();
    if(t.length<3){say('Name a topic first, for example small caps or Canadian bank dividends.',true);return;}
    run({topic:t});
  });
})();
</script>`;

export async function renderFundIntelIndex(env, request) {
  const url = new URL(request.url);
  const q = (url.searchParams.get('q') || '').trim().slice(0, 80);
  const data = await rnJson(env, `/rn/list?limit=24&q=${encodeURIComponent(q)}`);
  const items = data?.items || [];
  const issueNo = await getIssueNo(env);
  const owner = !!(await ownerKey(env, request));
  const stories = q ? [] : await currentStories(env);

  // The articles written so far. With none yet the section is left out rather than announcing an empty shelf.
  const listHtml = items.length
    ? `<div class="block-header" style="margin-top:34px;"><h6>${q ? `Search — ${escHtml(q)}` : `Recent — ${SECTION}`}</h6></div>
      <div class="news-list rn-list">${items.map(listItem(owner)).join('')}</div>`
    : data === null ? `<div class="rn-empty">${SECTION} is not available right now. Please try again shortly.</div>`
    : q ? `<div class="block-header" style="margin-top:34px;"><h6>Search — ${escHtml(q)}</h6></div><div class="rn-empty">Nothing here matches &ldquo;${escHtml(q)}&rdquo;.</div>` : '';

  // Step one: today's stories. Step two appears when one is tapped: what a client might be worried about, for that desk.
  const panels = [...new Set(stories.map(s => worryKey(s.desk)))].map(key => `
        <div class="rn-worries" role="radiogroup" aria-labelledby="rn-q2" data-worry-panel="${key}" hidden>${WORRIES[key].map(w => `
          <label class="rn-chip"><input type="radio" name="rn-worry" value="${escHtml(w)}"><span>${escHtml(w)}</span></label>`).join('')}
        </div>`).join('');
  const pickHtml = stories.length ? `
      <form class="rn-pick" id="rn-pick" autocomplete="off">
        <fieldset class="rn-set">
          <legend class="rn-q" id="rn-q1">Which story is your client asking about today?</legend>
          <div class="rn-stories">${stories.map((s, i) => `
            <label class="rn-story">
              <input type="radio" name="rn-story" value="${i}" data-panel="${worryKey(s.desk)}" data-title="${escHtml(s.title)}" data-dek="${escHtml(s.dek || '')}">
              <span class="rn-mark" aria-hidden="true"></span>
              <span class="rn-story-body"><span class="cat-tag ${escHtml(DESK_CAT_CLASS[s.desk] || 'cat-market')}">${escHtml(DESK_DISPLAY[s.desk] || 'HDQ')}</span><span class="rn-story-title">${escHtml(s.title)}</span></span>
            </label>`).join('')}
          </div>
        </fieldset>
        <fieldset class="rn-set rn-step" id="rn-step2" hidden>
          <legend class="rn-q" id="rn-q2">What are they worried about?</legend>${panels}
          <input class="rn-input rn-own-worry" id="rn-own-worry" maxlength="80" placeholder="Or say it in your own words" aria-label="Or say what they are worried about in your own words">
          <button class="rn-btn rn-go" id="rn-go" type="submit" disabled>Write it</button>
          <p class="rn-hint" style="margin-top:12px;">General market news, not investment advice.</p>
        </fieldset>
      </form>` : '';

  const body = `
<div class="content-area"><div class="container">
  <div class="content-grid">
    <div style="min-width:0;">
      <div class="block-header"><h1>${SECTION}</h1></div>${pickHtml}
      <form class="rn-own" id="rn-form" autocomplete="off">
        ${pickHtml ? '<p class="rn-or">Or name your own topic</p>' : '<p class="rn-q">What is your client asking about today?</p>'}
        <div class="rn-form">
          <input class="rn-input" id="rn-topic" maxlength="160" placeholder="For example: Canadian small caps" aria-label="Topic">
          <button class="rn-btn" id="rn-go2" type="submit">Write it</button>
        </div>
      </form>
      <div class="rn-status" id="rn-status" role="status" aria-live="polite"></div>
      ${listHtml}
    </div>
    <aside style="display:flex;flex-direction:column;gap:28px;min-width:0;">
      <div>
        <div class="sidebar-label">Search ${SECTION}</div>
        <form class="rn-search" method="get" action="${PATH}"><input name="q" value="${escHtml(q)}" maxlength="80" aria-label="Search articles" placeholder="Search"><button type="submit">Go</button></form>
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
    metaDescription: 'Pick the story a client is asking about and what worries them, and HDQ writes the news article on it from current reporting and data.',
    robots: q ? 'noindex, follow' : 'index, follow',
    ogImage: OG_IMAGE,
    extraStyle: PAGE_CSS + CSS,
    extraScript: FORM_SCRIPT + (owner ? listDeleteScript : ''),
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

// "Your Advisory Advantage", the same section HDQ's own articles close with: what to check or ask when a client raises the
// story. It follows the body. Articles written before it existed carry none, and show none.
export function advantageHtml(a) {
  // Written by another Worker from model output: only paragraphs and emphasis get through, with no attributes.
  const html = typeof a?.advantage_html === 'string'
    ? a.advantage_html.replace(/<(script|style)\b[\s\S]*?<\/\1>/gi, '').replace(/<(?!\/?(?:p|strong|em)\b)[^>]*>/gi, '').replace(/<(\/?)(p|strong|em)\b[^>]*>/gi, '<$1$2>').trim() : '';
  return html ? `\n<section class="rn-advantage" id="advisory-advantage"><h2>Your Advisory Advantage</h2>${html}</section>` : '';
}

// Put the chart after the opening section, before the second heading; with fewer headings it goes at the end.
export function withChart(bodyHtml, chartHtml) {
  const body = String(bodyHtml || '');
  if (!chartHtml) return body;
  const first = body.indexOf('<h2');
  const second = first >= 0 ? body.indexOf('<h2', first + 3) : -1;
  return second > 0 ? body.slice(0, second) + chartHtml + '\n' + body.slice(second) : body + '\n' + chartHtml;
}

const ownerBar = `${OWNER_CSS}
<div class="rn-owner" id="rn-owner"><div class="rn-owner-in">
  <span>Owner view</span>
  <button type="button" id="rn-delete">Delete this article</button>
</div></div>`;
const ownerScript = part => `
<script>${DELETE_JS}
(function(){var b=document.getElementById('rn-delete');if(!b)return;document.body.classList.add('rn-has-owner');
  b.addEventListener('click',function(){rnDelete(b,${JSON.stringify(part)},function(){location.href=${JSON.stringify(PATH)};});});
})();
</script>`;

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
  const isOwner = !!(await ownerKey(env, request));

  // The store is written by another Worker from model output. The page template puts the headline and standfirst
  // into JSON-LD without escaping angle brackets, so strip them here as well, whatever the writer's own checks did.
  const plain = v => String(v ?? '').replace(/[<>]/g, '');
  const row = {
    slug: a.slug, desk: 'fundintel', article_type: 'request', title: plain(a.title), dek: plain(a.dek),
    brief_html: a.brief_html, body_html: withChart(a.body_html, renderChart(a.chart, { source: [...new Set((a.sources || []).map(x => x.name).filter(Boolean))].join(', ') })) + advantageHtml(a), respond_html: '', prospect_html: '',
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
    bannerHtml: (isOwner ? ownerBar : '') + (draft ? bannerHtml(part, got.expires) : ''),
    noticeHtml: NOTICE,
    footerScript: (draft ? draftScript(part) : '') + (isOwner ? ownerScript(part) : ''),
    pageStyle: CSS,
  });
  // A draft page is for one person (it changes when they press Get link), and the owner's view carries the Delete
  // control: never let a cache keep either.
  return draft || isOwner ? noStore(res) : res;
}

// ── Owner routes: pair a phone once, delete an article ─────────────────────────────────────────
const PAIR_PAGE = `<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="robots" content="noindex, nofollow"><title>Fund Intel</title>
<style>body{font:16px/1.6 -apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin:0;padding:40px 22px;color:#1a2233;background:#fff}main{max-width:460px;margin:0 auto}
button{font-weight:600;font-size:15px;font-family:inherit;padding:12px 18px;border:0;border-radius:6px;background:#1a3560;color:#fff;margin-top:14px}p{margin:0 0 10px}small{color:#6b7280}</style></head>
<body><main><h1 style="font-size:22px;margin:0 0 14px">Fund Intel</h1><p id="msg">One moment.</p><div id="act"></div></main>
<script>
(function(){
  var msg=document.getElementById('msg'),act=document.getElementById('act');
  function post(b){return fetch('/fund-intel/owner',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(b),credentials:'same-origin'}).then(function(r){return r.json().then(function(j){return {ok:r.ok&&j.ok,j:j};});});}
  function remove(){act.innerHTML='<button id="rm" type="button">Remove this phone</button>';document.getElementById('rm').onclick=function(){post({remove:true}).then(function(){msg.textContent='This phone no longer has delete access.';act.innerHTML='';});};}
  var key=(location.hash||'').replace(/^#/,'');
  if(/^[a-f0-9]{32}$/i.test(key)){
    post({key:key}).then(function(x){
      history.replaceState(null,'',location.pathname);
      if(x.ok){msg.innerHTML='Done. This phone can now delete Fund Intel articles.<br><small>Open any article or the Fund Intel list and use Delete. Keep the link you opened private.</small>';remove();}
      else msg.textContent='That link is not valid any more.';
    }).catch(function(){msg.textContent='That did not work. Try the link again.';});
  } else {
    fetch('/fund-intel/owner',{credentials:'same-origin',headers:{'Accept':'application/json'}}).then(function(r){return r.json();}).then(function(j){
      if(j.paired){msg.textContent='This phone can delete Fund Intel articles.';remove();} else msg.textContent='Nothing to see here.';
    }).catch(function(){msg.textContent='Nothing to see here.';});
  }
})();
</script></body></html>`;

export async function handleFundIntelOwner(env, request) {
  if (request.method === 'GET') {
    if (/application\/json/i.test(request.headers.get('Accept') || '')) return json({ paired: !!(await ownerKey(env, request)) });
    return new Response(PAIR_PAGE, { headers: { 'Content-Type': 'text/html;charset=UTF-8', 'Cache-Control': 'private, no-store', 'X-Robots-Tag': 'noindex, nofollow' } });
  }
  if (request.method !== 'POST' || !jsonRequest(request)) return json({ error: 'Not allowed.' }, 405);
  const body = await request.json().catch(() => ({}));
  if (body.remove) return json({ ok: true }, 200, { 'Set-Cookie': OWNER_COOKIE('', 0) });
  const key = String(body.key || '').toLowerCase();
  if (!KEY_RE.test(key)) return json({ error: 'Not allowed.' }, 403);
  const res = await rnPost(env, '/rn/owner', { key });
  if (!res || !res.ok) return json({ error: 'Not allowed.' }, res && res.status === 403 ? 403 : 502);
  return json({ ok: true }, 200, { 'Set-Cookie': OWNER_COOKIE(key, 400 * 86400) });
}

export async function handleFundIntelDelete(env, request, part) {
  if (request.method !== 'POST' || !jsonRequest(request)) return json({ error: 'Not allowed.' }, 405);
  const key = cookieOf(request, 'fi_key');
  if (!KEY_RE.test(key)) return json({ error: 'Not allowed.' }, 403);
  const res = await rnPost(env, '/rn/delete', { part, key });
  if (!res) return json({ error: 'Could not reach Fund Intel. Try again.' }, 502);
  if (res.status === 404) return json({ error: 'That article is already gone.' }, 404);
  if (!res.ok) return json({ error: 'Not allowed.' }, res.status === 403 ? 403 : 502);
  return json({ ok: true });
}

function noStore(res) {
  const headers = new Headers(res.headers);
  headers.set('Cache-Control', 'private, no-store');
  return new Response(res.body, { status: res.status, headers });
}
