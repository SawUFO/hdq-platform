INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/15/cartes-fetes-pression-depenser-ecart-age',
  'behaviour',
  'article',
  'Aux Fêtes, le choix de la carte varie peu selon l’âge. La pression de dépenser, beaucoup.',
  'Les moins de 35 ans ressentent beaucoup plus de pression à dépenser au-delà de leurs moyens que les 55 ans et plus. Les deux groupes placent pourtant la carte de crédit au premier rang dans des proportions semblables.',
  '<p>Près de 61 % des Canadiens de 18 à 34 ans disent se sentir poussés à dépenser plus qu’ils ne peuvent se permettre aux Fêtes, contre environ 27 % chez les 55 ans et plus. Pourtant, environ 63 % dans les deux groupes placent la carte de crédit au premier rang pour régler leurs achats des Fêtes. Ces deux réponses appellent des questions différentes sur le même moyen de paiement.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Le choix d’une carte à la caisse indique comment l’achat sera réglé. La somme nécessaire pour acquitter le relevé peut déjà être disponible ou rester à trouver. Dans le sondage de décembre de CTV News et Nanos, le premier choix de paiement varie peu selon l’âge, tandis que la pression de dépenser déclarée recule nettement d’un groupe d’âge au suivant. Aux Fêtes, une personne peut avoir l’intention de régler intégralement son relevé tout en composant avec un budget serré.</p>
<h2>L’écart se creuse sur la pression de dépenser</h2>
<p>HDQ a additionné les proportions de répondants qui disent ressentir beaucoup ou un peu de pression dans chaque groupe d’âge. Chez les 18 à 34 ans, elles atteignent respectivement 17,0 % et 43,8 %, soit 60,8 % au total. Chez les 55 ans et plus, elles s’élèvent à 6,9 % et à 19,8 %, soit 26,7 % au total. Le groupe des 35 à 54 ans se situe à 39,4 %. L’écart entre les plus jeunes et les plus âgés atteint 34,1 points de pourcentage.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Mode de paiement et pression selon l’âge</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">34,1 points</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">Pourcentages du sondage · Canada</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function(){
var _cs = document.currentScript;
var NS = "http://www.w3.org/2000/svg";
function el(tag, attrs, txt){ var e = document.createElementNS(NS, tag); for (var k in attrs) e.setAttribute(k, attrs[k]); if (txt !== undefined) e.textContent = txt; return e; }
var FF = "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif";
var svg = document.createElementNS(NS, "svg");
svg.setAttribute("viewBox","0 0 680 300");
svg.setAttribute("width","100%");
var W = 680, H = 300;
var margin = {left:62, right:24, top:18, bottom:46};
var PW = W - margin.left - margin.right, PH = H - margin.top - margin.bottom;
var MT = margin.top, FLOOR = MT + PH, RIGHT = margin.left + PW;
function T(x, y, s, a, fs, fill, fw){ var e = el("text", {x:x, y:y, "text-anchor":a, "font-size":fs, "font-family":FF, fill:fill}, s); if (fw) e.setAttribute("font-weight", fw); svg.appendChild(e); return e; }
function H2(x, y, s, a, fs, fill, fw){ var e = T(x, y, s, a, fs, fill, fw); e.setAttribute("stroke", "#ffffff"); e.setAttribute("stroke-width", "3"); e.setAttribute("paint-order", "stroke"); return e; }
function L(x1, y1, x2, y2, st, sw, da, op){ var a = {x1:x1, y1:y1, x2:x2, y2:y2, stroke:st, "stroke-width":sw}; if (da) a["stroke-dasharray"] = da; if (op) a["stroke-opacity"] = op; svg.appendChild(el("line", a)); }
function Rc(x, y, w, h, fill, op){ var a = {x:x, y:y, width:w, height:h, fill:fill}; if (op) a.opacity = op; svg.appendChild(el("rect", a)); }
function Pa(d, st, sw, da){ var a = {d:d, fill:"none", stroke:st, "stroke-width":sw, "stroke-linejoin":"round"}; if (da) a["stroke-dasharray"] = da; svg.appendChild(el("path", a)); }
function Fp(d, fill, op){ svg.appendChild(el("path", {d:d, fill:fill, opacity:op})); }
function Ci(x, y, r, fill){ svg.appendChild(el("circle", {cx:x, cy:y, r:r, fill:fill, stroke:"#ffffff", "stroke-width":1})); }
function grid(ticks, yp){ ticks.forEach(function(t){ L(margin.left, yp(t), RIGHT, yp(t), "#ececec", 0.5); }); }
function ylab(ticks, yp, f){ ticks.forEach(function(t){ T(margin.left - 6, yp(t) + 3, f(t), "end", 8.5, "#8b99af"); }); }
function axes(){ L(margin.left, FLOOR, RIGHT, FLOOR, "#d0d0d0", 1); L(margin.left, MT, margin.left, FLOOR, "#d0d0d0", 1); }
function lw(s, fs){ return Math.ceil(s.length * fs * 0.68); }
function fmt(v){ return String(Math.round(v)).replace(/\B(?=(\d{3})+(?!\d))/g, ","); }
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 9 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 3, s, "middle", 9, "#111111", "700"); }
var ages=["18–34","35–54","55+"], P=[60.8,39.4,26.7], C=[63.1,60.5,62.3], ys=[63,124,185];
function X(v){return 118+v/75*470;}
[0,15,30,45,60,75].forEach(function(v){L(X(v),39,X(v),225,"#D0D0D0",0.55);T(X(v),243,v+"%","middle",10,"#56585B");});
Rc(121,14,11,8,"#1A3560");T(138,21,"Premier choix : carte de crédit","start",11,"#56585B");Rc(332,14,11,8,"#8A3030");T(349,21,"Pression de trop dépenser","start",11,"#56585B");
ages.forEach(function(age,i){var y=ys[i];T(100,y+4,age,"end",13,"#4A5568","700");L(X(P[i]),y,X(C[i]),y,"#8B99AF",1.6);Ci(X(P[i]),y,5,"#8A3030");Ci(X(C[i]),y,5,"#1A3560");T(X(P[i]),y+20,P[i].toFixed(1).replace(".",",")+" %","middle",11,"#8A3030");T(X(C[i]),y-11,C[i].toFixed(1).replace(".",",")+" %","middle",11,"#1A3560");});
pill(656,204,"34,1 pts",8);T(585,229,"Écart de pression, 18–34 c. 55+","end",10,"#56585B");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">CTV News et Nanos, Sondage sur les dépenses et paiements des Fêtes, décembre 2026 &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Nanos, décembre 2026, p. 4 et 6. Les réponses aux deux questions portent sur des groupes distincts de répondants.</p>
<p>À la question sur le mode de paiement, 63,1 % des plus jeunes placent la carte de crédit au premier rang, contre 60,5 % chez les 35 à 54 ans et 62,3 % chez les plus âgés. L’écart entre les groupes d’âge extrêmes est de 0,8 point de pourcentage. Il s’agit d’estimations descriptives pondérées provenant de deux questions auxquelles ont répondu des ensembles de participants différents. La comparaison porte sur les groupes. Le rapport ne permet pas de savoir quels répondants sous pression comptaient payer par carte ni lesquels s’attendaient à reporter un solde.</p>
<p>Les dossiers de crédit éclairent cette dernière distinction. En septembre, Equifax Canada indiquait que, parmi les titulaires actifs ayant effectué un paiement, 62,3 % avaient payé intégralement, 34,6 % avaient laissé un solde partiel et 3,1 % avaient effectué seulement le paiement minimum. Ces données visent une autre population et un mois antérieur. Elles ne permettent pas d’estimer l’endettement des Fêtes selon l’âge. Les deux résultats de 62,3 % mesurent des choses différentes.</p>
<p>Pour prévoir les liquidités de décembre, une distinction est utile. Un achat par carte peut être couvert par des fonds déjà disponibles ou laisser un solde au prochain relevé. Demander quelle somme a été mise de côté et quelles échéances tombent avant le paiement aide à comprendre comment l’achat sera financé.</p>
<h2>Sources</h2><ul><li><a href="https://nanos.co/wp-content/uploads/2026/12/2026-3169-CTV-Nov-Holidays-Populated-report.pdf">CTV News et Nanos, Sondage sur les dépenses et paiements des Fêtes, décembre 2026</a></li><li><a href="https://assets.equifax.com/marketing/canada/assets/reports_white_papers/equifax-consumer-credit-trends-report-q3-2026-en.pdf">Equifax Canada, Tendances du crédit à la consommation, T3 2026</a></li></ul>',
  '<p>Demandez au client quelle somme est déjà réservée au paiement du relevé et quelles autres factures seront exigibles d’ici là. Cet échéancier aide à estimer le solde qui pourrait être reporté.</p>',
  '',
  '[{"value":"60,8 %","label":"Pression de dépenser aux Fêtes, 18 à 34 ans"},{"value":"26,7 %","label":"Pression de dépenser aux Fêtes, 55 ans et plus"},{"value":"34,1 points","label":"Écart de pression entre les deux groupes"},{"value":"0,8 point","label":"Écart dans le choix de la carte"}]',
  'behaviour-186.jpg',
  'Des cadeaux emballés sur une table de cuisine évoquent une décision de dépense prise avant l’arrivée du relevé.',
  3,
  '2026-12-15T05:24:04',
  'theme:household-finances,theme:holiday-spending,theme:credit-cards',
  1,
  'CTV News et Nanos, Sondage sur les dépenses et paiements des Fêtes, décembre 2026 — https://nanos.co/wp-content/uploads/2026/12/2026-3169-CTV-Nov-Holidays-Populated-report.pdf
