INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/07/portefeuille-conseil-dette-placement-levier-ontario',
  'behaviour',
  'article',
  'Le portefeuille est visible. La dette qui finance les placements peut échapper au conseiller',
  'Les profils d’investisseurs ontariens permettent d’établir un chevauchement minimal entre le recours à des conseils et l’utilisation du levier, si les pourcentages reposent sur les mêmes répondants.',
  '<p>Dans le groupe d’investisseurs actifs les plus exposés au risque de la CVMO, 84 % combinent conseils et placements autogérés et 88 % ont déjà eu recours au levier. Si les deux chiffres portent sur les mêmes répondants, au moins environ 71 % du groupe réunissent les deux caractéristiques, compte tenu de l’arrondissement. Pour un dossier client, la question est de savoir où se trouve la dette, ce qui la garantit et qui devrait fournir des liquidités en cas de perte.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Un investisseur peut détenir un portefeuille prudent auprès d’un courtier et emprunter pour prendre une position concentrée ailleurs. Le relevé du premier compte décrit fidèlement les actifs qu’il contient. Un examen limité à ce compte risque toutefois de surestimer la capacité du ménage à absorber une perte.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;box-sizing:border-box;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">PROFIL HYBRIDE ET PRATIQUES À RISQUE</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">71 %</span>
<span style="font-size:13px;color:#56585B;">BORNE INFÉRIEURE POUR LE LEVIER</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">PART DU GROUPE</span>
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
function ylab(ticks, yp, f){ ticks.forEach(function(t){ T(margin.left - 6, yp(t) + 3, f(t), "end", 8.5, "#aaaaaa"); }); }
function axes(){ L(margin.left, FLOOR, RIGHT, FLOOR, "#d8d8d8", 1); L(margin.left, MT, margin.left, FLOOR, "#d8d8d8", 1); }
function lw(s, fs){ return Math.ceil(s.length * fs * 0.68); }
function fmt(v){ return String(Math.round(v)).replace(/\B(?=(\d{3})+(?!\d))/g, ","); }
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 9 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 3, s, "middle", 9, "#111111", "700"); }
var navy = "#1A3560", dark = "#4A5568", grey = "#56585B", gridline = "#D0D0D0";
var red = "#8A3030", green = "#397955";
svg.setAttribute("role","img");
svg.appendChild(el("title",{}, "Chevauchement entre profil hybride et pratiques à risque"));
Rc(0,0,W,H,"#FFFFFF");
function text(x,y,value,align,size,color,weight) {
  return T(x,y,value,align || "start",size || 13,color || dark,weight);
}
function mark(x,y,s){
  var w=Math.max(36,Math.ceil(s.length*7)+12);
  x=Math.min(W-w-5,Math.max(x,2));
  svg.appendChild(el("rect",{x:x,y:y,width:w,height:16,fill:"#E8A825",rx:3}));
  text(x+w/2,y+12,s,"middle",10,"#111111","700");
}
function horizontal(ticks, y, format, x1, x2){
  ticks.forEach(function(t){
    L(x1,y(t),x2,y(t),gridline,.7,null,.7);
    text(x1-8,y(t)+4,format(t),"end",12,grey);
  });
}

var rows = [["Spéculateurs actifs","Levier",27,54.5],["Spéculateurs actifs","Imitation des opérations",42,54.5],["Actifs les plus exposés","Levier",71,84.5],["Actifs les plus exposés","Imitation des opérations",73,84.5]];
var x=function(v){return 192+v*4.35;};
[0,25,50,75,100].forEach(function(v){
  L(x(v),32,x(v),251,gridline,.7,null,.75);
  text(x(v),273,v+"%","middle",13,grey);
});
rows.forEach(function(r,i){
  var y=66+i*48+(i>=2?9:0), c=i<2?navy:red;
  text(6,y-3,r[0],"start",13,dark,"700");
  text(6,y+14,r[1],"start",12,grey);
  L(x(r[2]),y,x(r[3]),y,c,3);
  Ci(x(r[2]),y,5,c); Ci(x(r[3]),y,5,c);
  if(i===2)mark(x(r[2])-22,y-25,String(r[2]).replace(".",",")+" %");
  else text(x(r[2])-9,y-9,String(r[2]).replace(".",",")+" %","middle",12,c);
  text(x(r[3])+11,y+4,String(r[3]).replace(".",",")+" %","start",12,c);
});
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">CVMO, Forum 2026, diapositives 10 et 11 | Calculs de HDQ &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Bornes calculées à partir de pourcentages arrondis, à base de répondants commune. Le compte où le levier a été utilisé et l’endettement actuel demeurent inconnus.</p>

