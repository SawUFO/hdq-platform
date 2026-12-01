INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/01/meme-versement-hypothecaire-options-renouvellement',
  'behaviour',
  'article',
  'Même versement hypothécaire, options de renouvellement différentes',
  'Sur un prêt non assuré de 480 000 $, un écart d’évaluation de 40 000 $ peut imposer un remboursement de 16 000 $ pour permettre un transfert conventionnel comparable. Prolonger l’amortissement soulève une autre question d’admissibilité.',
  '<ul>
<li><strong>Le versement est identique.</strong><span> Un solde de 480 000 $ à 4,75 % sur 20 ans coûte environ 3 090 $ par mois dans les deux cas.</span></li>
<li><strong>L’évaluation change les possibilités de transfert.</strong><span> À 620 000 $, le rapport prêt-valeur est de 77,4 %. À 580 000 $, il atteint 82,8 %.</span></li>
<li><strong>L’évaluation la plus basse peut exiger 16 000 $ de liquidités.</strong><span> Dans cet exemple, c’est le montant nécessaire pour ramener le rapport à 80 %, avant les frais.</span></li>
<li><strong>Une prolongation de l’amortissement entraîne une nouvelle décision.</strong><span> Passer de 20 à 25 ans fait perdre l’exemption du BSIF pour un transfert direct, même si l’évaluation suffit.</span></li>
<li><strong>Vérifier si l’offre peut être financée.</strong><span> Demander quel prêteur accepterait ce solde et ces modalités, et s’il faut une assurance ou une nouvelle décision de crédit.</span></li>
</ul>',
  '<p>Deux emprunteurs qui ont le même solde hypothécaire peuvent recevoir la même lettre de renouvellement. Le versement mensuel augmente d’environ 491 $ dans les deux cas. Le premier dispose d’un taux concurrent crédible à présenter à son prêteur. Le second pourrait devoir verser 16 000 $ sur son prêt pour que le prêteur concurrent accepte le dossier. Une simple comparaison des versements ne révèle pas cet écart.</p>
<p>Cette distinction prend de l’importance avec le renouvellement des prêts contractés pendant la pandémie. En novembre, des chercheurs de la Banque du Canada et du BSIF ont estimé qu’environ 5 % des prêts à renouveler en 2027 au Canada et 10 % à Toronto pourraient cumuler un rapport prêt-valeur supérieur à 80 % et un ratio du service de la dette supérieur aux limites des prêts assurés. À Toronto, ces prêts représenteraient environ 15 % des soldes à renouveler. Les chercheurs présentent le groupe exposé comme une limite supérieure fondée sur des hypothèses de prix et de taux. Le prêteur doit évaluer le revenu, l’immeuble et le prêt du demandeur.</p>
<h2>L’évaluation change les options</h2>
<p>HDQ a comparé deux prêts non assurés fictifs de 480 000 $ auxquels il reste 20 ans. Leur taux passe de 2,75 % à 4,75 % au renouvellement et leur paiement d’environ 2 599 $ à 3 090 $. À 620 000 $, le solde se situe 16 000 $ sous 80 % de la valeur estimée. À 580 000 $, il dépasse ce seuil de 16 000 $. La valeur charnière est de 600 000 $. Chaque variation de 10 000 $ de l’évaluation déplace le montant finançable à 80 % de 8 000 $.</p>
<p>Chez un prêteur concurrent, à un taux hypothétique de 4,50 % sur 20 ans, le solde entier coûte environ 3 026 $ par mois, soit 64 $ de moins avant frais. À ce rythme, il faut un peu plus de neuf mois pour récupérer 600 $ de frais non remboursés. Avec l’évaluation la plus basse, le versement descend à environ 2 925 $ après un remboursement de 16 000 $, qui ramène le solde à 464 000 $. Une partie de l’écart de 165 $ par mois vient des liquidités investies dans la propriété.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:10px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">Un même solde de part et d’autre du seuil de 80 %</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Scénarios de renouvellement de prêts non assurés · dollars canadiens</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function(){
  const script = document.currentScript;
  const ns = "http://www.w3.org/2000/svg";
  const c = {"title": "Un même solde de part et d’autre du seuil de 80 %", "sub": "Scénarios de renouvellement de prêts non assurés · dollars canadiens", "unit": "k$", "labels": ["Évaluation de 620 000 $", "Évaluation de 580 000 $"], "values": [16, -16], "shown": ["+16 000 $", "−16 000 $"], "max": 20, "mode": "signed", "focus": 1, "source": "Calculs de HDQ. Écart entre 80 % de la valeur estimée et le solde de 480 000 $. Une valeur positive indique la marge disponible. Une valeur négative indique les liquidités nécessaires selon le scénario conventionnel."};
  const colours = {
    ink:"#4A5568", label:"#56585B", grid:"#D0D0D0", gold:"#E8A825",
    navy:"#1A3560", green:"#397955", red:"#8A3030", white:"#FFFFFF"
  };
  const left = 226, right = 590, top = 19, gap = 30;
  const height = top + c.labels.length * gap + 29;
  const signed = c.mode === "signed";
  const min = signed ? -c.max : 0;
  const x = value => left + (value - min) * (right-left) / (c.max - min);
  const y = index => top + 15 + index * gap;
  const zero = x(0);
  function el(tag, attrs, label) {
    const node = document.createElementNS(ns, tag);
    Object.entries(attrs).forEach(([key,value]) => node.setAttribute(key,value));
    if (label !== undefined) node.textContent = label;
    return node;
  }
  const svg = el("svg", {
    viewBox:"0 0 680 " + height, width:"100%", role:"img",
    "aria-label":c.title + ". " + c.labels.map((label,i) => label + " " + c.shown[i]).join(". ")
  });
  svg.append(el("rect", {x:0,y:0,width:680,height,fill:colours.white}));
  const ticks = signed ? [-c.max, -c.max/2, 0, c.max/2, c.max] : [0,c.max/4,c.max/2,3*c.max/4,c.max];
  ticks.forEach(tick => {
    svg.append(el("line", {x1:x(tick),y1:top,x2:x(tick),y2:height-26,stroke:colours.grid,
      "stroke-width":tick===0 ? 1 : .65}));
    svg.append(el("text", {x:x(tick),y:height-9,"text-anchor":"middle","font-size":10,fill:colours.label},
      tick.toLocaleString("fr-CA",{maximumFractionDigits:3})));
  });
  svg.append(el("text", {x:right+32,y:height-9,"font-size":10,fill:colours.label}, c.unit));
  if (c.reference !== undefined) {
    const refX = x(c.reference);
    svg.append(el("line",{x1:refX,x2:refX,y1:top,y2:height-26,stroke:colours.ink,
      "stroke-width":1.1,"stroke-dasharray":"4 3"}));
    svg.append(el("text",{x:refX,y:12,"text-anchor":"middle","font-size":10,fill:colours.ink},"Seuil de distribution"));
  }
  c.labels.forEach((label, i) => {
    const value = c.values[i], px = x(value), py = y(i), focus = i === c.focus;
    const colour = signed ? (value < 0 ? colours.red : colours.green) :
      (c.reference !== undefined ? (value < c.reference ? colours.red : colours.green) :
      (i % 2 === 0 ? colours.navy : colours.ink));
    svg.append(el("text",{x:left-14,y:py+4,"text-anchor":"end","font-size":12,fill:colours.ink}, label));
    if (value === 0) {
      svg.append(el("circle",{cx:zero,cy:py,r:2.2,fill:colour}));
    } else {
      svg.append(el("rect",{x:Math.min(zero,px),y:py-4,width:Math.abs(px-zero),height:8,rx:1,
        fill:colour,"fill-opacity":focus ? 1 : .81}));
    }
    const w = Math.max(40,c.shown[i].length*6.2+13);
    const tx = px+7;
    if (focus || c.reference !== undefined) {
      svg.append(el("rect",{x:tx,y:py-8,width:w,height:16,rx:3,fill:focus ? colours.gold : colours.white}));
    }
    svg.append(el("text",{x:tx+(focus ? w/2 : 2),y:py+4,"text-anchor":focus ? "middle" : "start",
      "font-size":11,"font-weight":focus ? 700 : 600,fill:colours.ink},c.shown[i]));
  });
  script.parentNode.append(svg);
})();
</script>
</div>
<div style="padding:5px 14px 12px;font-size:11px;color:#56585B;">Calculs de HDQ. Écart entre 80 % de la valeur estimée et le solde de 480 000 $. Une valeur positive indique la marge disponible. Une valeur négative indique les liquidités nécessaires selon le scénario conventionnel.</div>
</div>
</div>
<h2>La question à poser avant de comparer les taux</h2>
<p>En novembre 2024, le BSIF a cessé de prescrire un taux admissible minimal pour les transferts directs admissibles de prêts autonomes non assurés entre institutions fédérales au renouvellement. Le solde et la période d’amortissement contractuelle restante demeurent généralement les mêmes, sous réserve du traitement limité des frais de transaction. Le prêteur qui reçoit le dossier doit toujours l’évaluer. L’Agence de la consommation en matière financière du Canada signale aussi les coûts et délais possibles liés à l’évaluation, à la mainlevée, à l’inscription et à une garantie subsidiaire.</p>
<p>L’assurance peut ouvrir une autre voie. Le guide de CMLS sur le transfert d’un prêt avec garantie subsidiaire prévoit des possibilités au-delà de 80 % lorsqu’une assurance admissible existe déjà ou lorsque le prêt non assuré reçoit une réponse positive quant à son assurabilité. Le guide exige une évaluation pour les transferts non assurables, avec remboursement conditionnel au financement. Les 16 000 $ illustrent le besoin de liquidités dans le scénario conventionnel sans assurance. Les conditions varient selon le prêteur.</p>
<p>Un ménage qui cherche surtout à réduire son versement doit comparer les amortissements à part. À 4,50 %, faire passer le solde de 480 000 $ de 20 à 25 ans réduit le versement d’environ 3 026 $ à 2 657 $. La prolongation fait perdre l’exemption applicable au transfert direct. Il faut vérifier l’admissibilité aux nouvelles modalités et comparer les coûts.</p>
<p>Au même taux de 4,50 %, sur un terme hypothétique de trois ans, le calendrier de 25 ans libère environ 369 $ par mois, mais laisse un solde d’environ 446 428 $, contre 432 232 $ sur 20 ans. Un allègement de quelque 13 294 $ des versements s’accompagne d’environ 14 196 $ de capital remboursé en moins et de 902 $ d’intérêts en plus. Le calcul suppose des versements mensuels, une capitalisation semestrielle et aucun remboursement anticipé.</p>
<p>Le conseiller peut commencer quelques mois avant l’échéance pour vérifier la garantie, déterminer quelle évaluation retiendrait le prêteur et confirmer les modalités qu’il accepterait de financer. Il peut ensuite chiffrer les frais et les liquidités que le ménage conserverait après un éventuel remboursement. Une offre que le ménage peut réellement accepter lui donne un levier de négociation.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www.bankofcanada.ca/wp-content/uploads/2026/11/sap2026-58.pdf">Banque du Canada, document d’analyse du personnel 2026-58, 25 nov. 2026</a></li>
<li><a href="https://www.osfi-bsif.gc.ca/en/guidance/guidance-library/osfi-exempts-uninsured-mortgage-straight-switches-prescribed-mqr-implements-portfolio-lti-limits">BSIF, lettre sur les transferts directs non assurés, 21 nov. 2024</a></li>
<li><a href="https://www.cmls.ca/brokers/download-resource?id=63">CMLS, programme de transfert sans frais avec garantie subsidiaire</a></li>
<li><a href="https://www.canada.ca/en/financial-consumer-agency/services/mortgages/renew-mortgage.html">ACFC, renouveler votre hypothèque</a></li>
</ul>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Ce que ressentent les clients</div>
<p>Les propriétaires peuvent prendre un taux annoncé pour une véritable solution de rechange, surtout s’ils anticipent depuis des mois une hausse de leur versement.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Quoi dire</div>
<div class="script-box">Vérifions quels prêteurs pourraient financer votre solde aux modalités actuelles avant de comparer les taux annoncés.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Qui est concerné</div>
<p>Prioriser les renouvellements de 2027 après un achat récent, lorsque les réserves sont faibles, en présence d’une garantie subsidiaire ou si une prolongation de l’amortissement est envisagée.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Points à vérifier</div>
<div class="checklist-item">Confirmer l’échéance, le solde et l’amortissement contractuel restant.</div>
<div class="checklist-item">Demander au prêteur pressenti quelle évaluation il utiliserait et s’il exige une assurance.</div>
<div class="checklist-item">Détailler les frais de transfert et vérifier les réserves après tout remboursement.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Modèle de courriel de suivi</div>
<div class="email-box" id="respond-email">
<strong>Objet</strong> Options de renouvellement et de transfert<br><br>
Bonjour [Prénom],<br><br>
Avant l’échéance, vérifions le solde, l’amortissement restant, l’inscription hypothécaire et l’évaluation probable. Nous pourrons comparer les offres accessibles et les liquidités nécessaires pour chacune.<br><br>
[Votre nom]<br><br>
<em>Ce message est fourni à titre informatif.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copier le courriel</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Profils de clients à cibler</div>
<p>Ménages qui renouvelleront en 2027, surtout après un achat récent, une baisse locale des prix ou lorsqu’il faut réduire les versements.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Pour amorcer la discussion</div>
<div class="script-box">Deux emprunteurs peuvent recevoir la même offre de renouvellement et disposer d’une marge de négociation différente. Voyons quelles options seraient réalisables dans votre cas.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Valeur ajoutée</div>
<p>Comparer l’admissibilité, le versement et les liquidités avant le renouvellement.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Questions à poser</div>
<div class="checklist-item">Quand votre prêt vient-il à échéance?</div>
<div class="checklist-item">Cherchez-vous un versement moins élevé ou un taux plus bas?</div>
<div class="checklist-item">Votre propriété garantit-elle aussi un autre emprunt?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Modèle de courriel de prospection</div>
<div class="email-box" id="prospect-email">
<strong>Objet</strong> Vérification avant de comparer les taux<br><br>
Bonjour [Prénom],<br><br>
Si votre prêt arrive à échéance l’an prochain, je peux vous aider à réunir le solde, l’évaluation et les chiffres des frais et versements pour comparer les options avec votre prêteur ou votre courtier hypothécaire.<br><br>
[Votre nom]<br><br>
<em>Ce message est fourni à titre informatif.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copier le courriel</button>
</div>',
  '[{"value":"600 000 $","label":"Évaluation correspondant à un rapport prêt-valeur de 80 %"},{"value":"16 000 $","label":"Remboursement requis dans le scénario d’évaluation basse"},{"value":"491 $","label":"Hausse mensuelle du versement dans les deux cas"},{"value":"10 %","label":"Part des renouvellements à Toronto cumulant les deux pressions en 2027 selon le modèle"}]',
  'behaviour-174.jpg',
  'Deux entrées voisines en brique illustrent les avenues différentes qui s’offrent à des emprunteurs aux dossiers semblables.',
  4,
  '2026-12-01T07:33:45',
  'entity:bank-of-canada,entity:osfi,theme:mortgage-renewal,theme:household-liquidity',
  1,
  'Banque du Canada, document d’analyse du personnel 2026-58, 25 nov. 2026; BSIF, lettre sur les transferts directs non assurés, 21 nov. 2024; CMLS, programme de transfert sans frais avec garantie subsidiaire; ACFC, renouveler votre hypothèque',
  '2026/12/01/same-mortgage-payment-different-renewal-options'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/01/vmo-distribution-speciale-date-de-reference-prix-de-base',
  'tax',
  'article',
  'Même FNB, mais un seul client doit ajouter 5 045 $ à son prix de base',
  'La distribution spéciale de novembre de VMO montre pourquoi une position actuelle et une estimation de fin d’année peuvent laisser passer un gain déclaré. Tout dépend des parts détenues à la date de référence du 20 novembre.',
  '<ul>
