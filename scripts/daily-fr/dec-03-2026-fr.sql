INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/03/fraude-placement-deuxieme-virement',
  'behaviour',
  'article',
  'La banque a donné l’alerte à 1 300 $. La fraude a coûté 52 600 $.',
  'Un dossier de l’ombudsman montre qu’une première mise en garde peut précéder le paiement sans empêcher le suivant. Pour le conseiller dont le client investit ailleurs, la question est de savoir qui peut intervenir pendant qu’une instruction est encore en attente.',
  '<ul>
<li><strong>La banque a prévenu la cliente avant le virement initial de 1 300 $.</strong><span> La cliente a demandé à la banque de procéder, puis a autorisé 30 000 $ de plus après une seconde mise en garde.</span></li>
<li><strong>La plus grande partie de la perte est survenue par la suite.</strong><span> Selon le calcul de HDQ, 51 300 $, ou près de 98 % des 52 600 $, ont suivi la première série de virements.</span></li>
<li><strong>La banque a vu les virements aux courtiers en cryptomonnaies.</strong><span> La sollicitation et les transferts de bitcoins ont eu lieu plus loin dans la chaîne.</span></li>
<li><strong>Les données de la CVMO décrivent deux mesures distinctes.</strong><span> Chez les investisseurs établis et confiants, 21 % ont un profil hybride et 9 % ont déclaré une perte liée à une fraude ou à une escroquerie. Le croisement n’est pas publié.</span></li>
<li><strong>Le rôle du conseiller dépend de l’institution qui traite le paiement.</strong><span> Le Règlement 31-103 distingue le recours à une personne de confiance des procédures de blocage temporaire.</span></li>
</ul>',
  '<p>La banque soupçonnait déjà une fraude avant de virer 1 300 $ de la marge de crédit d’une aînée. Celle-ci a dit connaître le gestionnaire de compte et a demandé à la banque de procéder. Environ quatre semaines plus tard, elle a retiré 30 000 $ malgré une deuxième mise en garde. Lorsqu’elle a tenté de retirer les profits que lui annonçaient les deux sociétés, elle avait déjà envoyé 52 600 $. Selon l’Ombudsman des services bancaires et d’investissement, elle a tout perdu.</p>
<p>D’après la reconstitution de HDQ, près de 98 % des pertes sont survenues après la première série de virements. Même lorsque le client transige ailleurs, une révision de dossier permet de préciser comment joindre l’institution qui traite une instruction en attente et quels renseignements lui transmettre. Une mise en garde et une intervention sur un paiement sont deux événements distincts.</p>
<h2>Suivre l’argent dès le premier paiement</h2>
<p>La première série de virements a été envoyée à des courtiers en cryptomonnaies. La cliente a acheté des bitcoins et les a transmis aux prétendues sociétés de placement, qui lui ont ensuite montré des gains apparents et l’ont incitée à investir davantage. La banque voyait les demandes de tirage sur la marge personnelle et pouvait poser des questions sur le destinataire. Le dossier public ne permet pas d’établir ce qu’elle savait des transferts ultérieurs de bitcoins ou des gains simulés quand elle a traité les paiements.</p>
<p>Un autre dossier de l’ombudsman met en évidence le même décalage, sans mise en garde bancaire consignée. Un nouvel investisseur a viré 7 000 $ sur deux semaines à un courtier en cryptomonnaies légitime, puis transféré les bitcoins à une personne qui se faisait passer pour une courtière. L’identité du premier destinataire n’établissait rien sur la destination finale. L’investisseur a découvert la fraude quand le retrait promis ne s’est pas matérialisé. Ces cas illustrent des séquences de paiement. Ils ne mesurent ni leur fréquence ni la participation d’un conseiller externe.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;background-color:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:12px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">APRÈS LA PREMIÈRE MISE EN GARDE</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">52 600 $</span>
<span style="font-size:13px;color:#56585B;">Sorties cumulées</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Reconstitution du dossier de l’OSBI</span>
</div>
<div style="padding:4px 9px 2px;">
<script>
(function () {
  const script = document.currentScript;
  const ns = "http://www.w3.org/2000/svg";
  const ink = "#4A5568", secondary = "#56585B", grid = "#D0D0D0";
  const navy = "#1A3560", red = "#8A3030", green = "#397955", gold = "#e8a825";
  const paleRed = "#FCF5F4", paleGreen = "#F0F6F0";
  const cfg = {"type": "steps", "values": [1300, 31300, 52600], "events": ["Premiers virements", "Environ 4 sem. plus tard", "Après six mois"], "alt": "Les virements cumulés atteignent 1 300 $ au départ, 31 300 $ en comptant le deuxième montant documenté et 52 600 $ après six mois."};
  function element(tag, attrs, content) {
    const node = document.createElementNS(ns, tag);
    for (const key in attrs) node.setAttribute(key, attrs[key]);
    if (content !== undefined) node.textContent = content;
    return node;
  }
  const svg = element("svg", {
    viewBox: "0 0 680 340", width: "100%", role: "img",
    "aria-label": cfg.alt, "font-family": "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif"
  });
  function add(tag, attrs, content) { svg.appendChild(element(tag, attrs, content)); }
  function label(x, y, text, options = {}) {
    add("text", {x, y, fill: options.fill || ink, "font-size": options.size || 14,
      "font-weight": options.weight || 400, "text-anchor": options.anchor || "start"}, text);
  }
  function line(x1,y1,x2,y2,stroke=grid,width=0.75,dash="") {
    add("line", {x1,y1,x2,y2,stroke,"stroke-width":width,"stroke-dasharray":dash});
  }
  function rect(x,y,width,height,fill,rx=0) { add("rect",{x,y,width,height,fill,rx}); }
  function dot(cx,cy,r,fill) { add("circle",{cx,cy,r,fill,stroke:"#FFFFFF","stroke-width":1.4}); }
  function pill(x,y,text) {
    const w=Math.ceil(text.length*7.4)+16;
    const left=Math.max(6,Math.min(668-w,x-w/2));
    rect(left,y,w,16,gold,7);
    label(left+w/2,y+11.9,text,{fill:"#231B06",size:12,weight:750,anchor:"middle"});
  }
  const rounded = n => Math.round(n);
  rect(0,0,680,340,"#FFFFFF");
  add("title",{},cfg.alt);

  if (cfg.type === "steps") {
    const Y = n => 252 - n / 56000 * 199;
    const xs = [115,322,565];
    [0,10000,20000,30000,40000,50000].forEach(n=>{
      line(63,Y(n),626,Y(n));
      label(54,Y(n)+4,n===0?"0 $":n/1000+" k$",{anchor:"end",size:13});
    });
    const points=cfg.values.map(Y);
    const d="M 73 "+Y(0)+" H "+xs[0]+" V "+points[0]+" H "+xs[1]+" V "+points[1]+" H "+xs[2]+" V "+points[2]+" H 625";
    add("path",{d,stroke:red,"stroke-width":1.8,fill:"none"});
    xs.forEach((x,i)=>{
      dot(x,points[i],4.2,red);
      label(x,275,cfg.events[i],{anchor:"middle",weight:650});
    });
    label(xs[0]+12,points[0]-12,"1 300 $",{fill:red,weight:650});
    label(xs[1]+12,points[1]-11,"31 300 $",{fill:red,weight:650});
    pill(xs[2],points[2]-25,"52 600 $");
    label(63,306,"Sorties cumulées déclarées · ordre des événements",{size:12,fill:secondary});
  }





  label(658,328,"hdq.ca",{anchor:"end",size:11,fill:secondary,weight:600});
  script.parentNode.appendChild(svg);
})();

