import { escHtml, fmtDate } from '../shell.js';
import { FR_ARTICLE, FR_UI } from '../fr-strings.js';

// Clearing it restores the original renderer and sitemap entries.
const REVISION_DATE = '2026-12-06';
const SLUGS = {
  en: '2026/12/05/hdq-weekend-dec-05-2026',
  fr: '2026/12/05/hdq-fin-de-semaine-5-dec-2026',
};

export function troilusRevisionDate(slug, lang) {
  return slug === SLUGS[lang] ? REVISION_DATE : null;
}

const technicalReport = 'https://troilusmining.com/_resources/financials/NI-43-101-Technical-Report-Troilus-Gold-Copper-Project.pdf';
const sources = {
  statements: 'https://financialfilings.com/filings/troilus-mining-corporation/interim-quarterly-report/2026/77190704/',
  lease: technicalReport + '#page=554',
  fleet: technicalReport + '#page=555',
  equipment: technicalReport + '#page=592',
  milestones: technicalReport + '#page=651',
  capital: technicalReport + '#page=71',
  award: 'https://www.globenewswire.com/news-release/2026/12/03/3414597/0/en/troilus-hitachi-and-wajax-announce-mining-fleet-partnership-to-advance-qu%C3%A9bec-gold-copper-project-toward-construction.html',
  ontario: 'https://news.ontario.ca/en/release/1008366/ontario-welcomes-455-million-investment-to-reshore-mining-truck-manufacturing',
  debt: 'https://www.globenewswire.com/news-release/2026/09/28/3369746/0/en/troilus-receives-us-850-million-credit-approved-debt-commitment-letter-for-the-troilus-gold-copper-project.html',
  registry: 'https://www.iaac-aeic.gc.ca/050/evaluations/proj/83658?culture=en-CA',
  metso: 'https://rss.globenewswire.com/news-release/2026/08/27/3351886/0/en/troilus-announces-finnvera-loi-for-up-to-approximately-us-132-million-in-potential-export-credit-support-related-to-metso-equipment-procurement.html',
  finnvera: 'https://www.finnvera.fi/eng/export-and-internationalisation/finnvera-as-an-export-finance-provider/guaranteed-transactions/category-a-projects-under-consideration-troilus-gold-and-copper-mining-project',
};

function cite(key, label) {
  return `<a href="${escHtml(sources[key])}" target="_blank" rel="noopener noreferrer">${escHtml(label)}</a>`;
}

