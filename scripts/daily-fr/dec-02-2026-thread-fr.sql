INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/02/hdq-fil-2-decembre-2026',
  'thread',
  'thread',
  'Deux codes TD peuvent partager le même plafond d’assurance-dépôts',
  'À la TD, changer de série peut laisser intact le plafond de la SADC. Le nom de l’émetteur et les données du courtier sur le bénéficiaire permettent de savoir quels soldes il faut additionner.',
  '<ul>
<li><strong>La règle sur les noms commerciaux est entrée en vigueur le 2 décembre.</strong><span> Aux endroits visés sur ses plateformes numériques, l’institution doit nommer les membres derrière la marque et expliquer le cumul des dépôts admissibles.</span></li>
<li><strong>Les codes TDB8155 et TDB8156 désignent le même émetteur.</strong><span> Il s’agit de deux séries de la Société hypothécaire TD. Le code TDB8150 désigne plutôt La Banque Toronto-Dominion.</span></li>
<li><strong>Le compte d’épargne-placement TD est ouvert au nom du courtier.</strong><span> La protection distincte d’un dépôt en fiducie dépend de la structure de détention et des renseignements transmis sur le bénéficiaire.</span></li>
<li><strong>Deux soldes de 65 000 $ peuvent laisser 30 000 $ au-delà du plafond.</strong><span> C’est le cas de deux dépôts non enregistrés détenus par le même courtier en fiducie pour le même bénéficiaire auprès du même membre, sous les hypothèses du calcul.</span></li>
<li><strong>Chez Oaken, l’émetteur est précisé dans la demande.</strong><span> Home Bank et la Compagnie Home Trust sont deux membres distincts de la SADC.</span></li>
</ul>',
  '<p>Un conseiller qui répartit 130 000 $ entre deux codes de compte d’épargne-placement TD peut laisser 30 000 $ au-delà du plafond d’assurance-dépôts même si les deux ordres portent des codes différents. Les codes TDB8155 et TDB8156 correspondent à deux séries de la Société hypothécaire TD. Si le même courtier détient les deux dépôts admissibles en fiducie pour le même bénéficiaire, auprès de ce membre et hors régime enregistré, les deux soldes se partagent le plafond applicable de 100 000 $. Un CPG détenu directement par ce client auprès du même membre peut, lui, relever d’un plafond distinct.</p><p>La distinction prend tout son sens avec la <a href="https://gazette.gc.ca/rp-pr/p2/2026/2026-12-02/html/sor-dors252-fra.html">règle de la SADC sur les noms commerciaux</a>, entrée en vigueur le 2 décembre. Aux endroits visés sur ses plateformes numériques, une institution qui utilise un nom commercial doit nommer le ou les membres derrière cette marque et expliquer le cumul des dépôts admissibles auprès du membre concerné. Cette information permet de remonter de la marque au membre. Pour savoir quels soldes additionner, il faut aussi établir au nom de qui le dépôt est inscrit et, en cas de fiducie, pour quel bénéficiaire.</p>