</script>
</div>
<div style="border-top:1px solid #ECECEC;padding:6px 14px;font-size:10px;color:#56585B;">Ombudsman des services bancaires et d’investissement, 12 janvier 2022.</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;">Trois étapes documentées. Le niveau intermédiaire additionne les deux montants divulgués. L’axe horizontal indique l’ordre des événements. Le dernier point représente le total des virements.</p>
<h2>Demander à quel stade en est le prochain virement</h2>
<p>Les données présentées en novembre au forum de la Commission des valeurs mobilières de l’Ontario justifient d’aborder les placements externes même avec des clients chevronnés. Dans son segment d’investisseurs établis et confiants, 21 % avaient un profil hybride et 9 % ont déclaré avoir subi une perte liée à une fraude ou à une escroquerie en matière de placement. La diapositive ne donne ni le taux de perte propre aux investisseurs hybrides ni le point de départ de la fraude.</p>
<p>En présence d’un doute, trois faits changent la conversation. Quelle institution détient l’argent? A-t-elle accepté ou exécuté l’instruction? Qui contrôle le prochain paiement ou le transfert subséquent? Un retrait en attente chez le courtier du conseiller peut justifier un signalement interne immédiat. Si une banque s’apprête à payer un courtier en cryptomonnaies, un appel rapide au service antifraude de la banque, à un numéro vérifié indépendamment, alerte l’institution qui voit le paiement. Ses options dépendent du mode de paiement, du délai et de ses procédures.</p>
<h2>Une autre occasion d’intervenir au moment du retrait</h2>
<p>Il faut aussi vérifier la situation lorsqu’une plateforme exige un nouveau paiement pour libérer des fonds que le client croit déjà détenir. L’OCRI décrit des fraudes de récupération où de faux représentants d’autorités ou de sociétés de recouvrement réclament de l’argent à l’avance. Demandez séparément si un retrait est en attente et si un nouveau paiement est en attente. Cette distinction permet de repérer l’instruction que la banque ou le fournisseur de paiements peut voir. Conservez la demande, les coordonnées du destinataire et les reçus antérieurs pour le signalement à l’institution et aux autorités.</p>
<h2>Où commence le pouvoir de la personne inscrite</h2>
<p>L’article 13.19 du Règlement 31-103 prévoit les conditions d’un blocage temporaire lorsqu’il y a des motifs de soupçonner l’exploitation financière d’un client vulnérable ou une incapacité à prendre des décisions financières. Un blocage applicable entraîne des obligations de documentation, d’avis et de réexamen. Le soupçon d’arnaque ne suffit pas à établir la vulnérabilité ou l’incapacité. Selon l’article 13.2.01, la société fait des efforts raisonnables pour obtenir les coordonnées d’une personne de confiance et le consentement écrit du client admissible aux fins prévues. Cette personne peut aider à éclaircir la situation, sans pouvoir autoriser ou bloquer une opération.</p>
<p>Dans le dossier de l’aînée, la nouvelle demande, accompagnée de gains apparents, est arrivée environ quatre semaines après la première. Un client qui appelle pendant que cette instruction est en attente peut encore préciser le compte qui la finance, le destinataire et la destination subséquente. Le courtier et la banque peuvent alors examiner chacun l’instruction qu’ils voient.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www.obsi.ca/en/news/posts/senior-is-targeted-by-fraudulent-investment-firms/" target="_blank" rel="noopener noreferrer">OSBI, dossier d’une aînée ciblée par des sociétés frauduleuses, 12 janvier 2022</a></li>
<li><a href="https://www.obsi.ca/en/news/posts/new-investor-is-targeted-on-social-media/" target="_blank" rel="noopener noreferrer">OSBI, dossier d’un nouvel investisseur ciblé sur les réseaux sociaux, 12 janvier 2022</a></li>
<li><a href="https://www.capitalmarketstribunal.ca/sites/default/files/2026-11/policy-forum_20261103_risk-exposures-outcomes-segmentation.pdf#page=6" target="_blank" rel="noopener noreferrer">CVMO, présentation sur les risques et la segmentation, novembre 2026, diapositive 6</a></li>
<li><a href="https://fcnb.ca/sites/default/files/2026-01/31-103-CONS-NI-2026-01-01_0.pdf" target="_blank" rel="noopener noreferrer">Règlement 31-103, consolidation du 1er janvier 2026</a></li>
<li><a href="https://www.ciro.ca/office-investor/avoiding-fraud-and-protecting-your-investments/recovery-scams" target="_blank" rel="noopener noreferrer">Organisme canadien de réglementation des investissements, fraudes de récupération</a></li>
</ul>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Ce que le client peut ressentir</div>
<p>Le client peut se sentir plus à l’aise de parler d’un nouveau paiement que d’admettre une première erreur. Des gains apparents ou la crainte de perdre l’accès à ses fonds peuvent le presser d’agir.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Quoi dire</div>
<div class="script-box">Y a-t-il un paiement qui doit partir aujourd’hui? Quelle institution traite l’instruction, et qui recevra ensuite les fonds? Joignons cette institution à un numéro que vous connaissez déjà.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Clients concernés</div>
<p><strong>Priorité élevée.</strong> Clients qui utilisent d’autres courtiers, services de paiement ou plateformes.</p><p><strong>Urgence.</strong> Paiement à un nouveau destinataire, demandes répétées ou paiement exigé pour obtenir un retrait.</p><p><strong>Conformité.</strong> Soupçon d’exploitation ou d’incapacité à propos d’une opération à la société.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Liste de vérification</div>
<div class="checklist-item">Identifiez le compte de départ, le destinataire, la destination subséquente et l’état de l’instruction.</div><div class="checklist-item">Vérifiez les coordonnées du service antifraude et suivez la procédure d’escalade.</div><div class="checklist-item">Consignez les faits, l’heure et le consentement avant tout partage d’information.</div><div class="checklist-item">Vérifiez périodiquement les coordonnées et le consentement relatifs à la personne de confiance.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Courriel de suivi</div>
<div class="email-box" id="respond-email">
<strong>Objet</strong> — Vérifier un paiement de placement<br><br>
Bonjour [Nom du client],<br><br>
Si un paiement est en attente dans une autre institution, appelez son service antifraude au numéro vérifié et décrivez ce que le destinataire vous demande. Conservez les messages originaux et appelez-moi au numéro habituel du bureau.<br><br>
[Votre nom]<br><br>
<em>Cette communication est fournie à des fins éducatives et ne constitue pas un conseil de placement personnalisé.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copier le courriel</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Profils de clients à cibler</div>
<p><strong>Investisseurs hybrides.</strong> Clients qui utilisent à la fois des comptes gérés et des comptes autogérés.</p><p><strong>Familles.</strong> Personnes qui souhaitent préciser le rôle d’une personne de confiance.</p><p><strong>Clients utilisant plusieurs circuits de paiement.</strong> Épargnants qui séparent leurs comptes bancaires et leurs comptes de placement.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Question d’ouverture</div>
<div class="script-box">Si un paiement douteux devait partir aujourd’hui, quelle institution pourrait le voir et comment la joindriez-vous?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Proposition de valeur</div>
<p>Un bref examen permet d’identifier les circuits de paiement, les consentements et les coordonnées à utiliser tant que l’instruction est en attente.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Questions à poser</div>
<div class="checklist-item">D’où proviennent les fonds envoyés à un nouveau fournisseur?</div><div class="checklist-item">Qui pourrait vérifier le destinataire indépendamment?</div><div class="checklist-item">Comment joindriez-vous les services antifraude concernés?</div><div class="checklist-item">Quand avez-vous vérifié les coordonnées de votre personne de confiance?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Courriel de prospection</div>
<div class="email-box" id="prospect-email">
<strong>Objet</strong> — Qui voit un paiement de placement en attente?<br><br>
Bonjour [Nom du prospect],<br><br>
Un dossier de l’ombudsman illustre la différence entre le premier destinataire et la destination finale. Je peux vous transmettre une liste de vérification pour repérer qui peut agir pendant qu’un paiement est en attente.<br><br>
[Votre nom]<br><br>
<em>Cette communication est fournie à des fins éducatives et ne constitue pas un conseil de placement personnalisé.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copier le courriel</button>
</div>',
  '[{"value": "1 300 $", "label": "Première série de virements"}, {"value": "30 000 $", "label": "Retrait subséquent"}, {"value": "52 600 $", "label": "Perte totale dans le dossier"}, {"value": "97,5 %", "label": "Part de la perte après les premiers virements"}]',
  'behaviour-176.jpg',
  'Photo d’illustration d’une personne qui prend le temps de vérifier une demande de placement par téléphone. La prochaine demande de paiement peut offrir une nouvelle occasion d’intervenir.',
  4,
  '2026-12-03T09:50:28',
  'entity:osc,entity:obsi,theme:investment-fraud,theme:trusted-contact',
  1,
  'OSBI, dossier d’une aînée ciblée par des sociétés frauduleuses, 12 janvier 2022 https://www.obsi.ca/en/news/posts/senior-is-targeted-by-fraudulent-investment-firms/; OSBI, dossier d’un nouvel investisseur ciblé sur les réseaux sociaux, 12 janvier 2022 https://www.obsi.ca/en/news/posts/new-investor-is-targeted-on-social-media/; CVMO, présentation sur les risques et la segmentation, novembre 2026, diapositive 6 https://www.capitalmarketstribunal.ca/sites/default/files/2026-11/policy-forum_20261103_risk-exposures-outcomes-segmentation.pdf#page=6; Règlement 31-103, consolidation du 1er janvier 2026 https://fcnb.ca/sites/default/files/2026-01/31-103-CONS-NI-2026-01-01_0.pdf; Organisme canadien de réglementation des investissements, fraudes de récupération https://www.ciro.ca/office-investor/avoiding-fraud-and-protecting-your-investments/recovery-scams',
  '2026/12/03/investment-fraud-second-transfer'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/03/vente-entreprise-janvier-actions-remplacement',
  'tax',
  'article',
  'Vendre en janvier pourrait donner des années de plus pour réinvestir. Il faut quand même prévoir l’impôt.',
  'Le roulement proposé prolongerait le délai de remplacement pour certaines ventes. Une vente de 1 million de dollars montre pourquoi les sommes avancées dans le cadre d’une convention d’investissement et les liquidités réservées à l’impôt doivent faire l’objet de budgets distincts.',
  '<ul>
<li><strong>Le délai actuel se termine à la fin de l’année civile suivante.</strong><span> Pour une vente admissible en décembre 2026, il prend généralement fin le 31 décembre 2027.</span></li>
<li><strong>Finances Canada propose une entrée en vigueur le 1er janvier 2027.</strong><span> Le délai ordinaire proposé pour une vente admissible en janvier 2027 irait jusqu’au 31 décembre 2030.</span></li>
<li><strong>Une convention d’investissement financée aurait son propre délai.</strong><span> Une avance consentie à temps sous une convention admissible pourrait donner jusqu’à la fin de 2032, sous réserve de l’émission d’actions admissibles.</span></li>
<li><strong>Une émission partielle peut laisser un gain imposable important.</strong><span> Dans le scénario HDQ, 300 000 $ de coût admissible sur 1 million de dollars de produit laisse 420 000 $ de gain à reconnaître si la formule actuelle est maintenue.</span></li>
<li><strong>Le projet de loi C-43 ne comprend pas le roulement bonifié.</strong><span> Le plan de trésorerie doit chiffrer un scénario selon le droit en vigueur et un autre selon la proposition, intérêts possibles compris.</span></li>
</ul>',
  '<p>Une personne qui peut conclure une vente admissible en janvier pourrait gagner plusieurs années pour acquérir des actions de remplacement. D’après le budget fédéral de 2026, le délai ordinaire d’une disposition admissible en janvier 2027 irait jusqu’à la fin de 2030, contre la fin de 2027 pour une disposition en décembre 2026 selon la loi en vigueur. Une convention admissible prévoyant une avance en échange d’actions à émettre pourrait prolonger le délai jusqu’à la fin de 2032. Cette latitude compte lorsqu’une jeune société ne peut pas émettre ses actions dans le délai actuel.</p>
