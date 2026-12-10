INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/10/versement-hypothecaire-fixe-capital-hausse',
  'behaviour',
  'article',
  'Le versement hypothécaire peut rester stable pendant que le remboursement du capital chute de 42 %',
  'Dans une simulation de prêt à taux variable et à versements fixes, une hausse d’un quart de point fait passer la part du prochain mois complet consacrée au capital de 200 $ à environ 117 $.',
  '<p>Un ménage qui surveille uniquement son prélèvement bancaire pourrait passer à côté de l’essentiel de la hausse de mercredi. Sur un prêt hypothécaire à taux variable de 400 000 $ assorti d’un versement fixe de 1 700 $, une hausse d’un quart de point à partir de 4,50 % fait basculer environ 83 $ du capital vers les intérêts au cours du premier mois complet au nouveau taux.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Mercredi, la Banque du Canada a annoncé une hausse d’un quart de point de son taux cible du financement à un jour, à 2,75 %. Si le prêteur répercute intégralement la hausse sur un prêt hypothécaire à taux variable et à versements fixes, le premier changement peut se produire à l’intérieur même du versement. Le montant prélevé peut rester stable alors que la part affectée au capital diminue.</p>
<p>HDQ a mesuré cet effet sur un solde de 400 000 $ et un versement mensuel de 1 700 $. À un taux contractuel de 4,50 %, les intérêts mensuels de la simulation atteignent 1 500 $, ce qui laisse 200 $ pour le capital. À 4,75 %, les intérêts passent à environ 1 583 $ et la part du capital tombe à environ 117 $, une baisse d’environ 42 %. Le calcul divise le taux annuel par 12 et conserve le même solde de départ. Le relevé réel dépend du mode de calcul du prêteur, de la date d’entrée en vigueur et du solde.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Capital remboursé sur un même versement</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">Environ 117 $</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">$ CA par mois · simulation</span>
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
var margin = {left:68, right:24, top:18, bottom:46};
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
var d = {"rates":[4.5,4.75,5.0,5.1],"p":[200.0,116.67,33.33,0.0]}, lab = {"locale":"fr-CA"};
var navy = "#1A3560", neutral = "#4A5568", grey = "#56585B";
var green = "#397955", red = "#8A3030";
function n(a, p){ return a.toLocaleString(lab.locale, {minimumFractionDigits:p,maximumFractionDigits:p}); }
function cash(a){ return lab.locale === "fr-CA" ? n(a,0) + " $" : "$" + n(a,0); }
function pct(a, p){ return n(a,p) + (lab.locale === "fr-CA" ? " %" : "%"); }
function xsteps(i, count){ return margin.left + (i + .5) * PW / count; }

var yp = function(a){return FLOOR - a / 240 * (PH-22);};
var xp = function(a){return margin.left + 36 + (a - 4.5) / .6 * (PW-72);};
var pts = d.rates.map(function(rate,i){return [xp(rate),yp(d.p[i])];});
grid([0,50,100,150,200],yp);
ylab([0,50,100,150,200],yp,cash);
axes();
var profile = pts.map(function(p,i){return (i?"L":"M")+p[0]+" "+p[1];}).join(" ");
Fp(profile+" L"+pts[3][0]+" "+FLOOR+" L"+pts[0][0]+" "+FLOOR+" Z",navy,.12);
Pa(profile,navy,1.8);
pts.forEach(function(p,i){
  Ci(p[0],p[1],4.5,i===3?red:navy);
  T(p[0],FLOOR+24,pct(d.rates[i],2),"middle",15,grey);
  if (i!==1) H2(p[0],p[1]-11,cash(d.p[i]),"middle",16,neutral,"700");
});
pill(pts[1][0]-5,pts[1][1],cash(d.p[1]),-19);
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">ACFC et calcul hypothécaire de HDQ &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Quatre scénarios de taux sur un même solde initial de 400 000 $ et un versement mensuel de 1 700 $. Intérêts mensuels = solde × taux annuel ÷ 12.</p>