<li><strong>La distribution déclarée et l’estimation annuelle sont distinctes.</strong><span> L’estimation du 18 novembre renvoie à la distribution spéciale dans une note sans en chiffrer le montant sur la ligne de VMO.</span></li>
<li><strong>La date de référence est le 20 novembre.</strong><span> Un porteur de 1 000 parts admissibles à cette date reçoit la distribution. Un acheteur arrivé après n’y a pas droit.</span></li>
<li><strong>L’ajustement est de 5 045,12 $ pour 1 000 parts.</strong><span> Vanguard regroupe les parts réinvesties de sorte que le nombre de parts reste le même.</span></li>
<li><strong>Un versement distinct de 795,72 $ apparaît aussi.</strong><span> Rapprocher séparément l’encaissement et le gain réinvesti, puis vérifier le traitement fiscal définitif.</span></li>
<li><strong>Rapprocher les transactions à chaque distribution.</strong><span> Vérifier les droits à la date de référence, puis les facteurs fiscaux de l’émetteur et le feuillet T3.</span></li>
</ul>',
  '<p>Le 30 novembre, un conseiller peut voir dans deux comptes imposables le même FNB de Vanguard, 1 000 parts dans chacun et le même cours. Il faut pourtant inscrire 5 045,12 $ de gains en capital réinvestis dans un seul de ces comptes. L’historique des opérations explique l’écart. Il échappe à la fois au relevé des positions et à la ligne principale de l’estimation de fin d’année de l’émetteur.</p>
