-- hdq-cycle: 1
-- kind: article
-- cycle_id: 2026-12-18-7101
-- slot: 0700
-- date: 2026-12-18
-- language: fr
-- articles: 3

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/18/c7101-a1-hormuz-trans-mountain-capacite-mensuelle',
  'geo',
  'article',
  'Après le rebond du pétrole, Trans Mountain ramène à 10 % la part destinée aux demandes mensuelles',
  'Le pipeline peut transporter davantage de brut, mais dès le 1er janvier, environ un dixième de sa capacité nominale sera réservé aux expéditeurs sans contrat à long terme.',
  '<p>Le Brent a gagné environ 4 % jeudi après des attaques contre des pétroliers au Moyen-Orient. Pour les expéditeurs albertains sans contrat à long terme, il sera bientôt plus difficile de réserver de la place vers la côte du Pacifique. Dès le 1er janvier, la part de la capacité nominale réservée aux demandes mensuelles passera d’environ 20 % à 10 %, malgré l’augmentation du débit du réseau.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Le service britannique UK Maritime Trade Operations a relayé le signalement d’un capitaine dont le pétrolier aurait été touché le 17 décembre dans le détroit d’Ormuz. Selon Reuters, le Brent a clôturé à 89,66 $ US le baril jeudi, en hausse de 3,48 $ US. Le West Texas Intermediate a gagné 3,17 $ US, à 81,51 $ US. La hausse d’un prix de référence peut aussi soutenir les ventes à Hardisty, en Alberta. Pour un expéditeur de brut lourd, la question est de savoir si un acheteur sur le Pacifique offre un meilleur prix après les frais d’acheminement.</p>