<h2>La marge avant le taux de déclenchement peut fondre</h2>
<p>À 5,00 %, le même calcul laisse à peine 33 $ pour le capital. À 5,10 %, les intérêts absorbent les 1 700 $. Chaque scénario repart du même solde. Il s’agit de points de sensibilité et le taux de déclenchement d’un contrat donné peut différer.</p>
<p>L’Agence de la consommation en matière financière du Canada distingue ce produit du prêt à taux variable dont les versements fluctuent. Lorsque le versement est fixe, le prêteur peut exiger une hausse du versement ou une autre mesure à l’approche du seuil prévu au contrat. Le traitement de tout intérêt impayé dépend également du contrat. Le ménage dont les versements sont rajustables verra plutôt la hausse dans le montant débité.</p>
<h2>La ligne à vérifier lors de la révision du dossier</h2>
<p>Le budget courant et le solde au renouvellement appellent deux vérifications. Un versement inchangé peut laisser le budget mensuel intact alors que le remboursement du capital ralentit par rapport aux projections. Pour refaire ces dernières, il faut connaître le calendrier de révision du taux, les modalités de calcul des intérêts et les hypothèses de remboursement anticipé. L’écart de 83 $ du premier mois ne suffit pas à prédire le choc au renouvellement.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www.bankofcanada.ca/2026/12/fad-press-release-2026-12-09/">Banque du Canada, décision sur le taux directeur du 9 décembre 2026</a></li>
<li><a href="https://www.canada.ca/en/financial-consumer-agency/services/mortgages/interest-on-mortgages.html">Agence de la consommation en matière financière du Canada, intérêts sur les hypothèques</a></li>
<li><a href="https://www.canada.ca/en/financial-consumer-agency/services/interest-rates-rise.html">Agence de la consommation en matière financière du Canada, gérer son argent lorsque les taux montent</a></li>
</ul>',
  '<p>Demandez la ventilation du dernier versement entre intérêts et capital, la date d’entrée en vigueur du nouveau taux et le seuil prévu au contrat. Vérifiez le prochain versement complet au nouveau taux, puis recalculez le solde au renouvellement selon les modalités du prêteur.</p>',
  '',
  '[{"value":"200 $","label":"Capital remboursé avant la hausse dans la simulation"},{"value":"117 $","label":"Capital remboursé après une hausse d’un quart de point, environ"},{"value":"5,10 %","label":"Taux auquel les intérêts absorbent le versement dans la simulation"}]',
  'behaviour-182.jpg',
  'Des tuyaux apparents dans un local technique résidentiel évoquent un changement de débit qui échappe au premier regard.',
  3,
  '2026-12-10T06:26:30',
  'entity:bank-of-canada,theme:mortgages,theme:client-communication',
  1,
  'Banque du Canada, décision sur le taux directeur du 9 décembre 2026 — https://www.bankofcanada.ca/2026/12/fad-press-release-2026-12-09/ | Agence de la consommation en matière financière du Canada, intérêts sur les hypothèques — https://www.canada.ca/en/financial-consumer-agency/services/mortgages/interest-on-mortgages.html | Agence de la consommation en matière financière du Canada, gérer son argent lorsque les taux montent — https://www.canada.ca/en/financial-consumer-agency/services/interest-rates-rise.html',
  '2026/12/10/fixed-mortgage-payment-principal-hike'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/10/ouverture-ferr-age-premier-retrait-minimal',
  'tax',
  'article',
  'Un choix à l’ouverture d’un FERR peut réduire le premier retrait minimal de 6 400 $',
  'Sur un solde de 500 000 $ au 1er janvier, retenir l’âge de 65 ans du conjoint plutôt que celui de 71 ans du titulaire ramène le retrait minimal illustré de 26 400 $ à 20 000 $.',
  '<p>Pour un client qui convertit son REER en décembre, c’est à la demande d’ouverture du FERR que se décide l’âge qui servira au calcul du minimum. Dans l’exemple de HDQ, un solde de 500 000 $ donne une marge de manœuvre de 6 400 $ la première année. Le choix laisse intacte la possibilité de retirer davantage.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Une personne qui atteint 71 ans en 2026 a jusqu’à la fin de l’année pour disposer de son REER qui arrive à échéance. Si elle ouvre un FERR, une ligne du formulaire initial peut influer sur ses liquidités pendant des années. L’Agence du revenu du Canada indique que le titulaire peut choisir l’âge de son époux ou conjoint de fait pour calculer le minimum. Le choix se fait à l’ouverture et ne peut ensuite être modifié pour ce fonds.</p>
<p>Il n’y a aucun retrait minimal obligatoire l’année d’ouverture. Pour un FERR ouvert en décembre, le premier minimum est dû en 2027. Le calcul repose sur la juste valeur marchande au 1er janvier et sur l’âge applicable au début de l’année. À 71 ans, le facteur ordinaire est de 5,28 %. À 65 ans, la formule applicable avant 71 ans donne 1 ÷ (90 − 65), soit 4,00 %. Sur le même solde de 500 000 $, les minimums atteignent respectivement 26 400 $ et 20 000 $.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Retrait minimal selon l’âge retenu</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">6 400 $</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">$ CA par an · solde de 500 000 $</span>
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
function fmt(v){ return String(Math.round(v)).replace(/\B(?=(\d{3})+(?!\d))/g, ","); }
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 9 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 3, s, "middle", 9, "#111111", "700"); }
var d = {"ages":[65,66,70,71,72],"min":[20000.0,20833.33,25000.0,26400,27000]}, lab = {"locale":"fr-CA","delta":"6 400 $"};
var navy = "#1A3560", neutral = "#4A5568", grey = "#56585B";
var green = "#397955", red = "#8A3030";
function n(a, p){ return a.toLocaleString(lab.locale, {minimumFractionDigits:p,maximumFractionDigits:p}); }
function cash(a){ return lab.locale === "fr-CA" ? n(a,0) + " $" : "$" + n(a,0); }
function pct(a, p){ return n(a,p) + (lab.locale === "fr-CA" ? " %" : "%"); }
function xsteps(i, count){ return margin.left + (i + .5) * PW / count; }