Equifax Canada, Tendances du crédit à la consommation, T3 2026 — https://assets.equifax.com/marketing/canada/assets/reports_white_papers/equifax-consumer-credit-trends-report-q3-2026-en.pdf',
  '2026/12/15/holiday-card-use-spending-pressure-age-gap'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/15/financement-habitation-premieres-nations-calendrier',
  'tax',
  'article',
  'Ottawa investit 150 M$ dans le financement de l’habitation dans les réserves à compter de 2027–2028',
  'Yänonhchia’ s’appuie sur un fonds renouvelable et une entente tripartite. Les conditions d’emprunt restent à vérifier auprès des prêteurs participants.',
  '<p>Le gouvernement fédéral consacrera 150 M$ sur cinq ans à l’expansion de Yänonhchia’, à compter de l’exercice 2027–2028. Le programme vise à faciliter le financement de l’habitation dans les réserves sans garantie de prêt d’une Première Nation ni garantie d’emprunt ministérielle. L’accès dépendra d’un prêteur participant, des ententes locales et de la capacité de remboursement du ménage.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>L’annonce du 14 décembre à Wendake précise le modèle de financement. Le montant et le premier exercice figuraient déjà au budget de 2026. Selon Services aux Autochtones Canada, le financement appuiera un réseau d’institutions financières autochtones qui pourront consentir des prêts pour construire, acheter ou rénover une habitation. Les remboursements alimenteront de nouveaux prêts. L’enveloppe couvre la mise en place du programme et les activités de prêt sur cinq ans. L’annonce ne fixe ni droit individuel à un prêt ni date de lancement par communauté.</p>