const COPY = {
  en: {
    intro: 'Troilus had already paid deposits on equipment and services when it announced its C$455 million fleet award. Its mine study assumed zero down for the fleet. With payment terms still undisclosed, the immediate question for investors is how much cash Troilus would have to advance if a supplier payment comes due before financing can be drawn.',
    photoAlt: 'Giant mining truck tires staged for shipment',
    photoCaption: 'Illustrative mining truck tires staged for shipment.',
    advisory: 'Your Advisory Advantage',
    revision: 'Presentation revised',
    revisionNote: 'This revision reorganizes the original reporting, makes the chart easier to read and adds a short advisory section. The reporting cutoff remains the same.',
    intelligence: 'The Intelligence',
    findings: [
      ['C$2.7 million already paid', 'Troilus reported equipment and service deposits before the fleet award. It did not identify the suppliers.'],
      ['US$17.0 million in one scenario', 'A 15% deposit on the study’s early equipment subset would bring this cash forward if due before a draw. The fleet award discloses no deposit terms.'],
    ],
    chart: {
      title: 'How much cash would an early fleet deposit require?',
      basis: 'Four hypothetical rates applied to 13 trucks and two shovels modeled at US$113.1 million in the September study.',
      rate: 'Deposit',
      cash: 'Upfront cash (US$ millions)',
      note: 'The 0% row is the study’s financing assumption. The other rows illustrate cash due before an eligible draw. Actual award terms are undisclosed. Financing charges, spares and service are excluded.',
      source: 'Source: HDQ calculations using Troilus’s September 2026 technical report, §21.1.4.1 and Tables 21-5 and 21-6.',
    },
    beforeChart: `
      <h2>What Troilus has already paid</h2>
      <p>By the time Troilus announced the fleet award on December 3, it had already put money down on equipment and services. The October-quarter filing, released that day, records C$2.7 million in deposits on supply and service agreements. It leaves the recipients unidentified, so the filing cannot tie those payments to the fleet. ${cite('statements', 'Interim statements, note 8 and cash flow statement')} and ${cite('lease', 'September technical report, §21.1.4.1')}.</p>
      <p>The letter of award sets out a framework for Hitachi and Wajax to supply 40 haul trucks in the 320-tonne class and four hydraulic shovels in phases. The C$455 million is planned fleet capital within an estimated C$1.9 billion for purchases, parts, maintenance and service over the project’s 26-year life. ${cite('award', 'Joint release')}.</p>
      <p>Ontario expects the first six trucks to come off the Guelph line in early 2028. The manufacturing schedule establishes a production milestone. The first invoice and financing draw dates remain open. ${cite('ontario', 'Ontario’s December 4 announcement')}.</p>

      <h2>How much cash might come due early</h2>
      <p>The September study gives an indicative range of 0% to 15% down, depending on the equipment and vendor. Zero down was an indicative lease term if the entire fleet came from one vendor. The study names the manufacturers it consulted and treats financing payments as mine operating costs. The Hitachi award leaves the lease terms undisclosed. The study separately allows US$10.5 million for unfinanced preproduction mining equipment. ${cite('lease', 'Technical report, Tables 21-5 to 21-8')} and ${cite('equipment', '§21.4.2.3')}.</p>
      <p>To size the timing risk, HDQ used the study’s purchase schedule before Year 1. It lists five large trucks in Year −2 and eight in Year −1 at US$6.7314 million each, plus two hydraulic shovels in Year −1 at US$12.8095 million each. Those units total US$113.1 million at base prices. A 5% deposit would bring forward US$5.7 million. At 15%, it would bring forward US$17.0 million if payment came before an eligible draw. The study priced 290-tonne trucks, while the award specifies the 320-tonne class. The calculation illustrates what different payment terms could mean using the September quantities and prices. December contract economics are still undisclosed. ${cite('fleet', 'Technical report, unit costs and purchase schedule')}.</p>`,
    afterChart: `
      <h2>Why the capital estimate can miss the cash peak</h2>
      <p>Cash and equivalents fell by C$30.2 million, from C$121.6 million at July 31 to C$91.4 million at October 31. Operations used C$34.8 million, and exercises of warrants brought in C$9.0 million. The C$2.7 million of deposits was recorded separately as an investing outflow. ${cite('statements', 'Interim cash flow statement and note 8')}.</p>
      <p>For mechanical and electrical packages with long lead times, the study budgets US$21.1 million for the initial payment and US$23.1 million for the first instalment. Both are already in the capital estimate. ${cite('milestones', 'Technical report, §26.5.1')}.</p>
      <p>The public records do not reconcile the US$44.2 million schedule with deposits Troilus had already paid. Adding the figures could count the same cash twice.</p>
      <p>The study starts with US$1,675.3 million in capital, subtracts US$145.2 million classified as sunk through the first quarter of 2027 and adds US$78.8 million in capitalized operating costs. From the resulting US$1,608.9 million, it deducts US$181 million of forecast ramp-up revenue to arrive at about US$1.428 billion in initial capital. That reconciliation spans the modeled period. The peak cash requirement depends on when supplier payments fall due, sales turn into cash and lenders make funds available. ${cite('capital', 'Technical report, Table 1-10')}.</p>

      <h2>What the financing announcements establish</h2>
      <p>In September, Troilus reported a US$850 million credit-approved commitment letter from KfW IPEX-Bank and Société Générale, part of a planned US$1.1 billion senior debt package. Export Development Canada’s proposed US$250 million still required final approval. The banks’ commitment was subject to definitive documentation and regulatory approvals, among other conditions. The federal assessment was in progress in the registry extract used for this investigation. ${cite('debt', 'September debt disclosure')} and ${cite('registry', 'federal registry')}.</p>
      <p>Finnvera’s December 1 notice describes a 30-day advance-disclosure requirement before final official support. Troilus tied the potential US$132 million of Finnvera support to Metso’s process equipment and services. Both announcements leave the amount available to pay a Hitachi invoice open. ${cite('metso', 'Metso-linked support disclosure')} and ${cite('finnvera', 'Finnvera notice')}.</p>`,
    advantage: 'For portfolios exposed to Troilus, note the amount and due date of the first fleet payment in its next construction disclosures. Check which costs qualify for financing and how much the company can draw by that date. Apply the same test to other capital-intensive businesses. Compare cumulative construction payments through each due date with cash on hand and financing drawable by then. The largest gap shows when liquidity is most exposed, even when headline financing commitments look sufficient.',
  },
  fr: {
    intro: 'Troilus avait déjà versé des acomptes sur du matériel et des services quand elle a annoncé le marché de 455 M$ CA pour sa flotte. Son étude minière supposait un financement sans mise de fonds. Les modalités de paiement restent inconnues. Pour les investisseurs, la question immédiate est de savoir combien Troilus devra avancer si un versement arrive à échéance avant le déblocage du financement.',
    photoAlt: 'Pneus de très gros camions miniers prêts à être expédiés',
    photoCaption: 'Photo d’illustration montrant des pneus de camions miniers prêts à être expédiés.',
    advisory: 'Votre avantage-conseil',
    revision: 'Présentation révisée',
    revisionNote: 'La révision réorganise le reportage initial, facilite la lecture du graphique et ajoute une courte section destinée aux conseillers. La date de clôture de la recherche demeure la même.',
    intelligence: 'L’intelligence',
    findings: [
      ['2,7 M$ CA déjà versés', 'Troilus a déclaré des acomptes sur du matériel et des services avant l’attribution du marché de la flotte. La société n’a pas nommé les fournisseurs.'],
      ['17,0 M$ US dans un scénario', 'Un acompte de 15 % sur le matériel prévu au début du projet avancerait ce débours s’il était dû avant un tirage. Les modalités d’acompte du marché restent inconnues.'],
    ],
    chart: {
      title: 'Combien faudrait-il avancer pour un acompte sur la flotte?',
      basis: 'Quatre taux hypothétiques appliqués à 113,1 M$ US de matériel dans l’étude de septembre, soit 13 camions et deux pelles.',
      rate: 'Acompte',
      cash: 'Débours (M$ US)',
      note: 'Le taux de 0 % correspond à l’hypothèse de financement de l’étude. Les autres taux illustrent les débours avant un tirage admissible. Les modalités du marché restent inconnues. Les frais de financement, les pièces et le service sont exclus.',
      source: 'Source : Calculs de HDQ à partir du rapport technique de Troilus de septembre 2026, section 21.1.4.1 et tableaux 21-5 et 21-6.',
    },
    beforeChart: `
      <h2>Ce que Troilus a déjà versé</h2>
      <p>Lorsque Troilus a annoncé l’attribution le 3 décembre, elle avait déjà fait des versements pour du matériel et des services. Ses états financiers du trimestre clos en octobre, déposés le même jour, comptabilisent 2,7 M$ CA d’acomptes sur des contrats de fourniture d’équipement et de services. Les bénéficiaires n’y sont pas nommés, si bien qu’on ne peut pas rattacher ces versements à la flotte. ${cite('statements', 'États financiers intermédiaires, note 8 et tableau des flux de trésorerie')} et ${cite('lease', 'rapport technique de septembre, section 21.1.4.1')}.</p>
      <p>La lettre d’attribution établit le cadre d’un approvisionnement par étapes auprès d’Hitachi et de Wajax pour 40 camions de transport de la catégorie des 320 tonnes et quatre pelles hydrauliques. Les 455 M$ CA représentent l’investissement prévu dans la flotte, compris dans une enveloppe estimée à 1,9 G$ CA pour les achats, les pièces, l’entretien et le service sur les 26 ans de vie du projet. ${cite('award', 'Communiqué conjoint')}.</p>
      <p>L’Ontario prévoit que les six premiers camions sortiront de l’usine de Guelph au début de 2028. Ce calendrier fixe un jalon de production. Les dates de la première facture et du premier tirage restent à préciser. ${cite('ontario', 'Annonce ontarienne du 4 décembre')}.</p>

      <h2>Combien Troilus pourrait devoir avancer</h2>
      <p>L’étude donne une fourchette indicative de 0 à 15 % pour l’acompte, selon le matériel et le fournisseur. Une location sans mise de fonds faisait partie des modalités envisagées si toute la flotte provenait d’un seul fournisseur. L’étude nomme les fabricants consultés et classe les paiements de financement dans les charges d’exploitation de la mine. L’attribution à Hitachi laisse les modalités de location en suspens. L’étude prévoit par ailleurs 10,5 M$ US pour du matériel minier non financé avant la production. ${cite('lease', 'Rapport technique, tableaux 21-5 à 21-8')} et ${cite('equipment', 'section 21.4.2.3')}.</p>
      <p>Pour illustrer le risque de décalage, HDQ a repris le calendrier des achats prévus avant l’an 1. L’étude inscrit cinq gros camions à l’an −2 et huit à l’an −1, à 6,7314 M$ US l’unité, ainsi que deux pelles hydrauliques à l’an −1, à 12,8095 M$ US chacune. Leur coût de base totalise 113,1 M$ US. Un acompte de 5 % avancerait un débours de 5,7 M$ US. À 15 %, le débours anticipé serait de 17,0 M$ US si le paiement précédait tout tirage admissible. L’étude chiffre des camions de 290 tonnes et le marché annoncé vise la catégorie des 320 tonnes. Le calcul illustre l’effet de différentes modalités à partir des quantités et des prix de septembre. Les modalités financières de l’attribution de décembre restent inconnues. ${cite('fleet', 'Rapport technique, coûts unitaires et calendrier d’achat')}.</p>`,
    afterChart: `
      <h2>Pourquoi le coût estimé peut masquer le pic de trésorerie</h2>
      <p>La trésorerie et les équivalents de trésorerie ont reculé de 30,2 M$ CA, passant de 121,6 M$ CA le 31 juillet à 91,4 M$ CA le 31 octobre. L’exploitation a absorbé 34,8 M$ CA et l’exercice de bons de souscription a rapporté 9,0 M$ CA. Les acomptes de 2,7 M$ CA figurent séparément parmi les sorties de fonds liées à l’investissement. ${cite('statements', 'Tableau des flux de trésorerie et note 8')}.</p>
      <p>Pour les lots mécaniques et électriques à long délai de livraison, l’étude inscrit 21,1 M$ US au versement initial et 23,1 M$ US au premier versement échelonné. Les deux sommes sont déjà comprises dans l’estimation des investissements. ${cite('milestones', 'Rapport technique, section 26.5.1')}.</p>
      <p>Les documents publics ne permettent pas de rapprocher l’échéancier de 44,2 M$ US des acomptes déjà versés. Les additionner risquerait de compter deux fois les mêmes débours.</p>
      <p>L’étude part de 1 675,3 M$ US d’investissements, soustrait 145,2 M$ US qu’elle classe comme coûts irrécupérables jusqu’au premier trimestre de 2027 et ajoute 78,8 M$ US de charges d’exploitation capitalisées. Du solde de 1 608,9 M$ US, elle déduit 181 M$ US de revenus prévus pendant la montée en cadence pour obtenir un investissement initial d’environ 1,428 G$ US. Ce rapprochement couvre la période modélisée. Le besoin maximal de trésorerie dépend des échéances des fournisseurs, des encaissements de ventes et du moment où les prêteurs débloquent les fonds. ${cite('capital', 'Rapport technique, tableau 1-10')}.</p>

      <h2>Ce que les annonces de financement établissent</h2>
      <p>En septembre, Troilus a annoncé que KfW IPEX-Bank et Société Générale lui avaient remis une lettre d’engagement de 850 M$ US approuvée sur le plan du crédit, dans le cadre d’un financement de premier rang de 1,1 G$ US. La participation proposée de 250 M$ US d’Exportation et développement Canada restait à approuver. L’engagement des banques était notamment assujetti à la signature des documents définitifs et à l’obtention des autorisations réglementaires. L’évaluation fédérale était en cours au moment du relevé du registre utilisé dans ce reportage. ${cite('debt', 'Annonce du financement de septembre')} et ${cite('registry', 'registre fédéral')}.</p>
      <p>L’avis de Finnvera du 1er décembre décrit une obligation de publication au moins 30 jours avant la confirmation du soutien public. Troilus a associé le soutien potentiel de 132 M$ US de Finnvera à l’équipement de traitement et aux services de Metso. Ces annonces laissent ouverte la somme qui pourrait être tirée pour régler une facture de Hitachi. ${cite('metso', 'Annonce concernant Metso')} et ${cite('finnvera', 'avis de Finnvera')}.</p>`,
    advantage: 'Pour les portefeuilles exposés à Troilus, relevez le montant et la date du premier versement dans les prochaines communications sur la construction. Vérifiez quelles dépenses sont admissibles au financement et quelle somme pourra être tirée à cette date. Appliquez le même test à d’autres entreprises à forte intensité de capital. À chaque échéance, comparez les paiements de construction cumulés avec l’encaisse et le financement mobilisable à cette date. Le plus grand écart indique quand les liquidités sont les plus exposées, même si les engagements annoncés semblent suffisants.',
  },
};