<p>Le fondateur doit pouvoir payer l’impôt si la société émet moins d’actions que prévu. Le budget prévoit des intérêts sur l’impôt lié à la part du produit qui ne sera finalement pas réinvestie. Entre-temps, l’avance peut immobiliser une partie du capital. Le projet de loi C-43, déposé le 26 novembre, met en œuvre d’autres mesures budgétaires et omet ce roulement. Il faut donc commencer par comparer décembre et janvier selon les règles en vigueur.</p>
<h2>Le calcul repose sur le produit de disposition</h2>
<p>L’article 44.1 établit le report au prorata du coût des actions de remplacement admissibles par rapport au produit de disposition, jusqu’à concurrence de 100 %. Avec un produit de 1 million de dollars et un gain de 600 000 $, l’achat à temps de 600 000 $ d’actions admissibles permettrait de reporter 360 000 $ de gain. Les 240 000 $ restants seraient reconnus avant application du taux d’inclusion. Réinvestir une somme égale au gain ne permet donc de reporter que 60 % de celui-ci dans cet exemple. La formule légale réduit le prix de base rajusté des actions de remplacement du montant reporté.</p>
<p>Supposons un achat direct d’actions admissibles émises en juin 2028. Une vente en décembre 2026 ne respecte pas l’échéance du 31 décembre 2027. Une vente en janvier 2027 peut respecter celle du 31 décembre 2028 selon le droit actuel. Le changement d’année a donc déjà une incidence pour cet investisseur. La proposition devient déterminante si l’émission directe est repoussée en 2029 ou en 2030, ou si une convention admissible donne lieu à une émission plus tardive dans son délai distinct.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;background-color:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:12px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">IMPÔT SELON LES ACTIONS ÉMISES</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">90 000 $</span>
<span style="font-size:13px;color:#56585B;">Écart entre émission complète et nulle</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Illustration avant intérêts</span>
</div>
<div style="padding:4px 9px 2px;">
<script>
(function () {
  const script = document.currentScript;
  const ns = "http://www.w3.org/2000/svg";
  const ink = "#4A5568", secondary = "#56585B", grid = "#D0D0D0";
  const navy = "#1A3560", red = "#8A3030", green = "#397955", gold = "#e8a825";
  const paleRed = "#FCF5F4", paleGreen = "#F0F6F0";
  const cfg = {"type": "dots", "values": [["Émission complète", 60000], ["Émission de moitié", 105000], ["Aucune émission", 150000]], "alt": "L’impôt illustratif avant intérêts est de 60 000 $ si l’avance de 600 000 $ donne lieu à une émission entièrement admissible, de 105 000 $ si la moitié est admissible et de 150 000 $ si aucune action n’est émise."};
  function element(tag, attrs, content) {
    const node = document.createElementNS(ns, tag);
    for (const key in attrs) node.setAttribute(key, attrs[key]);
    if (content !== undefined) node.textContent = content;
    return node;
  }
  const svg = element("svg", {
    viewBox: "0 0 680 340", width: "100%", role: "img",
    "aria-label": cfg.alt, "font-family": "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif"
  });
  function add(tag, attrs, content) { svg.appendChild(element(tag, attrs, content)); }
  function label(x, y, text, options = {}) {
    add("text", {x, y, fill: options.fill || ink, "font-size": options.size || 14,
      "font-weight": options.weight || 400, "text-anchor": options.anchor || "start"}, text);
  }
  function line(x1,y1,x2,y2,stroke=grid,width=0.75,dash="") {
    add("line", {x1,y1,x2,y2,stroke,"stroke-width":width,"stroke-dasharray":dash});
  }
  function rect(x,y,width,height,fill,rx=0) { add("rect",{x,y,width,height,fill,rx}); }
  function dot(cx,cy,r,fill) { add("circle",{cx,cy,r,fill,stroke:"#FFFFFF","stroke-width":1.4}); }
  function pill(x,y,text) {
    const w=Math.ceil(text.length*7.4)+16;
    const left=Math.max(6,Math.min(668-w,x-w/2));
    rect(left,y,w,16,gold,7);
    label(left+w/2,y+11.9,text,{fill:"#231B06",size:12,weight:750,anchor:"middle"});
  }
  const rounded = n => Math.round(n);
  rect(0,0,680,340,"#FFFFFF");
  add("title",{},cfg.alt);


  if (cfg.type === "dots") {
    const X=n=>173+n/160000*451;
    rect(X(60000),53,X(150000)-X(60000),199,paleRed);
    [0,50000,100000,150000].forEach(n=>{
      line(X(n),53,X(n),253);
      label(X(n),279,n===0?"0 $":n/1000+" k$",{anchor:"middle",size:13});
    });
    cfg.values.forEach((entry,i)=>{
      const y=88+i*65;
      const [name,n] = entry;
      label(15,y+5,name,{weight:650});
      line(X(0),y,X(n),y,i===0?navy:red,1.8);
      dot(X(n),y,6,i===0?navy:red);
      if(i===cfg.values.length-1) pill(X(n)-35,y-23,n/1000+" k$");
      else label(X(n)+13,y+5,n/1000+" k$",{fill:i===0?navy:red,weight:650});
    });
    label(15,308,"Émission d’actions aux termes d’une avance de 600 000 $",{size:12,fill:secondary});
  }




  label(658,328,"hdq.ca",{anchor:"end",size:11,fill:secondary,weight:600});
  script.parentNode.appendChild(svg);
})();

</script>
</div>
<div style="border-top:1px solid #ECECEC;padding:6px 14px;font-size:10px;color:#56585B;">Budget de 2026 et article 44.1 de la Loi de l’impôt sur le revenu. Scénario HDQ.</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;">Produit de 1 million de dollars, gain de 600 000 $, avance de 600 000 $, report proportionnel et coût fiscal illustratif de 25 % par dollar de gain reconnu. Intérêts et exonérations exclus.</p>
<h2>Distinguer les sommes engagées des actions admissibles</h2>
<p>Reprenons la même vente en janvier 2027 et supposons une avance admissible de 600 000 $ versée d’ici la fin de 2030. Si la proposition est adoptée telle que décrite, le délai supplémentaire donne deux années de plus pour émettre les actions admissibles. En appliquant la formule proportionnelle actuelle au scénario, l’émission de 600 000 $ d’actions admissibles laisse 240 000 $ de gain à reconnaître. Une émission admissible de 300 000 $ donne 420 000 $. Sans émission, la totalité du gain de 600 000 $ demeure à reconnaître. Le scénario intermédiaire suppose que 300 000 $ seront reconnus comme coût admissible selon les règles définitives.</p>
<p>À un coût fiscal illustratif de 25 cents par dollar de gain reconnu, l’impôt avant intérêts est de 60 000 $, 105 000 $ ou 150 000 $. Le calcul exclut les exonérations, les autres revenus, les frais et le calendrier des versements personnels. Il suppose que l’avance de 600 000 $ demeure immobilisée. Un remboursement ou le redéploiement de ces fonds modifierait le calcul. Finances Canada prévoit des intérêts à compter de la date d’exigibilité du solde de l’année de disposition, jusqu’au dernier jour de l’année d’imposition où le gain est imposé. Le montant à réserver dépend du texte de loi, du calendrier et du dossier du contribuable.</p>
<p>Dans le scénario sans émission, une avance de 600 000 $ et une réserve de liquidités de 150 000 $ pour l’impôt ne laissent que 250 000 $ de libres sur le million initial, avant intérêts, frais et autres besoins. Un budget fondé sur une émission complète afficherait 340 000 $ de liquidités libres, soit 90 000 $ de trop dans le scénario défavorable. La provision fiscale proposée par Finances Canada reporterait la reconnaissance du gain. Les liquidités mises de côté servent à payer l’impôt.</p>
<h2>Quand janvier change peu de choses</h2>
<p>Si les actions admissibles peuvent être acquises avant la fin de 2027 et que les deux ventes sont admissibles, le calendrier ne donne aucun report additionnel dans l’exemple. Si la vente est déjà fixée, il reste à déterminer combien de liquidités conserver. L’article 44.1 comprend notamment une condition de détention de 185 jours et des règles relatives à l’entreprise exploitée activement. Le plafond de 100 millions de dollars de valeur comptable lors de l’émission n’est qu’un des critères. Finances Canada propose de modifier certaines conditions relatives à l’exploitation active. Le fiscaliste doit vérifier les faits et la date réelle de disposition.</p>
<p>Lorsque l’avantage de calendrier subsiste, il reste deux décisions à prendre. La première porte sur la date réelle de clôture. La seconde détermine combien de capital peut être engagé avant que l’émission soit certaine. Les traiter séparément permet de négocier une clôture ou une émission sans compter les mêmes dollars à la fois comme capital de risque et comme réserve pour l’impôt.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://laws-lois.justice.gc.ca/eng/acts/I-3.3/section-44.1.html" target="_blank" rel="noopener noreferrer">Loi de l’impôt sur le revenu, article 44.1, consolidation au 12 novembre 2026</a></li>
<li><a href="https://budget.canada.ca/2026/report-rapport/tm-mf-en.html" target="_blank" rel="noopener noreferrer">Finances Canada, budget de 2026, mesures fiscales, 5 novembre</a></li>
<li><a href="https://budget.canada.ca/2026/report-rapport/nwmm-amvm-1-en.html" target="_blank" rel="noopener noreferrer">Finances Canada, budget de 2026, avis de motion de voies et moyens, 5 novembre</a></li>
<li><a href="https://www.ey.com/en_ca/technical/tax/tax-alerts/2026/tax-alert-2026-no-50" target="_blank" rel="noopener noreferrer">EY Canada, bulletin fiscal 2026 no 50, 27 novembre</a></li>
</ul>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Ce que le client peut ressentir</div>
<p>Un fondateur peut déjà avoir compté le placement comme un roulement et affecté le reste du produit à d’autres projets. Le calendrier d’émission et la disponibilité des fonds méritent une discussion distincte.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Quoi dire</div>
<div class="script-box">Mettons sur la même page la vente, l’émission réelle et le financement de l’impôt. Votre fiscaliste pourra vérifier le droit actuel avant que nous ajoutions le scénario budgétaire.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Clients concernés</div>
<p><strong>Priorité élevée.</strong> Fondateurs proches d’une vente en fin d’année qui envisagent un placement admissible.</p><p><strong>Liquidités à risque.</strong> Clients qui avancent du capital sans calendrier ferme d’émission ou de coût admissible.</p><p><strong>Faible avantage de calendrier.</strong> Clients en mesure d’acquérir les actions de remplacement avant la fin de 2027 dans les deux cas.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Liste de vérification</div>
<div class="checklist-item">Confirmez la date de disposition, le produit, le gain et les faits relatifs à la détention avec le fiscaliste.</div><div class="checklist-item">Vérifiez la date réelle d’émission possible et le coût admissible.</div><div class="checklist-item">Chiffrez le droit actuel, la proposition, une émission partielle et une absence d’émission.</div><div class="checklist-item">Prévoyez une réserve d’impôt explicite et estimez séparément les intérêts.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Courriel de suivi</div>
<div class="email-box" id="respond-email">
<strong>Objet</strong> — Calendrier de vente et d’achat des actions de remplacement<br><br>
Bonjour [Nom du client],<br><br>
Avant notre appel avec le fiscaliste, ayez en main l’échéancier de clôture et les conditions de la souscription ou de la convention d’investissement. Nous comparerons les règles actuelles à la proposition et vérifierons les liquidités à conserver si moins d’actions sont émises que prévu.<br><br>
[Votre nom]<br><br>
<em>Cette communication est fournie à des fins éducatives et ne constitue pas un conseil de placement personnalisé.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copier le courriel</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Profils de clients à cibler</div>
<p><strong>Vendeurs qui peuvent déplacer la clôture.</strong> Fondateurs négociant une disposition admissible près de la fin de l’année.</p><p><strong>Investisseurs providentiels.</strong> Anciens fondateurs qui envisagent de réinvestir par convention d’investissement.</p><p><strong>Fiscalistes et comptables.</strong> Professionnels qui coordonnent les besoins de trésorerie de la vente et du nouvel investissement.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Question d’ouverture</div>
<div class="script-box">Si la société n’émet que la moitié des actions prévues, quels fonds serviront à payer l’impôt?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Proposition de valeur</div>
<p>Un calendrier comparatif aide à déterminer si la date de clôture ou celle de l’émission fait la plus grande différence et donne au fiscaliste les hypothèses à vérifier.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Questions à poser</div>
<div class="checklist-item">À quelle date la disposition aurait-elle lieu juridiquement?</div><div class="checklist-item">Quelles actions de remplacement pourraient être émises, et quand?</div><div class="checklist-item">Quelle part de l’avance serait récupérable sans émission?</div><div class="checklist-item">Quels autres fonds sont disponibles pour l’impôt et les intérêts?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Courriel de prospection</div>
<div class="email-box" id="prospect-email">
<strong>Objet</strong> — La réserve de liquidités à prévoir pour un roulement<br><br>
Bonjour [Nom du prospect],<br><br>
Le budget de 2026 pourrait allonger le délai de remplacement pour certaines ventes en janvier. Je peux vous présenter une comparaison avec le droit en vigueur et montrer l’effet d’une émission partielle sur les liquidités.<br><br>
[Votre nom]<br><br>
<em>Cette communication est fournie à des fins éducatives et ne constitue pas un conseil de placement personnalisé.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copier le courriel</button>
</div>',
  '[{"value": "Déc. 2027", "label": "Vente en décembre, loi en vigueur"}, {"value": "Déc. 2030", "label": "Vente en janvier, délai ordinaire proposé"}, {"value": "Déc. 2032", "label": "Vente en janvier, convention financée proposée"}, {"value": "90 000 $", "label": "Écart fiscal illustratif entre émission complète et nulle"}]',
  'tax-176.jpg',
  'Photo d’illustration de prototypes à deux étapes d’assemblage. Le versement du capital et la réception d’actions admissibles peuvent être séparés de plusieurs années.',
  4,
  '2026-12-03T09:52:28',
  'entity:finance-canada,theme:small-business,theme:rollover,theme:capital-gains',
  1,
  'Loi de l’impôt sur le revenu, article 44.1, consolidation au 12 novembre 2026 https://laws-lois.justice.gc.ca/eng/acts/I-3.3/section-44.1.html; Finances Canada, budget de 2026, mesures fiscales, 5 novembre https://budget.canada.ca/2026/report-rapport/tm-mf-en.html; Finances Canada, budget de 2026, avis de motion de voies et moyens, 5 novembre https://budget.canada.ca/2026/report-rapport/nwmm-amvm-1-en.html; EY Canada, bulletin fiscal 2026 no 50, 27 novembre https://www.ey.com/en_ca/technical/tax/tax-alerts/2026/tax-alert-2026-no-50',
  '2026/12/03/january-founder-sale-replacement-shares'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/03/pib-septembre-extraction-commerce-gros',
  'economy',
  'article',
  'L’extraction explique les deux tiers du recul du PIB en septembre. Le commerce de gros a fléchi tout le trimestre.',
  'Sans la contribution des mines, des carrières et de l’extraction pétrolière et gazière, le recul de septembre tombe à 0,090 point. L’estimation avancée d’octobre indique une reprise de la production et un nouveau repli du commerce de gros.',
  '<ul>
