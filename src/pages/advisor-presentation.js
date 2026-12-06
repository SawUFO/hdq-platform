import { escHtml } from '../shell.js';

const labels = {
  en: {
    intelligence: 'The Intelligence',
    advantage: 'Your Advisory Advantage',
    chart: 'Chart',
    scroll: 'Scroll to read the full chart.',
  },
  fr: {
    intelligence: 'L’intelligence',
    advantage: 'Votre avantage-conseil',
    chart: 'Graphique',
    scroll: 'Faites défiler pour lire le graphique en entier.',
  },
};

export function advisorIntelligence(findings, lang, placement) {
  if (!findings.length) return '';
  const rail = placement === 'rail';
  return `
<section class="advisor-findings advisor-findings--${placement}${rail ? ' key-numbers' : ''}" aria-labelledby="advisor-findings-${placement}">
  <h2 class="key-numbers-label" id="advisor-findings-${placement}">${labels[lang].intelligence}</h2>
  ${findings.map(({ value, label }) => `
  <p class="key-number"><strong class="key-number-value">${escHtml(value)}</strong> <span class="key-number-label">${escHtml(label)}</span></p>`).join('')}
</section>`;
}

export function advisorJump(lang) {
  return `<a class="advisor-jump" href="#advisory-advantage">${labels[lang].advantage}</a>`;
}

export function advisorAdvantage(html, lang) {
  return `
<section class="advisor-advantage article-body" id="advisory-advantage" aria-labelledby="advisor-advantage-title" tabindex="-1">
  <h2 id="advisor-advantage-title">${labels[lang].advantage}</h2>
  ${html}
</section>`;
}

export const ADVISOR_CSS = `
.article-wrap--advisor .article-headline { font-size:clamp(2rem,4vw,3.15rem); line-height:1.08; letter-spacing:-.032em; margin:0 0 22px; }
.article-wrap--advisor .article-hero { border-radius:3px; }
.article-wrap--advisor .article-hero-caption { padding:6px 0 0; border:0; margin-bottom:18px; font-size:.75rem; }
.article-wrap--advisor .advisor-opening { margin:0 0 16px; font-size:clamp(1.075rem,1.7vw,1.3rem); line-height:1.54; color:var(--n900); }
.article-wrap--advisor .article-byline { flex-wrap:wrap; gap:5px 10px; margin:0 0 28px; padding-bottom:14px; }
.article-wrap--advisor .advisor-jump { color:var(--navy-700); text-decoration:underline; text-underline-offset:.18em; }
.article-wrap--advisor .advisor-jump:focus-visible { outline:2px solid var(--navy-700); outline-offset:3px; }
.article-wrap--advisor .article-byline .advisor-jump { margin-inline-start:auto; }
.article-wrap--advisor .advisor-findings--inline { display:none; }
.article-wrap--advisor .advisor-findings strong { display:block; font-size:1.0625rem; line-height:1.25; }
.article-wrap--advisor .advisor-findings .key-number-label { color:var(--n200); font-size:.875rem; line-height:1.45; }
.article-wrap--advisor .article-body { font-size:1.0625rem; line-height:1.68; }
.article-wrap--advisor :is(.article-body,.sources-text) { overflow-wrap:anywhere; }
.article-wrap--advisor .article-body a { color:var(--navy-700); text-decoration:underline; text-underline-offset:.15em; }
.article-wrap--advisor .article-body > :first-child { margin-top:0; }
.article-wrap--advisor .advisor-advantage { margin-top:34px; border-top:2px solid var(--gold-400); padding-top:16px; scroll-margin-top:100px; }
.article-wrap--advisor .hdq-chart { margin:24px 0 10px; }
.article-wrap--advisor .hdq-chart + p[style*="font-size:11px"] { font-size:.875rem !important; }
.article-wrap--advisor .advisor-chart-note { margin:0; padding:6px 0 2px; font-size:.875rem; line-height:1.4; color:var(--n700); }
.article-wrap--advisor .advisor-chart-viewport { max-width:100%; overflow-x:auto; }
.article-wrap--advisor .advisor-chart-viewport:focus-visible { outline:2px solid var(--navy-700); outline-offset:-2px; }
.article-wrap--advisor .advisor-chart-note[hidden] { display:none; }
@media (max-width:900px) {
  .article-wrap--advisor .article-hero { aspect-ratio:120/65; }
  .article-wrap--advisor .sidebar-sticky { position:static; }
  .article-wrap--advisor .advisor-findings--rail { display:none; }
  .article-wrap--advisor .advisor-findings--inline { display:block; border-left:2px solid var(--gold-400); margin:0 0 24px; padding-left:12px; }
  .article-wrap--advisor .advisor-findings--inline .key-numbers-label { margin:0 0 8px; color:var(--navy-700); }
  .article-wrap--advisor .advisor-findings--inline .key-number { padding:0; border:0; }
  .article-wrap--advisor .advisor-findings--inline .key-number + .key-number { margin-top:9px; }
  .article-wrap--advisor .advisor-findings--inline .key-number-value,
  .article-wrap--advisor .advisor-findings--inline .key-number-label { display:inline; color:var(--n900); font-family:inherit; font-size:.9375rem; line-height:1.55; }
  .article-wrap--advisor .hdq-chart :is([style*="font-size:10px"],[style*="font-size:11px"],[style*="font-size:12px"],[style*="font-size:13px"]):not(svg *) { font-size:14px !important; }
}
@media (max-width:640px) {
  .article-wrap--advisor .article-headline { font-size:clamp(1.75rem,7vw,2.25rem); margin-bottom:16px; }
  .article-wrap--advisor .article-byline .advisor-jump { flex-basis:100%; margin-inline-start:0; }
}
`;

export function advisorChartScript(lang) {
  return `
<script>
document.addEventListener('DOMContentLoaded', function () {
  const labels = ${JSON.stringify({ region: labels[lang].chart, hint: labels[lang].scroll })};
  for (const svg of document.querySelectorAll('.article-wrap--advisor .hdq-chart svg')) {
    const width = svg.viewBox.baseVal.width;
    if (!width) continue;
    const sizes = [...svg.querySelectorAll('text')].map(label => parseFloat(getComputedStyle(label).fontSize));
    const smallest = Math.min(...sizes.filter(size => Number.isFinite(size) && size > 0));
    if (!Number.isFinite(smallest)) continue;
    const minimum = Math.ceil(width * Math.max(1, 13 / smallest));
    const parent = svg.parentElement;
    const frame = document.createElement('div');
    frame.className = 'advisor-chart-viewport';
    const hint = document.createElement('p');
    hint.className = 'advisor-chart-note';
    hint.textContent = labels.hint;
    hint.hidden = true;
    parent.insertBefore(hint, svg);
    parent.insertBefore(frame, svg);
    frame.append(svg);
    const title = svg.querySelector('title')?.textContent;
    function fit() {
      const scrollable = window.matchMedia('(max-width:900px)').matches && frame.clientWidth + 1 < minimum;
      svg.style.minWidth = scrollable ? minimum + 'px' : '';
      hint.hidden = !scrollable;
      if (scrollable) {
        frame.tabIndex = 0;
        frame.setAttribute('role', 'region');
        frame.setAttribute('aria-label', title || labels.region);
      } else {
        frame.removeAttribute('tabindex');
        frame.removeAttribute('role');
        frame.removeAttribute('aria-label');
      }
    }
    fit();
    if ('ResizeObserver' in window) new ResizeObserver(fit).observe(frame);
    else window.addEventListener('resize', fit);
  }
});
</script>`;
}