<p>Le 13 novembre, Vanguard a déclaré une distribution spéciale de gains en capital réinvestis de 5,04512 $ par part du Vanguard Global Momentum Factor ETF (VMO) et un revenu de 0,79572 $ par part. La date de référence était le 20 novembre et le paiement était prévu le 27 novembre. Les gains devaient être réinvestis et les parts immédiatement regroupées.</p>
<h2>Reconstituer les droits à la distribution</h2>
<p>HDQ a comparé deux comptes imposables fictifs qui détenaient chacun 1 000 parts à la fin de novembre. Le premier en détenait déjà 1 000 à la date de référence. Le deuxième les a toutes achetées par la suite. Selon les modalités déclarées, le premier reçoit 5 045,12 $ de gains réinvestis et 795,72 $ de revenu distinct. Le deuxième ne reçoit ni l’un ni l’autre. Les 5 045,12 $ représentent la distribution brute de gains, avant calcul de l’impôt.</p>
<p>Si les facteurs fiscaux définitifs confirment le montant déclaré et qu’aucun autre ajustement ne le compense, le premier client augmente de 5 045,12 $ le prix de base rajusté (PBR) de ses parts. Il traite à part le versement de 795,72 $. L’annonce ne justifie pas l’ajout automatique de ce revenu au PBR. Le regroupement laisse 1 000 parts au compte. Un registre qui ne repère que les nouvelles parts peut donc manquer l’ajustement.</p>
<p>L’erreur change d’effet avec le temps. Avant une vente, l’omission peut sous-estimer les gains de l’année. À la vente, un PBR trop faible peut surestimer le gain ou sous-estimer la perte du montant de l’ajustement omis, toutes choses égales par ailleurs. La réception du feuillet T3 ne confirme pas à elle seule que le registre du PBR a été mis à jour.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:10px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">Droits rattachés à chaque position de 1 000 parts</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Distribution spéciale de novembre · admissibilité à la date de référence</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function(){
  const script = document.currentScript;
  const ns = "http://www.w3.org/2000/svg";
  const c = {"title": "Droits rattachés à chaque position de 1 000 parts", "sub": "Distribution spéciale de novembre · admissibilité à la date de référence", "unit": "$ CA", "labels": ["Détenues : gains en capital", "Détenues : revenu", "Achetées après : gains", "Achetées après : revenu"], "values": [5045.12, 795.72, 0, 0], "shown": ["5 045,12 $", "795,72 $", "0 $", "0 $"], "max": 6000, "mode": "absolute", "focus": 0, "source": "Vanguard, 13 nov. 2026. HDQ multiplie les montants déclarés par 1 000 parts admissibles. Le versement distinct figure aux côtés des gains réinvestis. Les facteurs fiscaux définitifs régissent la déclaration."};
  const colours = {
    ink:"#4A5568", label:"#56585B", grid:"#D0D0D0", gold:"#E8A825",
    navy:"#1A3560", green:"#397955", red:"#8A3030", white:"#FFFFFF"
  };
  const left = 226, right = 590, top = 19, gap = 30;
  const height = top + c.labels.length * gap + 29;
  const signed = c.mode === "signed";
  const min = signed ? -c.max : 0;
  const x = value => left + (value - min) * (right-left) / (c.max - min);
  const y = index => top + 15 + index * gap;
  const zero = x(0);
  function el(tag, attrs, label) {
    const node = document.createElementNS(ns, tag);
    Object.entries(attrs).forEach(([key,value]) => node.setAttribute(key,value));
    if (label !== undefined) node.textContent = label;
    return node;
  }
  const svg = el("svg", {
    viewBox:"0 0 680 " + height, width:"100%", role:"img",
    "aria-label":c.title + ". " + c.labels.map((label,i) => label + " " + c.shown[i]).join(". ")
  });
  svg.append(el("rect", {x:0,y:0,width:680,height,fill:colours.white}));
  const ticks = signed ? [-c.max, -c.max/2, 0, c.max/2, c.max] : [0,c.max/4,c.max/2,3*c.max/4,c.max];
  ticks.forEach(tick => {
    svg.append(el("line", {x1:x(tick),y1:top,x2:x(tick),y2:height-26,stroke:colours.grid,
      "stroke-width":tick===0 ? 1 : .65}));
    svg.append(el("text", {x:x(tick),y:height-9,"text-anchor":"middle","font-size":10,fill:colours.label},
      tick.toLocaleString("fr-CA",{maximumFractionDigits:3})));
  });
  svg.append(el("text", {x:right+32,y:height-9,"font-size":10,fill:colours.label}, c.unit));
  if (c.reference !== undefined) {
    const refX = x(c.reference);
    svg.append(el("line",{x1:refX,x2:refX,y1:top,y2:height-26,stroke:colours.ink,
      "stroke-width":1.1,"stroke-dasharray":"4 3"}));
    svg.append(el("text",{x:refX,y:12,"text-anchor":"middle","font-size":10,fill:colours.ink},"Seuil de distribution"));
  }
  c.labels.forEach((label, i) => {
    const value = c.values[i], px = x(value), py = y(i), focus = i === c.focus;
    const colour = signed ? (value < 0 ? colours.red : colours.green) :
      (c.reference !== undefined ? (value < c.reference ? colours.red : colours.green) :
      (i % 2 === 0 ? colours.navy : colours.ink));
    svg.append(el("text",{x:left-14,y:py+4,"text-anchor":"end","font-size":12,fill:colours.ink}, label));
    if (value === 0) {
      svg.append(el("circle",{cx:zero,cy:py,r:2.2,fill:colour}));
    } else {
      svg.append(el("rect",{x:Math.min(zero,px),y:py-4,width:Math.abs(px-zero),height:8,rx:1,
        fill:colour,"fill-opacity":focus ? 1 : .81}));
    }
    const w = Math.max(40,c.shown[i].length*6.2+13);
    const tx = px+7;
    if (focus || c.reference !== undefined) {
      svg.append(el("rect",{x:tx,y:py-8,width:w,height:16,rx:3,fill:focus ? colours.gold : colours.white}));
    }
    svg.append(el("text",{x:tx+(focus ? w/2 : 2),y:py+4,"text-anchor":focus ? "middle" : "start",
      "font-size":11,"font-weight":focus ? 700 : 600,fill:colours.ink},c.shown[i]));
  });
  script.parentNode.append(svg);
})();
</script>
</div>
<div style="padding:5px 14px 12px;font-size:11px;color:#56585B;">Vanguard, 13 nov. 2026. HDQ multiplie les montants déclarés par 1 000 parts admissibles. Le versement distinct figure aux côtés des gains réinvestis. Les facteurs fiscaux définitifs régissent la déclaration.</div>
</div>
</div>
<h2>La note de bas de page mène au deuxième document</h2>
<p>L’estimation annuelle du 18 novembre présente trois astérisques sur la ligne VMO et renvoie à la distribution spéciale. Le communiqué du 13 novembre et l’historique du compte donnent les montants et le nombre de parts admissibles. L’estimation définit aussi son périmètre séparément des distributions courantes et spéciales. Un bon rapprochement doit suivre ce renvoi même quand la position actuelle et le montant de la ligne principale ne changent pas.</p>
<p>Chez Vanguard, les lignes VDY et VRE comportent des chiffres dans le tableau annuel, et l’annonce du 13 novembre mentionne aussi des distributions pour ces fonds. Le 25 novembre, BlackRock a de son côté présenté les gains annuels non versés en espèces séparément des versements périodiques. Ces documents permettent d’établir le périmètre des annonces. Ils ne permettent pas de mesurer la fréquence des omissions chez les dépositaires.</p>
<p>Consigner le symbole, l’identifiant de la distribution, la date de référence, les parts admissibles, les espèces et le montant réinvesti. Pour une opération proche de la date de référence, vérifier les positions réglées ou le registre des droits du dépositaire. Confirmer le traitement définitif, y compris tout remboursement de capital, avec les facteurs fiscaux et les feuillets. Pour des biens identiques détenus dans plusieurs comptes imposables, appliquer au besoin la méthode du coût moyen du contribuable.</p>
<p>Supposons que le premier contribuable achète 1 000 autres parts identiques dans un second compte imposable après la date de référence. Réparti sur 2 000 parts, le réinvestissement de novembre relève le coût moyen de 2,52256 $ par part. La vente ultérieure de 500 parts réduit donc le gain calculé de 1 261,28 $ au titre de cette distribution, quel que soit le compte de vente, sans autre changement du PBR. Pour un ensemble ne comptant que 1 000 parts, la même vente reconnaîtrait 2 522,56 $ de l’ajustement.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www.vanguard.ca/content/dam/intl/americas/canada/en/documents/TSX-VIC_Press-Release_November-13-2026-Distributions-English.pdf">Vanguard, distribution spéciale de novembre, 13 nov. 2026</a></li>
<li><a href="https://www.vanguard.ca/content/dam/intl/americas/canada/en/documents/NOV-18-2026-ENG-VIC-ETF-Estimated-Year-end-Capital-Gains.pdf">Vanguard, estimation de fin d’année des gains en capital des FNB, 18 nov. 2026</a></li>
<li><a href="https://www.blackrock.com/ca/investors/en/literature/press-release/pr-2026-11-25-en.pdf">BlackRock Canada, estimation des gains en capital annuels réinvestis, 25 nov. 2026</a></li>
<li><a href="https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/about-your-tax-return/tax-return/completing-a-tax-return/personal-income/line-12700-capital-gains/completing-schedule-3/tax-treatment-mutual-funds.html">ARC, traitement fiscal des fonds communs de placement</a></li>
<li><a href="https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/about-your-tax-return/tax-return/completing-a-tax-return/personal-income/line-12700-capital-gains/special-rules-other-transactions.html">ARC, Biens identiques</a></li>
</ul>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Ce que ressentent les clients</div>
<p>Un client peut s’étonner d’avoir un gain imposable alors que son nombre de parts est stable et que le dépôt en espèces est bien moindre.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Quoi dire</div>
<div class="script-box">Rapprochons les parts admissibles à la date de référence et les deux composantes de la distribution avant d’estimer le gain annuel.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Qui est concerné</div>
<p>Porteurs de FNB en compte imposable ayant effectué des opérations en novembre, transféré un compte ou tenu eux-mêmes leur registre du PBR.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Points à vérifier</div>
<div class="checklist-item">Obtenir les droits à la date de référence et la trace du paiement du 27 novembre.</div>
<div class="checklist-item">Inscrire séparément les gains réinvestis et les espèces reçues.</div>
<div class="checklist-item">Valider les facteurs fiscaux définitifs, le T3 et le PBR moyen avec la personne qui prépare la déclaration.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Modèle de courriel de suivi</div>
<div class="email-box" id="respond-email">
<strong>Objet</strong> Rapprochement de votre distribution de FNB de novembre<br><br>
Bonjour [Prénom],<br><br>
Je vérifie la distribution spéciale à partir des parts que vous déteniez à la date de référence. Nous pourrons rapprocher le montant reçu et la somme distincte qui pourrait rajuster votre prix de base.<br><br>
[Votre nom]<br><br>
<em>Ce message est fourni à titre informatif.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copier le courriel</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Profils de clients à cibler</div>
<p>Investisseurs autonomes en FNB, nouveaux clients qui transfèrent des biens imposables et ménages qui détiennent des placements sur plusieurs plateformes.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Pour amorcer la discussion</div>
<div class="script-box">Le relevé peut indiquer le même nombre de parts après une distribution imposable. Un rapprochement permet de vérifier si le registre tient compte de ce qui s’est passé.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Valeur ajoutée</div>
<p>Relier l’avis de l’émetteur, l’historique des transferts et les dossiers fiscaux avant de vendre la position.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Questions à poser</div>
<div class="checklist-item">Avez-vous négocié VMO autour du 20 novembre?</div>
<div class="checklist-item">Suivez-vous le PBR moyen pour toutes vos plateformes?</div>
<div class="checklist-item">Qui rapprochera les feuillets définitifs et les facteurs fiscaux de l’émetteur?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Modèle de courriel de prospection</div>
<div class="email-box" id="prospect-email">
<strong>Objet</strong> Vérification du prix de base de vos FNB<br><br>
Bonjour [Prénom],<br><br>
Je peux vous aider à rapprocher les distributions de l’émetteur et votre historique de détention afin de fournir un dossier complet à la personne qui prépare votre déclaration.<br><br>
[Votre nom]<br><br>
<em>Ce message est fourni à titre informatif.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copier le courriel</button>
</div>',
  '[{"value":"5,04512 $","label":"Gains réinvestis déclarés par part admissible"},{"value":"5 045,12 $","label":"Ajustement illustratif du PBR pour 1 000 parts"},{"value":"795,72 $","label":"Versement distinct pour 1 000 parts admissibles"},{"value":"20 nov.","label":"Date de référence de la distribution spéciale"}]',
  'tax-174.jpg',
  'Une couche translucide sur l’un de deux tapis identiques illustre comment la date de détention peut changer le prix de base.',
  4,
  '2026-12-01T07:35:45',
  'entity:vanguard,entity:vmo,entity:cra,theme:etf-distributions,theme:adjusted-cost-base',
  1,
  'Vanguard, distribution spéciale de novembre, 13 nov. 2026; Vanguard, estimation de fin d’année des gains en capital des FNB, 18 nov. 2026; BlackRock Canada, estimation des gains en capital annuels réinvestis, 25 nov. 2026; ARC, traitement fiscal des fonds communs de placement; ARC, Biens identiques',
  '2026/12/01/vmo-special-distribution-record-date-cost-base'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/01/travaux-institutionnels-hausse-permis-repli',
  'economy',
  'article',
  'Les travaux institutionnels accélèrent, tandis que les permis reculent après un record porté par les hôpitaux',
  'L’investissement réel dans les bâtiments institutionnels a augmenté de 6,7 % au troisième trimestre et la valeur réelle des permis a reculé d’environ 25 %. Les chiffres de septembre au Québec montrent ce que cet écart change pour les fournisseurs.',
  '<ul>
