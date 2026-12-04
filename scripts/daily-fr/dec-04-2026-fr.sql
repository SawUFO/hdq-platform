INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/04/operation-appli-bancaire-retrait-consentement',
  'behaviour',
  'article',
  'Une opération réapparaît après la déconnexion d’une appli bancaire? Vérifiez d’abord la date',
  'Le cadre canadien des services bancaires axés sur les consommateurs prévoit deux démarches distinctes pour interrompre le partage et demander la suppression des données déjà reçues. En garder la trace peut éclairer une plainte.',
  '<ul><li><strong>La date de comptabilisation donne un premier indice.</strong><span>Comparez la date de comptabilisation à la date d’effet du retrait.</span></li><li><strong>Le retrait met fin au partage visé.</strong><span>L’article 90 prévoit une confirmation, une date d’effet et un avis au fournisseur des données.</span></li><li><strong>La suppression exige une démarche distincte.</strong><span>L’obligation prévue est conditionnelle. L’article 90 était toujours sans effet à l’heure de clôture.</span></li><li><strong>Le projet distingue les avis et les registres.</strong><span>Les motifs écrits s’appliqueraient à certains refus. Le registre quinquennal est destiné à la Banque du Canada.</span></li><li><strong>Quatre éléments pour documenter une plainte.</strong><span>Conservez la portée et la date du retrait, la demande de suppression, la date de comptabilisation et l’heure de réaffichage.</span></li></ul>',
  '<p>Un client déconnecte son application de budget le lundi. Le vendredi, une opération apparaît dans l’historique. L’application semble encore communiquer avec la banque. Commencez par vérifier quand la banque a comptabilisé l’opération. Une écriture antérieure au retrait peut provenir d’une copie déjà reçue. Si la banque a rendu l’opération accessible plus tard, demandez à l’application quand et auprès de qui elle a obtenu les données. La date d’affichage fournit à elle seule peu d’indices.</p>
<p>L’Agence de la consommation en matière financière du Canada (ACFC) a présenté le 3 décembre le fonctionnement du cadre prévu, après la désignation d’un organisme de normalisation technique et d’un organisme externe de traitement des plaintes. Les textes distinguent la fin de la collecte, la suppression des données déjà reçues et les motifs d’une éventuelle conservation.</p>
<h2>La date qui déclenche l’arrêt du partage</h2>
<p>L’article 90 de la Loi sur les services bancaires axés sur les consommateurs prévoit que le client s’adresse au participant qui a obtenu son consentement. Celui-ci explique les conséquences et la marche à suivre pour demander la suppression. Une fois le retrait confirmé, le participant doit cesser de recevoir les données visées immédiatement ou à la date ultérieure choisie par le client, et en aviser le fournisseur. Le retrait peut être partiel. La disposition était toujours sans effet à l’heure de clôture.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:12px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">Dossier de plainte en services bancaires</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">4 éléments</span>
<span style="font-size:13px;color:#56585B;">Du retrait au réaffichage</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">SÉQUENCE HYPOTHÉTIQUE</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function () {
  const node = document.currentScript;
  const ns = "http://www.w3.org/2000/svg";
  const {kind, rows, title, height} = {"kind": "behaviour", "rows": [["Confirmer le retrait", "Conserver la date d’effet et la portée."], ["Demander la suppression", "Conserver la demande et la réponse."], ["Vérifier la date à la banque", "Comparer l’écriture avec la date de retrait."], ["Documenter le réaffichage", "Demander si les données sont nouvelles ou proviennent d’une copie."]], "title": "Dossier de plainte en services bancaires", "height": 300};
  const c = {green:"#397955", red:"#8A3030", pg:"#F0F6F0", pr:"#FCF5F4", gold:"#E8A825", ink:"#4A5568", sub:"#56585B", navy:"#1A3560", grid:"#D0D0D0"};
  const svg = document.createElementNS(ns, "svg");
  svg.setAttribute("viewBox", "0 0 680 " + height);
  svg.setAttribute("style", "width:100%;height:auto;display:block;background:#FFFFFF;font:15px -apple-system,BlinkMacSystemFont,Arial,sans-serif");
  svg.setAttribute("role", "img");
  svg.setAttribute("aria-label", title);
  const add = (tag, attrs, words) => {
    const element = document.createElementNS(ns, tag);
    for (const key in attrs) element.setAttribute(key, attrs[key]);
    if (words !== undefined) element.textContent = words;
    svg.appendChild(element);
  };
  const label = (x,y,value,opts={}) => add("text",{x,y,fill:c.ink,...opts},value);
  const rect = (x,y,width,h,fill,rx=0) => add("rect",{x,y,width,height:h,fill,rx});
  const line = (x1,y1,x2,y2,stroke=c.grid,extra={}) => add("line",{x1,y1,x2,y2,stroke,...extra});
  const dot = (cx,cy,r,fill) => add("circle",{cx,cy,r,fill});
  const path = (d, stroke, extra={}) => add("path",{d,stroke,fill:"none","stroke-width":1.8,...extra});
  const pill = (x,y,value) => {
    const width = Math.max(39,value.length * 7.6 + 15);
    const left = Math.max(0,Math.min(680-width,x));
    rect(left,y-12,width,16,c.gold,7);
    label(left+width/2,y,value,{"text-anchor":"middle","font-size":12,"font-weight":700,fill:"#181818"});
  };
  const center = {"text-anchor":"middle"};
  if (kind === "behaviour") {
    label(37,31,"Séquence hypothétique",{"font-weight":700});
    line(53,58,53,252,c.navy,{"stroke-width":1.8});
    rows.forEach(([name, meaning],i) => {
      const y = 76 + i*57;
      dot(53,y,6,i===2?c.gold:c.navy);
      label(78,y-4,name,{"font-weight":700});
      label(78,y+16,meaning,{fill:c.sub});
    });
    pill(459,34,"Date de comptabilisation");
  } else if (kind === "tax") {
    const x = v => 78 + v * 0.9;
    const y = v => 240-v*17;
    [0,5,10].forEach(v => {
      line(78,y(v),625,y(v));
      label(64,y(v)+5,v===0?"0 $":v+" k$",{"text-anchor":"end"});
    });
    rect(78,y(10)-4,547,8,c.pg);
    for (const balance of [0,40,200,400,540,600]) {
      line(x(balance),240,x(balance),246);
      label(x(balance),265,balance===0?"0 $":balance+" k$",center);
    }
    const trace = (index,stroke,extras={}) => {
      const d=rows.map((r,i)=>(i?"L":"M")+x(r[0])+","+y(r[index])).join(" ");
      path(d,stroke,extras);
    };
    trace(1,c.navy);
    trace(2,c.green,{"stroke-dasharray":"5 4"});
    dot(x(40),y(10),4,c.green);
    dot(x(540),y(0),4,c.navy);
    dot(x(580),y(10),5,c.navy);
    label(136,109,"Régime inutilisé : 10 k$ à 40 k$",{fill:c.green});
    label(379,181,"Régime déjà utilisé",{fill:c.navy});
    line(523,176,x(556),y(4),c.navy);
    pill(481,48,"Seuil de 580 k$");
    line(x(580),54,x(580),y(10)-5,c.navy);
    label(87,293,"Valeur admissible du régime à la fin de l’année",{fill:c.sub,"font-size":13});
  } else if (kind === "economy") {
    const [quarters, breadth, ...industries] = rows;
    const x=i=>257+i*65;
    label(24,61,"Branches en hausse",{"font-weight":700});
    quarters.forEach((q,i)=>{label(x(i)+26,35,q,center); label(x(i)+26,61,String(breadth[i]),{...center,"font-weight":700});});
    line(24,73,637,73);
    industries.forEach(([name,vals],j) => {
      const y=89+29*j;
      label(24,y+16,name,{"font-size":15});
      vals.forEach((v,i)=>{
        rect(x(i),y,52,22,v>0?c.pg:c.pr,4);
        label(x(i)+26,y+16,v>0?"+":"−",{...center,fill:v>0?c.green:c.red,"font-weight":700});
      });
    });
    pill(26,302,"1 sur 16 en hausse chaque trimestre");
    label(25,327,"Branches choisies sous le décompte de toutes les branches",{fill:c.sub,"font-size":13});
  } else if (kind === "geo") {
    const x=v=>231+v*11.9;
    const ref=x(20);
    for(const v of [0,10,20,30]) {
      line(x(v),51,x(v),247);
      label(x(v),270,v+" t",center);
    }
    line(ref,50,ref,247,c.navy,{"stroke-dasharray":"5 4"});
    pill(ref-49,34,"Seuil de 20 t");
    rows.forEach(([name,v,display],i)=>{
      const y=77+i*46;
      const fill=v>=20?c.green:c.red;
      label(24,y+5,name);
      line(x(0),y,x(v),y,fill,{"stroke-width":1.8});
      dot(x(v),y,5,fill);
      label(x(v)+10,y+5,display,{fill,"font-weight":700});
    });
  } else if (kind === "market") {
    const y=v=>242-v*0.196;
    const xs=[90,216,337,458,575];
    [0,250,500,750,1000].forEach(v=>{
      line(54,y(v),653,y(v));
      label(46,y(v)+4,String(v),{"text-anchor":"end","font-size":13});
    });
    const limit=486.1;
    rows.forEach(([name,value,top,bottom,colour],i)=>{
      const left=xs[i];
      rect(left,y(top),56,y(bottom)-y(top),c[colour],2);
      if(i<3) line(left+56,y(i===0?top:bottom),xs[i+1],y(i===0?top:bottom),c.ink,{"stroke-dasharray":"3 3"});
      if(i===3) pill(left-2,y(top)-10,value);
      else label(left+28,y(top)-7,value,{...center,"font-weight":700});
      label(left+28,265,name,{...center,"font-size":14});
    });
    line(54,y(limit),653,y(limit),c.navy,{"stroke-width":1.3,"stroke-dasharray":"5 4"});
    label(59,289,"Pointillé : 486,1 M$ de sorties de trésorerie",{fill:c.sub,"font-size":13});
  }
  node.parentNode.appendChild(svg);
})();

