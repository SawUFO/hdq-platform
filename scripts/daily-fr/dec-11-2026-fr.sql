INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/11/cpg-interets-courus-marge-assurance-depots',
  'behaviour',
  'article',
  'Un CPG de 98 000 $ peut dépasser le plafond d’assurance avant l’échéance',
  'À 4 % composé annuellement, un CPG admissible de deux ans peut dépasser de près de 6 000 $ le plafond actuel de 100 000 $ de la SADC à l’échéance.',
  '<p>Le capital placé peut sous-estimer la portion du CPG qui sera exposée plus tard. À 4 % composé annuellement, 98 000 $ deviennent 105 997 $ en deux ans. Pour vérifier la protection jusqu’à l’échéance, le conseiller peut partir de la valeur à l’échéance et y ajouter les autres dépôts admissibles de la même catégorie auprès de l’institution émettrice.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Un client qui limite chaque achat de CPG à 100 000 $ peut quand même se retrouver avec un montant au-delà du plafond d’assurance. La Société d’assurance-dépôts du Canada tient compte des intérêts dans le montant assuré. Pour un CPG de deux ans à 4 %, un capital initial de 98 000 $ laisse déjà trop peu de marge pour les intérêts qui s’accumuleront.</p>
<p>HDQ a calculé le solde à trois moments, en supposant que les intérêts sont composés annuellement et laissés dans le CPG. Le solde atteint 101 920 $ après un an et 105 996,80 $ à l’échéance. Sans faire de nouveau dépôt, le client passe d’une marge de 2 000 $ à un montant d’environ 6 000 $ au-delà du plafond. L’exemple applique les règles actuelles à un dépôt admissible auprès d’une institution membre de la SADC.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Les intérêts peuvent épuiser la marge sous le plafond</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">5 997 $</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">$ CA · soldes hypothétiques</span>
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
var margin = {left:82, right:34, top:24, bottom:55};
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
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 14 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 4.5, s, "middle", 14, "#111111", "700"); }

const d = {"principal":98000,"rate":0.04,"years":[0,1,2],"cap":100000}, labs = ["Souscription","1re année","Échéance"];
const fr = true, locale = fr ? "fr-CA" : "en-CA";
const navy="#1A3560", neutral="#4A5568", grey="#56585B", red="#8A3030", green="#397955";
function num(v,p){return v.toLocaleString(locale,{minimumFractionDigits:p,maximumFractionDigits:p});}
function cash(v,p){return fr?num(v,p)+" $":"$"+num(v,p);}
function signed(v){return (v<0?"−":"+")+num(Math.abs(v),1);}
function label(x,y,t){return T(x,y,t,"middle",15,grey);}
function tickLabels(ticks,y,fmt){ticks.forEach(v=>T(margin.left-7,y(v)+4,fmt?fmt(v):num(v,0),"end",13,grey));}

const vals = d.years.map(yr => d.principal * (1 + d.rate) ** yr);
const y = v => FLOOR - (v - 96000) / 12000 * (PH - 12);
const xx = i => 175 + i * 174;
const ticks = [96000, 100000, 104000, 108000];
Rc(margin.left, y(d.cap+300), PW, y(d.cap-300) - y(d.cap+300), "#FCF5F4");
grid(ticks, y);
tickLabels(ticks, y, u => fr ? num(u/1000,0) + " k$" : "$" + num(u/1000,0) + "k");
L(margin.left, y(d.cap), RIGHT, y(d.cap), red, 1, "4 4");
axes();
Pa(vals.map((v,i) => (i ? "L" : "M") + xx(i) + " " + y(v)).join(" "), navy, 1.8, "4 3");
vals.forEach((v,i) => {
  const x = xx(i), yv = y(v);
  Ci(x, yv, 5, i ? red : navy);
  label(x, FLOOR+27, labs[i]);
  if (i !== 2) H2(x, yv-13, cash(v,0), "middle", 15, neutral, "700");
});
pill(xx(2)+63, y(vals[2]), cash(vals[2],0), -13);

