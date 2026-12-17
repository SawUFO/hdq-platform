-- hdq-cycle: 1
-- kind: article
-- cycle_id: 2026-12-17-7101
-- slot: 0700
-- date: 2026-12-17
-- language: fr
-- articles: 3

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/17/c7101-a1-droits-metaux-aluminium-chargeuse',
  'geo',
  'article',
  'Droits américains sur les métaux : 50 000 $ US sur un envoi, 15 000 $ US sur l’autre',
  'Deux marchandises de même valeur peuvent entraîner des droits très différents. Un accord pourrait changer le taux, la valeur imposable ou le volume admissible à un allègement.',
  '<p>Sur deux envois de 100 000 $ US, les règles américaines de la section 232 donnent lieu à des droits de 50 000 $ US sur l’aluminium canadien sous forme brute et de 15 000 $ US sur une chargeuse admissible dont 40 % de la valeur provient de pièces américaines documentées. Pour une entreprise canadienne qui absorbe une partie de ces droits, la forme de l’allègement peut compter autant que le taux annoncé.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Le Canada et les États-Unis prévoient reprendre leurs discussions commerciales après avoir abordé la possibilité d’un allègement des droits sur l’acier, l’aluminium et les automobiles. Le premier ministre Mark Carney a déclaré mercredi qu’aucun accord n’avait encore été conclu, selon Reuters.</p>
