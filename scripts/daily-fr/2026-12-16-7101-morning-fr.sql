-- hdq-cycle: 1
-- kind: article
-- cycle_id: 2026-12-16-7101
-- slot: 0700
-- date: 2026-12-16
-- language: fr
-- articles: 3

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/16/c7101-a1-droits-auto-menace-janvier-echeance-mars',
  'geo',
  'article',
  'Droits américains sur les autos canadiennes : une menace en janvier, une échéance en mars',
  'La hausse évoquée pour janvier changerait le taux. En mars, le renouvellement de l’approbation déterminera si le contenu américain reste exclu du calcul des droits.',
  '<p>Washington menace de hausser les droits sur les autos canadiennes le 1er janvier. Le 1er mars marque une échéance distincte pour les approbations du contenu américain. Pour un véhicule de 40 000 $ US dont 12 000 $ US de contenu américain sont approuvés, l’exclusion réduit la facture de 3 000 $ US au taux actuel de 25 %. L’économie passerait à 6 000 $ US si le taux atteignait 50 % et que les règles de calcul demeuraient les mêmes.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Le premier ministre Mark Carney a déclaré mardi que le Canada refuserait un accord qui viserait uniquement à protéger l’industrie automobile américaine. Selon Reuters, le président Donald Trump a menacé d’imposer des droits de 50 % sur les véhicules et les pièces du Canada à compter du 1er janvier, faute d’accord. Au moment du bouclage de HDQ, le 16 décembre, aucun texte d’application repéré ne précisait les produits visés ni la base de calcul.</p>
