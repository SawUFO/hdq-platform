import { sourceLinkedArticle } from './source-reference.js';
import { CITATION_CSS } from './documentary-citation.js';
import { lockedNoticeHtml } from '../site-copy.js';
import { PUBLIC_MODE, CONTENT_OPENED } from '../config.js';
import { FR_UI, FR_ARTICLE, FR_LOCK, FR_STATIC, FR_SITE, FR_ROUTES } from '../fr-strings.js';
import { deskDisplay, deskByline, deskHref as deskNavPath, articleToggleHref } from '../shell.js';
import { pageShell, escHtml, fmtDate, DESK_DISPLAY, DESK_CAT_CLASS, DESK_BYLINE, articleUrl, jsonKeyNumbers, htmlResponse, getArticleIssueNo } from '../shell.js';
import { membershipFooterBand } from './news.js';
import advisorContract from '../advisor-presentation.cjs';
import { ADVISOR_CSS, advisorAdvantage, advisorIntelligence, advisorJump } from './advisor-presentation.js';

const ARTICLE_CSS = `
/* ── Article layout ─────────────────────────────────────────────────────── */
.article-wrap { max-width:1200px; margin:0 auto; padding:48px 24px 80px; display:grid; grid-template-columns:1fr 300px; gap:56px; }
@media(max-width:900px){ .article-wrap{grid-template-columns:1fr;gap:40px;padding:32px 16px 60px;} }

article { min-width:0; }

.article-hero { aspect-ratio:16/7; overflow:hidden; border-radius:6px; margin-bottom:0; }
.article-hero img { width:100%; height:100%; object-fit:cover; display:block; }
.article-hero-caption { font-size:11px; color:var(--n500); line-height:1.4; padding:6px 0 24px; font-style:italic; border-bottom:1px solid var(--n100); margin-bottom:4px; }

.article-kicker { display:flex; align-items:center; gap:12px; margin-bottom:14px; }

.article-headline { font-family:'Bricolage Grotesque',sans-serif; font-size:clamp(24px,3.5vw,40px); font-weight:800; line-height:1.1; letter-spacing:-0.02em; color:var(--n900); margin:16px 0 20px; }

.article-byline { font-size:13px; color:var(--n600); display:flex; gap:8px; align-items:center; margin-bottom:28px; padding-bottom:20px; border-bottom:1px solid var(--n200); }
.meta-dot { width:3px; height:3px; background:var(--n400); border-radius:50%; }

/* ── The Brief ──────────────────────────────────────────────────────────── */
.brief-box { background:#fff; border:1px solid var(--n200); border-top:3px solid var(--gold-400); border-radius:0 0 6px 6px; padding:24px 28px 20px; margin-bottom:36px; }
.brief-label { font-family:'DM Sans',sans-serif; font-size:10px; font-weight:700; color:var(--gold-600); letter-spacing:0.14em; text-transform:uppercase; margin-bottom:16px; }
.brief-box ul { margin:0; padding:0; list-style:none; }
.brief-box li { font-size:14px; line-height:1.6; color:var(--n800); padding:11px 0; border-bottom:1px solid var(--n100); display:grid; grid-template-columns:220px 1fr; gap:0; align-items:start; }
.brief-box li:last-child { border-bottom:none; padding-bottom:0; }
.brief-box li strong { color:var(--n900); font-weight:600; display:block; padding-right:20px; }
.brief-box li > span { padding-left:20px; }
@media(max-width:680px){
  .brief-box li { display:block; }
  .brief-box li::after { display:none; }
  .brief-box li > span { padding-left:0; display:inline; }
  .brief-box li strong { display:inline; padding-right:4px; }
}

/* ── Article body ───────────────────────────────────────────────────────── */
.article-body { font-size:15px; line-height:1.75; color:#2a2a2a; }
.article-body p { margin-bottom:20px; }
.article-body h2 { font-family:'Bricolage Grotesque',sans-serif; font-size:22px; font-weight:700; color:var(--n900); margin:36px 0 14px; letter-spacing:-0.01em; }
.article-body h3 { font-family:'Bricolage Grotesque',sans-serif; font-size:18px; font-weight:700; color:var(--n900); margin:28px 0 12px; }
.article-body h4 { font-family:'Bricolage Grotesque',sans-serif; font-size:15px; font-weight:700; color:var(--n900); margin:20px 0 8px; }

/* ── Share row ──────────────────────────────────────────────────────────── */
.share-row { display:flex; gap:10px; margin-top:32px; flex-wrap:wrap; }
.btn-share { font-size:12px; font-weight:600; padding:8px 16px; border-radius:4px; border:1px solid var(--n200); background:#fff; cursor:pointer; color:var(--n800); transition:all 0.15s; text-decoration:none; }
.btn-share:hover { border-color:var(--navy-700); color:var(--navy-700); }

/* ── Subscriber toolkit ─────────────────────────────────────────────────── */
.toolkit-gate { margin-top:48px; border-top:2px solid var(--n200); padding-top:40px; }
.toolkit-header-row { display:flex; align-items:center; justify-content:space-between; margin-bottom:24px; }
.toolkit-title { font-family:'Bricolage Grotesque',sans-serif; font-size:18px; font-weight:700; color:var(--n900); }
.toolkit-badge { font-size:11px; font-weight:700; background:var(--gold-50); color:var(--gold-800); padding:4px 10px; border-radius:20px; letter-spacing:0.06em; text-transform:uppercase; }
.toolkit-panels { display:grid; grid-template-columns:1fr 1fr; gap:20px; }
@media(max-width:768px){ .toolkit-panels{grid-template-columns:1fr;} }
.toolkit-panel { border:1px solid var(--n200); border-radius:6px; overflow:hidden; }
.toolkit-panel-header { background:var(--navy-800); padding:16px 20px; display:flex; align-items:center; gap:10px; cursor:pointer; user-select:none; }
.toolkit-panel-header:hover { background:var(--navy-700); }
.toolkit-panel-icon { font-size:16px; }
.toolkit-panel-label { font-family:'DM Sans',sans-serif; font-size:13px; font-weight:700; color:#fff; letter-spacing:0.04em; text-transform:uppercase; flex:1; }
.toolkit-panel-chevron { color:rgba(255,255,255,0.5); font-size:12px; transition:transform 0.2s; }
.toolkit-panel-header.open .toolkit-panel-chevron { transform:rotate(180deg); }
.toolkit-panel-body { padding:24px; display:none; }
.toolkit-panel-body.open { display:block; }
.toolkit-section { margin-bottom:24px; }
.toolkit-section:last-child { margin-bottom:0; }
.toolkit-section-label { font-size:11px; font-weight:700; color:var(--gold-600); letter-spacing:0.1em; text-transform:uppercase; margin-bottom:10px; }
.toolkit-section p { font-size:13px; line-height:1.65; color:var(--n800); margin-bottom:8px; }
.toolkit-section ul { font-size:13px; line-height:1.65; color:var(--n800); padding-left:18px; }
.toolkit-section ul li { margin-bottom:6px; }
.script-box { background:var(--navy-50); border-left:3px solid var(--gold-400); padding:16px 18px; border-radius:0 4px 4px 0; font-size:13px; line-height:1.7; color:var(--navy-800); font-style:italic; margin:10px 0; }
.email-box { background:#f9f9f9; border:1px solid var(--n200); border-radius:4px; padding:16px 18px; font-size:12px; line-height:1.75; color:var(--n800); margin:10px 0; font-family:'DM Sans',sans-serif; }
.email-box strong { color:var(--n900); }
.checklist-item { display:flex; gap:10px; align-items:flex-start; font-size:13px; color:var(--n800); margin-bottom:8px; line-height:1.5; }
.checklist-item::before { content:'☐'; flex-shrink:0; color:var(--gold-600); font-style:normal; }
.toolkit-disclaimer { font-size:11px; color:var(--n600); line-height:1.5; padding:16px; background:var(--n50); border-radius:4px; margin-top:24px; border:1px solid var(--n200); }
.btn-copy { font-size:11px; font-weight:600; padding:6px 14px; border-radius:4px; border:1px solid var(--n200); background:#fff; cursor:pointer; color:var(--n700); margin-top:8px; transition:all 0.15s; }
.btn-copy:hover { background:var(--navy-700); color:#fff; border-color:var(--navy-700); }
.btn-copy.copied { background:var(--navy-700); color:#fff; border-color:var(--navy-700); }

/* ── Sidebar ────────────────────────────────────────────────────────────── */
.sidebar-sticky { position:sticky; top:80px; display:flex; flex-direction:column; gap:24px; }
.key-numbers { background:var(--navy-900); border-radius:6px; padding:24px; }
.key-numbers-label { font-size:11px; font-weight:700; color:var(--gold-400); letter-spacing:0.1em; text-transform:uppercase; margin-bottom:16px; }
.key-number { border-bottom:1px solid rgba(255,255,255,0.08); padding:14px 0; }
.key-number:last-child { border-bottom:none; padding-bottom:0; }
.key-number-value { font-family:'Bricolage Grotesque',sans-serif; font-size:26px; font-weight:800; color:#fff; line-height:1; margin-bottom:4px; }
.key-number-label { font-size:11px; color:rgba(255,255,255,0.45); }
.related-box { background:#fff; border:1px solid var(--n200); border-radius:6px; padding:20px; }
.related-label { font-size:11px; font-weight:700; color:var(--n600); letter-spacing:0.08em; text-transform:uppercase; margin-bottom:14px; }
.related-item { display:block; padding:12px 0; border-bottom:1px solid var(--n100); text-decoration:none; }
.related-item:last-child { border-bottom:none; padding-bottom:0; }
.related-item-tag { font-size:10px; font-weight:700; text-transform:uppercase; letter-spacing:0.06em; margin-bottom:4px; }
.related-item-title { font-family:'Bricolage Grotesque',sans-serif; font-size:13px; font-weight:700; color:var(--n900); line-height:1.3; transition:color 0.15s; }
.related-item:hover .related-item-title { color:var(--navy-700); }
.sidebar-legal { font-size:11px; color:var(--n600); line-height:1.5; padding:14px; background:var(--n50); border-radius:4px; border:1px solid var(--n200); }

/* ── Chart ──────────────────────────────────────────────────────────────── */
.hdq-chart { margin:32px 0; }
.hdq-chart__title { font-family:'Bricolage Grotesque',sans-serif; font-size:14px; font-weight:700; color:var(--n900); margin-bottom:4px; }
.hdq-chart__subtitle { font-size:12px; color:var(--n600); margin-bottom:12px; }
.hdq-chart__source { font-size:11px; color:var(--n600); margin-top:10px; font-style:italic; }

/* ── Sources ────────────────────────────────────────────────────────────── */
.sources-box { border-top:1px solid var(--n200); margin-top:40px; padding-top:20px; margin-bottom:8px; }
.sources-label { font-size:11px; font-weight:700; color:var(--n600); letter-spacing:0.08em; text-transform:uppercase; margin-bottom:8px; }
.sources-text { font-size:12px; color:var(--n600); line-height:1.6; }

/* ── Educational disclaimer ─────────────────────────────────────────────── */
.edu-disclaimer { background:var(--n50); border:1px solid var(--n200); border-radius:4px; padding:14px 16px; margin-top:32px; margin-bottom:24px; font-size:12px; color:var(--n800); line-height:1.5; font-style:italic; }
.edu-disclaimer strong { font-weight:600; font-style:normal; }
`;