<li><strong>L’extraction a concentré le recul de septembre.</strong><span> Elle a retranché 0,196 point sur une baisse nationale de 0,286 point.</span></li>
<li><strong>Sans ce secteur, la baisse s’établit à 0,090 point.</strong><span> Sans la fabrication non plus, elle n’est plus que de 0,012 point. Ces retraits ne mesurent pas l’effet des arrêts d’entretien.</span></li>
<li><strong>Les baisses sont néanmoins réparties dans plusieurs secteurs.</strong><span> Neuf des 18 secteurs restants affichent une baisse à la précision du tableau.</span></li>
<li><strong>Le commerce de gros a reculé tout le trimestre.</strong><span> L’estimation avancée signale aussi un repli en octobre.</span></li>
<li><strong>L’estimation d’octobre montre une reprise préliminaire de 0,2 %.</strong><span> La diffusion complète du 23 décembre permettra de juger si la distribution y participe.</span></li>
</ul>',
  '<p>Deux formes de faiblesse ressortent du PIB de septembre. Les mines, les carrières et l’extraction pétrolière et gazière expliquent environ 69 % du recul net. Une fois cette contribution retranchée, la baisse passe de 0,286 à 0,090 point de pourcentage. Ailleurs, le commerce de gros a reculé tous les mois de juillet à septembre dans la version du 30 novembre. Statistique Canada signale aussi une baisse dans son estimation avancée d’octobre.</p>
<p>L’estimation d’octobre indique un rebond préliminaire de 0,2 %, porté en partie par deux des principaux freins de septembre, l’extraction et la fabrication. Cela cadre avec un retour de la production après des interruptions. La diffusion avancée ne permet toutefois pas d’établir quelle part de la hausse vient du retour des capacités, ni dans quelle mesure l’amélioration se généralise. Le recul préliminaire du commerce de gros et de détail mérite donc d’être suivi avant la décision de la Banque du Canada du 9 décembre.</p>
<h2>Retrancher les plus fortes contributions</h2>
<p>Statistique Canada fait état de travaux d’entretien particulièrement importants dans plusieurs installations de valorisation du nord de l’Alberta. L’extraction des sables bitumineux a reculé de 5,7 %. Hors sables bitumineux, l’extraction a reculé de 0,5 % sur fond de baisse de la production de gaz naturel et de pétrole brut dans l’Atlantique. Un arrêt majeur pour entretien a accompagné le recul de 4,4 % de l’activité des raffineries. D’autres branches de la fabrication ont aussi fléchi. Les machines ont reculé de 3,1 % et les produits du bois de 4,5 %, dans un contexte de baisse des exportations de catégories exposées à de nouveaux droits américains. La concordance des dates ne mesure pas l’effet des droits.</p>
<p>HDQ s’appuie sur les contributions officielles au PIB canadien. En retranchant −0,196 point pour le secteur des mines et de l’extraction du total de −0,286 point, il reste −0,090 point. En retranchant aussi les −0,078 point de la fabrication, il reste −0,012 point. Ces calculs écartent des secteurs entiers, dont des baisses sans lien démontré avec l’entretien. Ils mesurent la concentration et la sensibilité à ces exclusions. Isoler l’effet des interruptions exigerait un scénario de production plus fin. Il s’agit toujours de contributions à la croissance nationale, sans nouvelle pondération des secteurs.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;background-color:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:12px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">CONTRIBUTIONS AU PIB EN SEPTEMBRE</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">−0,090 pt</span>
<span style="font-size:13px;color:#56585B;">Après retrait des mines et de l’extraction</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Données du 30 nov.</span>
</div>
<div style="padding:4px 9px 2px;">
<script>
(function () {
  const script = document.currentScript;
  const ns = "http://www.w3.org/2000/svg";
  const ink = "#4A5568", secondary = "#56585B", grid = "#D0D0D0";
  const navy = "#1A3560", red = "#8A3030", green = "#397955", gold = "#e8a825";
  const paleRed = "#FCF5F4", paleGreen = "#F0F6F0";
  const cfg = {"type": "diverging", "values": [["Toutes les industries", -0.286, "reported"], ["Mines et extraction", -0.196, ""], ["Solde hors extraction", -0.09, "remainder"], ["Fabrication", -0.078, ""], ["Commerce de gros", -0.009, ""], ["Santé et assistance sociale", 0.024, ""], ["Services publics", 0.022, ""]], "alt": "Le PIB national a reculé de 0,286 point de pourcentage. Les mines, les carrières et l’extraction ont retranché 0,196 point. En retirant cette contribution, le solde s’établit à −0,090 point."};
  function element(tag, attrs, content) {
    const node = document.createElementNS(ns, tag);
    for (const key in attrs) node.setAttribute(key, attrs[key]);
    if (content !== undefined) node.textContent = content;
    return node;
  }
  const svg = element("svg", {
    viewBox: "0 0 680 340", width: "100%", role: "img",
    "aria-label": cfg.alt, "font-family": "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif"
  });
  function add(tag, attrs, content) { svg.appendChild(element(tag, attrs, content)); }
  function label(x, y, text, options = {}) {
    add("text", {x, y, fill: options.fill || ink, "font-size": options.size || 14,
      "font-weight": options.weight || 400, "text-anchor": options.anchor || "start"}, text);
  }
  function line(x1,y1,x2,y2,stroke=grid,width=0.75,dash="") {
    add("line", {x1,y1,x2,y2,stroke,"stroke-width":width,"stroke-dasharray":dash});
  }
  function rect(x,y,width,height,fill,rx=0) { add("rect",{x,y,width,height,fill,rx}); }
  function dot(cx,cy,r,fill) { add("circle",{cx,cy,r,fill,stroke:"#FFFFFF","stroke-width":1.4}); }
  function pill(x,y,text) {
    const w=Math.ceil(text.length*7.4)+16;
    const left=Math.max(6,Math.min(668-w,x-w/2));
    rect(left,y,w,16,gold,7);
    label(left+w/2,y+11.9,text,{fill:"#231B06",size:12,weight:750,anchor:"middle"});
  }
  const rounded = n => Math.round(n);
  rect(0,0,680,340,"#FFFFFF");
  add("title",{},cfg.alt);



  if (cfg.type === "diverging") {
    const x0=552;
    const X=n=>x0+n*1100;
    [-0.30,-0.20,-0.10,0,0.05].forEach(n=>{
      line(X(n),25,X(n),273,n===0?ink:grid,n===0?1:0.75);
      label(X(n),294,n.toFixed(2).replace(''.'', '',''),{anchor:"middle",size:12});
    });
    cfg.values.forEach(([name,n,kind],i)=>{
      const y=49+i*35;
      label(12,y+5,name,{weight:kind?700:500,size:13.5});
      const x=X(n);
      rect(Math.min(x,x0),y-6,Math.abs(x-x0),12,kind==="reported"?navy:kind==="remainder"?ink:n<0?red:green,2);
      const value=(n<0?"−":"+")+Math.abs(n).toFixed(3).replace(''.'', '','');
      if(kind==="remainder") pill(x-37,y-8,value);
      else if(x<x0 && x0-x>=49) label(x+8,y+4,value,{fill:"#FFFFFF",size:11,weight:700});
      else if(x<x0) label(x-7,y+4,value,{fill:red,size:11,weight:700,anchor:"end"});
      else label(x+8,y+4,value,{fill:green,size:11,weight:700});
    });
    label(12,315,"Points de pourcentage de croissance du PIB national",{size:12,fill:secondary});
  }



  label(658,328,"hdq.ca",{anchor:"end",size:11,fill:secondary,weight:600});
  script.parentNode.appendChild(svg);
})();

