/**
 * HDQ shared page shell — masthead, desk nav, footer, scripts.
 * All dynamic pages call pageShell(content, opts) to wrap their body.
 *
 * FRENCH EDITION. Language reaches this file two ways. Page templates pass
 * `lang` in the pageShell opts object; the small exported helpers below take
 * `lang` as a trailing argument. Both default to 'en', so every English call
 * site is unchanged and every English byte of output is identical to what it
 * was before the French edition existed.
 */
import {
  FR_DESK_PATH, FR_DESK_DISPLAY, FR_DESK_BYLINE, FR_ROUTES, FR_UI,
  FR_FOOTER, FR_SITE, FR_STATIC, FR_DATE_ARRAYS, fmtDateFR, fmtDateShortFR,
} from './fr-strings.js';
import { weeklyEnabled, weeklyPath } from './weekly/editions.js';
import { COPY, URLS, institutionalHref, footerContactColumn } from './site-copy.js';

/**
 * Helper that pages call to get the current issue number from D1.
 * Counts every article ever published. Used by the news index, home page,
 * desk pages, and archive — anywhere that displays site-level chrome.
 * For individual articles, use getArticleIssueNo(env, slug) instead so
 * the No. reflects that article's own position in publish order.
 */
export async function getIssueNo(env) {
  try {
    // env.DB_EN is present only on French requests and points at the English
    // database. The French edition carries English issue numbers deliberately:
    // it is the same publication, and an edition that restarts its own count at
    // No. 1 announces itself as an add-on rather than an edition.
    const db = env.DB_EN || env.DB;
    const row = await db.prepare(`SELECT COUNT(*) as total FROM articles`).first();
    return row?.total || 0;
  } catch {
    return 0;
  }
}

/**
 * Computes the permanent issue number for a single article — its position
 * in chronological publish order. An article published 42nd is forever No. 42.
 */
export async function getArticleIssueNo(env, publishedAt) {
  try {
    // English database when one is offered — see getIssueNo. A French article
    // shares its source's published_at exactly, so this returns the very same
    // number the English article carries.
    const db = env.DB_EN || env.DB;
    const row = await db.prepare(
      `SELECT COUNT(*) as n FROM articles WHERE published_at <= ?`
    ).bind(publishedAt).first();
    return row?.n || 0;
  } catch {
    return 0;
  }
}

/**
 * Site-wide publisher identity, emitted on every page.
 *
 * This is how search engines and AI systems resolve "HDQ" into a specific
 * Canadian financial publisher rather than an ambiguous three-letter acronym.
 * The exact string "HDQ Publishing Canada" must stay byte-identical everywhere
 * it appears: title tags, og:site_name, the RSS channel and here. Variants
 * split the entity instead of reinforcing it.
 *
 * No legalName is claimed, because no legal entity is registered. No personal
 * names appear. publishingPrinciples points at the editorial standards page,
 * which is what carries publisher accountability in place of author bylines.
 */
const ORG_SCHEMA = {
  "@context": "https://schema.org",
  "@type": "NewsMediaOrganization",
  "@id": "https://hdq.ca/#organization",
  "name": "HDQ Publishing Canada",
  "alternateName": ["HDQ", "HDQ Publishing", "hdq.ca"],
  "url": "https://hdq.ca/",
  "logo": {
    "@type": "ImageObject",
    "url": "https://assets.hdq.ca/HDQ_LOGO_Gold.svg"
  },
  "description": "HDQ Publishing Canada publishes independent financial intelligence for the wealth industry, covering Canadian markets, geopolitics, the economy, tax and wealth planning, and investor behaviour.",
  "foundingDate": "2026-05-07",
  "email": "support@hdq.ca",
  "telephone": "+1-647-951-2330",
  "contactPoint": {
    "@type": "ContactPoint",
    "telephone": "+1-647-951-2330",
    "email": "support@hdq.ca",
    "contactType": "customer service",
    "areaServed": "CA",
    "availableLanguage": ["English", "French"]
  },
  // HDQ Canada video channel: the same channel for both editions.
  "sameAs": ["https://www.youtube.com/@HDQCanada"],
  // Both editions are real, full editions of the same publication (not a
  // translated excerpt), so the organization itself knows both languages
  // regardless of which page a crawler happens to land on - a single value
  // here would misrepresent HDQ as English-only to anything reading this
  // entity in isolation.
  "knowsLanguage": ["en-CA", "fr-CA"],
  "publishingPrinciples": "https://hdq.ca/editorial-standards",
  "address": {
    "@type": "PostalAddress",
    "addressLocality": "Toronto",
    "addressRegion": "ON",
    "addressCountry": "CA"
  },
  "audience": {
    "@type": "Audience",
    "audienceType": "Financial advisors, wealth professionals, financial institutions and readers interested in Canadian financial markets"
  },
  "knowsAbout": [
    "Canadian financial markets",
    "Bank of Canada monetary policy",
    "TSX Composite",
    "Canadian tax and wealth planning",
    "Behavioural finance",
    "Geopolitical risk and commodity markets"
  ]
};