<h2>Une autre façon de protéger le prêteur</h2>
<p>Le Fonds pour les logements du marché destinés aux Premières Nations peut accorder à une Première Nation admissible un crédit de garantie pour des prêts à l’habitation. Yänonhchia’ décrit une entente entre le prêteur, l’emprunteur et la Première Nation. Celle-ci peut adopter une résolution approuvant l’usage du terrain aux fins d’habitation. En cas de défaut, selon l’organisme, le conseil peut transférer la propriété à un autre membre qui accepte de prendre en charge les paiements. Le prêteur évalue aussi le dossier de crédit de l’emprunteur et sa capacité de remboursement.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Cinq ans de financement à compter de 2027–2028</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">150 M$</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">Exercices fédéraux · Total en dollars canadiens</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function(){
var _cs = document.currentScript;
var NS = "http://www.w3.org/2000/svg";
function el(tag, attrs, txt){ var e = document.createElementNS(NS, tag); for (var k in attrs) e.setAttribute(k, attrs[k]); if (txt !== undefined) e.textContent = txt; return e; }
var FF = "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif";
var svg = document.createElementNS(NS, "svg");
svg.setAttribute("viewBox","0 0 680 300");
svg.setAttribute("width","100%");
var W = 680, H = 300;
var margin = {left:62, right:24, top:18, bottom:46};
var PW = W - margin.left - margin.right, PH = H - margin.top - margin.bottom;
var MT = margin.top, FLOOR = MT + PH, RIGHT = margin.left + PW;
function T(x, y, s, a, fs, fill, fw){ var e = el("text", {x:x, y:y, "text-anchor":a, "font-size":fs, "font-family":FF, fill:fill}, s); if (fw) e.setAttribute("font-weight", fw); svg.appendChild(e); return e; }
function H2(x, y, s, a, fs, fill, fw){ var e = T(x, y, s, a, fs, fill, fw); e.setAttribute("stroke", "#ffffff"); e.setAttribute("stroke-width", "3"); e.setAttribute("paint-order", "stroke"); return e; }
function L(x1, y1, x2, y2, st, sw, da, op){ var a = {x1:x1, y1:y1, x2:x2, y2:y2, stroke:st, "stroke-width":sw}; if (da) a["stroke-dasharray"] = da; if (op) a["stroke-opacity"] = op; svg.appendChild(el("line", a)); }
function Rc(x, y, w, h, fill, op){ var a = {x:x, y:y, width:w, height:h, fill:fill}; if (op) a.opacity = op; svg.appendChild(el("rect", a)); }
function Pa(d, st, sw, da){ var a = {d:d, fill:"none", stroke:st, "stroke-width":sw, "stroke-linejoin":"round"}; if (da) a["stroke-dasharray"] = da; svg.appendChild(el("path", a)); }
function Fp(d, fill, op){ svg.appendChild(el("path", {d:d, fill:fill, opacity:op})); }
function Ci(x, y, r, fill){ svg.appendChild(el("circle", {cx:x, cy:y, r:r, fill:fill, stroke:"#ffffff", "stroke-width":1})); }
function grid(ticks, yp){ ticks.forEach(function(t){ L(margin.left, yp(t), RIGHT, yp(t), "#ececec", 0.5); }); }
function ylab(ticks, yp, f){ ticks.forEach(function(t){ T(margin.left - 6, yp(t) + 3, f(t), "end", 8.5, "#8b99af"); }); }
function axes(){ L(margin.left, FLOOR, RIGHT, FLOOR, "#d0d0d0", 1); L(margin.left, MT, margin.left, FLOOR, "#d0d0d0", 1); }
function lw(s, fs){ return Math.ceil(s.length * fs * 0.68); }
function fmt(v){ return String(Math.round(v)).replace(/\B(?=(\d{3})+(?!\d))/g, ","); }
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 9 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 3, s, "middle", 9, "#111111", "700"); }
var labels=["2026–27","2027–28","2028–29","2029–30","2030–31","2031–32"],xs=[97,191,285,379,473,567];
Rc(169,83,418,80,"#F0F6F0",1);L(88,144,610,144,"#4A5568",1.7);L(xs[1],144,xs[5],144,"#397955",2.2);
labels.forEach(function(l,i){Ci(xs[i],144,5,i===0?"#8B99AF":"#397955");T(xs[i],179,l,"middle",11,"#56585B",i===1?"700":"400");});
T(380,99,"Cinq ans de financement annoncé","middle",14,"#397955","700");pill(430,122,"150 M$ au total",0);
T(97,203,"Avant le financement","middle",10,"#56585B");T(377,218,"L’annonce ne précise pas les versements annuels.","middle",11,"#56585B");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Services aux Autochtones Canada, Annonce sur le financement de Yänonhchia’, 14 décembre 2026 &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Services aux Autochtones Canada, 14 décembre 2026. L’enveloppe couvre cinq exercices.</p>
<p>Le Québec donne un premier aperçu du modèle. Selon Services aux Autochtones Canada, la Société d’épargne des Autochtones du Canada avait investi plus de 28 M$ dans des prêts à l’habitation en mars 2026. Ces prêts ont contribué à environ 300 projets de construction, d’achat ou de rénovation. Les projets diffèrent par leur ampleur. Le montant est cumulatif, et les remboursements peuvent financer plus d’un cycle de prêts.</p>
<p>Le communiqué fédéral fait état d’aucune perte sur les prêts du programme précurseur. Yänonhchia’ mentionne par ailleurs deux défauts ayant nécessité une intervention. Une intervention peut se conclure sans perte pour le prêteur. Ces résultats ne permettent pas d’estimer les pertes éventuelles lors de l’expansion, ni la fréquence à laquelle une résolution pourrait être nécessaire.</p>
<p>Pour un ménage qui planifie un achat, l’information qui peut modifier l’échéancier est locale. Le prêteur participant peut expliquer la démarche de demande, les pièces requises et les critères d’admissibilité. La Première Nation peut confirmer les démarches liées à l’usage du terrain. L’annonce ne fixe aucun taux uniforme et ne précise ni date nationale de dépôt des demandes ni nombre final de logements financés.</p>
<h2>Sources</h2><ul><li><a href="https://www.canada.ca/en/indigenous-services-canada/news/2026/12/yanonhchia-and-indigenous-services-canada-celebrate-the-government-of-canadas-investment-of-150-million-to-expand-first-nations-homeownership-finan.html">Services aux Autochtones Canada, Annonce sur le financement de Yänonhchia’, 14 décembre 2026</a></li><li><a href="https://yahf.ca/">Yänonhchia’, Modèle de financement de l’habitation et FAQ</a></li><li><a href="https://www.fnmhf.ca/our-services/credit-enhancement/">Fonds pour les logements du marché destinés aux Premières Nations, Programme d’amélioration du crédit</a></li></ul>',
  '<p>Avant d’inscrire ce financement au plan d’achat d’un ménage, confirmez auprès du prêteur participant et de la Première Nation l’accès au programme, les pièces exigées et les conditions d’usage du terrain.</p>',
  '',
  '[{"value":"150 M$","label":"Engagement fédéral sur cinq ans"},{"value":"2027–2028","label":"Premier exercice de financement"},{"value":"Plus de 28 M$","label":"Prêts du programme précurseur en mars 2026"},{"value":"Environ 300","label":"Logements soutenus par le programme précurseur au Québec"}]',
  'tax-186.jpg',
  'Des habitations bordent un boisé en hiver. L’accès au financement dépend des modalités dans chaque communauté.',
  3,
  '2026-12-15T05:26:04',
  'theme:first-nations,theme:housing,theme:home-financing',
  1,
  'Services aux Autochtones Canada, Annonce sur le financement de Yänonhchia’, 14 décembre 2026 — https://www.canada.ca/en/indigenous-services-canada/news/2026/12/yanonhchia-and-indigenous-services-canada-celebrate-the-government-of-canadas-investment-of-150-million-to-expand-first-nations-homeownership-finan.html
