INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/11/30/fil-hdq-30-nov-2026',
  'thread',
  'thread',
  'Le supplément au crédit pour la TPS/TVH pourrait effacer le recul du taux d’épargne',
  'Dans le scénario fondé sur le montant de 3,04 G$ de l’ARC, le taux d’épargne gagne 0,08 point grâce à l’ajustement lié aux droits à pension. Le revenu disponible après les dépenses diminue tout de même de 300 M$.',
  '<ul>
<li><strong>Un montant de 2,68 G$ effacerait le recul publié.</strong><span> En retranchant cette somme du revenu disponible et de l’épargne du deuxième trimestre, le taux d’épargne officiel resterait stable au troisième trimestre.</span></li>
<li><strong>L’ARC a comptabilisé 3,04 G$.</strong><span> En appliquant la totalité de ce montant au deuxième trimestre, le taux d’épargne passerait de 2,90 % à 2,97 % au troisième. Les comptes publics des ménages n’isolent pas le montant exact du deuxième trimestre.</span></li>
<li><strong>L’ajustement lié aux droits à pension explique tout le rebond.</strong><span> Il ajoute 0,14 point à la variation du taux dans le scénario fondé sur le montant de l’ARC. Avant cet ajustement, la part du revenu disponible qui reste après les dépenses recule de 0,07 point.</span></li>
<li><strong>Le revenu disponible après les dépenses diminue de 300 M$.</strong><span> Selon le scénario de l’ARC, il passe de 866 M$ à 566 M$ entre les deux trimestres, en dollars trimestriels désaisonnalisés.</span></li>
<li><strong>La révision a abaissé le seuil.</strong><span> En conservant les chiffres de novembre pour le troisième trimestre et l’estimation d’août pour le deuxième, il aurait fallu retrancher 3,24 G$, soit davantage que le montant comptabilisé par l’ARC.</span></li>
</ul>',
  '<p>Le taux d’épargne des ménages canadiens est passé de 3,5 % au deuxième trimestre à 3,0 % au troisième. Selon les calculs de HDQ, retrancher 2,68 G$ de revenu ponctuel au trimestre du printemps suffirait à effacer le recul publié. Si les 3,04 G$ que l’Agence du revenu du Canada (ARC) a comptabilisés pour le supplément de juin au crédit pour la TPS/TVH avaient tous été intégrés au revenu disponible du deuxième trimestre, le taux d’épargne serait passé de 2,90 % à 2,97 %.</p>
