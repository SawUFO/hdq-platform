INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/01/hdq-fil-1-decembre-2026',
  'thread',
  'thread',
  'Quand un reçu bancaire permet de prouver qu’on a payé à temps',
  'Le cadre canadien élargi peut faire reconnaître la date du paiement même si les fonds arrivent plus tard. Pour une carte de crédit, la date retenue peut représenter des semaines d’intérêts.',
  '<ul>
<li><strong>Pour l’électricité en Ontario, la date inscrite par la banque fait foi.</strong><span> Le code de distribution retient la date à laquelle l’institution financière du client a confirmé ou enregistré le paiement.</span></li>
<li><strong>La convention publique de la carte prévoit un autre critère.</strong><span> Services financiers PC exige que le paiement soit reçu et porté au compte au plus tard à l’échéance. Une entente distincte peut changer la date qui fait foi.</span></li>
<li><strong>La banque peut retracer deux dates si le paiement passe par un NIEC.</strong><span> Les spécifications de la règle H6 conservent la date de paiement du client dans la remise si la transmission et le règlement surviennent plus tard.</span></li>
<li><strong>Un jour de retard peut entraîner 25 jours d’intérêts.</strong><span> À 20 % par an, les intérêts s’élèvent à 13,70 $ sur un achat de 1 000 $ si le délai de grâce est perdu. Le dernier jour représente 0,55 $.</span></li>
<li><strong>Demandez la date qui a servi à calculer les intérêts.</strong><span> Si l’on vous donne seulement la date d’inscription, demandez à votre banque de retracer le paiement et de préciser le circuit et la date d’origine.</span></li>
</ul>',
  '<p>Vous payez deux factures à partir du même compte bancaire, le jour de l’échéance et avant l’heure limite. La banque enregistre les deux paiements ce jour-là. Les créanciers reçoivent les fonds le jour ouvrable suivant. Pour une facture d’électricité en Ontario, la date inscrite par la banque fait foi. Pour une carte de crédit, le reçu constitue un point de départ, mais la convention du titulaire et les règles du circuit de paiement peuvent renvoyer à des dates différentes. Si la date retenue vous fait perdre le délai de grâce, un jour de retard peut entraîner des intérêts qui remontent à plusieurs semaines.</p>

<h2>Le même reçu bancaire peut mener à deux résultats</h2>
<p>Selon l’alinéa 2.6.5 b) du <a href="https://www.oeb.ca/sites/default/files/Distribution_System_Code.pdf#page=40">code des réseaux de distribution de la Commission de l’énergie de l’Ontario</a>, le distributeur retient la date à laquelle l’institution financière du client a confirmé ou enregistré le paiement électronique. Les <a href="https://www.torontohydro.com/documents/d/guest/conditions-of-service-main-document-as-of-jan-1-2026#page=65">conditions de service de Toronto Hydro</a> prévoient le paiement par l’intermédiaire d’une institution financière et des intérêts sur les soldes en souffrance. Dans cet exemple, Toronto Hydro compterait le paiement à la date d’échéance. La confirmation d’un paiement programmé pour plus tard, ou d’un paiement ensuite rejeté, exige d’autres éléments de preuve.</p>
<p>La <a href="https://www.pcfinancial.ca/api/v2/en-CA/assets/pcmc_cha_as_of_feb2018_equpdate.pdf#page=19">convention de la carte Mastercard de Services financiers PC</a> charge le titulaire de faire en sorte que le paiement soit reçu et porté à son compte au plus tard à l’échéance. Selon l’article 14.2, l’émetteur applique généralement le paiement le jour de sa réception s’il le reçoit pendant les heures d’ouverture des banques en Ontario, sinon le jour bancaire suivant. D’après ces seules modalités, le paiement de la carte dans notre exemple aurait un jour de retard. Une entente distincte régissant le circuit de paiement peut changer le résultat. Les documents publics consultés par HDQ ne permettent pas d’établir le circuit ni la date effective d’un paiement précis de la banque à l’émetteur.</p>