export const TROILUS_CSS = `
.article-wrap.article-wrap--troilus { gap: clamp(32px, 4vw, 48px); padding-top: 34px !important; }
.article-wrap--troilus .article-headline { font-size: clamp(2rem, 4vw, 3.15rem); line-height: 1.08; letter-spacing: -.032em; margin: 0 0 22px; }
.article-wrap--troilus .troilus-photo { display: grid; margin: 0 0 18px; }
.article-wrap--troilus .article-hero { margin: 0; border-radius: 3px; }
.article-wrap--troilus .article-hero-caption { margin: 0; padding: 6px 0 0; border: 0; font-size: .75rem; }
.troilus-intro { margin: 0 0 16px; font-size: clamp(1.075rem, 1.7vw, 1.3rem); line-height: 1.54; color: var(--n900); }
.article-wrap--troilus .article-byline { flex-wrap: wrap; gap: 5px 10px; margin: 0 0 28px; padding-bottom: 14px; }
.troilus-edition { color: var(--navy-700); font-weight: 700; }
.troilus-advisory-link { margin-left: auto; color: var(--navy-700); text-decoration: underline; text-underline-offset: .18em; }
.troilus-advisory-link:focus-visible { outline: 2px solid var(--navy-700); outline-offset: 3px; }
.article-wrap--troilus .article-body { font-size: 1.0625rem; line-height: 1.68; }
.article-wrap--troilus .article-body h2 { font: 750 1.55rem/1.2 'Bricolage Grotesque', sans-serif; color: var(--n900); margin: 32px 0 12px; }
.article-wrap--troilus .article-body h2:first-child { margin-top: 0; }
.article-wrap--troilus .article-body a { color: var(--navy-700); text-decoration: underline; text-underline-offset: .15em; }
.article-wrap--troilus .hdq-chart { margin: 23px 0 10px; }
.troilus-chart { padding: 16px; border: 1px solid var(--n200); background: #fff; }
.article-wrap--troilus .article-body .troilus-chart h3 { margin: 0 0 6px; font: 750 1.25rem/1.24 'Bricolage Grotesque', sans-serif; }
.article-wrap--troilus .article-body .troilus-chart p { margin: 0 0 12px; font-size: .875rem; line-height: 1.48; }
.troilus-chart table { width: 100%; border-collapse: collapse; font-size: .875rem; font-variant-numeric: tabular-nums; }
.troilus-chart th { text-align: left; font-weight: 700; }
.troilus-chart thead th:last-child { text-align: right; }
.troilus-chart th[scope="row"] { width: 3rem; white-space: nowrap; }
.troilus-plot { padding: 5px 6px; }
.troilus-track { position: relative; height: 1.75rem; border-left: 1px solid var(--n300); }
.troilus-bar { position: absolute; top: 50%; height: 2px; background: var(--navy-700); }
.troilus-bar::after { content: ''; position: absolute; right: -3px; top: -2px; width: 6px; height: 6px; border-radius: 50%; background: var(--navy-700); }
.troilus-cash { width: 3rem; text-align: right; font-weight: 700; }
.troilus-cash--focus span { display: inline-block; padding: 0 6px; border-radius: 12px; background: #e8a825; color: #17263b; }
.troilus-axis { position: relative; height: 1.4rem; border-top: 1px solid var(--n300); color: var(--n700); }
.troilus-axis span { position: absolute; top: 2px; transform: translateX(-50%); }
.troilus-chart figcaption { margin-top: 12px; color: var(--n700); }
.article-wrap--troilus .article-body .troilus-chart .troilus-source { margin: 0; color: var(--n700); }
.troilus-advantage { margin: 34px 0 0; border-top: 2px solid var(--gold-400); padding: 16px 0 0; scroll-margin-top: 100px; }
.article-wrap--troilus .troilus-advantage h2 { margin-top: 0; }
.troilus-revision { border-top: 1px solid var(--n200); padding-top: 12px; margin: 26px 0 0; color: var(--n600); font-size: .8125rem; line-height: 1.55; }
.troilus-intelligence--inline { display: none; }
.troilus-intelligence .key-number-value { display: block; font-size: 1.0625rem; line-height: 1.25; }
.troilus-intelligence .key-number-label { color: var(--n200); font-size: .875rem; line-height: 1.45; }
@media(max-width:1000px) {
  .article-wrap--troilus .article-hero { aspect-ratio: 120 / 65; }
  .article-wrap--troilus .sidebar-sticky { position: static; }
  .troilus-intelligence--rail { display: none; }
  .troilus-intelligence--inline { display: block; margin: 0 0 24px; border-left: 2px solid var(--gold-400); padding: 0 0 0 12px; }
  .troilus-intelligence--inline .key-numbers-label { margin: 0 0 8px; color: var(--navy-700); }
  .troilus-intelligence--inline .key-number { padding: 0; border: 0; }
  .troilus-intelligence--inline .key-number + .key-number { margin-top: 9px; }
  .troilus-intelligence--inline .key-number-value, .troilus-intelligence--inline .key-number-label { display: inline; color: var(--n900); font: inherit; font-size: .9375rem; }
  .troilus-intelligence--inline .key-number-value { font-weight: 700; }
}
@media(max-width:640px) {
  .article-wrap.article-wrap--troilus { padding: 24px 18px 48px !important; }
  .article-wrap--troilus .article-headline { font-size: clamp(1.75rem, 7vw, 2.25rem); margin-bottom: 16px; }
  .article-wrap--troilus .troilus-photo { margin-bottom: 13px; }
  .article-wrap--troilus .article-byline { font-size: .8125rem; margin-bottom: 24px; }
  .troilus-advisory-link { margin-left: 0; flex-basis: 100%; padding-top: 3px; }
  .article-wrap--troilus .article-body h2 { font-size: 1.3rem; }
  .troilus-chart { padding: 12px; }
}
`;