<h2>Ce que les pourcentages permettent de calculer</h2>
<p>Dans le groupe des spéculateurs actifs, 54 % combinent conseils et placements autogérés et 74 % ont déjà investi à crédit. Si les deux parts portent sur les mêmes répondants, leur somme de 128 % impose un chevauchement minimal de 28 % aux valeurs publiées. Au maximum, les 54 % d’investisseurs hybrides peuvent tous avoir utilisé le levier. En tenant compte de l’arrondissement au point près, la fourchette va d’environ 27 % à 54,5 %.</p>
<p>Chez les actifs les plus exposés, les parts publiées sont de 84 % pour le profil hybride, de 88 % pour le recours passé au levier et de 90 % pour la reproduction des opérations d’un autre investisseur. Les bornes inférieures sont de 71 % pour le couple hybride et levier et de 73 % pour le couple hybride et imitation. Chez les spéculateurs actifs, elles sont respectivement de 27 % et de 42 %.</p>
<p>Le calcul à trois critères répond à une autre question. En retranchant 200 points de la somme des trois parts après arrondissement prudent, on obtient une borne inférieure de 60,5 % chez les actifs les plus exposés et de 15,5 % chez les spéculateurs actifs. Cela suppose les mêmes répondants pour les trois mesures. Les résultats indiquent que des expériences peuvent se recouper. Ils ne révèlent pas si un emprunt a financé une opération imitée.</p>
<p>Les diapositives ne donnent ni les bases par question ni un tableau croisé. Des filtres différents ou une non-réponse importante rendraient invalide l’application de ces bornes aux répondants. Les groupes ont été construits pour distinguer des profils de risque. Leurs résultats ne se généralisent ni à tous les clients conseillés ni à tous les investisseurs ontariens. Le recours passé au levier ne renseigne pas non plus sur l’endettement actuel.</p>
<h2>Demander comment la position est financée</h2>
<p>Deux ménages détiennent chacun 50 000 $ dans un compte avec conseiller et 20 000 $ dans un placement externe. Le premier a payé avec son épargne. Le second a engagé 8 000 $ de fonds propres et emprunté 12 000 $. Si le placement recule de 30 %, les deux perdent 6 000 $ sur la position. Pour le second, la valeur nette de cette position tombe de 8 000 $ à 2 000 $, avant intérêts et frais. Les conditions de l’emprunt peuvent également obliger le ménage à fournir des liquidités rapidement.</p>
<p>L’examen porte donc sur les comptes et les dettes du ménage. Une position achetée sur marge ou à l’aide d’une marge de crédit appelle des précisions sur la garantie et les conditions de remboursement. La taille et le financement de la position déterminent les conséquences pour le plan financier.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www.capitalmarketstribunal.ca/sites/default/files/2026-11/policy-forum_20261103_risk-exposures-outcomes-segmentation.pdf">CVMO, Forum sur les politiques de 2026, diapositives 10 et 11</a></li>
<li><a href="https://www.newswire.ca/news-releases/osc-publishes-new-research-on-investor-segments-and-risk-patterns-to-strengthen-investor-protection-855934086.html">CVMO, communiqué de recherche du 16 novembre 2026</a></li>
</ul>',
  '<p>Demandez où sont détenus les placements du ménage et comment ils sont financés. Pour toute position externe importante, consignez le solde emprunté, la garantie et les conditions d’un appel de fonds. Comparez la perte simulée aux liquidités que le ménage pourrait réellement mobiliser.</p>',
  '',
  '[{"value": "84 %", "label": "Part du groupe actif le plus exposé qui combine conseils et placements autogérés"}, {"value": "88 %", "label": "Part du même groupe ayant déjà utilisé le levier"}, {"value": "≈71 %", "label": "Chevauchement minimal entre profil hybride et levier, à base commune"}, {"value": "60,5 %", "label": "Borne inférieure pour les trois critères réunis, à base commune"}]',
  'behaviour-179.jpg',
  'Un contrepoids suspendu sous une tablette illustre une charge qui échappe au regard.',
  3,
  '2026-12-07T07:20:32',
  'entity:osc,theme:investor-behaviour,theme:leverage,theme:suitability',
  1,
  'CVMO, Forum sur les politiques de 2026, diapositives 10 et 11 | https://www.capitalmarketstribunal.ca/sites/default/files/2026-11/policy-forum_20261103_risk-exposures-outcomes-segmentation.pdf
CVMO, communiqué de recherche du 16 novembre 2026 | https://www.newswire.ca/news-releases/osc-publishes-new-research-on-investor-segments-and-risk-patterns-to-strengthen-investor-protection-855934086.html',
  '2026/12/07/ontario-hybrid-investors-leverage-overlap'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/07/quebec-reee-15-ans-quatrieme-annee-cotisation',
  'tax',
  'article',
  'Au Québec, 100 $ dans un REEE en décembre peuvent préserver deux années de subventions',
  'Une quatrième année admissible peut satisfaire au critère fédéral. À 16 ou 17 ans, le Québec exige aussi qu’une subvention fédérale ait été versée pour une cotisation de l’année visée.',
  '<p>Pour un bénéficiaire québécois qui atteint 15 ans en 2026 et compte exactement trois années admissibles à 100 $, un quatrième versement annuel admissible de 100 $ d’ici le 31 décembre peut préserver l’accès à la subvention fédérale à 16 et 17 ans. Le versement de la subvention fédérale pour une cotisation de l’année visée constitue une condition distincte de l’incitatif québécois.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Une famille qui a versé 100 $ dans le REEE d’un enfant pendant trois années civiles différentes peut encore compléter son historique en décembre. Si l’enfant atteint 15 ans cette année, une cotisation de 100 $ correctement attribuée au bénéficiaire en 2026 et maintenue dans le régime peut constituer la quatrième année requise. En janvier 2027, il sera trop tard pour ajouter une année à cet historique.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;box-sizing:border-box;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">CE QUE CHANGE UNE COTISATION EN DÉCEMBRE</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">100 $</span>
<span style="font-size:13px;color:#56585B;">PEUT COMPLÉTER UNE QUATRIÈME ANNÉE</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">EXEMPLES À 15 ANS</span>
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
function ylab(ticks, yp, f){ ticks.forEach(function(t){ T(margin.left - 6, yp(t) + 3, f(t), "end", 8.5, "#aaaaaa"); }); }
function axes(){ L(margin.left, FLOOR, RIGHT, FLOOR, "#d8d8d8", 1); L(margin.left, MT, margin.left, FLOOR, "#d8d8d8", 1); }
function lw(s, fs){ return Math.ceil(s.length * fs * 0.68); }
function fmt(v){ return String(Math.round(v)).replace(/\B(?=(\d{3})+(?!\d))/g, ","); }
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 9 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 3, s, "middle", 9, "#111111", "700"); }
var navy = "#1A3560", dark = "#4A5568", grey = "#56585B", gridline = "#D0D0D0";
var red = "#8A3030", green = "#397955";
svg.setAttribute("role","img");
svg.appendChild(el("title",{}, "Ce que change une cotisation au REEE en décembre"));
Rc(0,0,W,H,"#FFFFFF");
function text(x,y,value,align,size,color,weight) {
  return T(x,y,value,align || "start",size || 13,color || dark,weight);
}
function mark(x,y,s){
  var w=Math.max(36,Math.ceil(s.length*7)+12);
  x=Math.min(W-w-5,Math.max(x,2));
  svg.appendChild(el("rect",{x:x,y:y,width:w,height:16,fill:"#E8A825",rx:3}));
  text(x+w/2,y+12,s,"middle",10,"#111111","700");
}
function horizontal(ticks, y, format, x1, x2){
  ticks.forEach(function(t){
    L(x1,y(t),x2,y(t),gridline,.7,null,.7);
    text(x1-8,y(t)+4,format(t),"end",12,grey);
  });
}

var rows = [["3 ans · 300 $",100,4,400],["2 ans · 1 600 $",100,3,1700],["2 ans · 1 600 $",400,3,2000]];
text(10,43,"Avant décembre","start",15,dark,"700");
text(225,43,"Cotisation","start",15,dark,"700");
text(329,43,"Années à 100 $","start",15,dark,"700");
text(493,43,"Total conservé","start",15,dark,"700");
rows.forEach(function(r,i){
  var y=95+i*61;
  Rc(0,y-25,675,49,i===1?"#FCF5F4":"#F0F6F0");
  text(10,y+5,r[0],"start",16,dark,"700");
  if(i===0)mark(223,y-8,r[1]+" $");else text(226,y+5,r[1]+" $");
  for(var j=0;j<4;j++){Ci(348+j*26,y,7,j<r[2]?(r[2]===4?green:navy):"#FFFFFF");if(j>=r[2])L(342+j*26,y,354+j*26,y,gridline,1.4);}
  text(496,y+5,fmt(r[3]).replace(","," ")+" $","start",16,r[3]>=2000?green:dark,"700");
});
text(10,285,"Quatre années à 100 $ ou 2 000 $ conservés au total","start",14,dark,"700");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Règlement canadien sur l’épargne-études, art. 4 | Scénarios de HDQ &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Cotisations conservées pour un bénéficiaire. L’historique fédéral peut être admissible de deux façons. D’autres conditions régissent les versements et l’admissibilité au Québec.</p>