<li><strong>Les travaux en cours ont accéléré.</strong><span> L’investissement institutionnel réel a progressé de 6,7 % au troisième trimestre, soit 400,7 millions de dollars de 2023.</span></li>
<li><strong>Les autorisations ont reculé.</strong><span> La valeur réelle des permis institutionnels a baissé de 1,5 milliard pour s’établir à 4,6 milliards de dollars.</span></li>
<li><strong>Le deuxième trimestre constituait une base inhabituelle.</strong><span> Statistique Canada a relié le record à l’Ontario, où les intentions de construction hospitalière dans la région de Toronto ont soutenu les permis.</span></li>
<li><strong>Les signaux ont divergé au Québec en septembre.</strong><span> Les travaux réalisés ont augmenté de 17,1 millions de dollars courants, tandis que les permis ont diminué de 95,5 millions.</span></li>
<li><strong>Vérifier quelle étape génère le chiffre d’affaires.</strong><span> Les contrats attribués et les travaux déjà engagés éclairent mieux le carnet de l’an prochain que le chiffre global du PIB.</span></li>
</ul>',
  '<p>Le signal le plus fort de la construction dans le PIB canadien du troisième trimestre concerne des travaux déjà en cours. L’investissement des administrations publiques en bâtiments non résidentiels a augmenté de 7,9 %, porté en bonne partie par les bâtiments institutionnels en Ontario et au Québec. Les publications sur la construction et les permis livrent un portrait différent des nouvelles autorisations.</p>