var xp = function(a){return margin.left + a / 32000 * PW;};
var ticks = [0,10000,20000,30000];
ticks.forEach(function(a){ L(xp(a),MT,xp(a),FLOOR,"#D0D0D0",.6);T(xp(a),FLOOR+23,cash(a),"middle",14,grey); });
var rows = d.ages.map(function(age,i){return MT + (i+.5)*PH/d.ages.length;});
d.ages.forEach(function(age,i){
  var y=rows[i], x=xp(d.min[i]), col=i===0?green:i===3?navy:neutral;
  T(margin.left-12,y+5,String(age),"end",16,grey);
  L(margin.left,y,x,y,col,i===0||i===3?2.5:1.3);
  Ci(x,y,4.8,col);
  T(x+10,y+5,cash(d.min[i]),"start",15,col,"700");
});
var xa=xp(d.min[0]), xb=xp(d.min[3]), y=MT+5;
L(xa,y,xb,y,neutral,1,"3,3");
pill(xb+2,y,lab.delta,0);
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Facteurs prescrits de l’ARC et calculs de HDQ &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">FERR ordinaire nouvellement ouvert. Montants arrondis au dollar. Le facteur dépend de l’âge en années complètes au début de 2027.</p>

<h2>La souplesse compte lorsque le minimum dépasse le retrait prévu</h2>
<p>Le choix réduit le retrait obligatoire de 6 400 $ la première année dans l’exemple. Un ménage qui prévoit retirer 30 000 $ pour ses dépenses peut le faire dans les deux cas. S’il prévoit plutôt retirer 22 000 $, le minimum le plus élevé l’oblige à retirer 4 400 $ de plus que prévu. Le minimum le plus bas lui permet de respecter son plan. L’écart porte sur les retraits bruts obligatoires. Les effets sur l’impôt ou les prestations dépendent du retrait réel et de la situation du ménage.</p>
<p>L’exemple suppose un FERR ordinaire nouvellement ouvert et retient les âges en années complètes au début de 2027. Si le titulaire a déjà 72 ans à cette date et utilise son propre âge, le facteur ordinaire est de 5,40 %. Il faut donc vérifier les dates de naissance et la juste valeur marchande au début de l’année. La désignation du conjoint à titre de bénéficiaire ou de rentier remplaçant constitue une décision distincte.</p>
<h2>La vérification précède la signature</h2>
<p>Comparez les retraits prévus du ménage aux deux minimums. Un plancher plus bas laisse la possibilité de retirer davantage quand un décaissement volontaire est pertinent, notamment les années où les autres revenus sont plus faibles. Vérifiez l’âge choisi sur la demande du contrat et conservez la confirmation de l’émetteur. La simulation dans un logiciel de planification financière ne vaut pas un choix auprès de l’émetteur.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/rrsps-related-plans/receiving-income-rrsp.html">Agence du revenu du Canada, recevoir un revenu d’un REER, choix à l’ouverture</a></li>
<li><a href="https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/registered-retirement-income-fund-rrif/receiving-income-a-rrif.html">Agence du revenu du Canada, recevoir un revenu d’un FERR, minimum annuel</a></li>
<li><a href="https://www.canada.ca/en/revenue-agency/services/tax/businesses/topics/completing-slips-summaries/t4rsp-t4rif-information-returns/payments/chart-prescribed-factors.html">Agence du revenu du Canada, facteurs prescrits pour les FERR ordinaires</a></li>
</ul>',
  '<p>Comparez les retraits envisagés pour 2027 et les autres revenus imposables selon les deux âges. Si le minimum inférieur change le plan, vérifiez le choix sur la demande d’ouverture et conservez la confirmation de l’émetteur.</p>',
  '',
  '[{"value":"26 400 $","label":"Retrait minimal sur 500 000 $ selon l’âge de 71 ans"},{"value":"20 000 $","label":"Retrait minimal sur 500 000 $ selon l’âge de 65 ans"},{"value":"6 400 $","label":"Écart entre les deux retraits obligatoires illustrés"}]',
  'tax-182.jpg',
  'Deux tranches de bois d’âges différents illustrent l’effet de l’âge retenu sur le retrait minimal d’un fonds de revenu de retraite.',
  3,
  '2026-12-10T06:28:30',
  'entity:cra,theme:rrif,theme:retirement-income',
  1,
  'Agence du revenu du Canada, recevoir un revenu d’un REER, choix à l’ouverture — https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/rrsps-related-plans/receiving-income-rrsp.html | Agence du revenu du Canada, recevoir un revenu d’un FERR, minimum annuel — https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/registered-retirement-income-fund-rrif/receiving-income-a-rrif.html | Agence du revenu du Canada, facteurs prescrits pour les FERR ordinaires — https://www.canada.ca/en/revenue-agency/services/tax/businesses/topics/completing-slips-summaries/t4rsp-t4rif-information-returns/payments/chart-prescribed-factors.html',
  '2026/12/10/rrif-opening-age-election-first-minimum'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/10/fed-taux-2027-revision-2029-inchange',
  'economy',
  'article',
  'La Fed relève d’un demi-point sa projection de taux pour 2027 et maintient celle de 2029',
  'Les projections médianes de mercredi indiquent une politique plus restrictive à court terme même si l’inflation de base devrait ralentir. La médiane de 2029 demeure à 3,6 %.',
  '<p>La hausse d’un quart de point de la Réserve fédérale ne résume pas la décision de mercredi. Entre septembre et décembre, la médiane des taux jugés appropriés par les participants pour la fin de 2027 est passée de 4,1 % à 4,6 %. Celle de 2029 reste à 3,6 %. La révision concerne surtout les placements et les dettes dont les conditions seront revues dès 2027.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Mercredi, le Comité fédéral de l’open market a relevé à l’unanimité la fourchette cible du taux des fonds fédéraux, qui passe à 4,00 %–4,25 %. Les projections qui accompagnent la décision bougent davantage pour la fin de l’an prochain que pour les années suivantes. La médiane du taux jugé approprié à la fin de 2027 s’est accrue d’un demi-point, de 4,1 % à 4,6 %. Celle de 2028 augmente de deux dixièmes, à 4,1 %. Celle de la fin de 2029 reste à 3,6 %.</p>