</script>
</div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source : Loi sur les services bancaires axés sur les consommateurs, art. 90 et projet de règlement, art. 43 et 45 &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:6px;">Séquence illustrative du cadre prévu. La date de réaffichage ne révèle pas la date à laquelle l’application a reçu les données.</p>
<p>Dans l’exemple du lundi, relevez le nom du participant, le compte, les données visées, la date de confirmation et toute date d’effet différée. Demandez quand et de qui l’application a reçu l’écriture. Une autorisation en attente, une écriture définitive et une écriture corrigée peuvent porter des dates différentes. Gardez-les distinctes du premier affichage observé.</p>
<h2>Une demande distincte pour les données déjà reçues</h2>
<p>La suppression prévue à l’article 90 exige une demande et demeure soumise aux restrictions légales et réglementaires. L’article 45 du projet distingue l’interdiction légale et les données transformées de façon irréversible qui ne permettent plus raisonnablement d’identifier le client. Un refus fondé sur l’un de ces motifs donnerait lieu à une explication écrite. Si l’interdiction est temporaire, l’avis préciserait quand la suppression pourrait avoir lieu et indiquerait que le client n’a aucune autre démarche à faire. Une écriture toujours visible sous le nom du client mérite une explication précise.</p>
<p>L’article 43 du projet prévoit la conservation d’un registre intelligible du consentement pour la Banque du Canada pendant cinq ans après l’expiration du consentement, sous réserve des exceptions prévues. Les réponses écrites dues au client et le numéro de dossier interne constituent ses propres pièces. L’ACFC indique que l’Ombudsman des services bancaires et d’investissement est l’organisme externe prévu pour les plaintes non réglées auprès des participants.</p>
<h2>Les pièces à réunir avant de déposer une plainte</h2>
<p>Conservez la date d’effet du retrait et sa portée, la demande distincte de suppression, la date de comptabilisation à la banque et le moment du réaffichage. Joignez la réponse. Demandez si l’écriture vient d’un nouvel envoi, d’une copie ou de données conservées en vertu d’une exception. Le cadre entre en œuvre par étapes. L’ACFC distingue la connexion par interface de programmation (API) de la collecte par capture de données d’écran, où le client remet ses identifiants. Commencez donc par identifier le mode d’accès et vérifier si la connexion relève du cadre. La plainte pourra alors viser une opération précise.</p>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Ce que ressent le client</div>
<p>Une opération visible après la déconnexion peut donner l’impression que l’accès est toujours actif.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Quoi dire</div>
<div class="script-box">Vérifions la date de comptabilisation et la date d’effet du retrait. Nous pourrons demander quand et comment l’application a obtenu l’écriture.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Clients concernés</div>
<p>Les clients qui modifient les autorisations d’une application financière, surtout lorsqu’elle est liée à plusieurs comptes.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Points à vérifier</div>
<div class="checklist-item">Conservez la confirmation, la portée et la date d’effet.</div>
<div class="checklist-item">Archivez séparément la demande de suppression et la réponse.</div>
<div class="checklist-item">Comparez les dates de comptabilisation et de réaffichage.</div>
<div class="checklist-item">Confirmez que la connexion relève du cadre et gardez le numéro de plainte.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Courriel de suivi</div>
<div class="email-box" id="respond-email">
<strong>Objet :</strong> Documenter l’opération réapparue<br><br>
Bonjour [Nom du client],<br><br>
Conservez la confirmation du retrait et la réponse à votre demande de suppression. Notez le compte, la date de comptabilisation et l’heure du réaffichage. Communiquez la chronologie par notre canal sécurisé en retirant les renseignements superflus.<br><br>
[Votre nom]<br><br>
<em>Ce message est fourni à titre informatif et ne constitue pas un conseil en placement personnalisé.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copier le courriel</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Profils à cibler</div>
<p>Les ménages qui utilisent plusieurs outils de regroupement de comptes et les clients qui ont récemment modifié ou révoqué des autorisations.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Phrase d’ouverture</div>
<div class="script-box">Après avoir déconnecté une application, comment savez-vous ce qui a cessé d’être partagé et ce que l’application détient encore?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Valeur pour le client</div>
<p>Une chronologie permet d’identifier le compte visé, le détenteur des données et la question à poser à chaque intervenant.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Questions à poser</div>
<div class="checklist-item">Quelles applications affichent toujours une connexion active?</div>
<div class="checklist-item">Quand avez-vous confirmé le retrait et visait-il toutes les données?</div>
<div class="checklist-item">Avez-vous reçu une réponse à une demande distincte de suppression?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Courriel de prise de contact</div>
<div class="email-box" id="prospect-email">
<strong>Objet :</strong> Faire le point sur les connexions à vos comptes<br><br>
Bonjour [Nom du destinataire],<br><br>
Nous pouvons dresser un inventaire des services qui accèdent à vos comptes et des documents à conserver si vous retirez votre consentement. Souhaitez-vous en discuter?<br><br>
[Votre nom]<br><br>
<em>Ce message est fourni à titre informatif et ne constitue pas un conseil en placement personnalisé.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copier le courriel</button>
</div>',
  '[{"value": "2", "label": "Démarches distinctes"}, {"value": "5 ans", "label": "Conservation proposée"}, {"value": "90", "label": "Article de la loi"}, {"value": "45", "label": "Article du projet de règlement"}]',
  'behaviour-177.jpg',
  'Un téléphone près de deux câbles débranchés illustre la différence entre couper la connexion et supprimer les données déjà reçues.',
  4,
  '2026-12-04T07:40:02',
  'services bancaires axés sur les consommateurs,consentement,données financières',
  1,
  'ACFC, cadre et traitement des plaintes (3 décembre 2026) : https://www.canada.ca/en/financial-consumer-agency/services/banking/open-banking.html | Justice Canada, article 90 : https://laws-lois.justice.gc.ca/eng/acts/C-36.78/section-90.html?txthl=90 | Gazette du Canada, projet de règlement (27 juin 2026) : https://gazette.gc.ca/rp-pr/p1/2026/2026-06-27/html/reg3-eng.html',
  '2026/12/04/banking-app-transaction-after-disconnect'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/04/rvda-plafond-2027-selon-le-regime',
  'tax',
  'article',
  'Pour transférer 10 000 $ de plus dans une rente différée, le régime d’origine pourrait devoir valoir 580 000 $',
  'En 2027, le plafond viager des rentes viagères différées à un âge avancé augmente. Dans notre exemple, un régime admissible encore inutilisé peut fournir les 10 000 $ supplémentaires avec une valeur de 40 000 $, si un assureur accepte le transfert.',
  '<ul><li><strong>Le plafond viager de 2027 atteint 190 000 $.</strong><span>L’ARC l’a relevé de 10 000 $ par rapport à 2026.</span></li><li><strong>Chaque régime fait l’objet d’un calcul.</strong><span>Ajoutez les transferts des années antérieures avant d’appliquer le taux de 25 %, puis soustrayez tous les transferts déjà effectués de ce régime.</span></li><li><strong>Un régime déjà utilisé pourrait devoir valoir 580 000 $.</strong><span>C’est le seuil pour transférer 10 000 $ après des transferts antérieurs de 180 000 $ du même régime.</span></li><li><strong>Un régime inutilisé doit valoir 40 000 $ dans cet exemple.</strong><span>Le plafond viager s’applique à l’ensemble des régimes.</span></li><li><strong>Vérifiez les conditions de l’assureur.</strong><span>Validez la prime minimale, le régime de provenance et l’acceptation du transfert.</span></li></ul>',
  '<p>Deux retraités peuvent détenir le même patrimoine enregistré, avoir fait les mêmes achats de rente et disposer chacun de 10 000 $ de droits viagers supplémentaires. Un compte de 40 000 $ peut suffire à l’un. À l’autre, un compte de 550 000 $ ne donne que 2 500 $ de marge. Tout dépend du régime qui a financé le premier achat.</p>