<p>Selon l’enquête sur la construction de bâtiments de Statistique Canada, l’investissement institutionnel réel a augmenté de 400,7 millions de dollars, ou 6,7 %. La valeur réelle des permis a reculé de 1,5 milliard pour s’établir à 4,6 milliards, environ 25 % de moins que les 6,1 milliards arrondis du trimestre précédent. Les deux comparaisons sont en dollars de 2023 et portent sur des étapes différentes. Soustraire les montants ne donne aucune mesure valide.</p>
<p>Les chiffres sont aussi liés par leur méthode de calcul. Statistique Canada utilise les permis comme source principale de son estimation de l’investissement et répartit la valeur de chaque projet sur sa durée de construction estimée, en tenant compte des coûts absents du permis. L’écart peut donc tenir en partie au passage d’une grosse autorisation consignée sur un mois à des travaux estimés sur plusieurs mois. Les factures ou les étapes d’approvisionnement observées indépendamment peuvent corroborer l’estimation de la demande actuelle.</p>
<h2>Une comparaison avec un trimestre record</h2>
<p>Dans sa publication d’août sur les permis de juin, Statistique Canada a attribué le record institutionnel du deuxième trimestre à l’Ontario et cité les intentions de construction hospitalière dans la région métropolitaine de Toronto. Une grande autorisation entre dans les statistiques à son enregistrement, tandis que les travaux correspondants peuvent soutenir les dépenses pendant plusieurs trimestres. Le recul des nouvelles autorisations peut coïncider avec l’arrivée de plus de main-d’œuvre, de matériaux et d’équipement sur les chantiers. Une base exceptionnelle peut entraîner un fort recul trimestriel sans contraction généralisée.</p>
<p>HDQ a confronté la comparaison nationale aux données provinciales de septembre. L’Ontario a contribué pour 22,3 millions de dollars et le Québec pour 17,1 millions à la hausse nominale nationale de 42,8 millions des travaux réalisés. Ensemble, les deux provinces expliquent environ 92 % de la hausse nette. Ce pourcentage tient compte de mouvements positifs ou négatifs ailleurs et ne mesure pas la part des deux provinces dans l’ensemble des travaux.</p>
<p>Le Québec présente le contraste le plus marqué. Les travaux y ont progressé de 17,1 millions de dollars en septembre, tandis que la valeur des permis institutionnels a reculé de 95,5 millions, la plus forte baisse provinciale du mois selon Statistique Canada. Les deux variations mensuelles sont en dollars courants. La demande estimée sur les chantiers existants et la valeur des nouvelles autorisations ont évolué en sens inverse.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:10px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">Les travaux institutionnels progressent et les autorisations reculent</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Canada · troisième trimestre de 2026 par rapport au deuxième · dollars constants de 2023</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function(){
  const script = document.currentScript;
  const ns = "http://www.w3.org/2000/svg";
  const c = {"title": "Les travaux institutionnels progressent et les autorisations reculent", "sub": "Canada · troisième trimestre de 2026 par rapport au deuxième · dollars constants de 2023", "unit": "%", "labels": ["Travaux réalisés", "Valeur des permis"], "values": [6.7, -24.6], "shown": ["+6,7 %", "≈−25 %"], "max": 30, "mode": "signed", "focus": 1, "source": "Statistique Canada, 12 et 19 nov. 2026. Variation des permis calculée à partir des montants arrondis de 6,1 et 4,6 G$. Les mesures portent sur des étapes distinctes et ne s’additionnent pas."};
  const colours = {
    ink:"#4A5568", label:"#56585B", grid:"#D0D0D0", gold:"#E8A825",
    navy:"#1A3560", green:"#397955", red:"#8A3030", white:"#FFFFFF"
  };
  const left = 226, right = 590, top = 19, gap = 30;
  const height = top + c.labels.length * gap + 29;
  const signed = c.mode === "signed";
  const min = signed ? -c.max : 0;
  const x = value => left + (value - min) * (right-left) / (c.max - min);
  const y = index => top + 15 + index * gap;
  const zero = x(0);
  function el(tag, attrs, label) {
    const node = document.createElementNS(ns, tag);
    Object.entries(attrs).forEach(([key,value]) => node.setAttribute(key,value));
    if (label !== undefined) node.textContent = label;
    return node;
  }
  const svg = el("svg", {
    viewBox:"0 0 680 " + height, width:"100%", role:"img",
    "aria-label":c.title + ". " + c.labels.map((label,i) => label + " " + c.shown[i]).join(". ")
  });
  svg.append(el("rect", {x:0,y:0,width:680,height,fill:colours.white}));
  const ticks = signed ? [-c.max, -c.max/2, 0, c.max/2, c.max] : [0,c.max/4,c.max/2,3*c.max/4,c.max];
  ticks.forEach(tick => {
    svg.append(el("line", {x1:x(tick),y1:top,x2:x(tick),y2:height-26,stroke:colours.grid,
      "stroke-width":tick===0 ? 1 : .65}));
    svg.append(el("text", {x:x(tick),y:height-9,"text-anchor":"middle","font-size":10,fill:colours.label},
      tick.toLocaleString("fr-CA",{maximumFractionDigits:3})));
  });
  svg.append(el("text", {x:right+32,y:height-9,"font-size":10,fill:colours.label}, c.unit));
  if (c.reference !== undefined) {
    const refX = x(c.reference);
    svg.append(el("line",{x1:refX,x2:refX,y1:top,y2:height-26,stroke:colours.ink,
      "stroke-width":1.1,"stroke-dasharray":"4 3"}));
    svg.append(el("text",{x:refX,y:12,"text-anchor":"middle","font-size":10,fill:colours.ink},"Seuil de distribution"));
  }
  c.labels.forEach((label, i) => {
    const value = c.values[i], px = x(value), py = y(i), focus = i === c.focus;
    const colour = signed ? (value < 0 ? colours.red : colours.green) :
      (c.reference !== undefined ? (value < c.reference ? colours.red : colours.green) :
      (i % 2 === 0 ? colours.navy : colours.ink));
    svg.append(el("text",{x:left-14,y:py+4,"text-anchor":"end","font-size":12,fill:colours.ink}, label));
    if (value === 0) {
      svg.append(el("circle",{cx:zero,cy:py,r:2.2,fill:colour}));
    } else {
      svg.append(el("rect",{x:Math.min(zero,px),y:py-4,width:Math.abs(px-zero),height:8,rx:1,
        fill:colour,"fill-opacity":focus ? 1 : .81}));
    }
    const w = Math.max(40,c.shown[i].length*6.2+13);
    const tx = px+7;
    if (focus || c.reference !== undefined) {
      svg.append(el("rect",{x:tx,y:py-8,width:w,height:16,rx:3,fill:focus ? colours.gold : colours.white}));
    }
    svg.append(el("text",{x:tx+(focus ? w/2 : 2),y:py+4,"text-anchor":focus ? "middle" : "start",
      "font-size":11,"font-weight":focus ? 700 : 600,fill:colours.ink},c.shown[i]));
  });
  script.parentNode.append(svg);
})();
</script>
</div>
<div style="padding:5px 14px 12px;font-size:11px;color:#56585B;">Statistique Canada, 12 et 19 nov. 2026. Variation des permis calculée à partir des montants arrondis de 6,1 et 4,6 G$. Les mesures portent sur des étapes distinctes et ne s’additionnent pas.</div>
</div>
</div>
<h2>À quelle étape le projet génère-t-il des revenus?</h2>
<p>Pour l’entrepreneur ou la société en portefeuille qui facture des travaux déjà mobilisés, la série indique une activité estimée plus forte. Un fournisseur qui dépend de nouveaux chantiers doit vérifier la part des douze prochains mois couverte par des contrats signés et celle qui repose sur des soumissions ou des autorisations à venir.</p>
<p>Un même calendrier a des effets différents selon le métier. L’ingénierie ou l’excavation peuvent être attribuées bien avant que les systèmes de gaz médicaux, l’automatisation d’immeuble ou l’aménagement de laboratoires produisent des revenus. Il faut vérifier les lots encore à attribuer et la date à laquelle leur livraison permettrait de facturer.</p>
<p>Les publications trimestrielles ne permettent ni d’isoler la valeur des autorisations hospitalières de Toronto pour recalculer la tendance ni de relier les permis individuels aux dépenses. Les données justifient un examen des contrats appelés à remplacer les projets en cours. Elles ne permettent pas de conclure à un recul du carnet national. L’exposition dépend de la part du chiffre d’affaires liée aux chantiers actifs et de celle tributaire des prochaines attributions.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261130/dq261130a-eng.htm">Statistique Canada, PIB selon les dépenses, 30 nov. 2026</a></li>
<li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261112/dq261112a-eng.htm">Statistique Canada, permis de bâtir, 12 nov. 2026, tableau 34-10-0292-01</a></li>
<li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261119/dq261119b-eng.htm">Statistique Canada, investissement en construction de bâtiments, 19 nov. 2026, tableau 34-10-0293-01</a></li>
<li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/260812/dq260812a-eng.htm">Statistique Canada, permis de bâtir, 12 août 2026</a></li>
<li><a href="https://www23.statcan.gc.ca/imdb-bmdi/pub/5014-eng.htm">Statistique Canada, méthodologie de l’investissement en construction de bâtiments</a></li>
</ul>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Ce que ressentent les clients</div>
<p>Les fournisseurs peuvent voir des commandes solides sur certains chantiers et un calendrier de soumissions plus tranquille.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Quoi dire</div>
<div class="script-box">Distinguons les contrats déjà attribués et facturables de ceux qu’il vous reste à décrocher.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Qui est concerné</div>
<p>Métiers spécialisés et fournisseurs d’équipement liés aux chantiers institutionnels en Ontario ou au Québec, notamment ceux qui dépendent de quelques clients ou projets.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Points à vérifier</div>
<div class="checklist-item">Ventiler les ventes prévues selon les contrats signés et l’étape des soumissions.</div>
<div class="checklist-item">Confirmer les dates et les travaux restants avec l’entrepreneur général.</div>
<div class="checklist-item">Évaluer la perte ou le report du plus gros contrat encore à attribuer.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Modèle de courriel de suivi</div>
<div class="email-box" id="respond-email">
<strong>Objet</strong> Contrats institutionnels et chiffre d’affaires de l’an prochain<br><br>
Bonjour [Prénom],<br><br>
Pouvons-nous séparer dans vos prévisions la facturation des projets en cours et les contrats à venir? J’aimerais voir comment votre calendrier changerait si la plus grosse attribution était repoussée d’un trimestre.<br><br>
[Votre nom]<br><br>
<em>Ce message est fourni à titre informatif.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copier le courriel</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Profils de clients à cibler</div>
<p>Propriétaires d’entreprises de services par projet et investisseurs exposés aux chantiers hospitaliers, universitaires ou institutionnels.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Pour amorcer la discussion</div>
<div class="script-box">Les chantiers actifs peuvent tourner à plein régime alors que les nouveaux permis baissent. Votre exposition dépend de l’étape qui génère vos revenus.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Valeur ajoutée</div>
<p>Relier revenus, jalons et besoins de financement aux contrats signés avant d’extrapoler la croissance provinciale.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Questions à poser</div>
<div class="checklist-item">Quels projets soutiennent la facturation des 12 prochains mois?</div>
<div class="checklist-item">Quels lots restent à attribuer?</div>
<div class="checklist-item">Les mises en chantier prévues dépendent-elles d’un seul client ou projet?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Modèle de courriel de prospection</div>
<div class="email-box" id="prospect-email">
<strong>Objet</strong> Vérification du carnet de commandes en construction<br><br>
Bonjour [Prénom],<br><br>
Je peux vous aider à comparer les revenus adossés aux travaux déjà accordés à ceux des projets en attente d’approvisionnement, et à mesurer l’effet sur vos liquidités.<br><br>
[Votre nom]<br><br>
<em>Ce message est fourni à titre informatif.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copier le courriel</button>
</div>',
  '[{"value":"+6,7 %","label":"Investissement institutionnel réel au troisième trimestre"},{"value":"≈−25 %","label":"Valeur réelle des permis institutionnels au troisième trimestre"},{"value":"92 %","label":"Part de l’Ontario et du Québec dans la hausse nette des travaux en septembre"},{"value":"−95,5 M$","label":"Variation nominale des permis institutionnels au Québec en septembre"}]',
  'economy-174.jpg',
  'Des conduits installés et des cloisons inachevées illustrent plusieurs étapes de construction sur un même étage technique.',
  4,
  '2026-12-01T07:37:45',
  'entity:statistics-canada,theme:institutional-construction,theme:building-permits,region:ontario,region:quebec',
  1,
  'Statistique Canada, PIB selon les dépenses, 30 nov. 2026; Statistique Canada, permis de bâtir, 12 nov. 2026, tableau 34-10-0292-01; Statistique Canada, investissement en construction de bâtiments, 19 nov. 2026, tableau 34-10-0293-01; Statistique Canada, permis de bâtir, 12 août 2026; Statistique Canada, méthodologie de l’investissement en construction de bâtiments',
  '2026/12/01/institutional-construction-spending-permits-diverge'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/01/contingent-ve-chinois-neuf-unites-moins-cheres-deuxieme-periode',
  'geo',
  'article',
  'Le contingent canadien n’a compté que neuf VE chinois à 35 000 $ ou moins à l’importation depuis septembre',
  'Le tableau fédéral du 27 novembre donne une part de près de 48 % à 35 000 $ CA ou moins pour la première année. Elle tombe à 1,3 % durant la deuxième période. L’écart subsiste si l’on compare uniquement les véhicules électriques à batterie.',
  '<ul>
<li><strong>Le total fédéral masque une rupture.</strong><span> Les deux périodes totalisent 7 814 véhicules dans la tranche de prix inférieure sur 16 306 utilisations du contingent, soit environ 48 %.</span></li>
<li><strong>Presque tous sont arrivés durant la première période.</strong><span> De mars à août, 7 805 des 15 603 utilisations concernaient des véhicules de la tranche inférieure.</span></li>
<li><strong>Depuis septembre, neuf véhicules au 27 novembre.</strong><span> Ils représentent 1,3 % des 703 utilisations dans toutes les catégories publiées.</span></li>
<li><strong>La motorisation explique une partie de l’écart.</strong><span> Sans la ligne des hybrides, la tranche inférieure compte neuf véhicules sur 191, soit 4,7 %, contre 50,9 % lors de la première période.</span></li>
<li><strong>La catégorie douanière ne précise pas l’offre au détail.</strong><span> Il faut des données datées distinctes sur le prix offert par le concessionnaire et les délais de livraison.</span></li>
</ul>',
  '<p>Près de la moitié des véhicules comptés dans le contingent canadien de première année pour les véhicules électriques chinois se situaient dans la tranche de prix inférieure à l’importation, selon le tableau d’Affaires mondiales Canada du 27 novembre. Dans la deuxième période, ouverte le 1er septembre, il n’y en avait que neuf. Le total de près de 50 % peut donner l’impression que l’offre abordable a continué d’arriver alors que presque toutes les unités de la tranche inférieure sont passées durant la première période.</p>