<p>Le règlement approuvé en septembre par la Régie de l’énergie du Canada permet à Trans Mountain de faire passer de 80 % à 90 % la part de sa capacité nominale sous contrat dès le 1er janvier. Selon la Régie, l’exploitant a signé des contrats jusqu’à ce nouveau seuil. Un contrat à long terme réserve de la place que l’expéditeur paie même s’il n’utilise pas tout son volume. La part réservée aux demandes mensuelles passe d’environ un baril sur cinq à un sur dix.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #D0D0D0;padding:10px 14px;display:flex;align-items:baseline;gap:10px 16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">La répartition de la capacité de Trans Mountain en janvier</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">10 %</span>
<span style="font-size:13px;color:#1A3560;">Réservée aux demandes mensuelles dès le 1er janvier</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Part de la capacité nominale</span>
</div>
<div style="padding:10px 10px 4px;"><script>
(function () {
const _cs = document.currentScript;
const spec = {"title": "La répartition de la capacité de Trans Mountain en janvier", "value": "10 %", "label": "Réservée aux demandes mensuelles dès le 1er janvier", "unit": "Part de la capacité nominale", "kind": "stacked", "rows": [["Au 31 déc.", 80, 20], ["Dès le 1er janv.", 90, 10]], "axis": [0, 25, 50, 75, 100], "legends": ["Contrats fermes", "Demandes mensuelles"], "suffix": "%", "highlight": [1, 1], "alt": "Les contrats fermes passent de 80 % à 90 % de la capacité nominale. La part réservée aux demandes mensuelles passe de 20 % à 10 %.", "source": "Régie de l’énergie du Canada, Réseau pipelinier du Canada 2026, réseau Trans Mountain, notes 46 et 65.", "note": "Il s’agit de parts de la capacité nominale. Les réservations de janvier et la capacité au terminal Westridge peuvent différer."};
const ns = "http://www.w3.org/2000/svg";
const navy = "#1A3560";
const slate = "#56585B";
const grey = "#4A5568";
const grid = "#D0D0D0";
const svg = document.createElementNS(ns, "svg");
const paired = spec.kind === "paired";
const stacked = spec.kind === "stacked";
const height = 300;
const top = 52;
const bottom = height - 50;
svg.setAttribute("viewBox", "0 0 680 300");
svg.setAttribute("width", "100%");
svg.setAttribute("role", "img");
svg.setAttribute("aria-label", spec.alt);
svg.setAttribute("font-family", "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif");
function el(tag, attrs, txt) {
  const node = document.createElementNS(ns, tag);
  for (const [key, value] of Object.entries(attrs)) node.setAttribute(key, value);
  if (txt !== undefined) node.textContent = txt;
  svg.appendChild(node);
}
function text(x, y, content, style = {}) {
  el("text", {x, y, fill: grey, "font-size": 19, ...style}, content);
}
function rectangle(x, y, width, height, fill, rx=0) {
  el("rect", {x, y, width, height, fill, rx});
}
function pill(x, y, content) {
  const width = Math.max(44, content.length * 8 + 13);
  const start = Math.min(672 - width, x - width / 2);
  el("rect", {x: start, y, width, height: 16, rx: 3, fill: "#e8a825"});
  text(start + width / 2, y + 12, content, {
    "text-anchor": "middle", "font-size": 13, "font-weight": 700, fill: "#111111",
  });
}
const left = 210;
const scale = value => left + (value / spec.axis.at(-1)) * 385;
const format = value => value.toFixed(spec.decimals || 0).replace(".", ",") + (spec.suffix ? "\u00a0" + spec.suffix : "");
rectangle(0, 0, 680, height, "#FFFFFF");
spec.axis.forEach(value => {
  const x = scale(value);
  el("line", {x1: x, x2: x, y1: top, y2: bottom, stroke: grid, "stroke-width": value ? 0.7 : 1.2});
  text(x, bottom + 25, value + (spec.suffix ? "\u00a0" + spec.suffix : ""), {"text-anchor": "middle", "font-size": 17});
});
spec.legends.forEach((label, i) => {
  const x = i === 0 ? left : 412;
  rectangle(x, 12, 15, 13, i === 0 ? navy : slate, 2);
  text(x + 22, 24, label, {"font-size": 18});
});
spec.rows.forEach(([label, ...values], row) => {
  const y = (paired ? 93 : 97) + row * (paired ? 99 : 90);
  text(12, y + (paired ? 2 : 7), label, {"font-size": 19, "font-weight": 600});
  let start = 0;
  values.forEach((value, i) => {
    const end = start + value;
    const barY = paired ? y - 15 + 22 * i : y - 10;
    const fill = i === 0 ? navy : slate;
    rectangle(scale(start), barY, scale(end) - scale(start), paired ? 13 : 24, fill, 2);
    const marked = spec.highlight[0] === row && spec.highlight[1] === i;
    const x = stacked ? (scale(start) + scale(end)) / 2 : scale(end);
    if (marked) {
      pill(x, stacked ? barY - 20 : barY - 18, format(value));
    } else if (!stacked) {
      text(x + 8, barY + (paired ? 11 : 17), format(value), {"font-size": 16});
    }
    if (stacked) {
      text(x, barY + 17, format(value), {fill: "#FFFFFF", "font-size": 16, "text-anchor": "middle"});
      start = end;
    }
  });
});
_cs.parentNode.appendChild(svg);

})();
</script></div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source : Régie de l’énergie du Canada, Réseau pipelinier du Canada 2026, réseau Trans Mountain, notes 46 et 65. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:4px;">Il s’agit de parts de la capacité nominale. Les réservations de janvier et la capacité au terminal Westridge peuvent différer.</p>
<h2>Un réseau plus gros, une réserve mensuelle plus petite</h2>
<p>Une amélioration opérationnelle peut porter la capacité totale à environ 980 000 barils par jour, contre le repère antérieur de 890 000 barils de la Régie. En appliquant l’ancienne part de 20 % au repère de 890 000 barils, on obtient 178 000 barils par jour. La nouvelle part de 10 % appliquée à 980 000 donne 98 000 barils par jour, soit environ 45 % de moins. Ce calcul illustre l’ampleur du changement à partir de deux repères publiés. La place réellement disponible en janvier dépendra des conditions d’exploitation, des volumes contractuels inutilisés, des demandes et de l’accès au terminal. Argus a rapporté une réduction de 2 % des volumes demandés pour novembre. La date limite générale pour janvier était le 15 décembre, et celle des demandes maritimes à Westridge, le 12 novembre. À l’heure de tombée, HDQ n’avait pu vérifier la répartition de janvier par expéditeur et par destination.</p>
<h2>Quand vaut-il la peine d’expédier vers l’ouest?</h2>
<p>Il faut comparer le produit de la vente après frais pour un brut de même qualité et une même période de livraison. Une prime hypothétique de 6 $ US le baril par rapport à Hardisty laisse 2 $ US si l’acheminement coûte 4 $ US de plus. À 7 $ US de frais supplémentaires, la vente à Hardisty rapporte 1 $ US de plus. La comparaison se fait dans la même devise et inclut, selon le trajet, le transport, les frais de terminal et le fret maritime. Un prix livré à l’étranger couvre des frais différents d’un prix au quai de Westridge. HDQ n’a pu vérifier des cotations et des frais comparables pour ce mouvement de marché. Le règlement change qui dispose d’une place assurée dans le pipeline. La rentabilité du trajet demeure propre à chaque cargaison.</p>
<h2>Sources</h2><ul><li><a href="https://www.ukmto.org/-/media/ukmto/products/20261217-ukmto_warning_254_26.pdf#page=1" target="_blank" rel="noopener noreferrer">UK Maritime Trade Operations, avertissement 254-26, 17 décembre 2026, p. 1</a></li><li><a href="https://ca.investing.com/news/commodities-news/oil-prices-rise-as-middle-east-tanker-attacks-revive-supply-concerns-5017858" target="_blank" rel="noopener noreferrer">Reuters via Investing.com, clôture du Brent et du WTI, 17 décembre 2026</a></li><li><a href="https://cer-rec.gc.ca/en/data-analysis/facilities-we-regulate/canadas-pipeline-system/2026/crude-oil/index.html" target="_blank" rel="noopener noreferrer">Régie de l’énergie du Canada, Réseau pipelinier du Canada 2026, réseau Trans Mountain, notes 46 et 65</a></li><li><a href="https://www.canada.ca/en/canada-energy-regulator/news/2026/09/cer-approves-trans-mountain-settlement-establishing-a-new-framework-for-tolls.html" target="_blank" rel="noopener noreferrer">Régie de l’énergie du Canada, annonce du règlement du 28 septembre, dossier C41001</a></li><li><a href="https://www.transmountain.com/nomination-dates" target="_blank" rel="noopener noreferrer">Trans Mountain, calendrier des demandes de transport pour janvier 2027</a></li><li><a href="https://vancouver.citynews.ca/2026/11/27/project-to-increase-trans-mountain-pipeline-flows-starts-up-ahead-of-schedule/" target="_blank" rel="noopener noreferrer">La Presse canadienne via CityNews, mise en service de l’amélioration opérationnelle, 27 novembre 2026</a></li><li><a href="https://view.argusmedia.com/rs/584-BUW-606/images/Argus%20Tanker%20Freight%20%282026-11-02%29.pdf#page=30" target="_blank" rel="noopener noreferrer">Argus Tanker Freight, répartition des volumes de novembre, 2 novembre 2026, p. 30</a></li></ul>',
  '<p>Pour évaluer un producteur canadien, vérifiez s’il dispose de capacité sous contrat ou dépend des demandes mensuelles. S’il évoque un avantage de prix sur le Pacifique, comparez le revenu après péage et fret avec celui d’une vente à Hardisty pour la même qualité et la même période de livraison.</p>',
  '',
  '[{"value": "20 % à 10 %", "label": "Part réservée aux demandes mensuelles"}, {"value": "1er janvier", "label": "Entrée en vigueur de la nouvelle répartition"}, {"value": "89,66 $ US", "label": "Cours de clôture du Brent le 17 décembre"}, {"value": "Jusqu’à 980 000", "label": "Barils par jour après l’amélioration"}]',
  'geo-2026121871011.jpg',
  'Une aussière relie un pétrolier à un terminal dans cette illustration de l’accès aux marchés du Pacifique.',
  3,
  '2026-12-18T08:58:19',
  'Trans Mountain,Ormuz,Western Canadian Select,pétrole brut,capacité d’exportation',
  1,
  'UK Maritime Trade Operations, avertissement 254-26, 17 décembre 2026, p. 1 | https://www.ukmto.org/-/media/ukmto/products/20261217-ukmto_warning_254_26.pdf#page=1