<p>Le 1er décembre, l’Agence du revenu du Canada (ARC) a annoncé que le plafond des rentes viagères différées à un âge avancé (RVDAA) passera de 180 000 $ en 2026 à 190 000 $ en 2027. Les versements peuvent commencer au plus tard à la fin de l’année où le rentier atteint 85 ans. Pour un transfert en 2027, le calcul tient compte de la juste valeur marchande admissible du régime au 31 décembre 2026.</p>
<h2>Deux chiffres à obtenir de l’administrateur</h2>
<p>Le tableau A de l’ARC ajoute les transferts des années antérieures à la valeur admissible de fin d’année, puis applique un taux de 25 %. Il soustrait ensuite tous les transferts déjà effectués de ce régime, y compris ceux de l’année en cours. Le résultat est ramené à zéro s’il est négatif. Le transfert doit également respecter le plafond viager applicable à tous les régimes. Certaines rentes et prestations de retraite sont exclues de la valeur admissible.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:12px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">Marge de RVDAA selon le régime</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">10 000 $</span>
<span style="font-size:13px;color:#56585B;">Marge viagère dans l’exemple</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">TRANSFERT DE 2027</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function () {
  const node = document.currentScript;
  const ns = "http://www.w3.org/2000/svg";
  const {kind, rows, title, height} = {"kind": "tax", "rows": [[0.0, 0.0, 0.0], [40.0, 0.0, 10.0], [540.0, 0.0, 10.0], [560.0, 5.0, 10.0], [580.0, 10.0, 10.0], [600.0, 10.0, 10.0]], "title": "Marge de RVDAA selon le régime", "height": 300};
  const c = {green:"#397955", red:"#8A3030", pg:"#F0F6F0", pr:"#FCF5F4", gold:"#E8A825", ink:"#4A5568", sub:"#56585B", navy:"#1A3560", grid:"#D0D0D0"};
  const svg = document.createElementNS(ns, "svg");
  svg.setAttribute("viewBox", "0 0 680 " + height);
  svg.setAttribute("style", "width:100%;height:auto;display:block;background:#FFFFFF;font:15px -apple-system,BlinkMacSystemFont,Arial,sans-serif");
  svg.setAttribute("role", "img");
  svg.setAttribute("aria-label", title);
  const add = (tag, attrs, words) => {
    const element = document.createElementNS(ns, tag);
    for (const key in attrs) element.setAttribute(key, attrs[key]);
    if (words !== undefined) element.textContent = words;
    svg.appendChild(element);
  };
  const label = (x,y,value,opts={}) => add("text",{x,y,fill:c.ink,...opts},value);
  const rect = (x,y,width,h,fill,rx=0) => add("rect",{x,y,width,height:h,fill,rx});
  const line = (x1,y1,x2,y2,stroke=c.grid,extra={}) => add("line",{x1,y1,x2,y2,stroke,...extra});
  const dot = (cx,cy,r,fill) => add("circle",{cx,cy,r,fill});
  const path = (d, stroke, extra={}) => add("path",{d,stroke,fill:"none","stroke-width":1.8,...extra});
  const pill = (x,y,value) => {
    const width = Math.max(39,value.length * 7.6 + 15);
    const left = Math.max(0,Math.min(680-width,x));
    rect(left,y-12,width,16,c.gold,7);
    label(left+width/2,y,value,{"text-anchor":"middle","font-size":12,"font-weight":700,fill:"#181818"});
  };
  const center = {"text-anchor":"middle"};
  if (kind === "behaviour") {
    label(37,31,"Séquence hypothétique",{"font-weight":700});
    line(53,58,53,252,c.navy,{"stroke-width":1.8});
    rows.forEach(([name, meaning],i) => {
      const y = 76 + i*57;
      dot(53,y,6,i===2?c.gold:c.navy);
      label(78,y-4,name,{"font-weight":700});
      label(78,y+16,meaning,{fill:c.sub});
    });
    pill(459,34,"Date de comptabilisation");
  } else if (kind === "tax") {
    const x = v => 78 + v * 0.9;
    const y = v => 240-v*17;
    [0,5,10].forEach(v => {
      line(78,y(v),625,y(v));
      label(64,y(v)+5,v===0?"0 $":v+" k$",{"text-anchor":"end"});
    });
    rect(78,y(10)-4,547,8,c.pg);
    for (const balance of [0,40,200,400,540,600]) {
      line(x(balance),240,x(balance),246);
      label(x(balance),265,balance===0?"0 $":balance+" k$",center);
    }
    const trace = (index,stroke,extras={}) => {
      const d=rows.map((r,i)=>(i?"L":"M")+x(r[0])+","+y(r[index])).join(" ");
      path(d,stroke,extras);
    };
    trace(1,c.navy);
    trace(2,c.green,{"stroke-dasharray":"5 4"});
    dot(x(40),y(10),4,c.green);
    dot(x(540),y(0),4,c.navy);
    dot(x(580),y(10),5,c.navy);
    label(136,109,"Régime inutilisé : 10 k$ à 40 k$",{fill:c.green});
    label(379,181,"Régime déjà utilisé",{fill:c.navy});
    line(523,176,x(556),y(4),c.navy);
    pill(481,48,"Seuil de 580 k$");
    line(x(580),54,x(580),y(10)-5,c.navy);
    label(87,293,"Valeur admissible du régime à la fin de l’année",{fill:c.sub,"font-size":13});
  } else if (kind === "economy") {
    const [quarters, breadth, ...industries] = rows;
    const x=i=>257+i*65;
    label(24,61,"Branches en hausse",{"font-weight":700});
    quarters.forEach((q,i)=>{label(x(i)+26,35,q,center); label(x(i)+26,61,String(breadth[i]),{...center,"font-weight":700});});
    line(24,73,637,73);
    industries.forEach(([name,vals],j) => {
      const y=89+29*j;
      label(24,y+16,name,{"font-size":15});
      vals.forEach((v,i)=>{
        rect(x(i),y,52,22,v>0?c.pg:c.pr,4);
        label(x(i)+26,y+16,v>0?"+":"−",{...center,fill:v>0?c.green:c.red,"font-weight":700});
      });
    });
    pill(26,302,"1 sur 16 en hausse chaque trimestre");
    label(25,327,"Branches choisies sous le décompte de toutes les branches",{fill:c.sub,"font-size":13});
  } else if (kind === "geo") {
    const x=v=>231+v*11.9;
    const ref=x(20);
    for(const v of [0,10,20,30]) {
      line(x(v),51,x(v),247);
      label(x(v),270,v+" t",center);
    }
    line(ref,50,ref,247,c.navy,{"stroke-dasharray":"5 4"});
    pill(ref-49,34,"Seuil de 20 t");
    rows.forEach(([name,v,display],i)=>{
      const y=77+i*46;
      const fill=v>=20?c.green:c.red;
      label(24,y+5,name);
      line(x(0),y,x(v),y,fill,{"stroke-width":1.8});
      dot(x(v),y,5,fill);
      label(x(v)+10,y+5,display,{fill,"font-weight":700});
    });
  } else if (kind === "market") {
    const y=v=>242-v*0.196;
    const xs=[90,216,337,458,575];
    [0,250,500,750,1000].forEach(v=>{
      line(54,y(v),653,y(v));
      label(46,y(v)+4,String(v),{"text-anchor":"end","font-size":13});
    });
    const limit=486.1;
    rows.forEach(([name,value,top,bottom,colour],i)=>{
      const left=xs[i];
      rect(left,y(top),56,y(bottom)-y(top),c[colour],2);
      if(i<3) line(left+56,y(i===0?top:bottom),xs[i+1],y(i===0?top:bottom),c.ink,{"stroke-dasharray":"3 3"});
      if(i===3) pill(left-2,y(top)-10,value);
      else label(left+28,y(top)-7,value,{...center,"font-weight":700});
      label(left+28,265,name,{...center,"font-size":14});
    });
    line(54,y(limit),653,y(limit),c.navy,{"stroke-width":1.3,"stroke-dasharray":"5 4"});
    label(59,289,"Pointillé : 486,1 M$ de sorties de trésorerie",{fill:c.sub,"font-size":13});
  }
  node.parentNode.appendChild(svg);
})();

</script>
</div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source : Agence du revenu du Canada, tableau A et avis du 1er décembre 2026 &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:6px;">Premier transfert de 2027 après 180 000 $ de transferts au cours des années antérieures. Le trait bleu suppose que ces transferts proviennent du régime étudié. Le pointillé représente un régime inutilisé.</p>
<p>Supposons que le même régime a fourni les 180 000 $. Avec une valeur admissible de 550 000 $, le quart de 730 000 $ donne 182 500 $. Une fois les 180 000 $ soustraits, il reste 2 500 $. À 580 000 $ de valeur admissible, le résultat atteint 190 000 $ avant déduction, ce qui libère les 10 000 $.</p>
<p>Dans un autre régime admissible sans transfert antérieur, le quart de 40 000 $ suffit pour dégager 10 000 $. Donnons aux deux retraités les mêmes comptes, soit 550 000 $ dans le premier régime et 40 000 $ dans le second. Avec les mêmes 590 000 $ au total, le choix du régime fait passer la marge de 2 500 $ à 10 000 $. Le plafond viager limite la deuxième option.</p>
<h2>Les conditions du contrat peuvent changer la décision</h2>
<p>Desjardins a annoncé une RVDAA en décembre 2023. Cette annonce ne précise ni la prime minimale actuelle, ni les règles sur les sources multiples ou les ajouts à un contrat. Demandez au fournisseur de confirmer par écrit le régime de provenance admissible, le contrat et la prime minimale. Le calcul vise un premier transfert en 2027. Un déplacement d’actifs ou un changement de numéro de régime ne permet pas de présumer que les transferts antérieurs disparaissent du calcul.</p>
<p>L’écart de 7 500 $ entre les deux régimes a aussi une conséquence fiscale. Dans le premier, transférer 10 000 $ malgré une limite de 2 500 $ créerait un excédent de 7 500 $. Au taux mensuel de 1 % indiqué dans le calcul de l’ARC, cela représente 75 $ pour un mois où la totalité de l’excédent demeure imposable. La valeur admissible au 31 décembre et le relevé des transferts du régime précis établissent les droits à vérifier avant l’achat.</p>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Ce que ressent le client</div>
<p>Une hausse du plafond viager peut donner l’impression que chaque régime ouvre les mêmes droits supplémentaires.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Quoi dire</div>
<div class="script-box">Vérifions séparément la valeur admissible au 31 décembre, les transferts antérieurs et la marge sous le plafond viager.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Clients concernés</div>
<p>Les retraités qui détiennent plusieurs régimes admissibles et ont déjà acheté une RVDAA.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Points à vérifier</div>
<div class="checklist-item">Obtenez la valeur admissible au 31 décembre.</div>
<div class="checklist-item">Reconstituez les transferts antérieurs par régime.</div>
<div class="checklist-item">Calculez la marge du régime et la marge viagère.</div>
<div class="checklist-item">Faites confirmer la prime et le régime de provenance par l’assureur.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Courriel de suivi</div>
<div class="email-box" id="respond-email">
<strong>Objet :</strong> Vérifier le régime qui pourrait financer votre rente<br><br>
Bonjour [Nom du client],<br><br>
Pour établir vos droits, nous avons besoin de la valeur admissible de chaque régime et de l’historique des transferts de RVDAA. Nous validerons ensuite avec l’assureur les conditions d’un éventuel transfert.<br><br>
[Votre nom]<br><br>
<em>Ce message est fourni à titre informatif et ne constitue pas un conseil en placement personnalisé.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copier le courriel</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Profils à cibler</div>
<p>Les ménages qui détiennent plusieurs comptes de retraite et envisagent de reporter une partie de leur revenu de rente.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Phrase d’ouverture</div>
<div class="script-box">Si vous avez déjà acheté une rente différée, savez-vous quel régime pourrait financer un nouvel achat?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Valeur pour le client</div>
<p>Une vérification par régime permet d’évaluer la marge réellement disponible avant de demander une soumission.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Questions à poser</div>
<div class="checklist-item">Quel régime a financé l’achat initial?</div>
<div class="checklist-item">Quels transferts ont déjà été faits et à quelles dates?</div>
<div class="checklist-item">Le fournisseur accepte-t-il la prime et le régime envisagés?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Courriel de prise de contact</div>
<div class="email-box" id="prospect-email">
<strong>Objet :</strong> Examiner votre marge pour une rente différée<br><br>
Bonjour [Nom du destinataire],<br><br>
Une hausse du plafond viager ne donne pas la même marge dans tous les régimes. Nous pouvons vérifier les valeurs admissibles et les transferts déjà effectués avant de demander une soumission.<br><br>
[Votre nom]<br><br>
<em>Ce message est fourni à titre informatif et ne constitue pas un conseil en placement personnalisé.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copier le courriel</button>
</div>',
  '[{"value": "190 000 $", "label": "Plafond viager de 2027"}, {"value": "10 000 $", "label": "Hausse depuis 2026"}, {"value": "580 000 $", "label": "Seuil du régime utilisé dans l’exemple"}, {"value": "40 000 $", "label": "Seuil du régime inutilisé dans l’exemple"}]',
  'tax-177.jpg',
  'Deux chenaux d’un réservoir en hiver illustrent l’incidence du choix du régime qui finance la rente.',
  4,
  '2026-12-04T07:42:02',
  'RVDAA,retraite,régimes enregistrés',
  1,
  'ARC, plafond de 2027 (1er décembre 2026) : https://www.canada.ca/en/revenue-agency/services/tax/registered-plans-administrators/whats-new.html | ARC, guide d’achat, tableaux A et B : https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/rrsps-related-plans/alda.html | Finances Canada, budget de 2019 : https://publications.gc.ca/collections/collection_2019/fin/F1-23-3-2019-eng.pdf#page=363 | Desjardins, lancement de la RVDAA (6 décembre 2023) : https://www.desjardins.com/en/news/desjardins-advanced-life-deferred-annuities.html',
  '2026/12/04/alda-2027-funding-plan-room'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/04/cout-unitaire-main-doeuvre-six-trimestres-secteurs',
  'economy',
  'article',
  'L’exception agricole dans la hausse des coûts de main-d’œuvre au Canada',
  'En six trimestres, les coûts unitaires ont augmenté dans 15 des 16 branches étudiées. Ils ont reculé en agriculture, foresterie, pêche et chasse, tandis que l’hébergement et la restauration ont effacé presque toute leur hausse initiale.',
  '<ul><li><strong>Six hausses au niveau national.</strong><span>Le coût unitaire de la main-d’œuvre a crû de 0,9 % au troisième trimestre de 2026.</span></li><li><strong>Quinze branches ont terminé plus haut.</strong><span>L’agriculture, la foresterie, la pêche et la chasse ont enregistré le seul recul cumulé, d’environ 8 %.</span></li><li><strong>L’ampleur varie selon le seuil.</strong><span>De neuf à 13 branches ont progressé chaque trimestre en valeur brute, contre sept à 13 au seuil de 0,05 %.</span></li><li><strong>Les services aux consommateurs divergent.</strong><span>Au troisième trimestre, le coût unitaire a baissé de 1,1 % dans l’hébergement et la restauration et augmenté de 2,7 % dans les arts, spectacles et loisirs.</span></li><li><strong>Vérifiez la situation de l’entreprise.</strong><span>Rapprochez la rémunération, les heures, la production et les prix réellement obtenus.</span></li></ul>',
  '<p>Au troisième trimestre, le coût unitaire de la main-d’œuvre des entreprises canadiennes a augmenté pour la sixième fois d’affilée. Sur l’ensemble de la période, 15 des 16 branches étudiées par HDQ ont terminé au-dessus de leur niveau initial. La seule exception, l’agriculture, la foresterie, la pêche et la chasse, affiche un recul de 8,0 %. L’hébergement et la restauration, en baisse depuis trois trimestres, ont terminé à seulement 0,08 % au-dessus du point de départ.</p>