<p>Ce changement intervient alors qu’un ralentissement de l’inflation est attendu. Les projections de décembre situent la hausse de l’indice de prix des dépenses de consommation personnelle hors aliments et énergie à 2,7 % en 2027, contre 3,3 % en 2026. La prévision de 2027 dépasse néanmoins celle de septembre de deux dixièmes. Le taux de chômage médian projeté pour 2027 s’établit à 4,2 %, contre 4,1 % en septembre.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">La révision se concentre en 2027 et 2028</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">+0,5 pt</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">Taux des fonds fédéraux · médianes de fin d’année</span>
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
function fmt(v){ return String(Math.round(v)).replace(/\B(?=(\d{3})+(?!\d))/g, ","); }
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 9 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 3, s, "middle", 9, "#111111", "700"); }
var d = {"sep":[4.1,4.1,3.9,3.6],"dec":[4.1,4.6,4.1,3.6]}, lab = {"locale":"fr-CA","sep":"Septembre","dec":"D\u00e9cembre","delta":"+0,5 pt"};
var navy = "#1A3560", neutral = "#4A5568", grey = "#56585B";
var green = "#397955", red = "#8A3030";
function n(a, p){ return a.toLocaleString(lab.locale, {minimumFractionDigits:p,maximumFractionDigits:p}); }
function cash(a){ return lab.locale === "fr-CA" ? n(a,0) + " $" : "$" + n(a,0); }
function pct(a, p){ return n(a,p) + (lab.locale === "fr-CA" ? " %" : "%"); }
function xsteps(i, count){ return margin.left + (i + .5) * PW / count; }

var yp = function(a){return MT + 22 + (4.95 - a) / 1.55 * (PH-22);};
var xp = function(i){return xsteps(i,4);};
var ticks=[3.5,4,4.5];
grid(ticks,yp);ylab(ticks,yp,function(a){return pct(a,1);});axes();
var deltaX=xp(1);
L(deltaX,yp(d.sep[1]),deltaX,yp(d.dec[1]),red,1,"3,3");
function trace(a,col,dash){
 var profile=a.map(function(v,i){return (i?"L":"M")+xp(i)+" "+yp(v);}).join(" ");
 Pa(profile,col,1.8,dash);
 a.forEach(function(v,i){Ci(xp(i),yp(v),4,col);});
}
trace(d.sep,neutral,"5,4");trace(d.dec,navy);
d.dec.forEach(function(v,i){
 H2(xp(i),yp(v)-12,pct(v,1),"middle",16,navy,"700");
 if(d.sep[i]!==v) H2(xp(i),yp(d.sep[i])+22,pct(d.sep[i],1),"middle",14,grey,"700");
 T(xp(i),FLOOR+23,String(2026+i),"middle",15,grey);
});
pill(deltaX+63,yp(4.38),lab.delta,0);
L(margin.left+5,MT+2,margin.left+28,MT+2,navy,1.8);
T(margin.left+34,MT+7,lab.dec,"start",15,navy);
L(margin.left+153,MT+2,margin.left+176,MT+2,neutral,1.8,"5,4");
T(margin.left+182,MT+7,lab.sep,"start",15,grey);
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Réserve fédérale, projections de décembre 2026, tableau 1 &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Médianes publiées, arrondies à une décimale. Chaque participant évalue la politique appropriée en fonction de ses hypothèses.</p>