Reuters via Investing.com, clôture du Brent et du WTI, 17 décembre 2026 | https://ca.investing.com/news/commodities-news/oil-prices-rise-as-middle-east-tanker-attacks-revive-supply-concerns-5017858
Régie de l’énergie du Canada, Réseau pipelinier du Canada 2026, réseau Trans Mountain, notes 46 et 65 | https://cer-rec.gc.ca/en/data-analysis/facilities-we-regulate/canadas-pipeline-system/2026/crude-oil/index.html
Régie de l’énergie du Canada, annonce du règlement du 28 septembre, dossier C41001 | https://www.canada.ca/en/canada-energy-regulator/news/2026/09/cer-approves-trans-mountain-settlement-establishing-a-new-framework-for-tolls.html
Trans Mountain, calendrier des demandes de transport pour janvier 2027 | https://www.transmountain.com/nomination-dates
La Presse canadienne via CityNews, mise en service de l’amélioration opérationnelle, 27 novembre 2026 | https://vancouver.citynews.ca/2026/11/27/project-to-increase-trans-mountain-pipeline-flows-starts-up-ahead-of-schedule/
Argus Tanker Freight, répartition des volumes de novembre, 2 novembre 2026, p. 30 | https://view.argusmedia.com/rs/584-BUW-606/images/Argus%20Tanker%20Freight%20%282026-11-02%29.pdf#page=30',
  '2026/12/18/c7101-a1-hormuz-trans-mountain-spot-capacity'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/18/c7101-a2-micron-carnet-depots-lettres-credit',
  'market',
  'article',
  'Micron prévoit de comptabiliser le quart de son carnet de 172 milliards $ US d’ici un an',
  'Les passifs sur contrats, composés surtout de dépôts de clients, ont plus que doublé à 26,69 milliards $ US. Le montant maximal des lettres de crédit bancaires a reculé.',
  '<p>Micron prévoit de comptabiliser environ 43 milliards $ US de produits au cours des 12 prochains mois sur les 172 milliards $ US liés à ses obligations contractuelles restantes déclarées. Les clients peuvent récupérer leurs dépôts s’ils respectent leurs minimums d’achat. Les lettres de crédit bancaires s’appliquent à certains cas de défaut ou de manquement.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Micron a annoncé jeudi des ventes trimestrielles record de 63,61 milliards $ US et prévoit environ 68 milliards $ US pour le trimestre suivant. Dans son nouveau rapport trimestriel, le fabricant de puces mémoire chiffre à 172 milliards $ US, au 3 décembre, les ventes contractuelles associées à ses obligations de prestation restantes. Il prévoit d’en comptabiliser environ le quart au cours des 12 prochains mois et le solde dans un délai de sept ans à compter du 3 décembre.</p>