<p>Pour un prêteur, ces résultats posent deux questions. La hausse a-t-elle touché la branche de l’emprunteur et a-t-elle persisté? Les réponses diffèrent, y compris pour deux branches qui dépendent des mêmes dépenses discrétionnaires.</p>
<h2>Combien de branches ont progressé, et à quelle fréquence?</h2>
<p>HDQ a calculé six variations trimestrielles des 16 branches du tableau 36-10-0207-01 de Statistique Canada, à partir des indices du premier trimestre de 2025 au troisième trimestre de 2026 dans la version du 3 décembre. Les nombres de hausses, sans pondération, sont de 11, 13, 11, 11, neuf et 13. Les services professionnels, scientifiques et techniques ont augmenté chaque fois, avec une hausse d’à peine 0,03 % au deuxième trimestre de 2026. Au seuil de 0,05 %, aucune branche n’a augmenté six fois. Le nombre de hausses à ce seuil varie de sept à 13.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:12px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">Coût unitaire de main-d’œuvre par branche</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">9 à 13 sur 16</span>
<span style="font-size:13px;color:#56585B;">Branches en hausse par trimestre</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">VERSION DU 3 DÉCEMBRE</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function () {
  const node = document.currentScript;
  const ns = "http://www.w3.org/2000/svg";
  const {kind, rows, title, height} = {"kind": "economy", "rows": [["T2 25", "T3 25", "T4 25", "T1 26", "T2 26", "T3 26"], [11, 13, 11, 11, 9, 13], ["Services professionnels", [0.8805669548889172, 1.86809970203472, 1.406510174911202, 1.2540414865404914, 0.02941999555112762, 0.6886558299020074]], ["Hébergement et restauration", [0.045725748759117835, 1.411690121117859, 0.36854501046752475, -0.35270686221255954, -0.26819199348779854, -1.1106333670993118]], ["Arts, spectacles et loisirs", [-1.8521783666238356, 1.2985790909946449, 2.4312798209686237, 4.114795455669684, 1.7690145306251903, 2.6852060784786635]], ["Commerce de détail", [-1.3982179575051434, 1.728242735993324, 1.7108398746124243, 0.9984884111521763, 2.6033308666406185, 0.8987034035656372]], ["Fabrication", [2.939895631121714, 0.37357310847245806, 1.6923241775904652, 0.38214591792291586, -1.2540413441755716, 1.0963389225121523]], ["Construction", [0.09863342672538078, 0.020706890396282596, 1.441329535476421, 3.2484623288153047, 0.011587169595261848, -0.935725920221353]], ["Mines, pétrole et gaz", [3.065168910547622, 0.48404805218742464, 0.5981576743629535, 0.4677528045348156, -0.17833892286447384, 4.834030308539994]]], "title": "Coût unitaire de main-d’œuvre par branche", "height": 340};
  const c = {green:"#397955", red:"#8A3030", pg:"#F0F6F0", pr:"#FCF5F4", gold:"#E8A825", ink:"#4A5568", sub:"#56585B", navy:"#1A3560", grid:"#D0D0D0"};
  const svg = document.createElementNS(ns, "svg");
  svg.setAttribute("viewBox", "0 0 680 " + height);
  svg.setAttribute("style", "width:100%;height:auto;display:block;background:#FFFFFF;font:15px -apple-system,BlinkMacSystemFont,Arial,sans-serif");
  svg.setAttribute("role", "img");
  svg.setAttribute("aria-label", title);
  const add = (tag, attrs, words) => {
    const element = document.createElementNS(ns, tag);
    for (const key in attrs) element.setAttribute(key, attrs[key]);
    if (words !== undefined) element.textContent = words;
    svg.appendChild(element);
  };
  const label = (x,y,value,opts={}) => add("text",{x,y,fill:c.ink,...opts},value);
  const rect = (x,y,width,h,fill,rx=0) => add("rect",{x,y,width,height:h,fill,rx});
  const line = (x1,y1,x2,y2,stroke=c.grid,extra={}) => add("line",{x1,y1,x2,y2,stroke,...extra});
  const dot = (cx,cy,r,fill) => add("circle",{cx,cy,r,fill});
  const path = (d, stroke, extra={}) => add("path",{d,stroke,fill:"none","stroke-width":1.8,...extra});
  const pill = (x,y,value) => {
    const width = Math.max(39,value.length * 7.6 + 15);
    const left = Math.max(0,Math.min(680-width,x));
    rect(left,y-12,width,16,c.gold,7);
    label(left+width/2,y,value,{"text-anchor":"middle","font-size":12,"font-weight":700,fill:"#181818"});
  };
  const center = {"text-anchor":"middle"};
  if (kind === "behaviour") {
    label(37,31,"Séquence hypothétique",{"font-weight":700});
    line(53,58,53,252,c.navy,{"stroke-width":1.8});
    rows.forEach(([name, meaning],i) => {
      const y = 76 + i*57;
      dot(53,y,6,i===2?c.gold:c.navy);
      label(78,y-4,name,{"font-weight":700});
      label(78,y+16,meaning,{fill:c.sub});
    });
    pill(459,34,"Date de comptabilisation");
  } else if (kind === "tax") {
    const x = v => 78 + v * 0.9;
    const y = v => 240-v*17;
    [0,5,10].forEach(v => {
      line(78,y(v),625,y(v));
      label(64,y(v)+5,v===0?"0 $":v+" k$",{"text-anchor":"end"});
    });
    rect(78,y(10)-4,547,8,c.pg);
    for (const balance of [0,40,200,400,540,600]) {
      line(x(balance),240,x(balance),246);
      label(x(balance),265,balance===0?"0 $":balance+" k$",center);
    }
    const trace = (index,stroke,extras={}) => {
      const d=rows.map((r,i)=>(i?"L":"M")+x(r[0])+","+y(r[index])).join(" ");
      path(d,stroke,extras);
    };
    trace(1,c.navy);
    trace(2,c.green,{"stroke-dasharray":"5 4"});
    dot(x(40),y(10),4,c.green);
    dot(x(540),y(0),4,c.navy);
    dot(x(580),y(10),5,c.navy);
    label(136,109,"Régime inutilisé : 10 k$ à 40 k$",{fill:c.green});
    label(379,181,"Régime déjà utilisé",{fill:c.navy});
    line(523,176,x(556),y(4),c.navy);
    pill(481,48,"Seuil de 580 k$");
    line(x(580),54,x(580),y(10)-5,c.navy);
    label(87,293,"Valeur admissible du régime à la fin de l’année",{fill:c.sub,"font-size":13});
  } else if (kind === "economy") {
    const [quarters, breadth, ...industries] = rows;
    const x=i=>257+i*65;
    label(24,61,"Branches en hausse",{"font-weight":700});
    quarters.forEach((q,i)=>{label(x(i)+26,35,q,center); label(x(i)+26,61,String(breadth[i]),{...center,"font-weight":700});});
    line(24,73,637,73);
    industries.forEach(([name,vals],j) => {
      const y=89+29*j;
      label(24,y+16,name,{"font-size":15});
      vals.forEach((v,i)=>{
        rect(x(i),y,52,22,v>0?c.pg:c.pr,4);
        label(x(i)+26,y+16,v>0?"+":"−",{...center,fill:v>0?c.green:c.red,"font-weight":700});
      });
    });
    pill(26,302,"1 sur 16 en hausse chaque trimestre");
    label(25,327,"Branches choisies sous le décompte de toutes les branches",{fill:c.sub,"font-size":13});
  } else if (kind === "geo") {
    const x=v=>231+v*11.9;
    const ref=x(20);
    for(const v of [0,10,20,30]) {
      line(x(v),51,x(v),247);
      label(x(v),270,v+" t",center);
    }
    line(ref,50,ref,247,c.navy,{"stroke-dasharray":"5 4"});
    pill(ref-49,34,"Seuil de 20 t");
    rows.forEach(([name,v,display],i)=>{
      const y=77+i*46;
      const fill=v>=20?c.green:c.red;
      label(24,y+5,name);
      line(x(0),y,x(v),y,fill,{"stroke-width":1.8});
      dot(x(v),y,5,fill);
      label(x(v)+10,y+5,display,{fill,"font-weight":700});
    });
  } else if (kind === "market") {
    const y=v=>242-v*0.196;
    const xs=[90,216,337,458,575];
    [0,250,500,750,1000].forEach(v=>{
      line(54,y(v),653,y(v));
      label(46,y(v)+4,String(v),{"text-anchor":"end","font-size":13});
    });
    const limit=486.1;
    rows.forEach(([name,value,top,bottom,colour],i)=>{
      const left=xs[i];
      rect(left,y(top),56,y(bottom)-y(top),c[colour],2);
      if(i<3) line(left+56,y(i===0?top:bottom),xs[i+1],y(i===0?top:bottom),c.ink,{"stroke-dasharray":"3 3"});
      if(i===3) pill(left-2,y(top)-10,value);
      else label(left+28,y(top)-7,value,{...center,"font-weight":700});
      label(left+28,265,name,{...center,"font-size":14});
    });
    line(54,y(limit),653,y(limit),c.navy,{"stroke-width":1.3,"stroke-dasharray":"5 4"});
    label(59,289,"Pointillé : 486,1 M$ de sorties de trésorerie",{fill:c.sub,"font-size":13});
  }
  node.parentNode.appendChild(svg);
})();