Yänonhchia’, Modèle de financement de l’habitation et FAQ — https://yahf.ca/
Fonds pour les logements du marché destinés aux Premières Nations, Programme d’amélioration du crédit — https://www.fnmhf.ca/our-services/credit-enhancement/',
  '2026/12/15/first-nations-revolving-home-finance-timing'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/15/ontario-quebec-ventes-manufacturieres-octobre',
  'economy',
  'article',
  'L’Ontario et le Québec ont généré 90 % de la hausse des ventes manufacturières d’octobre',
  'Les deux provinces ont contribué pour 1,481 G$ à la hausse nette nationale. Les nouvelles commandes estimées ont reculé malgré des livraisons record.',
  '<p>Les ventes des fabricants canadiens ont atteint un sommet de 82,3 G$ en octobre. L’Ontario et le Québec ont contribué pour environ 90 % à la hausse nationale de 1,641 G$ depuis septembre. Les nouvelles commandes, dont l’estimation est moins précise, ont reculé de 1,1 %. Les résultats distinguent la provenance des livraisons et la cadence d’arrivée de nouveaux contrats.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Selon le communiqué de Statistique Canada du 14 décembre, les ventes manufacturières ont augmenté de 2,0 % en dollars courants et de 1,1 % en dollars constants en octobre. Elles ont progressé dans 15 des 21 sous-secteurs et dans six provinces. La progression est largement répartie, mais la hausse en dollars est concentrée dans deux provinces, où des industries différentes ont contribué à la hausse.</p>