</script>
</div>
<div style="border-top:1px solid #ECECEC;padding:6px 14px;font-size:10px;color:#56585B;">Statistique Canada, PIB par industrie, 30 novembre, graphique 4. Calcul HDQ.</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;">Contributions officielles sélectionnées. Le solde retranche les mines, les carrières et l’extraction du total. Le calcul écarte un secteur entier et ne mesure pas l’effet isolé des travaux d’entretien.</p>
<h2>Le nombre de secteurs en baisse nuance le total</h2>
<p>Dans le tableau publié à une décimale, 11 secteurs sur 20 affichent une baisse, six une hausse et trois une variation nulle à cette précision. Même sans les mines et la fabrication, neuf des 18 secteurs restants sont en baisse. Une contribution nette modeste peut donc masquer de petits replis assez répandus. Ensemble, les soins de santé et les services publics ont contribué 0,046 point, compensant certaines baisses.</p>
<p>Le commerce de gros a perdu 0,2 % en septembre après un recul de 1,4 % en août. La version du 30 novembre montre aussi un recul de 0,1 % en juillet et l’estimation avancée signale une autre baisse en octobre. Du côté du détail, septembre est en hausse de 0,1 % après une progression de 1,2 % en août, puis le secteur recule dans l’estimation d’octobre. Les deux secteurs de distribution abordaient donc octobre dans des situations distinctes. Leur orientation préliminaire ne suffit pas à chiffrer la demande.</p>
<h2>Jusqu’où peut-on se fier à l’estimation avancée?</h2>
<p>La première estimation pour septembre était de −0,1 %, contre −0,3 % à la première diffusion complète. L’écart de 0,2 point égale la hausse préliminaire d’octobre. L’estimation avancée de septembre indiquait aussi une contribution positive du commerce de gros, alors que la diffusion complète la chiffre à −0,009 point. Le signe pour octobre mérite donc la même attention que le total. Une révision à la hausse du commerce de gros affaiblirait l’hypothèse d’un ralentissement de la distribution au quatrième trimestre.</p>
<p>Au troisième trimestre, le PIB par industrie a tout de même progressé de 0,4 %, avec des hausses dans 14 secteurs. Cette mesure est distincte du PIB trimestriel selon les dépenses, qui suit la consommation, l’investissement et les échanges. Pour un portefeuille sensible aux taux ou un dossier de crédit, le prochain repère sera la diffusion complète du 23 décembre. Elle aidera à établir si la distribution participe à la reprise que suggère le retour de la production.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261130/dq261130b-eng.pdf" target="_blank" rel="noopener noreferrer">Statistique Canada, PIB par industrie, septembre 2026, diffusion du 30 novembre</a></li>
<li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261130/cg-b004-eng.htm" target="_blank" rel="noopener noreferrer">Statistique Canada, données du graphique 4 de la diffusion du 30 novembre</a></li>
<li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261030/dq261030a-eng.htm" target="_blank" rel="noopener noreferrer">Statistique Canada, PIB par industrie, août 2026, diffusion du 30 octobre</a></li>
<li><a href="https://www.bankofcanada.ca/2025/08/bank-canada-publishes-2026-schedule-policy-interest-rate-announcements-other-major-publications/" target="_blank" rel="noopener noreferrer">Banque du Canada, calendrier des annonces de politique monétaire en 2026</a></li>
</ul>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Ce que le client peut ressentir</div>
<p>Un client peut voir le rebond d’octobre comme un signe que toute l’économie redémarre. Le retour d’une capacité de production et la diffusion de la croissance dans les secteurs sont deux observations différentes.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Quoi dire</div>
<div class="script-box">Vérifions ce qui a redémarré et ce qui demeure faible. Nous pourrons mettre à jour nos scénarios grâce au détail sectoriel du 23 décembre.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Clients concernés</div>
<p><strong>Sensibilité aux taux.</strong> Ménages ou portefeuilles qui dépendent de l’évolution des coûts d’emprunt.</p><p><strong>Crédit commercial.</strong> Dossiers exposés au commerce de gros, au transport ou aux intrants de fabrication.</p><p><strong>Suivi.</strong> Investisseurs exposés aux secteurs de production qui reprennent après des interruptions.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Liste de vérification</div>
<div class="checklist-item">Distinguez les contributions sectorielles de la croissance nationale.</div><div class="checklist-item">Documentez l’effet des exclusions et la dispersion des baisses.</div><div class="checklist-item">Repérez les positions sensibles au rythme de la distribution.</div><div class="checklist-item">Revoyez les hypothèses à la diffusion d’octobre.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Courriel de suivi</div>
<div class="email-box" id="respond-email">
<strong>Objet</strong> — Ce que le PIB indique pour votre scénario<br><br>
Bonjour [Nom du client],<br><br>
La première lecture d’octobre indique une reprise dans la production, alors que le commerce de gros demeure faible dans l’estimation avancée. Nous mettrons à jour nos hypothèses avec la ventilation sectorielle.<br><br>
[Votre nom]<br><br>
<em>Cette communication est fournie à des fins éducatives et ne constitue pas un conseil de placement personnalisé.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copier le courriel</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Profils de clients à cibler</div>
<p><strong>Entreprises de distribution.</strong> Commerces de gros et clients liés à leurs volumes.</p><p><strong>Emprunteurs sensibles aux taux.</strong> Ménages et entreprises proches d’un refinancement.</p><p><strong>Investisseurs cycliques.</strong> Portefeuilles exposés aux matières premières, à la fabrication ou au transport.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Question d’ouverture</div>
<div class="script-box">Votre scénario exige-t-il une reprise de la distribution ou seulement un retour de la production?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Proposition de valeur</div>
<p>La ventilation du PIB aide à repérer les hypothèses économiques qui ont un effet concret sur les flux, le crédit ou le portefeuille.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Questions à poser</div>
<div class="checklist-item">Quels volumes d’activité soutiennent vos prévisions?</div><div class="checklist-item">Dépendez-vous d’une reprise chez les grossistes?</div><div class="checklist-item">Quels chiffres d’octobre feraient changer vos hypothèses?</div><div class="checklist-item">Quel financement est sensible à un retard de la reprise?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Courriel de prospection</div>
<div class="email-box" id="prospect-email">
<strong>Objet</strong> — Le rebond de la production et vos hypothèses<br><br>
Bonjour [Nom du prospect],<br><br>
Je peux vous présenter les contributions sectorielles de septembre et les points à surveiller à la publication d’octobre, notamment l’évolution de la distribution.<br><br>
[Votre nom]<br><br>
<em>Cette communication est fournie à des fins éducatives et ne constitue pas un conseil de placement personnalisé.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copier le courriel</button>
</div>',
  '[{"value": "−0,286 pt", "label": "Contribution totale de septembre"}, {"value": "−0,090 pt", "label": "Sans la contribution des mines et de l’extraction"}, {"value": "−0,012 pt", "label": "Sans celle de la fabrication non plus"}, {"value": "+0,2 %", "label": "Estimation avancée d’octobre"}]',
  'economy-176.jpg',
  'Photo d’illustration d’une gare de triage. Le transport ferroviaire et le commerce de gros ont aussi freiné l’activité en septembre.',
  4,
  '2026-12-03T09:54:28',
  'entity:statistics-canada,entity:bank-of-canada,theme:gdp,theme:wholesale',
  1,
  'Statistique Canada, PIB par industrie, septembre 2026, diffusion du 30 novembre https://www150.statcan.gc.ca/n1/daily-quotidien/261130/dq261130b-eng.pdf; Statistique Canada, données du graphique 4 de la diffusion du 30 novembre https://www150.statcan.gc.ca/n1/daily-quotidien/261130/cg-b004-eng.htm; Statistique Canada, PIB par industrie, août 2026, diffusion du 30 octobre https://www150.statcan.gc.ca/n1/daily-quotidien/261030/dq261030a-eng.htm; Banque du Canada, calendrier des annonces de politique monétaire en 2026 https://www.bankofcanada.ca/2025/08/bank-canada-publishes-2026-schedule-policy-interest-rate-announcements-other-major-publications/',
  '2026/12/03/september-gdp-mining-wholesale-october'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/03/whisky-canadien-deux-echeances-douanieres',
  'geo',
  'article',
  'Whisky canadien aux États-Unis. Le droit de 50 % peut encore frapper des stocks déjà sur place.',
  'Une cargaison déjà aux États-Unis peut être assujettie au droit de l’article 338. L’exception pour le vrac vise une autre ligne tarifaire et suppose un circuit d’embouteillage après le passage en douane.',
  '<ul>
<li><strong>Le 15 septembre a changé le droit sur certaines expéditions en vrac.</strong><span> La ligne 2208.30.6085 figure parmi les exceptions au droit de l’article 338.</span></li>
<li><strong>Le 29 septembre, de nouvelles importations visées ont été exclues.</strong><span> La ligne 2208.30.6065 figure dans l’annexe de la proclamation 11061.</span></li>
<li><strong>Du whisky déjà aux États-Unis peut encore coûter 50 % de droits.</strong><span> Un lot visé en entrepôt douanier ou zone franche peut être retiré avec paiement du droit. Une déclaration sans mainlevée ne prouve pas qu’une voie de retrait existe.</span></li>
<li><strong>Sur 100 000 $ US de valeur en douane, le droit serait de 50 000 $ US.</strong><span> Le scénario exclut les autres droits, taxes et frais.</span></li>
<li><strong>L’embouteillage américain est une deuxième condition commerciale.</strong><span> La ligne tarifaire, le certificat et le créneau d’embouteillage doivent être vérifiés séparément.</span></li>
</ul>',
  '<p>Un distributeur de whisky canadien peut encore devoir acquitter un droit de 50 % quand il retire des stocks visés pour les vendre aux États-Unis, même s’ils sont déjà de l’autre côté de la frontière. Sur une valeur en douane hypothétique de 100 000 $ US, le droit prévu à l’article 338 représente à lui seul 50 000 $ US. Un lot en vrac admissible sous une autre ligne tarifaire peut échapper à ce droit précis. Le résultat tient au classement du produit et à la date de chaque étape douanière.</p>
