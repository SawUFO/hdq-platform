INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/09/fonds-moins-cher-frais-annuels-plus-eleves',
  'behaviour',
  'article',
  'Un fonds moins cher peut quand même afficher des frais annuels plus élevés',
  'Le premier rapport bonifié suit les sommes investies tout au long de l’année. Dans un exemple de transfert en décembre, un solde antérieur supérieur à environ 107 350 $ suffit pour que les frais déclarés dépassent le repère de 1 200 $.',
  '<p>Deux investisseurs peuvent terminer décembre avec 100 000 $ dans le même fonds moins coûteux et voir des frais annuels d’environ 1 119 $ et 1 339 $. Dans l’exemple de HDQ, l’écart vient des sommes investies avant le changement. C’est le premier élément à reconstituer si le rapport de 2026 semble contredire une baisse des frais.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Le 1er décembre, un client passe d’un fonds dont le ratio de frais est de 1,20 % à un fonds dont le ratio est de 0,25 %. Les deux taux sont annualisés. Le compte termine l’année à 100 000 $ dans le nouveau fonds. À ce solde et à ce taux, le coût annuel serait d’environ 250 $. Les frais des fonds inscrits au premier rapport bonifié pourraient tout de même dépasser les 1 200 $ qu’aurait coûtés l’ancien fonds sur 100 000 $ pendant douze mois.</p>
<p>Le bulletin de mise en œuvre de l’Organisme canadien de réglementation des investissements indique que les premiers rapports annuels bonifiés couvrent l’année se terminant le 31 décembre 2026. Les frais suivent les positions détenues pendant l’année, avec des approximations raisonnables permises. Ces frais sont intégrés aux rendements des fonds. Leur expression en dollars les rend plus visibles et permet de les lire avec les autres frais déclarés séparément. Le total couvre un périmètre plus large que le poste utilisé dans cet exemple.</p>
<h2>Le solde avant décembre change la comparaison</h2>
<p>HDQ a fixé la période de décembre à 31 jours, le solde à 100 000 $ et le ratio annualisé à 0,25 %. Seul le montant moyen détenu dans l’ancien fonds durant les 334 premiers jours varie. À 100 000 $, les frais annuels s’élèvent à environ 1 119 $. À 120 000 $, avant un retrait et un changement de fonds au début de décembre, ils atteignent environ 1 339 $. Les deux comptes terminent à 100 000 $ dans le même fonds. À soldes identiques, le ratio inférieur réduit les frais chaque jour où il s’applique.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">The past balance can reverse the expense comparison</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">$1,200</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">Fund expenses · CAD</span>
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
var margin = {left:70, right:24, top:18, bottom:46};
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
function fmt(v){ return String(Math.round(v)).replace(/\B(?=(\d{3})+(?!\d))/g, " "); }
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 9 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 3, s, "middle", 9, "#111111", "700"); }
var navy = "#1A3560", neutral = "#4A5568", green = "#397955", red = "#8A3030";
var muted = "#56585B", paleGreen = "#F0F6F0", paleRed = "#FCF5F4";
var gridGrey = "#D0D0D0";
function pos(v, min, max){return FLOOR-(v-min)*PH/(max-min);}
function across(v, min, max){return margin.left+(v-min)*PW/(max-min);}
function axisLabel(x,y,label){T(x,y,label,"middle",14,muted);}
function horizontal(ticks,y,formatter){ticks.forEach(function(v){
  L(margin.left,y(v),RIGHT,y(v),gridGrey,0.7);
  T(margin.left-9,y(v)+5,formatter(v),"end",13,muted);
});}

var d={"balances":[90000,100000,110000,120000],"expense":[1009.51,1119.32,1229.12,1338.93],"benchmark":1200,"after_switch_days":31,"before_switch_days":334,"year_end_balance":100000,"old_ratio":0.012,"new_ratio":0.0025,"crossing":107347.80439121756};

