import { escHtml } from '../shell.js';

// Exact-URL metadata reviewed against the cited document. Titles are those of
// the linked originals. Missing fields stay absent. A publicCopy entry requires
// a reviewed, publicly redistributable copy already served by HDQ.
const verified = {
  'https://www.capitalmarketstribunal.ca/sites/default/files/2026-11/policy-forum_20261103_risk-exposures-outcomes-segmentation.pdf': {
    title: 'Risk exposures, outcomes, and segmentation insights among Ontario investors',
    publisher: ['Ontario Securities Commission', 'Commission des valeurs mobilières de l’Ontario'],
    month: '2026-11',
    locator: ['Slides 10–11', 'Diapositives 10 et 11'],
    evidence: [
      'Profiles Ontario investor segments and compares their use of advice and borrowed money to invest.',
      'Présente les profils de groupes d’investisseurs ontariens et compare leur recours aux conseils et à l’emprunt pour investir.',
    ],
  },
  'https://ised-isde.canada.ca/site/office-superintendent-bankruptcy/en/statistics-and-research/insolvency-statistics-canada-september-2026': {
    title: 'Insolvency Statistics in Canada—September 2026',
    publisher: ['Office of the Superintendent of Bankruptcy', 'Bureau du surintendant des faillites'],
    locator: ['Highlights', 'Highlights'],
    evidence: [
      'Reports that Canadian business insolvencies fell in the 12 months to September 2026 and identifies accommodation and food services among the sectors with the largest increases.',
      'Fait état d’une baisse des insolvabilités d’entreprises au Canada sur 12 mois et classe l’hébergement et la restauration parmi les secteurs ayant enregistré les plus fortes hausses.',
    ],
  },
  'https://content.govdelivery.com/accounts/USDHSCBP/bulletins/434f9d4': {
    title: 'CSMS # 70580692 - GUIDANCE: Section 232 Duties on Imports of Polysilicon and Polysilicon Derivatives',
    publisher: ['U.S. Customs and Border Protection', 'Service des douanes et de la protection des frontières des États-Unis'],
    date: '2026-12-03',
    locator: ['HTSUS 9903.45.40, 9903.45.46 and 9903.45.50', 'HTSUS 9903.45.40, 9903.45.46 et 9903.45.50'],
    evidence: [
      'Explains the additional percentage-based duty and the separate duty based on minimum import prices.',
      'Explique le droit additionnel calculé en pourcentage et le droit distinct fondé sur les prix minimaux à l’importation.',
    ],
  },
  'https://www.descartes.com/resources/news/descartes-announces-fiscal-2027-third-quarter-financial-results': {
    title: 'Descartes Announces Fiscal 2027 Third Quarter Financial Results',
    publisher: ['The Descartes Systems Group Inc.', 'The Descartes Systems Group Inc.'],
    date: '2026-12-02',
    locator: ['Q3FY27 Financial Results', 'Q3FY27 Financial Results'],
    evidence: [
      'Reports fiscal third-quarter revenue, its growth from the prior quarter and the year-earlier quarter, and operating income.',
      'Présente les revenus du troisième trimestre, leur croissance par rapport aux trimestres de comparaison et le résultat d’exploitation.',
    ],
  },
  'https://www.newswire.ca/news-releases/osc-publishes-new-research-on-investor-segments-and-risk-patterns-to-strengthen-investor-protection-855934086.html': {
    title: 'OSC publishes new research on investor segments and risk patterns to strengthen investor protection',
    publisher: ['Ontario Securities Commission', 'Commission des valeurs mobilières de l’Ontario'],
    date: '2026-11-16',
    evidence: [
      'Announces the OSC study of how financial capacity, knowledge, information and behaviour relate to outcomes for Ontario investors.',
      'Annonce une étude de la CVMO sur les liens entre la capacité financière, les connaissances, l’information, les comportements et les résultats des investisseurs ontariens.',
    ],
  },
  'https://laws-lois.justice.gc.ca/eng/regulations/SOR-2005-151/section-4.html': {
    title: 'Canada Education Savings Regulations',
    publisher: ['Department of Justice Canada', 'Ministère de la Justice du Canada'],
    locator: ['Section 4(1)(b)–(c)', 'Article 4(1)b)–c)'],
    evidence: [
      'Sets the application deadline and the prior RESP contribution conditions for grants at ages 16 and 17.',
      'Fixe le délai de demande et les conditions de cotisation au REEE pour les subventions à 16 et 17 ans.',
    ],
  },
  'https://www.revenuquebec.ca/en/citizens/tax-credits/quebec-education-savings-incentive/determining-the-qesi-amount/': {
    title: 'Determining the QESI Amount',
    publisher: ['Revenu Québec', 'Revenu Québec'],
    locator: ['Basic amount', 'Basic amount'],
    evidence: [
      'Sets out the 10% basic incentive, the $250 annual amount and how unused amounts can increase it.',
      'Précise le taux de base de 10 %, le montant annuel de 250 $ et les règles de report des droits inutilisés.',
    ],
  },
  'https://www.revenuquebec.ca/en/citizens/tax-credits/quebec-education-savings-incentive/eligibility-requirements/': {
    title: 'Eligibility Requirements',
    publisher: ['Revenu Québec', 'Revenu Québec'],
    evidence: [
      'Lists beneficiary eligibility, including Québec residency on December 31 and special conditions at ages 16 and 17.',
      'Énumère les critères d’admissibilité, dont la résidence au Québec le 31 décembre et les conditions particulières à 16 et 17 ans.',
    ],
  },
  'https://tcce-citt.gc.ca/en/news/tribunal-terminates-expiry-review-photovoltaic-modules-and-laminates-china': {
    title: 'Tribunal Terminates Expiry Review—Photovoltaic Modules and Laminates from China',
    publisher: ['Canadian International Trade Tribunal', 'Tribunal canadien du commerce extérieur'],
    date: '2026-09-17',
    locator: ['RR-2020-001', 'RR-2020-001'],
    evidence: [
      'Announces the termination of the expiry review for photovoltaic modules and laminates from China.',
      'Annonce la clôture du réexamen relatif à l’expiration concernant les modules et laminés photovoltaïques de la Chine.',
    ],
  },
};