<p>La couverture médiatique de l’interdiction américaine a mis en avant l’exception pour les contenants de plus de quatre litres. MarketWatch a cité l’embouteillage américain de Crown Royal comme exemple d’un circuit existant. Pour un prêteur ou un fournisseur, il faut distinguer le décaissement nécessaire pour libérer les anciens stocks et la capacité de vendre un produit arrivé en vrac. Le classement tarifaire ne règle qu’une partie de la question.</p>
<h2>Les dates correspondent à des événements distincts</h2>
<p>À compter du 15 septembre à 0 h 01, heure de l’Est, la proclamation 11064 a supprimé le droit additionnel de 50 % de l’article 338 pour des marchandises mises à la consommation, ou retirées d’entrepôt à cette fin, sous certaines lignes, dont 2208.30.6085. Celle-ci vise certains autres whiskies dans des contenants de plus de quatre litres. Les exigences ordinaires à l’entrée, les autres droits et les taxes continuent de s’évaluer séparément.</p>
<p>Le 29 septembre à 0 h 01, la proclamation 11061 a interdit les nouvelles importations de certaines boissons alcoolisées canadiennes. Son annexe comprend notamment la ligne 2208.30.6065 pour certains autres whiskies en contenants d’au plus quatre litres. Le texte maintient le droit de 50 % sur les marchandises visées importées avant l’interdiction et dont la mise à la consommation ou le retrait d’entrepôt à cette fin n’avait pas eu lieu avant la date limite.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;background-color:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:12px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">DEUX ÉCHÉANCES DOUANIÈRES AUX ÉTATS-UNIS</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">50 000 $ US</span>
<span style="font-size:13px;color:#56585B;">Droit de l’article 338 sur 100 000 $ US</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Scénario pour des lots d’origine canadienne</span>
</div>
<div style="padding:4px 9px 2px;">
<script>
(function () {
  const script = document.currentScript;
  const ns = "http://www.w3.org/2000/svg";
  const ink = "#4A5568", secondary = "#56585B", grid = "#D0D0D0";
  const navy = "#1A3560", red = "#8A3030", green = "#397955", gold = "#e8a825";
  const paleRed = "#FCF5F4", paleGreen = "#F0F6F0";
  const cfg = {"type": "customs", "duty": 50000, "alt": "Le 15 septembre, le droit additionnel a été supprimé pour le vrac admissible. À compter du 29 septembre, les stocks emballés antérieurs visés restaient assujettis au droit de 50 % et les nouvelles importations emballées visées étaient exclues."};
  function element(tag, attrs, content) {
    const node = document.createElementNS(ns, tag);
    for (const key in attrs) node.setAttribute(key, attrs[key]);
    if (content !== undefined) node.textContent = content;
    return node;
  }
  const svg = element("svg", {
    viewBox: "0 0 680 340", width: "100%", role: "img",
    "aria-label": cfg.alt, "font-family": "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif"
  });
  function add(tag, attrs, content) { svg.appendChild(element(tag, attrs, content)); }
  function label(x, y, text, options = {}) {
    add("text", {x, y, fill: options.fill || ink, "font-size": options.size || 14,
      "font-weight": options.weight || 400, "text-anchor": options.anchor || "start"}, text);
  }
  function line(x1,y1,x2,y2,stroke=grid,width=0.75,dash="") {
    add("line", {x1,y1,x2,y2,stroke,"stroke-width":width,"stroke-dasharray":dash});
  }
  function rect(x,y,width,height,fill,rx=0) { add("rect",{x,y,width,height,fill,rx}); }
  function dot(cx,cy,r,fill) { add("circle",{cx,cy,r,fill,stroke:"#FFFFFF","stroke-width":1.4}); }
  function pill(x,y,text) {
    const w=Math.ceil(text.length*7.4)+16;
    const left=Math.max(6,Math.min(668-w,x-w/2));
    rect(left,y,w,16,gold,7);
    label(left+w/2,y+11.9,text,{fill:"#231B06",size:12,weight:750,anchor:"middle"});
  }
  const rounded = n => Math.round(n);
  rect(0,0,680,340,"#FFFFFF");
  add("title",{},cfg.alt);




  if (cfg.type === "customs") {
    const left=18, right=655;
    rect(290,22,183,221,"#F9F9F9");
    line(left,68,right,68,ink,1);
    line(289,45,289,242,grid,1,"4 4");
    line(473,45,473,242,grid,1,"4 4");
    label(289,37,"15 sept.",{anchor:"middle",weight:750});
    label(473,37,"29 sept.",{anchor:"middle",weight:750});
    const rows = [
      {y:85,title:"Vrac admissible",sub:"2208.30.6085",start:290,fill:paleGreen,color:green,txt:"Droit de l’art. 338 supprimé"},
      {y:141,title:"Stocks emballés antérieurs",sub:"Importés avant le 29 sept.",start:473,fill:paleRed,color:red,txt:"50 % maintenu"},
      {y:197,title:"Nouvelles importations visées",sub:"P. ex., 2208.30.6065",start:473,fill:paleRed,color:red,txt:"Exclues"}
    ];
    rows.forEach(({y,title,sub,start,fill,color,txt})=>{
      label(left,y+17,title,{weight:700,size:14});
      label(left,y+36,sub,{fill:secondary,size:12});
      if (start===473) line(290,y+22,start,y+22,grid,0.8,"4 4");
      rect(start,y,right-start,45,fill,3);
      label((right+start)/2,y+27,txt,{anchor:"middle",fill:color,size:13.5,weight:700});
    });
    pill(548,259,(cfg.duty/1000)+" k$ US");
    label(left,309,"Exemple de droit sur 100 000 $ US de stocks antérieurs visés",{size:12,fill:secondary});
  }


  label(658,328,"hdq.ca",{anchor:"end",size:11,fill:secondary,weight:600});
  script.parentNode.appendChild(svg);
})();

</script>
</div>
<div style="border-top:1px solid #ECECEC;padding:6px 14px;font-size:10px;color:#56585B;">Proclamations américaines 11061 et 11064 publiées le 14 septembre 2026. Scénario HDQ.</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;">Les stocks antérieurs visés ont été importés avant le 29 septembre sans avoir été mis à la consommation ni retirés d’entrepôt à cette fin à l’échéance. L’exemple couvre uniquement le droit de 50 % de l’article 338. Les dates renvoient à des événements douaniers distincts.</p>
<p>Le bulletin du 28 septembre de la Customs and Border Protection (CBP) précise le traitement à vérifier lot par lot. Un stock visé admis dans une zone franche ou un entrepôt sous douane avant l’échéance peut être retiré pour mise à la consommation moyennant le droit de 50 %. La CBP dit en revanche qu’elle annulerait les déclarations contenant des marchandises visées déposées dans l’Automated Commercial Environment si la mainlevée n’avait pas encore eu lieu à l’échéance. Un accusé de réception du dépôt ne prouve pas qu’un lot pourra être libéré. Demandez les documents d’admission, de déclaration et de mainlevée qui permettent d’établir le traitement applicable.</p>
<h2>Le seuil de quatre litres ne suffit pas à classer le produit</h2>
<p>L’annexe vise aussi certains whiskies de seigle en petits contenants sous 2208.30.6055 et certains whiskies de seigle en contenants de plus de quatre litres sous 2208.30.6075. L’entreprise doit faire vérifier le classement par son courtier en douane à partir de la description légale et du conditionnement. Le nom commercial ou la taille du contenant ne permet pas à lui seul de conclure. Les mesures décrites ici visent les produits d’origine canadienne.</p>
<p>Une deuxième contrainte survient après le passage en douane. L’Alcohol and Tobacco Tax and Trade Bureau exige des importateurs de whisky canadien un certificat d’âge et d’origine. Pour les spiritueux en vrac qui y sont assujettis, l’usine américaine doit disposer de ce certificat et le conserver avant l’embouteillage commercial et la mise en circulation. Il faut aussi des créneaux d’embouteillage, des bouteilles et bouchons, du financement des stocks et un canal de distribution. L’existence d’un circuit chez une marque ne démontre pas qu’un autre distillateur obtiendra les mêmes capacités ou marges.</p>
<h2>Deux types de stocks à financer</h2>
<p>Pour le distributeur qui détient du stock emballé visé, il faut connaître le statut douanier du lot, l’assiette des droits et la date de retrait. Pour le producteur qui compte vendre en vrac, il faut le classement du courtier, les documents d’origine et une date ferme d’embouteillage. Le même spiritueux peut soutenir des montants d’emprunt différents selon sa forme et les obligations associées à la facture.</p>
<p>HDQ n’a pas pu vérifier avant l’heure de tombée une série comparable de valeurs et de quantités par code détaillé pour les importations d’origine canadienne. Le poste agrégé du whisky regroupe des classifications distinctes et ne permet pas de mesurer la capacité de remplacement d’un producteur. Les règles publiques suffisent à chiffrer le droit sur un lot hypothétique admissible au retrait et à préciser les pièces nécessaires pour évaluer une solution de rechange.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www.govinfo.gov/content/pkg/FR-2026-09-14/pdf/2026-18835.pdf" target="_blank" rel="noopener noreferrer">États-Unis, proclamation 11061 du 8 septembre 2026, publication du 14 septembre</a></li>
<li><a href="https://www.govinfo.gov/content/pkg/FR-2026-09-14/pdf/2026-18838.pdf" target="_blank" rel="noopener noreferrer">États-Unis, proclamation 11064 du 8 septembre 2026, publication du 14 septembre</a></li>
<li><a href="https://content.govdelivery.com/accounts/USDHSCBP/bulletins/429db0c" target="_blank" rel="noopener noreferrer">Customs and Border Protection, bulletin CSMS 69851916, 11 septembre 2026</a></li>
<li><a href="https://www.ttb.gov/import-export/itd/certificate-of-age-and-origin-requirements-for-imported-alcohol-beverages" target="_blank" rel="noopener noreferrer">Alcohol and Tobacco Tax and Trade Bureau, certificats d’âge et d’origine des boissons importées</a></li>
<li><a href="https://www.marketwatch.com/story/canadian-whisky-on-the-rocks-crown-royal-is-set-to-avoid-trumps-new-ban-2953bea3" target="_blank" rel="noopener noreferrer">MarketWatch, article sur l’embouteillage américain de Crown Royal, 10 septembre 2026</a></li>
<li><a href="https://content.govdelivery.com/accounts/USDHSCBP/bulletins/42ce49a" target="_blank" rel="noopener noreferrer">Customs and Border Protection, bulletin CSMS 70050970, 28 septembre 2026</a></li>
</ul>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Ce que le client peut ressentir</div>
<p>Un distributeur peut supposer qu’un lot déjà aux États-Unis est immédiatement vendable. Le statut douanier et le coût du retrait peuvent modifier le besoin de fonds.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Quoi dire</div>
<div class="script-box">Demandons au courtier le statut du lot, la ligne tarifaire, l’assiette du droit et la date de retrait. Pour le vrac, vérifions aussi le certificat et l’embouteillage.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Clients concernés</div>
<p><strong>Stocks concernés.</strong> Distributeurs détenant des marchandises visées sous douane.</p><p><strong>Accès au marché.</strong> Producteurs qui envisagent d’expédier en vrac.</p><p><strong>Crédit.</strong> Prêteurs qui évaluent une garantie ou un besoin de financement lié aux stocks.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Liste de vérification</div>
<div class="checklist-item">Obtenez la classification écrite du courtier.</div><div class="checklist-item">Vérifiez les dates d’admission, de mise à la consommation et de mainlevée.</div><div class="checklist-item">Isolez le droit de l’article 338 des autres coûts.</div><div class="checklist-item">Confirmez le certificat d’origine et le premier créneau ferme d’embouteillage.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Courriel de suivi</div>
<div class="email-box" id="respond-email">
<strong>Objet</strong> — Vérification douanière de vos stocks<br><br>
Bonjour [Nom du client],<br><br>
Merci de réunir les déclarations, les preuves d’admission et de mainlevée et les documents du courtier. Nous pourrons rapprocher ces pièces du calendrier de mise à la consommation et du besoin de liquidités.<br><br>
[Votre nom]<br><br>
<em>Cette communication est fournie à des fins éducatives et ne constitue pas un conseil de placement personnalisé.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copier le courriel</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Profils de clients à cibler</div>
<p><strong>Distributeurs.</strong> Entreprises qui financent du whisky déjà aux États-Unis.</p><p><strong>Distillateurs.</strong> Producteurs qui évaluent un circuit américain d’embouteillage.</p><p><strong>Prêteurs commerciaux.</strong> Équipes qui vérifient les stocks et le fonds de roulement.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Question d’ouverture</div>
<div class="script-box">La valeur de votre lot suppose-t-elle un droit au retrait ou un créneau d’embouteillage déjà confirmé?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Proposition de valeur</div>
<p>Une revue lot par lot permet de chiffrer les besoins de liquidités et de vérifier les pièces dont dépend la mise en vente.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Questions à poser</div>
<div class="checklist-item">Quel classement le courtier confirme-t-il?</div><div class="checklist-item">Quelles pièces établissent l’admission, le retrait ou la mainlevée?</div><div class="checklist-item">Quel décaissement est dû avant la vente?</div><div class="checklist-item">Quel embouteilleur détient le certificat et a confirmé une date?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Courriel de prospection</div>
<div class="email-box" id="prospect-email">
<strong>Objet</strong> — Le coût de retrait de vos stocks de whisky<br><br>
Bonjour [Nom du prospect],<br><br>
Je peux vous transmettre une grille pour vérifier le classement, le statut douanier et le financement du retrait ou de l’embouteillage.<br><br>
[Votre nom]<br><br>
<em>Cette communication est fournie à des fins éducatives et ne constitue pas un conseil de placement personnalisé.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copier le courriel</button>
</div>',
  '[{"value": "50 %", "label": "Droit de l’article 338 sur certains stocks antérieurs"}, {"value": "50 000 $ US", "label": "Exemple pour 100 000 $ US de valeur en douane"}, {"value": "15 sept.", "label": "Retrait du droit pour le vrac admissible"}, {"value": "29 sept.", "label": "Exclusion des importations sous certaines lignes"}]',
  'geo-176.jpg',
  'Photo d’illustration d’une chaîne d’embouteillage de whisky. L’accès au marché américain pour le whisky en vrac dépend aussi de l’embouteillage et des documents requis après l’entrée.',
  4,
  '2026-12-03T09:56:28',
  'entity:cbp,entity:ttb,theme:whisky,theme:customs,theme:trade',
  1,
  'États-Unis, proclamation 11061 du 8 septembre 2026, publication du 14 septembre https://www.govinfo.gov/content/pkg/FR-2026-09-14/pdf/2026-18835.pdf; États-Unis, proclamation 11064 du 8 septembre 2026, publication du 14 septembre https://www.govinfo.gov/content/pkg/FR-2026-09-14/pdf/2026-18838.pdf; Customs and Border Protection, bulletin CSMS 69851916, 11 septembre 2026 https://content.govdelivery.com/accounts/USDHSCBP/bulletins/429db0c; Alcohol and Tobacco Tax and Trade Bureau, certificats d’âge et d’origine des boissons importées https://www.ttb.gov/import-export/itd/certificate-of-age-and-origin-requirements-for-imported-alcohol-beverages; MarketWatch, article sur l’embouteillage américain de Crown Royal, 10 septembre 2026 https://www.marketwatch.com/story/canadian-whisky-on-the-rocks-crown-royal-is-set-to-avoid-trumps-new-ban-2953bea3; Customs and Border Protection, bulletin CSMS 70050970, 28 septembre 2026 https://content.govdelivery.com/accounts/USDHSCBP/bulletins/42ce49a',
  '2026/12/03/canadian-whisky-two-us-customs-clocks'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/03/cibc-gestion-patrimoine-seuil-produits',
  'market',
  'article',
  'Il manque 22 M$ à la Gestion de patrimoine CIBC pour retrouver son bénéfice avant provisions du T3 aux coûts du T4',
  'Les produits du secteur ont progressé de 9 M$ depuis le T3, et les charges de 31 M$. Le calcul fixe un seuil pour le trimestre suivant et soulève une question pour la Journée des investisseurs sur la rémunération et les honoraires récurrents.',
  '<ul>