<h2>D’où vient la hausse des livraisons</h2>
<p>HDQ a comparé les données révisées de septembre aux résultats provisoires d’octobre du même communiqué. L’Ontario a ajouté 898 M$ et le Québec, 583 M$. Ensemble, ils ont fourni 1,481 G$ de la hausse nationale de 1,641 G$, soit 90,2 %. Le reste du pays a contribué pour 160 M$ en termes nets, après les hausses et les baisses. Le résultat de 90 % porte sur la variation mensuelle. Les deux provinces représentaient environ les deux tiers du total des ventes nationales d’octobre.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Ventes et commandes manufacturières d’octobre</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">+2,0 %</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">Canada · Variation depuis septembre</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function(){
var _cs = document.currentScript;
var NS = "http://www.w3.org/2000/svg";
function el(tag, attrs, txt){ var e = document.createElementNS(NS, tag); for (var k in attrs) e.setAttribute(k, attrs[k]); if (txt !== undefined) e.textContent = txt; return e; }
var FF = "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif";
var svg = document.createElementNS(NS, "svg");
svg.setAttribute("viewBox","0 0 680 300");
svg.setAttribute("width","100%");
var W = 680, H = 300;
var margin = {left:62, right:24, top:18, bottom:46};
var PW = W - margin.left - margin.right, PH = H - margin.top - margin.bottom;
var MT = margin.top, FLOOR = MT + PH, RIGHT = margin.left + PW;
function T(x, y, s, a, fs, fill, fw){ var e = el("text", {x:x, y:y, "text-anchor":a, "font-size":fs, "font-family":FF, fill:fill}, s); if (fw) e.setAttribute("font-weight", fw); svg.appendChild(e); return e; }
function H2(x, y, s, a, fs, fill, fw){ var e = T(x, y, s, a, fs, fill, fw); e.setAttribute("stroke", "#ffffff"); e.setAttribute("stroke-width", "3"); e.setAttribute("paint-order", "stroke"); return e; }
function L(x1, y1, x2, y2, st, sw, da, op){ var a = {x1:x1, y1:y1, x2:x2, y2:y2, stroke:st, "stroke-width":sw}; if (da) a["stroke-dasharray"] = da; if (op) a["stroke-opacity"] = op; svg.appendChild(el("line", a)); }
function Rc(x, y, w, h, fill, op){ var a = {x:x, y:y, width:w, height:h, fill:fill}; if (op) a.opacity = op; svg.appendChild(el("rect", a)); }
function Pa(d, st, sw, da){ var a = {d:d, fill:"none", stroke:st, "stroke-width":sw, "stroke-linejoin":"round"}; if (da) a["stroke-dasharray"] = da; svg.appendChild(el("path", a)); }
function Fp(d, fill, op){ svg.appendChild(el("path", {d:d, fill:fill, opacity:op})); }
function Ci(x, y, r, fill){ svg.appendChild(el("circle", {cx:x, cy:y, r:r, fill:fill, stroke:"#ffffff", "stroke-width":1})); }
function grid(ticks, yp){ ticks.forEach(function(t){ L(margin.left, yp(t), RIGHT, yp(t), "#ececec", 0.5); }); }
function ylab(ticks, yp, f){ ticks.forEach(function(t){ T(margin.left - 6, yp(t) + 3, f(t), "end", 8.5, "#8b99af"); }); }
function axes(){ L(margin.left, FLOOR, RIGHT, FLOOR, "#d0d0d0", 1); L(margin.left, MT, margin.left, FLOOR, "#d0d0d0", 1); }
function lw(s, fs){ return Math.ceil(s.length * fs * 0.68); }
function fmt(v){ return String(Math.round(v)).replace(/\B(?=(\d{3})+(?!\d))/g, ","); }
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 9 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 3, s, "middle", 9, "#111111", "700"); }
var names=["Ventes en dollars courants","Ventes en dollars constants","Nouv. commandes estimées","Commandes en carnet"], vals=[2,1.1,-1.1,0.1], ys=[62,109,156,203];
function X(v){return 366+109*v;}
[-1,0,1,2].forEach(function(t){L(X(t),39,X(t),223,t===0?"#4A5568":"#D0D0D0",t===0?1.2:0.55);T(X(t),244,t+"%","middle",10,"#56585B");});
vals.forEach(function(v,i){var y=ys[i],c=v<0?"#8A3030":"#397955";T(220,y+5,names[i],"end",13,"#4A5568");Rc(Math.min(X(0),X(v)),y-9,Math.abs(X(v)-X(0)),18,c,1);if(i===0){pill(649,y,"+2,0 %",0);}else{T(v<0?X(v)-6:X(v)+7,y+5,(v>0?"+":"")+v.toFixed(1).replace(".",",")+" %",v<0?"end":"start",12,c,"700");}});
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Statistique Canada, Enquête mensuelle sur les industries manufacturières, octobre 2026, tableaux &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Statistique Canada, Enquête mensuelle sur les industries manufacturières, 14 décembre 2026. La prudence s’impose pour les nouvelles commandes.</p>
<p>En Ontario, Statistique Canada cite les produits du pétrole et du charbon, le matériel de transport et les machines. Au Québec, la première transformation des métaux a mené la hausse, tandis que les ventes des fabricants de boissons et de produits du tabac ont baissé. Au pays, les ventes de produits du pétrole et du charbon ont augmenté de 5,5 % en dollars courants et de 3,2 % en dollars constants. L’organisme relève une reprise de la production dans certaines raffineries après des fermetures partielles en septembre. Ces effets peuvent s’atténuer au mois suivant.</p>
<p>Dans le tableau des statistiques principales, les nouvelles commandes d’octobre passent de 83,309 G$ en septembre, après révision, à 82,377 G$. Les commandes en carnet progressent légèrement, de 136,696 G$ à 136,777 G$. Statistique Canada recommande la prudence pour l’estimation des nouvelles commandes. Celle-ci correspond aux livraisons plus la variation des commandes en carnet. Une diminution du flux des nouvelles commandes et une légère hausse du carnet peuvent donc coexister. Il ne s’agit pas d’une enquête distincte sur la demande future.</p>
<p>Les livraisons progressent en volume et les données de l’Ontario et du Québec montrent où se situe l’essentiel du gain en dollars. Pour un fournisseur ou un propriétaire-dirigeant, les prévisions gagnent à distinguer les livraisons déjà réalisées, le travail encore au carnet et la cadence d’arrivée de nouvelles commandes. Le record national d’un mois ne suffit pas à établir cette cadence pour une entreprise donnée.</p>
<h2>Sources</h2><ul><li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261214/dq261214b-eng.pdf">Statistique Canada, Enquête mensuelle sur les industries manufacturières, octobre 2026, tableaux</a></li><li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261214/dq261214b-eng.htm">Statistique Canada, Le Quotidien et notes, 14 décembre 2026</a></li></ul>',
  '<p>Pour un client manufacturier, comparez ses livraisons, son carnet et les entrées de commandes avant de prolonger le rebond d’octobre dans ses prévisions.</p>',
  '',
  '[{"value":"90,2 %","label":"Part de la hausse nette attribuable à l’Ontario et au Québec"},{"value":"1,481 G$","label":"Hausse combinée des livraisons des deux provinces"},{"value":"+1,1 %","label":"Ventes nationales en dollars constants"},{"value":"−1,1 %","label":"Nouvelles commandes estimées sur un mois"}]',
  'economy-186.jpg',
  'Des composants finis dans une usine illustrent la différence entre le travail livré et les commandes qui entrent.',
  3,
  '2026-12-15T05:28:04',
  'entity:statistics-canada,theme:manufacturing,theme:business-investment',
  1,
  'Statistique Canada, Enquête mensuelle sur les industries manufacturières, octobre 2026, tableaux — https://www150.statcan.gc.ca/n1/daily-quotidien/261214/dq261214b-eng.pdf
Statistique Canada, Le Quotidien et notes, 14 décembre 2026 — https://www150.statcan.gc.ca/n1/daily-quotidien/261214/dq261214b-eng.htm',
  '2026/12/15/october-manufacturing-shipments-new-orders-divergence'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/15/mineraux-critiques-defense-production-canadienne',
  'geo',
  'article',
  'Le Canada produit neuf des 18 minéraux de la nouvelle liste de la Défense',
  'Le ministère classe sept autres minéraux dans la production potentielle et deux comme non produits. La liste établit les priorités de l’analyse.',
  '<p>Selon le nouveau cadre sur les minéraux critiques pour la défense, neuf des 18 minéraux figurent dans la catégorie de production canadienne actuelle. Sept relèvent de la production potentielle et deux sont classés comme non produits. Ces catégories décrivent l’offre selon le cadre. Elles ne donnent aucun calendrier de projets ni de contrats.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Le document publié le 14 décembre dresse une liste propre aux besoins de la défense et distingue trois catégories d’offre. Le décompte de la figure 1 donne neuf minéraux actuellement produits au Canada, sept dont la production est possible et deux qui ne sont pas produits. L’inscription témoigne d’une priorité publique. La catégorie précise les questions que les investisseurs peuvent poser sur le potentiel commercial.</p>