svg.setAttribute("role","img");
svg.setAttribute("aria-label","Les intérêts peuvent épuiser la marge sous le plafond");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Source : SADC et calculs de HDQ &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Exemple d’un CPG de deux ans à 4 %, dont les intérêts sont composés annuellement et laissés dans le placement. Aucun autre dépôt admissible dans la même catégorie auprès de l’émetteur.</p>
<h2>Partir du solde à l’échéance</h2>
<p>En divisant 100 000 $ par 1,04 au carré, on obtient un capital maximal d’environ 92 456 $. Arrondi au dollar inférieur, 92 455 $ demeure sous le plafond à l’échéance. Les autres dépôts admissibles et leurs intérêts réduisent cette marge. C’est l’institution qui émet le CPG qui compte, même si le client l’achète ailleurs. Pour un CPG acheté par l’entremise d’un courtier, il faut vérifier s’il est détenu au nom du client ou par l’intermédiaire d’un prête-nom, puis confirmer les règles de protection et de divulgation applicables.</p>
<p>Le budget de 2026 propose de porter le plafond à 250 000 $ et de supprimer la limite pour les dépôts admissibles dans les comptes enregistrés et libres d’impôt. Selon la SADC, ces changements ne sont pas encore en vigueur. D’ici là, un client qui compte sur la protection peut demander le capital et les intérêts courus par émetteur et par catégorie, ainsi que la destination des intérêts versés en cours de terme.</p>
<h2>Sources</h2>
<ul><li><a href="https://www.cdic.ca/depositors/videos-and-resources/faqs/">SADC, Foire aux questions</a></li><li><a href="https://www.cdic.ca/depositors/whats-covered/guaranteed-investment-certificates-gics/">SADC, Certificats de placement garanti</a></li><li><a href="https://www.budget.canada.ca/2026/report-rapport/anx3-fr.html">Finances Canada, Budget de 2026, annexe 3</a></li></ul>',
  '<p>Demandez la valeur à l’échéance et rapprochez-la des autres soldes admissibles de la même catégorie auprès de cette institution. Si le client souhaite protéger la totalité du solde, prévoyez la marge nécessaire pour les intérêts avant de souscrire ou de renouveler le CPG.</p>',
  '',
  '[{"value":"100 000 $","label":"Plafond actuel par catégorie assurée auprès d’une institution membre"},{"value":"5 997 $","label":"Solde approximatif au-delà du plafond à l’échéance"},{"value":"92 455 $","label":"Capital initial maximal en dollars entiers dans cet exemple"}]',
  'behaviour-183.jpg',
  'Un verre presque plein illustre la rapidité avec laquelle une petite addition peut épuiser la marge restante.',
  3,
  '2026-12-11T07:59:35',
  'theme:gics,theme:deposit-insurance,theme:client-communication',
  1,
  'SADC, Foire aux questions — https://www.cdic.ca/depositors/videos-and-resources/faqs/ | SADC, Certificats de placement garanti — https://www.cdic.ca/depositors/whats-covered/guaranteed-investment-certificates-gics/ | Finances Canada, Budget de 2026, annexe 3 — https://www.budget.canada.ca/2026/report-rapport/anx3-fr.html',
  '2026/12/11/gic-accrued-interest-deposit-insurance-headroom'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/11/celiapp-premier-retrait-ordre-deduction',
  'tax',
  'article',
  'Un premier retrait du CELIAPP peut fermer la fenêtre de déduction avant le 31 décembre',
  'Pour un acheteur qui dispose de 8 000 $ de droits de participation, cotiser au CELIAPP avant le premier retrait admissible peut préserver une déduction de 8 000 $.',
  '<p>Un acheteur qui conclut sa transaction en décembre peut encore avoir des droits de participation au CELIAPP et perdre la déduction si son premier retrait admissible précède la cotisation en espèces. À un taux marginal hypothétique de 30 %, l’ordre des opérations peut changer le résultat fiscal de 2 400 $. Il faut donc prévoir les dates de traitement de l’émetteur.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Pour un acheteur qui conclut sa transaction en décembre, le premier retrait admissible peut mettre fin à la période où une cotisation au CELIAPP donne droit à une déduction. Une cotisation en espèces effectuée avant ce retrait peut être déductible. Versé après, le même montant ne peut être déduit pour aucune année d’imposition, même si les deux opérations ont lieu avant le 31 décembre.</p>
<p>Prenons un acheteur admissible qui a déjà de l’argent dans le compte et qui dispose de 8 000 $ de droits de participation inutilisés. Il peut y cotiser 8 000 $ en espèces avant de retirer des fonds pour son achat. Si la totalité de la déduction s’applique à un taux marginal de 30 %, l’économie d’impôt hypothétique est de 2 400 $. Si le premier retrait admissible précède la cotisation, cette dernière ne donne droit à aucune déduction. Un transfert direct du REER au CELIAPP utilise aussi les droits de participation et ne crée aucune nouvelle déduction.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Le moment du premier retrait change la déduction</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">8 000 $</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">Déduction en $ CA · scénarios</span>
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
var margin = {left:82, right:34, top:24, bottom:55};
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
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 14 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 4.5, s, "middle", 14, "#111111", "700"); }