<h2>Deux façons de satisfaire au critère fédéral</h2>
<p>Avant l’année où le bénéficiaire atteint 16 ans, il faut avoir versé et conservé au moins 2 000 $ de cotisations, ou au moins 100 $ par année pendant quatre années civiles. Le calcul se fait pour le bénéficiaire dans l’ensemble de ses REEE. Deux versements de 50 $ la même année peuvent donc former une année admissible. Deux cotisations dans une même année ne peuvent pas en former deux.</p>
<p>Supposons que deux grands-parents aient versé 50 $ chacun en 2024 et que les parents aient versé 100 $ en 2023 et en 2025. Si tout est documenté et conservé, un nouveau versement de 100 $ inscrit en 2026 complète les quatre années. Dans un autre dossier, avec deux années admissibles et 1 600 $ de cotisations conservées, un dépôt de 100 $ ne suffirait à aucun des deux critères. Un dépôt de 400 $ porterait le total à 2 000 $, sous réserve des autres conditions et de la capacité de cotiser.</p>
<p>En cas de retrait ou de transfert, le solde du régime mélange les cotisations, le rendement et les aides publiques. Demandez plutôt l’historique daté des cotisations et des retraits attribués à l’enfant ainsi que les pièces de transfert. Vérifiez auprès du promoteur la date limite de traitement d’un versement de décembre.</p>
<h2>Le Québec vérifie aussi le versement de la subvention</h2>
<p>La Loi sur les impôts du Québec exige qu’une Subvention canadienne pour l’épargne-études (SCEE) ait été versée pour l’année relativement à une cotisation faite cette année-là au bénéfice du jeune de 16 ou 17 ans. Revenu Québec exige aussi notamment que le bénéficiaire réside au Québec le 31 décembre, possède un numéro d’assurance sociale et soit désigné au régime.</p>
<p>Pour un dossier qui satisfait déjà au critère des cotisations antérieures, vérifiez si la demande fédérale est en attente, rejetée ou inscrite chez un autre promoteur. Pour une cotisation postérieure à 2004, le fiduciaire dispose généralement de trois ans à compter de la date du versement pour présenter la demande fédérale. Revenu Québec indique que le fiduciaire demande normalement le paiement annuel dans les 90 jours suivant la fin de l’année visée et doit présenter la demande dans les trois ans qui suivent l’année de la cotisation. Vérifiez l’année à laquelle un éventuel versement corrigé sera attribué et les délais applicables aux deux demandes.</p>
<p>À titre indicatif, une cotisation admissible de 2 500 $ peut donner droit à 500 $ de SCEE de base et à 250 $ d’Incitatif québécois à l’épargne-études (IQEE) de base, si les droits et plafonds le permettent. Le dépôt de 100 $ de l’exemple complète l’historique. Les cotisations ultérieures et les conditions de l’année visée déterminent les montants réellement versés.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://laws-lois.justice.gc.ca/eng/regulations/SOR-2005-151/section-4.html">Règlement canadien sur l’épargne-études, art. 4</a></li>
<li><a href="https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/registered-education-savings-plans-resps/canada-education-savings-programs-cesp/canada-education-savings-grant-cesg.html">ARC, Subvention canadienne pour l’épargne-études</a></li>
<li><a href="https://www.publicationsduquebec.gouv.qc.ca/fileadmin/Fichiers_client/lois_et_reglements/RecueilsAnnuels/fr/rla_fr_2021.pdf#page=789">Lois annuelles du Québec, 2021, ch. 18, art. 134</a></li>
<li><a href="https://www.revenuquebec.ca/en/citizens/tax-credits/quebec-education-savings-incentive/eligibility-requirements/">Revenu Québec, conditions d’admissibilité à l’IQEE</a></li>
<li><a href="https://www.revenuquebec.ca/en/citizens/tax-credits/quebec-education-savings-incentive/determining-the-qesi-amount/">Revenu Québec, détermination du montant de l’IQEE</a></li>
<li><a href="https://www.revenuquebec.ca/en/citizens/tax-credits/quebec-education-savings-incentive/how-to-apply-for-the-qesi/">Revenu Québec, demande de l’IQEE et délai du fiduciaire</a></li>
</ul>',
  '<p>Pour un jeune qui atteint 15 ans cette année, faites rapprocher par le promoteur les cotisations conservées par année civile dans tous ses régimes et confirmez la date limite d’inscription. À 16 ou 17 ans, vérifiez l’état de la transaction fédérale et quel fiduciaire demandera l’IQEE.</p>',
  '',
  '[{"value": "100 $", "label": "Cotisations minimales conservées dans chacune des quatre années admissibles"}, {"value": "2 000 $", "label": "Seuil cumulatif de l’autre voie fédérale"}, {"value": "31 déc.", "label": "Dernier jour pour compléter l’historique d’un bénéficiaire qui atteint 15 ans en 2026"}]',
  'tax-179.jpg',
  'Des patins et des bottes d’hiver devant une porte ouverte illustrent la date limite liée à l’âge.',
  3,
  '2026-12-07T07:22:32',
  'entity:revenu-quebec,theme:resp,theme:cesg,theme:qesi,theme:year-end-planning',
  1,
  'Règlement canadien sur l’épargne-études, art. 4 | https://laws-lois.justice.gc.ca/eng/regulations/SOR-2005-151/section-4.html