<h2>La situation des 18 minéraux</h2>
<p>Le groupe de production actuelle comprend l’aluminium, le cuivre, le gallium, le graphite, le lithium, le nickel, le cobalt, le germanium et le titane. Le groupe de production potentielle comprend l’antimoine, le bismuth, le chrome, le manganèse, les éléments des terres rares, le tantale et le tungstène. L’arsenic et le béryllium figurent parmi les minéraux non produits. Ce sont les catégories de la Défense nationale. La colonne voisine décrit les activités menées au Canada.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Comment la Défense classe les 18 minéraux</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">9 sur 18</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">Nombre par catégorie de production</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function(){
var _cs = document.currentScript;
var NS = "http://www.w3.org/2000/svg";
function el(tag, attrs, txt){ var e = document.createElementNS(NS, tag); for (var k in attrs) e.setAttribute(k, attrs[k]); if (txt !== undefined) e.textContent = txt; return e; }
var FF = "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif";
var svg = document.createElementNS(NS, "svg");
svg.setAttribute("viewBox","0 0 680 300");
svg.setAttribute("width","100%");
var W = 680, H = 300;
var margin = {left:62, right:24, top:18, bottom:46};
var PW = W - margin.left - margin.right, PH = H - margin.top - margin.bottom;
var MT = margin.top, FLOOR = MT + PH, RIGHT = margin.left + PW;
function T(x, y, s, a, fs, fill, fw){ var e = el("text", {x:x, y:y, "text-anchor":a, "font-size":fs, "font-family":FF, fill:fill}, s); if (fw) e.setAttribute("font-weight", fw); svg.appendChild(e); return e; }
function H2(x, y, s, a, fs, fill, fw){ var e = T(x, y, s, a, fs, fill, fw); e.setAttribute("stroke", "#ffffff"); e.setAttribute("stroke-width", "3"); e.setAttribute("paint-order", "stroke"); return e; }
function L(x1, y1, x2, y2, st, sw, da, op){ var a = {x1:x1, y1:y1, x2:x2, y2:y2, stroke:st, "stroke-width":sw}; if (da) a["stroke-dasharray"] = da; if (op) a["stroke-opacity"] = op; svg.appendChild(el("line", a)); }
function Rc(x, y, w, h, fill, op){ var a = {x:x, y:y, width:w, height:h, fill:fill}; if (op) a.opacity = op; svg.appendChild(el("rect", a)); }
function Pa(d, st, sw, da){ var a = {d:d, fill:"none", stroke:st, "stroke-width":sw, "stroke-linejoin":"round"}; if (da) a["stroke-dasharray"] = da; svg.appendChild(el("path", a)); }
function Fp(d, fill, op){ svg.appendChild(el("path", {d:d, fill:fill, opacity:op})); }
function Ci(x, y, r, fill){ svg.appendChild(el("circle", {cx:x, cy:y, r:r, fill:fill, stroke:"#ffffff", "stroke-width":1})); }
function grid(ticks, yp){ ticks.forEach(function(t){ L(margin.left, yp(t), RIGHT, yp(t), "#ececec", 0.5); }); }
function ylab(ticks, yp, f){ ticks.forEach(function(t){ T(margin.left - 6, yp(t) + 3, f(t), "end", 8.5, "#8b99af"); }); }
function axes(){ L(margin.left, FLOOR, RIGHT, FLOOR, "#d0d0d0", 1); L(margin.left, MT, margin.left, FLOOR, "#d0d0d0", 1); }
function lw(s, fs){ return Math.ceil(s.length * fs * 0.68); }
function fmt(v){ return String(Math.round(v)).replace(/\B(?=(\d{3})+(?!\d))/g, ","); }
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 9 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 3, s, "middle", 9, "#111111", "700"); }
var labels=["Actuelle","Potentielle","Aucune production"],v=[9,7,2],c=["#1A3560","#397955","#8A3030"];
var X=66, w=550/18;T(66,69,"18 minéraux dans le cadre de la Défense","start",15,"#4A5568","700");
for(var i=0;i<3;i++){var n=v[i]*w;Rc(X,109,n-1,49,c[i],1);T(X+n/2,140,String(v[i]),"middle",19,"#FFFFFF","700");T(X+n/2,182,labels[i],"middle",11,"#56585B","700");X+=n;}
pill(260,93,"9 sur 18",0);T(66,221,"Production potentielle ou absente : 9 minéraux","start",12,"#4A5568");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Défense nationale, Cadre sur les minéraux critiques pour la défense, figure 1 &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Défense nationale, Cadre sur les minéraux critiques pour la défense, figure 1. Les catégories suivent le classement du ministère.</p>
<p>Les terres rares illustrent cette distinction. Elles figurent parmi les minéraux à production potentielle, même si la figure indique des activités canadiennes de transformation et des projets avancés. Le tungstène appartient aussi à ce groupe, avec des activités de recyclage. Le cadre relève séparément l’émergence d’activités de séparation et de métallisation des terres rares à l’échelle commerciale. Ces activités peuvent compter dans l’approvisionnement sans établir les quantités dont disposerait un acheteur donné. Pour évaluer un émetteur canadien, précisez s’il extrait le minerai, le transforme ou propose de développer l’une de ces capacités.</p>
<p>La Défense nationale utilisera la liste pour analyser la demande, cartographier les chaînes d’approvisionnement et étudier la constitution de stocks et les ententes d’achat de production. Le document décrit aussi le rôle de Ressources naturelles Canada dans les initiatives existantes. Le classement oriente donc la recherche. Un contrat, une décision de financement ou une annonce d’exploitation assortie de conditions précises établirait un engagement commercial.</p>
<p>Le communiqué annonce aussi un investissement de 2 M$ pour créer le Centre d’innovation pour la défense du Nord au Collège Cambrian. Le financement a un bénéficiaire et un objet précis. La liste des minéraux, elle, ne comporte ni financement projet par projet ni cible de production.</p>
<h2>Sources</h2><ul><li><a href="https://www.canada.ca/en/department-national-defence/corporate/reports-publications/industrial-strategy/engage-defence-critical-minerals-framework/defence-critical-minerals-framework.html">Défense nationale, Cadre sur les minéraux critiques pour la défense, figure 1</a></li><li><a href="https://www.canada.ca/en/department-national-defence/news/2026/12/government-of-canada-announces-first-ever-defence-critical-minerals-framework.html">Défense nationale, Annonce du 14 décembre 2026</a></li></ul>',
  '<p>Pour une société en portefeuille, repérez l’étape de la chaîne qu’elle maîtrise et les signes d’un engagement commercial, comme un contrat d’achat de production ou une décision de financement.</p>',
  '',
  '[{"value":"18","label":"Minéraux sur la liste initiale"},{"value":"9","label":"Production canadienne actuelle"},{"value":"7","label":"Production canadienne potentielle"},{"value":"2","label":"Aucune production canadienne"}]',
  'geo-186.jpg',
  'Des échantillons de minerai jouxtent un lingot. Les deux illustrent des étapes différentes de la chaîne d’approvisionnement.',
  3,
  '2026-12-15T05:30:04',
  'entity:national-defence,theme:critical-minerals,theme:supply-chains',
  1,
  'Défense nationale, Cadre sur les minéraux critiques pour la défense, figure 1 — https://www.canada.ca/en/department-national-defence/corporate/reports-publications/industrial-strategy/engage-defence-critical-minerals-framework/defence-critical-minerals-framework.html