<h2>La révision se concentre au milieu de la trajectoire</h2>
<p>Selon les médianes publiées en décembre, le taux de la fin de 2027 dépasse d’un point celui de la fin de 2029. En septembre, l’écart était de un demi-point. La révision se fait donc surtout sentir à l’horizon le plus rapproché. L’estimation distincte à plus long terme est passée de 3,2 % à 3,4 %. Elle répond à une autre question et ne se substitue pas à la projection inchangée pour l’année 2029.</p>
<p>En décembre, les projections de taux pour 2027 vont de 3,6 % à 4,9 %. Chaque participant s’appuie sur ses propres perspectives économiques et son appréciation de la politique appropriée. Les médianes de croissance, d’inflation et de taux peuvent provenir de personnes différentes. Le tableau ne permet donc pas de déduire comment un décideur donné réagirait à un chiffre d’inflation précis. Une médiane n’est pas non plus un rendement de marché ni une probabilité implicite.</p>
<h2>Deux horizons pour un portefeuille canadien</h2>
<p>Des liquidités en dollars américains à replacer l’an prochain et des obligations du Trésor à longue duration sont exposées à différentes parties de la courbe. Un scénario de politique plus restrictive en 2027 permet de tester la première exposition. Pour la seconde, il faut aussi formuler des hypothèses sur les rendements à long terme, la compensation pour l’inflation et la prime de terme. Les investisseurs canadiens non couverts sur leurs actifs américains assument par ailleurs un risque de change.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www.federalreserve.gov/newsevents/pressreleases/monetary20261209a.htm">Réserve fédérale, communiqué de politique monétaire du 9 décembre 2026</a></li>
<li><a href="https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20261209.htm">Réserve fédérale, projections économiques de décembre 2026, tableau 1 et notes</a></li>
</ul>',
  '<p>Distinguez les échéances de réinvestissement, de financement ou de couverture en dollars américains en 2027 de l’exposition obligataire à longue duration. Fondez les décisions d’exécution sur les rendements et taux à terme observés, et utilisez les projections révisées de la Fed pour bâtir un scénario conditionnel.</p>',
  '',
  '[{"value":"4,6 %","label":"Médiane de décembre pour le taux des fonds fédéraux à la fin de 2027"},{"value":"+0,5 pt","label":"Révision de la médiane de fin 2027 depuis septembre"},{"value":"3,6 %","label":"Médiane de fin 2029 dans les deux publications"}]',
  'economy-182.jpg',
  'Des voies ferrées qui bifurquent illustrent la façon dont les segments d’une trajectoire de taux peuvent évoluer différemment.',
  3,
  '2026-12-10T06:30:30',
  'entity:federal-reserve,theme:interest-rates,theme:inflation',
  1,
  'Réserve fédérale, communiqué de politique monétaire du 9 décembre 2026 — https://www.federalreserve.gov/newsevents/pressreleases/monetary20261209a.htm | Réserve fédérale, projections économiques de décembre 2026, tableau 1 et notes — https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20261209.htm',
  '2026/12/10/fed-2027-rate-revision-2029-unchanged'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/10/remise-surtaxe-acier-importateur-contrat',
  'geo',
  'article',
  'Le même acier peut entraîner un écart de surtaxe de 25 000 $ sur un envoi de 50 000 $',
  'La liste canadienne de remise exige parfois un importateur désigné, des caractéristiques précises et des contrats déterminés. La fiche du produit, à elle seule, peut laisser en jeu la moitié de la valeur de l’envoi.',
  '<p>Les modifications canadiennes du 7 décembre ajoutent un motif pour lequel deux soumissions portant sur le même acier peuvent diverger. L’annexe 2 peut réserver la remise à un importateur et à un contrat précis. Sur un envoi hypothétique de 50 000 $ entièrement assujetti à la surtaxe de 50 % liée aux contingents tarifaires, l’admissibilité peut représenter 25 000 $.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Finances Canada indique que les modifications en vigueur depuis le 7 décembre prévoient un allègement ciblé de la surtaxe de 50 % liée aux contingents tarifaires de l’acier. La liste consolidée, incorporée par renvoi au décret de remise, distingue les remises selon le produit, à l’annexe 1, de celles propres à certains importateurs, à l’annexe 2. La distinction peut toucher immédiatement une entreprise qui établit un prix à partir d’intrants importés.</p>
