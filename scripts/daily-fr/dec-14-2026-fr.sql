INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/14/avance-fonds-delai-grace-fetes',
  'behaviour',
  'article',
  'Une avance de fonds de 2 000 $ peut coûter 36 $ avant la prochaine échéance',
  'Le paiement intégral du relevé n’efface pas les intérêts déjà courus sur une avance de fonds.',
  '<p>Un manque temporaire de liquidités pendant les Fêtes peut transformer une carte de crédit familière en un produit d’emprunt différent. Une avance de 2 000 $ à un taux annuel illustratif de 22 % coûte environ 36 $ d’intérêts en 30 jours, avant les frais. Un achat admissible de 2 000 $ peut ne coûter aucun intérêt si le solde du relevé est payé intégralement à temps.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>L’habitude de payer intégralement sa carte de crédit chaque mois est saine. Elle ne rend toutefois pas toutes les opérations effectuées avec cette carte exemptes d’intérêts. L’Agence de la consommation en matière financière du Canada (ACFC) distingue les achats des avances de fonds et des opérations assimilées à des avances. Ces dernières portent intérêt dès la date de l’opération, et non à l’échéance du relevé.</p>
<p>HDQ a comparé le coût d’un achat admissible de 2 000 $ et celui d’une avance de fonds du même montant au taux annuel illustratif de 22 %. Si les deux sont réglés en 30 jours, le premier ne coûte aucun intérêt si le relevé applicable est payé intégralement à temps. La seconde entraîne environ 36,16 $ d’intérêts simples calculés quotidiennement sur un solde inchangé. Après sept jours, le coût est de 8,44 $; après 14 jours, il atteint 16,88 $. Le mode de calcul de l’émetteur, les dates d’inscription et les frais peuvent modifier ces montants.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Deux calendriers d’intérêts</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">36,16 $</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">$ CA · intérêts illustratifs</span>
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
var margin = {left:65, right:24, top:18, bottom:46};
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
var labels=["7 jours","14 jours","30 jours"], names=["Achat","Avance de fonds"], fr=true;
function fmtN(v,n){return v.toFixed(n).replace(".",fr?",":".");}
function legend(x,y,i,col){Rc(x,y-9,12,8,col);T(x+17,y,names[i],"start",11,"#56585b");}

var V=[8.44,16.88,36.16], X=[7,14,30], yMax=45;
function yp(v){return FLOOR-v/yMax*PH;} function xp(v){return margin.left+v/33*PW;}
grid([0,10,20,30,40],yp);ylab([0,10,20,30,40],yp,function(v){return fmtN(v,0);});
L(xp(0),yp(0),xp(30),yp(36.16),"#8a3030",1.8);L(xp(0),yp(0),xp(30),yp(0),"#397955",1.8);
X.forEach(function(d,i){var x=xp(d),y=yp(V[i]);Ci(x,y,4,"#8a3030");Ci(x,yp(0),3.5,"#397955");T(x,FLOOR+17,labels[i],"middle",11,"#56585b");if(i<2)H2(x,y-12,fmtN(V[i],2),"middle",11,"#8a3030","700");});
pill(xp(30),yp(36.16),"36,16 $",-14);legend(90,MT+15,0,"#397955");legend(90,MT+32,1,"#8a3030");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">ACFC; calculs de HDQ &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Intérêts simples quotidiens sur 2 000 $ à 22 %, hors frais; achat admissible payé intégralement à temps.</p>