const d = {"cash":8000,"deductions":[8000,0,0],"rate":0.3}, labs = ["Cotisation avant","Cotisation après","Transfert REER"];
const fr = true, locale = fr ? "fr-CA" : "en-CA";
const navy="#1A3560", neutral="#4A5568", grey="#56585B", red="#8A3030", green="#397955";
function num(v,p){return v.toLocaleString(locale,{minimumFractionDigits:p,maximumFractionDigits:p});}
function cash(v,p){return fr?num(v,p)+" $":"$"+num(v,p);}
function signed(v){return (v<0?"−":"+")+num(Math.abs(v),1);}
function label(x,y,t){return T(x,y,t,"middle",15,grey);}
function tickLabels(ticks,y,fmt){ticks.forEach(v=>T(margin.left-7,y(v)+4,fmt?fmt(v):num(v,0),"end",13,grey));}

const v = d.deductions, x0 = 188, xx = a => x0 + a/8000 * 400;
const yy = i => 55 + 73*i;
[0,2000,4000,6000,8000].forEach(a => {
  L(xx(a), 26, xx(a), 229, "#D0D0D0", .6);
  label(xx(a), 250, cash(a,0));
});
v.forEach((a,i) => {
  const y = yy(i), color = i === 0 ? green : neutral;
  T(x0-14, y+5, labs[i], "end", 15, grey);
  if (a) L(x0,y,xx(a),y,color,1.8);
  Ci(xx(a),y,5,color);
  if (i) T(x0+14,y+5,cash(a,0),"start",15,neutral,"700");
});
pill(xx(v[0])+57,yy(0),cash(v[0],0),-18);

svg.setAttribute("role","img");
svg.setAttribute("aria-label","Le moment du premier retrait change la déduction");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Source : ARC et calculs de HDQ &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Chaque scénario suppose des droits de participation au CELIAPP de 8 000 $. Le transfert du REER est effectué avant le premier retrait admissible.</p>
<h2>Le traitement par l’émetteur détermine l’ordre des opérations</h2>
<p>L’ARC ne fixe aucune durée minimale de détention avant qu’un montant puisse servir à un retrait admissible. Les deux opérations peuvent donc se suivre de près, pourvu que l’émetteur comptabilise la cotisation et effectue le retrait dans le bon ordre. Si le retrait doit avoir lieu après la transaction, l’une des conditions est que l’habitation ait été acquise au plus 30 jours avant le retrait. L’acheteur doit aussi satisfaire aux autres conditions, notamment celles concernant l’entente écrite et la résidence principale, et remettre le formulaire RC725 à l’émetteur.</p>
<p>Avant la première demande de retrait, confirmez les droits inutilisés pour l’ensemble des CELIAPP du client et la provenance des fonds. Une cotisation en espèces effectuée en janvier ne peut pas être déduite pour l’année précédente. Pour un achat en décembre, la question est de savoir à quelles dates l’émetteur pourra traiter les deux opérations sans retarder le versement des fonds nécessaires à la transaction.</p>
<h2>Sources</h2>
<ul><li><a href="https://www.canada.ca/fr/agence-revenu/services/impot/particuliers/sujets/compte-epargne-libre-impot-achat-premiere-propriete/deductions-fiscales-cotisations-celiapp.html">ARC, Déductions fiscales pour les cotisations à un CELIAPP</a></li><li><a href="https://www.canada.ca/fr/agence-revenu/services/impot/particuliers/sujets/compte-epargne-libre-impot-achat-premiere-propriete/retraits-transferts-vos-celiapp.html">ARC, Retraits et transferts à partir de vos CELIAPP</a></li></ul>',
  '<p>Confirmez les droits inutilisés, la provenance des fonds et les dates de traitement avant que l’émetteur traite le premier formulaire RC725. Mettez la déduction potentielle en balance avec le besoin de fonds disponibles à la date de la transaction.</p>',
  '',
  '[{"value":"8 000 $","label":"Déduction possible si la cotisation admissible précède le retrait"},{"value":"0 $","label":"Déduction pour la même cotisation après le premier retrait admissible"},{"value":"2 400 $","label":"Écart fiscal hypothétique à un taux marginal de 30 %"}]',
  'tax-183.jpg',
  'Un rouleau et une toile de protection dans une pièce vide évoquent les travaux qui commencent après l’achat d’une première propriété.',
  3,
  '2026-12-11T08:01:35',
  'theme:fhsa,theme:first-home-purchase,theme:year-end-planning',
  1,
  'ARC, Déductions fiscales pour les cotisations à un CELIAPP — https://www.canada.ca/fr/agence-revenu/services/impot/particuliers/sujets/compte-epargne-libre-impot-achat-premiere-propriete/deductions-fiscales-cotisations-celiapp.html | ARC, Retraits et transferts à partir de vos CELIAPP — https://www.canada.ca/fr/agence-revenu/services/impot/particuliers/sujets/compte-epargne-libre-impot-achat-premiere-propriete/retraits-transferts-vos-celiapp.html',
  '2026/12/11/fhsa-first-withdrawal-deduction-order'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/11/actifs-etrangers-nets-revalorisation-troisieme-trimestre',
  'economy',
  'article',
  'Les variations de valeur expliquent 93 % du recul de 41,5 G$ des actifs étrangers nets du Canada',
  'Les prix du marché et les taux de change ont retranché 38,5 G$ de la position nette au troisième trimestre. Les opérations financières y ont ajouté 100 M$.',
  '<p>Les données de jeudi montrent une baisse des actifs étrangers nets, alors que les opérations financières ont légèrement amélioré la position. Ce détail change l’interprétation du recul pour un client qui y verrait un désengagement des investisseurs canadiens à l’étranger ou un retrait des investisseurs étrangers. Les deux côtés du bilan ont augmenté.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Les actifs étrangers nets du Canada ont diminué de 41,5 milliards de dollars au troisième trimestre. Les données publiées jeudi par Statistique Canada montrent le faible rôle des opérations financières dans ce mouvement. Celles-ci ont ajouté 100 millions de dollars à la position nette. Les prix du marché et les taux de change en ont retranché 38,5 milliards, soit environ 93 % du recul total.</p>