<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">LA DATE QUI FAIT FOI</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">+1 jour</span>
<span style="font-size:13px;color:#1A3560;">MÊME DATE BANCAIRE</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">EXEMPLE</span>
</div>
<div style="padding:10px 10px 4px;"><script>(function(){

const script = document.currentScript;
const ns = "http://www.w3.org/2000/svg";
function el(tag, attrs, value) {
  const node = document.createElementNS(ns, tag);
  for (const key of Object.keys(attrs)) node.setAttribute(key, attrs[key]);
  if (value !== undefined) node.textContent = value;
  return node;
}
const svg = el("svg", {viewBox:"0 0 680 300",width:"100%",role:"img","aria-label":"La banque confirme les deux paiements à l’échéance. Le code de l’électricité retient cette date. La convention publique de la carte renvoie au jour ouvrable suivant, sous réserve de l’entente applicable au circuit de paiement."});
const font = "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif";
function add(tag, attrs, value) { svg.appendChild(el(tag,attrs,value)); }
function line(x1,y1,x2,y2,stroke,width=1,dash) {
  const attrs = {x1,y1,x2,y2,stroke,"stroke-width":width};
  if (dash) attrs["stroke-dasharray"] = dash;
  add("line",attrs);
}
function label(x,y,value,opts={}) {
  add("text",{x,y,fill:"#4A5568","font-family":font,"font-size":15,...opts},value);
}
function dot(x,y,fill,r=5) { add("circle",{cx:x,cy:y,r,fill}); }
function pill(x,y,value) {
  const w = Math.max(31, Math.ceil(value.length * 6.8 + 13));
  const px = Math.min(670-w, Math.max(8,x));
  add("rect",{x:px,y,width:w,height:16,rx:3,fill:"#E8A825"});
  label(px+w/2,y+11.8,value,{"text-anchor":"middle","font-size":11,"font-weight":700,fill:"#161616"});
}

const data = [{"scenario": "hypothetical", "bill": "Toronto Hydro", "acknowledged_day": "0", "received_applied_day": "1", "due_day": "0", "controlling_day_under_cited_text": "0"}, {"scenario": "hypothetical", "bill": "Mastercard Services financiers PC", "acknowledged_day": "0", "received_applied_day": "1", "due_day": "0", "controlling_day_under_cited_text": "1"}];
const x = day => 315 + 240 * day;
const y = index => 110 + 105 * index;
add("rect",{x:0,y:0,width:680,height:300,fill:"#FFFFFF"});
add("rect",{x:x(0)-10,y:48,width:20,height:202,fill:"#F0F6F0"});
line(x(0),48,x(0),250,"#397955",1,"4 5");
line(x(1),48,x(1),250,"#D0D0D0",1,"4 5");
label(x(0),31,"Échéance",{"text-anchor":"middle","font-weight":700});
label(x(1),31,"Jour ouvrable suivant",{"text-anchor":"middle","font-weight":700});
data.forEach((row,index) => {
  const pos = y(index);
  const at = x(Number(row.controlling_day_under_cited_text));
  const color = index ? "#8A3030" : "#397955";
  label(16,pos-5,row.bill,{"font-weight":700});
  label(16,pos+17,index ? "Convention publique de la carte" : "Code de distribution de l’Ontario",{fill:"#56585B","font-size":13});
  line(x(0),pos,x(1),pos,"#D0D0D0");
  if (index) line(x(0),pos,x(1),pos,color,1.75);
  dot(x(0),pos,index ? "#4A5568" : color,5);
  dot(x(1),pos,index ? color : "#D0D0D0",index ? 6 : 4);
  pill(at+12,pos-23,index ? "Jour +1" : "Jour 0");
});
label(x(0),275,"Confirmation bancaire",{"text-anchor":"middle",fill:"#56585B","font-size":13});
label(x(1),275,"Réception / inscription",{"text-anchor":"middle",fill:"#56585B","font-size":13});

script.parentNode.appendChild(svg);
})();</script></div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;">Sources : Commission de l’énergie de l’Ontario, al. 2.6.5 b), et convention de Services financiers PC, art. 14.2. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Dans les deux cas, la banque confirme le paiement correctement acheminé avant l’heure limite. Le paiement est reçu et appliqué le jour ouvrable suivant. La comparaison repose sur les textes publics. Une entente distincte pourrait faire reconnaître la date antérieure pour la carte.</p>