<p>L’article 214 de l’annexe 2 décrit un tube sans soudure dont la nuance, la spécification et la plage de diamètres extérieurs sont précisées. Il associe ce produit à un compte d’importateur particulier et à une liste de contrats. L’article 215 vise des diamètres plus grands pour la même nuance et la même spécification, avec les mêmes contrats. Un tube peut correspondre à la description physique sans que son importateur ou son contrat corresponde à la ligne.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Surtaxe sur l’acier avec et sans remise</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">25 000 $</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">$ CA · importation hypothétique</span>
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
var margin = {left:78, right:24, top:18, bottom:46};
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
var d = {"surtax":[0,25000]}, lab = {"locale":"fr-CA","cols":["Remise int\u00e9grale","Aucune remise"]};
var navy = "#1A3560", neutral = "#4A5568", grey = "#56585B";
var green = "#397955", red = "#8A3030";
function n(a, p){ return a.toLocaleString(lab.locale, {minimumFractionDigits:p,maximumFractionDigits:p}); }
function cash(a){ return lab.locale === "fr-CA" ? n(a,0) + " $" : "$" + n(a,0); }
function pct(a, p){ return n(a,p) + (lab.locale === "fr-CA" ? " %" : "%"); }
function xsteps(i, count){ return margin.left + (i + .5) * PW / count; }

var yp = function(a){return FLOOR - a / 31000 * PH;};
var ticks=[0,5000,10000,15000,20000,25000];
grid(ticks,yp);ylab(ticks,yp,cash);axes();
var x0=xsteps(0,2), x1=xsteps(1,2);
Rc(x1-51,yp(25000),102,FLOOR-yp(25000),"#FCF5F4");
Rc(x1-40,yp(d.surtax[1]),80,FLOOR-yp(d.surtax[1]),red,.9);
L(x1-40,yp(d.surtax[1]),x1+40,yp(d.surtax[1]),red,1.6);
Ci(x0,FLOOR,5,green);
H2(x0,FLOOR-13,cash(d.surtax[0]),"middle",17,green,"700");
pill(x1+44,yp(d.surtax[1]),cash(d.surtax[1]),-12);
lab.cols.forEach(function(s,i){T(xsteps(i,2),FLOOR+24,s,"middle",16,grey);});
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Finances Canada, remise liée aux contingents tarifaires de l’acier et calcul de HDQ &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Valeur en douane de 50 000 $ entièrement assujettie à la surtaxe de 50 % avant remise. Les autres droits, frais et allègements sont exclus.</p>