<p>HDQ a rapproché les deux côtés du bilan. Les variations des prix du marché ont augmenté la valeur des actifs internationaux de 32,0 milliards de dollars et celle des passifs de 58,6 milliards, entraînant une baisse nette de 26,6 milliards. Les taux de change ont retranché 20,3 milliards à l’actif et 8,4 milliards au passif, pour une baisse nette supplémentaire de 11,9 milliards. Les autres variations, qui comprennent notamment des reclassements et des changements de valeur des dérivés, ont retranché 3,1 milliards. Le bilan net s’est établi à 2 069 milliards de dollars en fin de trimestre.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Qu’est-ce qui a fait bouger les actifs étrangers nets?</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">−26,6 G$</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">G$ CA · T3 2026</span>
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
var margin = {left:82, right:34, top:24, bottom:55};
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
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 14 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 4.5, s, "middle", 14, "#111111", "700"); }

const d = {"transactions":0.1,"fx":-11.9,"prices":-26.6,"other":-3.1,"change":-41.5,"opening":2110.1,"closing":2068.6}, labs = ["Opérations","Taux de change","Prix du marché","Autres variations"];
const fr = true, locale = fr ? "fr-CA" : "en-CA";
const navy="#1A3560", neutral="#4A5568", grey="#56585B", red="#8A3030", green="#397955";
function num(v,p){return v.toLocaleString(locale,{minimumFractionDigits:p,maximumFractionDigits:p});}
function cash(v,p){return fr?num(v,p)+" $":"$"+num(v,p);}
function signed(v){return (v<0?"−":"+")+num(Math.abs(v),1);}
function label(x,y,t){return T(x,y,t,"middle",15,grey);}
function tickLabels(ticks,y,fmt){ticks.forEach(v=>T(margin.left-7,y(v)+4,fmt?fmt(v):num(v,0),"end",13,grey));}

const v = [d.transactions,d.fx,d.prices,d.other], x0 = 568;
const xx = a => x0 + a*11.6, yy = i => 53 + i*51;
[-30,-20,-10,0].forEach(a => {
  L(xx(a), 29, xx(a), 226, "#D0D0D0", a===0?1:.65);
  label(xx(a), 252, num(a,0));
});
v.forEach((a,i) => {
  const y=yy(i), pos=a>0, x=xx(a);
  T(195,y+5,labs[i],"end",15,grey);
  Rc(Math.min(x0,x),y-8,Math.abs(x-x0),16,pos?green:red);
  if (i!==2) H2(pos?x+12:x-9,y+5,signed(a),"start",15,pos?green:red,"700");
});
pill(x0-14,yy(2),signed(d.prices),0);