<p>HDQ a refait le compte à partir des lignes tarifaires. La première période a enregistré 15 603 utilisations, dont 7 805 voitures particulières électriques à batterie à 35 000 $ CA ou moins. La deuxième en a enregistré 703 jusqu’au 27 novembre. Sept voitures et deux VUS ou fourgonnettes de transport de passagers électriques formaient les neuf unités de la tranche inférieure. Les deux périodes totalisent 7 814 sur 16 306, soit 47,9 %. La première a fourni plus de 99,8 % des véhicules de la tranche inférieure.</p>
<h2>L’écart subsiste sans les hybrides</h2>
<p>Une catégorie d’hybrides à plus de 35 000 $ représente 512 des 703 utilisations de la deuxième période, contre 259 sur 15 603 à la première. La comparaison brute de 50,0 % à 1,3 % pourrait donc provenir en partie d’un changement de motorisation dans les véhicules comptés.</p>
<p>Une fois cette ligne retirée, la part de la tranche inférieure parmi les véhicules électriques à batterie passe de 7 805 sur 15 344, soit 50,9 %, à neuf sur 191, soit 4,7 %. Le changement de composition modifie l’ampleur du recul. Un investisseur qui suit des concessionnaires ou des fournisseurs a donc intérêt à examiner les catégories de prix et de véhicule séparément.</p>
<p>Les utilisations recensées ne s’expliquent pas par l’épuisement du contingent. Selon l’avis 1168, le plafond de la deuxième période était de 24 500 places plus les 8 897 places inutilisées de la première, soit 33 397. Les 703 utilisations recensées représentent 2,1 % de cette capacité. Les licences restent soumises à des règles d’admissibilité et de calendrier. Cette marge ne permet pas d’établir la contrainte d’offre ni la cause du changement de composition.</p>
<p>Les fenêtres d’observation sont différentes puisque la deuxième période est en cours. Le tableau indique 603 utilisations en septembre, 83 en octobre et 17 en novembre. Le mois de novembre était incomplet, et janvier et février étaient encore à venir. Le calendrier des expéditions et les délais de déclaration peuvent changer la comparaison finale.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:10px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">La part de la tranche inférieure chute même sans les hybrides</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Utilisation du contingent déclarée au 27 novembre 2026</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function(){
  const script = document.currentScript;
  const ns = "http://www.w3.org/2000/svg";
  const c = {"title": "La part de la tranche inférieure chute même sans les hybrides", "sub": "Utilisation du contingent déclarée au 27 novembre 2026", "unit": "%", "labels": ["Période 1 : contingent entier", "Période 1 : VE à batterie", "Période 2 : contingent entier", "Période 2 : VE à batterie"], "values": [50.0224, 50.867, 1.2802, 4.712], "shown": ["50,0 %", "50,9 %", "1,3 %", "4,7 %"], "max": 60, "mode": "absolute", "focus": 3, "source": "Affaires mondiales Canada, 27 nov., 15 h HE. Tranche inférieure de 35 000 $ CA ou moins à l’importation. Deuxième période partielle, du 1er sept. au 27 nov."};
  const colours = {
    ink:"#4A5568", label:"#56585B", grid:"#D0D0D0", gold:"#E8A825",
    navy:"#1A3560", green:"#397955", red:"#8A3030", white:"#FFFFFF"
  };
  const left = 226, right = 590, top = 19, gap = 30;
  const height = top + c.labels.length * gap + 29;
  const signed = c.mode === "signed";
  const min = signed ? -c.max : 0;
  const x = value => left + (value - min) * (right-left) / (c.max - min);
  const y = index => top + 15 + index * gap;
  const zero = x(0);
  function el(tag, attrs, label) {
    const node = document.createElementNS(ns, tag);
    Object.entries(attrs).forEach(([key,value]) => node.setAttribute(key,value));
    if (label !== undefined) node.textContent = label;
    return node;
  }
  const svg = el("svg", {
    viewBox:"0 0 680 " + height, width:"100%", role:"img",
    "aria-label":c.title + ". " + c.labels.map((label,i) => label + " " + c.shown[i]).join(". ")
  });
  svg.append(el("rect", {x:0,y:0,width:680,height,fill:colours.white}));
  const ticks = signed ? [-c.max, -c.max/2, 0, c.max/2, c.max] : [0,c.max/4,c.max/2,3*c.max/4,c.max];
  ticks.forEach(tick => {
    svg.append(el("line", {x1:x(tick),y1:top,x2:x(tick),y2:height-26,stroke:colours.grid,
      "stroke-width":tick===0 ? 1 : .65}));
    svg.append(el("text", {x:x(tick),y:height-9,"text-anchor":"middle","font-size":10,fill:colours.label},
      tick.toLocaleString("fr-CA",{maximumFractionDigits:3})));
  });
  svg.append(el("text", {x:right+32,y:height-9,"font-size":10,fill:colours.label}, c.unit));
  if (c.reference !== undefined) {
    const refX = x(c.reference);
    svg.append(el("line",{x1:refX,x2:refX,y1:top,y2:height-26,stroke:colours.ink,
      "stroke-width":1.1,"stroke-dasharray":"4 3"}));
    svg.append(el("text",{x:refX,y:12,"text-anchor":"middle","font-size":10,fill:colours.ink},"Seuil de distribution"));
  }
  c.labels.forEach((label, i) => {
    const value = c.values[i], px = x(value), py = y(i), focus = i === c.focus;
    const colour = signed ? (value < 0 ? colours.red : colours.green) :
      (c.reference !== undefined ? (value < c.reference ? colours.red : colours.green) :
      (i % 2 === 0 ? colours.navy : colours.ink));
    svg.append(el("text",{x:left-14,y:py+4,"text-anchor":"end","font-size":12,fill:colours.ink}, label));
    if (value === 0) {
      svg.append(el("circle",{cx:zero,cy:py,r:2.2,fill:colour}));
    } else {
      svg.append(el("rect",{x:Math.min(zero,px),y:py-4,width:Math.abs(px-zero),height:8,rx:1,
        fill:colour,"fill-opacity":focus ? 1 : .81}));
    }
    const w = Math.max(40,c.shown[i].length*6.2+13);
    const tx = px+7;
    if (focus || c.reference !== undefined) {
      svg.append(el("rect",{x:tx,y:py-8,width:w,height:16,rx:3,fill:focus ? colours.gold : colours.white}));
    }
    svg.append(el("text",{x:tx+(focus ? w/2 : 2),y:py+4,"text-anchor":focus ? "middle" : "start",
      "font-size":11,"font-weight":focus ? 700 : 600,fill:colours.ink},c.shown[i]));
  });
  script.parentNode.append(svg);
})();
</script>
</div>
<div style="padding:5px 14px 12px;font-size:11px;color:#56585B;">Affaires mondiales Canada, 27 nov., 15 h HE. Tranche inférieure de 35 000 $ CA ou moins à l’importation. Deuxième période partielle, du 1er sept. au 27 nov.</div>
</div>
</div>
<h2>Du prix à l’importation au prix pour l’acheteur</h2>
<p>Dans un document d’information de novembre, Ottawa a annoncé que 16 211 véhicules étaient entrés depuis mars, qu’environ la moitié valaient moins de 35 000 $ CA à l’importation et qu’un deuxième constructeur chinois avait commencé à importer. Les chiffres des deux publications correspondent à des dates différentes. Le tableau donne les catégories et les mois, sans identifier l’importateur des neuf unités ni préciser le modèle, la version, les stocks ou le prix de vente.</p>
<p>Le seuil porte sur la valeur déclarée à l’importation. Le prix offert à l’acheteur canadien peut tenir compte de la version, du transport, des frais du concessionnaire, des taxes et des incitatifs. Un configurateur daté ou une annonce du fabricant peut établir le prix affiché. Il faut un véhicule en stock, une livraison ou un délai de commande crédible pour établir la disponibilité. Les articles sur le deuxième constructeur ne précisaient ni les modèles ni les prix au détail à l’heure de tombée.</p>
<p>La distinction prendra plus d’importance lorsque le Canada commencera à réserver une part du contingent à la tranche inférieure. Le document prévoit 10 % en 2027 et 50 % en 2030. Les neuf unités constituent un point de comparaison avant ces mesures, alors que la capacité inutilisée de la première période a été reportée. Évaluer l’abordabilité pour l’acheteur canadien exige aussi des prix et des stocks observables.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www.eics-scei.gc.ca/report-rapport/Imports_of_electric_vehicles_from_China.htm">Affaires mondiales Canada, utilisation du contingent de VE, 27 nov. 2026 à 15 h HE</a></li>
<li><a href="https://www.international.gc.ca/country_news-pays_nouvelles/2026-11-16-china-chine.aspx?lang=eng">Affaires mondiales Canada, document d’information de novembre sur la Chine</a></li>
<li><a href="https://www.international.gc.ca/trade-commerce/controls-controles/notices-avis/1168.aspx?lang=eng">Affaires mondiales Canada, avis 1168 aux importateurs</a></li>
<li><a href="https://theelectricstandard.ca/news/second-china-based-automaker-starts-ev-imports-canada">The Electric Standard, reportage sur le deuxième constructeur chinois, novembre 2026</a></li>
</ul>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Ce que ressentent les clients</div>
<p>Les concessionnaires et fournisseurs peuvent se préparer à une vague de véhicules moins chers avant d’avoir une idée de la disponibilité réelle.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Quoi dire</div>
<div class="script-box">Comparons les versions livrées et les prix proposés aux acheteurs, à part des catégories fédérales de prix à l’importation.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Qui est concerné</div>
<p>Concessionnaires dépendants des importations, acheteurs de parcs, prêteurs automobiles et fournisseurs de composants exposés au rythme de vente des nouveaux venus.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Points à vérifier</div>
<div class="checklist-item">Consigner les totaux datés pour les deux tranches de prix.</div>
<div class="checklist-item">Vérifier les versions canadiennes et les prix tous frais compris à part des valeurs à l’importation.</div>
<div class="checklist-item">Confirmer les délais et les unités disponibles chez les concessionnaires avant de revoir les ventes prévues.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Modèle de courriel de suivi</div>
<div class="email-box" id="respond-email">
<strong>Objet</strong> Hypothèses d’approvisionnement en VE pour votre prochain budget<br><br>
Bonjour [Prénom],<br><br>
J’examine l’écart entre les importations déclarées et ce que les acheteurs peuvent commander. Nous pourrons mettre à jour vos prévisions à partir d’offres datées, des stocks et des livraisons.<br><br>
[Votre nom]<br><br>
<em>Ce message est fourni à titre informatif.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copier le courriel</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Profils de clients à cibler</div>
<p>Concessionnaires régionaux, gestionnaires de parcs et investisseurs en transport qui évaluent leur exposition aux importations moins chères.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Pour amorcer la discussion</div>
<div class="script-box">Les données douanières indiquent un changement de composition. Pour votre entreprise, la question suivante est de savoir quels véhicules les Canadiens peuvent acheter, et quand.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Valeur ajoutée</div>
<p>Intégrer séparément au budget l’admissibilité au contingent, les prix affichés et les stocks livrables.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Questions à poser</div>
<div class="checklist-item">Quelles tranches de prix génèrent la plupart de vos ventes?</div>
<div class="checklist-item">Avez-vous vu des offres canadiennes pour les véhicules suivis?</div>
<div class="checklist-item">Quel serait l’effet d’un retard d’un trimestre des livraisons?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Modèle de courriel de prospection</div>
<div class="email-box" id="prospect-email">
<strong>Objet</strong> Vérification des hypothèses sur les VE moins chers<br><br>
Bonjour [Prénom],<br><br>
Je peux vous aider à mettre vos hypothèses de stock ou d’approvisionnement à l’épreuve des prix canadiens datés et des preuves de disponibilité.<br><br>
[Votre nom]<br><br>
<em>Ce message est fourni à titre informatif.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copier le courriel</button>
</div>',
  '[{"value":"7 805","label":"Véhicules de la tranche inférieure, première période"},{"value":"9","label":"Véhicules de la tranche inférieure, deuxième période au 27 nov."},{"value":"4,7 %","label":"Part des VE à batterie dans la tranche inférieure à la deuxième période"},{"value":"35 000 $","label":"Seuil de prix à l’importation"}]',
  'geo-174.jpg',
  'Quelques voitures à hayon derrière des places vacantes dans une aire de transit automobile illustrent le faible nombre de véhicules recensés.',
  4,
  '2026-12-01T07:39:45',
  'entity:global-affairs-canada,region:china,theme:ev-quota,theme:auto-trade',
  1,
  'Affaires mondiales Canada, utilisation du contingent de VE, 27 nov. 2026 à 15 h HE; Affaires mondiales Canada, document d’information de novembre sur la Chine; Affaires mondiales Canada, avis 1168 aux importateurs; The Electric Standard, reportage sur le deuxième constructeur chinois, novembre 2026',
  '2026/12/01/china-ev-quota-lower-price-supply-second-period'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/01/nutrien-flux-exploitation-distributions-fonds-roulement',
  'market',
  'article',
  'Nutrien doit générer au moins 3,5 milliards de dollars US pour financer sa cible de distributions',
  'La marge de trésorerie des douze derniers mois s’est améliorée par rapport à 2025. Un besoin moindre en fonds de roulement a plus que compensé le recul des flux avant fonds de roulement et la hausse des dépenses d’investissement.',
  '<ul>