</script>
</div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source : Statistique Canada, tableau 36-10-0207-01 &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:6px;">Chaque case compare deux indices désaisonnalisés successifs. Le signe plus indique une hausse du coût par unité produite. Le décompte porte sur 16 branches et la grille en montre sept.</p>
<p>Le groupe des services a augmenté chaque trimestre et d’environ 4,2 % au total. Celui des biens a augmenté cinq fois et d’environ 4,9 % au total. La mesure nationale utilise le PIB selon les dépenses, tandis que les séries par branche reposent sur la valeur ajoutée aux prix de base. Le décompte indique la fréquence des hausses, sans mesurer la contribution à l’indice national.</p>
<h2>La rémunération sépare la restauration et les loisirs</h2>
<p>Dans l’hébergement et la restauration, la production par heure a baissé d’environ 0,8 % au troisième trimestre. La rémunération horaire a baissé davantage, soit d’environ 1,9 %. Le coût par unité produite a donc diminué d’environ 1,1 %. Dans les arts, spectacles et loisirs, la production horaire a baissé d’environ 2,3 %, et la rémunération horaire a augmenté d’environ 0,3 %. Le coût unitaire a crû d’environ 2,7 %. Il a progressé d’environ 0,9 % dans le commerce de détail. En six trimestres, il a augmenté d’environ 10,8 % dans les arts, spectacles et loisirs.</p>
<p>La combinaison des travailleurs et des heures peut influer sur la rémunération moyenne. Ces données ne mesurent ni les baisses de salaire individuelles ni les marges. Pour un examen de crédit ou de portefeuille, rapprochez les heures et les charges de personnel du volume et des prix réalisés par l’entreprise.</p>
<p>Le coût unitaire de la fabrication a ainsi augmenté de 1,1 % au troisième trimestre après un recul de 1,3 % au deuxième. L’indice national situe le contexte. Les données par branche indiquent quelles pièces d’exploitation examiner auprès de l’emprunteur.</p>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Ce que ressent le client</div>
<p>Des dirigeants peuvent avoir du mal à rapprocher la hausse du coût national des chiffres de leur entreprise.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Quoi dire</div>
<div class="script-box">Comparons d’abord les heures, la rémunération et le volume produit. Nous pourrons ensuite vérifier si les prix de vente ont compensé le mouvement.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Clients concernés</div>
<p>Les emprunteurs, dirigeants et investisseurs exposés aux secteurs de la consommation ou de la fabrication.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Points à vérifier</div>
<div class="checklist-item">Repérez la branche comparable dans le tableau de Statistique Canada.</div>
<div class="checklist-item">Obtenez les heures et la rémunération de l’entreprise.</div>
<div class="checklist-item">Rapprochez ces données du volume produit et des prix réalisés.</div>
<div class="checklist-item">Vérifiez si l’évolution tient au trimestre ou à une tendance durable.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Courriel de suivi</div>
<div class="email-box" id="respond-email">
<strong>Objet :</strong> Comprendre vos coûts de main-d’œuvre par unité<br><br>
Bonjour [Nom du client],<br><br>
Pour notre examen, réunissez les heures payées, la rémunération, le volume produit et les prix effectivement obtenus. Nous les comparerons à la période précédente et à l’évolution de votre branche.<br><br>
[Votre nom]<br><br>
<em>Ce message est fourni à titre informatif et ne constitue pas un conseil en placement personnalisé.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copier le courriel</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Profils à cibler</div>
<p>Les propriétaires qui revoient leurs prix et les prêteurs qui suivent des emprunteurs de plusieurs branches.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Phrase d’ouverture</div>
<div class="script-box">La hausse des coûts signalée à l’échelle nationale se retrouve-t-elle dans le coût d’une unité produite chez vous?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Valeur pour le client</div>
<p>L’examen distingue les effets de la rémunération, de la productivité et de la tarification sur vos résultats.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Questions à poser</div>
<div class="checklist-item">Les heures ont-elles changé plus vite que la production?</div>
<div class="checklist-item">Comment votre combinaison de personnel a-t-elle évolué?</div>
<div class="checklist-item">Quels prix avez-vous réellement obtenus?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Courriel de prise de contact</div>
<div class="email-box" id="prospect-email">
<strong>Objet :</strong> Comparer vos coûts à ceux de votre branche<br><br>
Bonjour [Nom du destinataire],<br><br>
Nous pouvons examiner vos coûts horaires et votre volume produit, puis vérifier si l’évolution sectorielle se retrouve dans vos marges.<br><br>
[Votre nom]<br><br>
<em>Ce message est fourni à titre informatif et ne constitue pas un conseil en placement personnalisé.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copier le courriel</button>
</div>',
  '[{"value": "6", "label": "Trimestres nationaux de hausse"}, {"value": "15 sur 16", "label": "Branches en hausse sur six trimestres"}, {"value": "−8,0 %", "label": "Recul cumulé du groupe agricole"}, {"value": "−1,1 %", "label": "Hébergement et restauration au T3"}]',
  'economy-177.jpg',
  'Une personne transporte du linge dans un couloir d’hôtel. La scène illustre le travail dans un secteur où les coûts unitaires ont récemment diminué.',
  4,
  '2026-12-04T07:44:02',
  'Statistique Canada,productivité,coûts de main-d’œuvre',
  1,
  'Statistique Canada, Le Quotidien et méthodologie (3 décembre 2026) : https://www150.statcan.gc.ca/n1/daily-quotidien/261203/dq261203b-eng.htm | Statistique Canada, tableau 36-10-0207-01, version du 3 décembre 2026 : https://www150.statcan.gc.ca/n1/tbl/csv/36100207-eng.zip',
  '2026/12/04/unit-labour-cost-streak-industry-breadth'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/04/acier-prepeint-contingents-produit-pays',
  'geo',
  'article',
  'Une commande d’acier de 20 tonnes révèle deux limites dans les contingents canadiens',
  'Dans un relevé fédéral, il restait 25 kg dans le contingent de produit applicable à la Corée et environ 2,6 tonnes sous le plafond de Taïwan. Pour changer de pays d’origine, l’acheteur doit aussi vérifier le solde du produit.',
  '<ul><li><strong>Deux plafonds s’appliquent.</strong><span>Il faut vérifier le solde du produit et la part encore disponible pour le pays.</span></li><li><strong>Il restait 25 kg de contingent de produit pour la Corée.</strong><span>La marge sous le plafond par pays dépassait deux millions de kilogrammes.</span></li><li><strong>Il restait environ 2,6 tonnes pour Taïwan.</strong><span>Le même relevé indiquait un solde de 31,373 tonnes pour le produit.</span></li><li><strong>Les deux relevés hors ALE diffèrent.</strong><span>Le CSV archivé affichait un solde de 63 kg. Une autre origine pourrait convenir selon le relevé HTML seulement.</span></li><li><strong>La période courante prend fin le 29 décembre.</strong><span>Vérifiez le classement, l’origine, la licence et les droits applicables avant de chiffrer la livraison.</span></li></ul>',
  '<p>Un acheteur qui compte importer 20 tonnes de tôle d’acier prépeinte avant le 29 décembre peut changer de fournisseur sans trouver de contingent disponible. Affaires mondiales Canada applique à la fois un plafond par produit et un plafond par pays d’origine. Le plus petit des deux soldes détermine si tout le chargement peut entrer au titre du contingent.</p>