ARC, Subvention canadienne pour l’épargne-études | https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/registered-education-savings-plans-resps/canada-education-savings-programs-cesp/canada-education-savings-grant-cesg.html
Lois annuelles du Québec, 2021, ch. 18, art. 134 | https://www.publicationsduquebec.gouv.qc.ca/fileadmin/Fichiers_client/lois_et_reglements/RecueilsAnnuels/fr/rla_fr_2021.pdf#page=789
Revenu Québec, conditions d’admissibilité à l’IQEE | https://www.revenuquebec.ca/en/citizens/tax-credits/quebec-education-savings-incentive/eligibility-requirements/
Revenu Québec, détermination du montant de l’IQEE | https://www.revenuquebec.ca/en/citizens/tax-credits/quebec-education-savings-incentive/determining-the-qesi-amount/
Revenu Québec, demande de l’IQEE et délai du fiduciaire | https://www.revenuquebec.ca/en/citizens/tax-credits/quebec-education-savings-incentive/how-to-apply-for-the-qesi/',
  '2026/12/07/quebec-resp-age-15-fourth-qualifying-year'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/07/ontario-insolvabilites-restauration-hebergement-neuf-mois',
  'economy',
  'article',
  'En Ontario, les insolvabilités de l’hébergement et de la restauration remontent sans retrouver le niveau de 2024',
  'Les dossiers sont passés de 163 à 236 sur douze mois, sous les 271 d’il y a deux ans. La hausse demeure même sans les trois mois qui y ont le plus contribué.',
  '<p>L’hébergement et la restauration en Ontario ont enregistré 236 dossiers d’insolvabilité sur les douze mois terminés en septembre, contre 163. Neuf mois sur douze sont en hausse. En écartant les trois plus fortes hausses, il reste 38 dossiers de plus. Le total comparable s’élevait à 271 en septembre 2024.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Les entreprises ontariennes de l’hébergement et de la restauration ont déposé 73 dossiers d’insolvabilité de plus sur les douze mois terminés en septembre. Le total est passé de 163 à 236 alors que les dossiers d’entreprises reculaient de 5,6 % à l’échelle du pays, selon le Bureau du surintendant des faillites (BSF).</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;box-sizing:border-box;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">INSOLVABILITÉS EN HAUSSE DANS LA PLUPART DES MOIS</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">+73</span>
<span style="font-size:13px;color:#56585B;">DOSSIERS DE PLUS SUR UN AN</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">DOUZE MOIS TERMINÉS EN SEPTEMBRE</span>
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
function ylab(ticks, yp, f){ ticks.forEach(function(t){ T(margin.left - 6, yp(t) + 3, f(t), "end", 8.5, "#aaaaaa"); }); }
function axes(){ L(margin.left, FLOOR, RIGHT, FLOOR, "#d8d8d8", 1); L(margin.left, MT, margin.left, FLOOR, "#d8d8d8", 1); }
function lw(s, fs){ return Math.ceil(s.length * fs * 0.68); }
function fmt(v){ return String(Math.round(v)).replace(/\B(?=(\d{3})+(?!\d))/g, ","); }
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 9 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 3, s, "middle", 9, "#111111", "700"); }
var navy = "#1A3560", dark = "#4A5568", grey = "#56585B", gridline = "#D0D0D0";
var red = "#8A3030", green = "#397955";
svg.setAttribute("role","img");
svg.appendChild(el("title",{}, "Dossiers ontariens en hébergement et restauration par mois comparable"));
Rc(0,0,W,H,"#FFFFFF");
function text(x,y,value,align,size,color,weight) {
  return T(x,y,value,align || "start",size || 13,color || dark,weight);
}
function mark(x,y,s){
  var w=Math.max(36,Math.ceil(s.length*7)+12);
  x=Math.min(W-w-5,Math.max(x,2));
  svg.appendChild(el("rect",{x:x,y:y,width:w,height:16,fill:"#E8A825",rx:3}));
  text(x+w/2,y+12,s,"middle",10,"#111111","700");
}
function horizontal(ticks, y, format, x1, x2){
  ticks.forEach(function(t){
    L(x1,y(t),x2,y(t),gridline,.7,null,.7);
    text(x1-8,y(t)+4,format(t),"end",12,grey);
  });
}

var rows = [{"month":"Oct.","prior":11,"latest":22,"prior_bankruptcies":8,"prior_proposals":3,"latest_bankruptcies":18,"latest_proposals":4,"delta":11},{"month":"Nov.","prior":10,"latest":17,"prior_bankruptcies":8,"prior_proposals":2,"latest_bankruptcies":14,"latest_proposals":3,"delta":7},{"month":"Déc.","prior":15,"latest":14,"prior_bankruptcies":9,"prior_proposals":6,"latest_bankruptcies":7,"latest_proposals":7,"delta":-1},{"month":"Janv.","prior":15,"latest":11,"prior_bankruptcies":14,"prior_proposals":1,"latest_bankruptcies":10,"latest_proposals":1,"delta":-4},{"month":"Févr.","prior":13,"latest":16,"prior_bankruptcies":12,"prior_proposals":1,"latest_bankruptcies":11,"latest_proposals":5,"delta":3},{"month":"Mars","prior":15,"latest":27,"prior_bankruptcies":11,"prior_proposals":4,"latest_bankruptcies":20,"latest_proposals":7,"delta":12},{"month":"Avr.","prior":19,"latest":27,"prior_bankruptcies":17,"prior_proposals":2,"latest_bankruptcies":22,"latest_proposals":5,"delta":8},{"month":"Mai","prior":14,"latest":20,"prior_bankruptcies":10,"prior_proposals":4,"latest_bankruptcies":17,"latest_proposals":3,"delta":6},{"month":"Juin","prior":8,"latest":20,"prior_bankruptcies":7,"prior_proposals":1,"latest_bankruptcies":19,"latest_proposals":1,"delta":12},{"month":"Juill.","prior":13,"latest":23,"prior_bankruptcies":11,"prior_proposals":2,"latest_bankruptcies":19,"latest_proposals":4,"delta":10},{"month":"Août","prior":17,"latest":16,"prior_bankruptcies":12,"prior_proposals":5,"latest_bankruptcies":10,"latest_proposals":6,"delta":-1},{"month":"Sept.","prior":13,"latest":23,"prior_bankruptcies":11,"prior_proposals":2,"latest_bankruptcies":20,"latest_proposals":3,"delta":10}];
var y=function(v){return 197-v*11;};
horizontal([-5,0,5,10,15],y,function(v){return v>0?"+"+v:v;},50,652);
L(50,y(0),652,y(0),dark,1.2);
rows.forEach(function(r,i){
  var x=62+i*49,v=r.delta;
  Rc(x,Math.min(y(0),y(v)),31,Math.abs(y(0)-y(v)),v>0?red:green);
  text(x+15,y(v)+(v>0?-6:15),(v>0?"+":"")+v,"middle",12,dark,"700");
  text(x+15,275,r.month,"middle",12,grey);
  if(i===11){
    L(x-3,y(7),x+34,y(7),"#FFFFFF",1.4,"3 2");
    mark(x-96,y(7)+6,"+7 après regroupement");
  }
});
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">BSF, fichier mensuel SCIAN de septembre 2026 | Calculs de HDQ &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Variation par rapport au même mois de l’année précédente. Le regroupement hypothétique de quatre dossiers ramène la hausse de septembre de dix à sept.</p>