<p>La distinction importe en décembre, car le besoin de liquidités et l’échéance du paiement ne coïncident pas nécessairement. Un ménage peut détenir des actifs considérables dans un placement à terme ou un compte enregistré, mais disposer de peu de liquidités immédiates. Une carte utilisée pour un achat ou pour obtenir de l’argent peut générer des coûts très différents, même pour un ménage aux antécédents de paiement irréprochables.</p>
<p>Les opérations assimilées à des avances méritent aussi une attention particulière. L’ACFC précise que certaines conventions peuvent notamment traiter les mandats comme des avances; il faut vérifier les définitions de l’émetteur. Les transferts de solde ne bénéficient pas non plus du délai de grâce ordinaire des achats. Un taux promotionnel plus faible ou une autre source de financement peut changer le calcul. Les frais d’avance peuvent être fixes, proportionnels ou combiner les deux.</p>
<p>Il s’agit d’une illustration de planification, non d’une mesure des frais réellement subis par les emprunteurs. Elle suppose l’absence d’autre solde, de frais et de capitalisation, ainsi qu’un remboursement complet au terme indiqué. Il faut donc demander non seulement si le client paie sa carte en entier, mais aussi quelles opérations portent intérêt dès le premier jour.</p>
<h2>Sources</h2>
<ul><li><a href="https://www.canada.ca/en/financial-consumer-agency/services/credit-cards/credit-card-work.html">FCAC, How credit cards work / ACFC, Fonctionnement des cartes de crédit</a></li></ul>',
  '<p>Demandez aux clients qui prévoient un manque temporaire de liquidités quelle opération ils envisagent et à quelle date ils pourront la rembourser. Comparez le coût total des sources de liquidités accessibles, y compris les frais et le début de la période d’intérêt.</p>',
  '',
  '[{"value":"36,16 $","label":"Intérêts illustratifs de l’avance sur 30 jours"},{"value":"0 $","label":"Intérêts sur un achat admissible payé à temps"},{"value":"22 %","label":"Taux annuel illustratif de l’avance"}]',
  'behaviour-185.jpg',
  'Une carte à un guichet automatique illustre la distinction entre un achat et un emprunt qui porte immédiatement intérêt.',
  3,
  '2026-12-14T12:47:21',
  'theme:credit-cards,theme:liquidity,theme:client-communication',
  1,
  'FCAC, How credit cards work / ACFC, Fonctionnement des cartes de crédit — https://www.canada.ca/en/financial-consumer-agency/services/credit-cards/credit-card-work.html',
  '2026/12/14/cash-advance-grace-period-holiday-borrowing'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/14/celi-non-resident-deux-impots-mensuels',
  'tax',
  'article',
  'Un versement de 10 000 $ au CELI d’un non-résident peut déclencher deux impôts mensuels',
  'Des droits de cotisation inutilisés peuvent éviter l’impôt sur l’excédent, mais ne rendent pas la cotisation d’un non-résident libre d’impôt.',
  '<p>Un Canadien devenu non-résident peut conserver son CELI, mais une nouvelle cotisation de 10 000 $ peut entraîner un impôt canadien de 100 $ pour le mois, même si ses droits suffisent. Si la totalité de la cotisation est aussi excédentaire, les deux impôts mensuels distincts de 1 % peuvent porter la facture à 200 $.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Les révisions de fin d’année du CELI commencent souvent par le calcul des droits de cotisation. Pour un client établi à l’étranger, ce n’est que la moitié de l’analyse. L’Agence du revenu du Canada (ARC) distingue l’impôt sur les cotisations de non-résident de l’impôt sur les cotisations excédentaires. Les deux peuvent viser une même cotisation.</p>
<p>HDQ a comparé quatre versements hypothétiques de 10 000 $, en supposant une cotisation ordinaire, aucun excédent antérieur et un retrait complet pendant le mois de cotisation si elle est imposable. Un résident disposant de droits suffisants ne paie aucun de ces impôts. Un résident sans droits paie 100 $ sur l’excédent. Un non-résident ayant des droits suffisants paie 100 $ sur sa cotisation de non-résident. Un non-résident sans droits peut payer les deux, soit 200 $. Les deux taux sont de 1 % par mois, mais les assiettes diffèrent.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Deux impôts mensuels indépendants</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">200 $</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">$ CA · scénario sur un mois</span>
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
var margin = {left:65, right:24, top:18, bottom:46};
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
var labels=["R\u00e9s. / droits","R\u00e9s. / aucun droit","Non-r\u00e9s. / droits","Non-r\u00e9s. / aucun droit"], names=["Sur l\u2019exc\u00e9dent","Sur la cotisation non-r\u00e9s."], fr=true;
function fmtN(v,n){return v.toFixed(n).replace(".",fr?",":".");}
function legend(x,y,i,col){Rc(x,y-9,12,8,col);T(x+17,y,names[i],"start",11,"#56585b");}