<p>Le 4 décembre, le contingent de tôle prépeinte des partenaires de libre-échange autres que ceux de l’ACEUM affichait 25 kg sur un plafond de 23 763 800 kg. Dans le groupe des pays sans accord de libre-échange (ALE), le relevé HTML horodaté à 0 h 47, heure de l’Est, indiquait 31 373 kg. Une observation CSV fédérale archivée à 2 h 39 indiquait 63 kg. L’heure de clôture n’a pas permis d’établir si cet écart provenait d’un mouvement du contingent ou d’un décalage entre les deux relevés. Le changement d’origine exige donc de vérifier la licence.</p>
<h2>Appliquer les deux plafonds à la même livraison</h2>
<p>La Corée avait utilisé 19 310 311 kg dans le relevé HTML. Son maximum de 90 % du contingent de produit correspond à 21 387 420 kg. Malgré une marge de plus de deux millions de kilogrammes sous le plafond par pays, le solde du produit se limitait à 25 kg. La même limite de produit vaut pour les autres origines de ce groupe.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:12px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">Marge pour une commande d’acier prépeint</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">20 tonnes</span>
<span style="font-size:13px;color:#56585B;">Vérification du chargement complet</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">RELEVÉS DU 4 DÉCEMBRE</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function () {
  const node = document.currentScript;
  const ns = "http://www.w3.org/2000/svg";
  const {kind, rows, title, height} = {"kind": "geo", "rows": [["Corée • ALE HTML", 0.025, "25 kg"], ["Taïwan • hors ALE HTML", 2.595, "2,595 t"], ["Inde • hors ALE HTML", 31.373, "31,373 t"], ["Hors ALE • CSV archivé", 0.063, "63 kg"]], "title": "Marge pour une commande d’acier prépeint", "height": 300};
  const c = {green:"#397955", red:"#8A3030", pg:"#F0F6F0", pr:"#FCF5F4", gold:"#E8A825", ink:"#4A5568", sub:"#56585B", navy:"#1A3560", grid:"#D0D0D0"};
  const svg = document.createElementNS(ns, "svg");
  svg.setAttribute("viewBox", "0 0 680 " + height);
  svg.setAttribute("style", "width:100%;height:auto;display:block;background:#FFFFFF;font:15px -apple-system,BlinkMacSystemFont,Arial,sans-serif");
  svg.setAttribute("role", "img");
  svg.setAttribute("aria-label", title);
  const add = (tag, attrs, words) => {
    const element = document.createElementNS(ns, tag);
    for (const key in attrs) element.setAttribute(key, attrs[key]);
    if (words !== undefined) element.textContent = words;
    svg.appendChild(element);
  };
  const label = (x,y,value,opts={}) => add("text",{x,y,fill:c.ink,...opts},value);
  const rect = (x,y,width,h,fill,rx=0) => add("rect",{x,y,width,height:h,fill,rx});
  const line = (x1,y1,x2,y2,stroke=c.grid,extra={}) => add("line",{x1,y1,x2,y2,stroke,...extra});
  const dot = (cx,cy,r,fill) => add("circle",{cx,cy,r,fill});
  const path = (d, stroke, extra={}) => add("path",{d,stroke,fill:"none","stroke-width":1.8,...extra});
  const pill = (x,y,value) => {
    const width = Math.max(39,value.length * 7.6 + 15);
    const left = Math.max(0,Math.min(680-width,x));
    rect(left,y-12,width,16,c.gold,7);
    label(left+width/2,y,value,{"text-anchor":"middle","font-size":12,"font-weight":700,fill:"#181818"});
  };
  const center = {"text-anchor":"middle"};
  if (kind === "behaviour") {
    label(37,31,"Séquence hypothétique",{"font-weight":700});
    line(53,58,53,252,c.navy,{"stroke-width":1.8});
    rows.forEach(([name, meaning],i) => {
      const y = 76 + i*57;
      dot(53,y,6,i===2?c.gold:c.navy);
      label(78,y-4,name,{"font-weight":700});
      label(78,y+16,meaning,{fill:c.sub});
    });
    pill(459,34,"Date de comptabilisation");
  } else if (kind === "tax") {
    const x = v => 78 + v * 0.9;
    const y = v => 240-v*17;
    [0,5,10].forEach(v => {
      line(78,y(v),625,y(v));
      label(64,y(v)+5,v===0?"0 $":v+" k$",{"text-anchor":"end"});
    });
    rect(78,y(10)-4,547,8,c.pg);
    for (const balance of [0,40,200,400,540,600]) {
      line(x(balance),240,x(balance),246);
      label(x(balance),265,balance===0?"0 $":balance+" k$",center);
    }
    const trace = (index,stroke,extras={}) => {
      const d=rows.map((r,i)=>(i?"L":"M")+x(r[0])+","+y(r[index])).join(" ");
      path(d,stroke,extras);
    };
    trace(1,c.navy);
    trace(2,c.green,{"stroke-dasharray":"5 4"});
    dot(x(40),y(10),4,c.green);
    dot(x(540),y(0),4,c.navy);
    dot(x(580),y(10),5,c.navy);
    label(136,109,"Régime inutilisé : 10 k$ à 40 k$",{fill:c.green});
    label(379,181,"Régime déjà utilisé",{fill:c.navy});
    line(523,176,x(556),y(4),c.navy);
    pill(481,48,"Seuil de 580 k$");
    line(x(580),54,x(580),y(10)-5,c.navy);
    label(87,293,"Valeur admissible du régime à la fin de l’année",{fill:c.sub,"font-size":13});
  } else if (kind === "economy") {
    const [quarters, breadth, ...industries] = rows;
    const x=i=>257+i*65;
    label(24,61,"Branches en hausse",{"font-weight":700});
    quarters.forEach((q,i)=>{label(x(i)+26,35,q,center); label(x(i)+26,61,String(breadth[i]),{...center,"font-weight":700});});
    line(24,73,637,73);
    industries.forEach(([name,vals],j) => {
      const y=89+29*j;
      label(24,y+16,name,{"font-size":15});
      vals.forEach((v,i)=>{
        rect(x(i),y,52,22,v>0?c.pg:c.pr,4);
        label(x(i)+26,y+16,v>0?"+":"−",{...center,fill:v>0?c.green:c.red,"font-weight":700});
      });
    });
    pill(26,302,"1 sur 16 en hausse chaque trimestre");
    label(25,327,"Branches choisies sous le décompte de toutes les branches",{fill:c.sub,"font-size":13});
  } else if (kind === "geo") {
    const x=v=>231+v*11.9;
    const ref=x(20);
    for(const v of [0,10,20,30]) {
      line(x(v),51,x(v),247);
      label(x(v),270,v+" t",center);
    }
    line(ref,50,ref,247,c.navy,{"stroke-dasharray":"5 4"});
    pill(ref-49,34,"Seuil de 20 t");
    rows.forEach(([name,v,display],i)=>{
      const y=77+i*46;
      const fill=v>=20?c.green:c.red;
      label(24,y+5,name);
      line(x(0),y,x(v),y,fill,{"stroke-width":1.8});
      dot(x(v),y,5,fill);
      label(x(v)+10,y+5,display,{fill,"font-weight":700});
    });
  } else if (kind === "market") {
    const y=v=>242-v*0.196;
    const xs=[90,216,337,458,575];
    [0,250,500,750,1000].forEach(v=>{
      line(54,y(v),653,y(v));
      label(46,y(v)+4,String(v),{"text-anchor":"end","font-size":13});
    });
    const limit=486.1;
    rows.forEach(([name,value,top,bottom,colour],i)=>{
      const left=xs[i];
      rect(left,y(top),56,y(bottom)-y(top),c[colour],2);
      if(i<3) line(left+56,y(i===0?top:bottom),xs[i+1],y(i===0?top:bottom),c.ink,{"stroke-dasharray":"3 3"});
      if(i===3) pill(left-2,y(top)-10,value);
      else label(left+28,y(top)-7,value,{...center,"font-weight":700});
      label(left+28,265,name,{...center,"font-size":14});
    });
    line(54,y(limit),653,y(limit),c.navy,{"stroke-width":1.3,"stroke-dasharray":"5 4"});
    label(59,289,"Pointillé : 486,1 M$ de sorties de trésorerie",{fill:c.sub,"font-size":13});
  }
  node.parentNode.appendChild(svg);
})();

