-- hdq-cycle: 1
-- kind: article
-- cycle_id: 2026-12-21-7102
-- slot: open
-- date: 2026-12-21
-- language: fr
-- articles: 1

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/21/c7102-a1-reequilibrage-tsx-placements-xic-vendredi',
  'market',
  'article',
  'XIC détenait Hut 8 et Ovintiv avant le rééquilibrage du TSX',
  'Les deux titres représentaient 633 $ CA par tranche de 100 000 $ CA dans le portefeuille de XIC vendredi. Les six titres retirés en représentaient 88 $ CA jeudi.',
  '<p>Hut 8 et Ovintiv ont intégré l’indice composé S&amp;P/TSX avant l’ouverture de lundi. Dès vendredi, ils représentaient 633 $ CA par tranche de 100 000 $ CA de la valeur déclarée du portefeuille du FNB XIC de BlackRock. Les six titres retirés en représentaient 88 $ CA jeudi. Ovintiv comptait pour un peu plus des deux tiers de l’exposition aux deux nouveaux titres.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Les investisseurs qui détenaient des parts du FNB iShares Core S&amp;P/TSX Capped Composite Index (XIC) à la fin de la semaine dernière étaient déjà exposés aux deux sociétés qui entraient dans l’indice composé S&amp;P/TSX. Le relevé de BlackRock daté du vendredi 18 décembre indique que ces deux positions valaient 230,6 millions de dollars canadiens. Pour chaque tranche de 100 000 $ CA de placements déclarés, Ovintiv représentait environ 432 $ CA et Hut 8, environ 201 $ CA.</p>