var x = function(v){return across(v,88000,124000);};
var y = function(v){return pos(v,900,1450);};
horizontal([900,1050,1200,1350],y,function(v){return "$"+fmt(v);});
L(margin.left,y(d.benchmark),RIGHT,y(d.benchmark),neutral,1, "5 4");
H2(margin.left+9,y(d.benchmark)-12,"Old fund at $100,000 all year","start",13,neutral,"600");
var pts=d.balances.map(function(v,i){return [x(v),y(d.expense[i])];});
Pa(pts.map(function(p,i){return (i?"L":"M")+p[0]+","+p[1];}).join(" "),navy,1.8);
pts.forEach(function(p,i){
 Ci(p[0],p[1],5,navy);
 H2(p[0],p[1]+(i<2?23:-13),"$"+fmt(d.expense[i]),"middle",14,navy,"700");
 axisLabel(p[0],FLOOR+23,"$"+fmt(d.balances[i]/1000)+"k");
});
var cross=x(d.crossing);
L(cross,y(d.benchmark),cross,FLOOR,neutral,.8,"3 4");
Ci(cross,y(d.benchmark),5,navy);
pill(cross,y(d.benchmark),"$107,348",19);
axisLabel((margin.left+RIGHT)/2,FLOOR+42,"Average value held before the switch");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Règles de l’OCRI et calcul illustratif de HDQ &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Les scénarios supposent tous 100 000 $ CA en décembre et un ratio de frais de 0,25 % après un changement de fonds le 1er décembre.</p>
<p>Le seuil est d’environ 107 348 $. Au-delà de ce solde moyen avant le changement, les 334 jours à 1,20 % et le coût réduit de décembre totalisent plus de 1 200 $. Un changement plus tôt, un autre écart de taux ou des soldes différents déplacent le seuil. Le calcul répartit des taux fixes sur 365 jours et exclut les frais du courtier, les écarts acheteur-vendeur, les impôts et les fluctuations de marché au cours de chaque période. Les approximations d’un courtier donné peuvent différer.</p>
<p>Pour isoler l’effet du changement, appliquez l’ancien ratio au même historique. Dans le scénario à 120 000 $, maintenir le taux de 1,20 % sur le solde de 100 000 $ en décembre aurait porté les frais annuels à près de 1 420 $. Le changement économise environ 81 $ sur 31 jours, même si le total de 1 339 $ dépasse le repère de 1 200 $ établi à solde constant. Les deux comparaisons répondent à des questions différentes.</p>
<h2>Deux chiffres à présenter au client</h2>
<p>Pour le passé, faites concorder la période du rapport, la date de l’opération et les soldes. Repérez l’effet du montant investi, du temps passé dans chaque fonds et du ratio de frais. Un transfert entre courtiers peut donner lieu à deux périodes de déclaration. Les relevés datés aident à reconstituer l’année, alors que le seul solde du 31 décembre masque la majeure partie de l’exposition aux frais dans cet exemple.</p>
<p>Pour la suite, appliquez le ratio actuel à un solde constant et présentez les frais récurrents de compte ou de conseil séparément. Les 250 $ supposent un solde et un ratio inchangés. Comme le relève <em>Investment Executive</em>, le rapport exclut aussi certains coûts de transaction, par exemple l’écart acheteur-vendeur d’un FNB. Ceux-ci peuvent influer sur l’intérêt du changement. Le poste historique indique ce que les positions détenues ont coûté pendant l’année.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www.asc.ca/-/media/ASC-Documents-part-1/Rule-Review/2025/07/Enhanced-Cost-Reporting-07-03-2025.pdf">OCRI, bulletin 25-0176, 3 juillet 2025, mise en œuvre et annexe D</a></li>
<li><a href="https://www.investmentexecutive.com/news/product/understanding-the-true-costs-of-canadian-etfs/">Investment Executive, analyse des coûts réels des FNB canadiens, 26 octobre 2026</a></li>
</ul>',
  '<p>Reconstituez les frais historiques à partir des positions et des dates, puis appliquez les deux ratios de frais au même historique de soldes. Présentez séparément le coût annualisé actuel pour montrer l’effet du changement et le coût attendu par la suite.</p>',
  '',
  '[{"value":"1 119 $","label":"Frais annuels des fonds avec un solde constant dans l’exemple"},{"value":"1 339 $","label":"Frais annuels avec un solde de 120 000 $ avant le changement"},{"value":"250 $","label":"Coût annualisé indicatif du placement de décembre"}]',
  'behaviour-181.jpg',
  'Deux plateaux de balance identiques et des piles de cales en laiton illustrent comment des placements de même valeur en fin d’année peuvent avoir des historiques de frais différents.',
  3,
  '2026-12-09T07:45:21',
  'entity:ciro,theme:fund-costs,theme:client-communication',
  1,
  'OCRI, bulletin 25-0176, 3 juillet 2025, mise en œuvre et annexe D — https://www.asc.ca/-/media/ASC-Documents-part-1/Rule-Review/2025/07/Enhanced-Cost-Reporting-07-03-2025.pdf | Investment Executive, analyse des coûts réels des FNB canadiens, 26 octobre 2026 — https://www.investmentexecutive.com/news/product/understanding-the-true-costs-of-canadian-etfs/',
  '2026/12/09/cheaper-fund-higher-dollar-expense-report'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/09/credit-remboursable-aidants-revenu-parent',
  'tax',
  'article',
  'Le crédit pour aidants pourrait valoir 1 260 $. Quand le gain tombe à 630 $ ou à zéro',
  'La proposition fédérale aiderait les aidants admissibles qui paient trop peu d’impôt pour utiliser tout le crédit. Le revenu de l’adulte à charge continuerait de déterminer le montant disponible.',
  '<p>Selon la proposition pour 2027, un aidant admissible qui n’a aucun impôt fédéral à réduire pourrait gagner environ 1 260 $ s’il soutient un parent ayant une déficience dont le revenu net est de 21 136 $, environ 630 $ à 25 636 $, et zéro à 30 137 $. Dans les mêmes situations, l’aidant qui peut déjà utiliser tout le crédit ne tirerait aucun gain de sa seule remboursabilité.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Deux personnes qui soutiennent un parent ayant une déficience peuvent avoir des dépenses semblables et bénéficier différemment de la proposition visant à rendre remboursable le crédit canadien pour aidant naturel. Si un aidant a 300 $ d’impôt fédéral que le crédit pourrait réduire et que celui-ci vaut environ 1 260 $, le régime non remboursable lui permettrait d’utiliser 300 $. La proposition lui permettrait de recevoir la valeur entière, entre réduction d’impôt et remboursement. Le gain lié à la remboursabilité serait d’environ 960 $.</p>
<p>Un autre aidant qui a assez d’impôt à payer pour absorber la totalité du crédit pourrait déjà utiliser les 1 260 $ avec les mêmes paramètres. La remboursabilité seule ne changerait rien à son avantage total. Sans impôt à réduire, l’aidant gagnerait la totalité du montant admissible, sous réserve du revenu de l’adulte à charge et de la loi définitive.</p>
<h2>Le revenu du parent fixe une limite distincte</h2>
<p>L’annexe budgétaire de Finances Canada donne un montant maximal de 9 001 $ pour 2027 à l’égard de certains adultes, dont un parent ayant une déficience. Ce montant est multiplié par le taux fédéral d’imposition des particuliers le plus bas, soit 14 % dans cette comparaison. L’assiette de 9 001 $ diminue d’un dollar pour chaque dollar de revenu net du parent au-delà de 21 136 $. À 25 636 $, il reste une assiette de 4 501 $, soit 630,14 $ d’allègement fédéral. Si l’aidant a 300 $ d’impôt à réduire, il gagne alors environ 330 $ grâce à la remboursabilité.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Refundability adds less as the parent’s income rises</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">$1,260</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">Incremental federal benefit · CAD</span>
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
var margin = {left:70, right:24, top:18, bottom:46};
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
function fmt(v){ return String(Math.round(v)).replace(/\B(?=(\d{3})+(?!\d))/g, " "); }
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 9 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 3, s, "middle", 9, "#111111", "700"); }
var navy = "#1A3560", neutral = "#4A5568", green = "#397955", red = "#8A3030";
var muted = "#56585B", paleGreen = "#F0F6F0", paleRed = "#FCF5F4";
var gridGrey = "#D0D0D0";
function pos(v, min, max){return FLOOR-(v-min)*PH/(max-min);}
function across(v, min, max){return margin.left+(v-min)*PW/(max-min);}
function axisLabel(x,y,label){T(x,y,label,"middle",14,muted);}
function horizontal(ticks,y,formatter){ticks.forEach(function(v){
  L(margin.left,y(v),RIGHT,y(v),gridGrey,0.7);
  T(margin.left-9,y(v)+5,formatter(v),"end",13,muted);
});}

var d={"income":[21136,25636,27994.142857,30137],"rate":0.14,"threshold":21136,"max_base":9001,"no_room":[1260.14,630.14,300.0,0],"room_300":[960.14,330.14,0.0,0],"full_room":[0,0,0,0]};