<h2>La banque peut retracer deux dates distinctes</h2>
<p>La version révisée de la <a href="https://www.paiements.ca/sites/default/files/h6fre.pdf?edition=20261201">règle H6 de Paiements Canada</a> est entrée en vigueur le 1er décembre. Elle élargit le cadre aux paiements électroniques de factures sans numéro d’identification d’entreprise créancière (NIEC). La banque du payeur doit communiquer son heure limite de traitement et accepter le montant présenté, quels que soient le montant réclamé et la date d’échéance. Une confirmation atteste une étape du traitement. Sa portée dépend de la date que le créancier doit retenir.</p>
<p>Pour un paiement échangé avec un NIEC, le sous-alinéa 6 b)(iv) maintient <a href="https://www.payments.ca/sites/default/files/ProposedRevisedFrameworkforBillPayments_Consultation%20Paper_EN.pdf#page=13">l’obligation de reconnaître le paiement à la date définie par la règle</a>. Il s’agit généralement du jour où le client a payé par l’intermédiaire de son institution financière, sous réserve des exceptions prévues pour les heures prolongées et les guichets automatiques. Selon l’article 26, les banques peuvent échanger le paiement au plus tard le jour ouvrable suivant.</p>
<p>HDQ a retrouvé cette distinction dans les <a href="https://www.paiements.ca/sites/default/files/h6fre.pdf?edition=20261201#page=35">spécifications techniques de la règle</a>. Lorsque le client paie un jour et que les banques transmettent et règlent le paiement plus tard, le message électronique conserve la date antérieure du client dans le détail de la remise (code 109). La date d’inscription du paiement figure dans un champ distinct. La spécification prévoit aussi un numéro de suivi propre au paiement. Pour une opération visée, la banque dispose ainsi d’un moyen de distinguer la date de paiement du client de la date d’inscription, même si l’application n’en affiche qu’une.</p>
<p>La partie C de la règle H6 prévoit que les paiements échangés sans NIEC prennent la forme d’un crédit par transfert automatisé de fonds, avec une remise transmise séparément. À défaut d’une autre entente, l’article 37 permet que la remise parvienne au créancier au plus tard le jour ouvrable suivant l’échange. Dans son <a href="https://www.paiements.ca/mise-en-oeuvre-des-changements-au-cadre-de-paiement-de-factures-de-paiements-canada">avis de mise en œuvre</a>, Paiements Canada décrit une ligne directrice qui encourage les banques à inscrire une disposition comparable sur la date de paiement dans leurs ententes avec les créanciers sans NIEC. L’obligation du sous-alinéa 6 b)(iv) vise les créanciers qui disposent d’un NIEC. Un créancier sans NIEC peut tout de même reconnaître la date antérieure en vertu de sa propre entente. Le nom du créancier affiché dans les services bancaires en ligne ne suffit pas pour établir la règle qui s’applique à l’opération.</p>

<h2>Un jour de retard peut entraîner 25 jours d’intérêts</h2>
<p>Les articles 12.1 et 12.2 de la convention de Services financiers PC prévoient un délai de grâce sur les achats lorsque le solde du relevé est payé intégralement au plus tard à l’échéance. En cas de perte du délai de grâce, le calcul peut remonter à la période de relevé précédente pour les achats qui y ont été facturés pour la première fois. Supposons un seul achat de 1 000 $ effectué 24 jours avant une échéance qui tombe un jour ouvrable, à un taux annuel de 20 %, et un paiement intégral porté au compte le lendemain. Le calcul donne 13,70 $ sur 25 jours, soit environ 13,15 $ pour les 24 premiers jours et 0,55 $ pour le dernier. Si le délai de grâce est maintenu, les intérêts sur cet achat sont de zéro dans l’exemple. La <a href="https://laws-lois.justice.gc.ca/fra/lois/B-1.01/section-627.34.html">Loi sur les banques</a> prévoit aussi l’exonération des intérêts sur les achats admissibles lorsque le solde est payé intégralement à temps. Si l’échéance du paiement minimum tombe un jour non ouvrable, le paiement effectué le jour ouvrable suivant est considéré comme ponctuel.</p>