<p>Les douanes américaines appliquent généralement des droits de 50 % en vertu de la section 232 à la pleine valeur en douane de l’aluminium canadien sous forme brute visé par la position 7601. Une chargeuse frontale sur roues admissible (8429.51.10) peut être assujettie à un taux de 25 % sur une partie de sa valeur. Selon les codes 9903.82.20 et 9903.82.21, l’importateur peut exclure la valeur documentée des pièces produites aux États-Unis, jusqu’à concurrence de 40 % de la valeur déclarée. La chargeuse doit être admissible au traitement préférentiel de l’Accord Canada–États-Unis–Mexique (ACEUM). L’achat auprès d’un distributeur américain ne suffit pas à prouver le lieu de production.</p>
<p>Sur une valeur déclarée de 100 000 $ US, les droits sur l’aluminium atteignent 50 000 $ US. Pour la chargeuse, la facture s’élève à 15 000 $ US avec 40 000 $ US de pièces américaines documentées et à 20 000 $ US avec 20 % de pièces américaines. Même avec 50 % de pièces américaines, la facture reste à 15 000 $ US en raison du plafond. Au même taux de 25 %, une chargeuse visée sans exclusion documentée entraîne 25 000 $ US de droits, soit 10 000 $ US de plus avant même un nouvel accord. Ces exemples couvrent les droits de la section 232. D’autres droits peuvent s’ajouter.</p>
<h2>Trois formes d’allègement</h2>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #D0D0D0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">Un même allègement donne deux résultats</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">50 000 $ US</span>
<span style="font-size:13px;color:#1A3560;">Droits actuels sur l’aluminium</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Droits de la section 232 ($ US)</span>
</div>
<div style="padding:10px 10px 4px;"><script>
(function () {
const _cs = document.currentScript;
const spec = {"height": 340, "rows": [["Règles actuelles", 50000, 15000], ["Taux réduit de 10 pts", 40000, 9000], ["Assiette : −20 k$ US", 40000, 10000], ["Quart en franchise", 37500, 11250]], "alt": "En dollars américains, les droits actuels sont de 50 000 sur l’aluminium et de 15 000 sur la chargeuse. Selon le scénario de taux, de valeur imposable ou de franchise, les économies atteignent 10 000, 10 000 ou 12 500 sur l’aluminium et 6 000, 5 000 ou 3 750 sur la chargeuse."};
const ns = "http://www.w3.org/2000/svg";
const navy = "#1A3560", dark = "#4A5568", grey = "#56585B", grid = "#D0D0D0";
const red = "#8A3030", green = "#397955";
const svg = document.createElementNS(ns,"svg");
svg.setAttribute("viewBox","0 0 680 340");
svg.setAttribute("width","100%");
svg.setAttribute("role","img");
svg.setAttribute("aria-label",spec.alt);
svg.setAttribute("font-family","-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif");
function el(tag, attrs, txt) {
  const node = document.createElementNS(ns,tag);
  for (const [key,value] of Object.entries(attrs)) node.setAttribute(key,value);
  if (txt !== undefined) node.textContent = txt;
  svg.appendChild(node);
}
function label(x,y,content,{size=19,fill=dark,anchor="start",weight=400}={}) {
  el("text",{x,y,"font-size":size,fill,"text-anchor":anchor,"font-weight":weight},content);
}
function rect(x,y,width,height,fill,rx=0) { el("rect",{x,y,width,height,fill,rx}); }
function line(x1,y1,x2,y2,stroke=grid,width=0.8) { el("line",{x1,y1,x2,y2,stroke,"stroke-width":width}); }
function dot(cx,cy,fill,r=5) { el("circle",{cx,cy,fill,r}); }
function pill(x,y,content) {
  const width = Math.max(42,content.length * 8 + 15);
  const left = Math.max(12,Math.min(668-width,x-width/2));
  el("rect", {x:left, y, width, height:16, fill:"#E8A825", rx:3});
  label(left+width/2,y+12,content,{size:13,fill:"#111111",anchor:"middle",weight:700});
}
rect(0,0,680,spec.height,"#FFFFFF");

const x = value => 224 + value/125;
function short(value) { return (value/1000).toLocaleString("fr-CA")+" k"; }
rect(8,46,650,53,"#FCF5F4",3);
for (const tick of [0,10000,20000,30000,40000,50000]) {
  line(x(tick),45,x(tick),278);
  label(x(tick),310,short(tick),{anchor:"middle",size:17,fill:grey});
}
rect(226,13,14,12,red,1);
label(248,25,"Aluminium brut",{size:18});
rect(467,13,14,12,navy,1);
label(489,25,"Chargeuse admissible",{size:18});
spec.rows.forEach(([title,aluminum,loader],i) => {
  const y = 67 + 59*i;
  label(10,y+12,title,{size:18,weight:i === 0 ? 700 : 400});
  rect(x(0),y-13,x(aluminum)-x(0),12,red,2);
  rect(x(0),y+3,x(loader)-x(0),12,navy,2);
  if (i === 0) {
    pill(x(aluminum)-14,y-30,short(aluminum));
  } else {
    label(x(aluminum)+7,y-2,short(aluminum),{size:16});
  }
  label(x(loader)+7,y+15,short(loader),{size:16,fill:navy});
});

_cs.parentNode.appendChild(svg);
})();
</script></div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Sources : Douanes américaines, CSMS 68253075 et 68855869. Calculs HDQ. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:6px;">Chaque envoi vaut 100 000 $ US. Les pièces américaines documentées représentent 40 % de la valeur de la chargeuse. Les trois scénarios sont indépendants.</p>
<p>Une baisse du taux de 10 points ferait économiser 10 000 $ US sur l’aluminium et 6 000 $ US sur la chargeuse, selon les valeurs imposables actuelles. Une réduction de 20 000 $ US de chaque valeur imposable procurerait des économies de 10 000 $ US et de 5 000 $ US, respectivement. Pour la chargeuse, il faudrait élargir l’admissibilité au-delà de l’exclusion actuelle. Une franchise sur le quart de la valeur d’envois autrement identiques ferait économiser 12 500 $ US et 3 750 $ US, respectivement. Ce dernier scénario illustre une moyenne entre envois et suppose une allocation propre à chaque produit. Un contingent réel peut varier selon le produit, l’importateur et l’ordre de déclaration, puis s’épuiser.</p>
<h2>Qui bénéficie de l’économie?</h2>
<p>L’importateur officiel déclare et acquitte les droits. Le contrat de vente et les conditions de livraison déterminent qui en assume le coût. Un client américain qui importe à un prix fixe avant droits et absorbe les droits profite directement de la baisse à la frontière. Un vendeur canadien qui paie les droits selon un prix livré peut en bénéficier tant que le prix de vente tient. Une surcharge indexée sur les droits peut transmettre l’économie à l’acheteur. La part réellement conservée par l’exportateur dépend du contrat.</p>
<p>Selon Statistique Canada, la demande américaine a soutenu environ 5,6 milliards de dollars canadiens de valeur ajoutée dans la production et la transformation canadiennes d’alumine et d’aluminium en 2024. Le texte qui mettrait en œuvre un accord déterminerait les envois admissibles, selon les codes de produits, les preuves exigées, la répartition des contingents et la date d’entrée. Les contrats détermineraient qui en bénéficie.</p>
<h2>Sources</h2>
<ul><li><a href="https://www.reuters.com/markets/us/carney-says-canada-us-will-have-talks-trade-deal-coming-days-2026-12-16/" target="_blank" rel="noopener noreferrer">Reuters, 16 décembre 2026</a></li><li><a href="https://content.govdelivery.com/accounts/USDHSCBP/bulletins/4117593" target="_blank" rel="noopener noreferrer">Service des douanes et de la protection des frontières des États-Unis, CSMS 68253075, 3 avril 2026</a></li><li><a href="https://www.govinfo.gov/content/pkg/FR-2026-04-09/pdf/2026-06960.pdf#page=17" target="_blank" rel="noopener noreferrer">Proclamation 11021, annexe I, position 7601, 91 FR 18217</a></li><li><a href="https://content.govdelivery.com/accounts/USDHSCBP/bulletins/41aa83d" target="_blank" rel="noopener noreferrer">Service des douanes et de la protection des frontières des États-Unis, CSMS 68855869, 5 juin 2026</a></li><li><a href="https://www.whitehouse.gov/presidential-actions/2026/06/further-adjusting-the-tariff-regimes-for-imports-of-aluminum-steel-and-copper-into-the-united-states/" target="_blank" rel="noopener noreferrer">Maison-Blanche, proclamation 11032, alinéa 2(d) et annexe I-C, 1er juin 2026</a></li><li><a href="https://www.whitehouse.gov/wp-content/uploads/2026/06/Annex-I-C.pdf" target="_blank" rel="noopener noreferrer">Maison-Blanche, proclamation 11032, annexe I-C, position 8429.51.10</a></li><li><a href="https://www150.statcan.gc.ca/n1/pub/13-605-x/2026001/article/00001-eng.htm" target="_blank" rel="noopener noreferrer">Statistique Canada, exportations manufacturières canadiennes et demande américaine, mai 2026</a></li></ul>',
  '<p>Pour évaluer l’exposition d’un exportateur, rapprochez une déclaration représentative de la facture et des justificatifs sur les pièces. Vérifiez qui assume les droits et qui conserve une économie selon le contrat de vente. Dans l’exemple de la chargeuse, documenter toute l’exclusion vaut jusqu’à 10 000 $ US.</p>',
  '',
  '[{"value": "50 000 $ US", "label": "Droits sur l’aluminium sous forme brute dans l’exemple"}, {"value": "15 000 $ US", "label": "Droits sur la chargeuse admissible dans l’exemple"}, {"value": "40 %", "label": "Part maximale de contenu américain exclue pour la chargeuse"}]',
  'geo-2026121771011.jpg',
  'Des lingots d’aluminium et une pièce d’équipement en acier illustrent deux catégories de produits qui peuvent être traitées différemment par les douanes américaines.',
  4,
  '2026-12-17T08:01:10',
  'Canada,droits de douane,aluminium,acier,ACEUM,douanes',
  1,
  'Reuters, 16 décembre 2026 | https://www.reuters.com/markets/us/carney-says-canada-us-will-have-talks-trade-deal-coming-days-2026-12-16/