<li><strong>La cible combine deux types de distributions.</strong><span> Nutrien entend remettre au moins 1,5 milliard de dollars US par an en dividendes et rachats d’actions.</span></li>
<li><strong>Le seuil de trésorerie se situe entre 3,5 et 3,7 milliards de dollars US.</strong><span> Il couvre la cible et les investissements annuels prévus de 2,0 à 2,2 milliards, avant les autres besoins.</span></li>
<li><strong>La couverture s’est améliorée sur douze mois.</strong><span> Les flux d’exploitation après investissements atteignent 2,093 milliards de dollars US pour la période terminée en septembre, en hausse de 91 millions sur l’exercice 2025.</span></li>
<li><strong>Les flux avant fonds de roulement ont reculé.</strong><span> Ils ont baissé de 124 millions de dollars US. Le recul des besoins en fonds de roulement a plus que compensé cette baisse et les investissements supplémentaires.</span></li>
<li><strong>Les scénarios de 2029 dépendent des prix.</strong><span> Nutrien projette 3,0 milliards de dollars US de flux de trésorerie disponibles aux prix de 2025, contre 3,4 milliards dans un scénario de milieu de cycle.</span></li>
</ul>',
  '<p>La promesse de Nutrien de remettre davantage de liquidités aux actionnaires permet de chiffrer les flux nécessaires pour financer les rachats à même les activités. Lors de sa journée des investisseurs du 30 novembre, la société a annoncé viser au moins 1,5 milliard de dollars US par an en dividendes et rachats, et de 2,0 à 2,2 milliards en dépenses d’investissement. Ensemble, ces projets exigent de 3,5 à 3,7 milliards de dollars US de flux d’exploitation annuels avant les autres besoins. Ce seuil permet de comparer les flux générés selon les prix des engrais et les saisons agricoles.</p>