const lockedOverlayCSS = `
.hdq-locked-overlay {
  position: fixed; inset: 0; z-index: 9999;
  display: flex; align-items: center; justify-content: center;
  background: rgba(11,26,48,0.72);
  backdrop-filter: blur(2px); -webkit-backdrop-filter: blur(2px);
}
.hdq-locked-card {
  background: #fff; border-radius: 10px; padding: 44px 40px 36px;
  max-width: 460px; width: 90%; text-align: center;
  box-shadow: 0 24px 80px rgba(0,0,0,0.35);
}
.hdq-locked-logo {
  width: 52px; height: 52px; background: var(--gold-50); border-radius: 50%;
  display: flex; align-items: center; justify-content: center; margin: 0 auto 20px;
}
.hdq-locked-tag {
  display: inline-block; font-size: 11px; font-weight: 700;
  color: var(--navy-700); background: var(--navy-50); border: 1px solid var(--navy-100);
  border-radius: 3px; padding: 4px 10px; letter-spacing: 0.06em;
  text-transform: uppercase; margin-bottom: 20px;
}
.hdq-locked-card h2 {
  font-family: 'Bricolage Grotesque', sans-serif; font-size: 22px; font-weight: 800;
  color: var(--navy-900); margin-bottom: 12px; line-height: 1.2;
}
.hdq-locked-card p { font-size: 13px; color: var(--n600); line-height: 1.7; margin-bottom: 10px; }
.hdq-locked-btn {
  display: block; width: 100%; font-family: 'DM Sans', sans-serif;
  font-size: 14px; font-weight: 700; padding: 14px 24px;
  background: var(--gold-400); color: var(--navy-900);
  border: none; border-radius: 4px; text-decoration: none;
  cursor: pointer; transition: background 0.15s; margin-top: 24px; box-sizing: border-box;
}
.hdq-locked-btn:hover { background: var(--gold-600); color: #fff; }
.hdq-locked-note { font-size: 11px; color: var(--n400); margin-top: 14px; line-height: 1.6; }
body.overlay-active { overflow: hidden; }
`;