export function pageShell(bodyHtml, opts = {}) {
  const {
    title = opts.lang === 'fr' ? FR_SITE.defaultTitle
                               : 'HDQ Publishing Canada | Independent financial intelligence',
    activePage = 'news',
    activeDesk = 'all',
    issueNo = 0,
    extraHead = '',
    extraStyle = '',
    extraScript = '',
    bodyClass = '',
    canonical = '',
    metaDescription = '',
    robots = '',
    ogType = 'website',
    ogImage = '',
    publishedTime = '',
    section = '',
    lang = 'en',
    // Destination for the language toggle. Empty or absent means the page has
    // no counterpart in the other edition, and the control does not render at
    // all — French build brief §6. A toggle that dumps the reader on the wrong
    // homepage reads as broken; an absent one reads as normal.
    toggleHref = '',
  } = opts;

  const fr = lang === 'fr';
  const home = fr ? '/fr' : '/news';
  const aboutHref = fr ? `/fr/${FR_ROUTES.about}` : '/about';

  // Top masthead nav. Archives and Institutional Solutions are first-class
  // entries here, so they are not repeated in the desk strip's "More" menu or
  // as a separate masthead button.
  // Fund Intelligence and Charts have no French edition, so they are absent
  // from the French masthead rather than pointing at English pages.
  const instLabel = COPY[fr ? 'fr' : 'en'].institutionalLabel;
  const navLinks = fr ? [
    { href: '/fr',                          label: FR_UI.news,     key: 'news' },
    ...(weeklyEnabled ? [{ href: weeklyPath('fr'), label: 'Commentaire hebdomadaire pour les clients', key: 'weekly-commentary' }] : []),
    { href: `/fr/${FR_ROUTES.archive}`,     label: FR_UI.archive,  key: 'archive' },
    { href: institutionalHref('fr'),        label: instLabel,      key: 'institutional' },
    { href: URLS.standards.fr,              label: 'Normes éditoriales', key: 'standards' },
    { href: aboutHref,                      label: FR_UI.about,    key: 'about' },
  ] : [
    { href: '/news',                        label: 'News',                key: 'news' },
    (weeklyEnabled ? {href: weeklyPath('en'), label: 'Weekly Commentary for Clients', key: 'weekly-commentary'} : { href: '/fund-intel', label: 'Fund Intel', key: 'fund-intel' }),
    { href: '/charts',                      label: 'Charts',              key: 'charts' },
    { href: '/archive',                     label: 'Archives',            key: 'archive' },
    { href: institutionalHref('en'),        label: instLabel,             key: 'institutional' },
    { href: URLS.standards.en,              label: 'Editorial Standards', key: 'standards' },
    { href: '/about',                       label: 'About',               key: 'about' },
  ];

  // Desk strip. The five desks plus All and the Daily Thread stay visible —
  // that visible row is the publication's breadth at a glance. The lower-cadence
  // and utility items fold into a single "More" menu.
  const deskVisible = fr ? [
    { href: '/fr',                                label: FR_UI.all,                 key: 'all' },
    { href: `/fr/${FR_DESK_PATH.market}`,         label: FR_DESK_DISPLAY.market,    key: 'market' },
    { href: `/fr/${FR_DESK_PATH.geo}`,            label: FR_DESK_DISPLAY.geo,       key: 'geo' },
    { href: `/fr/${FR_DESK_PATH.economy}`,        label: FR_DESK_DISPLAY.economy,   key: 'economy' },
    { href: `/fr/${FR_DESK_PATH.tax}`,            label: FR_DESK_DISPLAY.tax,       key: 'tax' },
    { href: `/fr/${FR_DESK_PATH.behaviour}`,      label: FR_DESK_DISPLAY.behaviour, key: 'behaviour' },
    { href: `/fr/${FR_DESK_PATH.thread}`,         label: FR_DESK_DISPLAY.thread,    key: 'thread' },
  ] : [
    { href: '/news',              label: 'All',              key: 'all' },
    { href: '/market',            label: 'Market',           key: 'market' },
    { href: '/geopolitical',      label: 'Geopolitical',     key: 'geo' },
    { href: '/economy',           label: 'Economy',          key: 'economy' },
    { href: '/tax-wealth',        label: 'Tax &amp; Wealth', key: 'tax' },
    { href: '/behavioural',       label: 'Behavioural',      key: 'behaviour' },
    { href: '/daily-thread',      label: 'Daily Thread',     key: 'thread' },
  ];
  const deskMore = fr ? [
    { href: `/fr/${FR_DESK_PATH.weekend}`, label: FR_DESK_DISPLAY.weekend, key: 'weekend' },
    { href: `/fr/${FR_DESK_PATH.month}`,   label: FR_DESK_DISPLAY.month,   key: 'month' },
  ] : [
    { href: '/weekend',           label: 'Weekend Edition',   key: 'weekend' },
    { href: '/month-at-a-glance', label: 'Month at a Glance', key: 'month' },
  ];

  const navHtml = navLinks.map(l =>
    `<li><a href="${l.href}" class="nav-link${activePage === l.key ? ' active' : ''}">${l.label}</a></li>`
  ).join('');

  const deskVisibleHtml = deskVisible.map(l =>
    `<a href="${l.href}" class="dnav-link${activeDesk === l.key ? ' active' : ''}">${l.label}</a>`
  ).join('');
  const moreActive = deskMore.some(l => l.key === activeDesk);
  // Real anchors, hidden by CSS until opened, so search still sees them.
  const deskMoreLinksHtml = deskMore.map(l =>
    `<a href="${l.href}" class="dnav-more-link${activeDesk === l.key ? ' active' : ''}" role="menuitem">${l.label}</a>`
  ).join('');
  const deskNavHtml = `${deskVisibleHtml}<button type="button" class="dnav-link dnav-more-trigger${moreActive ? ' active' : ''}" id="dnav-more-trigger" aria-haspopup="true" aria-expanded="false" onclick="window.toggleDeskMore()">${fr ? FR_UI.more : 'More'} <span class="dnav-more-caret">&#9662;</span></button>`;

  const mobileNavLinks = navLinks.map(l =>
    `<a href="${l.href}" class="mobile-nav-link" onclick="window.closeMobileNav()">${l.label}</a>`
  ).join('');

  // Vol/No displayed on the right side of the date strip.
  // Vol. 1 covers May 7 2026 through May 6 2027.
  const volNoHtml = issueNo > 0
    ? `<span class="date-volno">Vol. 1 &nbsp;·&nbsp; ${fr ? FR_UI.issueNo(issueNo) : `No. ${issueNo}`}</span>`
    : '';

  // hreflang: only when both the canonical (self) and toggleHref (the real
  // counterpart, already resolved above by articleToggleHref - see its
  // comment) are known. Each language version lists itself plus the other,
  // per Google's documented hreflang requirements; x-default points at the
  // English edition since that's the site's primary/default language.
  let hreflangHtml = '';
  if (canonical && toggleHref) {
    const altHref = `https://hdq.ca${toggleHref}`;
    const enHref = fr ? altHref : canonical;
    const frHref = fr ? canonical : altHref;
    hreflangHtml = `<link rel="alternate" hreflang="en-CA" href="${enHref}">
<link rel="alternate" hreflang="fr-CA" href="${frHref}">
<link rel="alternate" hreflang="x-default" href="${enHref}">`;
  }

  return `<!DOCTYPE html>
<html lang="${fr ? FR_SITE.htmlLang : 'en'}"><head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1.0">
<title>${escHtml(title)}</title>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Bricolage+Grotesque:opsz,wght@12..96,400;12..96,500;12..96,600;12..96,700;12..96,800&family=DM+Sans:ital,opsz,wght@0,9..40,300;0,9..40,400;0,9..40,500;0,9..40,600;1,9..40,400&display=swap" rel="stylesheet">
<link rel="stylesheet" href="/hdq-shared.css">
<link rel="icon" type="image/svg+xml" href="/HDQ_LOGO_Gold_no_outline.svg">
${metaDescription ? `<meta name="description" content="${escHtml(metaDescription)}">` : ''}
${robots ? `<meta name="robots" content="${robots}">` : ''}
${canonical ? `<link rel="canonical" href="${canonical}">` : ''}
${hreflangHtml}
<meta property="og:site_name" content="HDQ Publishing Canada">
<meta property="og:type" content="${ogType}">
<meta property="og:title" content="${escHtml(title)}">
<meta property="og:locale" content="${fr ? FR_SITE.ogLocale : 'en_CA'}">
${canonical ? `<meta property="og:url" content="${canonical}">` : ''}
${metaDescription ? `<meta property="og:description" content="${escHtml(metaDescription)}">` : ''}
${ogImage ? `<meta property="og:image" content="${escHtml(ogImage)}">` : ''}
${publishedTime ? `<meta property="article:published_time" content="${escHtml(publishedTime)}">` : ''}
${section ? `<meta property="article:section" content="${escHtml(section)}">` : ''}
<meta name="twitter:card" content="${ogImage ? 'summary_large_image' : 'summary'}">
<meta name="twitter:title" content="${escHtml(title)}">
${metaDescription ? `<meta name="twitter:description" content="${escHtml(metaDescription)}">` : ''}
${ogImage ? `<meta name="twitter:image" content="${escHtml(ogImage)}">` : ''}
${fr ? '' : '<link rel="alternate" type="application/rss+xml" title="HDQ Publishing Canada" href="https://hdq.ca/feed.xml">'}
<script type="application/ld+json">${JSON.stringify(fr ? { ...ORG_SCHEMA, description: FR_SITE.description } : ORG_SCHEMA)}</script>
${extraHead}
<style>
@media(max-width:768px){
  .desk-nav-inner{display:flex!important;flex-wrap:nowrap!important;overflow-x:scroll!important;-webkit-overflow-scrolling:touch!important;white-space:nowrap!important;}
  .dnav-link{flex-shrink:0!important;white-space:nowrap!important;}
}
${toggleHref ? `.lang-toggle { font-family:'DM Sans',sans-serif; font-size:11px; font-weight:600; letter-spacing:0.1em; text-transform:uppercase; color:rgba(255,255,255,0.55); text-decoration:none; white-space:nowrap; margin-right:20px; padding-bottom:3px; border-bottom:1px solid transparent; transition:color 0.15s, border-color 0.15s; }
.lang-toggle:hover { color:#fff; border-bottom-color:var(--gold-400); }
@media(max-width:640px){ .lang-toggle { display:none; } }
` : ''}.date-volno { color: var(--gold-400); font-family: 'DM Sans', sans-serif; font-size: 11px; font-weight: 600; letter-spacing: 0.08em; text-transform: uppercase; }
${extraStyle}
</style>
<script>
window.openMobileNav=function(){var n=document.getElementById('mobile-nav');if(!n)return;n.style.cssText='display:flex!important;position:fixed;inset:0;z-index:10000;background:#0b1a30;flex-direction:column;overflow-y:auto;';document.documentElement.style.overflow='hidden';document.body.style.overflow='hidden';};
window.closeMobileNav=function(){var n=document.getElementById('mobile-nav');if(!n)return;n.style.cssText='display:none!important;';document.documentElement.style.overflow='';document.body.style.overflow='';};
document.addEventListener('keydown',function(e){if(e.key==='Escape')window.closeMobileNav();});
</script>
</head><body${bodyClass ? ` class="${bodyClass}"` : ''}>

<!-- MOBILE NAV -->
<div class="mobile-nav-overlay" id="mobile-nav" role="dialog" aria-modal="true" aria-label="Navigation menu">
  <div class="mobile-nav-header">
    <a href="${aboutHref}" class="brand" aria-label="${fr ? 'Accueil HDQ' : 'HDQ Home'}" onclick="window.closeMobileNav()">
      <img src="/HDQ_LOGO_Gold.svg" width="28" height="28" alt="HDQ Logo" style="display:block;">
      <span class="wordmark" style="font-size:18px;">HD<span class="wq">Q</span></span>
    </a>
    <button class="mobile-nav-close" onclick="window.closeMobileNav()" aria-label="Close menu">×</button>
  </div>
  <nav class="mobile-nav-links" aria-label="Mobile navigation">
    ${mobileNavLinks}
    <div class="mobile-nav-divider"></div>
${fr ? `    <a href="/fr/${FR_DESK_PATH.thread}" class="mobile-nav-sub-link" onclick="window.closeMobileNav()">${FR_DESK_DISPLAY.thread}</a>
    <a href="/fr/${FR_DESK_PATH.weekend}" class="mobile-nav-sub-link" onclick="window.closeMobileNav()">${FR_DESK_DISPLAY.weekend}</a>
    <a href="/fr/${FR_DESK_PATH.month}" class="mobile-nav-sub-link" onclick="window.closeMobileNav()">${FR_DESK_DISPLAY.month}</a>
    <a href="${FR_STATIC.legal}" class="mobile-nav-sub-link" onclick="window.closeMobileNav()">${FR_FOOTER.legal.combined}</a>` : `    <a href="/daily-thread" class="mobile-nav-sub-link" onclick="window.closeMobileNav()">Daily Thread</a>
    <a href="/weekend" class="mobile-nav-sub-link" onclick="window.closeMobileNav()">Weekend Edition</a>
    <a href="/month-at-a-glance" class="mobile-nav-sub-link" onclick="window.closeMobileNav()">Month at a Glance</a>
    <a href="/hdq-legal" class="mobile-nav-sub-link" onclick="window.closeMobileNav()">Legal &amp; Disclaimer</a>`}
  </nav>
  <div class="mobile-nav-footer">
${toggleHref ? `    <a href="${toggleHref}" class="mobile-nav-sub-link" style="display:block;margin-bottom:14px;" hreflang="${fr ? 'en-CA' : 'fr-CA'}">${fr ? FR_UI.toggleToEN : FR_UI.toggleToFR}</a>
` : ''}
  </div>
</div>

<!-- MASTHEAD -->
<header class="masthead"><div class="masthead-inner">
  <a href="${aboutHref}" class="brand">
    <img src="/HDQ_LOGO_Gold.svg" width="32" height="32" style="display:block;flex-shrink:0;">
    <span class="wordmark">HD<span class="wq">Q</span></span>
  </a>
  <nav><ul class="nav-links">${navHtml}</ul></nav>
  <div class="nav-right">
${toggleHref ? `    <a href="${toggleHref}" class="lang-toggle" hreflang="${fr ? 'en-CA' : 'fr-CA'}">${fr ? FR_UI.toggleToEN : FR_UI.toggleToFR}</a>
` : ''}    <button type="button" onclick="window.openMobileNav()" aria-label="Open navigation menu"
      style="display:none;flex-direction:column;gap:5px;cursor:pointer;background:none;border:none;padding:8px;margin:0;-webkit-tap-highlight-color:transparent;touch-action:manipulation;" id="hdq-hamburger">
      <span style="display:block;width:22px;height:2px;background:rgba(255,255,255,0.8);border-radius:2px;"></span>
      <span style="display:block;width:22px;height:2px;background:rgba(255,255,255,0.8);border-radius:2px;"></span>
      <span style="display:block;width:22px;height:2px;background:rgba(255,255,255,0.8);border-radius:2px;"></span>
    </button>
    <script>(function(){var b=document.getElementById('hdq-hamburger');if(b&&window.innerWidth<=980)b.style.display='flex';window.addEventListener('resize',function(){if(b)b.style.display=window.innerWidth<=980?'flex':'none';});})();</script>
  </div>
</div></header>

<!-- DATE STRIP -->
<div class="date-strip"><div class="date-strip-inner">
  <span class="date-left"></span>
  ${volNoHtml}
</div></div>

<!-- DESK NAV -->
<div class="desk-nav"><div class="desk-nav-inner">${deskNavHtml}</div><div class="dnav-more-panel" id="dnav-more-panel" role="menu" aria-label="More sections">${deskMoreLinksHtml}</div></div>

${bodyHtml}

<!-- FOOTER -->
${fr ? `<footer><div class="footer-inner">
  <div class="footer-top">
    <div class="footer-brand">
      <a href="${aboutHref}" class="brand" style="margin-bottom:10px;">
        <img src="/HDQ_LOGO_Gold.svg" width="32" height="32" style="display:block;flex-shrink:0;">
        <span class="wordmark" style="font-size:18px;">HD<span class="wq">Q</span></span>
      </a>
      <p>${COPY.fr.footerBlurb}</p>
    </div>
    <div class="footer-nav"><h6>${FR_FOOTER.headings.publication}</h6><ul>
      <li><a href="/fr">${FR_FOOTER.publication.daily}</a></li>
      <li><a href="/fr/${FR_DESK_PATH.thread}">${FR_FOOTER.publication.thread}</a></li>
      <li><a href="/fr/${FR_DESK_PATH.weekend}">${FR_FOOTER.publication.weekend}</a></li>
      <li><a href="/fr/${FR_DESK_PATH.month}">${FR_FOOTER.publication.month}</a></li>
      <li><a href="/fr/${FR_ROUTES.archive}">${FR_FOOTER.publication.archive}</a></li>
    </ul></div>
    ${footerContactColumn('fr')}
    <div class="footer-nav"><h6>${FR_FOOTER.headings.company}</h6><ul>
      <li><a href="${FR_STATIC.forFirms}">${COPY.fr.institutionalLabel}</a></li>
      <li><a href="${aboutHref}">${FR_FOOTER.company.about}</a></li>
      <li><a href="${FR_STATIC.standards}">${FR_FOOTER.company.standards}</a></li>
    </ul></div>
    <div class="footer-nav"><h6>${FR_FOOTER.headings.legal}</h6><ul>
      <li><a href="${FR_STATIC.legal}">${FR_FOOTER.legal.disclaimer}</a></li>
      <li><a href="${FR_STATIC.legal}#terms">${FR_FOOTER.legal.terms}</a></li>
      <li><a href="${FR_STATIC.legal}#privacy">${FR_FOOTER.legal.privacy}</a></li>
      <li><a href="${FR_STATIC.legal}#compliance">${FR_FOOTER.legal.compliance}</a></li>
    </ul></div>
  </div>
  <div class="footer-bottom">
    <span>${COPY.fr.footerCopyright} <a href="${FR_STATIC.legal}" style="color:rgba(255,255,255,0.45);text-decoration:underline;">${FR_FOOTER.legal.combined}</a></span>
    <span class="footer-badge">hdq.ca</span>
  </div>
</div></footer>` : `<footer><div class="footer-inner">
  <div class="footer-top">
    <div class="footer-brand">
      <a href="/about" class="brand" style="margin-bottom:10px;">
        <img src="/HDQ_LOGO_Gold.svg" width="32" height="32" style="display:block;flex-shrink:0;">
        <span class="wordmark" style="font-size:18px;">HD<span class="wq">Q</span></span>
      </a>
      <p>${COPY.en.footerBlurb}</p>
    </div>
    <div class="footer-nav"><h6>Publication</h6><ul>
      <li><a href="/news">Daily Briefing</a></li>
      <li><a href="/daily-thread">Daily Thread</a></li>
      <li><a href="/weekend">Weekend Edition</a></li>
      <li><a href="/month-at-a-glance">Month at a Glance</a></li>
      <li><a href="/archive">Archive</a></li>
    </ul></div>
    ${footerContactColumn('en')}
    <div class="footer-nav"><h6>Company</h6><ul>
      <li><a href="/hdq-whitelabel">Institutional Solutions</a></li>
      <li><a href="/about">About HDQ</a></li>
      <li><a href="/editorial-standards">Editorial Standards</a></li>
    </ul></div>
    <div class="footer-nav"><h6>Legal</h6><ul>
      <li><a href="/hdq-legal">Disclaimer</a></li>
      <li><a href="/hdq-legal#terms">Terms of Use</a></li>
      <li><a href="/hdq-legal#privacy">Privacy Policy</a></li>
      <li><a href="/hdq-legal#compliance">Compliance</a></li>
    </ul></div>
  </div>
  <div class="footer-bottom">
    <span>${COPY.en.footerCopyright} <a href="/hdq-legal" style="color:rgba(255,255,255,0.45);text-decoration:underline;">Legal &amp; Disclaimer</a></span>
    <span class="footer-badge">hdq.ca</span>
  </div>
</div></footer>`}

<script>
${fr ? `(function(){
  var d=new Date();
  var days=${JSON.stringify(FR_DATE_ARRAYS.days)};
  var months=${JSON.stringify(FR_DATE_ARRAYS.months)};
  var n=d.getDate();
  var str=days[d.getDay()]+' '+(n===1?'1er':n)+' '+months[d.getMonth()]+' '+d.getFullYear();
  document.querySelectorAll('.date-left').forEach(function(el){el.textContent=str;});
})();` : `(function(){
  var d=new Date();
  var days=['Sunday','Monday','Tuesday','Wednesday','Thursday','Friday','Saturday'];
  var months=['January','February','March','April','May','June','July','August','September','October','November','December'];
  var str=days[d.getDay()]+', '+months[d.getMonth()]+' '+d.getDate()+', '+d.getFullYear();
  document.querySelectorAll('.date-left').forEach(function(el){el.textContent=str;});
})();`}
(function(){
  var inner=document.querySelector('.desk-nav-inner');
  if(!inner)return;
  var active=inner.querySelector('.dnav-link.active');
  if(active)inner.scrollLeft=active.offsetLeft-(inner.offsetWidth/2)+(active.offsetWidth/2);
})();
window.toggleDeskMore=function(){
  var t=document.getElementById('dnav-more-trigger');
  var p=document.getElementById('dnav-more-panel');
  if(!t||!p)return;
  if(p.classList.contains('open')){p.classList.remove('open');t.setAttribute('aria-expanded','false');return;}
  p.classList.add('open');
  var r=t.getBoundingClientRect();
  var pw=p.offsetWidth||190;
  p.style.top=(r.bottom+2)+'px';
  var left=Math.min(r.left,window.innerWidth-pw-8);
  p.style.left=Math.max(8,left)+'px';
  t.setAttribute('aria-expanded','true');
};
(function(){
  function closeMore(){var t=document.getElementById('dnav-more-trigger');var p=document.getElementById('dnav-more-panel');if(p&&p.classList.contains('open')){p.classList.remove('open');if(t)t.setAttribute('aria-expanded','false');}}
  document.addEventListener('click',function(e){var t=document.getElementById('dnav-more-trigger');var p=document.getElementById('dnav-more-panel');if(!t||!p||!p.classList.contains('open'))return;if(t.contains(e.target)||p.contains(e.target))return;closeMore();});
  document.addEventListener('keydown',function(e){if(e.key==='Escape')closeMore();});
  window.addEventListener('resize',closeMore);
})();
</script>
${extraScript}
</body></html>`;
}

export function escHtml(str) {
  if (!str) return '';
  return String(str)
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;');
}

export function fmtDate(isoDate, lang = 'en') {
  if (lang === 'fr') return fmtDateFR(isoDate);
  if (!isoDate) return '';
  const [y, m, d] = isoDate.split('-');
  const months = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
  return `${months[parseInt(m,10)-1]} ${parseInt(d,10)}, ${y}`;
}

export function fmtDateShort(isoDate, lang = 'en') {
  if (lang === 'fr') return fmtDateShortFR(isoDate);
  if (!isoDate) return '';
  const [, m, d] = isoDate.split('-');
  const months = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
  return `${months[parseInt(m,10)-1]} ${parseInt(d,10)}`;
}

export const DESK_DISPLAY = {
  market:    'Market',
  economy:   'Economy',
  geo:       'Geopolitical',
  tax:       'Tax & Wealth',
  behaviour: 'Behavioural',
  thread:    'Daily Thread',
  weekend:   'Weekend Edition',
  month:     'Month at a Glance',
  fundintel:  'Fund Intel',
};

export const DESK_CAT_CLASS = {
  market:    'cat-market',
  economy:   'cat-economy',
  geo:       'cat-geo',
  tax:       'cat-tax',
  behaviour: 'cat-behaviour',
  thread:    'cat-thread',
  weekend:   'cat-weekend',
  month:     'cat-month',
  fundintel:  'cat-thread',
};

/**
 * Maps a desk code to the full byline string used in article meta lines.
 * E.g. "market" → "The Market Desk", "economy" → "The Economy Desk".
 */
export const DESK_BYLINE = {
  market:    'The Market Desk',
  economy:   'The Economy Desk',
  geo:       'The Geopolitical Desk',
  tax:       'The Tax & Wealth Desk',
  behaviour: 'The Behavioural Desk',
  thread:    'The Daily Thread',
  weekend:   'The Weekend Desk',
  month:     'The Editorial Desk',
};

export function articleUrl(article, lang = 'en') {
  return lang === 'fr' ? `/fr/${article.slug}` : `/${article.slug}`;
}

// ── Language-aware lookups ──────────────────────────────────────────────────
// Every one of these defaults to English, so an existing call site that passes
// no language argument behaves exactly as it did before.

/** Desk display label: 'Market' or 'Marchés'. */
export function deskDisplay(desk, lang = 'en') {
  return (lang === 'fr' ? FR_DESK_DISPLAY[desk] : DESK_DISPLAY[desk]) || desk;
}

/** Desk byline: 'The Market Desk' or 'La rédaction Marchés'. */
export function deskByline(desk, lang = 'en') {
  return (lang === 'fr' ? FR_DESK_BYLINE[desk] : DESK_BYLINE[desk]) || '';
}

/** Desk landing page: '/market' or '/fr/marches'. */
export function deskHref(desk, lang = 'en') {
  if (lang === 'fr') {
    const seg = FR_DESK_PATH[desk];
    return seg ? `/fr/${seg}` : '/fr';
  }
  const map = {
    market:    '/market',
    geo:       '/geopolitical',
    economy:   '/economy',
    tax:       '/tax-wealth',
    behaviour: '/behavioural',
    thread:    '/daily-thread',
    weekend:   '/weekend',
    month:     '/month-at-a-glance',
    fundintel:  '/fund-intel',
  };
  return map[desk] || '/news';
}

/**
 * Where the language toggle points from an article page.
 *
 * From French: the row already carries its English source slug, so no query.
 * From English: ask the French database whether a translation exists.
 *
 * Returns null when there is no counterpart — the signal to render no toggle.
 * Wrapped in try/catch on purpose: a fault on the French side must never be
 * able to break an English article page.
 */
export async function articleToggleHref(env, article, lang = 'en') {
  try {
    if (lang === 'fr') {
      return article?.en_slug ? `/${article.en_slug}` : null;
    }
    if (!env.DB_FR || !article?.slug) return null;
    const row = await env.DB_FR.prepare(
      'SELECT slug FROM articles WHERE en_slug = ?'
    ).bind(article.slug).first();
    return row?.slug ? `/fr/${row.slug}` : null;
  } catch (e) {
    return null;
  }
}

/** Archive URL, optionally filtered: '/archive?tag=x' or '/fr/archives?tag=x'. */
export function archiveUrl(query = '', lang = 'en') {
  const base = lang === 'fr' ? `/fr/${FR_ROUTES.archive}` : '/archive';
  return query ? `${base}?${query}` : base;
}

export function jsonKeyNumbers(raw) {
  try { return JSON.parse(raw || '[]'); } catch { return []; }
}

export function htmlResponse(html) {
  return new Response(html, {
    headers: { 'Content-Type': 'text/html;charset=UTF-8' }
  });
}