var A=[0,100,0,100],B=[0,0,100,100], ymax=250;
function yp(v){return FLOOR-v/ymax*PH;}function xp(i){return margin.left+(i+0.5)*PW/4;}
grid([0,50,100,150,200],yp);ylab([0,50,100,150,200],yp,function(v){return fmtN(v,0);});
A.forEach(function(a,i){var x=xp(i);if(a)Rc(x-32,yp(a),64,FLOOR-yp(a),"#4a5568");if(B[i])Rc(x-32,yp(a+B[i]),64,yp(a)-yp(a+B[i]),"#8a3030");if(i<3)T(x,yp(a+B[i])-8,fmtN(a+B[i],0),"middle",12,"#4a5568","700");T(x,FLOOR+18,labels[i],"middle",10,"#56585b");});
pill(xp(3)+35,yp(200),"200 $",-12);legend(80,MT+10,0,"#4a5568");legend(290,MT+10,1,"#8a3030");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">ARC; calculs de HDQ &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Cotisation ordinaire de 10 000 $; retrait intégral le même mois si imposable; aucun excédent antérieur.</p>

<p>L’impôt sur l’excédent repose sur l’excédent le plus élevé du mois. Retirer l’excédent avant la fin du mois évite généralement un mois additionnel d’impôt, et non l’impôt du mois courant. L’impôt sur la cotisation du non-résident s’applique tant que la cotisation imposable demeure dans le CELI, y compris le mois de son retrait intégral ou du retour à la résidence canadienne. Selon l’ARC, un retrait partiel de cette cotisation ne réduit pas cet impôt.</p>
<p>Un client n’a pas à fermer son CELI uniquement parce qu’il cesse d’être résident du Canada. Le traitement fiscal canadien des avoirs existants, l’admissibilité aux cotisations et le traitement du compte par le pays de résidence sont des questions distinctes. Aucun nouveau droit annuel ne s’accumule durant une année civile entière de non-résidence; le plafond annuel est disponible si la personne est résidente durant une partie de l’année. La résidence fiscale ne dépend pas uniquement de la citoyenneté.</p>
<p>Les transferts admissibles et les cotisations exclues échappent à la règle ordinaire applicable aux cotisations des non-résidents. L’illustration ne vise donc pas tous les mouvements entre comptes. Confirmez la date de changement de résidence, les droits inutilisés, le mécanisme de transfert et le traitement par l’administration fiscale étrangère. Un retrait suivi d’un nouveau versement n’est pas nécessairement un transfert direct admissible.</p>
<h2>Sources</h2>
<ul><li><a href="https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/tax-free-savings-account/owing-tax/non-resident.html">CRA, Tax on non-resident TFSA contributions / ARC, impôt sur les cotisations de non-résident</a></li><li><a href="https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/tax-free-savings-account/owing-tax/excess.html">CRA, Tax on excess TFSA amounts / ARC, impôt sur l’excédent</a></li><li><a href="https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/tax-free-savings-account/non-resident.html">CRA, How non-residency affects your TFSA / ARC, incidence de la non-résidence</a></li></ul>',
  '<p>Ajoutez une vérification de la résidence fiscale aux instructions de fin d’année concernant les comptes enregistrés. Examinez les cotisations et retraits datés des clients ayant déménagé à l’étranger et coordonnez les corrections avec leur fiscaliste; les droits disponibles ne suffisent pas.</p>',
  '',
  '[{"value":"1 %","label":"Impôt mensuel sur la cotisation du non-résident"},{"value":"1 %","label":"Impôt mensuel sur l’excédent maximal"},{"value":"200 $","label":"Illustration du cumul sur un mois"}]',
  'tax-185.jpg',
  'Deux cadenas imbriqués évoquent deux restrictions indépendantes qui peuvent viser une même opération.',
  3,
  '2026-12-14T12:49:21',
  'theme:tfsa,theme:cross-border-tax,theme:registered-accounts',
  1,
  'CRA, Tax on non-resident TFSA contributions / ARC, impôt sur les cotisations de non-résident — https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/tax-free-savings-account/owing-tax/non-resident.html | CRA, Tax on excess TFSA amounts / ARC, impôt sur l’excédent — https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/tax-free-savings-account/owing-tax/excess.html | CRA, How non-residency affects your TFSA / ARC, incidence de la non-résidence — https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/tax-free-savings-account/non-resident.html',
  '2026/12/14/nonresident-tfsa-two-monthly-taxes'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/14/inflation-novembre-ecart-essence',
  'economy',
  'article',
  'L’inflation canadienne recule de 0,7 point; sans l’essence, de 0,2 point',
  'La décélération liée à l’essence coïncide avec une accélération des tarifs aériens, ce qui souligne les limites de l’indice global pour les budgets des clients.',
  '<p>L’inflation canadienne a ralenti de 3,1 % à 2,4 % en novembre, tandis que la mesure excluant l’essence est passée de 2,2 % à 2,0 %. L’écart entre les deux taux publiés s’est resserré d’un demi-point de pourcentage. Cette comparaison permet de distinguer le répit de l’indicateur global des pressions qui subsistent dans le budget des clients.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Le rapport de novembre sur les prix à la consommation, publié ce matin par Statistique Canada, présente deux signaux d’inflation différents. Le taux annuel d’ensemble a reculé de sept dixièmes de point de pourcentage. Sans l’essence, le recul se limite à deux dixièmes. Les deux mesures ralentissent, mais dans des proportions très différentes.</p>