export async function renderArticle(env, slug, authed = true, options = {}) {
  const lang = env.LANG || 'en';
  const fr = lang === 'fr';
  const article = options.article || await env.DB.prepare(`SELECT * FROM articles WHERE slug=?`).bind(slug).first();
  if (!article) return new Response(null, { status: 302, headers: { Location: fr ? '/fr' : '/news' } });

  const issueNo = await getArticleIssueNo(env, article.published_at);
  const advisor = authed && advisorContract.isAdvisorArticle(article);
  // options.plainSources: the body and sources are shown exactly as stored, without the documentary
  // source-link rewriting (used by Fund Intel articles, which carry their own source links).
  const reporting = authed && PUBLIC_MODE && !options.plainSources ? await sourceLinkedArticle(article, env, advisor)
    : { body: article.body_html, sources: options.sourcesHtml ?? escHtml(article.sources_text || '') };

  const related = options.sidebarHtml === undefined ? await env.DB.prepare(`
    SELECT * FROM articles
    WHERE substr(published_at,1,10) = substr(?,1,10)
      AND slug != ?
      AND article_type = 'article'
    ORDER BY desk ASC LIMIT ?
  `).bind(article.published_at, slug, options.relatedLimit || 4).all() : null;

  const keyNumbers = jsonKeyNumbers(article.key_numbers);
  const caption = article.hero_caption || 'Photo: iStock.';

  // options.heroHtml replaces the photo block (Fund Intel articles use a headline on solid blue).
  const heroHtml = options.heroHtml ?? `
<div class="article-hero">
  <img src="https://assets.hdq.ca/${escHtml(article.hero_image)}" alt="${escHtml(article.title)}" loading="eager">
</div>
<div class="article-hero-caption">${escHtml(caption)}</div>`;

  const briefHtml = article.brief_html ? `
<section class="brief-box" aria-label="Article summary">
  <div class="brief-label">${fr ? FR_UI.brief : 'The Brief'}</div>
  ${article.brief_html}
</section>` : '';

  // Toolkit: authed users see it open (no password). Guests don't reach this — they see the overlay.
  const toolkitHtml = (article.respond_html || article.prospect_html) ? `
<section class="toolkit-gate">
  <div class="toolkit-header-row">
    <div class="toolkit-title">Advisor Toolkits — ${fmtDate(article.published_at, lang)}</div>
  </div>
  <div class="toolkit-panels">
    ${article.respond_html ? `
    <div class="toolkit-panel">
      <div class="toolkit-panel-header" onclick="togglePanel(this)">
        <span class="toolkit-panel-icon">🛡️</span>
        <span class="toolkit-panel-label">${fr ? FR_ARTICLE.respond : 'Respond'}</span>
        <span class="toolkit-panel-chevron">▼</span>
      </div>
      <div class="toolkit-panel-body">${article.respond_html}</div>
    </div>` : ''}
    ${article.prospect_html ? `
    <div class="toolkit-panel">
      <div class="toolkit-panel-header" onclick="togglePanel(this)">
        <span class="toolkit-panel-icon">🎯</span>
        <span class="toolkit-panel-label">${fr ? FR_ARTICLE.prospect : 'Prospect'}</span>
        <span class="toolkit-panel-chevron">▼</span>
      </div>
      <div class="toolkit-panel-body">${article.prospect_html}</div>
    </div>` : ''}
  </div>
</section>` : '';

  const keyNumbersHtml = keyNumbers.length ? `
<div class="key-numbers">
  <div class="key-numbers-label">${fr ? FR_UI.keyNumbers : 'Key Numbers'}</div>
  ${keyNumbers.map(kn => `
  <div class="key-number">
    <div class="key-number-value">${escHtml(kn.value)}</div>
    <div class="key-number-label">${escHtml(kn.label)}</div>
  </div>`).join('')}
</div>` : '';

  const relatedHtml = options.sidebarHtml ?? ((related.results || []).length ? `
<div class="related-box">
  <div class="related-label">${fr ? FR_UI.alsoToday : 'Also Today'}</div>
  ${(related.results || []).map(r => `
  <a href="${articleUrl(r, lang)}" class="related-item">
    <div class="related-item-tag" style="color:${deskColour(r.desk)};">${escHtml(deskDisplay(r.desk, lang))}</div>
    <div class="related-item-title">${escHtml(r.title)}</div>
  </a>`).join('')}
</div>` : '');

  const deskHref = deskNavPath(article.desk, lang);

  // Locked overlay for guests — shown over the article frame
  const lockedOverlay = !authed ? `
<div class="hdq-locked-overlay">
  <div class="hdq-locked-card">
    <div class="hdq-locked-logo">
      <img src="https://assets.hdq.ca/HDQ_LOGO_Gold_no_outline.svg" alt="HDQ" width="28" height="28">
    </div>
    ${lockedNoticeHtml(typeof lang === 'undefined' ? 'en' : lang)}
    <div class="hdq-locked-note">${fr ? FR_LOCK.note : 'Educational use only. Not investment advice.'}</div>
  </div>
</div>` : '';

  // options.heroOwnsTitle: the supplied hero already carries the <h1>, so it is not printed twice.
  const titleHtml = options.heroOwnsTitle ? '' : `<h1 class="article-headline" id="article-headline">${escHtml(article.title)}</h1>`;
  const body = `
${lockedOverlay}${options.bannerHtml || ''}
<main>
  <div class="article-wrap${advisor ? ' article-wrap--advisor' : ''}">
    <article aria-labelledby="article-headline">${advisor ? `
      ${titleHtml}
      ${heroHtml}
      <div class="advisor-opening">${reporting.opening ?? article.brief_html}</div>` : `
      ${heroHtml}
      <div class="article-kicker">
        <a href="${deskHref}" class="cat-tag ${escHtml(DESK_CAT_CLASS[article.desk] || '')}" style="display:inline-flex;">${escHtml(deskDisplay(article.desk, lang))}</a>
      </div>
      ${titleHtml}`}
      <div class="article-byline">
        <span>${fmtDate(article.published_at, lang)}</span>
        <span class="meta-dot"></span>
        <span>${fr ? FR_UI.readTime(article.read_time) : `${article.read_time} min`}</span>
        <span class="meta-dot"></span>
        <span>${escHtml(deskByline(article.desk, lang) || (fr ? FR_ARTICLE.editorial : 'HDQ Editorial'))}</span>${advisor && article.respond_html?.trim() ? `
        ${advisorJump(lang)}` : ''}
      </div>
      ${advisor ? advisorIntelligence(keyNumbers, lang, 'inline') : authed ? briefHtml : ''}
      ${advisor ? options.beforeBodyHtml || '' : ''}
      <div class="article-body">${authed ? (reporting.body || '') : ''}</div>
      ${advisor && article.respond_html?.trim() ? advisorAdvantage(reporting.advantage ?? article.respond_html, lang) : ''}${authed && article.sources_text ? `
      <div class="sources-box">
        <div class="sources-label">${fr ? FR_UI.sources : 'Sources'}</div>
        <p class="sources-text">${reporting.sources}</p>
      </div>` : ''}
      ${authed ? `${options.noticeHtml || ''}
      <div class="edu-disclaimer">
        <strong>${fr ? FR_ARTICLE.sidebarStrong : 'Educational content only.'}</strong> ${fr ? FR_ARTICLE.eduBody : 'This article is published for informational and professional development purposes. It does not constitute investment advice, financial planning advice, or a recommendation to buy or sell any security. Canadian advisors should apply their own professional judgment.'} <a href="${fr ? FR_STATIC.legal : '/hdq-legal'}" style="color:var(--navy-700);text-decoration:underline;">${fr ? FR_ARTICLE.fullDisclaimer : 'Full disclaimer'}</a>.
      </div>
      <div class="share-row">${advisor ? '' : `
        <button class="btn-share" onclick="copyLink()">${fr ? FR_ARTICLE.copyLink : 'Copy link'}</button>`}
        <a href="mailto:?subject=${encodeURIComponent('HDQ: ' + article.title)}&body=${encodeURIComponent(advisor ? 'https://hdq.ca' + articleUrl(article, lang) : 'Thought you\'d find this useful: https://hdq.ca/' + article.slug)}" class="btn-share">${fr ? FR_ARTICLE.email : 'Email'}</a>
      </div>
      ${advisor ? '' : toolkitHtml}` : ''}
    </article>
    <aside>
      <div class="sidebar-sticky">
        ${advisor ? options.sidebarNavigation || '' : ''}
        ${advisor ? advisorIntelligence(keyNumbers, lang, 'rail') : keyNumbersHtml}
        ${relatedHtml}
        <div class="sidebar-legal">
          <strong>${fr ? FR_ARTICLE.sidebarStrong : 'Educational content only.'}</strong> ${fr ? FR_ARTICLE.sidebarBody : 'Editorial published for the professional development of Canadian financial advisors. Not investment advice.'} <a href="${fr ? FR_STATIC.legal : '/hdq-legal'}" style="color:var(--navy-700);">${fr ? FR_ARTICLE.fullDisclaimer : 'Full disclaimer'}</a>.
        </div>
      </div>
    </aside>
  </div>
</main>
${membershipFooterBand(lang)}`;

  return htmlResponse(pageShell(body, {
    title: options.editionLabel ? `${article.title} — HDQ ${options.editionLabel}` : `${article.title} | HDQ Publishing Canada`,
    activePage: 'news',
    activeDesk: article.desk,
    issueNo,
    // Self-canonical — a French page canonicalising to English is dropped from
    // the index entirely. French build brief §8.
    canonical: `https://hdq.ca/${fr ? 'fr/' : ''}${article.slug}`,
    metaDescription: article.dek || '',
    robots: options.robots ?? 'index, follow',
    ogType: 'article',
    ogImage: options.ogImage ?? `https://assets.hdq.ca/${article.hero_image}`,
    publishedTime: article.published_at,
    section: deskDisplay(article.desk, lang),
    extraHead: articleSchemaTag(article, lang),
    extraStyle: ARTICLE_CSS + lockedOverlayCSS + (advisor ? ADVISOR_CSS + CITATION_CSS + (options.extraStyle || '') : '') + (options.pageStyle || ''),
    extraScript: advisor ? '<script src="/hdq-documentary-citations.js" defer></script>' + (options.extraScript || '')
      : authed ? articleScripts(article, lang) + (options.footerScript || '') : '',
    bodyClass: authed ? '' : 'overlay-active',
    lang,
    // Renders only when a counterpart row exists — French build brief §6.
    toggleHref: await articleToggleHref(env, article, lang),
  }));
}