Service des douanes et de la protection des frontières des États-Unis, CSMS 68253075, 3 avril 2026 | https://content.govdelivery.com/accounts/USDHSCBP/bulletins/4117593
Proclamation 11021, annexe I, position 7601, 91 FR 18217 | https://www.govinfo.gov/content/pkg/FR-2026-04-09/pdf/2026-06960.pdf#page=17
Service des douanes et de la protection des frontières des États-Unis, CSMS 68855869, 5 juin 2026 | https://content.govdelivery.com/accounts/USDHSCBP/bulletins/41aa83d
Maison-Blanche, proclamation 11032, alinéa 2(d) et annexe I-C, 1er juin 2026 | https://www.whitehouse.gov/presidential-actions/2026/06/further-adjusting-the-tariff-regimes-for-imports-of-aluminum-steel-and-copper-into-the-united-states/
Maison-Blanche, proclamation 11032, annexe I-C, position 8429.51.10 | https://www.whitehouse.gov/wp-content/uploads/2026/06/Annex-I-C.pdf
Statistique Canada, exportations manufacturières canadiennes et demande américaine, mai 2026 | https://www150.statcan.gc.ca/n1/pub/13-605-x/2026001/article/00001-eng.htm',
  '2026/12/17/c7101-a1-metals-tariffs-aluminum-loader-duty'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/17/c7101-a2-calgary-inoccupation-logements-locatifs-neufs',
  'economy',
  'article',
  'À Calgary, 10,2 % des logements locatifs construits depuis cinq ans étaient vacants',
  'Le taux était de 6,6 % dans la région métropolitaine. Après une année record de construction, l’écart compte lorsqu’un locataire ou un propriétaire évalue la concurrence dans son quartier.',
  '<p>Le nombre de résidents non permanents au Canada a diminué de 67 183 au troisième trimestre. À Calgary, le taux d’inoccupation des appartements construits pour la location s’établissait à 6,6 %, mais atteignait 10,2 % dans les immeubles achevés au cours des cinq dernières années. La concurrence entre immeubles comparables aide à comprendre cet écart.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Au troisième trimestre, Statistique Canada a recensé un nombre record de 206 060 sorties de la population des résidents non permanents et 138 877 entrées, pour une baisse nette de 67 183. Les estimations provisoires font aussi état de 127 889 nouveaux résidents permanents et d’une hausse de 61 529 habitants au total. Un locataire qui obtient la résidence permanente peut changer de catégorie sans déménager. Par conséquent, le nombre de sorties combine des changements de statut et des départs et ne mesure pas le nombre de logements libérés.</p>