function renderIntelligence(copy, inline) {
  const suffix = inline ? 'inline' : 'rail';
  return `
<section class="troilus-intelligence troilus-intelligence--${suffix}${inline ? '' : ' key-numbers'}" aria-labelledby="troilus-intelligence-${suffix}">
  <h2 class="key-numbers-label" id="troilus-intelligence-${suffix}">${escHtml(copy.intelligence)}</h2>
  ${copy.findings.map(([finding, implication]) => `
  <p class="key-number">
    <strong class="key-number-value">${escHtml(finding)}.</strong>
    <span class="key-number-label">${escHtml(implication)}</span>
  </p>`).join('')}
</section>`;
}

function renderDepositChart(body, copy, lang) {
  // Read the original localized chart's published data. The source and English
  // chart extraction remain in their existing database fields.
  const source = body.match(/var scenarios = \[([\s\S]*?)\];/)?.[1] || '';
  const values = [...source.matchAll(/\{rate:(\d+), value:(\d+(?:\.\d+)?)\}/g)]
    .map(([, rate, value]) => ({ rate: Number(rate), value: Number(value) }));
  if (values.map(row => row.rate).join(',') !== '0,5,10,15' || values.some(row => row.value > 20)) return null;

  const format = new Intl.NumberFormat(lang === 'fr' ? 'fr-CA' : 'en-CA', { minimumFractionDigits: 1, maximumFractionDigits: 1 });
  const ticks = [0, 5, 10, 15, 20];
  return `
<figure class="hdq-chart troilus-chart" aria-labelledby="troilus-chart-title" aria-describedby="troilus-chart-basis troilus-chart-note">
  <h3 id="troilus-chart-title">${escHtml(copy.title)}</h3>
  <p id="troilus-chart-basis">${escHtml(copy.basis)}</p>
  <table aria-labelledby="troilus-chart-title">
    <thead><tr><th scope="col">${escHtml(copy.rate)}</th><th scope="col" colspan="2">${escHtml(copy.cash)}</th></tr></thead>
    <tbody>
      ${values.map(({ rate, value }) => `
        <tr><th scope="row">${rate}${lang === 'fr' ? '&nbsp;' : ''}%</th>
          <td class="troilus-plot" aria-hidden="true"><div class="troilus-track"><span class="troilus-bar" style="width:${value / 20 * 100}%"></span></div></td>
          <td class="troilus-cash${rate === 15 ? ' troilus-cash--focus' : ''}" data-value="${value}"><span>${format.format(value)}</span></td>
        </tr>`).join('')}
    </tbody>
    <tfoot aria-hidden="true"><tr><td></td><td class="troilus-plot"><div class="troilus-axis">${ticks.map(tick => `<span style="left:${tick / 20 * 100}%">${tick}</span>`).join('')}</div></td><td></td></tr></tfoot>
  </table>
  <figcaption>
    <p id="troilus-chart-note">${escHtml(copy.note)}</p>
    <p class="troilus-source">${escHtml(copy.source)}</p>
  </figcaption>
</figure>`;
}