svg.setAttribute("role","img");
svg.setAttribute("aria-label","Qu’est-ce qui a fait bouger les actifs étrangers nets?");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Source : Statistique Canada, tableau 2 &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Les effets nets correspondent aux variations de l’actif moins celles du passif. Les quatre composantes de Statistique Canada totalisent un recul de 41,5 G$.</p>
<h2>Des flux bruts positifs peuvent coïncider avec un recul de la position nette</h2>
<p>Les résidents canadiens ont acquis 40,0 milliards de dollars d’actifs étrangers sur une base nette, et les emprunts auprès de l’étranger ont ajouté 39,9 milliards aux passifs du Canada. Le résultat net est la différence entre les deux. Ce quasi-équilibre masque des mouvements importants, dont des opérations qui ont réduit de 7,0 milliards les avoirs canadiens en actions étrangères et en parts de fonds, et ajouté 12,7 milliards en titres de créance étrangers.</p>
<p>Les effets des devises étaient asymétriques. Les monnaies étrangères représentaient 97,3 % des actifs internationaux du Canada et 35,1 % de ses passifs. Cette différence éclaire l’exposition du pays. Chaque portefeuille a toutefois sa propre combinaison de devises, de titres et de couvertures. Pour éclairer une discussion sur la répartition de l’actif, le conseiller peut distinguer le rendement sur les marchés locaux, l’effet de conversion en dollars canadiens et les transactions réalisées avant de tirer des conclusions sur le comportement des investisseurs.</p>
<h2>Sources</h2>
<ul><li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261210/dq261210a-fra.htm">Statistique Canada, Bilan des investissements internationaux du Canada, T3 2026, 10 décembre</a></li><li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261210/t002a-fra.htm">Statistique Canada, tableau 2, rapprochement trimestriel</a></li></ul>',
  '<p>Utilisez les variations de la richesse extérieure nette comme point de départ pour analyser les contributions au rendement. Dans les rapports clients, distinguez le rendement des titres et l’effet de conversion des flux réellement enregistrés.</p>',
  '',
  '[{"value":"−41,5 G$","label":"Variation des actifs étrangers nets au T3"},{"value":"−38,5 G$","label":"Effet combiné des prix du marché et des taux de change"},{"value":"+0,1 G$","label":"Contribution nette des opérations financières"}]',
  'economy-183.jpg',
  'Le reflet de deux bâtiments dans une même façade vitrée évoque les différences d’évaluation entre les deux côtés du bilan international du Canada.',
  3,
  '2026-12-11T08:03:35',
  'entity:statistics-canada,theme:international-investment,theme:currency-risk',
  1,
  'Statistique Canada, Bilan des investissements internationaux du Canada, T3 2026, 10 décembre — https://www150.statcan.gc.ca/n1/daily-quotidien/261210/dq261210a-fra.htm | Statistique Canada, tableau 2, rapprochement trimestriel — https://www150.statcan.gc.ca/n1/daily-quotidien/261210/t002a-fra.htm',
  '2026/12/11/net-foreign-assets-third-quarter-revaluation'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/11/macf-norvege-islande-seuil-annuel-commun',
  'geo',
  'article',
  'Dès janvier, un envoi de deux tonnes en Islande peut assujettir les 51 tonnes d’un importateur au MACF',
  'L’Union européenne, la Norvège et l’Islande appliqueront un seuil annuel commun de 50 tonnes par importateur à certains produits, dont le ciment, l’acier et l’aluminium visés.',
  '<p>La commande d’un exportateur canadien peut être inférieure au seuil du mécanisme carbone à elle seule, mais faire franchir la limite à l’acheteur une fois ses achats dans l’UE, en Norvège et en Islande cumulés. Dans un scénario de 51 tonnes, les obligations s’étendent aux importations visées de toute l’année. Le volume total de l’importateur peut alors peser davantage dans la négociation du prix que le poids du nouvel envoi.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>À compter du 1er janvier, un acheteur qui mesure son exposition au mécanisme d’ajustement carbone aux frontières (MACF) par destination peut ne pas voir le seuil venir. La Commission européenne indique que l’Union européenne, la Norvège et l’Islande appliqueront conjointement l’exemption annuelle de 50 tonnes au ciment, aux engrais, à l’aluminium, au fer et à l’acier visés. La masse nette des marchandises visées est cumulée pour l’ensemble des codes de produit applicables, par importateur et par année civile.</p>