var x=function(v){return across(v,20000,31000);};
var y=function(v){return pos(v,0,1450);};
horizontal([0,300,600,900,1200],y,function(v){return "$"+fmt(v);});
function path(vals){return vals.map(function(v,i){return (i?"L":"M")+x(d.income[i])+","+y(v);}).join(" ");}
Fp(path(d.no_room)+" L"+x(d.income[0])+","+y(0)+" Z",green,.13);
Pa(path(d.no_room),green,1.8);
Pa(path(d.room_300),navy,1.8,"5 3");
Pa(path(d.full_room),neutral,1.2);
Ci(x(d.income[0]),y(d.no_room[0]),5,green);
pill(x(d.income[0])+100,y(d.no_room[0]),"$1,260",-9);
H2(x(d.income[1])+10,y(d.no_room[1])-15,"No tax room","start",14,green,"700");
H2(x(d.income[1])+10,y(d.room_300[1])+34,"$300 tax room","start",14,navy,"700");
H2(RIGHT-6,y(0)-8,"Enough tax room: $0","end",13,neutral,"600");
[21136,25636,30137].forEach(function(v){axisLabel(x(v),FLOOR+23,"$"+fmt(v));});
axisLabel((margin.left+RIGHT)/2,FLOOR+42,"Parent’s net income");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Finances Canada, budget de 2026 · scénarios de HDQ &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Exemple d’un parent adulte, paramètres proposés pour 2027. Le gain correspond à la portion du crédit que l’aidant ne pouvait pas utiliser. Montants arrondis au dollar près.</p>
<p>À 30 137 $, le revenu du parent dépasse le seuil de 9 001 $ et épuise l’assiette. Les trois aidants de l’exemple arrivent à zéro, quel que soit leur impôt fédéral. Le graphique utilise les paramètres de 2027 des deux côtés pour isoler l’effet de la remboursabilité de celui de l’indexation. Des dépenses de proche aidance identiques peuvent donc produire des résultats différents.</p>
<p>Pour l’aidant qui dispose de 300 $ d’impôt à réduire, le gain additionnel tombe à zéro lorsque le revenu net parental atteint environ 27 994 $. Le crédit lui-même s’épuise à 30 137 $. Cet écart d’environ 2 143 $ sépare le point où la remboursabilité cesse de procurer un gain du point où le crédit disparaît.</p>
<h2>Le lien familial et l’année d’imposition comptent</h2>
<p>L’exemple suppose une demande admissible à l’égard d’un parent adulte, au montant supérieur, sans autre demande à l’égard de la même personne qui modifierait le calcul. Pour un conjoint ou une personne à charge admissible, un montant inférieur et un supplément peuvent interagir avec un crédit connexe. Finances Canada prévoit aussi une règle distincte pour les enfants de moins de 18 ans ayant une déficience. Ces situations exigent de revoir l’admissibilité et l’ordre d’application.</p>
<p>Le budget propose la mesure pour 2027 et les années suivantes. Le régime non remboursable s’applique en 2026. La déclaration de 2026 se produit normalement en 2027, tandis qu’une demande pour 2027 se règle habituellement dans la déclaration produite en 2028. Les exemples excluent les crédits provinciaux et autres mesures. Les deux données à estimer sont le revenu net du parent et l’impôt fédéral que l’aidant pourra effectivement réduire après les autres crédits applicables.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www.budget.canada.ca/2026/report-rapport/tm-mf-en.html">Finances Canada, mesures fiscales du budget de 2026, crédit canadien pour aidant naturel, 5 novembre 2026</a></li>
<li><a href="https://www.pwc.com/ca/en/services/tax/budgets/2026/2026-federal-budget-analysis.html">PwC Canada, analyse du budget fédéral de 2026, crédit canadien pour aidant naturel</a></li>
<li><a href="https://www.budget.canada.ca/2026/report-rapport/chap3-en.html">Finances Canada, budget de 2026, chapitre 3, proposition de rendre le crédit remboursable</a></li>
</ul>',
  '<p>Pour une demande admissible à l’égard d’un parent adulte, estimez séparément le revenu net du parent et l’impôt fédéral que l’aidant peut réduire. Le premier fixe le crédit disponible. Le second détermine le gain que la remboursabilité proposée pourrait procurer dans la déclaration de 2027.</p>',
  '',
  '[{"value":"1 260 $","label":"Allègement fédéral maximal dans l’exemple du parent adulte"},{"value":"21 136 $","label":"Seuil proposé de début de la réduction selon le revenu de la personne à charge"},{"value":"30 137 $","label":"Revenu qui ramène le crédit à zéro dans l’exemple de 2027"}]',
  'tax-181.jpg',
  'Une personne aide un parent âgé à ajuster la manche de son cardigan, illustrant le soutien familial visé par la proposition.',
  3,
  '2026-12-09T07:47:21',
  'entity:finance-canada,theme:caregiver-credit,theme:refundable-tax-credits',
  1,
  'Finances Canada, mesures fiscales du budget de 2026, crédit canadien pour aidant naturel, 5 novembre 2026 — https://www.budget.canada.ca/2026/report-rapport/tm-mf-en.html | PwC Canada, analyse du budget fédéral de 2026, crédit canadien pour aidant naturel — https://www.pwc.com/ca/en/services/tax/budgets/2026/2026-federal-budget-analysis.html | Finances Canada, budget de 2026, chapitre 3, proposition de rendre le crédit remboursable — https://www.budget.canada.ca/2026/report-rapport/chap3-en.html',
  '2026/12/09/refundable-caregiver-credit-parent-income-tax-room'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/09/revision-commerce-services-septembre-exportations',
  'economy',
  'article',
  'Services : l’excédent de septembre est devenu un déficit, creusé de 63 M$ en octobre',
  'La révision de décembre a amputé le solde des services de septembre de 818 millions de dollars. La baisse des exportations de services commerciaux et la hausse des importations de services de transport en expliquent la majeure partie.',
  '<p>Entre deux parutions de Statistique Canada, le solde des services du Canada en septembre est passé d’un excédent de 326 millions de dollars à un déficit de 492 millions. Les trois mois du troisième trimestre sont devenus déficitaires. En octobre, le déficit révisé s’est creusé de 63 millions seulement, l’amélioration des services commerciaux ayant largement compensé le recul des voyages.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Le 4 novembre, Statistique Canada indiquait que le Canada avait exporté 326 millions de dollars de plus de services qu’il en avait importé en septembre. La parution du 8 décembre chiffre le déficit du même mois à 492 millions. Cette révision de 818 millions représente treize fois le creusement de 63 millions entre septembre et octobre dans la série révisée.</p>