<p>La population de résidents non permanents a reculé de 3,4 % en Ontario, de 3,0 % en Colombie-Britannique et de 2,5 % en Alberta. La Colombie-Britannique a gagné 6 025 résidents d’autres provinces en termes nets, contre 4 442 en Alberta. Ces estimations provinciales et les données locatives par région métropolitaine portent sur des territoires distincts. Elles ne permettent pas d’identifier qui a signé ou résilié un bail.</p>
<h2>Où la marge de négociation était plus grande</h2>
<p>La SCHL a mesuré un taux d’inoccupation de 3,6 % à Toronto et à Vancouver, contre 6,6 % à Calgary, dans les immeubles construits pour la location. Toronto se situait dans la fourchette d’équilibre estimée pour son marché. Vancouver et Calgary dépassaient chacune leur limite supérieure, celle de Calgary étant plus élevée. Des copropriétés supplémentaires ont aussi été offertes en location à Toronto et à Vancouver.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #D0D0D0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">La hausse est la plus forte dans les logements construits depuis 2015</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">8,9 %</span>
<span style="font-size:13px;color:#1A3560;">Construits depuis 2015</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Appartements construits pour la location</span>
</div>
<div style="padding:10px 10px 4px;"><script>
(function () {
const _cs = document.currentScript;
const spec = {"height": 340, "rows": [["Avant 1960", 3.6, 4.3], ["1960–1974", 4.8, 3.8], ["1975–1989", 3.6, 5], ["1990–2004", 2.3, 3.5], ["2005–2014", 3.9, 3.1], ["Depuis 2015", 6, 8.9]], "alt": "Taux d’inoccupation à Calgary en 2025 et 2026 selon l’année de construction : avant 1960, de 3,6 à 4,3 %; 1960–1974, de 4,8 à 3,8 %; 1975–1989, de 3,6 à 5,0 %; 1990–2004, de 2,3 à 3,5 %; 2005–2014, de 3,9 à 3,1 %; depuis 2015, de 6,0 à 8,9 %."};
const ns = "http://www.w3.org/2000/svg";
const navy = "#1A3560", dark = "#4A5568", grey = "#56585B", grid = "#D0D0D0";
const red = "#8A3030", green = "#397955";
const svg = document.createElementNS(ns,"svg");
svg.setAttribute("viewBox","0 0 680 340");
svg.setAttribute("width","100%");
svg.setAttribute("role","img");
svg.setAttribute("aria-label",spec.alt);
svg.setAttribute("font-family","-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif");
function el(tag, attrs, txt) {
  const node = document.createElementNS(ns,tag);
  for (const [key,value] of Object.entries(attrs)) node.setAttribute(key,value);
  if (txt !== undefined) node.textContent = txt;
  svg.appendChild(node);
}
function label(x,y,content,{size=19,fill=dark,anchor="start",weight=400}={}) {
  el("text",{x,y,"font-size":size,fill,"text-anchor":anchor,"font-weight":weight},content);
}
function rect(x,y,width,height,fill,rx=0) { el("rect",{x,y,width,height,fill,rx}); }
function line(x1,y1,x2,y2,stroke=grid,width=0.8) { el("line",{x1,y1,x2,y2,stroke,"stroke-width":width}); }
function dot(cx,cy,fill,r=5) { el("circle",{cx,cy,fill,r}); }
function pill(x,y,content) {
  const width = Math.max(42,content.length * 8 + 15);
  const left = Math.max(12,Math.min(668-width,x-width/2));
  el("rect", {x:left, y, width, height:16, fill:"#E8A825", rx:3});
  label(left+width/2,y+12,content,{size:13,fill:"#111111",anchor:"middle",weight:700});
}
rect(0,0,680,spec.height,"#FFFFFF");

const x = value => 189 + value*47;
const y = i => 72+38*i;
rect(8,y(5)-20,653,37,"#FCF5F4",3);
for (const tick of [0,2,4,6,8,10]) {
  line(x(tick),49,x(tick),294);
  label(x(tick),324,tick+" %",{anchor:"middle",size:17,fill:grey});
}
dot(195,21,navy);
label(209,26,"2025",{size:18});
dot(303,21,red);
label(317,26,"2026 · hausse",{size:18});
dot(535,21,green);
label(549,26,"Baisse",{size:18});
spec.rows.forEach(([title,earlier,later],i) => {
  const cy = y(i);
  const colour = later > earlier ? red : green;
  label(10,cy+6,title,{size:19,weight:i===5?700:400});
  line(x(earlier),cy,x(later),cy,colour,1.8);
  dot(x(earlier),cy,navy,5);
  dot(x(later),cy,colour,6);
  if (i===5) pill(x(later),cy-22,later.toFixed(1).replace(".",",")+" %");
});

_cs.parentNode.appendChild(svg);
})();
</script></div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source : SCHL, Rapport sur le marché locatif 2026, figure 1 pour Calgary. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:6px;">La catégorie récente comprend les immeubles achevés depuis 2015. Dans le groupe plus restreint des immeubles achevés au cours des cinq dernières années, le taux atteint 10,2 % en 2026.</p>
<p>À Calgary, le parc d’appartements construits pour la location a gagné 8 012 logements en un an, soit 12,8 %. Dans les immeubles achevés depuis 2015, le taux d’inoccupation est passé de 6,0 % à 8,9 %. Il atteignait 10,2 % pour les immeubles achevés au cours des cinq dernières années, soit 3,6 points au-dessus du taux métropolitain. Pour les immeubles construits de 2005 à 2014, le taux a reculé de 3,9 % à 3,1 %. La SCHL relève un recul au centre-ville malgré l’ajout de logements, des taux plus élevés dans les immeubles récents du nord-ouest et une location plus rapide à North Hill et à Chinook.</p>
<h2>Partir du logement qui change de locataire</h2>
<p>À Toronto, le loyer moyen d’un logement de deux chambres qui changeait de locataire a baissé de 101 $ CA pour atteindre 2 446 $ CA. À Vancouver, il a diminué de 9 $ CA pour s’établir à 2 687 $ CA. À Calgary, il a monté de 50 $ CA à 1 886 $ CA, alors que le loyer des logements de deux chambres a reculé de 1,6 % dans l’échantillon comparable de la SCHL. Les deux mesures portent sur des ensembles de logements différents. Les incitatifs peuvent aussi réduire le loyer effectivement payé.</p>
<p>Un mois gratuit sur un bail à 2 000 $ CA par mois réduit le loyer de la première année de 2 000 $ CA, soit environ 8,3 %, avant toute période d’inoccupation ou autre coût. Cet exemple prend son sens lorsqu’on le compare aux baux et aux offres d’immeubles voisins dans la même gamme de prix. L’enquête de la SCHL mesure les logements vacants sans isoler l’effet des migrations du troisième trimestre sur un immeuble précis.</p>
<h2>Sources</h2>
<ul><li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261216/dq261216a-eng.htm" target="_blank" rel="noopener noreferrer">Statistique Canada, estimations démographiques provisoires du troisième trimestre, 16 décembre 2026</a></li><li><a href="https://www150.statcan.gc.ca/t1/tbl1/en/tv.action?pid=1710004001" target="_blank" rel="noopener noreferrer">Statistique Canada, tableau 17-10-0040-01, définition des sorties de résidents non permanents</a></li><li><a href="https://www.cmhc-schl.gc.ca/professionals/housing-markets-data-and-research/market-reports/rental-market-reports-major-centres?ap=a1-p1" target="_blank" rel="noopener noreferrer">SCHL, Rapport sur le marché locatif 2026, 8 décembre 2026, figures nationales 1 et 2 et figure 1 pour Calgary</a></li></ul>',
  '<p>Pour un renouvellement de bail ou l’achat d’un logement locatif à Calgary, comparez les loyers effectifs de logements semblables dans le même quartier, incitatifs compris. Un mois gratuit à 2 000 $ CA par mois ramène le coût moyen de la première année à environ 1 833 $ CA par mois. Dans les projections de trésorerie, comptabilisez séparément les périodes d’inoccupation.</p>',
  '',
  '[{"value": "−67 183", "label": "Variation nette du nombre de résidents non permanents au Canada"}, {"value": "+4 442", "label": "Solde migratoire interprovincial de l’Alberta"}, {"value": "+8 012", "label": "Appartements ajoutés au parc locatif de Calgary selon la SCHL"}, {"value": "10,2 %", "label": "Taux d’inoccupation des immeubles achevés au cours des cinq dernières années à Calgary"}]',
  'economy-2026121771012.jpg',
  'Un appartement vide illustre le délai nécessaire pour louer des logements dans un immeuble récemment achevé.',
  4,
  '2026-12-17T07:59:10',
  'Canada,habitation,location,population,Calgary',
  1,
  'Statistique Canada, estimations démographiques provisoires du troisième trimestre, 16 décembre 2026 | https://www150.statcan.gc.ca/n1/daily-quotidien/261216/dq261216a-eng.htm