<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">SI LE DÉLAI DE GRÂCE EST PERDU</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">13,70 $</span>
<span style="font-size:13px;color:#1A3560;">EXEMPLE D’INTÉRÊTS SUR UN ACHAT</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">CAD</span>
</div>
<div style="padding:10px 10px 4px;"><script>(function(){

const script = document.currentScript;
const ns = "http://www.w3.org/2000/svg";
function el(tag, attrs, value) {
  const node = document.createElementNS(ns, tag);
  for (const key of Object.keys(attrs)) node.setAttribute(key, attrs[key]);
  if (value !== undefined) node.textContent = value;
  return node;
}
const svg = el("svg", {viewBox:"0 0 680 300",width:"100%",role:"img","aria-label":"Intérêts illustratifs : zéro avec le délai de grâce, 55 cents pour le dernier jour seul et 13,70 dollars pour 25 jours."});
const font = "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif";
function add(tag, attrs, value) { svg.appendChild(el(tag,attrs,value)); }
function line(x1,y1,x2,y2,stroke,width=1,dash) {
  const attrs = {x1,y1,x2,y2,stroke,"stroke-width":width};
  if (dash) attrs["stroke-dasharray"] = dash;
  add("line",attrs);
}
function label(x,y,value,opts={}) {
  add("text",{x,y,fill:"#4A5568","font-family":font,"font-size":15,...opts},value);
}
function dot(x,y,fill,r=5) { add("circle",{cx:x,cy:y,r,fill}); }
function pill(x,y,value) {
  const w = Math.max(31, Math.ceil(value.length * 6.8 + 13));
  const px = Math.min(670-w, Math.max(8,x));
  add("rect",{x:px,y,width:w,height:16,rx:3,fill:"#E8A825"});
  label(px+w/2,y+11.8,value,{"text-anchor":"middle","font-size":11,"font-weight":700,fill:"#161616"});
}

const data = [["Délai de grâce maintenu", 0, 0.0], ["Dernier jour seulement", 1, 0.55], ["Délai de grâce perdu", 25, 13.7]];
const x = amount => 246 + 382 * amount / 15;
add("rect",{x:0,y:0,width:680,height:300,fill:"#FFFFFF"});
[0,5,10,15].forEach(value => {
  line(x(value),42,x(value),250,"#D0D0D0",value === 0 ? 1.3 : 0.7);
  label(x(value),273,value + " $",{"text-anchor":"middle",fill:"#56585B","font-size":13});
});
data.forEach(([name,days,value],index) => {
  const y = 65 + 79 * index;
  const color = ["#397955","#4A5568","#8A3030"][index];
  label(14,y-5,name,{"font-weight":700});
  label(14,y+17,days + (days <= 1 ? " jour" : " jours"),{fill:"#56585B","font-size":13});
  line(x(0),y,x(value),y,color,index === 2 ? 2 : 1.75);
  dot(x(value),y,color,index === 2 ? 6 : 4.5);
  if (index === 2) pill(x(value)-53,y-24,value.toFixed(2).replace(".", ",") + " $");
  else label(x(value)+13,y+5,value.toFixed(2).replace(".", ",") + " $",{"font-weight":600,"font-size":13});
});

script.parentNode.appendChild(svg);
})();</script></div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;">Source : calculs de HDQ à partir des articles 12.1 et 12.2 de la convention de Services financiers PC. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Hypothèses : un seul achat de 1 000 $, un taux annuel de 20 % et une année de 365 jours, sans solde reporté, autre opération ni ajustement. Les intérêts s’élèvent à environ 13,15 $ pour les 24 premiers jours et à 0,55 $ pour le dernier. Les frais réels dépendent du compte.</p>

