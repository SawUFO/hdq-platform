-- hdq-cycle: 1
-- kind: thread
-- cycle_id: 2026-12-14-01
-- slot: 1630
-- date: 2026-12-14
-- language: fr
-- articles: 1

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/14/c01-a1-hdq-fil-14-decembre-2026',
  'thread',
  'thread',
  'Après un transfert de 20 % vers un fonds de financières, deux banques pèsent 17,46 %',
  'La Banque Royale et la TD pesaient déjà 12,54 % dans le fonds d’actions canadiennes. Les cours de clôture de lundi montrent l’effet de l’ajout d’un fonds spécialisé.',
  '<p>En transférant un cinquième d’une poche d’actions canadiennes du FNB iShares XIC au FNB iShares XFN, le poids combiné de la Banque Royale et de la TD passe de 12,54 % à 17,46 %, selon les positions publiées pour vendredi. Lundi, ces deux titres à eux seuls auraient retranché 91 $ de plus à une poche de 100 000 $. Pour mesurer l’exposition, il faut additionner les positions dans chaque banque détenues par les deux fonds.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>La Banque Royale a clôturé lundi à 257,42 $, en baisse de 1,88 %, et la TD à 153,28 $, en baisse de 1,82 %. L’<a href="https://money.tmx.com/en/canadian-markets">indice composé S&amp;P/TSX a clôturé à 34 393,97</a>, en recul de 318,00 points, ou de 0,92 %. Son indice plafonné des financières a perdu 1,68 %. Cet écart permet de chiffrer les conséquences d’un choix courant de placement. Quel poids la Banque Royale et la TD représentent-elles quand un client détient à la fois un fonds canadien à large assise et un fonds de financières?</p>