<p>HDQ a calculé l’écart entre les taux annuels publiés pour l’ensemble et pour l’ensemble sans l’essence : 0,9 point de pourcentage en octobre et 0,4 en novembre. L’écart a diminué de 0,5 point. Ces indices étant construits séparément et leurs taux publiés étant arrondis, il ne s’agit pas d’une décomposition exacte des contributions. La comparaison montre le rapprochement de l’indice global et d’une mesure de référence définie.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Les taux global et sans essence convergent</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">0,4 pt</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">Variation sur 12 mois · %</span>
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
var margin = {left:65, right:24, top:18, bottom:46};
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
var labels=["Oct.","Nov."], names=["Ensemble","Sans l\u2019essence"], fr=true;
function fmtN(v,n){return v.toFixed(n).replace(".",fr?",":".");}
function legend(x,y,i,col){Rc(x,y-9,12,8,col);T(x+17,y,names[i],"start",11,"#56585b");}

var A=[3.1,2.4],B=[2.2,2.0],x=[margin.left+95,RIGHT-90];
function yp(v){return FLOOR-v/4*PH;}
grid([0,1,2,3,4],yp);ylab([0,1,2,3,4],yp,function(v){return fmtN(v,0)+"%";});
Pa("M"+x[0]+" "+yp(A[0])+" L"+x[1]+" "+yp(A[1]),"#1a3560",1.8);
Pa("M"+x[0]+" "+yp(B[0])+" L"+x[1]+" "+yp(B[1]),"#397955",1.8);
for(var i=0;i<2;i++){Ci(x[i],yp(A[i]),4,"#1a3560");Ci(x[i],yp(B[i]),4,"#397955");T(x[i],FLOOR+17,labels[i],"middle",12,"#56585b");H2(x[i],yp(A[i])-12,fmtN(A[i],1)+"%","middle",12,"#1a3560","700");H2(x[i],yp(B[i])+18,fmtN(B[i],1)+"%","middle",12,"#397955","700");}
L(x[0]+18,yp(A[0]),x[0]+18,yp(B[0]),"#4a5568",1,"3,3");L(x[1]+18,yp(A[1]),x[1]+18,yp(B[1]),"#4a5568",1,"3,3");
pill(RIGHT, (yp(A[1])+yp(B[1]))/2,"0,4 pt",-1);legend(90,MT+11,0,"#1a3560");legend(255,MT+11,1,"#397955");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Statistique Canada, 14 décembre 2026; HDQ &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Taux annuels publiés d’octobre et de novembre; l’écart n’est pas la contribution exacte de l’essence.</p>