<p>HDQ a testé la règle pour un importateur établi dans l’UE qui fait entrer pour la première fois en 2027 des produits visés, à raison de 32 tonnes dans l’UE, de 17 en Norvège et de deux en Islande. Les deux premières commandes totalisent 49 tonnes. La dernière porte le total à 51. Une fois le seuil dépassé, le règlement applique les obligations aux émissions intrinsèques des importations visées de toute l’année, soit les 51 tonnes dans ce scénario. Un total de 50 tonnes demeure admissible à l’exemption. L’électricité et l’hydrogène sont exclus de cette exemption fondée sur la masse.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Commandes d’un même importateur dans trois territoires douaniers</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">51 t</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">Tonnes nettes · scénario pour 2027</span>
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
var margin = {left:82, right:34, top:24, bottom:55};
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
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 14 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 4.5, s, "middle", 14, "#111111", "700"); }

const d = {"eu":32,"norway":17,"iceland":2,"threshold":50,"cumulative":[32,49,51]}, labs = ["UE","Avec la Norvège","Avec l’Islande"];
const fr = true, locale = fr ? "fr-CA" : "en-CA";
const navy="#1A3560", neutral="#4A5568", grey="#56585B", red="#8A3030", green="#397955";
function num(v,p){return v.toLocaleString(locale,{minimumFractionDigits:p,maximumFractionDigits:p});}
function cash(v,p){return fr?num(v,p)+" $":"$"+num(v,p);}
function signed(v){return (v<0?"−":"+")+num(Math.abs(v),1);}
function label(x,y,t){return T(x,y,t,"middle",15,grey);}
function tickLabels(ticks,y,fmt){ticks.forEach(v=>T(margin.left-7,y(v)+4,fmt?fmt(v):num(v,0),"end",13,grey));}

const vals = d.cumulative, xx = i => 168 + i*175;
const y = v => FLOOR - (v/60)*(PH-12);
const ticks = [0,10,20,30,40,50,60];
grid(ticks,y); tickLabels(ticks,y); axes();
vals.forEach((v,i) => {
  const x=xx(i), yp=y(v);
  Rc(x-22,yp,44,FLOOR-yp,i===2?red:navy,i===2?.90:.65);
  label(x,FLOOR+26,labs[i]);
  if (i!==2) H2(x,yp-10,num(v,0)+" t","middle",15,neutral,"700");
});
L(margin.left,y(d.threshold),RIGHT,y(d.threshold),neutral,1,"4 4");
pill(xx(2)+38,y(vals[2]),num(vals[2],0)+" t",-17);