<p>Les quelque 43 milliards $ US prévus d’ici un an couvrent les ventes visées par cette information comptable. Micron calcule le montant à partir des volumes minimaux convenus et des prix minimaux. Il exclut les ententes sans prix fixe ni fourchette de prix et les contrats d’une durée initiale d’un an ou moins. Les ventes réelles peuvent inclure des commandes à court terme, des volumes supérieurs ou des prix plus élevés. Les prévisions de ventes totales pour un seul trimestre peuvent donc dépasser le montant de ces obligations qui devrait être comptabilisé sur un an.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #D0D0D0;padding:10px 14px;display:flex;align-items:baseline;gap:10px 16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">Environ le quart à comptabiliser d’ici 12 mois</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">≈ 43 G$ US</span>
<span style="font-size:13px;color:#1A3560;">Produits attendus d’ici un an</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Milliards de dollars américains</span>
</div>
<div style="padding:10px 10px 4px;"><script>
(function () {
const _cs = document.currentScript;
const spec = {"title": "Environ le quart à comptabiliser d’ici 12 mois", "value": "≈ 43 G$ US", "label": "Produits attendus d’ici un an", "unit": "Milliards de dollars américains", "kind": "bar", "rows": [["D’ici 12 mois", 43], ["Au-delà, d’ici 7 ans", 129]], "axis": [0, 40, 80, 120, 160], "legends": [], "suffix": "", "highlight": [0, 0], "alt": "Sur les 172 milliards de dollars américains déclarés, environ 43 milliards devraient être comptabilisés dans les 12 prochains mois et 129 milliards au-delà, dans un délai de sept ans.", "source": "Micron, formulaire 10-Q, note 13, au 3 décembre 2026. Calculs HDQ.", "note": "Calcul fondé sur la part approximative d’un quart indiquée par Micron. Le graphique couvre les obligations déclarées, une partie des ventes futures."};
const ns = "http://www.w3.org/2000/svg";
const navy = "#1A3560";
const slate = "#56585B";
const grey = "#4A5568";
const grid = "#D0D0D0";
const svg = document.createElementNS(ns, "svg");
const paired = spec.kind === "paired";
const stacked = spec.kind === "stacked";
const height = 300;
const top = 52;
const bottom = height - 50;
svg.setAttribute("viewBox", "0 0 680 300");
svg.setAttribute("width", "100%");
svg.setAttribute("role", "img");
svg.setAttribute("aria-label", spec.alt);
svg.setAttribute("font-family", "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif");
function el(tag, attrs, txt) {
  const node = document.createElementNS(ns, tag);
  for (const [key, value] of Object.entries(attrs)) node.setAttribute(key, value);
  if (txt !== undefined) node.textContent = txt;
  svg.appendChild(node);
}
function text(x, y, content, style = {}) {
  el("text", {x, y, fill: grey, "font-size": 19, ...style}, content);
}
function rectangle(x, y, width, height, fill, rx=0) {
  el("rect", {x, y, width, height, fill, rx});
}
function pill(x, y, content) {
  const width = Math.max(44, content.length * 8 + 13);
  const start = Math.min(672 - width, x - width / 2);
  el("rect", {x: start, y, width, height: 16, rx: 3, fill: "#e8a825"});
  text(start + width / 2, y + 12, content, {
    "text-anchor": "middle", "font-size": 13, "font-weight": 700, fill: "#111111",
  });
}
const left = 210;
const scale = value => left + (value / spec.axis.at(-1)) * 385;
const format = value => value.toFixed(spec.decimals || 0).replace(".", ",") + (spec.suffix ? "\u00a0" + spec.suffix : "");
rectangle(0, 0, 680, height, "#FFFFFF");
spec.axis.forEach(value => {
  const x = scale(value);
  el("line", {x1: x, x2: x, y1: top, y2: bottom, stroke: grid, "stroke-width": value ? 0.7 : 1.2});
  text(x, bottom + 25, value + (spec.suffix ? "\u00a0" + spec.suffix : ""), {"text-anchor": "middle", "font-size": 17});
});
spec.legends.forEach((label, i) => {
  const x = i === 0 ? left : 412;
  rectangle(x, 12, 15, 13, i === 0 ? navy : slate, 2);
  text(x + 22, 24, label, {"font-size": 18});
});
spec.rows.forEach(([label, ...values], row) => {
  const y = (paired ? 93 : 97) + row * (paired ? 99 : 90);
  text(12, y + (paired ? 2 : 7), label, {"font-size": 19, "font-weight": 600});
  let start = 0;
  values.forEach((value, i) => {
    const end = start + value;
    const barY = paired ? y - 15 + 22 * i : y - 10;
    const fill = i === 0 ? navy : slate;
    rectangle(scale(start), barY, scale(end) - scale(start), paired ? 13 : 24, fill, 2);
    const marked = spec.highlight[0] === row && spec.highlight[1] === i;
    const x = stacked ? (scale(start) + scale(end)) / 2 : scale(end);
    if (marked) {
      pill(x, stacked ? barY - 20 : barY - 18, format(value));
    } else if (!stacked) {
      text(x + 8, barY + (paired ? 11 : 17), format(value), {"font-size": 16});
    }
    if (stacked) {
      text(x, barY + 17, format(value), {fill: "#FFFFFF", "font-size": 16, "text-anchor": "middle"});
      start = end;
    }
  });
});
_cs.parentNode.appendChild(svg);

})();
</script></div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source : Micron, formulaire 10-Q, note 13, au 3 décembre 2026. Calculs HDQ. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:4px;">Calcul fondé sur la part approximative d’un quart indiquée par Micron. Le graphique couvre les obligations déclarées, une partie des ventes futures.</p>
<h2>Des dépôts encaissés avant la vente et remboursables par la suite</h2>
<p>Micron dit avoir perçu 13,78 milliards $ US de dépôts de clients au cours du trimestre. Ses passifs sur contrats, composés surtout de ces avances, sont passés de 12,91 à 26,69 milliards $ US. Lorsqu’un client respecte son minimum d’achat, Micron lui rend son dépôt. La quasi-totalité des dépôts doit être remboursée entre 2028 et 2033. Si le client manque à son engagement, Micron peut conserver tout ou partie du dépôt et comptabiliser le montant retenu en produits. D’ici là, la trésorerie reçue s’accompagne d’une obligation.</p>
<h2>Le montant des lettres de crédit a reculé</h2>
<p>Au 3 décembre, des banques avaient émis ou s’étaient engagées à émettre des lettres de crédit totalisant 6,65 milliards $ US, soit 350 millions $ US de moins qu’au 3 septembre. Il s’agit du montant maximal que Micron pourrait toucher. L’entreprise peut faire appel à la banque seulement si le client fait défaut ou commet un manquement prévu par l’entente. Les recours peuvent inclure un paiement de la banque, une retenue sur les dépôts et d’autres mesures. Le rapport ne précise pas comment ces protections se recoupent selon les contrats ni combien une banque verserait dans un cas précis.</p>
<h2>Ce que représentent les 41 milliards $ US</h2>
<p>Lors de la conférence sur les résultats, Micron a fait état de 41 milliards $ US d’engagements financiers cumulés au titre de ses accords stratégiques et d’autres ententes de vente, principalement sous forme de dépôts en espèces. Les 41 milliards couvrent les engagements au titre de ces ententes, tandis que les 26,69 milliards correspondent au passif comptabilisé à la clôture du trimestre. Micron n’a pas rapproché les deux chiffres ni indiqué quelle part des 172 milliards est couverte par ces protections. D’un trimestre à l’autre, les passifs ont augmenté d’environ 107 % et le maximum des lettres a baissé de 5 %. Une hausse des dépôts peut améliorer la trésorerie aujourd’hui tout en créant des remboursements futurs. Les rapports ne permettent pas d’additionner les deux soldes pour mesurer les ventes protégées.</p>
<h2>Sources</h2><ul><li><a href="https://www.sec.gov/Archives/edgar/data/723125/000072312526000044/R19.htm" target="_blank" rel="noopener noreferrer">Micron Technology et SEC, formulaire 10-Q du premier trimestre 2027, note 13, trimestre clos le 3 décembre 2026, dépôt daté du 18 décembre</a></li><li><a href="https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/R22.htm" target="_blank" rel="noopener noreferrer">Micron Technology et SEC, formulaire 10-K de l’exercice 2026, produits et passifs sur contrats clients, soldes au 3 septembre</a></li><li><a href="https://s25.q4cdn.com/621799436/files/doc_financials/2027/q1/Q1FY27-Prepared-Remarks.pdf#page=7" target="_blank" rel="noopener noreferrer">Micron Technology, allocution préparée sur les résultats du premier trimestre 2027, 17 décembre 2026, p. 7</a></li><li><a href="https://investors.micron.com/news/press-release/2026/Micron-Technology-Inc--Reports-Record-Results-for-the-First-Quarter-of-Fiscal-2027/" target="_blank" rel="noopener noreferrer">Micron Technology, résultats et perspectives pour le deuxième trimestre, 17 décembre 2026</a></li><li><a href="https://www.sec.gov/Archives/edgar/data/723125/000072312526000044/0000723125-26-000044-index.htm" target="_blank" rel="noopener noreferrer">SEC EDGAR, heure d’acceptation et date de dépôt, dossier 0000723125-26-000044</a></li></ul>',
  '<p>Pour évaluer la valeur qu’un scénario attribue aux contrats de Micron, suivez leur conversion en ventes déclarées et les échéances de remboursement des dépôts. Évaluez séparément les sommes qui pourraient être tirées sur les lettres de crédit, selon les conditions publiées par Micron.</p>',
  '',
  '[{"value": "172 G$ US", "label": "Obligations de prestation restantes"}, {"value": "≈ 43 G$ US", "label": "Produits attendus d’ici 12 mois"}, {"value": "26,69 G$ US", "label": "Passifs sur contrats, surtout des dépôts"}, {"value": "6,65 G$ US", "label": "Montant maximal conditionnel des lettres de crédit"}]',
  'market-2026121871012.jpg',
  'Une puce mémoire repose dans un support de test, dans cette illustration de la fabrication de semi-conducteurs.',
  3,
  '2026-12-18T08:56:19',
  'Micron,semi-conducteurs,IA,dépôts de clients,lettres de crédit',
  1,
  'Micron Technology et SEC, formulaire 10-Q du premier trimestre 2027, note 13, trimestre clos le 3 décembre 2026, dépôt daté du 18 décembre | https://www.sec.gov/Archives/edgar/data/723125/000072312526000044/R19.htm