<h2>Quoi demander si des intérêts sont facturés</h2>
<p>Conservez la confirmation de la banque et l’écriture qui indique la date, le montant, le créancier et le numéro de référence. Pour la facture d’électricité, demandez quelle date le distributeur a retenue en vertu du code. Pour la carte, demandez quelle date l’émetteur a utilisée pour calculer les intérêts et s’il reconnaît celle de la banque d’origine pour ce circuit de paiement. Si on vous indique seulement la date d’inscription, demandez à la banque d’origine de retracer le paiement, de préciser le circuit, de vérifier la date de paiement du client qu’elle a transmise ou enregistrée et de confirmer si les fonds ont été retournés.</p>
<p>Le <a href="https://dis-prod.assetful.loblaw.ca/content/dam/loblaw-companies-limited/creative-assets/pc-financial/documents/preauth_payment_registrationform_en081423.pdf#page=2">formulaire de débit préautorisé</a> de l’émetteur permet de vérifier une autre distinction. Il indique qu’un débit dûment inscrit au service est traité à la date d’échéance, alors que la mise à jour du crédit disponible peut prendre jusqu’à sept jours ouvrables après cette date. Le crédit disponible affiché dans l’application ne suffit donc pas à établir la date utilisée pour calculer les intérêts.</p>',
  '',
  '',
  '[{"value": "1er déc.", "label": "Entrée en vigueur de la règle H6 élargie"}, {"value": "109", "label": "Code de remise de la date d’origine dans le scénario"}, {"value": "0,55 $", "label": "Intérêts illustratifs du dernier jour"}, {"value": "13,70 $", "label": "Intérêts illustratifs sur 25 jours"}]',
  'thread-174.jpg',
  'Un téléphone affiche une confirmation de paiement, près d’une lampe allumée et d’une carte bancaire.',
  5,
  '2026-12-01T16:28:40',
  'entity:payments-canada,entity:ontario-energy-board,entity:toronto-hydro,entity:pc-financial,theme:bill-payments,theme:consumer-credit',
  0,
  'Paiements Canada, avis de mise en œuvre (5 août 2025): https://www.paiements.ca/mise-en-oeuvre-des-changements-au-cadre-de-paiement-de-factures-de-paiements-canada | Paiements Canada, règle H6 (1er décembre 2026), al. 4 m), art. 6, 14, 26, 36–37 et partie II, art. 1.2.6 et 1.3.5: https://www.paiements.ca/sites/default/files/h6fre.pdf?edition=20261201 | Paiements Canada, document de consultation (2024), règles de datation antérieures: https://www.payments.ca/sites/default/files/ProposedRevisedFrameworkforBillPayments_Consultation%20Paper_EN.pdf#page=13 | Paiements Canada, avis de juillet 2026 sur les exigences de notification qui entrent en vigueur le 1er décembre: https://www.payments.ca/acss-rule-changes-enhance-payment-system-processes | Commission de l’énergie de l’Ontario, code des réseaux de distribution, al. 2.6.5 b): https://www.oeb.ca/sites/default/files/Distribution_System_Code.pdf#page=40 | Toronto Hydro, conditions de service (1er janvier 2026), art. 2.4.5: https://www.torontohydro.com/documents/d/guest/conditions-of-service-main-document-as-of-jan-1-2026#page=65 | Services financiers PC, convention du titulaire de carte Mastercard, art. 12.1, 12.2 et 14.2: https://www.pcfinancial.ca/api/v2/en-CA/assets/pcmc_cha_as_of_feb2018_equpdate.pdf | Services financiers PC, autorisation de débit préautorisé, art. 3: https://dis-prod.assetful.loblaw.ca/content/dam/loblaw-companies-limited/creative-assets/pc-financial/documents/preauth_payment_registrationform_en081423.pdf#page=2 | Loi sur les banques, par. 627.34(2) à (4): https://laws-lois.justice.gc.ca/fra/lois/B-1.01/section-627.34.html | Clôture de la recherche : 2026-12-01T16:18:08-05:00.',
  '2026/12/01/hdq-thread-dec-01-2026'
);