<h2>La hausse se répartit sur l’année</h2>
<p>HDQ a reconstitué les deux périodes d’octobre à septembre dans le fichier sectoriel du BSF. Neuf mois comparables sur douze sont en hausse. Mars et juin ont chacun ajouté 12 dossiers, octobre 11 et septembre 10. Sans septembre, le total passe de 150 à 213. En écartant plutôt octobre, mars et juin, il reste 38 dossiers supplémentaires et six mois en hausse sur les neuf restants.</p>
<p>Sur deux ans, la comparaison change. Dans la même version du fichier, le cumul sur douze mois atteignait 271 en septembre 2024. Les 236 dossiers les plus récents représentent 35 dossiers de moins, soit environ 13 %. La remontée est répartie sur plusieurs mois et suit une année où les dossiers étaient moins nombreux.</p>
<h2>Quatre ordonnances, un même groupe d’exploitants</h2>
<p>MNP publie sur une seule page quatre ordonnances de faillite du 9 septembre visant des exploitants liés de restaurants Popeyes. Si les quatre dossiers figurent dans la série ontarienne du secteur, les compter comme un seul événement ramènerait le cumul de 236 à 233 et la hausse de 73 à 70, soit environ 43 % au lieu de 45 %. L’augmentation de septembre passerait de dix dossiers à sept.</p>
<p>Le fichier public ne permet pas de vérifier comment chaque dossier a été classé. Le test mesure l’effet possible de ce regroupement. Il ne donne ni le nombre de propriétaires distincts ni le nombre d’établissements touchés. D’autres regroupements pourraient influer sur les deux périodes.</p>
<p>Les faillites sont passées de 130 à 187 et les propositions de 33 à 49. Les faillites représentent 57 des 73 dossiers supplémentaires, soit environ 78 %. Leur part du total a légèrement diminué, d’environ 80 % à 79 %. La hausse touche donc les deux types de procédure.</p>
<h2>Repérer les expositions communes</h2>
<p>Un bailleur qui a signé avec quatre sociétés peut faire face à quatre dossiers juridiques tout en étant exposé aux difficultés de financement d’un seul exploitant. Un fournisseur qui traite avec des franchisés indépendants peut avoir plusieurs expositions à une même enseigne. Le fichier mesure le volume de dossiers formels. Il ne donne ni le nombre d’entreprises à risque ni les liens entre emprunteurs ou garants.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://ised-isde.canada.ca/site/office-superintendent-bankruptcy/sites/default/files/documents/historical_insolvency_statistics_-_naics_monthly_sept_2026.csv">Bureau du surintendant des faillites, fichier mensuel SCIAN de septembre 2026, Ontario</a></li>
<li><a href="https://ised-isde.canada.ca/site/office-superintendent-bankruptcy/en/statistics-and-research/insolvency-statistics-canada-september-2026">BSF, statistiques de septembre 2026</a></li>
<li><a href="https://mnpdebt.ca/en/corporate/corporate-engagements/popeyes">MNP, quatre ordonnances et avis du syndic, 9 septembre 2026</a></li>
</ul>',
  '<p>Présentez la hausse avec les points de comparaison de 2024 et de 2025. Pour une exposition commerciale, rattachez les baux et les créances aux exploitants, aux garants et aux prêteurs concernés. Plusieurs dossiers juridiques peuvent correspondre à une même exposition économique.</p>',
  '',
  '[{"value": "236", "label": "Dossiers ontariens en hébergement et restauration sur douze mois"}, {"value": "+73", "label": "Variation par rapport aux douze mois précédents"}, {"value": "9 sur 12", "label": "Mois en hausse sur un an"}, {"value": "271", "label": "Total comparable sur douze mois en septembre 2024"}]',
  'economy-179.jpg',
  'Des raccords inutilisés dans une cuisine de restaurant illustrent la capacité laissée vacante après une fermeture.',
  3,
  '2026-12-07T07:24:32',
  'entity:osb,theme:insolvency,theme:ontario,theme:food-services,theme:commercial-credit',
  1,
  'Bureau du surintendant des faillites, fichier mensuel SCIAN de septembre 2026, Ontario | https://ised-isde.canada.ca/site/office-superintendent-bankruptcy/sites/default/files/documents/historical_insolvency_statistics_-_naics_monthly_sept_2026.csv
BSF, statistiques de septembre 2026 | https://ised-isde.canada.ca/site/office-superintendent-bankruptcy/en/statistics-and-research/insolvency-statistics-canada-september-2026
MNP, quatre ordonnances et avis du syndic, 9 septembre 2026 | https://mnpdebt.ca/en/corporate/corporate-engagements/popeyes',
  '2026/12/07/ontario-hospitality-insolvency-estates-monthly-breadth'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/07/modules-solaires-certification-droits-frontiere-etats-unis',
  'geo',
  'article',
  'Pour un envoi solaire, la certification peut changer de 200 000 $ US les droits à la frontière américaine',
  'À valeur en douane égale, les droits prévus à l’article 232 dépendent de la vente ou du contrat que l’importateur peut certifier.',
  '<p>Pour un envoi assujetti de 1 mégawatt déclaré à 0,20 $ US le watt, les droits de l’article 232 s’élèveraient à 210 000 $ US avec certification et à 410 000 $ US au taux spécifique intégral, dans les deux cas avec un droit ad valorem de 15 %. La décision canadienne de septembre sur certains modules chinois relève d’un autre régime.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Deux envois de modules peuvent avoir la même valeur déclarée et la même puissance nominale, mais entraîner des droits américains différents. Depuis le 4 décembre, l’écart peut dépendre de ce que l’importateur est en mesure de certifier au sujet d’une vente ultérieure ou d’un contrat déjà conclu.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;box-sizing:border-box;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">DEUX CALCULS DES DROITS POUR LES MÊMES MODULES</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">20 ¢ US/W</span>