Micron Technology et SEC, formulaire 10-K de l’exercice 2026, produits et passifs sur contrats clients, soldes au 3 septembre | https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/R22.htm
Micron Technology, allocution préparée sur les résultats du premier trimestre 2027, 17 décembre 2026, p. 7 | https://s25.q4cdn.com/621799436/files/doc_financials/2027/q1/Q1FY27-Prepared-Remarks.pdf#page=7
Micron Technology, résultats et perspectives pour le deuxième trimestre, 17 décembre 2026 | https://investors.micron.com/news/press-release/2026/Micron-Technology-Inc--Reports-Record-Results-for-the-First-Quarter-of-Fiscal-2027/
SEC EDGAR, heure d’acceptation et date de dépôt, dossier 0000723125-26-000044 | https://www.sec.gov/Archives/edgar/data/723125/000072312526000044/0000723125-26-000044-index.htm',
  '2026/12/18/c7101-a2-micron-backlog-deposits-letters-of-credit'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/18/c7101-a3-banque-japon-yen-dollar-canadien-couverture-fnb',
  'market',
  'article',
  'Le Japon relève son taux. Un recul de 1,18 % du yen effacerait le gain du Nikkei en dollars canadiens.',
  'Le Nikkei a gagné 1,20 % en yens. Les deux catégories de parts du FNB japonais de BMO illustrent l’écart de rendement que peut entraîner la couverture de change.',
  '<p>La Banque du Japon a relevé sa cible du taux à un jour à 1,5 %, et le Nikkei a gagné 1,20 % en yens. Pour un investisseur canadien qui reproduirait ce mouvement sans couverture, une baisse d’environ 1,18 % du yen face au dollar canadien effacerait le gain. En 2025, les deux catégories de parts du FNB d’actions japonaises de BMO ont affiché un écart de rendement de 7,10 points de pourcentage.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Par sept voix contre deux, la Banque du Japon a relevé d’un quart de point sa cible du taux à un jour, à environ 1,5 %, avec effet le 21 décembre. Vendredi, le Nikkei 225 a clôturé à 60 482,35 contre 59 765,96 la veille. Selon Reuters, le yen a cédé une partie de ses gains face au dollar américain après les propos du gouverneur Kazuo Ueda. Pour convertir le rendement des actions en dollars canadiens, il faut mesurer le mouvement du yen face au huard.</p>