<h2>De la soumission au dédouanement</h2>
<p>HDQ a appliqué la surtaxe de 50 % à une valeur en douane hypothétique de 50 000 $. Si tout l’envoi est par ailleurs assujetti, une remise intégrale ramène cette composante à zéro, alors qu’une importation sans remise entraîne 25 000 $ de surtaxe. Un changement de fournisseur qui modifie l’importateur officiel peut donc modifier le coût même si l’acier respecte les mêmes critères physiques. Les autres allègements, les contingents disponibles, les règles d’origine et les autres droits peuvent modifier le coût réel à l’arrivée. Le calcul isole cette surtaxe et suppose qu’il n’existe aucune autre remise.</p>
<p>Les conditions varient selon l’article. L’article 216 précise notamment le compte d’importateur, des exigences relatives aux fournisseurs du secteur automobile, la nuance et le diamètre du fil, ainsi qu’une période se terminant le 31 mai 2027. Finances Canada précise aussi que l’acier visé originaire du Canada, des États-Unis ou du Mexique est exclu de la mesure de contingentement. Le pays d’expédition peut différer du pays d’origine aux fins douanières.</p>
<h2>Une hypothèse de trésorerie qui se vérifie</h2>
<p>Sur le plan financier, il faut distinguer l’admissibilité documentée, la demande en cours et un prix établi en supposant que la remise sera accordée. Ces trois situations peuvent mener à la même marge finale dans un modèle tout en entraînant des besoins de liquidité différents. La liste officielle indique la version, ce qui permet de rapprocher celle utilisée au moment de la soumission des pièces douanières.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www.canada.ca/en/department-finance/programs/international-trade-finance-policy/canadas-tariff-responses/tariff-relief-canadian-importing-steel-products-trq.html">Finances Canada, allègement lié aux contingents tarifaires de l’acier, mise à jour du 8 décembre 2026</a></li>
<li><a href="https://www.canada.ca/en/department-finance/programs/international-trade-finance-policy/canadas-tariff-responses/tariff-relief-canadian-importing-steel-products-trq/remission-list-importation-certain-steel-goods.html">Finances Canada, liste de remise incorporée par renvoi et historique des versions</a></li>
<li><a href="https://www.canada.ca/en/department-finance/programs/international-trade-finance-policy/canadas-tariff-responses/tariff-relief-canadian-importing-steel-products-trq/remission-list-importation-certain-steel-goods/version-1.html">Finances Canada, liste de remise, version 1 du 3 décembre 2026, annexe 2, articles 214 à 216</a></li>
</ul>',
  '<p>Pour un emprunteur ou un propriétaire d’entreprise qui dépend de l’acier, demandez au courtier en douane l’article applicable, le compte d’importateur, l’origine et le bon de commande ou contrat correspondant. Conservez la surtaxe brute dans un scénario de trésorerie tant que la déclaration et le calendrier des décaissements demeurent incertains.</p>',
  '',
  '[{"value":"50 %","label":"Taux de surtaxe lié aux contingents cité par Finances Canada"},{"value":"25 000 $","label":"Exposition illustrée sur un envoi de 50 000 $ entièrement assujetti"},{"value":"7 déc.","label":"Entrée en vigueur des modifications"}]',
  'geo-182.jpg',
  'Des tubes d’acier usinés illustrent la précision des caractéristiques qui peuvent déterminer l’admissibilité à une remise.',
  3,
  '2026-12-10T06:32:30',
  'entity:finance-canada,theme:trade-policy,theme:steel-tariffs',
  1,
  'Finances Canada, allègement lié aux contingents tarifaires de l’acier, mise à jour du 8 décembre 2026 — https://www.canada.ca/en/department-finance/programs/international-trade-finance-policy/canadas-tariff-responses/tariff-relief-canadian-importing-steel-products-trq.html | Finances Canada, liste de remise incorporée par renvoi et historique des versions — https://www.canada.ca/en/department-finance/programs/international-trade-finance-policy/canadas-tariff-responses/tariff-relief-canadian-importing-steel-products-trq/remission-list-importation-certain-steel-goods.html | Finances Canada, liste de remise, version 1 du 3 décembre 2026, annexe 2, articles 214 à 216 — https://www.canada.ca/en/department-finance/programs/international-trade-finance-policy/canadas-tariff-responses/tariff-relief-canadian-importing-steel-products-trq/remission-list-importation-certain-steel-goods/version-1.html',
  '2026/12/10/steel-surtax-remission-importer-contract'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/10/dollarama-australie-ventes-baiia-comparaison',
  'market',
  'article',
  'L’Australie a fourni 53 % de la hausse des ventes de Dollarama au T2 et 11 % de celle du BAIIA',
  'La période correspondante ne comprenait que 13 jours de résultats australiens. La prochaine publication offrira une comparaison sur des trimestres complets et une meilleure lecture de la rentabilité de l’expansion.',
  '<p>Les taux de croissance de Dollarama au deuxième trimestre comparent deux périodes de consolidation de l’Australie de durées différentes. Selon le rapprochement sectoriel de HDQ, l’Australie a fourni 52,5 % de la hausse des ventes et 10,7 % de celle du BAIIA. Une comparaison sur des périodes de même durée permettra de mieux juger la marge et les résultats d’exploitation australiens.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Dans ses résultats de septembre, Dollarama faisait état d’une hausse de 17,6 % des ventes consolidées et de 11,0 % du BAIIA. Le trimestre comprenait l’ensemble des résultats australiens, contre seulement 13 jours un an plus tôt, après l’acquisition de The Reject Shop le 22 juillet 2025. La ventilation sectorielle permet de voir ce qui a alimenté la croissance publiée avant d’examiner les ventes et la rentabilité sur une base comparable.</p>
<p>HDQ a soustrait les 143,8 M$ de hausse des ventes au Canada de la progression consolidée d’environ 302,8 M$. L’Australie représente les 159,0 M$ restants, soit 52,5 %. Le même calcul pour le BAIIA attribue 57,7 M$ de hausse au Canada et 6,9 M$ à l’Australie sur les 64,6 M$ de progression consolidée. La part australienne atteint ainsi 10,7 %. Ces proportions décrivent la composition de la croissance publiée. Elles ne mesurent pas la croissance interne du secteur australien.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Part australienne de la hausse au T2</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">52,5 % et 10,7 %</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">Dollarama · apport sectoriel publié</span>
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
var margin = {left:104, right:24, top:18, bottom:46};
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
var d = {"shares":[52.5,10.7]}, lab = {"locale":"fr-CA","metrics":["Ventes","BAIIA"],"other":"Canada","focus":"Australie"};
var navy = "#1A3560", neutral = "#4A5568", grey = "#56585B";
var green = "#397955", red = "#8A3030";
function n(a, p){ return a.toLocaleString(lab.locale, {minimumFractionDigits:p,maximumFractionDigits:p}); }
function cash(a){ return lab.locale === "fr-CA" ? n(a,0) + " $" : "$" + n(a,0); }
function pct(a, p){ return n(a,p) + (lab.locale === "fr-CA" ? " %" : "%"); }
function xsteps(i, count){ return margin.left + (i + .5) * PW / count; }