<p>S&amp;P Dow Jones Indices a annoncé les changements le 4 décembre. Ils sont entrés en vigueur avant l’ouverture des marchés le lundi 21 décembre. XIC suit la version plafonnée de l’indice composé. Elle regroupe les mêmes titres et applique un plafond de 10 % lors de l’établissement des pondérations plafonnées.</p>
<p>Selon Reuters, l’indice composé reculait de 0,04 % à 34 765,94 points lundi à 10 h 26, heure de Toronto. Ce niveau mesure le mouvement des cours en début de séance. Les relevés de positions montrent à quels titres les investisseurs de XIC étaient exposés à l’ouverture.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #D0D0D0;padding:10px 14px;display:flex;align-items:baseline;gap:10px 16px;flex-wrap:wrap;"><span style="font-size:13px;font-weight:700;color:#4A5568;">Le poids des deux groupes de titres dans XIC</span><span style="font-size:20px;font-weight:700;color:#4A5568;">633 $</span><span style="font-size:13px;color:#1A3560;">Deux titres ajoutés, selon le relevé de vendredi</span><span style="font-size:11px;color:#56585B;margin-left:auto;">Par tranche de 100 000 $ CA de placements déclarés</span></div>
<div style="padding:10px 10px 4px;"><script>
(function () {
  const _cs = document.currentScript;
  const ns = "http://www.w3.org/2000/svg";
  const svg = document.createElementNS(ns, "svg");
  svg.setAttribute("viewBox", "0 0 680 300");
  svg.setAttribute("width", "100%");
  svg.setAttribute("role", "img");
  svg.setAttribute("aria-label", "Dans XIC, les six titres retirés représentaient 88 dollars canadiens par tranche de 100 000 le 17 décembre. Les deux titres ajoutés en représentaient 633 le 18 décembre, soit 432 pour Ovintiv et 201 pour Hut 8.");
  svg.setAttribute("font-family", "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif");

  const ink = "#4A5568";
  const muted = "#56585B";
  const navy = "#1A3560";
  const green = "#397955";
  const red = "#8A3030";
  const x = value => 40 + (value / 700) * 587;

  function el(tag, attrs, txt) {
    const element = document.createElementNS(ns, tag);
    for (const [key, value] of Object.entries(attrs)) element.setAttribute(key, value);
    if (txt !== undefined) element.textContent = txt;
    svg.appendChild(element);
  }

  function text(x, y, label, attrs = {}) {
    el("text", {x, y, fill: ink, "font-size": 22, ...attrs}, label);
  }

  function line(x1, y1, x2, y2, stroke, width) {
    el("line", {x1, y1, x2, y2, stroke, "stroke-width": width});
  }

  function pill(value, y, label) {
    const width = Math.max(48, label.length * 8 + 14);
    const left = Math.max(7, Math.min(673 - width, x(value) - width / 2));
    el("rect", {x: left, y, width, height: 16, rx: 3, fill: "#e8a825"});
    text(left + width / 2, y + 12, label, {"font-size": 13, "font-weight": 700, "text-anchor": "middle", fill: "#111111"});
  }

  el("rect", {x: 0, y: 0, width: 680, height: 300, fill: "#FFFFFF"});
  el("rect", {x: x(0), y: 76, width: x(87.97) - x(0), height: 21, fill: "#FCF5F4"});
  el("rect", {x: x(0), y: 190, width: x(632.80) - x(0), height: 21, fill: "#F0F6F0"});
  for (const tick of [0, 200, 400, 600]) {
    line(x(tick), 65, x(tick), 232, "#D0D0D0", tick === 0 ? 1 : 0.65);
    text(x(tick), 262, tick + " $", {"text-anchor": tick === 0 ? "start" : "middle", "font-size": 18, fill: muted});
  }
  text(x(0), 48, "17 déc.   Six titres retirés", {"font-weight": 700});
  text(x(0), 162, "18 déc.   Deux titres ajoutés", {"font-weight": 700});
  line(x(0), 88, x(87.97), 88, red, 1.8);
  el("circle", {cx: x(87.97), cy: 88, r: 5, fill: red});
  text(x(87.97) + 14, 95, "88 $", {fill: red, "font-weight": 700});
  line(x(0), 202, x(431.54), 202, navy, 1.8);
  line(x(431.54), 202, x(632.80), 202, green, 1.8);
  for (const [value, fill] of [[431.54, navy], [632.80, green]]) {
    el("circle", {cx: x(value), cy: 202, r: 5, fill});
  }
  text((x(0) + x(431.54))/2, 226, "Ovintiv  432 $", {"text-anchor": "middle", "font-size": 19, fill: navy});
  text((x(431.54) + x(632.80))/2, 226, "Hut 8  201 $", {"text-anchor": "middle", "font-size": 19, fill: green});
  pill(632.80, 177, "633 $");
  _cs.parentNode.appendChild(svg);
})();
</script></div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source : calculs de HDQ à partir des relevés de XIC publiés par BlackRock pour les 17 et 18 décembre. | hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:4px;">Chaque groupe est évalué à la date indiquée. Les montants correspondent à la part de ces titres dans la valeur déclarée du portefeuille.</p>
<h2>Six positions retirées, deux ajoutées</h2>
<p>Les relevés des 16 et 17 décembre comprennent les six titres retirés. Les deux titres ajoutés en sont absents. Celui du 18 décembre indique que le fonds détenait 1,96 million d’actions d’Ovintiv et environ 797 000 actions de Hut 8. Les six titres retirés n’y figurent plus. Les variations de cours à elles seules ne peuvent expliquer ce changement dans les quantités déclarées. Les relevés établissent la date des positions. L’heure et le prix d’exécution des opérations demeurent inconnus.</p>
<p>Les six positions retirées totalisaient 31,8 millions de dollars canadiens jeudi. Trois titres du secteur des matériaux, Avino Silver &amp; Gold Mines, Americas Gold and Silver et Lithium Americas, représentaient environ 46 $ CA sur les 88 $ CA par tranche de 100 000 $ CA. Allied Properties REIT, Superior Plus et Tributary Exploration formaient le reste.</p>
<h2>Quelle part de la hausse du poids de l’énergie vient des deux titres concernés?</h2>
<p>Ovintiv a ajouté environ 432 $ CA d’exposition à l’énergie par tranche de 100 000 $ CA. La position retirée de Tributary Exploration en représentait environ 5 $ CA. L’écart calculé à partir des pondérations non arrondies s’élève à 426 $ CA. Dans l’ensemble des positions déclarées, le poids de l’énergie est passé de 15,94 % jeudi à 16,53 % vendredi, soit un écart d’environ 588 $ CA par tranche de 100 000 $ CA. Les deux sociétés expliquent environ 72 % de cet écart de pondération. Le solde de 162 $ CA correspond à la variation nette du poids des autres titres énergétiques, qui peut changer avec les cours et la valeur totale du portefeuille.</p>
<p>Ensemble, les deux titres ajoutés représentaient 545 $ CA de plus par tranche de 100 000 $ CA que les six titres retirés. La comparaison mesure l’exposition directe à ces huit titres à deux dates. Pour estimer la rotation totale du portefeuille ou les coûts de transaction, il faudrait les relevés d’opérations.</p>
<p>HDQ a divisé la valeur marchande déclarée en dollars canadiens de chaque position par la somme des valeurs marchandes du relevé de la journée. Les montants sont arrondis après calcul. Le relevé du vendredi 18 décembre était le plus récent relevé daté de BlackRock à l’heure de clôture de la recherche, lundi à 11 h 56, heure de Toronto.</p>
<h2>Sources</h2><ul><li><a href="https://www.newswire.ca/news-releases/s-amp-p-dow-jones-indices-announces-changes-to-the-s-amp-p-tsx-composite-index-826643460.html" target="_blank" rel="noopener noreferrer">S&amp;P Dow Jones Indices, révision du 4 décembre et date d’entrée en vigueur</a></li><li><a href="https://www.spglobal.com/spdji/en/indices/equity/sp-tsx-capped-composite/" target="_blank" rel="noopener noreferrer">S&amp;P Dow Jones Indices, description de l’indice composé plafonné S&amp;P/TSX</a></li><li><a href="https://www.spglobal.com/spdji/en/documents/methodologies/methodology-sp-tsx-canadian-indices.pdf" target="_blank" rel="noopener noreferrer">S&amp;P Dow Jones Indices, méthodologie des indices canadiens, entretien des indices</a></li><li><a href="https://www.blackrock.com/ca/investors/en/literature/etf-summary/xic-facts-en-ca.pdf" target="_blank" rel="noopener noreferrer">BlackRock, aperçu du FNB XIC, 19 juin 2026</a></li><li><a href="https://www.blackrock.com/ca/investors/en/products/239837/ishares-sptsx-capped-composite-index-etf/1464253357814.ajax?dataType=fund&amp;fileName=XIC_holdings&amp;fileType=csv&amp;asOfDate=20261216" target="_blank" rel="noopener noreferrer">BlackRock, portefeuille complet de XIC au 16 décembre 2026</a></li><li><a href="https://www.blackrock.com/ca/investors/en/products/239837/ishares-sptsx-capped-composite-index-etf/1464253357814.ajax?dataType=fund&amp;fileName=XIC_holdings&amp;fileType=csv&amp;asOfDate=20261217" target="_blank" rel="noopener noreferrer">BlackRock, portefeuille complet de XIC au 17 décembre 2026</a></li><li><a href="https://www.blackrock.com/ca/investors/en/products/239837/ishares-sptsx-capped-composite-index-etf/1464253357814.ajax?dataType=fund&amp;fileName=XIC_holdings&amp;fileType=csv&amp;asOfDate=20261218" target="_blank" rel="noopener noreferrer">BlackRock, portefeuille complet de XIC au 18 décembre 2026</a></li><li><a href="https://www.reuters.com/markets/europe/tsx-futures-inch-up-strength-base-metals-2026-12-21/" target="_blank" rel="noopener noreferrer">Reuters, niveau de l’indice à 10 h 26, heure de Toronto, le 21 décembre</a></li></ul>',
  '<h3>Votre avantage-conseil</h3><p>Pour un client qui détient 25 000 $ CA dans XIC, les pondérations de vendredi indiquent une exposition directe d’environ 158 $ CA à Ovintiv et à Hut 8 au total. Avant de chiffrer le chevauchement, vérifiez la présence de ces titres dans les positions détenues directement et dans les autres fonds. Les fonds d’actions canadiennes peuvent suivre des indices différents.</p>',
  '',
  '[{"value": "633 $ CA", "label": "Deux nouveaux titres par tranche de 100 000 $ CA dans XIC vendredi"}, {"value": "432 $ CA", "label": "Exposition à Ovintiv vendredi par tranche de 100 000 $ CA"}, {"value": "201 $ CA", "label": "Exposition à Hut 8 vendredi par tranche de 100 000 $ CA"}, {"value": "88 $ CA", "label": "Six titres retirés par tranche de 100 000 $ CA dans XIC jeudi"}]',
  'market-2026122171021.jpg',
  'Cette porte tournante illustre le renouvellement des titres dans un fonds indiciel canadien dont les investisseurs conservent les mêmes parts.',
  3,
  '2026-12-21T11:56:17',
  'TSX,FNB,rééquilibrage indiciel,XIC,Ovintiv,Hut 8',
  1,
  'S&P Dow Jones Indices, révision du 4 décembre et date d’entrée en vigueur | https://www.newswire.ca/news-releases/s-amp-p-dow-jones-indices-announces-changes-to-the-s-amp-p-tsx-composite-index-826643460.html