<span style="font-size:13px;color:#56585B;">ÉCART À 20 ¢ US PAR WATT DÉCLARÉ</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">CENTS US PAR WATT</span>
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
function ylab(ticks, yp, f){ ticks.forEach(function(t){ T(margin.left - 6, yp(t) + 3, f(t), "end", 8.5, "#aaaaaa"); }); }
function axes(){ L(margin.left, FLOOR, RIGHT, FLOOR, "#d8d8d8", 1); L(margin.left, MT, margin.left, FLOOR, "#d8d8d8", 1); }
function lw(s, fs){ return Math.ceil(s.length * fs * 0.68); }
function fmt(v){ return String(Math.round(v)).replace(/\B(?=(\d{3})+(?!\d))/g, ","); }
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 9 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 3, s, "middle", 9, "#111111", "700"); }
var navy = "#1A3560", dark = "#4A5568", grey = "#56585B", gridline = "#D0D0D0";
var red = "#8A3030", green = "#397955";
svg.setAttribute("role","img");
svg.appendChild(el("title",{}, "Deux calculs de droits américains pour les mêmes modules solaires"));
Rc(0,0,W,H,"#FFFFFF");
function text(x,y,value,align,size,color,weight) {
  return T(x,y,value,align || "start",size || 13,color || dark,weight);
}
function mark(x,y,s){
  var w=Math.max(36,Math.ceil(s.length*7)+12);
  x=Math.min(W-w-5,Math.max(x,2));
  svg.appendChild(el("rect",{x:x,y:y,width:w,height:16,fill:"#E8A825",rx:3}));
  text(x+w/2,y+12,s,"middle",10,"#111111","700");
}
function horizontal(ticks, y, format, x1, x2){
  ticks.forEach(function(t){
    L(x1,y(t),x2,y(t),gridline,.7,null,.7);
    text(x1-8,y(t)+4,format(t),"end",12,grey);
  });
}

var rows = [[0.1,0.295,0.395],[0.2,0.21,0.41],[0.3,0.125,0.425],[0.38,0.057,0.437],[0.45,0.0675,0.4475]];
var x=function(v){return 55+(v-.10)/.35*580;};
var y=function(v){return 250-v/.50*185;};
horizontal([0,.1,.2,.3,.4,.5],y,function(v){return Math.round(v*100)+"¢";},55,636);
[.10,.20,.30,.38,.45].forEach(function(v){
  text(x(v),273,Math.round(v*100)+"¢","middle",13,grey);
});
text(344,293,"Valeur déclarée par watt","middle",13,grey);
text(58,20,"●  Droit spécifique intégral","start",14,red,"700");
text(275,20,"●  Écart avec certification","start",14,navy,"700");
[1,2].forEach(function(k){
  var c=k===1?navy:red;
  var p=rows.map(function(r,i){return (i?"L":"M")+x(r[0])+","+y(r[k]);}).join(" ");
  Pa(p,c,1.8);
  Ci(x(.20),y(rows[1][k]),5,c);
});
L(x(.20),y(.21),x(.20),y(.41),dark,1.2,"3 3");
mark(x(.20)+7,y(.31)-8,"Écart de 20 ¢");
L(x(.38),56,x(.38),y(0),dark,.75,"3 3");
text(x(.38)-5,48,"Seuil de 38 ¢","end",13,grey);
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Douanes américaines (CBP), CSMS 70580692 | Scénarios de HDQ &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Droits de l’article 232 seulement, pour un module assujetti au taux de 15 % sans exclusion. Un cent américain par watt équivaut à 10 000 $ US par mégawatt.</p>

<h2>Deux composantes du droit américain</h2>
<p>Pour des modules cristallins assujettis au taux général, le service des douanes américain (CBP) applique d’abord 15 % à la valeur déclarée. La deuxième composante est liée au prix minimal de 0,38 $ US le watt. Sous la position tarifaire 9903.45.46, elle correspond à la différence entre le minimum et la valeur déclarée par watt, avec un plancher de zéro. Sous la position 9903.45.50, elle vaut 0,38 $ US le watt en entier.</p>
<p>Un envoi d’un million de watts à 0,20 $ US le watt présente une valeur déclarée de 200 000 $ US. Le droit de 15 % est de 30 000 $ US. La seconde composante ajoute 180 000 $ US avec certification, contre 380 000 $ US au taux spécifique intégral. À 0,30 $ US le watt, les droits totaux seraient de 125 000 $ US et de 425 000 $ US, respectivement.</p>
<p>À 0,20 $ US le watt, la valeur déclarée et les seuls droits de l’article 232 totalisent ainsi 410 000 $ US ou 610 000 $ US. Tant que les deux prix comparés demeurent sous le seuil de 0,38 $ US, une réduction d’un cent américain du prix déclaré par watt réduit ce coût de 1 500 $ US par mégawatt avec certification, contre 11 500 $ US au taux intégral. Dans le premier cas, le droit calculé sur l’écart absorbe l’essentiel de la réduction de prix. Les montants excluent le transport et les autres droits et frais.</p>
<h2>La certification dépend de la vente</h2>
<p>Le CBP prévoit notamment une première vente à une partie américaine non liée à un prix au moins égal au minimum applicable, une première vente admissible du produit en aval, ou un contrat de durée limitée prévoyant un prix et une quantité fixes et conclu avant le 6 août 2026. Une valeur déclarée basse ne permet pas à elle seule de déterminer si la certification est possible. Il faut distinguer la valeur en douane du prix auquel le produit sera vendu.</p>
<p>En septembre, le Tribunal canadien du commerce extérieur a annulé son ordonnance sur certains modules et laminés photovoltaïques chinois. Il a ainsi mis fin aux droits antidumping et compensateurs canadiens liés à cette ordonnance. Un envoi expédié d’un entrepôt canadien aux États-Unis demeure soumis à une analyse distincte du classement, de l’origine et des modalités d’entrée.</p>
<p>Canadian Solar indiquait le 3 décembre que ses lignes texanes avaient atteint une capacité nominale de 10 GWc et que sa première phase de cellules en Indiana était entrée en production à pleine échelle le 1er octobre. Cette solution de production existe au sein du réseau d’un fournisseur. Les chiffres ne permettent pas d’estimer combien de commandes américaines pourraient être servies par ce réseau.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://content.govdelivery.com/accounts/USDHSCBP/bulletins/434f9d4">Service des douanes américain, bulletin CSMS 70580692 du 3 décembre 2026</a></li>
<li><a href="https://tcce-citt.gc.ca/en/news/tribunal-terminates-expiry-review-photovoltaic-modules-and-laminates-china">Tribunal canadien du commerce extérieur, RR-2020-001, 17 septembre 2026</a></li>
<li><a href="https://canadiansolar.gcs-web.com/news-releases/news-release-details/canadian-solar-reports-third-quarter-2026-results">Canadian Solar, résultats du troisième trimestre, 3 décembre 2026</a></li>
</ul>',
  '<p>Demandez à l’importateur ou au courtier le calcul écrit des droits avec l’origine, le classement, la valeur déclarée, la puissance et le fondement de la certification. Comparez les offres à périmètre de coût livré égal et vérifiez qui assume la différence si la vente ou le contrat admissible échoue.</p>',
  '',
  '[{"value": "0,38 $ US/W", "label": "Prix minimal ou droit spécifique selon le traitement douanier"}, {"value": "200 000 $ US", "label": "Écart de droits lié à la certification dans l’exemple de 1 MW"}, {"value": "4 déc.", "label": "Entrée en vigueur pour les importations américaines visées"}]',
  'geo-179.jpg',
  'Un module photovoltaïque cristallin de profil dans un poste de contrôle qualité.',
  3,
  '2026-12-07T07:26:32',
  'entity:cbp,entity:citt,theme:solar,theme:section-232,theme:import-duties',
  1,
  'Service des douanes américain, bulletin CSMS 70580692 du 3 décembre 2026 | https://content.govdelivery.com/accounts/USDHSCBP/bulletins/434f9d4