export function sourceDetails(url, publisher, label, fr) {
  const known = Object.hasOwn(verified, url) ? verified[url] : {};
  const language = fr ? 1 : 0;
  const page = new URL(url).hash.match(/^#page=(\d+)$/i)?.[1];
  return {
    title: known.title || label,
    publisher: known.publisher?.[language] || publisher,
    date: known.date || known.month,
    locator: known.locator?.[language] || (page ? `${fr ? 'Page du PDF' : 'PDF page'} ${page}` : ''),
    evidence: known.evidence?.[language],
    publicCopy: known.publicCopy,
  };
}

export function documentaryActions(url, publicCopy, fr) {
  const link = (href, text) => `<a href="${escHtml(href)}" target="_blank" rel="noopener noreferrer">${text}</a>`;
  return link(url, fr ? 'Source originale (nouvel onglet)' : 'Original source (new tab)')
    + (publicCopy ? link(publicCopy, fr ? 'Copie conservée par HDQ (nouvel onglet)' : 'HDQ preserved copy (new tab)') : '');
}

function formatDocumentDate(value, fr) {
  const options = value.length === 7 ? { year: 'numeric', month: 'long' } : { dateStyle: 'long' };
  return new Intl.DateTimeFormat(fr ? 'fr-CA' : 'en-CA', { ...options, timeZone: 'UTC' }).format(new Date(value));
}

export function citationCard(ref, path, fr) {
  const info = sourceDetails(ref.url, ref.publisher, ref.label, fr);
  return `<template data-hdq-source-card>
    <section class="hdq-source-card" role="group"
      aria-label="${fr ? 'Référence documentaire' : 'Source reference'}">
      <button type="button" data-hdq-source-close aria-label="${fr ? 'Fermer la référence' : 'Close source reference'}">×</button>
      <strong class="hdq-source-title">${escHtml(info.title || new URL(ref.url).hostname)}</strong>
      ${info.publisher ? `<div>${escHtml(info.publisher)}</div>` : ''}
      ${info.date ? `<div><time datetime="${info.date}">${formatDocumentDate(info.date, fr)}</time></div>` : ''}
      ${info.locator ? `<div>${escHtml(info.locator)}</div>` : ''}
      ${info.evidence ? `<p>${escHtml(info.evidence)}</p>` : ''}
      <div class="hdq-source-actions">
        <a href="${path}" target="_blank" rel="noopener">${fr ? 'Référence permanente (nouvel onglet)' : 'Permanent reference (new tab)'}</a>
        ${documentaryActions(ref.url, info.publicCopy, fr)}
      </div>
    </section>
  </template>`;
}

export const CITATION_CSS = `
.hdq-source-card {
  position:fixed; z-index:120; inset:auto; overflow-anchor:none; box-sizing:border-box; margin:0; padding:14px 35px 14px 15px;
  width:min(360px, calc(100vw - 24px)); max-height: min(60dvh, 440px); overflow:auto;
  border:1px solid var(--n200,#d5dbe2); border-top:2px solid var(--gold-400,#ae8739);
  border-radius:4px; background:#fff; color:var(--n900,#182438);
  box-shadow:0 7px 24px #0b1a3024; overflow-wrap:anywhere;
  font:400 .875rem/1.45 'DM Sans',sans-serif;
}
.hdq-source-title { display:block; margin-bottom:4px; }
.article-body .hdq-source-card p { margin:7px 0 0; font:inherit; }
.hdq-source-actions { display:flex; flex-wrap:wrap; gap:6px 12px; margin-top:9px; font-size:.8125rem; }
.article-body .hdq-source-actions a { color:var(--navy-700,#18345a); text-decoration:underline; }
.hdq-source-card button { position:absolute; top:3px; right:4px; min-height:32px; min-width:30px;
  font:inherit; font-size:1.25rem; color:inherit; background:transparent; border:0; cursor:pointer; }
.hdq-source-card :focus-visible { outline:2px solid var(--navy-700,#18345a); outline-offset:2px; }
`;