<p>La révision touche aussi juillet et août. Les tableaux de novembre indiquaient des excédents de 132 et de 451 millions de dollars, devenus des déficits de 540 et de 414 millions. En additionnant les trois mois sur la même base désaisonnalisée, l’excédent de 909 millions de la première parution devient un déficit de 1,446 milliard dans la seconde. Le déficit de juin, déjà présent, est passé de 136 à 447 millions.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Three months flipped into services deficits</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">−$818M</span>
<span style="font-size:13px;color:#8a3030;">&#9660; September revision</span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">Seasonally adjusted · CAD millions</span>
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
var margin = {left:64, right:24, top:18, bottom:46};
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
function fmt(v){ return String(Math.round(v)).replace(/\B(?=(\d{3})+(?!\d))/g, " "); }
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 9 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 3, s, "middle", 9, "#111111", "700"); }
var navy = "#1A3560", neutral = "#4A5568", green = "#397955", red = "#8A3030";
var muted = "#56585B", paleGreen = "#F0F6F0", paleRed = "#FCF5F4";
var gridGrey = "#D0D0D0";
function pos(v, min, max){return FLOOR-(v-min)*PH/(max-min);}
function across(v, min, max){return margin.left+(v-min)*PW/(max-min);}
function axisLabel(x,y,label){T(x,y,label,"middle",14,muted);}
function horizontal(ticks,y,formatter){ticks.forEach(function(v){
  L(margin.left,y(v),RIGHT,y(v),gridGrey,0.7);
  T(margin.left-9,y(v)+5,formatter(v),"end",13,muted);
});}

var d={"months":["Jun","Jul","Aug","Sep","Oct"],"before":[-136,132,451,326,null],"after":[-447,-540,-414,-492,-555],"quarter_revision":-2355,"september_revision":-818,"october_change":-63,"september_exports":[21373,20880],"september_imports":[21047,21372],"september_component_balances":{"commercial":[955,346],"travel":[815,834],"transport":[-1416,-1609],"government":[-29,-63]},"october_component_balances":{"commercial":631,"travel":540,"transport":-1655,"government":-71}};

var x=function(i){return margin.left+PW*(i+.5)/5;};
var y=function(v){return pos(v,-720,680);};
Rc(margin.left,y(0),PW,FLOOR-y(0),paleRed);
horizontal([-600,-300,0,300,600],y,function(v){return fmt(v);});
L(margin.left,y(0),RIGHT,y(0),neutral,1);
function bar(cx,v,c){Rc(cx-12,Math.min(y(0),y(v)),24,Math.abs(y(v)-y(0)),c);}
d.months.forEach(function(label,i){
 if(d.before[i]!==null){bar(x(i)-14,d.before[i],navy);}
 bar(x(i)+14,d.after[i],red);
 axisLabel(x(i),FLOOR+24,label);
});
T(margin.left+10,MT+12,"NOV. 4 RELEASE","start",13,navy,"700");
T(margin.left+151,MT+12,"DEC. 8 RELEASE","start",13,red,"700");
H2(x(3)-14,y(d.before[3])-11,"+326","middle",13,navy,"700");
H2(x(3)+14,y(d.after[3])+19,"−492","middle",13,red,"700");
pill(x(3)+7,y(-220),"−$818M",0);
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Statistique Canada, Le Quotidien · parutions du 4 nov. et du 8 déc. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Octobre figure uniquement dans la parution de décembre. Les autres mois permettent une comparaison entre les deux parutions.</p>
<h2>Les exportations de services commerciaux dominent la révision</h2>
<p>Pour septembre, les exportations totales ont été révisées à la baisse de 493 millions de dollars et les importations à la hausse de 325 millions. La plus forte correction individuelle est la baisse de 635 millions des exportations de services commerciaux, de 13,066 à 12,431 milliards. Une baisse de 25 millions de leurs importations en a absorbé une partie. D’après les soldes publiés, l’excédent commercial dans cette catégorie a diminué de 609 millions, passant de 955 à 346 millions.</p>
<p>Les importations de services de transport ont été revues à la hausse de 307 millions et les exportations de 113 millions. Le déficit du transport s’est creusé de 193 millions. Les services gouvernementaux ont affaibli le solde de 34 millions et les voyages l’ont amélioré de 19 millions. Les arrondis des séries publiées expliquent l’écart de 1 million entre la somme des composantes et la variation du total.</p>
<p>Statistique Canada indique que la révision annuelle intègre des données repères d’enquête et des renseignements des tableaux des ressources et des emplois jusqu’en janvier 2023. Les deux parutions permettent d’identifier les valeurs qui ont changé et de mesurer l’ampleur de ces changements. La note ne rattache pas chaque correction à une enquête ou à un ajustement précis. Les données repères ont d’abord été intégrées à la balance des paiements du 27 novembre. Le chiffre trimestriel des services de cette parution constitue une comparaison distincte. Les résultats ci-dessus reposent sur le même tableau mensuel dans deux parutions.</p>
<h2>En octobre, la faiblesse se concentre dans les voyages</h2>
<p>Dans la série de décembre, l’excédent des voyages a diminué de 294 millions de dollars à 540 millions. Statistique Canada attribue une partie de la baisse des exportations au recul des dépenses des voyageurs américains au Canada. L’excédent des services commerciaux a augmenté de 285 millions à 631 millions, alors que leurs importations reculaient. Les soldes des transports et des services gouvernementaux se sont détériorés de 46 et de 8 millions. Cette compensation explique pourquoi le solde global a si peu bougé malgré le recul des voyages.</p>
<p>La correction de 609 millions des services commerciaux explique environ 74 % de la révision du solde national de septembre. Dans les données révisées, les services commerciaux se sont toutefois améliorés de 285 millions en octobre pendant que les voyages se détérioraient de 294 millions. La première comparaison indique quelle information a le plus changé à propos de septembre. La seconde isole l’évolution du mois suivant.</p>
<p>Le <a href="/fr/2026/12/08/hdq-fil-8-decembre-2026">Dossier du jour du 8 décembre</a> de HDQ portait sur les moteurs, les pièces et les véhicules finis dans le commerce de marchandises. Ces flux éclairent un autre aspect de la demande américaine. Pour les services, conserver le premier chiffre de septembre comme point de départ attribuerait la majeure partie de la détérioration apparente au mauvais mois et risquerait de masquer la faiblesse des voyages propre à octobre.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261104/dq261104c-eng.pdf#page=5">Statistique Canada, commerce des services de septembre 2026, parution du 4 novembre, tableau 1, PDF, p. 5</a></li>
<li><a href="https://www.statcan.gc.ca/daily-quotidien/261104/dq261104c-eng.htm">Statistique Canada, commerce des services de septembre 2026, parution du 4 novembre, page d’archives</a></li>
<li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261208/dq261208b-eng.pdf#page=5">Statistique Canada, commerce des services d’octobre 2026, parution du 8 décembre, tableau 1, PDF, p. 5, et note de révision</a></li>
<li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261127/dq261127a-eng.htm">Statistique Canada, balance des paiements internationaux du troisième trimestre, 27 novembre</a></li>
</ul>',
  '<p>Recalculez les comparaisons de septembre en prenant la parution de décembre comme référence. Pour évaluer une exposition sectorielle, suivez séparément les soldes des voyages et des services commerciaux. Leurs mouvements d’octobre se compensent presque dans le total.</p>',
  '',
  '[{"value":"−818 M$","label":"Révision du solde des services en septembre"},{"value":"−2,355 G$","label":"Révision totale pour juillet à septembre dans la série mensuelle"},{"value":"−63 M$","label":"Variation d’octobre dans la parution de décembre"}]',
  'economy-181.jpg',
  'Une passerelle d’embarquement déserte évoque les services de voyage, dont le solde s’est détérioré en octobre dans la série révisée.',
  3,
  '2026-12-09T07:49:21',
  'entity:statistics-canada,theme:services-trade,theme:data-revisions',
  1,
  'Statistique Canada, commerce des services de septembre 2026, parution du 4 novembre, tableau 1, PDF, p. 5 — https://www150.statcan.gc.ca/n1/daily-quotidien/261104/dq261104c-eng.pdf#page=5 | Statistique Canada, commerce des services de septembre 2026, parution du 4 novembre, page d’archives — https://www.statcan.gc.ca/daily-quotidien/261104/dq261104c-eng.htm | Statistique Canada, commerce des services d’octobre 2026, parution du 8 décembre, tableau 1, PDF, p. 5, et note de révision — https://www150.statcan.gc.ca/n1/daily-quotidien/261208/dq261208b-eng.pdf#page=5 | Statistique Canada, balance des paiements internationaux du troisième trimestre, 27 novembre — https://www150.statcan.gc.ca/n1/daily-quotidien/261127/dq261127a-eng.htm',
  '2026/12/09/september-services-trade-revision-commercial-exports'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/09/boeuf-canadien-indonesie-permis-droits-janvier',
  'geo',
  'article',
  'Bœuf canadien : l’Indonésie s’engage sur les permis, puis réduit le droit le 1er janvier',
  'Pour une catégorie de bœuf congelé, l’accord prévoit un permis automatique dès décembre et une nouvelle baisse du droit en janvier. L’agrément des établissements, les certificats et les démarches de l’importateur comptent toujours dans un devis.',
  '<p>Pour le bœuf désossé congelé originaire du Canada, l’Indonésie s’engage à délivrer automatiquement et sans restriction saisonnière une autorisation d’importation depuis le 1er décembre. Pour une valeur en douane équivalant à 100 000 $ CA, le droit prévu passe de 4 000 $ en décembre à 3 000 $ en janvier. Les documents établissent les nouvelles conditions. Les délais réels d’approbation restent à vérifier.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Deux dispositions de l’accord commercial Canada–Indonésie peuvent changer la rentabilité d’une même commande. L’Indonésie s’est engagée à délivrer automatiquement, et sans restriction saisonnière, un permis d’importation ou une autorisation équivalente pour le bœuf désossé congelé originaire. L’accord est entré en vigueur le 1er décembre. Le droit recule ensuite d’un point de pourcentage le 1er janvier 2027. Une commande passée en décembre peut bénéficier de l’engagement sur les permis, tandis que le taux préférentiel dépend du moment de l’entrée.</p>