</script>
</div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source : Affaires mondiales Canada, relevés d’utilisation (an 2, T2) et fichier CSV archivé &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:6px;">Les exemples HTML retiennent le plus petit des deux soldes. Le CSV indique seulement le solde du produit. L’heure ou le point de diffusion diffère selon le relevé.</p>
<p>Pour Taïwan, le plafond par pays est déterminant. L’utilisation atteignait 2 007 685 kg sur un plafond calculé de 2 010 280 kg. Il restait 2 595 kg, soit un manque de 17 405 kg pour la commande de 20 tonnes. L’Inde avait utilisé 81 738 kg dans le même relevé et disposait, selon le HTML, d’une marge suffisante sous les deux plafonds. Les 63 kg du CSV excluraient cette option pour le chargement intégral, quelle que soit la marge par pays. L’exemple ne suppose ni fournisseur admissible, ni équivalence technique, ni réservation.</p>
<p>Pour le fil machine hors ALE, le même relevé HTML indiquait un solde de 314 519 kg. La contrainte est donc propre à la catégorie. Un contingent disponible pour un autre produit n’augmente pas le solde de la tôle prépeinte.</p>
<h2>La licence détermine le coût commercial</h2>
<p>Selon l’avis 1163, les demandes sont acceptées dès 15 jours avant la date prévue du dédouanement. La délivrance de la licence impute immédiatement la quantité au contingent, avant même l’arrivée des biens. Un petit solde mesure ainsi la capacité disponible pour une nouvelle licence et ne permet pas d’estimer le volume déjà livré. La période se termine le 29 décembre. Sur une valeur en douane illustrative de 30 000 $, la surtaxe de 50 % représenterait 15 000 $ si elle s’appliquait à toute la valeur.</p>
<p>Une origine américaine ou mexicaine admissible est exclue de ce contingent particulier. L’adresse d’expédition ne suffit pas à établir l’origine. Faites valider le classement, l’origine, la date de dédouanement et les autres surtaxes applicables, puis déterminez qui absorbe la charge si la licence n’est pas disponible.</p>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Ce que ressent le client</div>
<p>Les importateurs peuvent espérer qu’un nouveau fournisseur débloquera une livraison et subir des pressions pour établir un prix rapidement.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Quoi dire</div>
<div class="script-box">Vérifions le classement et l’origine, puis les deux soldes du contingent et l’état de la licence.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Clients concernés</div>
<p>Les importateurs d’acier, fabricants et prêteurs qui financent des achats à livrer en décembre.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Points à vérifier</div>
<div class="checklist-item">Faites confirmer le classement et l’origine réelle.</div>
<div class="checklist-item">Vérifiez les deux soldes dans le même relevé.</div>
<div class="checklist-item">Confirmez la date de dédouanement et la licence auprès du courtier.</div>
<div class="checklist-item">Vérifiez qui paie la surtaxe éventuelle selon le contrat.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Courriel de suivi</div>
<div class="email-box" id="respond-email">
<strong>Objet :</strong> Confirmer le coût rendu de votre commande d’acier<br><br>
Bonjour [Nom du client],<br><br>
Avant d’accepter le prix, demandez au courtier de confirmer la catégorie, l’origine, la date de dédouanement et la licence. Nous pourrons vérifier qui assume une éventuelle surtaxe.<br><br>
[Votre nom]<br><br>
<em>Ce message est fourni à titre informatif et ne constitue pas un conseil en placement personnalisé.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copier le courriel</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Profils à cibler</div>
<p>Les entreprises qui financent un achat d’acier ou comparent des fournisseurs de plusieurs pays.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Phrase d’ouverture</div>
<div class="script-box">Si votre fournisseur change, le contingent de produit et le plafond du nouveau pays permettent-ils tous deux la commande?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Valeur pour le client</div>
<p>Nous pouvons rapprocher les conditions d’achat, les soldes disponibles et le financement requis si la surtaxe s’applique.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Questions à poser</div>
<div class="checklist-item">Quelle est l’origine réelle de la marchandise?</div>
<div class="checklist-item">Le permis est-il déjà délivré?</div>
<div class="checklist-item">Qui absorbe un changement du coût rendu?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Courriel de prise de contact</div>
<div class="email-box" id="prospect-email">
<strong>Objet :</strong> Vérifier le financement de votre livraison<br><br>
Bonjour [Nom du destinataire],<br><br>
Nous pouvons évaluer le besoin de trésorerie si la licence ne couvre pas la livraison et tenir compte de la clause du contrat qui répartit l’éventuelle surtaxe.<br><br>
[Votre nom]<br><br>
<em>Ce message est fourni à titre informatif et ne constitue pas un conseil en placement personnalisé.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copier le courriel</button>
</div>',
  '[{"value": "25 kg", "label": "Solde du produit dans le groupe ALE"}, {"value": "2 595 kg", "label": "Marge du pays pour Taïwan selon le HTML"}, {"value": "63 kg", "label": "Solde hors ALE dans le CSV"}, {"value": "50 %", "label": "Surtaxe générale hors contingent"}]',
  'geo-177.jpg',
  'Des bobines de tôle d’acier peinte illustrent la catégorie de produit visée par les deux plafonds.',
  4,
  '2026-12-04T07:46:02',
  'acier,commerce,contingents tarifaires',
  1,
  'Affaires mondiales Canada, relevé HTML ALE du 4 décembre, 0 h 47 HE : https://www.eics-scei.gc.ca/report-rapport/TRQ_FTA-Y2Q2.htm | Affaires mondiales Canada, relevé HTML hors ALE du 4 décembre, 0 h 47 HE : https://www.eics-scei.gc.ca/report-rapport/TRQ_NFTA-Y2Q2.htm | HDQ, CSV fédéral hors ALE archivé à 2 h 39 HE : https://www.eics-scei.gc.ca/report-rapport/TRQ_NFTA-Y2Q2.csv | HDQ, CSV fédéral ALE archivé à 2 h 39 HE : https://www.eics-scei.gc.ca/report-rapport/TRQ_FTA-Y2Q2.csv | Affaires mondiales Canada, avis 1163 : https://www.international.gc.ca/trade-commerce/controls-controles/notices-avis/1163.aspx?lang=eng | Société canadienne des courtiers en douane, texte de l’avis 1163 : https://cscb.ca/en/article/notice-importers-item-82-steel-goods-serial-no-1163',
  '2026/12/04/prepainted-steel-quota-two-constraints'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/04/brp-tresorerie-libre-affacturage-rachats',
  'market',
  'article',
  'Chez BRP, l’affacturage invite à revoir la hausse des flux de trésorerie disponibles',
  'BRP a dégagé 856,8 M$ sur neuf mois. En ramenant le fonds de roulement et les impôts à leurs apports de l’an dernier, le résultat tombe à 551 M$. La marge sur les rachats dépend alors de 64,9 M$ de trésorerie.',
  '<ul><li><strong>Les flux disponibles ont progressé de 290,7 M$.</strong><span>BRP a déclaré 856,8 M$ sur neuf mois sur une base consolidée.</span></li><li><strong>Deux postes expliquent plus que la hausse.</strong><span>L’apport du fonds de roulement a augmenté de 242,3 M$ et celui des impôts nets de 63,5 M$.</span></li><li><strong>Le scénario à apports constants donne 551,0 M$.</strong><span>C’est 15,1 M$ de moins que les flux consolidés de la période comparable.</span></li><li><strong>Les activités poursuivies affichent une hausse de 235,4 M$.</strong><span>Les activités abandonnées ont réduit le chiffre consolidé de l’année précédente.</span></li><li><strong>Les rachats réduisent la marge de manœuvre.</strong><span>Le scénario laisse 64,9 M$ après les charges de financement retenues, les dividendes et les rachats.</span></li></ul>',
  '<p>BRP a déclaré 856,8 M$ de flux de trésorerie disponibles consolidés pour les neuf mois clos le 31 octobre, une hausse de 290,7 M$. Deux postes expliquent davantage que toute cette hausse. Pour évaluer la trésorerie de l’an prochain, l’investisseur doit se demander lesquels pourraient fournir un apport comparable.</p>
<p>Le fonds de roulement a fourni 411,1 M$, contre 168,8 M$ un an auparavant. Les impôts sont passés d’un paiement net de 56,3 M$ à un remboursement net de 7,2 M$. Les écarts s’élèvent à 242,3 M$ et à 63,5 M$. BRP attribue l’évolution du fonds de roulement surtout à la hausse des provisions et à la baisse des créances, partiellement compensées par les stocks.</p>
<h2>Deux postes à isoler, deux périmètres à distinguer</h2>
<p>Si ces deux apports avaient été les mêmes que l’an dernier, les flux disponibles auraient diminué de 305,8 M$ pour s’établir à 551,0 M$, soit 15,1 M$ sous les 566,1 M$ consolidés de la période comparable. Dans le reste du rapprochement, le bénéfice net et les ajustements hors trésorerie et hors exploitation ont fourni 648,3 M$, contre 671,8 M$. Les investissements corporels et incorporels ont diminué de 8,4 M$. Le scénario conserve les apports du fonds de roulement et des impôts observés l’an dernier.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:12px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">Rapprochement des flux disponibles de BRP sur neuf mois</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">551,0 M$</span>
<span style="font-size:13px;color:#56585B;">Apports de l’an dernier</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">MILLIONS DE $ CA</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function () {
  const node = document.currentScript;
  const ns = "http://www.w3.org/2000/svg";
  const {kind, rows, title, height} = {"kind": "market", "rows": [["Déclarés", "856,8", 856.8, 0, "navy"], ["Fonds de roulement", "−242,3", 856.8, 614.5, "red"], ["Impôts nets", "−63,5", 614.5, 551, "red"], ["Scénario", "551,0", 551, 0, "navy"], ["An dernier", "566,1", 566.1, 0, "ink"]], "title": "Rapprochement des flux disponibles de BRP sur neuf mois", "height": 300};
  const c = {green:"#397955", red:"#8A3030", pg:"#F0F6F0", pr:"#FCF5F4", gold:"#E8A825", ink:"#4A5568", sub:"#56585B", navy:"#1A3560", grid:"#D0D0D0"};
  const svg = document.createElementNS(ns, "svg");
  svg.setAttribute("viewBox", "0 0 680 " + height);
  svg.setAttribute("style", "width:100%;height:auto;display:block;background:#FFFFFF;font:15px -apple-system,BlinkMacSystemFont,Arial,sans-serif");
  svg.setAttribute("role", "img");
  svg.setAttribute("aria-label", title);
  const add = (tag, attrs, words) => {
    const element = document.createElementNS(ns, tag);
    for (const key in attrs) element.setAttribute(key, attrs[key]);
    if (words !== undefined) element.textContent = words;
    svg.appendChild(element);
  };
  const label = (x,y,value,opts={}) => add("text",{x,y,fill:c.ink,...opts},value);
  const rect = (x,y,width,h,fill,rx=0) => add("rect",{x,y,width,height:h,fill,rx});
  const line = (x1,y1,x2,y2,stroke=c.grid,extra={}) => add("line",{x1,y1,x2,y2,stroke,...extra});
  const dot = (cx,cy,r,fill) => add("circle",{cx,cy,r,fill});
  const path = (d, stroke, extra={}) => add("path",{d,stroke,fill:"none","stroke-width":1.8,...extra});
  const pill = (x,y,value) => {
    const width = Math.max(39,value.length * 7.6 + 15);
    const left = Math.max(0,Math.min(680-width,x));
    rect(left,y-12,width,16,c.gold,7);
    label(left+width/2,y,value,{"text-anchor":"middle","font-size":12,"font-weight":700,fill:"#181818"});
  };
  const center = {"text-anchor":"middle"};
  if (kind === "behaviour") {
    label(37,31,"Séquence hypothétique",{"font-weight":700});
    line(53,58,53,252,c.navy,{"stroke-width":1.8});
    rows.forEach(([name, meaning],i) => {
      const y = 76 + i*57;
      dot(53,y,6,i===2?c.gold:c.navy);
      label(78,y-4,name,{"font-weight":700});
      label(78,y+16,meaning,{fill:c.sub});
    });
    pill(459,34,"Date de comptabilisation");
  } else if (kind === "tax") {
    const x = v => 78 + v * 0.9;
    const y = v => 240-v*17;
    [0,5,10].forEach(v => {
      line(78,y(v),625,y(v));
      label(64,y(v)+5,v===0?"0 $":v+" k$",{"text-anchor":"end"});
    });
    rect(78,y(10)-4,547,8,c.pg);
    for (const balance of [0,40,200,400,540,600]) {
      line(x(balance),240,x(balance),246);
      label(x(balance),265,balance===0?"0 $":balance+" k$",center);
    }
    const trace = (index,stroke,extras={}) => {
      const d=rows.map((r,i)=>(i?"L":"M")+x(r[0])+","+y(r[index])).join(" ");
      path(d,stroke,extras);
    };
    trace(1,c.navy);
    trace(2,c.green,{"stroke-dasharray":"5 4"});
    dot(x(40),y(10),4,c.green);
    dot(x(540),y(0),4,c.navy);
    dot(x(580),y(10),5,c.navy);
    label(136,109,"Régime inutilisé : 10 k$ à 40 k$",{fill:c.green});
    label(379,181,"Régime déjà utilisé",{fill:c.navy});
    line(523,176,x(556),y(4),c.navy);
    pill(481,48,"Seuil de 580 k$");
    line(x(580),54,x(580),y(10)-5,c.navy);
    label(87,293,"Valeur admissible du régime à la fin de l’année",{fill:c.sub,"font-size":13});
  } else if (kind === "economy") {
    const [quarters, breadth, ...industries] = rows;
    const x=i=>257+i*65;
    label(24,61,"Branches en hausse",{"font-weight":700});
    quarters.forEach((q,i)=>{label(x(i)+26,35,q,center); label(x(i)+26,61,String(breadth[i]),{...center,"font-weight":700});});
    line(24,73,637,73);
    industries.forEach(([name,vals],j) => {
      const y=89+29*j;
      label(24,y+16,name,{"font-size":15});
      vals.forEach((v,i)=>{
        rect(x(i),y,52,22,v>0?c.pg:c.pr,4);
        label(x(i)+26,y+16,v>0?"+":"−",{...center,fill:v>0?c.green:c.red,"font-weight":700});
      });
    });
    pill(26,302,"1 sur 16 en hausse chaque trimestre");
    label(25,327,"Branches choisies sous le décompte de toutes les branches",{fill:c.sub,"font-size":13});
  } else if (kind === "geo") {
    const x=v=>231+v*11.9;
    const ref=x(20);
    for(const v of [0,10,20,30]) {
      line(x(v),51,x(v),247);
      label(x(v),270,v+" t",center);
    }
    line(ref,50,ref,247,c.navy,{"stroke-dasharray":"5 4"});
    pill(ref-49,34,"Seuil de 20 t");
    rows.forEach(([name,v,display],i)=>{
      const y=77+i*46;
      const fill=v>=20?c.green:c.red;
      label(24,y+5,name);
      line(x(0),y,x(v),y,fill,{"stroke-width":1.8});
      dot(x(v),y,5,fill);
      label(x(v)+10,y+5,display,{fill,"font-weight":700});
    });
  } else if (kind === "market") {
    const y=v=>242-v*0.196;
    const xs=[90,216,337,458,575];
    [0,250,500,750,1000].forEach(v=>{
      line(54,y(v),653,y(v));
      label(46,y(v)+4,String(v),{"text-anchor":"end","font-size":13});
    });
    const limit=486.1;
    rows.forEach(([name,value,top,bottom,colour],i)=>{
      const left=xs[i];
      rect(left,y(top),56,y(bottom)-y(top),c[colour],2);
      if(i<3) line(left+56,y(i===0?top:bottom),xs[i+1],y(i===0?top:bottom),c.ink,{"stroke-dasharray":"3 3"});
      if(i===3) pill(left-2,y(top)-10,value);
      else label(left+28,y(top)-7,value,{...center,"font-weight":700});
      label(left+28,265,name,{...center,"font-size":14});
    });
    line(54,y(limit),653,y(limit),c.navy,{"stroke-width":1.3,"stroke-dasharray":"5 4"});
    label(59,289,"Pointillé : 486,1 M$ de sorties de trésorerie",{fill:c.sub,"font-size":13});
  }
  node.parentNode.appendChild(svg);
})();

