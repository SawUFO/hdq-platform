INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/19/hdq-fin-de-semaine-19-dec-2026',
  'weekend',
  'weekend',
  'Quel taux permet de respecter un budget de 3 200 $ avec un prêt hypothécaire de 500 000 $?',
  'Avec 20 ans d’amortissement à courir, l’ajout de 3 000 $ de frais de transfert fait passer le taux fixe maximal sur cinq ans d’environ 4,681 % à 4,609 %.',
  '<p>Dans l’exemple de HDQ, le transfert d’un prêt de 500 000 $ à 4,65 % fait économiser environ 9 050 $ sur cinq ans si l’emprunteur finance les frais, mais le versement dépasse de 11 $ le budget mensuel de 3 200 $. En payant séparément au moins 1 718 $ de frais, l’emprunteur respecte son budget, pourvu que la valeur retenue par le nouveau prêteur permette de financer le solde.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Un taux hypothécaire plus bas peut faire économiser des milliers de dollars sur un terme tout en laissant un trou dans le budget mensuel. Prenons un propriétaire du Grand Toronto qui renouvelle un prêt non assuré dont le solde est de 500 000 $. Il lui reste 20 ans pour rembourser le prêt et il dispose de 3 200 $ par mois pour le capital et les intérêts. À un taux fixe de 4,65 % sur cinq ans, le transfert à un autre prêteur ramènerait le versement à 3 192 $ si l’emprunteur payait les 3 000 $ de frais au moment du transfert. En ajoutant ces frais au prêt, le versement passerait à 3 211 $.</p>