<p>La liste de l’Indonésie attribue à la ligne 0202.30.00 un taux de base de 5 % et la catégorie d’échelonnement NT1. L’annexe répartit la réduction en cinq étapes annuelles égales. Le premier taux s’applique du 1er au 31 décembre 2026. Les étapes suivantes commencent le 1er janvier de chaque année. Le taux passe de 4 % en décembre à 3 % en 2027, 2 % en 2028, 1 % en 2029 et zéro en 2030.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Beef duty steps down each January</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">4% → 3%</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">Originating goods · tariff line 0202.30.00</span>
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
function fmt(v){ return String(Math.round(v)).replace(/\B(?=(\d{3})+(?!\d))/g, " "); }
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 9 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 3, s, "middle", 9, "#111111", "700"); }
var navy = "#1A3560", neutral = "#4A5568", green = "#397955", red = "#8A3030";
var muted = "#56585B", paleGreen = "#F0F6F0", paleRed = "#FCF5F4";
var gridGrey = "#D0D0D0";
function pos(v, min, max){return FLOOR-(v-min)*PH/(max-min);}
function across(v, min, max){return margin.left+(v-min)*PW/(max-min);}
function axisLabel(x,y,label){T(x,y,label,"middle",14,muted);}
function horizontal(ticks,y,formatter){ticks.forEach(function(v){
  L(margin.left,y(v),RIGHT,y(v),gridGrey,0.7);
  T(margin.left-9,y(v)+5,formatter(v),"end",13,muted);
});}

var d={"calendar":["Dec \u201926","Jan \u201927","Jan \u201928","Jan \u201929","Jan \u201930"],"base":5,"rates":[4,3,2,1,0],"customs_value_cad_equivalent":100000,"duty_cad_equivalent":[4000,3000,2000,1000,0]};