</script>
</div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source : BRP, communiqué du 3 décembre et rapport de gestion du T3 de 2027 &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:6px;">Flux disponibles consolidés déclarés et scénario de sensibilité. Le repère comprend les dividendes, les rachats, les intérêts, les remboursements de dettes à long terme et les paiements de contrats de location.</p>
<p>Pour les seules activités poursuivies, BRP a déclaré 621,4 M$ un an plus tôt et 856,8 M$ cette année, en hausse de 235,4 M$. Les activités abandonnées avaient absorbé 55,3 M$. Les ajustements du fonds de roulement et des impôts portent sur les comptes consolidés. Les appliquer au seul chiffre des activités poursuivies mélangerait les périmètres.</p>
<h2>Combien reste-t-il pour les rachats?</h2>
<p>BRP a versé 54,2 M$ de dividendes et consacré 234,0 M$ aux rachats. De son scénario à 551,0 M$, HDQ retranche 125,9 M$ d’intérêts et 40,0 M$ de remboursements de contrats de location, tous deux exclus de la mesure de BRP. Il reste 385,1 M$ avant distributions, puis 96,9 M$ après celles-ci et 64,9 M$ après le remboursement de 32,0 M$ de dette à long terme. Les sorties retenues totalisent 486,1 M$. Si l’on exclut seulement les rachats discrétionnaires, le seuil est de 252,1 M$ et la marge de 298,9 M$.</p>
<p>Les créances ont fourni 162,6 M$ de trésorerie, contre 16,7 M$. Dans son rapport de gestion, BRP explique que le recours accru à l’affacturage contribue pour l’essentiel à la baisse de 172,8 M$ des créances avant l’effet de change depuis la fin de l’exercice. Le mouvement de bilan et le poste du tableau des flux diffèrent. Cette explication révèle un levier d’encaissement, sans en isoler l’apport en trésorerie. Au troisième trimestre, les ventes au détail nord-américaines de véhicules de sports motorisés ont reculé de 4 % et la marge brute est passée de 24,1 % à 19,6 %.</p>
<p>Pour juger de la souplesse des rachats, il faudra voir ce qu’il reste des encaissements de créances et de l’avantage fiscal à la fin du cycle saisonnier. Dans le scénario de HDQ, une détérioration supplémentaire de 64,9 M$ effacerait l’excédent après les sorties retenues. Le dividende, pris séparément des rachats, dispose d’une marge plus grande.</p>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Ce que ressent le client</div>
<p>La hausse des flux disponibles peut rassurer quand les marges et les ventes au détail reculent.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Quoi dire</div>
<div class="script-box">Comparez les flux déclarés aux flux à apports de fonds de roulement et d’impôt constants, puis vérifiez la marge dédiée aux rachats.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Clients concernés</div>
<p>Les investisseurs qui suivent BRP, les entreprises saisonnières et la couverture de leurs distributions.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Points à vérifier</div>
<div class="checklist-item">Rapprochez les chiffres consolidés et des activités poursuivies.</div>
<div class="checklist-item">Refaites le rapprochement des impôts et du fonds de roulement.</div>
<div class="checklist-item">Repérez l’évolution des créances et l’usage de l’affacturage.</div>
<div class="checklist-item">Évaluez les dividendes séparément des rachats.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Courriel de suivi</div>
<div class="email-box" id="respond-email">
<strong>Objet :</strong> Évaluer la marge sur les distributions de BRP<br><br>
Bonjour [Nom du client],<br><br>
Notre scénario ramène les flux disponibles à 551 M$. La marge de 64,9 M$ après les sorties retenues inclut les rachats. Nous pouvons revoir ce qui pourrait subsister à la fin du cycle saisonnier.<br><br>
[Votre nom]<br><br>
<em>Ce message est fourni à titre informatif et ne constitue pas un conseil en placement personnalisé.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copier le courriel</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Profils à cibler</div>
<p>Les investisseurs qui privilégient la génération de trésorerie ou les rendements sous forme de dividendes et de rachats.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Phrase d’ouverture</div>
<div class="script-box">Quels postes de trésorerie de BRP devraient se répéter pour soutenir le rythme des rachats?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Valeur pour le client</div>
<p>Un rapprochement des flux aide à distinguer la marge de financement du dividende de celle des rachats discrétionnaires.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Questions à poser</div>
<div class="checklist-item">Quel apport de fonds de roulement attendez-vous l’an prochain?</div>
<div class="checklist-item">Quel effet l’affacturage peut-il avoir sur les encaissements?</div>
<div class="checklist-item">Évaluez-vous le dividende et les rachats séparément?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Courriel de prise de contact</div>
<div class="email-box" id="prospect-email">
<strong>Objet :</strong> Revoir la trésorerie distribuable de BRP<br><br>
Bonjour [Nom du destinataire],<br><br>
Nous pouvons comparer les flux publiés et un scénario à apports constants, puis vérifier la marge disponible après le dividende et les rachats.<br><br>
[Votre nom]<br><br>
<em>Ce message est fourni à titre informatif et ne constitue pas un conseil en placement personnalisé.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copier le courriel</button>
</div>',
  '[{"value": "856,8 M$", "label": "Flux disponibles déclarés sur neuf mois"}, {"value": "551,0 M$", "label": "Scénario aux apports de l’an dernier"}, {"value": "288,2 M$", "label": "Dividendes et rachats"}, {"value": "64,9 M$", "label": "Marge du scénario après les sorties retenues"}]',
  'market-177.jpg',
  'Des motoneiges dans une salle d’exposition illustrative évoquent les stocks saisonniers des concessionnaires et la trésorerie du fabricant.',
  4,
  '2026-12-04T07:48:02',
  'BRP,flux de trésorerie,affacturage',
  1,
  'BRP, résultats du troisième trimestre de 2027 (3 décembre 2026) : https://www.newswire.ca/news-releases/brp-presents-its-third-quarter-results-for-fiscal-year-2027-824133379.html | BRP, rapport de gestion, annexe 99.2 de la SEC : https://www.sec.gov/Archives/edgar/data/1748797/000119312526485844/d188040dex992.htm | BRP, états financiers intermédiaires, annexe 99.1 de la SEC : https://www.sec.gov/Archives/edgar/data/1748797/000119312526485844/d188040dex991.htm',
  '2026/12/04/brp-free-cash-flow-timing-bridge'
);