Statistique Canada, tableau 17-10-0040-01, définition des sorties de résidents non permanents | https://www150.statcan.gc.ca/t1/tbl1/en/tv.action?pid=1710004001
SCHL, Rapport sur le marché locatif 2026, 8 décembre 2026, figures nationales 1 et 2 et figure 1 pour Calgary | https://www.cmhc-schl.gc.ca/professionals/housing-markets-data-and-research/market-reports/rental-market-reports-major-centres?ap=a1-p1',
  '2026/12/17/c7101-a2-calgary-rental-vacancy-new-builds-population'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/17/c7101-a3-banque-angleterre-taux-salaires-fevrier',
  'market',
  'article',
  'La Banque d’Angleterre maintient son taux par 5 voix contre 4. Les salaires seront à suivre en février.',
  'Le gouverneur Andrew Bailey a relevé peu de signes que les coûts de l’énergie se répercutaient sur les autres prix et les salaires. La prochaine décision dépendra en partie de cette évolution.',
  '<p>La Banque d’Angleterre a maintenu son taux directeur à 4 % à une voix près. L’énergie explique directement près d’un point de l’écart de 1,6 point entre l’inflation de novembre et la cible. L’inflation des services est restée à 3,7 %. D’ici février, les accords salariaux et l’étendue des hausses de prix aideront à juger si une autre hausse de taux se justifie.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Jeudi, la Banque d’Angleterre a maintenu son taux directeur à 4 % par cinq voix contre quatre, après l’avoir relevé d’un quart de point par huit voix contre une en novembre. Le gouverneur Andrew Bailey a voté pour le maintien. Quatre membres du comité souhaitaient passer à 4,25 %. D’ici février, le comité cherchera à savoir si les hausses de coûts gagnent les prix d’autres produits et les accords salariaux.</p>