Défense nationale, Annonce du 14 décembre 2026 — https://www.canada.ca/en/department-national-defence/news/2026/12/government-of-canada-announces-first-ever-defence-critical-minerals-framework.html',
  '2026/12/15/defence-critical-minerals-production-gap'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/15/advantage-debentures-choix-conversion',
  'market',
  'article',
  'Débentures d’Advantage : 56,72 $ de plus que le pair avant intérêts si la transaction se conclut',
  'Les deux choix de conversion anticipée mènent au même montant compensatoire à la clôture. Les titres conservés diffèrent si l’acquisition échoue.',
  '<p>Selon l’avis d’Advantage Energy du 14 décembre, la conversion admissible avec compensation vaudrait 1 056,72 $ par tranche de 1 000 $ de capital, selon les hypothèses de clôture. L’offre liée au changement de contrôle serait de 1 000 $ avant intérêts. Si l’opération avec Canadian Natural échoue, le choix de conversion conditionnel devient caduc. Une conversion anticipée inconditionnelle laisse au porteur des actions ordinaires.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Les actionnaires ordinaires d’Advantage connaissent déjà la contrepartie au comptant proposée de 13,55 $ par action. Pour les porteurs de débentures subordonnées convertibles à 5 % échéant en juin 2029, l’annonce de lundi soir présente des choix dont le risque diffère. L’analyse doit tenir compte des modalités de conversion, de la période où les intérêts courent et du titre que le porteur détiendra si l’arrangement échoue.</p>