var x=function(i){return margin.left+PW*(i+.5)/5;};
var y=function(v){return pos(v,0,5.8);};
horizontal([0,1,2,3,4,5],y,function(v){return v+"%";});
Rc(x(0)-35,MT,70,FLOOR-MT,paleGreen,.8);
L(margin.left,y(d.base),RIGHT,y(d.base),neutral,1,"5 4");
H2(RIGHT-6,y(d.base)-8,"5% staging base","end",13,neutral,"600");
var path="M"+x(0)+","+y(d.rates[0]);
d.rates.forEach(function(v,i){if(i){path+=" H"+x(i)+" V"+y(v);}});
path+=" H"+(RIGHT-12);
Pa(path,green,1.8);
d.rates.forEach(function(v,i){
 Ci(x(i),y(v),5,green);
 if(i!==1){H2(x(i)+10,y(v)-11,v+"%","start",14,green,"700");}
 axisLabel(x(i),FLOOR+24,d.calendar[i]);
});
pill(x(1)+4,y(3),"3%",23);
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">APEG Canada–Indonésie, annexe 2-A et liste tarifaire de l’Indonésie &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Taux préférentiels à partir d’un taux de base de 5 %. Le premier taux s’applique du 1er au 31 décembre 2026. Les étapes suivantes débutent le 1er janvier.</p>
<p>Pour une valeur en douane équivalant à 100 000 $ CA, la baisse de janvier représente 1 000 $ CA de droits de moins qu’en décembre, si l’envoi est admissible à la préférence. Le calcul isole le droit prévu à l’accord. Transport, entreposage frigorifique, dédouanement, taxes, change et modalités contractuelles peuvent faire évoluer le coût rendu. Le taux de base de 5 % sert de référence à l’échelonnement. Pour comparer la préférence à une autre option, il faut confirmer les taux effectivement offerts pour l’envoi.</p>
<p>L’économie de janvier représente 1 % de la valeur en douane selon ces hypothèses. Pour un envoi équivalant à 100 000 $ CA, l’importateur qui envisage une entrée plus tardive peut opposer seulement 1 000 $ CA d’économie aux coûts d’entreposage, de financement et aux conséquences contractuelles de l’attente. Au-delà de 1 000 $, la seule baisse du droit ne suffit plus à réduire le coût rendu.</p>
<h2>La délivrance automatique reste soumise à des exigences</h2>
<p>La disposition vise une liste précise de produits originaires dont fait partie cette ligne tarifaire. Les exigences de l’Agence canadienne d’inspection des aliments couvrent séparément les produits admissibles, l’agrément des établissements, la certification halal reconnue et les documents d’expédition. Le formulaire ACIA 1454 et l’annexe pour le bœuf doivent notamment afficher le numéro de recommandation d’importation. L’origine préférentielle et le droit d’expédier de la viande sont deux vérifications distinctes. La preuve d’origine ne démontre pas la conformité de l’établissement ou des documents d’expédition.</p>
<p>En décembre 2025, l’ACIA signalait déjà une ouverture plus large aux produits canadiens, notamment à davantage d’établissements admissibles. Certains gains d’accès ont donc précédé l’entrée en vigueur du traité. On ignore si le même acheteur disposait auparavant d’une autorisation équivalente toute l’année. HDQ n’a pas trouvé de dossiers comparables avant et après l’entrée en vigueur permettant de mesurer les délais d’approbation, la fréquence des retards ou l’évolution de la période de commande.</p>
<p>Le calendrier de l’accord permet de vérifier immédiatement un devis tarifaire. Pour établir des délais de livraison, il reste à confirmer l’admissibilité de l’usine, la capacité de l’acheteur à documenter l’autorisation et le délai de dédouanement. Un contrat signé en décembre et une entrée en janvier peuvent donner des chiffres différents. Les modalités de vente et la formalité d’importation pertinente déterminent qui conserve l’économie.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www.international.gc.ca/trade-commerce/trade-agreements-accords-commerciaux/agr-acc/indonesia-indonesie/cepa-apeg/text-texte.aspx?lang=eng">Affaires mondiales Canada, APEG Canada–Indonésie, annexe 2-A, paragraphes 2, 5 et 9, et ligne 0202.30.00 de la liste tarifaire indonésienne</a></li>
<li><a href="https://www.canada.ca/en/global-affairs/news/2026/12/minister-sidhu-announces-entry-into-force-of-canada-indonesia-comprehensive-economic-partnership-agreement-creating-new-opportunities-for-canadian-.html">Affaires mondiales Canada, annonce d’entrée en vigueur, 1er décembre 2026</a></li>
<li><a href="https://inspection.canada.ca/en/exporting-food-plants-animals/food-exports/requirements-library/indonesia-meat-and-poultry">Agence canadienne d’inspection des aliments, exigences d’exportation de viande et de volaille vers l’Indonésie</a></li>
<li><a href="https://www.canada.ca/en/food-inspection-agency/news/2025/12/canada-secures-expanded-market-access-for-canadian-meat-products-following-ministerial-mission-to-indonesia.html">Agence canadienne d’inspection des aliments, annonce d’un accès élargi au marché, décembre 2025</a></li>
</ul>',
  '<p>Pour évaluer une exposition aux exportateurs ou importateurs de bœuf, vérifiez la date d’entrée prévue en Indonésie, la preuve d’origine et la partie qui bénéficie de l’économie de droits. Comparez le point tarifaire gagné en janvier aux coûts supplémentaires de l’attente.</p>',
  '',
  '[{"value":"0202.30.00","label":"Ligne tarifaire indonésienne du bœuf désossé congelé"},{"value":"4 %","label":"Taux préférentiel en décembre 2026"},{"value":"3 %","label":"Taux préférentiel à compter du 1er janvier 2027"},{"value":"0 %","label":"Taux préférentiel prévu à compter du 1er janvier 2030"}]',
  'geo-181.jpg',
  'Des emballages givrés de bœuf désossé dans une chambre froide illustrent le produit visé par les dispositions tarifaires et les permis indonésiens.',
  3,
  '2026-12-09T07:51:21',
  'entity:global-affairs-canada,entity:cfia,theme:indonesia,theme:trade-agreements',
  1,
  'Affaires mondiales Canada, APEG Canada–Indonésie, annexe 2-A, paragraphes 2, 5 et 9, et ligne 0202.30.00 de la liste tarifaire indonésienne — https://www.international.gc.ca/trade-commerce/trade-agreements-accords-commerciaux/agr-acc/indonesia-indonesie/cepa-apeg/text-texte.aspx?lang=eng | Affaires mondiales Canada, annonce d’entrée en vigueur, 1er décembre 2026 — https://www.canada.ca/en/global-affairs/news/2026/12/minister-sidhu-announces-entry-into-force-of-canada-indonesia-comprehensive-economic-partnership-agreement-creating-new-opportunities-for-canadian-.html | Agence canadienne d’inspection des aliments, exigences d’exportation de viande et de volaille vers l’Indonésie — https://inspection.canada.ca/en/exporting-food-plants-animals/food-exports/requirements-library/indonesia-meat-and-poultry | Agence canadienne d’inspection des aliments, annonce d’un accès élargi au marché, décembre 2025 — https://www.canada.ca/en/food-inspection-agency/news/2025/12/canada-secures-expanded-market-access-for-canadian-meat-products-following-ministerial-mission-to-indonesia.html',
  '2026/12/09/indonesia-frozen-beef-permit-tariff-calendar'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/09/groupe-dynamite-dividende-tresorerie-baux',
  'market',
  'article',
  'Le dividende spécial de Groupe Dynamite dépasse d’environ 74 M$ sa trésorerie d’octobre',
  'Le dividende de 2,05 $ par action représente environ 224 millions de dollars selon le nombre d’actions déclaré. Les flux de trésorerie ajustés pour le principal des baux et les remboursements de droits aident à évaluer la capacité du détaillant à reconstituer ses liquidités.',
  '<p>Selon le nombre d’actions au 31 octobre, le dividende spécial de Groupe Dynamite coûterait environ 223,5 millions de dollars, contre 149,7 millions de trésorerie à cette date. Sur neuf mois, le détaillant a généré 223,7 millions après les dépenses d’investissement et le principal net des baux, en retranchant les remboursements de droits reçus. L’écart indique la somme à comparer aux liquidités dégagées depuis octobre.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Groupe Dynamite indique qu’il financera son dividende spécial du 29 décembre à même ses liquidités disponibles. Il versera 2,05 $ sur chacune des deux catégories d’actions ordinaires. Les 88 615 622 actions à droits de vote multiples et les 20 423 574 actions à droit de vote subalterne en circulation au 31 octobre donnent un versement estimé de 223,53 millions de dollars. La trésorerie à cette date était de 149,70 millions, un écart de 73,83 millions. Le versement définitif dépendra du nombre d’actions à la date de clôture des registres, le 18 décembre.</p>