svg.setAttribute("role","img");
svg.setAttribute("aria-label","Commandes d’un même importateur dans trois territoires douaniers");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Source : Commission européenne et scénario de HDQ &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Le scénario suppose un seul importateur, trois premières mises en libre pratique de marchandises visées et aucune autre importation pertinente. Le trait indique le seuil légal et les barres, la masse nette cumulée.</p>
<h2>Un même importateur peut avoir plusieurs identifiants douaniers</h2>
<p>Les importateurs continuent d’utiliser l’identifiant exigé dans le territoire où ils déposent leur déclaration. Selon la Commission, il peut être nécessaire de relier les identifiants du même opérateur. Des identifiants distincts ne suffisent donc pas à établir des seuils distincts. À l’inverse, les marchandises déjà mises en libre pratique et assujetties au mécanisme dans un territoire participant peuvent être exemptées lors d’une mise en libre pratique dans un autre. Le déclarant doit pouvoir prouver le premier dédouanement. Le scénario suppose trois premières mises en libre pratique sans cette exemption.</p>
<p>Les 51 tonnes mesurent le poids des produits. Le nombre de certificats et le coût qui en découle dépendent des émissions intrinsèques et des ajustements applicables. L’importateur ou son représentant assume l’obligation douanière. Le contrat commercial détermine les données que le fournisseur canadien doit fournir et qui supporte finalement le coût. Pour examiner un carnet de commandes de fin d’année, le prêteur ou le conseiller peut vérifier la masse cumulée de l’acheteur, les entrées qui comptent et la prise en compte des coûts de conformité dans le prix.</p>
<h2>Sources</h2>
<ul><li><a href="https://eur-lex.europa.eu/eli/reg/2023/956/2025-10-20/fra/pdf">Règlement (UE) 2023/956 sur le MACF, article 2 bis et annexe VII</a></li><li><a href="https://taxation-customs.ec.europa.eu/document/download/8d8c0277-4fcb-4148-a919-7e0ed5a18b68_en?filename=Notice+CBAM+implementation+following+EEA+agreement.pdf">Commission européenne, mise en œuvre suivant l’intégration à l’accord EEE, sections 1 et 7</a></li></ul>',
  '<p>Pour évaluer les hypothèses de marge d’un exportateur en 2027, demandez à l’acheteur ou au courtier de confirmer l’entité importatrice et son exposition cumulée dans les trois territoires. Vérifiez qui fournit les données d’émissions et qui assume les frais éventuels liés aux certificats.</p>',
  '',
  '[{"value":"50 t","label":"Seuil annuel commun au 1er janvier 2027"},{"value":"51 t","label":"Volume visé cumulé dans le scénario"},{"value":"2 t","label":"Envoi hypothétique qui fait franchir le seuil"}]',
  'geo-183.jpg',
  'Des sacs de ciment sur une balance d’entrepôt illustrent le cumul du poids des envois pour un même importateur.',
  3,
  '2026-12-11T08:05:35',
  'theme:carbon-border-adjustment,theme:trade-policy,entity:european-union',
  1,
  'Règlement (UE) 2023/956 sur le MACF, article 2 bis et annexe VII — https://eur-lex.europa.eu/eli/reg/2023/956/2025-10-20/fra/pdf | Commission européenne, mise en œuvre suivant l’intégration à l’accord EEE, sections 1 et 7 — https://taxation-customs.ec.europa.eu/document/download/8d8c0277-4fcb-4148-a919-7e0ed5a18b68_en?filename=Notice+CBAM+implementation+following+EEA+agreement.pdf',
  '2026/12/11/cbam-norway-iceland-shared-annual-threshold'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/11/empire-bpa-nombre-actions-dilution',
  'market',
  'article',
  'Le bénéfice d’Empire recule. La baisse du nombre d’actions porte le BPA à 0,70 $.',
  'Avec le nombre d’actions dilué de l’an dernier, le bénéfice de 156 M$ d’Empire représente environ 0,67 $ par action, contre 0,69 $ un an plus tôt.',
  '<p>Le bénéfice dilué par action d’Empire gagne un cent, alors que le bénéfice attribuable aux actionnaires recule de 3 M$. À nombre d’actions constant, le BPA aurait diminué. Le bénéfice par action et les 75 M$ consacrés aux rachats ce trimestre éclairent deux aspects de la décision d’allocation du capital.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Le bénéfice par action d’Empire est passé de 0,69 $ à 0,70 $ au deuxième trimestre. Le bénéfice net attribuable aux actionnaires est pourtant tombé de 159 à 156 millions de dollars. Le nombre moyen pondéré d’actions après dilution est passé de 231,4 à 223,4 millions, une baisse suffisante pour que le bénéfice par action augmente malgré le recul du bénéfice total.</p>
<p>En conservant au dénominateur les 231,4 millions d’actions de l’an dernier, HDQ obtient un BPA d’environ 0,67 $ pour le bénéfice trimestriel de 156 millions. Avec le nombre actuel d’actions, le même bénéfice arrondi donne environ 0,70 $. L’écart entre les deux estimations est d’environ 2,4 cents avant arrondissement. Le calcul isole l’effet du dénominateur à partir des données arrondies publiées. Il ne tient pas compte du revenu d’intérêts ni d’autres effets qu’aurait pu produire la conservation des sommes consacrées aux rachats.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Le nombre d’actions change la comparaison du BPA</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">0,70 $</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">$ CA par action après dilution · T2</span>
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
var margin = {left:82, right:34, top:24, bottom:55};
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
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 14 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 4.5, s, "middle", 14, "#111111", "700"); }

const d = {"earnings":[159,156],"shares":[231.4,223.4],"reported":[0.69,0.7],"cashBuybacks":75,"cfo":[404,544]}, labs = ["An dernier","Ancien nombre","Publié"];
const fr = true, locale = fr ? "fr-CA" : "en-CA";
const navy="#1A3560", neutral="#4A5568", grey="#56585B", red="#8A3030", green="#397955";
function num(v,p){return v.toLocaleString(locale,{minimumFractionDigits:p,maximumFractionDigits:p});}
function cash(v,p){return fr?num(v,p)+" $":"$"+num(v,p);}
function signed(v){return (v<0?"−":"+")+num(Math.abs(v),1);}
function label(x,y,t){return T(x,y,t,"middle",15,grey);}
function tickLabels(ticks,y,fmt){ticks.forEach(v=>T(margin.left-7,y(v)+4,fmt?fmt(v):num(v,0),"end",13,grey));}