S&P Dow Jones Indices, description de l’indice composé plafonné S&P/TSX | https://www.spglobal.com/spdji/en/indices/equity/sp-tsx-capped-composite/
S&P Dow Jones Indices, méthodologie des indices canadiens, entretien des indices | https://www.spglobal.com/spdji/en/documents/methodologies/methodology-sp-tsx-canadian-indices.pdf
BlackRock, aperçu du FNB XIC, 19 juin 2026 | https://www.blackrock.com/ca/investors/en/literature/etf-summary/xic-facts-en-ca.pdf
BlackRock, portefeuille complet de XIC au 16 décembre 2026 | https://www.blackrock.com/ca/investors/en/products/239837/ishares-sptsx-capped-composite-index-etf/1464253357814.ajax?dataType=fund&fileName=XIC_holdings&fileType=csv&asOfDate=20261216
BlackRock, portefeuille complet de XIC au 17 décembre 2026 | https://www.blackrock.com/ca/investors/en/products/239837/ishares-sptsx-capped-composite-index-etf/1464253357814.ajax?dataType=fund&fileName=XIC_holdings&fileType=csv&asOfDate=20261217
BlackRock, portefeuille complet de XIC au 18 décembre 2026 | https://www.blackrock.com/ca/investors/en/products/239837/ishares-sptsx-capped-composite-index-etf/1464253357814.ajax?dataType=fund&fileName=XIC_holdings&fileType=csv&asOfDate=20261218
Reuters, niveau de l’indice à 10 h 26, heure de Toronto, le 21 décembre | https://www.reuters.com/markets/europe/tsx-futures-inch-up-strength-base-metals-2026-12-21/',
  '2026/12/21/c7102-a1-tsx-rebalance-xic-friday-holdings'
);