<p>Ce rebond apparent tient entièrement à l’ajustement des comptes nationaux pour la variation des droits à pension. Avant cet ajustement, il restait aux ménages 300 M$ de moins après leurs dépenses au troisième trimestre, même en appliquant le plein montant de l’ARC. Statistique Canada et RBC Économie ont relevé l’effet de base du transfert. La composante liée aux pensions explique pourquoi une hausse du taux global pourrait tout de même s’accompagner d’un recul du revenu restant après les dépenses.</p>
<h2>Quelle part du supplément de juin effacerait le recul?</h2>
<p>Les données du 30 novembre de Statistique Canada indiquent un revenu disponible de 468,17 G$ et une épargne nette de 16,53 G$ au deuxième trimestre, après division par quatre des montants désaisonnalisés aux taux annuels. Au troisième trimestre, ces montants s’établissent à 469,71 G$ et à 13,97 G$. HDQ retranche le transfert présumé du revenu et de l’épargne du deuxième trimestre, en gardant la consommation observée et l’ajustement lié aux droits à pension à leurs valeurs publiées. Il faudrait que le transfert représente 2,679 G$ du revenu du deuxième trimestre pour ramener le taux corrigé à 2,9746 %, soit celui du troisième trimestre.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:10px 16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">Taux d’épargne des ménages au Canada</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">2,68 G$</span>
<span style="font-size:13px;color:#56585B;">Ajustement au T2 pour stabiliser le taux</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">T2–T3 2026</span>
</div>
<div style="padding:8px 10px 2px;">
<script>
(function(){
var _cs = document.currentScript;
var NS = "http://www.w3.org/2000/svg";
function el(tag, attrs, txt) {
  var element = document.createElementNS(NS, tag);
  Object.keys(attrs).forEach(function(key){ element.setAttribute(key, attrs[key]); });
  if (txt !== undefined) element.textContent = txt;
  return element;
}
var svg = el("svg", {viewBox:"0 0 680 300", width:"100%", role:"img", "aria-label":"Le taux d’épargne publié recule de 0,56 point selon les données non arrondies. Un ajustement de 2,68 G$ au T2 efface le recul. Le scénario fondé sur le montant de l’ARC donne une hausse de 0,08 point."});
var font = "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif";
function text(x,y,value,opts) {
  svg.appendChild(el("text",Object.assign({x:x,y:y,fill:"#4A5568", "font-size":15, "font-family":font},opts||{}),value));
}
function line(x1,y1,x2,y2,color,width) {
  svg.appendChild(el("line",{x1:x1,y1:y1,x2:x2,y2:y2,stroke:color,"stroke-width":width}));
}
function rect(x,y,width,height,fill,rx) {
  svg.appendChild(el("rect",{x:x,y:y,width:width,height:height,fill:fill,rx:rx||0}));
}
function dot(x,y,color) {
  svg.appendChild(el("circle",{cx:x,cy:y,r:5,fill:color}));
}
function pill(x,y,value) {
  var width=Math.ceil(value.length*7.5)+12;
  var left=Math.max(3,Math.min(677-width,x+9));
  rect(left,y-10,width,16,"#e8a825",3);
  text(left+width/2,y+2,value,{"text-anchor":"middle","font-size":12,"font-weight":700,fill:"#222222"});
}

var rows = [["Chiffres publiés",-0.555282838589],["Ajustement au seuil",0],["Scénario de l’ARC",0.075013058198]];
var left=219, right=610, top=48, bottom=218, min=-0.64, max=0.19;
function xp(v){return left+(v-min)/(max-min)*(right-left);}
rect(left,top,xp(0)-left,bottom-top,"#FCF5F4");
rect(xp(0),top,right-xp(0),bottom-top,"#F0F6F0");
[-0.6,-0.4,-0.2,0,0.15].forEach(function(v){
  var x=xp(v);
  line(x,top,x,bottom,v===0?"#4A5568":"#D0D0D0",v===0?1.45:0.6);
  var value=v===0?"0":(v<0?"−":"+")+Math.abs(v).toFixed(v===0.15?2:1).replace(".",",");
  text(x,241,value,{"text-anchor":"middle","font-size":13,fill:"#56585B"});
});
rows.forEach(function(row,i){
  var y=79+53*i, v=row[1], zero=xp(0), x=xp(v);
  text(14,y+5,row[0],{"font-weight":i===2?700:500});
  if(v!==0) rect(Math.min(zero,x),y-7,Math.abs(zero-x),14,v<0?"#8A3030":"#397955",1);
  else dot(zero,y,"#4A5568");
  if(i===2) pill(x,y,"+0,08 pt");
  else if(i===0) text(x+8,y-14,"−0,56 pt",{"font-size":13,fill:"#8A3030","font-weight":700});
});
text((left+right)/2,272,"Variation du taux entre le T2 et le T3 (points de pourcentage)",{"text-anchor":"middle","font-size":13,fill:"#56585B"});
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Statistique Canada, 36-10-0112-01, diffusion du 30 novembre. États financiers de l’ARC, note 10. Calculs de HDQ. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p>En juin, le ministère des Finances a évalué le supplément à 3,1 G$. L’ARC a comptabilisé 3,039 G$ dans l’exercice clos en mars, même si les versements ont commencé le 5 juin. Statistique Canada relève le supplément dans son analyse du revenu du printemps, mais les tableaux sur les ménages ne le présentent pas dans une ligne désaisonnalisée distincte. Il faudrait qu’environ 88 % du montant de référence de l’ARC figure dans le revenu disponible du deuxième trimestre pour effacer la baisse publiée.</p>
<p>Le total combiné des versements du crédit déclaré par l’ARC a augmenté de 2,99 G$ du premier au deuxième trimestre, mais il inclut des versements ordinaires et des composantes provinciales. Dans les comptes nationaux, les transferts fédéraux aux ménages ont reculé de 2,44 G$ entre les deuxième et troisième trimestres, après prise en compte d’autres variations, dont le début des versements récurrents de la Prestation canadienne pour l’épicerie et les besoins essentiels à un montant supérieur de 25 %. Ces deux comparaisons recouvrent des flux différents et ne permettent pas d’isoler le montant inscrit au revenu des ménages au deuxième trimestre.</p>
<h2>Les droits à pension expliquent tout le rebond</h2>
<p>En appliquant le plein montant de référence de 3,039 G$, la croissance du revenu disponible au troisième trimestre passe de 0,33 % dans les comptes publiés à 0,98 %. Les dépenses nominales progressent encore plus vite, à 1,05 %. Il faudrait retrancher 3,34 G$ au deuxième trimestre pour que la croissance du revenu égale celle des dépenses, soit davantage que le montant de l’ARC ou celui annoncé par le ministère des Finances.</p>
<p>Dans le même scénario, l’écart trimestriel entre le revenu disponible et la consommation passe de 866 M$ à 566 M$. Sa part dans le revenu disponible fléchit de 0,066 point de pourcentage. L’ajustement pour la variation des droits à pension augmente de 785 M$, ce qui ajoute 0,141 point à la variation du taux d’épargne. Ensemble, ces deux mouvements font monter le taux officiel de 0,075 point dans ce scénario. L’écart avant ajustement est un solde comptable. Les comptes nationaux comprennent des éléments sans mouvement d’argent, comme les loyers imputés, et ne mesurent pas le solde des comptes bancaires.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:10px 16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">Ce qui fait varier le taux d’épargne</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">+0,14 pt</span>
<span style="font-size:13px;color:#56585B;">Contribution des droits à pension</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">T2–T3 2026 | Scénario de l’ARC</span>
</div>
<div style="padding:8px 10px 2px;">
<script>
(function(){
var _cs = document.currentScript;
var NS = "http://www.w3.org/2000/svg";
function el(tag, attrs, txt) {
  var element = document.createElementNS(NS, tag);
  Object.keys(attrs).forEach(function(key){ element.setAttribute(key, attrs[key]); });
  if (txt !== undefined) element.textContent = txt;
  return element;
}
var svg = el("svg", {viewBox:"0 0 680 300", width:"100%", role:"img", "aria-label":"Le solde avant l’ajustement baisse de 0,066 point. Les droits à pension ajoutent 0,141 point. Le taux monte de 0,075 point."});
var font = "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif";
function text(x,y,value,opts) {
  svg.appendChild(el("text",Object.assign({x:x,y:y,fill:"#4A5568", "font-size":15, "font-family":font},opts||{}),value));
}
function line(x1,y1,x2,y2,color,width) {
  svg.appendChild(el("line",{x1:x1,y1:y1,x2:x2,y2:y2,stroke:color,"stroke-width":width}));
}
function rect(x,y,width,height,fill,rx) {
  svg.appendChild(el("rect",{x:x,y:y,width:width,height:height,fill:fill,rx:rx||0}));
}
function dot(x,y,color) {
  svg.appendChild(el("circle",{cx:x,cy:y,r:5,fill:color}));
}
function pill(x,y,value) {
  var width=Math.ceil(value.length*7.5)+12;
  var left=Math.max(3,Math.min(677-width,x+9));
  rect(left,y-10,width,16,"#e8a825",3);
  text(left+width/2,y+2,value,{"text-anchor":"middle","font-size":12,"font-weight":700,fill:"#222222"});
}


var items = [["Solde avant ajustement", -0.06568262324765309], ["Droits à pension", 0.14069568144539524], ["Variation totale", 0.07501305819774215]];
var left=207, right=600, top=48, bottom=218;
function xp(value) {return left+(value+0.10)/0.28*(right-left);}
function format(value, digits, positiveSign) {
  return (value<0?"−":value>0&&positiveSign?"+":"")+Math.abs(value).toFixed(digits).replace(".", ",");
}
[-0.10,-0.05,0,0.05,0.10,0.15].forEach(function(value){
  var x=xp(value);
  line(x,top,x,bottom,value===0?"#4A5568":"#D0D0D0",value===0?1.45:0.6);
  text(x,241,value===0?"0":format(value,2,false),{"font-size":13,"text-anchor":"middle",fill:"#56585B"});
});
items.forEach(function(item,index){
  var y=79+53*index, value=item[1], x=xp(value), zero=xp(0);
  var color=index===1?"#1A3560":index===2?"#397955":"#8A3030";
  text(14,y+5,item[0],{"font-weight":index===1?700:500});
  rect(Math.min(x,zero),y-7,Math.abs(x-zero),14,color,1);
  var label=format(value,3,true)+" pt";
  if(index===1) pill(x,y,label);
  else if(index===0) text(x+5,y-13,label,{"font-size":13,fill:color});
  else text(x+9,y+4,label,{"font-size":13,fill:color});
});
text((left+right)/2,272,"Contribution à la variation (points de pourcentage)",{"text-anchor":"middle","font-size":13,fill:"#56585B"});
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Statistique Canada, tableau 36-10-0112-01, diffusion du 30 novembre. Calculs de HDQ. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p>Les révisions apportées aux données du printemps comptent aussi. En gardant fixes les chiffres de novembre pour le troisième trimestre et en reprenant les chiffres du revenu et de l’épargne du deuxième trimestre publiés en août, le montant nécessaire pour effacer le recul monte à 3,24 G$, contre 2,68 G$ d’après les chiffres révisés. La comparaison isole l’effet de la révision du point de départ. Il n’existait pas encore d’estimation du troisième trimestre en août.</p>
<p>Le troisième trimestre comporte aussi un élément ponctuel. Statistique Canada a évoqué la rémunération rétroactive à Postes Canada pour expliquer la hausse des salaires dans le transport et l’entreposage. Dans le scénario fondé sur le montant de l’ARC, retrancher 363 M$ du revenu disponible et de l’épargne au troisième trimestre effacerait la hausse du taux. Le rapport trimestriel de Postes Canada n’isole aucun montant comparable après impôt pour les ménages. Les 363 M$ constituent donc un seuil de sensibilité.</p>
<p>Pour les conseillers, les données laissent moins présumer d’une nouvelle détérioration que ne le suggère le recul du taux publié. Elles donnent aussi peu de raisons de supposer que les clients disposaient de plus de marge pour absorber une dépense imprévue. L’exercice maintient les dépenses observées à leur niveau publié et ne révèle pas ce que les bénéficiaires ont fait du transfert. Pour un emprunteur donné, la répartition de l’épargne et des réserves de liquidités reste plus importante que la direction du taux agrégé.</p>',
  '',
  '',
  '[{"value":"2,68 G$","label":"Transfert du T2 nécessaire pour effacer le recul du taux d’épargne"},{"value":"3,04 G$","label":"Supplément comptabilisé par l’ARC dans ses états financiers"},{"value":"−300 M$","label":"Variation du revenu après les dépenses dans le scénario de l’ARC"},{"value":"+0,14 pt","label":"Contribution de l’ajustement lié aux droits à pension à la variation du taux"}]',
  'thread-173.jpg',
  'Des sacs d’épicerie réutilisables sont posés dans le coffre d’une voiture à hayon.',
  5,
  '2026-11-30T16:31:39',
  'entity:statcan,entity:cra,theme:household-saving,theme:disposable-income,theme:gst-hst-credit,theme:consumer-spending',
  0,
  'Recherche arrêtée le 30 novembre 2026 à 16 h 26 min 18 s, heure de Toronto.
Statistique Canada, communiqué sur le PIB au troisième trimestre et tableau 5, 30 novembre 2026. https://www150.statcan.gc.ca/n1/daily-quotidien/261130/dq261130a-fra.htm
Statistique Canada, comptes courants et du capital des ménages et des administrations publiques, tableaux 36-10-0112-01 et 36-10-0118-01, diffusion du 30 novembre. https://doi.org/10.25318/3610011201-fra https://doi.org/10.25318/3610011801-fra
Statistique Canada, tableau 5 de la diffusion sur le PIB au deuxième trimestre, 28 août 2026. https://www150.statcan.gc.ca/n1/daily-quotidien/260828/t005a-fra.htm
Statistique Canada, concordance de l’épargne, définition de l’épargne nette des ménages et traitement des droits à pension. https://www150.statcan.gc.ca/n1/pub/13-607-x/2016001/1269-fra.htm
Ministère des Finances Canada, annonce du 5 juin. https://www.canada.ca/en/department-finance/news/2026/06/canadians-to-begin-receiving-enhanced-canada-groceries-and-essentials-benefit-starting-today.html
Agence du revenu du Canada, états financiers 2025–2026, activités administrées, note 10, et statistiques sur les versements du crédit pour la TPS/TVH de janvier à mars et d’avril à juin 2026. https://www.canada.ca/en/revenue-agency/corporate/about-canada-revenue-agency-cra/departmental-performance-reports/2025-26-departmental-results-report/2025-2026-financial-statements/cra-fs-administered-activities.html https://www.canada.ca/en/revenue-agency/services/child-family-benefits/benefits-statistics/goods-services-tax-harmonized-sales-tax-credit-statistics-july-2025-june-2026.html
Postes Canada, rapport financier du troisième trimestre de 2026, p. 9. https://www.canadapost-postescanada.ca/cpc/doc/en/news-and-media/2026_Q3_report_en.pdf
RBC Économie, analyse du PIB du 30 novembre. https://www.rbc.com/en/economics/canadian-analysis/data-flashes/canadian-gdp-growth-slows-in-q3-but-underlying-demand-remains-resilient/',
  '2026/11/30/hdq-thread-nov-30-2026'
);