<li><strong>Le bénéfice progresse sur un an et recule sur le trimestre.</strong><span> Le bénéfice net atteint 323 M$, contre 260 M$ un an plus tôt et 337 M$ au T3.</span></li>
<li><strong>Les produits canadiens ont à peine bougé.</strong><span> Ils ont baissé de 1 M$, à 1,284 G$, alors que les produits américains ont gagné 10 M$ CA.</span></li>
<li><strong>Les produits d’intérêts expliquent plus que la hausse nette.</strong><span> Ils ont gagné 15 M$, tandis que les autres produits ont reculé de 6 M$.</span></li>
<li><strong>Les charges ont progressé de 31 M$.</strong><span> Les produits moins les charges sont passés de 452 M$ à 430 M$ avant l’effet du crédit et de l’impôt.</span></li>
<li><strong>Aux charges du T4, il faudrait 1,556 G$ de produits.</strong><span> Cela représente 22 M$ de plus, ou environ 1,4 %, pour retrouver le bénéfice avant provisions du T3.</span></li>
</ul>',
  '<p>À charges inchangées par rapport au quatrième trimestre, le secteur Gestion de patrimoine de la Banque CIBC doit générer 22 M$ de produits de plus pour retrouver le bénéfice présenté avant provisions et impôts du troisième trimestre. Ce calcul permet d’évaluer la solidité de la progression annuelle. Le bénéfice net de 323 M$ au T4 dépasse de 63 M$ celui d’il y a un an. D’un trimestre à l’autre, les produits moins les charges ont toutefois reculé de 22 M$, à 430 M$, alors que les produits canadiens ont à peine bougé.</p>
<p>Le communiqué du 3 décembre permet de décomposer de deux façons la hausse séquentielle de 9 M$. Au Canada, les produits ont reculé de 1 M$, à 1,284 G$. Aux États-Unis, ils ont progressé de 10 M$, à 250 M$ CA. Ils sont aussi passés de 172 à 179 M$ US en monnaie locale. Le change ne suffit donc pas à expliquer cette hausse. Par nature de produits, les produits d’intérêts nets ont progressé de 15 M$, à 240 M$, alors que les autres produits ont reculé de 6 M$, à 1,294 G$. Ces deux ventilations portent sur le même total. Elles ne donnent pas la répartition géographique de la variation des autres produits.</p>
<h2>La pression se manifeste avant les provisions</h2>
<p>Les charges ont augmenté de 31 M$, à 1,104 G$. Elles ont ainsi progressé de 22 M$ de plus que les produits. La reprise de provisions pour pertes sur créances, passée de 9 M$ à 5 M$, a retranché 4 M$ supplémentaires de la variation du bénéfice avant impôts, qui a reculé de 26 M$, de 461 M$ à 435 M$. Des impôts inférieurs de 12 M$ ont amorti ce recul. Le bénéfice net a baissé de 14 M$.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;background-color:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:12px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">GESTION DE PATRIMOINE CIBC · VARIATION DU BÉNÉFICE</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">−22 M$</span>
<span style="font-size:13px;color:#56585B;">Montant présenté avant provisions</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">T3 → T4 2026 · M$ CA</span>
</div>
<div style="padding:4px 9px 2px;">
<script>
(function () {
  const script = document.currentScript;
  const ns = "http://www.w3.org/2000/svg";
  const ink = "#4A5568", secondary = "#56585B", grid = "#D0D0D0";
  const navy = "#1A3560", red = "#8A3030", green = "#397955", gold = "#e8a825";
  const paleRed = "#FCF5F4", paleGreen = "#F0F6F0";
  const cfg = {"type": "waterfall", "values": [452, 15, -6, -31, 430], "events": [["T3 présenté", "base"], ["Produits", "d’intérêts nets"], ["Autres", "produits"], ["Charges autres", "que d’intérêts"], ["T4 présenté", "résultat"]], "alt": "Le bénéfice présenté avant provisions est passé de 452 à 430 millions de dollars. Les produits d’intérêts nets ont ajouté 15 millions, les autres produits ont retranché 6 millions et les charges ont retranché 31 millions."};
  function element(tag, attrs, content) {
    const node = document.createElementNS(ns, tag);
    for (const key in attrs) node.setAttribute(key, attrs[key]);
    if (content !== undefined) node.textContent = content;
    return node;
  }
  const svg = element("svg", {
    viewBox: "0 0 680 340", width: "100%", role: "img",
    "aria-label": cfg.alt, "font-family": "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif"
  });
  function add(tag, attrs, content) { svg.appendChild(element(tag, attrs, content)); }
  function label(x, y, text, options = {}) {
    add("text", {x, y, fill: options.fill || ink, "font-size": options.size || 14,
      "font-weight": options.weight || 400, "text-anchor": options.anchor || "start"}, text);
  }
  function line(x1,y1,x2,y2,stroke=grid,width=0.75,dash="") {
    add("line", {x1,y1,x2,y2,stroke,"stroke-width":width,"stroke-dasharray":dash});
  }
  function rect(x,y,width,height,fill,rx=0) { add("rect",{x,y,width,height,fill,rx}); }
  function dot(cx,cy,r,fill) { add("circle",{cx,cy,r,fill,stroke:"#FFFFFF","stroke-width":1.4}); }
  function pill(x,y,text) {
    const w=Math.ceil(text.length*7.4)+16;
    const left=Math.max(6,Math.min(668-w,x-w/2));
    rect(left,y,w,16,gold,7);
    label(left+w/2,y+11.9,text,{fill:"#231B06",size:12,weight:750,anchor:"middle"});
  }
  const rounded = n => Math.round(n);
  rect(0,0,680,340,"#FFFFFF");
  add("title",{},cfg.alt);





  if (cfg.type === "waterfall") {
    const Y=n=>108-n*5;
    const xs=[91,212,333,454,575], bw=55;
    [-25,-20,-10,0,10].forEach(n=>{
      line(50,Y(n),639,Y(n),n===0?ink:grid,n===0?1:0.75);
      label(43,Y(n)+4,n>0?"+"+n:String(n),{size:12,anchor:"end"});
    });
    const base=cfg.values[0];
    let running=0;
    const start=[0,0], steps=[start];
    cfg.values.slice(1,-1).forEach(delta=>{
      steps.push([running,running+delta]);
      running+=delta;
    });
    steps.push([0,running]);
    steps.forEach(([from,to],i)=>{
      const top=Math.min(Y(from),Y(to));
      const height=Math.abs(Y(from)-Y(to));
      if (i===0) dot(xs[i],Y(0),5,navy);
      else rect(xs[i]-bw/2,top,bw,height,i===4?navy:to>from?green:red,2);
      if(i<steps.length-1) line(xs[i]+(i===0?6:bw/2),Y(to),xs[i+1]-bw/2,Y(to),ink,.8,"4 4");
      label(xs[i],270,cfg.events[i][0],{anchor:"middle",weight:650,size:13});
      label(xs[i],288,cfg.events[i][1],{anchor:"middle",size:12,fill:secondary});
      if(i===0) label(xs[i],Y(0)-13,base+" M$",{anchor:"middle",weight:750});
      else if(i===4) pill(xs[i],Y(to)+7,cfg.values[4]+" M$");
      else {
        const delta=to-from;
        const t=(delta>0?"+":"−")+Math.abs(rounded(delta))+" M$";
        const inside=height>=27;
        label(xs[i],inside?top+height/2+4:top-6,t,{anchor:"middle",weight:750,size:11.5,fill:inside?"#FFFFFF":delta>0?green:red});
      }
    });
    label(50,315,"Écart avec le bénéfice présenté du T3 avant provisions, M$ CA",{size:12,fill:secondary});
  }

  label(658,328,"hdq.ca",{anchor:"end",size:11,fill:secondary,weight:600});
  script.parentNode.appendChild(svg);
})();