<p>Ce calcul à l’échelle du ménage donne un éclairage sur la <a href="https://www.osfi-bsif.gc.ca/fr/print/pdf/node/3684">décision de jeudi de maintenir la réserve des six grandes banques canadiennes à 3 % de leurs actifs pondérés en fonction du risque</a>. Le Bureau du surintendant des institutions financières (BSIF) <a href="https://www.osfi-bsif.gc.ca/en/supervision/financial-institutions/banks/domestic-stability-buffer/domestic-stability-buffer-decision-summary-note-december-2026">n’a relevé aucun signe que les exigences de fonds propres freinaient les prêts</a>. Les versements au renouvellement peuvent tout de même évoluer très différemment. Selon la <a href="https://www.bmo.com/ir/qtrinfo/1/2026-q4/Q426_AnalystPresentation-en.pdf#page=36">présentation de décembre de BMO</a>, des prêts hypothécaires résidentiels canadiens totalisant 38,7 G$ arrivent à échéance durant l’exercice 2027. Dans la simulation de la banque, le versement mensuel augmente de 150 $ en moyenne dans ce groupe, tandis que 42 % des prêts sont renouvelés à un versement inférieur.</p>
<h2>Quel taux respecte le budget?</h2>
<p>Au taux hypothétique de 5,19 % chez le prêteur actuel, le versement s’élèverait à 3 337 $. Selon les calculs de HDQ, avec un budget de 3 200 $, le taux maximal est d’environ 4,681 % sur le solde initial de 500 000 $ et de 4,609 % si les 3 000 $ de frais sont ajoutés au prêt. Pour des taux affichés à deux décimales, les maximums sont respectivement de 4,68 % et de 4,60 %. Si le budget mensuel diminue de 100 $, le taux maximal tombe à environ 4,302 %, même lorsque les frais sont payés séparément.</p>
<p>Selon les <a href="https://www.canadianmortgagetrends.com/newsdesk/2026/12/18/rbc-and-scotia-raise-fixed-mortgage-rates-td-trims-5-year-offer/">données publiées le 18 décembre par Canadian Mortgage Trends</a>, RBC, Scotia eHome et TD affichaient des taux fixes de cinq ans de 5,19 %, de 5,08 % et de 5,24 %, respectivement, pour les prêts hypothécaires conventionnels. Le taux de transfert de 4,65 % sert à illustrer comment évaluer une offre écrite. Les conditions offertes varient selon le prêteur et le dossier.</p>
<div class="hdq-chart">
<div style="background:#fff;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:6px 12px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;">Le financement des frais abaisse le taux maximal</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">4,609 %</span>
<span style="font-size:13px;color:#56585b;">avec les frais financés</span>
<span style="font-size:11px;color:#56585b;margin-left:auto;">500 000 $ au renouvellement · 20 ans à courir</span>
</div>
<div style="padding:4px;">
<script>
(function () {
  const _cs = document.currentScript;
  const fr = true;
  const ns = "http://www.w3.org/2000/svg";
  const palette = { navy: "#1A3560", slate: "#4A5568", muted: "#56585B", grid: "#D0D0D0" };
  const rows = [[3100, 4.302411895, 4.231785507], [3200, 4.680742773, 4.609002768], [3300, 5.053191623, 4.980333149]];
  function el(tag, attrs, txt) {
    const node = document.createElementNS(ns, tag);
    for (const [name, value] of Object.entries(attrs)) node.setAttribute(name, value);
    if (txt !== undefined) node.textContent = txt;
    return node;
  }
  const svg = el("svg", {
    role: "img",
    "aria-label": fr ? "Taux maximal pour trois budgets mensuels, avec et sans financement des frais" : "Maximum rate for three monthly budgets, with and without financing the fees",
    style: "display:block;max-width:100%;height:auto"
  });
  svg.setAttribute("viewBox", "0 0 680 340");
  svg.setAttribute("width", "100%");
  function add(tag, attributes, label) {
    svg.appendChild(el(tag, attributes, label));
  }
  function text(x, y, label, attributes = {}) {
    add("text", { x, y, fill: palette.slate, "font-family": "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif", "font-size": 23, ...attributes }, label);
  }
  function dot(x, y, fill) {
    add("circle", { cx: x, cy: y, r: 6, fill, stroke: "#ffffff", "stroke-width": 1 });
  }
  function rate(value, digits = 3) {
    const fixed = value.toFixed(digits);
    return fr ? fixed.replace(".", ",") + "\u00a0%" : fixed + "%";
  }
  function budget(value) {
    const digits = String(value);
    return fr ? digits[0] + "\u00a0" + digits.slice(1) + "\u00a0$" : "$" + digits[0] + "," + digits.slice(1);
  }
  const left = 115;
  const right = 626;
  const xAt = value => left + (value - 4.05) * (right - left) / 1.15;
  dot(118, 23, palette.slate);
  text(133, 31, fr ? "Frais financés" : "Fees financed");
  dot(363, 23, palette.navy);
  text(378, 31, fr ? "Frais payés séparément" : "Fees paid separately");
  text(12, 69, fr ? "Budget mensuel" : "Monthly budget", { "font-size": 20, fill: palette.muted });
  for (const tick of [4.2, 4.4, 4.6, 4.8, 5.0]) {
    const x = xAt(tick);
    add("line", { x1: x, x2: x, y1: 87, y2: 262, stroke: palette.grid, "stroke-width": 0.7 });
    text(x, 291, rate(tick, 1), { "text-anchor": "middle", fill: palette.muted, "font-size": 20 });
  }
  rows.forEach(([monthlyBudget, separate, financed], index) => {
    const y = 113 + index * 63;
    const start = xAt(financed);
    const end = xAt(separate);
    const halo = { stroke: "#ffffff", "stroke-width": 3, "paint-order": "stroke" };
    add("line", { x1: left, x2: right, y1: y, y2: y, stroke: "#ECECEC" });
    text(103, y + 8, budget(monthlyBudget), { "text-anchor": "end", "font-weight": "700" });
    add("line", { x1: start, x2: end, y1: y, y2: y, stroke: palette.navy, "stroke-width": 2 });
    dot(start, y, palette.slate);
    dot(end, y, palette.navy);
    if (monthlyBudget === 3200) {
      svg.appendChild(el("rect", { x: start - 105, y: y - 8, width: 94, height: 16, rx: 3, fill: "#e8a825" }));
      text(start - 58, y + 5.5, rate(financed), { "text-anchor": "middle", fill: "#111111", "font-size": 16, "font-weight": "700" });
    } else {
      text(start - 11, y + 8, rate(financed), { ...halo, "text-anchor": "end" });
    }
    text(end + 11, y + 8, rate(separate), { ...halo, fill: palette.navy });
  });
  text((left + right) / 2, 326, fr ? "Taux fixe maximal sur cinq ans" : "Maximum five-year fixed rate", { "text-anchor": "middle", fill: palette.muted });
  _cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-size:10px;color:#56585B;padding:3px 12px 9px;">Source : calculs de scénarios de HDQ. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;">Les trois budgets sont des exemples distincts. La pastille dorée indique le taux maximal pour un budget de 3 200 $ si l’emprunteur finance 3 000 $ de frais. Les taux sont arrondis à trois décimales.</p>
<h2>Combien l’emprunteur doit-il prévoir pour le transfert?</h2>
<p>En 2024, le <a href="https://www.osfi-bsif.gc.ca/fr/consignes/repertoire-consignes/bsif-exempte-prets-hypothecaires-non-assures-qui-font-lobjet-dun-transfert-direct-du-tam-prescrit?wbdisable=true">BSIF a levé l’obligation d’appliquer le taux admissible minimal qu’il prescrit</a> pour les prêts non assurés autonomes admissibles transférés au renouvellement entre prêteurs sous réglementation fédérale. La période d’amortissement contractuelle restante ne peut augmenter. L’emprunteur peut financer jusqu’à 3 000 $ de frais de transaction admissibles, sans retirer de valeur nette de la propriété. Le nouveau prêteur évalue quand même les dettes, les revenus et la propriété. Un prêt autonome peut être garanti par une charge accessoire, mais il doit être distinct de tout programme de prêt combiné et ne doit pas permettre de réemprunter le capital remboursé. Selon l’<a href="https://www.canada.ca/fr/agence-consommation-matiere-financiere/services/hypotheques/renouveler-hypotheque.html">Agence de la consommation en matière financière du Canada</a>, la radiation de cette charge peut exiger le remboursement ou le transfert des autres dettes qu’elle garantit.</p>
<p>À 4,65 %, le budget mensuel de 3 200 $ permet d’emprunter au plus environ 501 282 $. Supposons que le nouveau prêteur limite aussi le prêt à 80 % de la valeur évaluée. À 627 500 $, ce plafond permet un prêt de 502 000 $. Le budget mensuel impose donc la limite la plus stricte, et environ 1 718 $ des 3 000 $ de frais doivent être payés comptant ou couverts par un crédit du prêteur. À 625 000 $, le plafond ne laisse aucune marge pour financer les frais. À 620 000 $, sans crédit du prêteur, l’emprunteur doit verser 7 000 $, dont 4 000 $ pour réduire le solde et 3 000 $ pour les frais. Les deux plafonds se rejoignent à une valeur évaluée d’environ 626 600 $. Le plafond de 80 % est une hypothèse pour le transfert non assuré. Une <a href="https://www.canada.ca/fr/ministere-finances/nouvelles/2024/12/transferts-directs--et-assurance-de-portefeuille.html">disposition fédérale distincte sur l’assurance de portefeuille</a> exige expressément un ratio prêt-valeur de 80 % ou moins.</p>
<p>Dans une <a href="https://www.bankofcanada.ca/wp-content/uploads/2026/11/sap2026-58.pdf">étude de novembre</a>, des chercheurs de la Banque du Canada et du BSIF ont simulé les renouvellements de 2027 en supposant que les prix des logements demeurent stables et en utilisant les attentes du marché quant aux taux au 29 septembre. Même en prolongeant l’amortissement à 25 ans dans leur modèle, ils estiment qu’environ 10 % des prêts à renouveler à Toronto, contre environ 5 % au pays, réuniraient deux conditions. Le solde dépasserait 80 % de la valeur du logement et les ratios de service de la dette calculés aux taux de qualification dépasseraient les seuils des prêts assurés. Si les prix des logements baissaient de 10 %, les proportions atteindraient environ 13,5 % à Toronto et 7 % au pays. Ces estimations font ressortir les difficultés possibles lorsqu’un emprunteur cherche à modifier les conditions de son prêt ou à changer de prêteur. Un emprunteur en règle peut généralement renouveler son prêt sans en modifier les conditions auprès de son prêteur actuel, et les prêteurs disposent d’une marge de jugement pour les prêts non assurés.</p>
<h2>Que change un amortissement plus long?</h2>
<p>Même en finançant les frais, un transfert à 4,65 % ferait économiser environ 9 050 $ sur cinq ans par rapport à un renouvellement à 5,19 %. En payant les frais séparément, l’économie atteindrait environ 9 685 $. Si le prêteur actuel acceptait sans frais de porter l’amortissement à 25 ans au même taux de 5,19 %, le versement tomberait à 2 962 $. Après cinq ans, il resterait toutefois 25 575 $ de plus à rembourser et l’emprunteur aurait payé environ 3 090 $ de plus en intérêts qu’en conservant l’amortissement de 20 ans.</p>
<p>Pour les emprunteurs qui risquent de ne plus pouvoir honorer leurs versements, les <a href="https://www.canada.ca/fr/agence-consommation-matiere-financiere/services/industrie/ligne-directrices-commissaire/prets-hypothecaires-circonstances-exceptionnelles.html">lignes directrices fédérales</a> prévoient un soutien adapté. Si le prêteur offre de prolonger l’amortissement en vertu de ces lignes directrices, il est censé retenir la prolongation la plus courte possible et prévoir un retour au calendrier initial.</p>
<p><small>HDQ utilise des taux fixes nominaux composés semestriellement et des versements à la fin de chaque mois. Le coût sur cinq ans correspond à 60 versements, plus le solde à la fin du terme et les frais payés au transfert, moins les 500 000 $ initiaux. Les montants sont en dollars canadiens. Le calcul exclut la valeur temporelle de l’argent, les taxes, les produits facultatifs et les remboursements anticipés.</small></p>',
  '<h2>Votre avantage-conseil</h2><p>Pour un client qui approche de sa limite mensuelle, demandez au prêteur de préciser le solde proposé et de détailler les frais de transfert dans son offre. Comparez le montant à verser au transfert, le versement mensuel de capital et d’intérêts et le solde au prochain renouvellement. Faites confirmer par le prêteur l’effet de l’évaluation et de toute charge accessoire existante sur les frais qui peuvent être financés.</p>',
  '',
  '[{"value":"4,681 %","label":"Taux maximal si les frais sont payés séparément"},{"value":"4,609 %","label":"Taux maximal si les frais de 3 000 $ sont financés"},{"value":"1 718 $","label":"Montant comptant minimal pour les frais à 4,65 % si l’évaluation permet le prêt"},{"value":"+25 575 $","label":"Solde après cinq ans si l’amortissement passe à 25 ans à 5,19 %"}]',
  'weekend-190.jpg',
  'Deux volées d’un escalier résidentiel illustratif se rejoignent sur un palier. Les conditions de renouvellement peuvent modifier le versement pour une même propriété.',
  5,
  '2026-12-19T07:00:00',
  'entity:osfi,entity:boc,entity:bmo,theme:mortgage-renewal,theme:household-debt,theme:mortgage-switching',
  0,
  'Étude de la Banque du Canada 2026-58, 2026-11-25, https://www.bankofcanada.ca/wp-content/uploads/2026/11/sap2026-58.pdf; Lettre du BSIF sur la réserve, 2026-12-17, https://www.osfi-bsif.gc.ca/fr/print/pdf/node/3684; Résumé de la décision du BSIF, 2026-12-17, https://www.osfi-bsif.gc.ca/en/supervision/financial-institutions/banks/domestic-stability-buffer/domestic-stability-buffer-decision-summary-note-december-2026; Lettre du BSIF sur les transferts directs, 2024-11-21, https://www.osfi-bsif.gc.ca/fr/consignes/repertoire-consignes/bsif-exempte-prets-hypothecaires-non-assures-qui-font-lobjet-dun-transfert-direct-du-tam-prescrit?wbdisable=true; Ministère des Finances Canada, 2024-12, https://www.canada.ca/fr/ministere-finances/nouvelles/2024/12/transferts-directs--et-assurance-de-portefeuille.html; Présentation de BMO, diapositive 36, 2026-12, https://www.bmo.com/ir/qtrinfo/1/2026-q4/Q426_AnalystPresentation-en.pdf#page=36; Canadian Mortgage Trends, 2026-12-18T15:06:00-05:00, https://www.canadianmortgagetrends.com/newsdesk/2026/12/18/rbc-and-scotia-raise-fixed-mortgage-rates-td-trims-5-year-offer/; ACFC, renouvellement hypothécaire, Pre-cutoff guidance, https://www.canada.ca/fr/agence-consommation-matiere-financiere/services/hypotheques/renouveler-hypotheque.html; ACFC, ligne directrice sur les circonstances exceptionnelles, Pre-cutoff guidance, https://www.canada.ca/fr/agence-consommation-matiere-financiere/services/industrie/ligne-directrices-commissaire/prets-hypothecaires-circonstances-exceptionnelles.html; Banque Scotia, brochure sur le crédit aux particuliers, Pre-cutoff agreement, https://www.scotiabank.com/ca/common/pdf/personal_banking/personal_credit_agreement_companion_booklet_lc.pdf#page=17',
  '2026/12/19/hdq-weekend-dec-19-2026'
);