<p>Un avis du département du Commerce des États-Unis porte sur la durée des approbations qui permettent d’exclure le contenu américain du calcul des droits actuels. Les approbations en vigueur s’appliquent aux véhicules admissibles importés avant le 1er mars 2027. Pour que les dossiers des modèles importés à compter du 1er mars soient traités à temps, les importateurs doivent soumettre de nouveaux documents au plus tard le 30 décembre. Le département exige aussi une nouvelle décision lorsque des changements dans l’approvisionnement ou la production réduisent le contenu américain visé par une approbation.</p>
<h2>Comment les deux échéances changent la facture</h2>
<p>Selon les directives publiées, les droits prévus à l’article 232 s’élèvent généralement à 25 % de la valeur déclarée d’un véhicule de tourisme visé. Si le véhicule est admissible à l’Accord Canada–États-Unis–Mexique (ACEUM) et que le département du Commerce a approuvé son contenu américain, la douane applique un taux de 0 % à cette part sous le code 9903.94.02 et de 25 % au reste sous le code 9903.94.03. La seule admissibilité à l’ACEUM laisse la totalité de la valeur assujettie aux droits.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">Droits américains sur un véhicule canadien (exemple)</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">6 000 $ US</span>
<span style="font-size:13px;color:#1A3560;">Écart à 50 %</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Bases de calcul supposées inchangées</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function () {
  const _cs = document.currentScript;
  const spec = {"type": "tariff", "rows": [["Taux actuel de 25 %", 7000, 10000], ["Scénario à 50 %", 14000, 20000]], "alt": "À 25 %, les droits passent de 7 000 $ US avec approbation à 10 000 $ US sans approbation. À un taux hypothétique de 50 %, ils passent de 14 000 $ US à 20 000 $ US."};
  const ns = ''http://www.w3.org/2000/svg'';
  const palette = {navy:''#1A3560'', dark:''#4A5568'', grey:''#56585B'', red:''#8A3030'',
    paleRed:''#FCF5F4'', green:''#397955'', white:''#FFFFFF'', grid:''#D0D0D0''};
  const font = ''-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif'';
  function el(tag, attrs, txt) {
    const node = document.createElementNS(ns, tag);
    Object.entries(attrs).forEach(([key, value]) => node.setAttribute(key, value));
    if (txt !== undefined) node.textContent = txt;
    return node;
  }
  const svg = el(''svg'', {role:''img'',''aria-label'':spec.alt,
    ''font-family'':font});
  svg.setAttribute(''viewBox'',''0 0 680 300'');
  svg.setAttribute(''width'',''100%'');
  function add(name, attrs, content) { svg.appendChild(el(name, attrs, content)); }
  function line(x1, y1, x2, y2, stroke, width=1, dash=''none'') {
    add(''line'',{x1,y1,x2,y2,stroke,''stroke-width'':width,''stroke-dasharray'':dash});
  }
  function rect(x,y,width,height,fill,rx=0) { add(''rect'',{x,y,width,height,fill,rx}); }
  function text(x,y,content,options={}) {
    add(''text'',{x,y,fill:options.fill || palette.dark,''font-size'':options.size || 16,
      ''text-anchor'':options.anchor || ''start'',''font-weight'':options.weight || 400},content);
  }
  function dot(cx,cy,fill) { add(''circle'',{cx,cy,r:5.3,fill}); }
  function pill(center,y,content) {
    const width=Math.max(42,content.length*8+14);
    const x=Math.min(666-width,Math.max(14,center-width/2));
    svg.appendChild(el(''rect'',{x,y,width,height:16,fill:''#e8a825'',rx:3}));
    text(x+width/2,y+12,content,{size:13,anchor:''middle'',weight:700});
  }
  rect(0,0,680,300,palette.white);
  const x = value => 209 + value*0.0205;
  [0,5000,10000,15000,20000].forEach(tick => {
    line(x(tick),51,x(tick),231,palette.grid,0.6);
    text(x(tick),254,tick===0?''0'':tick/1000+'' k'',{anchor:''middle'',size:15});
  });
  spec.rows.forEach(([label,approved,full],i) => {
    const y=90+i*102;
    text(12,y+5,label,{size:16,weight:700});
    line(x(approved),y,x(full),y,i===0?palette.navy:palette.red,1.8,i===0?''none'':''5 4'');
    dot(x(approved),y,palette.navy);
    dot(x(full),y,palette.red);
    text(x(approved),y+26,approved/1000+'' k'',{anchor:''middle'',weight:650});
    text(x(full),y+26,full/1000+'' k'',{anchor:''middle'',weight:650});
    if(i===1) pill((x(approved)+x(full))/2,y-27,(full-approved)/1000+'' k d’écart'');
  });
  dot(211,25,palette.navy);
  text(225,30,''Avec approbation'',{size:15});
  dot(410,25,palette.red);
  text(424,30,''Sans approbation'',{size:15});
  text(417,282,''Droits de l’article 232 par véhicule (k$ US)'',{anchor:''middle'',size:15,fill:palette.grey});
  _cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source : Douanes des États-Unis, bulletins 64624801 et 65649652. Calculs de HDQ. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Article 232 seulement. Exemple : valeur déclarée de 40 000 $ US et contenu américain approuvé de 12 000 $ US. Le scénario à 50 % suppose que les bases de calcul actuelles demeurent les mêmes.</p>
<p>Prenons un véhicule de 40 000 $ US dont 12 000 $ US de contenu américain sont approuvés. Au taux de 25 %, l’importateur paie 7 000 $ US sur les 28 000 $ US restants, contre 10 000 $ US sans approbation. Si le taux doublait et que les mêmes bases de calcul s’appliquaient, les droits passeraient à 14 000 $ US et à 20 000 $ US, respectivement. Même si le taux demeure à 25 %, la perte de l’approbation en mars alourdirait la facture de 3 000 $ US dans cet exemple.</p>
<p>Une mesure distincte prise en vertu de l’article 338 ajoute déjà des droits de 50 % à certains produits canadiens. Une proclamation d’octobre autorise le cumul avec les droits de l’article 232 lorsque les deux mesures visent la même importation. HDQ a vérifié la liste douanière du 30 octobre : le code 8703.23.01 du véhicule de l’exemple n’y figure pas. La comparaison porte sur l’article 232 seulement. Pour une importation réelle, surtout s’il s’agit de pièces, il faut vérifier le classement tarifaire et tous les droits en vigueur.</p>
<h2>Sources</h2>
<ul><li><a href="https://www.govinfo.gov/content/pkg/FR-2026-11-27/html/2026-24076.htm" target="_blank" rel="noopener noreferrer">Département du Commerce des États-Unis, Federal Register, 27 nov. 2026</a></li><li><a href="https://content.govdelivery.com/accounts/USDHSCBP/bulletins/3da18a1" target="_blank" rel="noopener noreferrer">Douanes des États-Unis, bulletin 64624801, 2 avr. 2025</a></li><li><a href="https://content.govdelivery.com/accounts/USDHSCBP/bulletins/3e9bbf4" target="_blank" rel="noopener noreferrer">Douanes des États-Unis, bulletin 65649652, 16 juill. 2025</a></li><li><a href="https://content.govdelivery.com/accounts/USDHSCBP/bulletins/430e931" target="_blank" rel="noopener noreferrer">Douanes des États-Unis, bulletin 70314289, 29 oct. 2026</a></li><li><a href="https://content.govdelivery.com/attachments/USDHSCBP/2026/10/29/file_attachments/3836209/Section%20338%20Canada%20Modified%20HTS%20LIST%2010.25.2026.pdf" target="_blank" rel="noopener noreferrer">Douanes des États-Unis, liste de l’article 338 effective le 30 oct. 2026</a></li><li><a href="https://www.reuters.com/world/americas/canadas-carney-says-he-wont-make-bad-deal-with-us-2026-12-15/" target="_blank" rel="noopener noreferrer">Reuters, 15 déc. 2026</a></li><li><a href="https://www.govinfo.gov/content/pkg/FR-2026-10-30/pdf/2026-22292.pdf" target="_blank" rel="noopener noreferrer">États-Unis, proclamation sur l’article 338, 30 oct. 2026</a></li></ul>',
  '<h3>Votre avantage-conseil</h3>
<p>Pour estimer la marge d’un exportateur, comparez les droits par modèle et par date d’entrée. Demandez qui est l’importateur officiel et quelle clause régit la répercussion des droits. Refaites le calcul dès que le texte américain précise le taux ou la base d’imposition.</p>',
  '',
  '[{"value": "3 000 $ US", "label": "Écart à 25 % dans l’exemple"}, {"value": "6 000 $ US", "label": "Écart à 50 % si la base de calcul demeure la même"}, {"value": "30 déc.", "label": "Dépôt des documents pour un traitement à temps"}, {"value": "1er mars", "label": "Nouvelle approbation requise à l’importation"}]',
  'geo-2026121671011.jpg',
  'Photo d’illustration de deux véhicules sur un wagon de transport. Le traitement douanier du contenu américain dépend du modèle importé.',
  3,
  '2026-12-16T06:47:03',
  'Canada,automobile,droits de douane,ACEUM,douanes',
  1,
  'Département du Commerce des États-Unis, Federal Register, 27 nov. 2026 — https://www.govinfo.gov/content/pkg/FR-2026-11-27/html/2026-24076.htm; Douanes des États-Unis, bulletin 64624801, 2 avr. 2025 — https://content.govdelivery.com/accounts/USDHSCBP/bulletins/3da18a1; Douanes des États-Unis, bulletin 65649652, 16 juill. 2025 — https://content.govdelivery.com/accounts/USDHSCBP/bulletins/3e9bbf4; Douanes des États-Unis, bulletin 70314289, 29 oct. 2026 — https://content.govdelivery.com/accounts/USDHSCBP/bulletins/430e931; Douanes des États-Unis, liste de l’article 338 effective le 30 oct. 2026 — https://content.govdelivery.com/attachments/USDHSCBP/2026/10/29/file_attachments/3836209/Section%20338%20Canada%20Modified%20HTS%20LIST%2010.25.2026.pdf; Reuters, 15 déc. 2026 — https://www.reuters.com/world/americas/canadas-carney-says-he-wont-make-bad-deal-with-us-2026-12-15/; États-Unis, proclamation sur l’article 338, 30 oct. 2026 — https://www.govinfo.gov/content/pkg/FR-2026-10-30/pdf/2026-22292.pdf',
  '2026/12/16/c7101-a1-auto-tariffs-january-rate-march-content'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/16/c7101-a2-meta-centres-donnees-garanties-baux',
  'market',
  'article',
  'Les baux de quatre ans de Meta pour ses centres de données sont assortis de garanties allant jusqu’à 41,5 G$ US',
  'Un départ de Meta peut déclencher un paiement lié à la valeur du site. Les modalités de financement déterminent ce qui pourrait revenir aux créanciers.',
  '<p>Les baux initiaux de Meta pour ses centres de données en Louisiane et au Texas durent quatre ans. Meta a déclaré des garanties de valeur résiduelle pouvant atteindre 41,493 G$ US au 30 septembre. Si Meta quitte un site et que les conditions du contrat sont remplies, la valeur de l’immeuble peut déterminer ce que l’entreprise doit verser. Les investisseurs peuvent suivre cette exposition dans les obligations de Meta et les fonds d’infrastructure ou de crédit privé.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Le gouverneur de la Banque du Canada, Tiff Macklem, a déclaré mardi que l’exposition directe des banques canadiennes au financement de l’IA était modeste et en croissance. Il a aussi évoqué les prêts aux fonds et aux autres institutions financières non bancaires qui peuvent financer des projets d’IA. La hausse de 60 % sur trois ans qu’il a citée couvre l’ensemble des prêts à cette catégorie. Son discours ne chiffre pas la part liée à l’IA.</p>
<p>Le rapport trimestriel de Meta montre comment le risque se répartit entre le locataire et les propriétaires d’un centre de données. Meta détient 20 % de chacune de ses coentreprises au Texas et en Louisiane. Selon son rapport, les baux débuteront en 2028 et en 2029, respectivement. Leur durée initiale est de quatre ans. Elle peut atteindre 20 ans si Meta exerce ses options de renouvellement.</p>
<h2>Quand le départ du locataire peut déclencher un paiement</h2>
<p>Si Meta met fin à un bail ou choisit de ne pas le renouveler et que les autres conditions du contrat sont remplies, le paiement maximal au titre de la garantie pour un immeuble correspond à l’écart entre sa juste valeur et le seuil convenu. Avec un seuil hypothétique de 1 G$ US et une juste valeur de 800 M$ US, l’écart serait de 200 M$ US. Au seuil ou au-delà, l’écart serait nul.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">Fonctionnement d’une garantie de valeur résiduelle</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">200 M$ US</span>
<span style="font-size:13px;color:#1A3560;">Écart de juste valeur</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Exemple hypothétique</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function () {
  const _cs = document.currentScript;
  const spec = {"type": "guarantee", "rows": [[600, 400], [800, 200], [1000, 0], [1200, 0]], "alt": "Pour un seuil hypothétique de 1 G$ US, une juste valeur de 800 M$ US donne un écart de 200 M$ US. Au seuil ou au-delà, l’écart est nul."};
  const ns = ''http://www.w3.org/2000/svg'';
  const palette = {navy:''#1A3560'', dark:''#4A5568'', grey:''#56585B'', red:''#8A3030'',
    paleRed:''#FCF5F4'', green:''#397955'', white:''#FFFFFF'', grid:''#D0D0D0''};
  const font = ''-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif'';
  function el(tag, attrs, txt) {
    const node = document.createElementNS(ns, tag);
    Object.entries(attrs).forEach(([key, value]) => node.setAttribute(key, value));
    if (txt !== undefined) node.textContent = txt;
    return node;
  }
  const svg = el(''svg'', {role:''img'',''aria-label'':spec.alt,
    ''font-family'':font});
  svg.setAttribute(''viewBox'',''0 0 680 300'');
  svg.setAttribute(''width'',''100%'');
  function add(name, attrs, content) { svg.appendChild(el(name, attrs, content)); }
  function line(x1, y1, x2, y2, stroke, width=1, dash=''none'') {
    add(''line'',{x1,y1,x2,y2,stroke,''stroke-width'':width,''stroke-dasharray'':dash});
  }
  function rect(x,y,width,height,fill,rx=0) { add(''rect'',{x,y,width,height,fill,rx}); }
  function text(x,y,content,options={}) {
    add(''text'',{x,y,fill:options.fill || palette.dark,''font-size'':options.size || 16,
      ''text-anchor'':options.anchor || ''start'',''font-weight'':options.weight || 400},content);
  }
  function dot(cx,cy,fill) { add(''circle'',{cx,cy,r:5.3,fill}); }
  function pill(center,y,content) {
    const width=Math.max(42,content.length*8+14);
    const x=Math.min(666-width,Math.max(14,center-width/2));
    svg.appendChild(el(''rect'',{x,y,width,height:16,fill:''#e8a825'',rx:3}));
    text(x+width/2,y+12,content,{size:13,anchor:''middle'',weight:700});
  }
  rect(0,0,680,300,palette.white);
  const x=value=>105+(value-600)*0.88;
  const y=value=>224-value*0.43;
  const points=spec.rows.map(([fair,shortfall])=>[x(fair),y(shortfall)]);
  [0,100,200,300,400].forEach(tick=>{
    line(100,y(tick),648,y(tick),palette.grid,tick===0?1:0.6);
    text(87,y(tick)+5,tick,{size:15,anchor:''end''});
  });
  text(100,24,''Paiement possible (M$ US)'',{size:16,weight:700});
  line(x(1000),41,x(1000),225,palette.navy,1,''4 4'');
  const path=points.map(([px,py],i)=>(i===0?''M'':''L'')+px+'' ''+py).join('' '');
  add(''path'',{d:path+'' L ''+x(1200)+'' ''+y(0)+'' L ''+x(600)+'' ''+y(0)+'' Z'',fill:palette.paleRed});
  add(''path'',{d:path,fill:''none'',stroke:palette.red,''stroke-width'':1.8});
  spec.rows.forEach(([fair],i)=>{
    const [px,py]=points[i];
    dot(px,py,i===1?palette.red:palette.navy);
    text(px,251,fair.toLocaleString(''fr-CA''),{size:15,anchor:''middle''});
  });
  pill(points[1][0],points[1][1]-31,''200 M$ US'');
  text(x(1000)+14,72,''Seuil hypothétique'',{size:15,weight:650});
  text(375,280,''Juste valeur de l’immeuble (M$ US)'',{size:15,anchor:''middle'',fill:palette.grey});
  _cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source : Meta Platforms, formulaire 10-Q au 30 septembre 2026, note 5. Calcul de HDQ. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Seuil hypothétique de 1 G$ US pour un immeuble. L’écart donne lieu à un paiement seulement si les conditions du contrat sont remplies.</p>
<p>Au 30 septembre, Meta faisait état d’un plafond de 41,493 G$ US pour les deux garanties et d’engagements locatifs de 18,476 G$ US. Meta jugeait improbable de devoir effectuer un paiement au titre des garanties et n’a donc comptabilisé aucun passif à ce titre. Le montant de 28,091 G$ US à la fin de 2025 visait la Louisiane, avant l’ajout du Texas en juillet 2026. La hausse de 13,402 G$ US du plafond déclaré ne permet donc pas d’établir comment le risque a évolué en Louisiane.</p>
<p>Meta a accordé les garanties aux coentreprises. Pour un détenteur d’obligations de Meta, un paiement serait une sortie de fonds pour l’entreprise. Pour un prêteur du projet, l’effet dépend de l’affectation des sommes versées au titre de la garantie, du rang des créanciers et du loyer que pourrait rapporter un nouveau locataire. Même si la garantie donne lieu à un paiement, ces modalités peuvent laisser une partie de la perte aux investisseurs ou aux créanciers du projet. Les documents publics examinés ne désignent aucune banque ni aucun fonds canadien comme prêteur à l’une ou l’autre des coentreprises.</p>
<h2>Sources</h2>
<ul><li><a href="https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm" target="_blank" rel="noopener noreferrer">Meta Platforms, formulaire 10-Q au 30 sept. 2026</a></li><li><a href="https://www.bankofcanada.ca/2026/12/financial-stability-in-the-age-of-ai/" target="_blank" rel="noopener noreferrer">Banque du Canada, La stabilité financière à l’ère de l’IA, 15 déc. 2026</a></li><li><a href="https://investor.atmeta.com/investor-news/press-release-details/2025/Meta-Announces-Joint-Venture-with-Funds-Managed-by-Blue-Owl-Capital-to-Develop-Hyperion-Data-Center/" target="_blank" rel="noopener noreferrer">Meta Platforms, annonce de la coentreprise Hyperion, 21 oct. 2025</a></li></ul>',
  '<h3>Votre avantage-conseil</h3>
<p>Si un portefeuille détient des obligations de Meta et des parts de fonds d’infrastructure ou de crédit privé, vérifiez si les mêmes projets figurent dans les fonds. Demandez au gestionnaire qui est l’emprunteur, quelles sûretés protègent le prêt et à qui reviendrait un paiement au titre de la garantie.</p>',
  '',
  '[{"value": "41,493 G$ US", "label": "Plafond des garanties des deux coentreprises au 30 sept."}, {"value": "18,476 G$ US", "label": "Engagements locatifs déclarés"}, {"value": "4 ans", "label": "Durée initiale du bail à chaque site"}, {"value": "20 ans", "label": "Durée totale possible avec renouvellements"}]',
  'market-2026121671012.jpg',
  'Photo d’illustration d’appareils de refroidissement à l’extérieur d’un centre de données. Les garanties dont il est question dépendent de la valeur de l’immeuble et des conditions contractuelles.',
  3,
  '2026-12-16T06:45:03',
  'IA,centres de données,Meta,crédit,garanties',
  1,
  'Meta Platforms, formulaire 10-Q au 30 sept. 2026 — https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm; Banque du Canada, La stabilité financière à l’ère de l’IA, 15 déc. 2026 — https://www.bankofcanada.ca/2026/12/financial-stability-in-the-age-of-ai/; Meta Platforms, annonce de la coentreprise Hyperion, 21 oct. 2025 — https://investor.atmeta.com/investor-news/press-release-details/2025/Meta-Announces-Joint-Venture-with-Funds-Managed-by-Blue-Owl-Capital-to-Develop-Hyperion-Data-Center/',
  '2026/12/16/c7101-a2-meta-data-centre-lease-guarantees'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/16/c7101-a3-batteries-credits-production-inutilises',
  'economy',
  'article',
  'Ottawa a utilisé moins de 3 % de son aide à la production de batteries en 2025–2026',
  'L’écart de 2,08 G$ CA mesure les crédits inutilisés pour l’exercice. Les prochains versements dépendent de la production admissible et des demandes trimestrielles des deux usines ontariennes.',
  '<p>En 2025–2026, Innovation, Sciences et Développement économique Canada a dépensé 56,6 M$ CA sur les 2,14 G$ CA disponibles au titre de deux ententes d’aide à la production de batteries, soit 2,65 %. Le directeur parlementaire du budget confirme que les 2,08 G$ CA inutilisés sont déjà pris en compte dans la baisse des investissements en capital. Les prochains versements dépendent de la production admissible et des demandes présentées à Windsor et à St. Thomas.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Le directeur parlementaire du budget (DPB) a indiqué mardi qu’environ 2,1 G$ CA d’aide à la fabrication de batteries étaient restés inutilisés en 2025–2026. Selon Innovation, Sciences et Développement économique Canada, la différence est de 2 079 938 817 $ CA : le ministère a dépensé 56 624 902 $ CA sur les 2 136 563 719 $ CA dont il disposait. Il attribue l’écart à une production de cellules et de modules inférieure aux prévisions, à la suite d’une révision de la demande et d’une réorientation vers le stockage d’énergie.</p>
<p>Le ministère des Finances a déjà compté ce montant dans la baisse de 3,0 G$ CA des investissements en capital entre la prévision du printemps et le budget de 2026. Selon le DPB, les crédits inutilisés sont devenus périmés : Ottawa ne les a ni dépensés pendant l’exercice ni reportés à des exercices ultérieurs. Les ententes peuvent encore donner lieu à des paiements si la production est admissible et que le Parlement autorise les dépenses.</p>
<h2>De la production à la demande de paiement</h2>
<p>Les deux ententes visent la production de NextStar Energy à Windsor et de PowerCo à St. Thomas. Le Parlement accorde les crédits nécessaires chaque année dans le cadre du Budget des dépenses. Les fabricants soumettent des demandes de paiement trimestrielles fondées sur la production et un rapport d’étape annuel.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">Aide fédérale à la production de batteries</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">2,65 %</span>
<span style="font-size:13px;color:#1A3560;">Part des crédits utilisés</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Exercice 2025–2026</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function () {
  const _cs = document.currentScript;
  const spec = {"type": "battery", "authority": 2136563719, "used": 56624902, "alt": "Le programme a utilisé 56,6 M$ CA, soit 2,65 % des 2,137 G$ CA de crédits fédéraux disponibles en 2025–2026."};
  const ns = ''http://www.w3.org/2000/svg'';
  const palette = {navy:''#1A3560'', dark:''#4A5568'', grey:''#56585B'', red:''#8A3030'',
    paleRed:''#FCF5F4'', green:''#397955'', white:''#FFFFFF'', grid:''#D0D0D0''};
  const font = ''-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif'';
  function el(tag, attrs, txt) {
    const node = document.createElementNS(ns, tag);
    Object.entries(attrs).forEach(([key, value]) => node.setAttribute(key, value));
    if (txt !== undefined) node.textContent = txt;
    return node;
  }
  const svg = el(''svg'', {role:''img'',''aria-label'':spec.alt,
    ''font-family'':font});
  svg.setAttribute(''viewBox'',''0 0 680 300'');
  svg.setAttribute(''width'',''100%'');
  function add(name, attrs, content) { svg.appendChild(el(name, attrs, content)); }
  function line(x1, y1, x2, y2, stroke, width=1, dash=''none'') {
    add(''line'',{x1,y1,x2,y2,stroke,''stroke-width'':width,''stroke-dasharray'':dash});
  }
  function rect(x,y,width,height,fill,rx=0) { add(''rect'',{x,y,width,height,fill,rx}); }
  function text(x,y,content,options={}) {
    add(''text'',{x,y,fill:options.fill || palette.dark,''font-size'':options.size || 16,
      ''text-anchor'':options.anchor || ''start'',''font-weight'':options.weight || 400},content);
  }
  function dot(cx,cy,fill) { add(''circle'',{cx,cy,r:5.3,fill}); }
  function pill(center,y,content) {
    const width=Math.max(42,content.length*8+14);
    const x=Math.min(666-width,Math.max(14,center-width/2));
    svg.appendChild(el(''rect'',{x,y,width,height:16,fill:''#e8a825'',rx:3}));
    text(x+width/2,y+12,content,{size:13,anchor:''middle'',weight:700});
  }
  rect(0,0,680,300,palette.white);
  const start=40, span=600, barY=125;
  const usedShare=spec.used/spec.authority;
  const boundary=start+span*usedShare;
  rect(start,barY,span,40,palette.paleRed);
  rect(start,barY,span*usedShare,40,palette.navy);
  line(start,barY+40,start+span,barY+40,palette.red,1.2);
  line(boundary,barY,boundary+37,72,palette.navy,1.2);
  text(boundary+47,57,''56,6 M$ CA utilisés'',{size:18,weight:700});
  pill(boundary+71,73,''2,65 %'');
  text((boundary+start+span)/2,150,''2,080 G$ CA inutilisés'',{anchor:''middle'',size:19,weight:700,fill:palette.red});
  line(start,195,start+span,195,palette.grid);
  line(start,188,start,202,palette.grid);
  line(start+span,188,start+span,202,palette.grid);
  text((start+start+span)/2,221,''Total des crédits : 2,137 G$ CA'',{anchor:''middle'',size:17,weight:700});
  text((start+start+span)/2,265,''Exercice fédéral 2025–2026'',{anchor:''middle'',size:15,fill:palette.grey});
  _cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source : ISDE, Tableaux de renseignements supplémentaires de 2025–2026. Calculs de HDQ. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Crédits fédéraux disponibles et utilisés pour les deux ententes d’aide à la production.</p>
<p>Les deux usines en étaient à des stades différents. NextStar a annoncé la production de sa millionième cellule en février 2026, après le démarrage de la production commerciale de cellules en novembre 2025. Selon le ministère, l’usine de PowerCo à St. Thomas était encore en construction pendant la période visée. Le tableau des dépenses regroupe les deux ententes. Il ne précise ni le taux applicable à chaque produit, ni les modalités d’admissibilité des cellules de stockage, ni les renseignements nécessaires pour convertir un volume déclaré en subvention. Les aides à la construction ou à l’investissement obéissent à des modalités distinctes.</p>
<h2>Sources</h2>
<ul><li><a href="https://ised-isde.canada.ca/site/planning-performance-reporting/en/planning-and-performance-reporting/departmental-results-reports/2025-26-departmental-results-report/2025-26-supplementary-information-tables" target="_blank" rel="noopener noreferrer">ISDE, tableaux de renseignements supplémentaires de 2025–2026</a></li><li><a href="https://www.pbo-dpb.ca/en/publications/NT-2627-019-S--why-direct-program-expenses-2025-26-were-lower-in-budget-2026-than-projected--pourquoi-charges-programmes-directes-2025-2026-etaient-inferieures-previsions-dans-budget-2026" target="_blank" rel="noopener noreferrer">Directeur parlementaire du budget, 15 déc. 2026</a></li><li><a href="https://www.budget.canada.ca/2026/report-rapport/anx1-en.html" target="_blank" rel="noopener noreferrer">Ministère des Finances du Canada, Budget 2026, annexe 1, 5 nov. 2026</a></li><li><a href="https://nextstar-energy.com/nextstar-energy-celebrates-one-millionth-battery-cell-made/" target="_blank" rel="noopener noreferrer">NextStar Energy, annonce de la millionième cellule, 12 févr. 2026</a></li></ul>',
  '<h3>Votre avantage-conseil</h3>
<p>Pour évaluer les flux de trésorerie d’un fournisseur ou d’un émetteur lié à l’une des usines, surveillez les nouveaux crédits inscrits au Budget des dépenses, les jalons de production admissible et les demandes de paiement rendues publiques.</p>',
  '',
  '[{"value": "2,137 G$ CA", "label": "Crédits disponibles en 2025–2026"}, {"value": "56,625 M$ CA", "label": "Crédits utilisés en 2025–2026"}, {"value": "2,080 G$ CA", "label": "Crédits inutilisés pendant l’exercice"}, {"value": "2,65 %", "label": "Part des crédits utilisés"}]',
  'economy-2026121671013.jpg',
  'Photo d’illustration de cellules de batterie prismatiques sur un poste d’inspection, du type de produit pouvant faire l’objet d’une demande liée à la production.',
  3,
  '2026-12-16T06:43:03',
  'Canada,batteries,dépenses fédérales,NextStar,PowerCo',
  1,
  'ISDE, tableaux de renseignements supplémentaires de 2025–2026 — https://ised-isde.canada.ca/site/planning-performance-reporting/en/planning-and-performance-reporting/departmental-results-reports/2025-26-departmental-results-report/2025-26-supplementary-information-tables; Directeur parlementaire du budget, 15 déc. 2026 — https://www.pbo-dpb.ca/en/publications/NT-2627-019-S--why-direct-program-expenses-2025-26-were-lower-in-budget-2026-than-projected--pourquoi-charges-programmes-directes-2025-2026-etaient-inferieures-previsions-dans-budget-2026; Ministère des Finances du Canada, Budget 2026, annexe 1, 5 nov. 2026 — https://www.budget.canada.ca/2026/report-rapport/anx1-en.html; NextStar Energy, annonce de la millionième cellule, 12 févr. 2026 — https://nextstar-energy.com/nextstar-energy-celebrates-one-millionth-battery-cell-made/',
  '2026/12/16/c7101-a3-battery-production-support-funding-lapse'
);