function articleScripts(article, lang = 'en') {
  const fr = lang === 'fr';
  const articleUrl_ = `https://hdq.ca/${fr ? 'fr/' : ''}${article.slug}`;
  return `
<script>
function togglePanel(header){
  var body=header.nextElementSibling;
  var isOpen=header.classList.contains('open');
  header.classList.toggle('open',!isOpen);
  header.setAttribute('aria-expanded',!isOpen);
  body.classList.toggle('open',!isOpen);
}
function copyEmail(id,btn){
  var el=document.getElementById(id);
  var text=el.innerText;
  var fullText=text+'\\n\\nRead the full article: ${articleUrl_}';
  navigator.clipboard.writeText(fullText).then(function(){
    btn.textContent='Copied \u2713';btn.classList.add('copied');
    setTimeout(function(){btn.textContent='Copy email';btn.classList.remove('copied');},2000);
  });
}
function copyLink(){
  navigator.clipboard.writeText(window.location.href).then(function(){alert('${fr ? FR_ARTICLE.linkCopied : 'Link copied to clipboard.'}');});
}
// Open all toolkit panels by default for authenticated members
document.addEventListener('DOMContentLoaded',function(){
  document.querySelectorAll('.toolkit-panel-header').forEach(function(h){
    var body=h.nextElementSibling;
    h.classList.add('open');
    if(body)body.classList.add('open');
  });
});
</script>`;
}