export function renderTroilusPresentation(article, lang, date) {
  if (!date) return null;

  const copy = COPY[lang];
  const chart = renderDepositChart(article.body_html || '', copy.chart, lang);
  if (!chart) return null;
  const fr = lang === 'fr';
  return {
    intelligence: renderIntelligence(copy, false),
    articleHtml: `
      <h1 class="article-headline">${escHtml(article.title)}</h1>
      <figure class="troilus-photo">
        <div class="article-hero"><img src="https://assets.hdq.ca/${escHtml(article.hero_image)}" alt="${escHtml(copy.photoAlt)}" loading="eager" fetchpriority="high"></div>
        <figcaption class="article-hero-caption">${escHtml(copy.photoCaption)}</figcaption>
      </figure>
      <p class="troilus-intro">${escHtml(copy.intro)}</p>
      <div class="article-byline">
        <span class="troilus-edition">${fr ? 'Édition de fin de semaine' : 'Weekend Edition'}</span>
        <span class="meta-dot"></span>
        <time datetime="${escHtml(article.published_at)}">${fmtDate(article.published_at, lang)}</time>
        <span class="meta-dot"></span>
        <span>${fr ? FR_UI.readTime(article.read_time) : `${article.read_time} min read`}</span>
        <span class="meta-dot"></span>
        <span>${fr ? FR_ARTICLE.editorial : 'HDQ Editorial'}</span>
        <a class="troilus-advisory-link" href="#advisory-advantage">${escHtml(copy.advisory)}</a>
      </div>
      ${renderIntelligence(copy, true)}
      <div class="article-body">
        ${copy.beforeChart}
        ${chart}
        ${copy.afterChart}
        <section class="troilus-advantage" id="advisory-advantage" aria-labelledby="advisory-title" tabindex="-1">
          <h2 id="advisory-title">${escHtml(copy.advisory)}</h2>
          <p>${escHtml(copy.advantage)}</p>
        </section>
      </div>
      <p class="troilus-revision"><strong>${escHtml(copy.revision)} <time datetime="${escHtml(date)}">${fmtDate(date, lang)}</time>.</strong> ${escHtml(copy.revisionNote)}</p>`,
  };
}