<p>HDQ a reconstitué les douze mois terminés en septembre en ajoutant le quatrième trimestre de 2025 aux neuf premiers mois de 2026. Les flux d’exploitation après toutes les dépenses d’investissement atteignent 2,093 milliards de dollars US, soit 593 millions au-dessus de la cible combinée. Cette marge est supérieure d’environ 91 millions à celle de l’exercice 2025. Les flux avant les variations du fonds de roulement ont évolué en sens inverse.</p>
<h2>Reconstituer les flux à partir des états financiers</h2>
<p>Nutrien a déclaré 4,007 milliards de dollars US de flux d’exploitation et 2,005 milliards de dépenses d’investissement pour 2025. La mesure calculée par HDQ s’établit donc à 2,002 milliards. Pour les neuf premiers mois de 2026, les flux ont atteint 1,208 milliard et les investissements 1,341 milliard. Le quatrième trimestre de 2025 ajoute 2,977 milliards de flux et 751 millions d’investissements. Sur douze mois, cela fait 4,185 milliards de flux d’exploitation et 2,092 milliards de dépenses d’investissement.</p>
<p>Les flux avant fonds de roulement sont passés de 4,790 à 4,666 milliards de dollars US. Le fonds de roulement consolidé a absorbé 481 millions, contre 783 millions en 2025, une amélioration de 302 millions. Les dépenses d’investissement ont augmenté de 87 millions. Ensemble, la baisse de 124 millions avant fonds de roulement, l’amélioration de 302 millions et la hausse des investissements de 87 millions expliquent le gain net de 91 millions.</p>
<p>Maintenons les flux avant fonds de roulement à 4,666 milliards de dollars US. Selon le niveau d’investissement prévu, le fonds de roulement pourrait absorber de 966 millions à 1,166 milliard avant que les flux d’exploitation cessent de couvrir les distributions prévues. Il reste donc une marge de 485 à 685 millions par rapport aux 481 millions absorbés sur douze mois. Chaque dollar perdu avant fonds de roulement réduit cette marge d’autant. Ce calcul utilise la base des douze derniers mois et précède les autres besoins ou le financement.</p>
<p>Les données trimestrielles expliquent l’intérêt d’une année complète. Pendant les neuf premiers mois de 2026, les créances ont absorbé 2,428 milliards de dollars US et les dettes fournisseurs et charges à payer, 2,440 milliards. Les stocks, charges payées d’avance et autres actifs courants ont dégagé 2,300 milliards au total. Au quatrième trimestre de 2025, les deux premiers postes avaient dégagé 2,120 et 2,401 milliards, tandis que les stocks et postes connexes avaient absorbé 2,434 milliards. Ces variations ne permettent pas d’isoler l’effet des opérations durables, de la saisonnalité, des changements d’actifs ou du calendrier des paiements. Il faut un rapprochement annuel qui les distingue.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:10px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">Les flux récents couvrent la cible de distributions. Ceux de 2024 étaient insuffisants.</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Flux d’exploitation moins toutes les dépenses d’investissement déclarées · milliards de dollars US</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function(){
  const script = document.currentScript;
  const ns = "http://www.w3.org/2000/svg";
  const c = {"title": "Les flux récents couvrent la cible de distributions. Ceux de 2024 étaient insuffisants.", "sub": "Flux d’exploitation moins toutes les dépenses d’investissement déclarées · milliards de dollars US", "unit": "G$ US", "labels": ["Exercice 2024", "Exercice 2025", "12 mois au 30 sept. 2026"], "values": [1.381, 2.002, 2.093], "shown": ["1,381 G$", "2,002 G$", "2,093 G$"], "max": 2.5, "mode": "absolute", "focus": 2, "reference": 1.5, "source": "États consolidés des flux de trésorerie de Nutrien pour 2025 et le troisième trimestre de 2026. Le pointillé marque la cible annuelle minimale de dividendes et de rachats. La période mobile réunit le quatrième trimestre de 2025 et les neuf premiers mois de 2026."};
  const colours = {
    ink:"#4A5568", label:"#56585B", grid:"#D0D0D0", gold:"#E8A825",
    navy:"#1A3560", green:"#397955", red:"#8A3030", white:"#FFFFFF"
  };
  const left = 226, right = 590, top = 19, gap = 30;
  const height = top + c.labels.length * gap + 29;
  const signed = c.mode === "signed";
  const min = signed ? -c.max : 0;
  const x = value => left + (value - min) * (right-left) / (c.max - min);
  const y = index => top + 15 + index * gap;
  const zero = x(0);
  function el(tag, attrs, label) {
    const node = document.createElementNS(ns, tag);
    Object.entries(attrs).forEach(([key,value]) => node.setAttribute(key,value));
    if (label !== undefined) node.textContent = label;
    return node;
  }
  const svg = el("svg", {
    viewBox:"0 0 680 " + height, width:"100%", role:"img",
    "aria-label":c.title + ". " + c.labels.map((label,i) => label + " " + c.shown[i]).join(". ")
  });
  svg.append(el("rect", {x:0,y:0,width:680,height,fill:colours.white}));
  const ticks = signed ? [-c.max, -c.max/2, 0, c.max/2, c.max] : [0,c.max/4,c.max/2,3*c.max/4,c.max];
  ticks.forEach(tick => {
    svg.append(el("line", {x1:x(tick),y1:top,x2:x(tick),y2:height-26,stroke:colours.grid,
      "stroke-width":tick===0 ? 1 : .65}));
    svg.append(el("text", {x:x(tick),y:height-9,"text-anchor":"middle","font-size":10,fill:colours.label},
      tick.toLocaleString("fr-CA",{maximumFractionDigits:3})));
  });
  svg.append(el("text", {x:right+32,y:height-9,"font-size":10,fill:colours.label}, c.unit));
  if (c.reference !== undefined) {
    const refX = x(c.reference);
    svg.append(el("line",{x1:refX,x2:refX,y1:top,y2:height-26,stroke:colours.ink,
      "stroke-width":1.1,"stroke-dasharray":"4 3"}));
    svg.append(el("text",{x:refX,y:12,"text-anchor":"middle","font-size":10,fill:colours.ink},"Seuil de distribution"));
  }
  c.labels.forEach((label, i) => {
    const value = c.values[i], px = x(value), py = y(i), focus = i === c.focus;
    const colour = signed ? (value < 0 ? colours.red : colours.green) :
      (c.reference !== undefined ? (value < c.reference ? colours.red : colours.green) :
      (i % 2 === 0 ? colours.navy : colours.ink));
    svg.append(el("text",{x:left-14,y:py+4,"text-anchor":"end","font-size":12,fill:colours.ink}, label));
    if (value === 0) {
      svg.append(el("circle",{cx:zero,cy:py,r:2.2,fill:colour}));
    } else {
      svg.append(el("rect",{x:Math.min(zero,px),y:py-4,width:Math.abs(px-zero),height:8,rx:1,
        fill:colour,"fill-opacity":focus ? 1 : .81}));
    }
    const w = Math.max(40,c.shown[i].length*6.2+13);
    const tx = px+7;
    if (focus || c.reference !== undefined) {
      svg.append(el("rect",{x:tx,y:py-8,width:w,height:16,rx:3,fill:focus ? colours.gold : colours.white}));
    }
    svg.append(el("text",{x:tx+(focus ? w/2 : 2),y:py+4,"text-anchor":focus ? "middle" : "start",
      "font-size":11,"font-weight":focus ? 700 : 600,fill:colours.ink},c.shown[i]));
  });
  script.parentNode.append(svg);
})();
</script>
</div>
<div style="padding:5px 14px 12px;font-size:11px;color:#56585B;">États consolidés des flux de trésorerie de Nutrien pour 2025 et le troisième trimestre de 2026. Le pointillé marque la cible annuelle minimale de dividendes et de rachats. La période mobile réunit le quatrième trimestre de 2025 et les neuf premiers mois de 2026.</div>
</div>
</div>
<h2>Quelle marge laissent les scénarios de prix?</h2>
<p>La présentation de Nutrien prévoit, en 2029, 3,0 milliards de dollars US de flux de trésorerie disponibles aux prix de 2025 et 3,4 milliards aux prix de milieu de cycle. Le prix de référence mondial de la potasse passe d’environ 350 à 400 dollars US la tonne, tandis que les hypothèses sur l’urée et l’ammoniac restent les mêmes. La présentation réserve environ 400 millions aux investissements de croissance pour calculer la trésorerie excédentaire, définie après les distributions de base et le capital d’investissement. Le calcul historique de HDQ déduit déjà toutes les dépenses d’investissement déclarées. Il faut tenir compte de cette différence en comparant les mesures.</p>
<p>En 2024, les flux d’exploitation de 3,535 milliards de dollars US, moins 2,154 milliards d’investissements, laissaient 1,381 milliard. Il aurait manqué 119 millions pour atteindre la cible combinée aujourd’hui proposée. Ce résultat correspond au portefeuille d’actifs de 2024 et sert de point de référence historique.</p>
<p>Les dividendes et rachats demandent un suivi distinct. En 2025, Nutrien a versé 1,061 milliard de dollars US en dividendes et consacré 551 millions aux rachats. Le total dépassait la nouvelle cible minimale. Les ventes d’actifs, dont l’opération Profertil, peuvent financer les distributions ou réduire l’endettement, mais elles n’entrent pas dans les flux d’exploitation. Pour tester la cible, suivre séparément le dividende et les liquidités générées par les activités qui restent disponibles pour des rachats après investissements et besoins saisonniers.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www.nutrien.com/news/press-releases/nutrien-to-outline-three-year-plan-to-deliver-usd1-billion-in-free-cash-flow-growth-and-higher-shareholder-returns-at-investor-day-1774">Nutrien, communiqué de la journée des investisseurs, 30 nov. 2026</a></li>
<li><a href="https://www.sec.gov/Archives/edgar/data/1725964/000119312526447554/d139721dex991.htm">Nutrien, formulaire 6-K du T3 2026, pièce 99.1, 4 nov. 2026</a></li>
<li><a href="https://www.nutrien.com/news/press-releases/nutrien-reports-full-year-2025-results-and-provides-2026-guidance-1741">Nutrien, résultats annuels de 2025, 18 févr. 2026</a></li>
<li><a href="https://cdn.sanity.io/files/ixv7nalm/production/f41c1ec328c39cdd76e6001ae741ede5c6960022.pdf">Nutrien, présentation de la journée des investisseurs du 30 novembre, diapositives 50 à 52</a></li>
</ul>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Ce que ressentent les clients</div>
<p>Les clients qui investissent pour le revenu peuvent prendre la cible combinée pour un montant de dividendes ou penser que les rachats se poursuivront au même rythme.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Quoi dire</div>
<div class="script-box">Distinguons les dividendes des rachats et examinons les flux annuels publiés pour voir ce qui soutient chacun.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Qui est concerné</div>
<p>Clients fortement exposés à Nutrien, détenteurs de portefeuilles de dividendes et propriétaires d’actifs agricoles exposés au même cycle des engrais.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Points à vérifier</div>
<div class="checklist-item">Consigner séparément les dividendes et les rachats.</div>
<div class="checklist-item">Suivre ensemble les flux d’exploitation annuels, les dépenses d’investissement totales et le fonds de roulement.</div>
<div class="checklist-item">Rapprocher les mesures non conformes aux PCGR de la direction et les flux après tous les investissements.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Modèle de courriel de suivi</div>
<div class="email-box" id="respond-email">
<strong>Objet</strong> Dividendes et rachats de Nutrien après la journée des investisseurs<br><br>
Bonjour [Prénom],<br><br>
J’examine comment Nutrien pourrait financer les distributions prévues selon différentes conditions d’exploitation. Nous pourrons comparer les dividendes et rachats avec les liquidités générées par les activités.<br><br>
[Votre nom]<br><br>
<em>Ce message est fourni à titre informatif.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copier le courriel</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Profils de clients à cibler</div>
<p>Investisseurs qui détiennent Nutrien pour le revenu, y compris les clients dont l’entreprise et le portefeuille dépendent tous deux de la demande d’engrais.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Pour amorcer la discussion</div>
<div class="script-box">La cible inclut les dividendes et les rachats. Un rapprochement des flux permet de voir quelle latitude subsisterait si le cycle des engrais se détériorait.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Valeur ajoutée</div>
<p>Examiner la couverture récente et la sensibilité aux prix dans la même analyse sans traiter les produits de cession comme des flux récurrents.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Questions à poser</div>
<div class="checklist-item">Quel rôle joue Nutrien dans vos revenus de placement?</div>
<div class="checklist-item">Quelle est votre exposition à l’agriculture en dehors du portefeuille?</div>
<div class="checklist-item">Comment réagiriez-vous si les rachats diminuaient?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Modèle de courriel de prospection</div>
<div class="email-box" id="prospect-email">
<strong>Objet</strong> Vérification de la couverture des distributions de Nutrien<br><br>
Bonjour [Prénom],<br><br>
Si vous détenez Nutrien pour le revenu, je peux vous présenter la cible de distributions et distinguer le dividende des liquidités disponibles pour les rachats selon les conditions d’exploitation.<br><br>
[Votre nom]<br><br>
<em>Ce message est fourni à titre informatif.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copier le courriel</button>
</div>',
  '[{"value":"3,5 à 3,7 G$ US","label":"Flux d’exploitation annuels nécessaires aux investissements prévus"},{"value":"2,093 G$ US","label":"Flux d’exploitation après investissements sur douze mois"},{"value":"91 M$ US","label":"Amélioration par rapport à 2025"},{"value":"302 M$ US","label":"Réduction du montant absorbé par le fonds de roulement"}]',
  'market-174.jpg',
  'Une goulotte de chargement au-dessus d’une remorque couverte dans une aire de manutention d’engrais évoque les liquidités engagées dans la distribution physique.',
  4,
  '2026-12-01T07:41:45',
  'entity:nutrien,theme:working-capital,theme:dividends-and-buybacks,theme:fertilizer',
  1,
  'Nutrien, communiqué de la journée des investisseurs, 30 nov. 2026; Nutrien, formulaire 6-K du T3 2026, pièce 99.1, 4 nov. 2026; Nutrien, résultats annuels de 2025, 18 févr. 2026; Nutrien, présentation de la journée des investisseurs du 30 novembre, diapositives 50 à 52',
  '2026/12/01/nutrien-cash-coverage-payout-working-capital'
);