</script>
</div>
<div style="border-top:1px solid #ECECEC;padding:6px 14px;font-size:10px;color:#56585B;">Communiqué du T4 2026 de la Banque CIBC, p. 6. Calcul HDQ.</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;">Produits présentés de Gestion de patrimoine moins charges autres que d’intérêts présentées. Variations en M$ CA par rapport au T3 retraité. Effets du crédit et de l’impôt exclus.</p>
<h2>Quel niveau permettrait de retrouver le bénéfice du T3?</h2>
<p>Aux charges du T4 de 1,104 G$, l’ajout du bénéfice avant provisions de 452 M$ au T3 donne un seuil de produits de 1,556 G$, soit 1,43 % de plus qu’au T4. À produits constants de 1,534 G$, les charges devraient baisser à 1,082 G$, soit 22 M$ de moins qu’au T4 et 9 M$ de plus qu’au T3. Un retour pur et simple aux charges de 1,073 G$ du T3, aux produits du T4, porterait la même mesure à 461 M$. Ces seuils ne supposent aucune prévision de marché, de flux ou de rémunération.</p>
<p>Le ratio d’efficacité présenté est passé de 70,2 % au T3 retraité à 72,0 % au T4, soit environ 1,8 cent de charges de plus par dollar de produits. La banque présente aussi un levier d’exploitation positif de 4,5 % sur un an. Les effectifs en équivalent temps plein ont diminué de 76 en fin de période, de 5 828 à 5 752, malgré la hausse des charges. Une augmentation des effectifs de fin de période ne peut l’expliquer. Le tableau n’isole ni la rémunération par personne, ni la composition des effectifs, ni le calendrier des charges. Au T4, les produits moins les charges présentés s’élèvent à 430 M$. Le bénéfice ajusté avant provisions et impôts publié par la banque est de 438 M$.</p>
<h2>Ce que l’explication annuelle permet d’établir</h2>
<p>La banque attribue principalement la hausse annuelle de 142 M$ des produits canadiens à l’appréciation des marchés, qui a soutenu les produits tirés des honoraires grâce à des actifs plus élevés, ainsi qu’aux produits d’intérêts nets et aux commissions. La rémunération au rendement et d’autres charges de personnel expliquent l’essentiel de la hausse annuelle des charges. Ces informations ne chiffrent pas la part de la hausse séquentielle de 31 M$ qui se résorberait dans un marché stable. Les autres produits comprennent également des commissions et répartitions internes et couvrent davantage que les honoraires récurrents calculés sur les actifs.</p>
<p>À la Journée des investisseurs du 9 décembre, il faudra établir comment les flux nets, les marchés et la composition des actifs ont changé l’actif moyen canadien donnant lieu à des honoraires, et quelle part de la variation des charges vient de la rémunération variable. Un actif sous administration de fin de période ne comble pas ce manque. Si le prochain trimestre démarre avec une assiette d’honoraires plus élevée et une rémunération variable plus faible, le seuil de 22 M$ peut se réduire. En l’absence de ces deux effets, les chiffres du T4 permettent de mesurer le chemin à parcourir aux charges actuelles.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www.cibc.com/content/dam/cibc-public-assets/about-cibc/investor-relations/pdfs/quarterly-results/2026/q426newsrelease-en.pdf#page=7" target="_blank" rel="noopener noreferrer">Banque CIBC, résultats du T4 et de l’exercice 2026, 3 décembre, p. 6</a></li>
<li><a href="https://www.cibc.com/content/dam/cibc-public-assets/about-cibc/investor-relations/pdfs/quarterly-results/2026/q326financials-restated-en.pdf#page=9" target="_blank" rel="noopener noreferrer">Banque CIBC, information financière supplémentaire retraitée du T3 2026, p. 9</a></li>
<li><a href="https://cibc.mediaroom.com/2026-11-05-Media-Advisory-CIBC-to-Announce-Fourth-Quarter-2026-Results-on-December-3,-2026" target="_blank" rel="noopener noreferrer">Banque CIBC, avis aux médias, 5 novembre</a></li>
<li><a href="https://www.cibc.com/en/about-cibc/investor-relations.html" target="_blank" rel="noopener noreferrer">Banque CIBC, Relations avec les investisseurs, calendrier 2026</a></li>
</ul>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Ce que le client peut ressentir</div>
<p>Un actionnaire peut s’attendre à ce que la croissance annuelle se prolonge. Il faut regarder ensemble les produits et les charges nécessaires pour les générer.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Quoi dire</div>
<div class="script-box">Aux charges du T4, il faut 22 M$ de produits supplémentaires pour retrouver le bénéfice avant provisions du T3. Voyons quelles hypothèses permettraient de franchir ce seuil.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Clients concernés</div>
<p><strong>Concentration.</strong> Investisseurs très exposés à la CIBC ou aux banques canadiennes.</p><p><strong>Sensibilité des marges.</strong> Portefeuilles qui comptent sur l’appréciation des marchés pour accroître les marges.</p><p><strong>Suivi.</strong> Investisseurs qui attendent des données sur les flux et la rémunération.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Liste de vérification</div>
<div class="checklist-item">Rapprochez les titres directs et l’exposition à travers les fonds.</div><div class="checklist-item">Séparez les mesures séquentielles et annuelles.</div><div class="checklist-item">Demandez la croissance des actifs facturés, la composition des produits et la rémunération.</div><div class="checklist-item">Recalculez le seuil à mesure que les hypothèses de charges changent.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Courriel de suivi</div>
<div class="email-box" id="respond-email">
<strong>Objet</strong> — Les résultats de Gestion de patrimoine CIBC<br><br>
Bonjour [Nom du client],<br><br>
Le bénéfice a augmenté sur un an, mais les charges ont progressé plus vite que les produits depuis le T3. Nous pourrons revoir nos hypothèses après la Journée des investisseurs.<br><br>
[Votre nom]<br><br>
<em>Cette communication est fournie à des fins éducatives et ne constitue pas un conseil de placement personnalisé.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copier le courriel</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Profils de clients à cibler</div>
<p><strong>Investisseurs dans les banques.</strong> Actionnaires qui comparent la croissance en gestion de patrimoine et la qualité du crédit.</p><p><strong>Employés qui détiennent des actions de leur banque.</strong> Investisseurs exposés à un même émetteur dans leur emploi et leur portefeuille.</p><p><strong>Investisseurs axés sur le revenu.</strong> Clients qui détiennent des banques directement et par l’intermédiaire de fonds.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Question d’ouverture</div>
<div class="script-box">Votre scénario de bénéfice tient-il aux charges actuelles si les produits de gestion de patrimoine stagnent?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Proposition de valeur</div>
<p>Une revue du portefeuille permet de relier les chiffres publiés aux positions et de voir quelles hypothèses sur les charges ou les honoraires comptent le plus.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Questions à poser</div>
<div class="checklist-item">Quelle exposition s’ajoute à vos positions directes dans les fonds?</div><div class="checklist-item">Quel secteur soutient votre scénario à la valorisation actuelle?</div><div class="checklist-item">Quelles charges supposez-vous au prochain trimestre?</div><div class="checklist-item">Quelle donnée de la Journée des investisseurs vous ferait réviser le scénario?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Courriel de prospection</div>
<div class="email-box" id="prospect-email">
<strong>Objet</strong> — Le seuil de produits en gestion de patrimoine à la CIBC<br><br>
Bonjour [Nom du prospect],<br><br>
Je peux vous montrer comment le calcul relie la croissance annuelle et les charges du dernier trimestre, puis revoir avec vous l’exposition de votre portefeuille aux banques canadiennes.<br><br>
[Votre nom]<br><br>
<em>Cette communication est fournie à des fins éducatives et ne constitue pas un conseil de placement personnalisé.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copier le courriel</button>
</div>',
  '[{"value": "−22 M$", "label": "Variation séquentielle présentée avant provisions"}, {"value": "−1 M$", "label": "Variation des produits canadiens"}, {"value": "+31 M$", "label": "Variation des charges autres que d’intérêts"}, {"value": "1,556 G$", "label": "Seuil de produits aux charges du T4"}]',
  'market-176.jpg',
  'Photo d’illustration d’un bureau de gestion de patrimoine après les heures de travail. Le niveau des charges fixe le seuil à atteindre même lorsque les produits canadiens stagnent.',
  3,
  '2026-12-03T09:58:28',
  'entity:cibc,theme:bank-earnings,theme:wealth-management,theme:operating-leverage',
  1,
  'Banque CIBC, résultats du T4 et de l’exercice 2026, 3 décembre, p. 6 https://www.cibc.com/content/dam/cibc-public-assets/about-cibc/investor-relations/pdfs/quarterly-results/2026/q426newsrelease-en.pdf#page=7; Banque CIBC, information financière supplémentaire retraitée du T3 2026, p. 9 https://www.cibc.com/content/dam/cibc-public-assets/about-cibc/investor-relations/pdfs/quarterly-results/2026/q326financials-restated-en.pdf#page=9; Banque CIBC, avis aux médias, 5 novembre https://cibc.mediaroom.com/2026-11-05-Media-Advisory-CIBC-to-Announce-Fourth-Quarter-2026-Results-on-December-3,-2026; Banque CIBC, Relations avec les investisseurs, calendrier 2026 https://www.cibc.com/en/about-cibc/investor-relations.html',
  '2026/12/03/cibc-wealth-pre-provision-cost-hurdle'
);