<p>Cet écart permet d’évaluer la capacité de payer sans emprunter. Chaque dollar que le détaillant souhaite conserver après le dividende exige un dollar de plus au-delà de l’écart d’octobre de 73,83 millions, en supposant l’absence d’autres sources de liquidités. Pour conserver un solde de 50 millions, il lui faudrait environ 124 millions de liquidités nettes depuis le 31 octobre. Ce coussin est une hypothèse illustrative, sans cible annoncée.</p>
<h2>Deux postes de trésorerie changent la comparaison</h2>
<p>Le communiqué du 8 décembre fait état de 264,1 millions de dollars de flux de trésorerie disponibles sur 39 semaines. Il soustrait 81,8 millions d’acquisitions d’immobilisations corporelles et incorporelles aux 345,9 millions de flux d’exploitation. L’état des flux classe séparément 23,2 millions de remboursements de principal sur les baux, après les incitatifs reçus, dans les activités de financement. En les retranchant, on arrive à 241,0 millions.</p>
<p>La note 7 indique que les 17,25 millions de dollars de remboursements de droits américains comptabilisés jusqu’en octobre avaient déjà été encaissés. En les retranchant, il reste 223,7 millions, une somme proche de la distribution ponctuelle estimée. La comparaison porte sur 39 semaines de flux et sur un versement à une date précise. Ces flux sont déjà pris en compte dans la trésorerie d’octobre après les rachats et les autres mouvements. Les ajouter au solde d’octobre les compterait deux fois.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">The payout exceeds the October cash balance</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">$73.8M</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">CAD millions</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function(){
var _cs = document.currentScript;
var NS = "http://www.w3.org/2000/svg";
function el(tag, attrs, txt){ var e = document.createElementNS(NS, tag); for (var k in attrs) e.setAttribute(k, attrs[k]); if (txt !== undefined) e.textContent = txt; return e; }
var FF = "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif";
var svg = document.createElementNS(NS, "svg");
svg.setAttribute("viewBox","0 0 680 340");
svg.setAttribute("width","100%");
var W = 680, H = 340;
var margin = {left:232, right:24, top:18, bottom:46};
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
function fmt(v){ return String(Math.round(v)).replace(/\B(?=(\d{3})+(?!\d))/g, " "); }
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 9 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 3, s, "middle", 9, "#111111", "700"); }
var navy = "#1A3560", neutral = "#4A5568", green = "#397955", red = "#8A3030";
var muted = "#56585B", paleGreen = "#F0F6F0", paleRed = "#FCF5F4";
var gridGrey = "#D0D0D0";
function pos(v, min, max){return FLOOR-(v-min)*PH/(max-min);}
function across(v, min, max){return margin.left+(v-min)*PW/(max-min);}
function axisLabel(x,y,label){T(x,y,label,"middle",14,muted);}
function horizontal(ticks,y,formatter){ticks.forEach(function(v){
  L(margin.left,y(v),RIGHT,y(v),gridGrey,0.7);
  T(margin.left-9,y(v)+5,formatter(v),"end",13,muted);
});}

var d={"cash":149.699,"payout":223.53035179999998,"gap":73.83135179999996,"after_lease_reported_fcf":240.95600000000002,"after_lease_and_refunds":223.709,"reported_fcf":264.108,"net_lease_principal":23.152,"tariff_refunds":17.247,"last_holiday":91.141,"last_holiday_working_capital":23.529};