<p>La série de l’essence explique le sens du mouvement. Ses prix dépassaient de 11,1 % ceux de novembre 2025, contre 30,9 % en octobre. Sur un mois, l’indice a reculé de 13,6 %. Les prix du transport aérien ont pourtant accéléré, passant de 21,6 % à 26,0 % sur un an. Statistique Canada évoque notamment le coût élevé du carburéacteur, une réduction des places disponibles et une demande soutenue. Les dépenses de transport ne forment pas un ensemble homogène.</p>
<p>Le portrait de l’alimentation est lui aussi nuancé. L’inflation des produits alimentaires achetés en magasin a ralenti de 2,0 % à 1,5 %, mais les prix demeuraient supérieurs de 33 % à ceux de novembre 2020. Un ralentissement ne renverse pas les hausses cumulatives. La distinction importe pour vérifier si le budget du client permet de maintenir le même niveau réel de retraits.</p>
<p>Un changement dans les données entre en vigueur aujourd’hui : Statistique Canada cesse de publier l’IPC-comm, tandis que l’IPC-tronq et l’IPC-méd continuent d’être publiés. L’indice sans l’essence utilisé ici ne remplace pas les mesures de l’inflation fondamentale de la Banque du Canada; il isole un produit aux fins d’une comparaison précise. L’IPC de décembre doit paraître le 18 janvier. Il sera utile de vérifier si l’écart reste étroit malgré les fluctuations de l’énergie.</p>
<h2>Sources</h2>
<ul><li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261214/dq261214a-eng.htm">Statistics Canada, Consumer Price Index, November 2026 / Statistique Canada, Indice des prix à la consommation, novembre 2026</a></li></ul>',
  '<p>Soumettez séparément les hypothèses de transport, d’alimentation et de logement à des tests de sensibilité pour les clients aux dépenses concentrées. Un ajustement uniforme à l’inflation peut être trompeur si leurs frais de déplacement ou de chauffage s’écartent fortement du panier national.</p>',
  '',
  '[{"value":"2,4 %","label":"Inflation globale de novembre"},{"value":"2,0 %","label":"Inflation sans l’essence en novembre"},{"value":"0,5 pt","label":"Resserrement de l’écart"},{"value":"26,0 %","label":"Inflation annuelle du transport aérien"}]',
  'economy-185.jpg',
  'Un avion sur un tarmac hivernal évoque les pressions divergentes sur les prix du transport routier et aérien.',
  3,
  '2026-12-14T12:51:21',
  'theme:inflation,theme:gasoline,theme:consumer-prices',
  1,
  'Statistics Canada, Consumer Price Index, November 2026 / Statistique Canada, Indice des prix à la consommation, novembre 2026 — https://www150.statcan.gc.ca/n1/daily-quotidien/261214/dq261214a-eng.htm',
  '2026/12/14/november-inflation-gasoline-gap-contracts'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/14/cables-chinois-exportateurs-mesures-commerciales',
  'geo',
  'article',
  'Le constat canadien sur les câbles vise le dumping, mais pas les subventions de chaque exportateur',
  'L’enquête sur les subventions d’un exportateur chinois a pris fin, contrairement à celle sur le dumping : une distinction importante pour l’approvisionnement canadien.',
  '<p>La décision définitive concernant certains câbles de bâtiment non armés de Chine établit une marge de dumping de 90,3 % pour les autres exportateurs, contre 25,2 % à 55,6 % pour trois exportateurs nommés. L’enquête sur les subventions a également pris fin pour l’un d’eux. Ces résultats montrent pourquoi l’importateur doit vérifier le produit, le producteur et le traitement de l’expédition plutôt qu’appliquer un taux unique par pays.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Les chaînes d’approvisionnement canadiennes en produits électriques et en matériaux de construction font face à de nouvelles mesures commerciales après les conclusions de dommage du Tribunal canadien du commerce extérieur (TCCE) du 26 novembre concernant certains câbles de bâtiment non armés de Chine. L’Agence des services frontaliers du Canada (ASFC) avait rendu ses décisions définitives le 27 octobre, avec une distinction importante entre le dumping et le subventionnement.</p>
<p>HDQ a comparé les quatre catégories d’exportateurs de la décision définitive. La marge de dumping était de 25,2 % pour Hebei Huatong, de 45,3 % pour Tianjin Feiya Fengda, de 55,6 % pour Zhejiang Cardiff et de 90,3 % pour les autres exportateurs. L’écart entre la marge nommée la plus faible et la catégorie résiduelle atteignait 65,1 points. Les montants de subvention exprimés en proportion du prix à l’exportation étaient respectivement de 3,1 %, 0,5 %, 2,2 % et 45,2 %. Le montant de 0,5 %, jugé minimal, a entraîné la fin de l’enquête sur le subventionnement pour cet exportateur.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Marges définitives de l’enquête par exportateur</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">90,3 %</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">% du prix à l’exportation</span>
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
var margin = {left:108, right:24, top:18, bottom:46};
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
var labels=["Hebei","Tianjin","Zhejiang","Autres"], names=["Marge de dumping","Montant de subvention"], fr=true;
function fmtN(v,n){return v.toFixed(n).replace(".",fr?",":".");}
function legend(x,y,i,col){Rc(x,y-9,12,8,col);T(x+17,y,names[i],"start",11,"#56585b");}