<p>L’inflation de novembre, à 3,6 %, était inférieure de 0,3 point à la prévision de novembre de la Banque. Le recul des prix de l’énergie explique environ la moitié de cet écart. L’énergie expliquait directement près d’un point du dépassement de 1,6 point par rapport à la cible. L’inflation des services s’est maintenue à 3,7 %, contre 3,4 % en août. Bailey a signalé la persistance de l’inflation des services et la vigueur de l’activité, mais peu de signes de propagation du choc énergétique aux salaires et aux autres prix.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #D0D0D0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">L’énergie explique la majeure partie du dépassement de la cible</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">≈ 1 pt</span>
<span style="font-size:13px;color:#1A3560;">Contribution directe de l’énergie</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Inflation sur un an</span>
</div>
<div style="padding:10px 10px 4px;"><script>
(function () {
const _cs = document.currentScript;
const spec = {"height": 300, "alt": "Inflation britannique de 3,6 % en novembre contre une cible de 2 %. Sur l’écart de 1,6 point, près d’un point est directement attribuable à l’énergie et environ 0,6 point aux autres facteurs. L’inflation des services est de 3,7 %."};
const ns = "http://www.w3.org/2000/svg";
const navy = "#1A3560", dark = "#4A5568", grey = "#56585B", grid = "#D0D0D0";
const red = "#8A3030", green = "#397955";
const svg = document.createElementNS(ns,"svg");
svg.setAttribute("viewBox","0 0 680 300");
svg.setAttribute("width","100%");
svg.setAttribute("role","img");
svg.setAttribute("aria-label",spec.alt);
svg.setAttribute("font-family","-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif");
function el(tag, attrs, txt) {
  const node = document.createElementNS(ns,tag);
  for (const [key,value] of Object.entries(attrs)) node.setAttribute(key,value);
  if (txt !== undefined) node.textContent = txt;
  svg.appendChild(node);
}
function label(x,y,content,{size=19,fill=dark,anchor="start",weight=400}={}) {
  el("text",{x,y,"font-size":size,fill,"text-anchor":anchor,"font-weight":weight},content);
}
function rect(x,y,width,height,fill,rx=0) { el("rect",{x,y,width,height,fill,rx}); }
function line(x1,y1,x2,y2,stroke=grid,width=0.8) { el("line",{x1,y1,x2,y2,stroke,"stroke-width":width}); }
function dot(cx,cy,fill,r=5) { el("circle",{cx,cy,fill,r}); }
function pill(x,y,content) {
  const width = Math.max(42,content.length * 8 + 15);
  const left = Math.max(12,Math.min(668-width,x-width/2));
  el("rect", {x:left, y, width, height:16, fill:"#E8A825", rx:3});
  label(left+width/2,y+12,content,{size:13,fill:"#111111",anchor:"middle",weight:700});
}
rect(0,0,680,spec.height,"#FFFFFF");

const x = value => 91 + value*134;
const highlight = "#FCF5F4";
rect(8,44,652,143,highlight,3);
for (const tick of [0,1,2,3,4]) {
  line(x(tick),76,x(tick),251);
  label(x(tick),283,tick+" %",{anchor:"middle",size:17,fill:grey});
}
label(10,35,"IPC de novembre et cible de 2 %",{size:19,weight:700});
rect(x(0),94,x(2)-x(0),35,navy,2);
rect(x(2),94,x(2.6)-x(2),35,dark);
rect(x(2.6),94,x(3.6)-x(2.6),35,red,2);
pill(x(3.6),72,"3,6 %");
label((x(0)+x(2))/2,117,"Cible de 2,0 %",{anchor:"middle",fill:"#FFFFFF",size:19});
label((x(2)+x(2.6))/2,117,"≈ 0,6",{anchor:"middle",fill:"#FFFFFF",size:18});
label((x(2.6)+x(3.6))/2,117,"≈ 1,0",{anchor:"middle",fill:"#FFFFFF",size:18});
rect(95,149,12,12,dark,1);
label(115,161,"Autre écart",{size:18});
rect(360,149,12,12,red,1);
label(380,161,"Contribution directe de l’énergie",{size:18});
label(10,207,"Inflation des services",{size:19,weight:700});
line(x(0),229,x(3.7),229,navy,1.8);
dot(x(3.7),229,navy,6);
label(x(3.7)+13,235,"3,7 %",{size:20,fill:navy,weight:700});

_cs.parentNode.appendChild(svg);
})();
</script></div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Sources : Banque d’Angleterre, procès-verbal de décembre 2026, par. 10. ONS, IPC de novembre. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:6px;">Les composantes sont arrondies. L’inflation annuelle des services est présentée séparément à titre de comparaison.</p>
<h2>Ce qui pourrait faire pencher le prochain vote</h2>
<p>D’après les premiers résultats du sondage de la Banque auprès des entreprises, les hausses salariales convenues en 2027 se situeraient en moyenne entre 3,2 % et 3,6 %, contre 3,6 % en 2026. Un résultat près du haut de la fourchette et des hausses de prix dans un plus grand nombre de secteurs appuieraient l’hypothèse d’une inflation persistante. Un résultat plus faible ou limité aux secteurs énergivores appuierait moins l’hypothèse. Le comité n’a fixé aucun seuil. Megan Greene, qui a voté pour une hausse, a souligné l’absence de certaines grandes entreprises dans les résultats préliminaires. Les grands employeurs représentent une part importante de l’emploi et sont très exposés au salaire minimum légal. Le profil des entreprises dans le sondage final pourrait compter autant que la moyenne.</p>
<p>Les économistes de la Banque ont estimé la progression sous-jacente des salaires à environ 3,5 %. La série officielle sur la rémunération régulière du secteur privé indiquait 3,0 % pour les trois mois terminés en octobre. L’organisme statistique a relevé un problème de construction de la série qui, selon la Banque, a probablement sous-estimé les salaires en 2026. Le sondage plus complet offrira un autre point de comparaison. Clare Lombardelli, qui a voté pour une hausse, a aussi jugé que la vigueur de l’activité et la persistance de l’inflation des services pouvaient signaler une capacité inutilisée moindre que prévu.</p>
<h2>Un léger recul du rendement des obligations britanniques</h2>
<p>Selon Reuters, le rendement de l’obligation d’État britannique à deux ans est passé de 4,67 % à 4,64 % peu après la décision, soit un recul de trois points de base. Dans le sondage de marché de la Banque, clos le 4 décembre, bon nombre de répondants prévoyaient déjà une hausse en décembre ou en février, sans autant de conviction quant à la date. Le premier mouvement du taux à deux ans ne permet pas d’isoler les attentes pour février ni de déterminer pourquoi d’autres échéances ont bougé, le cas échéant.</p>
<p>Pour un investisseur canadien qui détient des obligations britanniques dans un fonds mondial, une baisse du rendement soutient généralement leur prix en livres sterling. Sans couverture, le taux de change de la livre en dollars canadiens influe aussi sur le rendement. Une couverture réduit cette deuxième exposition selon ses modalités, tout en laissant le portefeuille sensible aux taux britanniques. La Banque du Canada a relevé son taux à 2,75 % le 9 décembre. Ces mouvements justifient de distinguer les deux expositions dans le rendement en dollars canadiens.</p>
<h2>Sources</h2>
<ul><li><a href="https://www.bankofengland.co.uk/monetary-policy-summary-and-minutes/2026/december-2026" target="_blank" rel="noopener noreferrer">Banque d’Angleterre, procès-verbal du Comité de politique monétaire, 17 décembre 2026, paragraphes 8 à 18 et avis des membres</a></li><li><a href="https://www.bankofengland.co.uk/monetary-policy-summary-and-minutes/2026/november-2026" target="_blank" rel="noopener noreferrer">Banque d’Angleterre, procès-verbal du Comité de politique monétaire, 5 novembre 2026</a></li><li><a href="https://www.ons.gov.uk/economy/inflationandpriceindices/bulletins/consumerpriceinflation/november2026" target="_blank" rel="noopener noreferrer">Office for National Statistics, indice des prix à la consommation de novembre, 16 décembre 2026</a></li><li><a href="https://www.reuters.com/world/uk/view-bank-england-surprises-with-decision-leave-rates-hold-2026-12-17/" target="_blank" rel="noopener noreferrer">Reuters, première réaction du marché britannique, 17 décembre 2026, à 7 h 22 HE</a></li><li><a href="https://www.bankofcanada.ca/2026/12/opening-statement-2026-12-09/" target="_blank" rel="noopener noreferrer">Banque du Canada, déclaration préliminaire sur la politique monétaire, 9 décembre 2026</a></li></ul>',
  '<p>Pour expliquer le rendement en dollars canadiens d’un fonds obligataire mondial, distinguez sa sensibilité aux taux britanniques de son exposition à la livre sterling. Comparez la duration des obligations britanniques et le taux de couverture. En février, vérifiez si les hausses de prix et de salaires se généralisent.</p>',
  '',
  '[{"value": "5–4", "label": "Vote de décembre pour maintenir le taux directeur à 4 %"}, {"value": "3,7 %", "label": "Inflation des services en novembre, stable depuis octobre"}, {"value": "3,2 à 3,6 %", "label": "Fourchette préliminaire des accords salariaux moyens en 2027"}, {"value": "−3 pdb", "label": "Variation initiale du rendement de l’obligation britannique à deux ans, selon Reuters"}]',
  'market-2026121771013.jpg',
  'Un compteur de gaz résidentiel illustre la contribution directe des coûts de l’énergie à l’inflation britannique.',
  4,
  '2026-12-17T07:57:10',
  'Banque d’Angleterre,Royaume-Uni,inflation,obligations,livre sterling',
  1,
  'Banque d’Angleterre, procès-verbal du Comité de politique monétaire, 17 décembre 2026, paragraphes 8 à 18 et avis des membres | https://www.bankofengland.co.uk/monetary-policy-summary-and-minutes/2026/december-2026
Banque d’Angleterre, procès-verbal du Comité de politique monétaire, 5 novembre 2026 | https://www.bankofengland.co.uk/monetary-policy-summary-and-minutes/2026/november-2026
Office for National Statistics, indice des prix à la consommation de novembre, 16 décembre 2026 | https://www.ons.gov.uk/economy/inflationandpriceindices/bulletins/consumerpriceinflation/november2026
Reuters, première réaction du marché britannique, 17 décembre 2026, à 7 h 22 HE | https://www.reuters.com/world/uk/view-bank-england-surprises-with-decision-leave-rates-hold-2026-12-17/
Banque du Canada, déclaration préliminaire sur la politique monétaire, 9 décembre 2026 | https://www.bankofcanada.ca/2026/12/opening-statement-2026-12-09/',
  '2026/12/17/c7101-a3-bank-of-england-february-pay-pricing-test'
);