Tribunal canadien du commerce extérieur, RR-2020-001, 17 septembre 2026 | https://tcce-citt.gc.ca/en/news/tribunal-terminates-expiry-review-photovoltaic-modules-and-laminates-china
Canadian Solar, résultats du troisième trimestre, 3 décembre 2026 | https://canadiansolar.gcs-web.com/news-releases/news-release-details/canadian-solar-reports-third-quarter-2026-results',
  '2026/12/07/solar-module-us-certification-duty-border-cost'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/07/descartes-marge-reference-seuil-contribution',
  'market',
  'article',
  'Descartes part de nouveau sous 40 %. Tout dépend de la contribution des ventes supplémentaires',
  'Sur huit trimestres, la marge publiée a dépassé le ratio de référence. Le calcul du seuil de 40 % dépend de la contribution des nouvelles ventes, tandis que l’écart historique intègre aussi les acquisitions et les devises.',
  '<p>Pour son trimestre de janvier, Descartes part d’un excédent de référence de 72,5 M$ US sur des revenus de référence de 187 M$ US, soit 38,8 %. Ses huit ratios de référence précédents étaient également sous 40 %, tandis que la marge de BAIIA ajusté publiée dépassait chaque fois 44 %. Sur la base de départ, il manque 2,3 M$ US pour atteindre 40 %. Les ventes supplémentaires nécessaires dépendent de leur contribution après les coûts associés.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>La mesure de référence de Descartes pour le trimestre qui se termine en janvier donne un ratio de 38,8 %, sous la fourchette opérationnelle de 40 % à 45 % de marge de BAIIA ajusté. HDQ a comparé la base de planification de la société de logiciels logistiques de Waterloo avec les résultats publiés de huit trimestres achevés. Dans les huit cas, le ratio de référence était sous 40 % et la marge de BAIIA ajusté dépassait 44 %.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;box-sizing:border-box;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">LES RATIOS DE RÉFÉRENCE SONT TOUS SOUS 40 %</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">38,8 %</span>
<span style="font-size:13px;color:#56585B;">DERNIER RATIO DE RÉFÉRENCE</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">TRIMESTRES FINANCIERS</span>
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
function ylab(ticks, yp, f){ ticks.forEach(function(t){ T(margin.left - 6, yp(t) + 3, f(t), "end", 8.5, "#aaaaaa"); }); }
function axes(){ L(margin.left, FLOOR, RIGHT, FLOOR, "#d8d8d8", 1); L(margin.left, MT, margin.left, FLOOR, "#d8d8d8", 1); }
function lw(s, fs){ return Math.ceil(s.length * fs * 0.68); }
function fmt(v){ return String(Math.round(v)).replace(/\B(?=(\d{3})+(?!\d))/g, ","); }
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 9 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 3, s, "middle", 9, "#111111", "700"); }
var navy = "#1A3560", dark = "#4A5568", grey = "#56585B", gridline = "#D0D0D0";
var red = "#8A3030", green = "#397955";
svg.setAttribute("role","img");
svg.appendChild(el("title",{}, "Ratios de référence et marges de BAIIA ajusté publiées"));
Rc(0,0,W,H,"#FFFFFF");
function text(x,y,value,align,size,color,weight) {
  return T(x,y,value,align || "start",size || 13,color || dark,weight);
}
function mark(x,y,s){
  var w=Math.max(36,Math.ceil(s.length*7)+12);
  x=Math.min(W-w-5,Math.max(x,2));
  svg.appendChild(el("rect",{x:x,y:y,width:w,height:16,fill:"#E8A825",rx:3}));
  text(x+w/2,y+12,s,"middle",10,"#111111","700");
}
function horizontal(ticks, y, format, x1, x2){
  ticks.forEach(function(t){
    L(x1,y(t),x2,y(t),gridline,.7,null,.7);
    text(x1-8,y(t)+4,format(t),"end",12,grey);
  });
}

var rows = [["T4 2025",38.062283737024224,44.776119402985074],["T1 2026",38.275862068965516,44.516893894487254],["T2 2026",38.538205980066444,44.605116796440484],["T3 2026",38.73015873015873,45.55141182738413],["T4 2026",38.81987577639752,46.00622406639004],["T1 2027",39.329268292682926,46.38429752066116],["T2 2027",39.349112426035504,46.941819990054704],["T3 2027",38.39779005524862,45.762711864406775],["T4 2027",38.770053475935825,null]];
var x=function(v){return 116+(v-36)/13*526;};
[36,38,40,42,44,46,48].forEach(function(v){
  L(x(v),51,x(v),309,v===40?dark:gridline,v===40?1.3:.6,v===40?"3 3":null,.85);
  text(x(v),329,v+"%","middle",12,grey);
});
text(8,23,"●  Ratio de référence","start",14,navy,"700");
text(244,23,"●  Marge de BAIIA ajusté publiée","start",14,green,"700");
rows.forEach(function(r,i){
  var y=65+i*27;
  text(8,y+4,r[0],"start",13,dark);
  if(r[2]!==null){L(x(r[1]),y,x(r[2]),y,gridline,1.5);Ci(x(r[2]),y,5,green);}
  Ci(x(r[1]),y,4.5,navy);
  if(r[2]===null)mark(x(r[1])+9,y-8,"38,8 % · réf.");
});
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Rapports de gestion, présentation aux investisseurs et communiqués de Descartes | Calculs de HDQ &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Excédent de référence rapporté aux revenus de référence, puis BAIIA ajusté publié rapporté aux revenus publiés. Les périmètres diffèrent. Le T4 2027 est en cours.</p>