<p>Le calcul multiplie le facteur de rendement de l’indice local par celui du taux de change. Une exposition hypothétique de 10 000 $ CA, sans couverture et suivant exactement le Nikkei, vaudrait environ 10 120 $ CA si le yen restait stable face au huard. Un recul du yen de 1 % ramènerait la valeur à environ 10 019 $ CA. À −2 %, ce serait 9 917 $ CA. Le seuil pour effacer le gain est une baisse d’environ 1,18 % du yen. L’exemple exclut les frais et les dividendes. Pour estimer le rendement d’un investisseur canadien, il faut aussi mesurer le change sur la même période que l’indice. Le FNB de BMO suit un autre indice japonais, et sa valeur liquidative du 18 décembre n’était pas disponible avant l’ouverture à Toronto.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #D0D0D0;padding:10px 14px;display:flex;align-items:baseline;gap:10px 16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">Deux choix de couverture dans le même FNB japonais</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">7,10 points</span>
<span style="font-size:13px;color:#1A3560;">Écart entre les catégories de parts de BMO</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Rendement total en $ CA en 2025 (%)</span>
</div>
<div style="padding:10px 10px 4px;"><script>
(function () {
const _cs = document.currentScript;
const spec = {"title": "Deux choix de couverture dans le même FNB japonais", "value": "7,10 points", "label": "Écart entre les catégories de parts de BMO", "unit": "Rendement total en $ CA en 2025 (%)", "kind": "paired", "rows": [["Parts du FNB BMO", 20.12, 27.22], ["Indices Solactive", 19, 26.82]], "axis": [0, 10, 20, 30], "legends": ["Sans couverture", "Avec couverture"], "suffix": "%", "highlight": [0, 1], "decimals": 2, "alt": "Les parts de BMO sans couverture ont rapporté 20,12 % et les parts couvertes, 27,22 %. Les indices de référence ont rapporté respectivement 19,00 % et 26,82 %.", "source": "FNB BMO actions japonaises, rapport annuel de la direction sur le rendement du fonds 2025, résultats et rendement passé.", "note": "Exercice clos le 31 décembre 2025. Chaque catégorie de parts est comparée à son propre indice de référence."};
const ns = "http://www.w3.org/2000/svg";
const navy = "#1A3560";
const slate = "#56585B";
const grey = "#4A5568";
const grid = "#D0D0D0";
const svg = document.createElementNS(ns, "svg");
const paired = spec.kind === "paired";
const stacked = spec.kind === "stacked";
const height = 300;
const top = 52;
const bottom = height - 50;
svg.setAttribute("viewBox", "0 0 680 300");
svg.setAttribute("width", "100%");
svg.setAttribute("role", "img");
svg.setAttribute("aria-label", spec.alt);
svg.setAttribute("font-family", "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif");
function el(tag, attrs, txt) {
  const node = document.createElementNS(ns, tag);
  for (const [key, value] of Object.entries(attrs)) node.setAttribute(key, value);
  if (txt !== undefined) node.textContent = txt;
  svg.appendChild(node);
}
function text(x, y, content, style = {}) {
  el("text", {x, y, fill: grey, "font-size": 19, ...style}, content);
}
function rectangle(x, y, width, height, fill, rx=0) {
  el("rect", {x, y, width, height, fill, rx});
}
function pill(x, y, content) {
  const width = Math.max(44, content.length * 8 + 13);
  const start = Math.min(672 - width, x - width / 2);
  el("rect", {x: start, y, width, height: 16, rx: 3, fill: "#e8a825"});
  text(start + width / 2, y + 12, content, {
    "text-anchor": "middle", "font-size": 13, "font-weight": 700, fill: "#111111",
  });
}
const left = 210;
const scale = value => left + (value / spec.axis.at(-1)) * 385;
const format = value => value.toFixed(spec.decimals || 0).replace(".", ",") + (spec.suffix ? "\u00a0" + spec.suffix : "");
rectangle(0, 0, 680, height, "#FFFFFF");
spec.axis.forEach(value => {
  const x = scale(value);
  el("line", {x1: x, x2: x, y1: top, y2: bottom, stroke: grid, "stroke-width": value ? 0.7 : 1.2});
  text(x, bottom + 25, value + (spec.suffix ? "\u00a0" + spec.suffix : ""), {"text-anchor": "middle", "font-size": 17});
});
spec.legends.forEach((label, i) => {
  const x = i === 0 ? left : 412;
  rectangle(x, 12, 15, 13, i === 0 ? navy : slate, 2);
  text(x + 22, 24, label, {"font-size": 18});
});
spec.rows.forEach(([label, ...values], row) => {
  const y = (paired ? 93 : 97) + row * (paired ? 99 : 90);
  text(12, y + (paired ? 2 : 7), label, {"font-size": 19, "font-weight": 600});
  let start = 0;
  values.forEach((value, i) => {
    const end = start + value;
    const barY = paired ? y - 15 + 22 * i : y - 10;
    const fill = i === 0 ? navy : slate;
    rectangle(scale(start), barY, scale(end) - scale(start), paired ? 13 : 24, fill, 2);
    const marked = spec.highlight[0] === row && spec.highlight[1] === i;
    const x = stacked ? (scale(start) + scale(end)) / 2 : scale(end);
    if (marked) {
      pill(x, stacked ? barY - 20 : barY - 18, format(value));
    } else if (!stacked) {
      text(x + 8, barY + (paired ? 11 : 17), format(value), {"font-size": 16});
    }
    if (stacked) {
      text(x, barY + 17, format(value), {fill: "#FFFFFF", "font-size": 16, "text-anchor": "middle"});
      start = end;
    }
  });
});
_cs.parentNode.appendChild(svg);

})();
</script></div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source : FNB BMO actions japonaises, rapport annuel de la direction sur le rendement du fonds 2025, résultats et rendement passé. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:4px;">Exercice clos le 31 décembre 2025. Chaque catégorie de parts est comparée à son propre indice de référence.</p>
<h2>Ce que montrent les deux catégories de parts de BMO</h2>
<p>Les parts du FNB BMO actions japonaises se négocient toutes deux en dollars canadiens. ZJPN conserve l’exposition au change et ZJPN.F utilise des dérivés pour tenter de la couvrir. Selon le rapport 2025 de BMO, ZJPN a rapporté 20,12 % et ZJPN.F, 27,22 %. Sur deux placements initiaux de 10 000 $ CA, la différence était de 710 $ CA. Les indices Solactive correspondants ont affiché un écart de 7,82 points. Les parts sans couverture ont devancé leur indice de 1,12 point et les parts couvertes, de 0,40 point, ce qui réduit l’écart entre les parts de 0,72 point. BMO attribue les écarts par rapport aux indices aux frais et à l’échantillonnage des titres du portefeuille.</p>
<h2>Comment interpréter l’écart</h2>
<p>La couverture peut amortir un recul du yen face au huard et réduire le gain s’il s’apprécie. Le prix des contrats de change à terme reflète notamment l’écart entre les taux d’intérêt des deux devises. Lorsque le portefeuille change de valeur, la couverture peut s’éloigner de l’exposition réelle entre deux ajustements. L’écart entre les rendements des deux catégories intègre donc plusieurs facteurs en plus du cours du yen. La décision de vendredi peut influer différemment sur les obligations, le yen et les actions japonaises. Pour mesurer l’effet de la couverture sur la journée, comparez les rendements totaux des deux catégories à partir de valeurs liquidatives établies à la même date et tenez compte des distributions.</p>
<h2>Sources</h2><ul><li><a href="https://www.boj.or.jp/en/mopo/mpmdeci/mpr_2026/k261218a.pdf#page=1" target="_blank" rel="noopener noreferrer">Banque du Japon, nouvelle directive sur les opérations du marché monétaire, vote et date d’entrée en vigueur, 18 décembre 2026</a></li><li><a href="https://indexes.nikkei.co.jp/en/nkave/archives/data" target="_blank" rel="noopener noreferrer">Nikkei Indexes, historique officiel du Nikkei 225, clôtures des 17 et 18 décembre 2026 à Tokyo</a></li><li><a href="https://bmo.bynder.com/m/10bc709bf5e62db6/original/A_MRFP_ZJPN_E.pdf" target="_blank" rel="noopener noreferrer">BMO Gestion mondiale d’actifs, rapport annuel du FNB BMO actions japonaises, résultats et rendement passé, 2025</a></li><li><a href="https://fundfacts.bmo.com/EtfEnglish/BMO_Japan_Index_ETF-EN-Hedged_Units.pdf" target="_blank" rel="noopener noreferrer">BMO Gestion mondiale d’actifs, Aperçu du FNB pour ZJPN.F, 23 janvier 2026</a></li><li><a href="https://www.marketscreener.com/news/japan-yields-retreat-from-highs-yen-pares-gains-on-boj-s-measured-tone-ce7850ddd18cf327" target="_blank" rel="noopener noreferrer">Reuters via MarketScreener, clôture à Tokyo, yen et conférence de presse du gouverneur Ueda, 18 décembre 2026</a></li></ul>',
  '<p>Vérifiez le symbole boursier et la devise de négociation lorsque vous examinez l’exposition d’un client au Japon. Les deux parts se négocient en dollars canadiens. Comparez les rendements totaux de ZJPN et de ZJPN.F à la même date, distributions comprises, pour expliquer l’effet de la couverture.</p>',
  '',
  '[{"value": "1,5 %", "label": "Nouvelle cible du taux à un jour de la Banque du Japon"}, {"value": "+1,20 %", "label": "Gain du Nikkei 225 en yens le 18 décembre"}, {"value": "−1,18 %", "label": "Recul du yen face au huard qui effacerait ce gain"}, {"value": "7,10 points", "label": "Écart de rendement entre les deux parts de BMO en 2025"}]',
  'market-2026121871013.jpg',
  'Le reflet d’une devanture illustre les deux perspectives qu’offre une même exposition aux actions japonaises avec ou sans couverture de change.',
  3,
  '2026-12-18T08:54:19',
  'Banque du Japon,actions japonaises,yen,dollar canadien,FNB BMO,couverture de change',
  1,
  'Banque du Japon, nouvelle directive sur les opérations du marché monétaire, vote et date d’entrée en vigueur, 18 décembre 2026 | https://www.boj.or.jp/en/mopo/mpmdeci/mpr_2026/k261218a.pdf#page=1
Nikkei Indexes, historique officiel du Nikkei 225, clôtures des 17 et 18 décembre 2026 à Tokyo | https://indexes.nikkei.co.jp/en/nkave/archives/data
BMO Gestion mondiale d’actifs, rapport annuel du FNB BMO actions japonaises, résultats et rendement passé, 2025 | https://bmo.bynder.com/m/10bc709bf5e62db6/original/A_MRFP_ZJPN_E.pdf
BMO Gestion mondiale d’actifs, Aperçu du FNB pour ZJPN.F, 23 janvier 2026 | https://fundfacts.bmo.com/EtfEnglish/BMO_Japan_Index_ETF-EN-Hedged_Units.pdf
Reuters via MarketScreener, clôture à Tokyo, yen et conférence de presse du gouverneur Ueda, 18 décembre 2026 | https://www.marketscreener.com/news/japan-yields-retreat-from-highs-yen-pares-gains-on-boj-s-measured-tone-ce7850ddd18cf327',
  '2026/12/18/c7101-a3-boj-yen-canadian-dollar-japan-etf-hedge'
);