<h2>La vente réduit aussi une partie de l’exposition aux banques</h2>
<p>Au 11 décembre, BlackRock indiquait des pondérations de 7,35 % pour la Banque Royale et de 5,19 % pour la TD dans son <a href="https://www.blackrock.com/ca/investors/en/products/239837/ishares-sptsx-capped-composite-index-etf">FNB iShares Core indiciel composé plafonné S&amp;P/TSX (XIC)</a>. Ces mêmes titres pesaient respectivement 21,76 % et 15,36 % dans son <a href="https://www.blackrock.com/ca/investors/en/products/239840/ishares-sptsx-capped-financials-index-etf">FNB iShares indiciel plafonné S&amp;P/TSX des financières (XFN)</a>. Dans une poche d’actions canadiennes de 100 000 $, transférer 20 000 $ du XIC au XFN retranche 2 508 $ de l’exposition combinée à la Banque Royale et à la TD lors de la vente, puis y ajoute 7 424 $ lors de l’achat. La hausse nette est de 4 916 $. Le poids de la Banque Royale atteint 10,23 % et celui de la TD, 7,22 %. Leur poids combiné s’élève à 17,46 % à partir des valeurs avant arrondissement.</p>
<div class="hdq-chart">
<div style="width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;background:#fff;border:1px solid #ececec;box-sizing:border-box;">
<div style="background:#f5f5f5;padding:12px 14px;line-height:1.4;">
<span style="font-size:13px;font-weight:700;color:#111111;">Deux titres bancaires après un changement de répartition</span><br>
<span style="font-size:20px;font-weight:700;color:#1a3560;">17,46 %</span>
<span style="font-size:13px;color:#4a5568;">+4,92 points de pourcentage</span><br>
<span style="font-size:11px;color:#56585b;">Part de la poche d’actions canadiennes</span>
</div>
<div>
<script>
(function() {
  const _cs = document.currentScript;
  const NS = "http://www.w3.org/2000/svg";
  const svg = document.createElementNS(NS, "svg");
  svg.setAttribute("viewBox", "0 0 680 300");
  svg.setAttribute("width", "100%");
  svg.setAttribute("role", "img");
  svg.setAttribute("aria-label", "Deux titres bancaires après un changement de répartition");
  svg.setAttribute("font-family", "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif");
  svg.style.display = "block";

  function el(tag, attrs, txt) {
    const node = document.createElementNS(NS, tag);
    Object.entries(attrs).forEach(([key, value]) => node.setAttribute(key, value));
    if (txt !== undefined) node.textContent = txt;
    svg.appendChild(node);
    return node;
  }

  const rows = [["XIC seulement", 7.35, 5.19], ["80 % XIC / 20 % XFN", 10.232, 7.224]];
  const x = n => 55 + n * 28;
  const colors = ["#1a3560", "#8b99af"];
  for (const tick of [0, 5, 10, 15, 20]) {
    el("line", {x1:x(tick), y1:55, x2:x(tick), y2:231, stroke:"#ececec", "stroke-width":1});
    el("text", {x:x(tick), y:256, "text-anchor":"middle", "font-size":22, fill:"#56585b"}, tick + " %");
  }
  rows.forEach(([name, ry, td], i) => {
    const y = 80 + i * 84;
    el("text", {x:x(0), y:y-11, "font-size":24, "font-weight":600, fill:"#111111"}, name);
    el("rect", {x:x(0), y, width:ry*28, height:25, fill:colors[0]});
    el("rect", {x:x(ry), y, width:td*28, height:25, fill:colors[1]});
    if (i === 0) {
      el("text", {x:x(ry+td)+10, y:y+19, "font-size":22, fill:"#1a3560"}, "12,54 %");
    } else {
      const end = x(ry+td);
      const pillH = 16;
      el("rect", {x:end+8, y:y+4, width:66, height:pillH, rx:3, fill:"#e8a825"});
      el("text", {x:end+41, y:y+16, "text-anchor":"middle", "font-size":15, "font-weight":700, fill:"#111111"}, "17,46 %");
    }
  });
  colors.forEach((fill, i) => {
    const x0 = 55 + i * 105;
    el("rect", {x:x0, y:276, width:16, height:13, fill});
    el("text", {x:x0+22, y:289, "font-size":21, fill:"#4a5568"}, ["RY", "TD"][i]);
  });
  _cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Positions de BlackRock au 11 décembre 2026 et calculs de HDQ &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;margin-top:6px;">Pondérations de la Banque Royale (RY) et de la TD. Les totaux reposent sur la combinaison non arrondie des poids publiés.</p>
<h2>L’effet des deux positions bancaires à la clôture</h2>
<p>HDQ a appliqué aux positions de chaque portefeuille les variations par rapport aux cours de clôture de vendredi, soit 262,36 $ pour la Banque Royale et 156,12 $ pour la TD. Les deux titres ont retranché environ 233 $ à la valeur de la poche entièrement investie dans le XIC, contre environ 324 $ dans la répartition 80/20. L’écart de 91 $ tient uniquement à la variation du cours de ces deux titres. Le calcul repose sur les pondérations publiées et sur les variations de cours avant arrondissement.</p>
<p>Les autres positions peuvent changer le résultat relatif. Le <a href="https://money.tmx.com/en/canadian-markets">même sommaire de marché de TMX</a> montrait une hausse de 0,54 % de l’indice plafonné de l’énergie malgré le recul de l’indice composé. Vendre un cinquième du fonds diversifié réduit aussi l’exposition aux titres hors du secteur financier. Un transfert de 10 % porterait le poids combiné des deux banques à 15,00 % et alourdirait d’environ 46 $ leur incidence négative lundi. Le calcul isole ces deux titres et exclut les autres positions, les distributions, les frais, les coûts de transaction et l’impôt. Il repose sur les variations de cours en dollars canadiens et ne mesure ni le rendement des FNB ni lequel des deux portefeuilles a obtenu le meilleur résultat.</p>',
  '<p>Avant de modifier la répartition des actions canadiennes, calculez le poids de chaque émetteur en additionnant les positions des fonds diversifiés, des fonds sectoriels et des placements directs. Comparez ce poids à la politique de placement du client et consignez la provenance des fonds destinés à l’achat. Dans cet exemple, la Banque Royale franchit le seuil de surveillance d’un portefeuille qui fixe ce seuil à 10 % par émetteur.</p>',
  '',
  '[{"value": "12,54 %", "label": "Banque Royale et TD dans le XIC"}, {"value": "17,46 %", "label": "Poids combiné après un transfert de 20 % vers le XFN"}, {"value": "−91 $", "label": "Effet supplémentaire des deux cours en une séance, par tranche de 100 000 $"}, {"value": "−0,92 %", "label": "Variation de l’indice composé S&P/TSX à la clôture"}]',
  'thread-185.jpg',
  'Deux feuilles superposées illustrent comment un fonds sectoriel peut accroître le poids de titres bancaires déjà présents dans un fonds diversifié.',
  3,
  '2026-12-14T16:39:57',
  'country:canada,theme:portfolio-concentration,theme:canadian-banks',
  0,
  'Fin de la recherche le 14 décembre 2026 à 16 h 34 min 28 s, heure de Toronto. BlackRock, positions des FNB XIC et XFN au 11 décembre 2026, lignes Banque Royale et TD (https://www.blackrock.com/ca/investors/en/products/239837/ishares-sptsx-capped-composite-index-etf; https://www.blackrock.com/ca/investors/en/products/239840/ishares-sptsx-capped-financials-index-etf). TMX Argent, sommaire des marchés canadiens du 14 décembre mis à jour à 16 h 24 HE, données de clôture et de clôture précédente (https://money.tmx.com/en/canadian-markets). Bourse de Montréal, sommaire mis à jour à 16 h 05 HE, indice composé S&P/TSX (https://www.m-x.ca/en).',
  '2026/12/14/c01-a1-hdq-thread-dec-14-2026'
);