<h2>Un écart qui comprend les acquisitions et les devises</h2>
<p>Au 1er novembre, Descartes estimait ses revenus de référence à 187 M$ US et ses charges de référence à 114,5 M$ US, soit un excédent de 72,5 M$ US. La comparaison pour le troisième trimestre utilise le point de référence du 1er septembre, un mois après le début du trimestre et le jour de l’acquisition d’Extensiv. La société avait alors publié un excédent de 69,5 M$ US sur 181 M$ US de revenus de référence. Le BAIIA ajusté publié a atteint 99,9 M$ US sur des revenus de 218,3 M$ US. Les écarts sont de 30,4 M$ US et de 37,3 M$ US, respectivement.</p>
<p>Sur huit trimestres, le BAIIA ajusté publié a dépassé l’excédent de référence d’environ 19,6 M$ à 30,4 M$ US. Les deux écarts les plus récents s’établissent à 27,9 M$ US et à 30,4 M$ US. L’indicateur de planification exclut les ventes futures attendues et leurs coûts et repose sur des taux de change déterminés. Les résultats publiés reflètent aussi les acquisitions, leur date de consolidation, les devises et les coûts.</p>
<p>La note d’acquisition indique que les cinq sociétés acquises au cours de l’exercice 2027 ont apporté 18,3 M$ US de revenus comptabilisés au troisième trimestre depuis leurs dates d’acquisition respectives. Pour un groupe d’acquisitions plus large, les revenus pro forma non audités s’établissent à 223,1 M$ US en présumant une réalisation au 1er février 2025, soit 4,8 M$ US de plus que les revenus publiés. Ces calculs reposent sur des périodes et périmètres différents. Ils ne permettent pas d’isoler la part des acquisitions dans l’écart de BAIIA ajusté.</p>
<h2>Le dénominateur augmente avec les ventes</h2>
<p>Sur 187 M$ US, 40 % correspondent à 74,8 M$ US, soit 2,3 M$ US de plus que l’excédent de référence. Chaque dollar de revenu supplémentaire augmente aussi le dénominateur. S’il contribue pour 0,60 $ US au BAIIA ajusté, seuls 0,20 $ US servent à résorber l’écart initial, puisque 0,40 $ US sont nécessaires pour maintenir le ratio cible sur ce revenu.</p>
<p>Avec une contribution marginale de 60 %, il faut donc 11,5 M$ US de revenus supplémentaires. À 50 %, il en faut 23 M$ US et à 70 %, environ 7,7 M$ US. À 40 %, les ventes seules ne comblent jamais le manque initial. La composition des ventes, les charges et les devises peuvent modifier le résultat même si le volume de nouvelles ventes demeure identique.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www.sec.gov/Archives/edgar/data/1050140/000092963826004568/exhibit99-1.htm">Descartes, rapport de gestion et états financiers du T3 2027</a></li>
<li><a href="https://www.descartes.com/resources/news/descartes-announces-fiscal-2027-third-quarter-financial-results">Descartes, résultats du T3 2027, 2 décembre 2026</a></li>
<li><a href="https://www.fool.com/earnings/call-transcripts/2026/12/03/descartes-dsgx-q3-2027-earnings-call-transcript/">Descartes, conférence du 2 décembre, transcription publiée le 3 décembre</a></li>
<li><a href="https://www.descartes.com/resources/news/descartes-announces-fiscal-2027-second-quarter-financial-results">Descartes, résultats du T2 2027</a></li>
<li><a href="https://www.descartes.com/sites/default/files/media/documents/2026-09/Q2FY27%20Shareholder%20Report%20Final.pdf">Descartes, rapport de gestion du T2 2027, septembre 2026</a></li>
<li><a href="https://www.descartes.com/sites/default/files/media/documents/2026-06/Q1FY27%20Shareholder%20Report%20Final.pdf">Descartes, rapport de gestion du T1 2027, juin 2026</a></li>
<li><a href="https://www.descartes.com/sites/default/files/media/documents/2026-03/Q4FY26%20Shareholder%20Report%20Final.pdf">Descartes, rapport de gestion du T4 2026, mars 2026</a></li>
<li><a href="https://www.descartes.com/sites/default/files/media/documents/2025-12/IR-Presentation-FY26Q3-Final.pdf">Descartes, présentation du T3 2026, décembre 2025</a></li>
</ul>',
  '<p>Modélisez le trimestre de janvier avec plusieurs taux de contribution et suivez séparément les acquisitions et les devises. À la publication des résultats, rapprochez l’évolution du BAIIA ajusté des flux de trésorerie d’exploitation et de la note d’acquisition.</p>',
  '',
  '[{"value": "38,8 %", "label": "Excédent de référence divisé par les revenus de référence, T4 2027"}, {"value": "2,3 M$ US", "label": "Écart à 40 % sur les revenus de référence du trimestre"}, {"value": "11,5 M$ US", "label": "Revenus supplémentaires nécessaires à un taux de contribution de 60 %"}]',
  'market-179.jpg',
  'Des cartons se dirigent vers deux voies sur un convoyeur logistique.',
  3,
  '2026-12-07T07:28:32',
  'entity:descartes,theme:logistics-software,theme:adjusted-ebitda,theme:acquisitions',
  1,
  'Descartes, rapport de gestion et états financiers du T3 2027 | https://www.sec.gov/Archives/edgar/data/1050140/000092963826004568/exhibit99-1.htm
Descartes, résultats du T3 2027, 2 décembre 2026 | https://www.descartes.com/resources/news/descartes-announces-fiscal-2027-third-quarter-financial-results
Descartes, conférence du 2 décembre, transcription publiée le 3 décembre | https://www.fool.com/earnings/call-transcripts/2026/12/03/descartes-dsgx-q3-2027-earnings-call-transcript/
Descartes, résultats du T2 2027 | https://www.descartes.com/resources/news/descartes-announces-fiscal-2027-second-quarter-financial-results
Descartes, rapport de gestion du T2 2027, septembre 2026 | https://www.descartes.com/sites/default/files/media/documents/2026-09/Q2FY27%20Shareholder%20Report%20Final.pdf
Descartes, rapport de gestion du T1 2027, juin 2026 | https://www.descartes.com/sites/default/files/media/documents/2026-06/Q1FY27%20Shareholder%20Report%20Final.pdf
Descartes, rapport de gestion du T4 2026, mars 2026 | https://www.descartes.com/sites/default/files/media/documents/2026-03/Q4FY26%20Shareholder%20Report%20Final.pdf
Descartes, présentation du T3 2026, décembre 2025 | https://www.descartes.com/sites/default/files/media/documents/2025-12/IR-Presentation-FY26Q3-Final.pdf',
  '2026/12/07/descartes-baseline-margin-conversion-hurdle'
);