var A=[25.2,45.3,55.6,90.3],B=[3.1,.5,2.2,45.2];
function xp(v){return margin.left+v/100*PW;}function yp(i){return MT+48+i*52;}
[0,25,50,75,100].forEach(function(v){L(xp(v),MT+25,xp(v),FLOOR,"#d0d0d0",.5);T(xp(v),FLOOR+15,fmtN(v,0)+"%","middle",10,"#56585b");});
A.forEach(function(a,i){var y=yp(i);T(margin.left-10,y+4,labels[i],"end",12,"#56585b");L(xp(B[i]),y,xp(a),y,"#4a5568",1.6);Ci(xp(B[i]),y,5,"#4a5568");Ci(xp(a),y,5,"#8a3030");T(xp(B[i]),y+17,fmtN(B[i],1)+"%","middle",10,"#56585b");if(i!==3)H2(xp(a),y-10,fmtN(a,1)+"%","middle",11,"#8a3030","700");});
pill(xp(90.3)+8,yp(3),"90,3 %",-14);legend(130,MT+10,0,"#8a3030");legend(335,MT+10,1,"#4a5568");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">ASFC, 27 octobre 2026; HDQ &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Marges historiques de dumping, non les droits antidumping futurs. Enquête sur les subventions terminée pour Tianjin.</p>

<p>Il s’agit de marges historiques de l’enquête, non d’un barème de droits applicable aux expéditions futures. L’ASFC précise que les marges de dumping de la décision définitive ne correspondent pas aux droits antidumping à percevoir sur les importations futures. Les exportateurs nommés ayant collaboré peuvent recevoir des valeurs normales; le rapport entre la valeur normale applicable et le prix à l’exportation détermine le droit éventuel. La prescription ministérielle résiduelle, les subventions par mètre et la portée des marchandises comptent aussi.</p>
<p>La distinction juridique a une incidence concrète sur l’approvisionnement : un distributeur qui change de source en Chine ne peut présumer d’un traitement équivalent sur la seule foi du catalogue du fournisseur ou du pays d’origine. Les décisions visent seulement les marchandises assujetties; il faut vérifier la définition complète et les exclusions indépendamment des positions tarifaires.</p>
<p>Une enquête préliminaire de dommage distincte concernant les câbles électriques basse tension de Chine a commencé le 7 décembre. La décision est prévue le 2 février 2027. Il ne s’agit pas de conclusions définitives et il ne faut pas confondre cette procédure avec la mesure sur les câbles de bâtiment non armés. Les fournisseurs présents dans les deux marchés peuvent faire face à des calendriers réglementaires différents.</p>
<p>Pour la recherche en portefeuille, il faut notamment vérifier si l’émetteur achète les produits visés, connaît l’exportateur producteur et dispose de clauses contractuelles répartissant les frais additionnels. Les données ne chiffrent pas les droits payés par une société donnée et n’établissent pas de droit uniforme sur tous les câbles chinois.</p>
<h2>Sources</h2>
<ul><li><a href="https://cbsa-asfc.gc.ca/sima-lmsi/i-e/ubc2026/ubc2026-nf-eng.html">CBSA, Notice of final decisions / ASFC, avis de décisions définitives, 27 Oct. 2026</a></li><li><a href="https://www.canada.ca/en/international-trade-tribunal/news/2026/11/tribunal-finds-injurycertain-unarmoured-building-cables-from-china.html">CITT, injury finding / TCCE, conclusions de dommage, 26 Nov. 2026</a></li><li><a href="https://citt-tcce.gc.ca/en/news/tribunal-initiates-inquiry-low-voltage-power-cables-china">CITT, Low Voltage Power Cables inquiry / TCCE, enquête sur les câbles basse tension, 7 Dec. 2026</a></li></ul>',
  '<p>Invitez les clients industriels et du secteur de la construction à relier les spécifications de leurs intrants au véritable producteur et à l’importateur officiel. Pour les sociétés cotées, suivez les changements d’approvisionnement et la répercussion sur les prix plutôt que d’utiliser les marges d’enquête comme prévision du coût rendu.</p>',
  '',
  '[{"value":"90,3 %","label":"Marge d’enquête, autres exportateurs"},{"value":"65,1 pts","label":"Écart avec la marge nommée minimale"},{"value":"0,5 %","label":"Subvention minimale de l’exportateur Tianjin"}]',
  'geo-185.jpg',
  'Un câble électrique sectionné évoque la portée précise de la mesure commerciale canadienne.',
  3,
  '2026-12-14T12:53:21',
  'theme:trade-remedies,theme:china,theme:construction',
  1,
  'CBSA, Notice of final decisions / ASFC, avis de décisions définitives, 27 Oct. 2026 — https://cbsa-asfc.gc.ca/sima-lmsi/i-e/ubc2026/ubc2026-nf-eng.html | CITT, injury finding / TCCE, conclusions de dommage, 26 Nov. 2026 — https://www.canada.ca/en/international-trade-tribunal/news/2026/11/tribunal-finds-injurycertain-unarmoured-building-cables-from-china.html | CITT, Low Voltage Power Cables inquiry / TCCE, enquête sur les câbles basse tension, 7 Dec. 2026 — https://citt-tcce.gc.ca/en/news/tribunal-initiates-inquiry-low-voltage-power-cables-china',
  '2026/12/14/china-building-cable-exporter-specific-trade-remedies'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/14/terravest-liquidites-distribution-fonds-roulement',
  'market',
  'article',
  'TerraVest affiche 80 M$ de liquidités distribuables; il reste 8 M$ après les investissements et les remboursements locatifs',
  'La hausse du dividende accompagne des besoins en fonds de roulement et des investissements de croissance, qui ne sont pas déduits de la mesure des liquidités distribuables de la société.',
  '<p>TerraVest a dégagé 80,2 M$ de liquidités distribuables selon sa propre définition au dernier trimestre. HDQ a calculé que les flux de trésorerie d’exploitation, après tous les achats payés d’immobilisations corporelles et les remboursements de dettes locatives, s’élevaient à 8,3 M$. Ce montant dépassait encore les dividendes versés de 4,3 M$, mais présente un autre portrait de la trésorerie conservée à court terme.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>TerraVest Industries a augmenté son dividende trimestriel de 12,5 % vendredi en publiant ses résultats de l’exercice 2026. Au quatrième trimestre, les liquidités distribuables, mesure définie par la direction, ont progressé de 43,496 M$ à 80,188 M$ sur un an. La distinction entre cette mesure et la trésorerie effectivement conservée après les dépenses d’investissement est importante pour l’actionnaire axé sur le revenu.</p>