const vals = [d.reported[0],d.earnings[1]/d.shares[0],d.reported[1]];
const xx = i => 172 + i * 177;
const y = v => FLOOR - (v-.65)/.06 * (PH-12);
const ticks = [.65,.67,.69,.71];
grid(ticks,y); tickLabels(ticks,y,v=>cash(v,2)); axes();
L(xx(0),y(vals[0]),xx(1),y(vals[1]),red,1.8,"5 4");
L(xx(1),y(vals[1]),xx(2),y(vals[2]),navy,1.8,"5 4");
vals.forEach((v,i) => {
  const x=xx(i), yp=y(v);
  Ci(x,yp,5,i===1?red:navy);
  label(x,FLOOR+28,labs[i]);
  if (i!==2) H2(x,yp-12,cash(v,2),"middle",15,neutral,"700");
});
pill(xx(2)+30,y(vals[2]),cash(vals[2],2),-17);

svg.setAttribute("role","img");
svg.setAttribute("aria-label","Le nombre d’actions change la comparaison du BPA");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Source : communiqué d’Empire du T2 2027 et calcul de HDQ &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Le point central divise le bénéfice actuel de 156 M$ attribuable aux actionnaires par 231,4 millions d’actions, soit le nombre moyen pondéré après dilution de l’an dernier. Les autres points sont les BPA publiés.</p>
<h2>Lire les rachats avec les résultats d’exploitation</h2>
<p>Empire a déclaré avoir consacré 75 millions de dollars au rachat d’environ 1,55 million d’actions au cours du trimestre. Le recul du nombre moyen pondéré d’actions après dilution s’étend sur un an. On ne peut donc pas attribuer la baisse de huit millions d’actions aux seuls rachats du trimestre. Le nombre d’actions compte dans l’objectif de croissance à long terme du BPA, qui repose explicitement sur les rachats et le bénéfice net. Empire a indiqué qu’elle ne pouvait plus situer la croissance du BPA ajusté de l’exercice par rapport à cet objectif à long terme.</p>
<p>Les résultats d’exploitation offrent aussi des signes d’amélioration. Le bénéfice d’exploitation est passé de 295 à 299 millions de dollars et les flux de trésorerie d’exploitation ont augmenté de 140 millions, à 544 millions. Ces chiffres permettent d’évaluer si la hausse du BPA s’accompagne d’une amélioration durable de l’activité. Pour un conseiller qui compare des titres de consommation de base, le BPA publié indique le bénéfice par action après dilution. Le calcul à nombre d’actions constant et les flux de trésorerie d’exploitation éclairent séparément la performance de l’entreprise et l’allocation du capital.</p>
<h2>Sources</h2>
<ul><li><a href="https://www.empireco.ca/fr/uploads/2026/12/Empire-Q2-F2027-Consolidated-New-Release-FR-SEDAR.pdf?id=axx12z">Empire, communiqué du T2 de l’exercice 2027, 10 décembre, tableaux du bénéfice net et de l’offre de rachat</a></li><li><a href="https://www.empireco.ca/shareholders-investors-analysts">Empire, sommaire du T2 de l’exercice 2027 à l’intention des actionnaires</a></li></ul>',
  '<p>Suivez le bénéfice net et les flux de trésorerie d’exploitation d’Empire parallèlement au BPA dilué et aux rachats. Précisez l’hypothèse sur le nombre d’actions lorsque vous comparez la croissance des bénéfices aux sociétés comparables.</p>',
  '',
  '[{"value":"0,70 $","label":"BPA dilué publié, contre 0,69 $"},{"value":"≈0,67 $","label":"Bénéfice actuel au nombre d’actions dilué de l’an dernier"},{"value":"75 M$","label":"Trésorerie consacrée aux rachats ce trimestre"}]',
  'market-183.jpg',
  'Des caisses de fruits et légumes dans une zone de distribution évoquent le commerce d’alimentation d’Empire sans montrer de site de l’entreprise.',
  3,
  '2026-12-11T08:07:35',
  'entity:empire-company,ticker:emp-a,theme:share-repurchases',
  1,
  'Empire, communiqué du T2 de l’exercice 2027, 10 décembre, tableaux du bénéfice net et de l’offre de rachat — https://www.empireco.ca/fr/uploads/2026/12/Empire-Q2-F2027-Consolidated-New-Release-FR-SEDAR.pdf?id=axx12z | Empire, sommaire du T2 de l’exercice 2027 à l’intention des actionnaires — https://www.empireco.ca/shareholders-investors-analysts',
  '2026/12/11/empire-eps-share-count-denominator'
);