export function articleSchemaTag(article, lang = 'en', revisionDate = null) {
  const fr = lang === 'fr';
  const url = `https://hdq.ca/${fr ? 'fr/' : ''}${article.slug}`;
  const deskName = deskByline(article.desk, lang) || (fr ? FR_ARTICLE.editorial : 'HDQ Editorial');

  // Controlled tags are stored as "entity:tsx,theme:hormuz-disruption". Strip
  // the category prefix and rehydrate the slug so they read as real keywords.
  const keywords = String(article.tags || '')
    .split(',')
    .map(t => t.split(':').pop().replace(/-/g, ' ').trim())
    .filter(Boolean);

  const schema = {
    "@context": "https://schema.org",
    "@type": "NewsArticle",
    "@id": `${url}#article`,
    "mainEntityOfPage": { "@type": "WebPage", "@id": url },
    "url": url,
    "headline": article.title,
    "description": article.dek || '',
    "datePublished": article.published_at,
    // The page genuinely changed on the open date: the body went from withheld
    // to served and the markup gained structured data. Kept in step with the
    // sitemap lastmod through the same constant so the two can never disagree.
    "dateModified": revisionDate || ((String(article.published_at || '').slice(0, 10) >= CONTENT_OPENED)
      ? article.published_at
      : CONTENT_OPENED),
    "inLanguage": fr ? FR_SITE.htmlLang : "en-CA",
    "articleSection": deskDisplay(article.desk, lang),
    ...(article.hero_image ? { "image": { "@type": "ImageObject", "url": `https://assets.hdq.ca/${article.hero_image}` } } : {}),
    // Desk bylines are the house convention. Naming the desk as an
    // Organization author gives search engines a real author entity to
    // attach to, which an absent author field does not.
    "author": {
      "@type": "Organization",
      "name": deskName,
      "url": "https://hdq.ca/editorial-standards"
    },
    "publisher": { "@id": "https://hdq.ca/#organization" },
    "isPartOf": { "@id": "https://hdq.ca/#organization" },
    // Flips with the publication. While open this declares the article free;
    // when PUBLIC_MODE goes false it declares the article gated, which is what
    // permits indexing of locked content without it counting as cloaking.
    "isAccessibleForFree": PUBLIC_MODE
  };
  if (keywords.length) schema.keywords = keywords.join(', ');

  return `<script type="application/ld+json">${JSON.stringify(schema)}</script>`;
}

function deskColour(desk) {
  const map = { thread:'var(--gold-600)', weekend:'var(--gold-600)', month:'var(--gold-600)' };
  return map[desk] || 'var(--navy-300)';
}