var x=function(v){return across(v,0,290);};
[0,50,100,150,200,250].forEach(function(v){
 L(x(v),MT+19,x(v),FLOOR,gridGrey,0.6);
 axisLabel(x(v),FLOOR+23,"$"+v);
});
var rows=[
 ["October cash",d.cash,navy],
 ["Estimated dividend",d.payout,red],
 ["Reported free cash flow",d.reported_fcf,neutral],
 ["After leases and refunds",d.after_lease_and_refunds,green]
];
var ys=[60,110,190,240];
rows.forEach(function(row,i){
 var yy=ys[i];
 Rc(margin.left,yy,x(row[1])-margin.left,16,row[2]);
 T(margin.left-9,yy+12,row[0],"end",14,neutral,"600");
 T(x(row[1])+7,yy+12,"$"+row[1].toFixed(1),"start",13,row[2],"700");
});
L(margin.left,151,RIGHT,151,gridGrey,.8);
L(x(d.cash),97,x(d.payout),97,red,1);
L(x(d.cash),93,x(d.cash),100,red,1);
L(x(d.payout),93,x(d.payout),101,red,1);
pill(x(d.payout)+1,87,"$73.8M",0);
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">États intermédiaires et résultats du 8 déc. de Groupe Dynamite · calcul de HDQ &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Le dividende est estimé selon les actions en circulation au 31 octobre. Les deux dernières barres mesurent des flux sur 39 semaines. La trésorerie à la date du versement reste à vérifier.</p>
<p>L’ajustement tient compte du principal des baux après les incitatifs, selon le tableau des flux de financement. Le BAIIA après loyers de la société déduit plutôt l’amortissement des droits d’utilisation et les intérêts sur les baux, selon la comptabilité d’exercice. Combiner ce calcul avec les ajustements de trésorerie mélangerait les bases et risquerait de compter deux fois certains coûts d’occupation. Les obligations locatives à long terme ont augmenté de 140,6 millions à 584,9 millions entre janvier et octobre. La hausse décrit des engagements sur plusieurs périodes, distincts des décaissements de décembre.</p>
<h2>Ce que le trimestre des Fêtes doit générer</h2>
<p>Les prévisions de dépenses d’investissement de 100 à 110 millions de dollars pour l’exercice impliquent qu’il restait de 18,2 à 28,2 millions à dépenser après octobre si la société respecte la fourchette. Les stocks sont passés de 51,2 millions en janvier à 82,8 millions. L’écoulement des stocks et les échéances fournisseurs peuvent produire des liquidités très différentes d’ici le 29 décembre. Au 31 octobre, l’entreprise disposait d’une facilité de crédit renouvelable non utilisée de 325 millions, assujettie à ses conditions. La direction entend payer le dividende avec les liquidités disponibles.</p>
<p>Le trimestre des Fêtes précédent donne un ordre de grandeur. La différence entre les états annuels de l’exercice 2025 et les chiffres sur 39 semaines donne 127,9 millions de flux d’exploitation au quatrième trimestre. Après 26,4 millions d’investissements et 10,3 millions de principal net sur les baux, il restait 91,1 millions avant dividendes et rachats. Le dégagement du fonds de roulement représentait 23,5 millions des flux d’exploitation. Un résultat équivalent sur un trimestre entier couvrirait l’écart d’octobre et laisserait environ 17,3 millions, sous le coussin illustratif de 50 millions. Les ventes et la conversion en liquidités peuvent différer cette année. Le trimestre de comparaison comprend aussi des flux de janvier et couvre une période plus longue que celle qui se termine à la date de paiement.</p>
<p>Les états audités indiquent aussi qu’un dividende spécial de 252,4 millions a été versé le 29 décembre 2025. Sa trésorerie au 1er novembre 2025, de 253,8 millions, excédait ce versement de 1,4 million. Le dividende estimé cette année est inférieur de 28,9 millions, mais dépasse de 73,8 millions le solde de trésorerie mesuré à un moment comparable. L’écart ne mesure pas la trésorerie à la date de paiement. Il montre dans quelle mesure le versement actuel dépend davantage des mouvements de liquidités après la fin du trimestre.</p>
<p>Le solde d’octobre et l’état des flux sur 39 semaines ne donnent pas la trésorerie à la date du versement. Ils définissent la vérification à faire au prochain dépôt. Comparez les liquidités nettes générées d’ici le versement à l’écart initial de 73,8 millions, après les coûts d’occupation décaissés, les investissements et le fonds de roulement. Vérifiez séparément la marge disponible pour les 24 à 26 ouvertures de magasins prévues pour l’exercice. Une forte conversion des ventes des Fêtes en liquidités peut financer un versement important, mais une rotation plus lente des stocks peut réduire la capacité d’expansion.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://investors.groupedynamite.com/image/GDI_Q3_2026_Groupe_Dynamite_Inc-FS_EN.pdf">Groupe Dynamite, états financiers consolidés intermédiaires du T3 2026, flux de trésorerie et notes 7, 11, 14 et 22</a></li>
<li><a href="https://investors.groupedynamite.com/image/GDI_Q3_2026_Groupe_Dynamite_Inc-MDA_EN.pdf">Groupe Dynamite, rapport de gestion du T3 2026, dividende spécial et liquidités</a></li>
<li><a href="https://investors.groupedynamite.com/2026-12-08-GROUPE-DYNAMITE-REPORTS-STRONG-THIRD-QUARTER-FISCAL-2026-RESULTS-AS-THE-ELEVATION-OF-ITS-BRANDS-AND-REAL-ESTATE-MODEL-CONTINUE-TO-FUEL-GROWTH">Groupe Dynamite, résultats du 8 décembre 2026 et rapprochement des flux de trésorerie disponibles</a></li>
<li><a href="https://ceo.ca/api/sedar-document/GRGD-2026-04-01-audited-annual-financial-statements-english-8b1a.pdf#page=30">Groupe Dynamite, états financiers consolidés de l’exercice 2025 et tableau annuel des flux</a></li>
<li><a href="https://investors.groupedynamite.com/2025-12-09-GROUPE-DYNAMITE-DELIVERS-UNPRECEDENTED-Q3-RESULTS-ON-EXCEPTIONAL-31-6-COMPARABLE-STORE-SALES-GROWTH-1-AND-INCREASES-FULL-YEAR-GUIDANCE?asPDF=1#page=6">Groupe Dynamite, résultats du T3 2025 du 9 décembre, trésorerie au 1er novembre</a></li>
</ul>',
  '<p>Au prochain dépôt, rapprochez la trésorerie d’octobre de celle déclarée après le dividende. Vérifiez les variations du fonds de roulement de la période des Fêtes, le principal des baux, les dépenses d’investissement et l’utilisation du crédit avant d’évaluer la marge pour ouvrir des magasins.</p>',
  '',
  '[{"value":"223,5 M$","label":"Dividende estimé selon le nombre d’actions au 31 octobre"},{"value":"73,8 M$","label":"Excédent du dividende estimé sur la trésorerie du 31 octobre"},{"value":"223,7 M$","label":"Flux sur neuf mois après investissements et principal net des baux, hors remboursements de droits"},{"value":"325 M$","label":"Facilité de crédit renouvelable non utilisée au 31 octobre"}]',
  'market-181.jpg',
  'Un rideau de cabine d’essayage et un portant de vêtements en denim illustrent les locaux commerciaux loués qui sous-tendent l’expansion de Groupe Dynamite.',
  4,
  '2026-12-09T07:53:21',
  'entity:groupe-dynamite,entity:grgd,theme:dividends,theme:leases',
  1,
  'Groupe Dynamite, états financiers consolidés intermédiaires du T3 2026, flux de trésorerie et notes 7, 11, 14 et 22 — https://investors.groupedynamite.com/image/GDI_Q3_2026_Groupe_Dynamite_Inc-FS_EN.pdf | Groupe Dynamite, rapport de gestion du T3 2026, dividende spécial et liquidités — https://investors.groupedynamite.com/image/GDI_Q3_2026_Groupe_Dynamite_Inc-MDA_EN.pdf | Groupe Dynamite, résultats du 8 décembre 2026 et rapprochement des flux de trésorerie disponibles — https://investors.groupedynamite.com/2026-12-08-GROUPE-DYNAMITE-REPORTS-STRONG-THIRD-QUARTER-FISCAL-2026-RESULTS-AS-THE-ELEVATION-OF-ITS-BRANDS-AND-REAL-ESTATE-MODEL-CONTINUE-TO-FUEL-GROWTH | Groupe Dynamite, états financiers consolidés de l’exercice 2025 et tableau annuel des flux — https://ceo.ca/api/sedar-document/GRGD-2026-04-01-audited-annual-financial-statements-english-8b1a.pdf#page=30 | Groupe Dynamite, résultats du T3 2025 du 9 décembre, trésorerie au 1er novembre — https://investors.groupedynamite.com/2025-12-09-GROUPE-DYNAMITE-DELIVERS-UNPRECEDENTED-Q3-RESULTS-ON-EXCEPTIONAL-31-6-COMPARABLE-STORE-SALES-GROWTH-1-AND-INCREASES-FULL-YEAR-GUIDANCE?asPDF=1#page=6',
  '2026/12/09/groupe-dynamite-dividend-lease-cash-hurdle'
);