var xp=function(a){return margin.left + a/100*PW;};
[0,25,50,75,100].forEach(function(a){
  L(xp(a),MT+32,xp(a),FLOOR,"#D0D0D0",.6);
  T(xp(a),FLOOR+23,pct(a,0),"middle",13,grey);
});
d.shares.forEach(function(a,i){
 var y=MT+81+i*85,end=xp(a);
 T(margin.left-11,y+5,lab.metrics[i],"end",16,grey,"700");
 Rc(xp(0),y-12,end-xp(0),24,navy);
 Rc(end,y-12,RIGHT-end,24,neutral,.21);
 Ci(end,y,4,navy);
 if(i===0) pill(end+10,y,pct(a,1),-26);
 else H2(end+10,y+5,pct(a,1),"start",15,navy,"700");
});
Rc(margin.left+10,MT+3,14,8,navy);T(margin.left+30,MT+12,lab.focus,"start",15,grey);
Rc(margin.left+150,MT+3,14,8,neutral,.21);T(margin.left+170,MT+12,lab.other,"start",15,grey);
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Données sectorielles de Dollarama, T2 de l’exercice 2027, et calculs de HDQ &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">L’Australie a fourni 159,0 M$ CA de la hausse des ventes et 6,9 M$ CA de celle du BAIIA. Le trimestre de comparaison ne comprenait que 13 jours en Australie.</p>

<h2>Ce que change la comparaison du troisième trimestre</h2>
<p>La publication prévue ce matin porte sur la période du 3 août au 1er novembre 2026. Le nouveau trimestre et celui de l’exercice précédent se situent tous deux après l’acquisition de juillet 2025. Les périodes sont donc comparables sur le plan de la durée de consolidation. Les ventes, le BAIIA et le résultat d’exploitation du secteur pourront être comparés à des données couvrant un trimestre complet. Une hausse des ventes peut découler d’un réseau élargi, de la croissance des magasins comparables ou du change. Des périodes de même durée ne suffisent pas à séparer ces effets.</p>
<p>Au deuxième trimestre, la marge du BAIIA consolidé a reculé de 34,1 % à 32,2 %, tandis que celle du secteur canadien a progressé de 34,5 % à 34,9 %. Dollarama attribue principalement le recul consolidé à l’inclusion d’un trimestre complet de résultats australiens et à la marge plus faible de ce secteur par rapport à la période antérieure publiée. L’Australie a par ailleurs réduit de 0,05 $ le bénéfice dilué consolidé par action. Le BAIIA et le bénéfice net éclairent des aspects différents de la rentabilité, surtout quand les coûts de location, l’amortissement et le financement sont importants.</p>
<h2>Comment utiliser les chiffres du deuxième trimestre</h2>
<p>Les proportions de 52,5 % et de 10,7 % indiquent d’où venait la croissance publiée au trimestre précédent. Pour la nouvelle comparaison, examinez les ventes en monnaie locale si elles sont divulguées, puis le BAIIA et le bénéfice d’exploitation sectoriels, et enfin les investissements et l’avancement de la transformation du réseau. Dollarama comptabilise sa participation dans Dollarcity selon la méthode de la mise en équivalence. Les ventes de cette entreprise distincte n’entrent donc pas ligne par ligne dans les ventes consolidées.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www-prd.dollarama.com/en-CA/corp/news-release?id=122746">Dollarama, résultats du T2 de l’exercice 2027, 16 septembre 2026, données financières consolidées et sectorielles</a></li>
<li><a href="https://www.dollarama.com/en-CA/corp/news-release?id=122747">Dollarama, calendrier de publication du T3 de l’exercice 2027, 9 novembre 2026</a></li>
</ul>',
  '<p>Dans une révision de la position d’un client dans Dollarama, comparez le secteur australien au trimestre complet correspondant. Distinguez son apport aux ventes de son rendement d’exploitation et analysez séparément la participation mise en équivalence dans Dollarcity.</p>',
  '',
  '[{"value":"52,5 %","label":"Part australienne de la hausse publiée des ventes au T2"},{"value":"10,7 %","label":"Part australienne de la hausse publiée du BAIIA au T2"},{"value":"13 jours","label":"Période australienne incluse au T2 de l’exercice précédent"}]',
  'market-182.jpg',
  'Des rayons d’un magasin à bas prix illustrent les activités de détail qui seront comparées dans les prochains résultats.',
  3,
  '2026-12-10T06:34:30',
  'entity:dollarama,ticker:dol,theme:earnings,theme:retail',
  1,
  'Dollarama, résultats du T2 de l’exercice 2027, 16 septembre 2026, données financières consolidées et sectorielles — https://www-prd.dollarama.com/en-CA/corp/news-release?id=122746 | Dollarama, calendrier de publication du T3 de l’exercice 2027, 9 novembre 2026 — https://www.dollarama.com/en-CA/corp/news-release?id=122747',
  '2026/12/10/dollarama-australia-sales-ebitda-compare'
);