<h2>Les documents qui révèlent l’émetteur</h2><p>Les <a href="https://www.td.com/content/dam/tdct/document/pdf/accounts/802228-non-registered-without-coversheet.pdf">modalités des CPG non enregistrés de la TD</a> énumèrent quatre émetteurs possibles et indiquent que l’émetteur figurera sur la confirmation. Certaines fiches permettent de le connaître plus tôt. Ainsi, la <a href="https://www.td.com/content/dam/tdct/document/pdf/personal-banking/marketgrowthgic-en.pdf">déclaration relative aux CPG Croissance boursière TD</a> pour les ventes après le 1er janvier 2024 désigne la Société hypothécaire TD. Pour un placement déjà effectué, la confirmation permet de vérifier l’émetteur de la position détenue.</p><p>Pour un achat par l’entremise d’un courtier, le <a href="https://www.td.com/ca/en/asset-management/additional-solutions">tableau public des codes de Gestion de Placements TD</a> permet de relier le code envisagé à l’émetteur. TDB8150 et TDB8151 renvoient à La Banque Toronto-Dominion. TDB8155 et TDB8156 renvoient à la Société hypothécaire TD. Passer de TDB8155 à TDB8156 change la série. Passer de TDB8155 à TDB8150 change le membre de la SADC.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;"><span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">CODES DES DÉPÔTS TD CHEZ LES COURTIERS</span><span style="font-size:20px;font-weight:700;color:#4A5568;">4 émetteurs</span><span style="font-size:13px;color:#56585B;">Huit codes en dollars canadiens, deux séries</span><span style="font-size:11px;color:#56585B;margin-left:auto;">TABLEAU PUBLIC DES PRODUITS</span></div>
<div style="padding:10px 12px 6px;"><script>
(function() {
const mount = document.currentScript.parentNode;
const ns = "http://www.w3.org/2000/svg";
const svg = document.createElementNS(ns, "svg");
const palette = {"navy": "#1A3560", "ink": "#4A5568", "muted": "#56585B", "grid": "#D0D0D0", "line": "#ECECEC", "gold": "#E8A825", "red": "#8A3030", "redzone": "#FCF5F4", "green": "#397955", "greenzone": "#F0F6F0"};
const data = [{"issuer": "The Toronto-Dominion Bank", "standard": "TDB8150", "f_series": "TDB8151"}, {"issuer": "TD Mortgage Corporation", "standard": "TDB8155", "f_series": "TDB8156"}, {"issuer": "TD Pacific Mortgage Corporation", "standard": "TDB8157", "f_series": "TDB8158"}, {"issuer": "The Canada Trust Company", "standard": "TDB8159", "f_series": "TDB8160"}];
function draw(tag, attrs, value) {
  const item = document.createElementNS(ns, tag);
  for (const [key, val] of Object.entries(attrs)) item.setAttribute(key, val);
  if (value !== undefined) item.textContent = value;
  svg.appendChild(item);
  return item;
}
function text(x, y, value, style = {}) {
  return draw("text", {x, y, "font-size": 15, fill: palette.ink, ...style}, value);
}
function pill(x, y, label) {
  const width = Math.ceil(label.length * 7.4) + 15;
  const left = Math.min(673 - width, Math.max(7, x));
  draw("rect", {x: left, y: y - 12, width, height: 16, rx: 8, fill: palette.gold});
  text(left + width / 2, y, label, {"font-size": 11, "font-weight": 700, "text-anchor": "middle", fill: "#25221C"});
}
svg.setAttribute("viewBox", "0 0 680 300");
svg.setAttribute("width", "100%");
svg.setAttribute("font-family", "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif");
svg.setAttribute("role", "img");
svg.setAttribute("aria-label", "Quatre membres de la SADC. Chaque ligne présente les codes des séries standard et F du même émetteur.");

text(22, 28, "ÉMETTEUR DU DÉPÔT", {"font-size": 13, "font-weight": 700});
text(440, 28, "STANDARD", {"font-size": 13, "font-weight": 700, "text-anchor": "middle"});
text(589, 28, "SÉRIE F", {"font-size": 13, "font-weight": 700, "text-anchor": "middle"});
data.forEach((member, i) => {
  const y = 65 + i * 52;
  draw("line", {x1: 22, y1: y + 20, x2: 655, y2: y + 20, stroke: palette.line});
  text(22, y, member.issuer, {"font-size": 17, "font-weight": 650});
  draw("line", {x1: 387, y1: y - 5, x2: 644, y2: y - 5, stroke: palette.navy, "stroke-width": 1.7, opacity: .35});
  [[440, member.standard], [589, member.f_series]].forEach(([x, code]) => {
    draw("rect", {x: x - 47, y: y - 19, width: 94, height: 27, rx: 3, fill: "#FFFFFF", stroke: palette.navy});
    text(x, y, code, {"text-anchor": "middle", "font-weight": 700, fill: palette.navy});
  });
});
pill(22, 269, "1 émetteur par ligne");
text(229, 269, "Deux séries peuvent relever du même émetteur.", {"font-size": 13, fill: palette.muted});

mount.appendChild(svg);
})();
</script></div>
<div style="font-size:11px;color:#56585B;border-top:1px solid #ECECEC;padding:8px 14px;">Gestion de Placements TD, taux et codes des comptes. Répertoire des membres de la SADC. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p>Chez Oaken, les <a href="https://www.oaken.com/media/eqcmmzce/oaken-non-reg-mail-in.pdf">documents de demande pour les dépôts non enregistrés</a> permettent de choisir Home Bank ou la Compagnie Home Trust. La SADC les inscrit comme membres distincts. Deux dépôts portant le nom Oaken peuvent donc relever de deux membres. Il faut vérifier l’institution choisie pour chaque dépôt.</p><h2>Le renseignement que le code de produit ne contient pas</h2><p>Les <a href="https://www.td.com/content/dam/tdcom/canada/tdam/en/investor/pdf/td-isa-terms-and-conditions-en.pdf">modalités du compte d’épargne-placement TD</a> prévoient que la banque ouvre le compte au nom du courtier, qui agit comme prête-nom. Le courtier détient les fonds en fiducie lorsque le droit applicable reconnaît une fiducie valide et agit comme mandataire dans le cas contraire. La clause contractuelle ne permet pas, à elle seule, de déterminer la couverture d’une position particulière.</p><p>L’<a href="https://laws-lois.justice.gc.ca/fra/lois/C-3/TexteComplet.html">annexe de la Loi sur la Société d’assurance-dépôts du Canada</a> (art. 6 et 7) prévoit une protection distincte lorsque les exigences relatives à la fiducie et aux renseignements sont remplies. Lors du dépôt et à chaque modification, le courtier prête-nom doit notamment transmettre au membre le code alphanumérique du bénéficiaire et la valeur ou le pourcentage de son droit. Le <a href="https://laws-lois.justice.gc.ca/fra/reglements/DORS-2019-312/TexteComplet.html">règlement administratif sur les renseignements relatifs aux dépôts en copropriété et en fiducie</a> (al. 6(1)c)) exige le même code lorsque le même courtier place plusieurs dépôts non enregistrés auprès du même membre pour le même bénéficiaire. Le code du bénéficiaire permet de relier les positions. Le code de produit sert à identifier la série et l’émetteur.</p><p>HDQ a recalculé quatre scénarios à partir de deux soldes admissibles de 65 000 $, intérêts courus compris. Deux dépôts détenus au nom du client auprès du même membre laissent 30 000 $ au-delà du plafond. Le résultat est le même lorsque les deux dépôts sont détenus en fiducie par le même courtier pour le même bénéficiaire auprès du même membre, même si les codes de produit diffèrent. Dans les deux autres scénarios, les 130 000 $ peuvent être entièrement assurés : un dépôt au nom du client et un dépôt admissible en fiducie auprès du même membre, ou deux dépôts au nom du client auprès de membres différents. Le calcul exclut les régimes enregistrés et suppose qu’aucun autre solde n’utilise les plafonds pertinents.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;"><span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">ASSURANCE DE DEUX SOLDES ADMISSIBLES</span><span style="font-size:20px;font-weight:700;color:#4A5568;">30&nbsp;000&nbsp;$</span><span style="font-size:13px;color:#56585B;">Au-delà du plafond dans les deux premiers cas</span><span style="font-size:11px;color:#56585B;margin-left:auto;">EXEMPLE EN DOLLARS CA</span></div>
<div style="padding:10px 12px 6px;"><script>
(function() {
const mount = document.currentScript.parentNode;
const ns = "http://www.w3.org/2000/svg";
const svg = document.createElementNS(ns, "svg");
const palette = {"navy": "#1A3560", "ink": "#4A5568", "muted": "#56585B", "grid": "#D0D0D0", "line": "#ECECEC", "gold": "#E8A825", "red": "#8A3030", "redzone": "#FCF5F4", "green": "#397955", "greenzone": "#F0F6F0"};
const data = [[100000, 30000], [100000, 30000], [130000, 0], [130000, 0]];
function draw(tag, attrs, value) {
  const item = document.createElementNS(ns, tag);
  for (const [key, val] of Object.entries(attrs)) item.setAttribute(key, val);
  if (value !== undefined) item.textContent = value;
  svg.appendChild(item);
  return item;
}
function text(x, y, value, style = {}) {
  return draw("text", {x, y, "font-size": 15, fill: palette.ink, ...style}, value);
}
function pill(x, y, label) {
  const width = Math.ceil(label.length * 7.4) + 15;
  const left = Math.min(673 - width, Math.max(7, x));
  draw("rect", {x: left, y: y - 12, width, height: 16, rx: 8, fill: palette.gold});
  text(left + width / 2, y, label, {"font-size": 11, "font-weight": 700, "text-anchor": "middle", fill: "#25221C"});
}
svg.setAttribute("viewBox", "0 0 680 368");
svg.setAttribute("width", "100%");
svg.setAttribute("font-family", "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif");
svg.setAttribute("role", "img");
svg.setAttribute("aria-label", "Même membre : 100 000 dollars assurés et 30 000 au-delà du plafond pour deux dépôts au nom du client ou deux dépôts du même prête-nom pour le même bénéficiaire. Dépôt au nom du client et fiducie admissible, ou dépôts au nom du client auprès de deux membres : 130 000 dollars assurés.");

const x = 278, right = 623;
const pos = value => x + value * (right - x) / 130000;
const abbreviate = value => value ? value / 1000 + " k$" : "0 $";
for (const n of [0, 50000, 100000, 130000]) {
  const gx = pos(n);
  draw("line", {x1: gx, y1: 43, x2: gx, y2: 324, stroke: palette.grid, "stroke-width": .7});
  text(gx, 348, abbreviate(n), {"text-anchor": "middle", fill: palette.muted, "font-size": 13});
}
draw("rect", {x: 248, y: 13, width: 10, height: 10, rx: 2, fill: palette.green});
text(265, 23, "Assuré", {"font-size": 13});
draw("rect", {x: 337, y: 13, width: 10, height: 10, rx: 2, fill: palette.red});
text(354, 23, "Au-delà du plafond", {"font-size": 13});
const labels = [
  ["Même membre", "Les deux au nom du client"],
  ["Même membre", "Même prête-nom, même bénéficiaire"],
  ["Même membre", "Nom du client + fiducie admissible"],
  ["Membres différents", "Les deux au nom du client"]
];
data.forEach(([insured, excess], i) => {
  const y = 74 + i * 70;
  text(20, y + 7, labels[i][0], {"font-size": 17, "font-weight": 700});
  text(20, y + 26, labels[i][1], {"font-size": 14, fill: palette.muted});
  draw("rect", {x, y, width: pos(insured)-x, height: 20, fill: palette.green});
  if (excess) {
    draw("rect", {x: pos(insured), y, width: pos(insured + excess)-pos(insured), height: 20, fill: palette.red});
    pill(pos(insured) + 14, y - 7, abbreviate(excess));
  }
  text(pos(insured) - 8, y + 15, abbreviate(insured), {"text-anchor": "end", fill: "#FFFFFF", "font-size": 13, "font-weight": 700});
});

mount.appendChild(svg);
})();
</script></div>
<div style="font-size:11px;color:#56585B;border-top:1px solid #ECECEC;padding:8px 14px;">Calcul de HDQ selon les règles de la SADC. Chaque solde est de 65&nbsp;000&nbsp;$, intérêts compris. Le calcul suppose que ces soldes sont les seuls. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p>Avant de passer l’ordre, le conseiller peut consigner trois éléments : le membre émetteur, la capacité dans laquelle le courtier détient le dépôt et, s’il s’agit d’un dépôt en fiducie, la confirmation du courtier que le code du bénéficiaire et son droit sont déclarés au membre. Il peut ensuite additionner les soldes qui utilisent le même plafond, intérêts courus compris. HDQ a vérifié les documents publics. La couverture d’un compte précis dépend de la confirmation du placement et des données que le courtier transmet pour le bénéficiaire.</p>',
  '',
  '',
  '[{"value":"100 000 $","label":"Plafond de chaque catégorie illustrée auprès d’un membre"},{"value":"30 000 $","label":"Au-delà du plafond lorsque les deux dépôts de 65 000 $ le partagent"},{"value":"4","label":"Émetteurs du compte d’épargne-placement TD en dollars canadiens"},{"value":"8","label":"Codes en dollars canadiens pour les deux séries TD"}]',
  'thread-175.jpg',
  'Deux plateaux de transaction occupent le même comptoir dans cette scène illustrative. Auprès d’un même membre, deux dépôts peuvent relever de plafonds distincts selon leur mode de détention.',
  4,
  '2026-12-02T19:18:10',
  'entity:cdic,entity:td-bank,entity:oaken-financial,theme:deposit-insurance,theme:brokered-deposits',
  0,
  'Recherche arrêtée le 2 décembre 2026 à 19 h 03 min 28 s, HE. Gazette du Canada, Partie II, 2 décembre 2026, DORS/2026-252, art. 9 à 11. Loi sur la Société d’assurance-dépôts du Canada, annexe, art. 6 et 7. Règlement administratif sur les renseignements relatifs aux dépôts en copropriété et en fiducie, DORS/2019-312, al. 6(1)c). Gestion de Placements TD, taux et codes des comptes et modalités du compte d’épargne-placement TD (formulaire 532320, 09/26, art. 1 à 3). Modalités des CPG non enregistrés et déclaration relative aux CPG Croissance boursière TD vendus après le 1er janvier 2024. SADC, répertoire des membres et documentation sur les dépôts de courtiers. Oaken Financial, demande de placement non enregistré. Calcul illustratif de HDQ.',
  '2026/12/02/hdq-thread-dec-02-2026'
);