<h2>Si la transaction échoue</h2>
<p>Advantage indique qu’un capital de 1 000 $ donne initialement droit à 68,5871 actions. Selon la date de clôture présumée du 11 janvier, 9,3998 actions compensatoires s’ajoutent pour une conversion admissible. En multipliant 77,9869 actions par 13,55 $, on obtient 1 056,72 $ après arrondissement. Environ 127,37 $ de ce total proviennent des actions supplémentaires. Les actions issues du taux de base valent environ 929,36 $ au prix de l’arrangement. Si la transaction se conclut, la société prévoit aussi une offre de rachat au pair majorée des intérêts courus et impayés.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">L’écart de 56,72 $ avant intérêts</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">56,72 $</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">Dollars canadiens par 1 000 $ de capital · Sous réserve de clôture</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function(){
var _cs = document.currentScript;
var NS = "http://www.w3.org/2000/svg";
function el(tag, attrs, txt){ var e = document.createElementNS(NS, tag); for (var k in attrs) e.setAttribute(k, attrs[k]); if (txt !== undefined) e.textContent = txt; return e; }
var FF = "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif";
var svg = document.createElementNS(NS, "svg");
svg.setAttribute("viewBox","0 0 680 300");
svg.setAttribute("width","100%");
var W = 680, H = 300;
var margin = {left:62, right:24, top:18, bottom:46};
var PW = W - margin.left - margin.right, PH = H - margin.top - margin.bottom;
var MT = margin.top, FLOOR = MT + PH, RIGHT = margin.left + PW;
function T(x, y, s, a, fs, fill, fw){ var e = el("text", {x:x, y:y, "text-anchor":a, "font-size":fs, "font-family":FF, fill:fill}, s); if (fw) e.setAttribute("font-weight", fw); svg.appendChild(e); return e; }
function H2(x, y, s, a, fs, fill, fw){ var e = T(x, y, s, a, fs, fill, fw); e.setAttribute("stroke", "#ffffff"); e.setAttribute("stroke-width", "3"); e.setAttribute("paint-order", "stroke"); return e; }
function L(x1, y1, x2, y2, st, sw, da, op){ var a = {x1:x1, y1:y1, x2:x2, y2:y2, stroke:st, "stroke-width":sw}; if (da) a["stroke-dasharray"] = da; if (op) a["stroke-opacity"] = op; svg.appendChild(el("line", a)); }
function Rc(x, y, w, h, fill, op){ var a = {x:x, y:y, width:w, height:h, fill:fill}; if (op) a.opacity = op; svg.appendChild(el("rect", a)); }
function Pa(d, st, sw, da){ var a = {d:d, fill:"none", stroke:st, "stroke-width":sw, "stroke-linejoin":"round"}; if (da) a["stroke-dasharray"] = da; svg.appendChild(el("path", a)); }
function Fp(d, fill, op){ svg.appendChild(el("path", {d:d, fill:fill, opacity:op})); }
function Ci(x, y, r, fill){ svg.appendChild(el("circle", {cx:x, cy:y, r:r, fill:fill, stroke:"#ffffff", "stroke-width":1})); }
function grid(ticks, yp){ ticks.forEach(function(t){ L(margin.left, yp(t), RIGHT, yp(t), "#ececec", 0.5); }); }
function ylab(ticks, yp, f){ ticks.forEach(function(t){ T(margin.left - 6, yp(t) + 3, f(t), "end", 8.5, "#8b99af"); }); }
function axes(){ L(margin.left, FLOOR, RIGHT, FLOOR, "#d0d0d0", 1); L(margin.left, MT, margin.left, FLOOR, "#d0d0d0", 1); }
function lw(s, fs){ return Math.ceil(s.length * fs * 0.68); }
function fmt(v){ return String(Math.round(v)).replace(/\B(?=(\d{3})+(?!\d))/g, ","); }
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 9 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 3, s, "middle", 9, "#111111", "700"); }
var base=68.5871*13.55,extra=9.3998*13.55;
function X(v){return 151+0.419*v;}
[0,250,500,750,1000].forEach(function(v){L(X(v),55,X(v),219,v===0?"#4A5568":"#D0D0D0",0.65);T(X(v),238,String(v).replace("1000","1 000")+" $","middle",10,"#56585B");});
Rc(175,19,11,8,"#1A3560");T(192,27,"Actions au taux de base","start",11,"#56585B");Rc(353,19,11,8,"#397955");T(370,27,"Actions compensatoires","start",11,"#56585B");
T(138,112,"Offre au pair","end",12,"#4A5568","700");Rc(X(0),92,X(1000)-X(0),24,"#4A5568",0.9);T(X(1000)+8,108,"1 000 $","start",12,"#4A5568","700");
T(138,175,"Conversion","end",12,"#4A5568","700");Rc(X(0),156,X(base)-X(0),24,"#1A3560",1);Rc(X(base),156,X(extra)-X(0),24,"#397955",1);
T(644,153,"1 056,72 $","end",12,"#397955","700");pill(645,202,"+56,72 $",0);
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Advantage Energy, Dépôt de la circulaire de sollicitation de procurations, 14 décembre 2026 &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Advantage Energy, 14 décembre 2026. Clôture présumée le 11 janvier selon l’émetteur. Hors intérêts courus, frais et impôt. Les barres partent de zéro.</p>
<p>Un choix anticipé conditionnel préserve la débenture si la transaction ne se conclut pas, puisque l’avis de conversion devient caduc. En cas de choix inconditionnel, le porteur reçoit irrévocablement des actions au taux de conversion initial si l’arrangement échoue, sans actions compensatoires. Il est alors exposé au cours en vigueur. Le montant de 929,36 $ illustre la valeur au prix proposé et ne prédit pas le cours en cas d’échec.</p>
<p>L’émetteur prévoit actuellement que la période de conversion s’ouvrira le 23 décembre. Il situe la date limite prévue pour un choix anticipé au 6 janvier à 16 h, heure de Calgary, sous réserve de la date de clôture effective. La période pourrait prendre fin le 11 février si la transaction et l’offre suivent l’échéancier envisagé. Les débentures sont inscrites au nom d’un prête-nom de la CDS. Les propriétaires véritables transmettent généralement leurs instructions à leur courtier ou à un autre intermédiaire. L’avis ne prévoit aucune heure limite uniforme chez les courtiers.</p>
<p>La période de calcul des intérêts varie selon l’option. L’écart de 56,72 $ compare les sommes relatives au capital avant intérêts, frais et impôt. Au moment de faire un choix, vérifiez les instructions que l’intermédiaire peut traiter et les titres ou sommes dus pour chaque scénario. Les modalités de l’avis et l’échéancier de l’intermédiaire régissent la décision.</p>
<h2>Sources</h2><ul><li><a href="https://www.advantageog.com/investors/newsreleases/article?id=122777">Advantage Energy, Dépôt de la circulaire de sollicitation de procurations, 14 décembre 2026</a></li><li><a href="https://www.advantageog.com/investors/newsreleases/article?id=122778">Advantage Energy, Avis sur les débentures et la conversion compensatoire, 14 décembre 2026</a></li></ul>',
  '<p>Vérifiez auprès du courtier ses délais internes, le traitement des intérêts et les titres que le porteur détiendrait si la transaction échoue.</p>',
  '',
  '[{"value":"1 056,72 $","label":"Conversion admissible par 1 000 $ si l’opération se conclut"},{"value":"1 000 $","label":"Offre liée au changement de contrôle avant intérêts"},{"value":"56,72 $","label":"Écart brut selon les hypothèses de l’émetteur"},{"value":"23 déc.","label":"Ouverture prévue de la période de conversion"}]',
  'market-186.jpg',
  'Une tête de puits de gaz au crépuscule évoque l’activité d’Advantage, dont l’acquisition touche différemment les actionnaires et les porteurs de débentures.',
  3,
  '2026-12-15T05:32:04',
  'ticker:AAV,entity:advantage-energy,theme:convertible-debt,theme:mergers-acquisitions',
  1,
  'Advantage Energy, Dépôt de la circulaire de sollicitation de procurations, 14 décembre 2026 — https://www.advantageog.com/investors/newsreleases/article?id=122777
Advantage Energy, Avis sur les débentures et la conversion compensatoire, 14 décembre 2026 — https://www.advantageog.com/investors/newsreleases/article?id=122778',
  '2026/12/15/advantage-debentures-make-whole-election'
);