<p>Partons du rapprochement de la société pour le trimestre clos le 30 septembre. Les flux de trésorerie d’exploitation s’établissaient à 30,004 M$. TerraVest a réintégré 59,102 M$ de variations des éléments hors trésorerie du fonds de roulement, puis déduit 4,515 M$ de dépenses d’investissement de maintien et 4,403 M$ de remboursements de dettes locatives. Le total correspond exactement aux liquidités distribuables de 80,188 M$.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Des liquidités distribuables au solde de trésorerie</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">8,3 M$</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">M$ CA · T4 2026</span>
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
var margin = {left:65, right:24, top:18, bottom:46};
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
var labels=["Distribuables","Fonds roulement","Croissance","Solde","Dividendes","Apr\u00e8s dividendes"], names=["Soldes","D\u00e9caissements"], fr=true;
function fmtN(v,n){return v.toFixed(n).replace(".",fr?",":".");}
function legend(x,y,i,col){Rc(x,y-9,12,8,col);T(x+17,y,names[i],"start",11,"#56585b");}

var V=[80.188,-59.102,-12.748,8.338,-4.285,4.053], from=[0,21.086,8.338,0,4.053,0], to=[80.188,80.188,21.086,8.338,8.338,4.053], col=["#1a3560","#8a3030","#8a3030","#397955","#8a3030","#397955"];
function yp(v){return FLOOR-v/100*PH;} function xp(i){return margin.left+(i+.5)*PW/6;}
grid([0,20,40,60,80,100],yp);ylab([0,20,40,60,80,100],yp,function(v){return fmtN(v,0);});
V.forEach(function(v,i){var x=xp(i);Rc(x-27,yp(to[i]),54,yp(from[i])-yp(to[i]),col[i]);if(i<5){var dest=i===0?to[i]:i===3?to[i]:from[i];L(x+27,yp(dest),xp(i+1)-27,yp(dest),"#4a5568",.9,"3,3");}T(x,FLOOR+17,labels[i],"middle",9,"#56585b");if(i!==3)H2(x,yp(to[i])-8,(v<0?"−":"")+fmtN(Math.abs(v),1),"middle",11,col[i],"700");});
pill(xp(3)+27,yp(8.338),"8,3 M$",-12);legend(90,MT+12,0,"#1a3560");legend(290,MT+12,1,"#8a3030");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">TerraVest, 11 décembre 2026; HDQ &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Retrait de la réintégration du fonds de roulement et des investissements de croissance; hors autres opérations d’investissement et de financement.</p>

<p>La société a aussi indiqué des achats payés d’immobilisations corporelles de 17,263 M$, dont 12,748 M$ considérés comme des investissements de croissance. HDQ a retranché la totalité des achats payés et les mêmes remboursements de dettes locatives des flux d’exploitation : 30,004 M$ moins 17,263 M$ moins 4,403 M$ donnent 8,338 M$. Ce solde trimestriel alternatif représentait 1,95 fois les dividendes effectivement versés de 4,285 M$, laissant environ 4,053 M$ après leur versement.</p>
<p>Ce n’est ni la mesure des flux de trésorerie disponibles de TerraVest ni une mesure normalisée selon les IFRS. Le calcul ne déduit pas les acquisitions, les opérations de financement ou les autres activités d’investissement. La mesure de la société vise à atténuer les fluctuations du fonds de roulement et à distinguer le maintien de la croissance, ce qui peut aider à évaluer les activités récurrentes. Les investissements de croissance peuvent créer de la valeur; les fluctuations saisonnières peuvent s’inverser. Les décaissements n’en sont pas moins réels.</p>
<p>TerraVest attribue notamment la hausse trimestrielle des flux d’exploitation à la progression du BAIIA ajusté, partiellement neutralisée par une variation défavorable du fonds de roulement. La direction a aussi signalé une rentabilité exceptionnellement forte des projets de centres de données au trimestre, qu’elle ne s’attend pas à maintenir au même niveau. Les flux d’exploitation annuels de 216,048 M$ présentent un portrait plus solide qu’un trimestre isolé, sans être directement comparables au solde trimestriel en l’absence des investissements annuels totaux correspondants.</p>
<p>L’écart entre les deux mesures fournit un indicateur à surveiller. Suivez les encaissements, les stocks et les dépôts à mesure que les projets de centres de données sont livrés, les dépenses d’investissement totales par rapport aux dépenses de maintien et les versements après l’entrée en vigueur du nouveau dividende. Le calcul ne prédit pas une réduction du dividende et ne juge pas la rentabilité à long terme des investissements.</p>
<h2>Sources</h2>
<ul><li><a href="https://www.newswire.ca/news-releases/terravest-announces-fourth-quarter-and-year-end-results-for-fiscal-2026-a-12-5-dividend-increase-and-announces-board-changes-825231123.html">TerraVest Industries, fiscal 2026 results / résultats de l’exercice 2026, 11 Dec. 2026</a></li></ul>',
  '<p>Pour un mandat axé sur la croissance des dividendes, rapprochez les mesures de distribution propres à l’émetteur des flux réels après tous les investissements et les remboursements de dettes locatives. Distinguez les dépenses reportables de la trésorerie déjà utilisée et examinez plusieurs trimestres.</p>',
  '',
  '[{"value":"80,2 M$","label":"Liquidités distribuables du T4 selon la société"},{"value":"8,3 M$","label":"Flux d’exploitation moins immobilisations payées et dettes locatives"},{"value":"1,95×","label":"Solde / dividendes versés"}]',
  'market-185.jpg',
  'L’infrastructure de refroidissement d’un centre de données, à titre illustratif, évoque les projets industriels mentionnés dans les résultats de TerraVest.',
  3,
  '2026-12-14T12:55:21',
  'company:TerraVest,theme:cash-flow,theme:dividends',
  1,
  'TerraVest Industries, fiscal 2026 results / résultats de l’exercice 2026, 11 Dec. 2026 — https://www.newswire.ca/news-releases/terravest-announces-fourth-quarter-and-year-end-results-for-fiscal-2026-a-12-5-dividend-increase-and-announces-board-changes-825231123.html',
  '2026/12/14/terravest-distribution-cash-working-capital-capex'
);
