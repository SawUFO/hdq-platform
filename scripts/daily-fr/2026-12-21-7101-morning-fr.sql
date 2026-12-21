-- hdq-cycle: 1
-- kind: article
-- cycle_id: 2026-12-21-7101
-- slot: 0700
-- date: 2026-12-21
-- language: fr
-- articles: 3

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/21/c7101-a1-puces-asml-echeances-entretien-equipements',
  'geo',
  'article',
  'Le projet de loi américain sur les puces prévoit un délai distinct pour l’entretien des machines',
  'Les licences visant certaines puces seraient exigées dès la promulgation. Des règles distinctes viendraient encadrer l’entretien des machines en service. ASML publie le chiffre d’affaires mondial de cette activité.',
  '<p>Le texte adopté par le Sénat américain exigerait dès sa promulgation une licence pour certains transferts de puces. Les premières règles visant l’entretien des machines et les attestations sur l’alignement des pays alliés suivraient normalement dans les 150 jours. Chez ASML, l’entretien et les mises à niveau représentaient 28,2 % des ventes mondiales au dernier trimestre, tandis que le détail par destination porte sur les ventes de systèmes.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Le Sénat américain a adopté le projet de loi S. 6088 dimanche. L’article 2 exigerait dès la promulgation une licence pour l’exportation, la réexportation et le transfert dans un même pays de certaines puces destinées à des entités ayant des liens définis avec des pays préoccupants. L’entretien des machines qui fabriquent ces puces suivrait un autre calendrier.</p>
<p>L’article 3 donne aux autorités américaines 90 jours à compter de la promulgation pour recenser les équipements critiques et désigner les installations visées. Le département du Commerce disposerait normalement de 150 jours pour publier ses premières règles, dont une obligation de licence pour l’entretien de certains équipements dans les installations visées. Les autorités américaines devraient normalement attester dans le même délai où en sont les pays alliés dans l’harmonisation de leurs règles.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;background-color:#F9F9F9;border-bottom:1px solid #D0D0D0;padding:10px 14px;display:flex;align-items:baseline;gap:10px 16px;flex-wrap:wrap;"><span style="font-size:13px;font-weight:700;color:#4A5568;">Calendrier proposé des contrôles à l’exportation</span><span style="font-size:20px;font-weight:700;color:#4A5568;">150 jours</span><span style="font-size:13px;color:#1A3560;">Échéance des premières règles sur les équipements</span><span style="font-size:11px;color:#56585B;margin-left:auto;">Jours après la promulgation</span></div>
<div style="padding:10px 10px 4px;"><script>
(function () {
  const _cs = document.currentScript;
  const svg = document.createElementNS("http://www.w3.org/2000/svg", "svg");
  svg.setAttribute("viewBox", "0 0 680 300");
  svg.setAttribute("width", "100%");
  svg.setAttribute("role", "img");
  svg.setAttribute("aria-label", "Les licences visant les puces seraient exigées dès la promulgation. L’examen des équipements et des installations serait dû au jour 90 et les premières règles au jour 150. Un report de 90 jours au maximum serait possible sous conditions.");
  svg.setAttribute("font-family", "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif");
  const ink = "#4A5568", muted = "#56585B", grid = "#D0D0D0";
  function el(tag, attrs, txt) {
    const node = document.createElementNS("http://www.w3.org/2000/svg", tag);
    for (const [key, value] of Object.entries(attrs)) node.setAttribute(key, value);
    if (txt !== undefined) node.textContent = txt;
    svg.appendChild(node);
  }
  function text(x, y, value, attrs = {}) {
    el("text", {x, y, fill: ink, "font-size": 20, ...attrs}, value);
  }
  function rule(x1, y1, x2, y2, stroke = grid, width = 1, dash = "none") {
    el("line", {x1, y1, x2, y2, stroke, "stroke-width": width, "stroke-dasharray": dash});
  }
  function pill(x, y, value) {
    const width = Math.max(44, value.length * 9 + 14);
    const left = Math.max(6, Math.min(674 - width, x - width / 2));
    el("rect", {x: left, y, width, height: 16, fill: "#E8A825", rx: 3});
    text(left + width / 2, y + 12, value, {"text-anchor":"middle","font-size":13,"font-weight":700,fill:"#111111"});
  }
  el("rect", {x: 0, y: 0, width: 680, height: 300, fill: "#FFFFFF"});
  const points = [[0, "Promulgation", "Licences pour les puces"], [90, "Jour 90", "Examen des équipements"], [150, "Jour 150", "Premières règles"], [240, "Jour 240", "Report maximal"]];
  const navy = "#1A3560";
  const scale = day => 35 + day * 2.54;
  rule(scale(0), 148, scale(150), 148, navy, 1.8);
  rule(scale(150), 148, scale(240), 148, ink, 1.6, "5 5");
  points.forEach(([day, heading, detail], index) => {
    const x = scale(day);
    const anchor = index === 0 ? "start" : index === 3 ? "end" : "middle";
    const above = index % 2 === 0;
    rule(x, 148, x, above ? 108 : 182, grid, 1.2);
    el("circle", {cx: x, cy: 148, r: 5, fill: index === 2 ? "#8A3030" : navy});
    text(x, above ? 66 : 216, heading, {"text-anchor":anchor,"font-weight":700});
    text(x, above ? 93 : 241, detail, {"text-anchor":anchor,"font-size":17,fill:muted});
  });
  pill(scale(150), 164, "150 jours");
  text(35, 282, "Jours après la promulgation", {"font-size":17,fill:muted});
  _cs.parentNode.appendChild(svg);
})();
</script></div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source : Congrès des États-Unis, texte S. 6088 adopté par le Sénat, art. 2 et 3(a) à (c). | hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:4px;">Les échéances supposent la promulgation du texte adopté par le Sénat. La dérogation vise la publication des règles et dépend de certaines conditions.</p>
<h2>Le rôle des Pays-Bas</h2><p>Les Pays-Bas exigent déjà des licences pour l’exportation de certains équipements de fabrication avancés. Ils ont élargi leurs contrôles en septembre 2024, puis de nouveau en avril 2025 pour y inclure certains appareils de mesure et d’inspection. Le projet de loi américain vise aussi l’entretien, sur place ou à distance, notamment l’étalonnage, les réparations et les mises à jour logicielles.</p><p>Si les autorités américaines attestent que les mesures d’un allié demeurent insuffisantes malgré les démarches diplomatiques et qu’un délai supplémentaire compromettrait sensiblement la sécurité nationale, le texte prévoit d’étendre les contrôles américains à certains équipements étrangers au plus tard à la date de l’attestation. Une dérogation conjointe et unique pourrait prolonger de 90 jours au maximum le délai de publication des règles, sous conditions. L’article 3(g) permet aussi des assouplissements si les autorités américaines attestent que les mesures d’un allié reprennent une part substantielle des exigences. Pour l’entretien, ces assouplissements se limitent au matériel situé hors des installations visées. Les délais courent à compter de la promulgation.</p>
<h2>Ce que mesure la part de la Chine chez ASML</h2><p>Au trimestre clos le 27 septembre, ASML a déclaré 3,289 milliards d’euros de ventes liées à la gestion du parc installé, soit 28,2 % de ses ventes nettes mondiales de 11,662 milliards d’euros. Ce poste regroupe les services et les options offertes sur les machines en service, comme les mises à niveau. La présentation aux investisseurs indique que la Chine représentait 23 % des ventes nettes de systèmes au troisième trimestre, contre 14 % au deuxième, selon la destination des livraisons.</p><p>Cette variation trimestrielle mesure la destination des systèmes vendus. Pour évaluer les revenus d’entretien exposés, il faudrait connaître les machines déjà installées dans les établissements visés et la valeur des travaux qui y sont réalisés. Les résultats trimestriels ne fournissent pas ces données. Le périmètre des règles américaines ou des mesures harmonisées chez les alliés, puis les précisions d’ASML sur les travaux concernés, permettront d’affiner l’estimation.</p>
<h2>Sources</h2><ul><li><a href="https://www.banking.senate.gov/newsroom/minority/warren-statement-on-passage-of-export-control-bills/" target="_blank" rel="noopener noreferrer">Commission bancaire du Sénat américain, 20 déc., résumé des mesures adoptées</a></li><li><a href="https://www.govinfo.gov/content/pkg/BILLS-119s6088es/html/BILLS-119s6088es.htm" target="_blank" rel="noopener noreferrer">GovInfo, 20 déc., texte du Sénat, art. 2 et 3(a) à (c), (f) et (g)</a></li><li><a href="https://www.investor.asml.com/news-releases/news-release-details/asml-reports-eu11.7-billion-total-net-sales-and-eu5.0-billion-net-income-q3-2026" target="_blank" rel="noopener noreferrer">ASML, 14 oct., résultats du T3 et définition de la gestion du parc installé</a></li><li><a href="https://www.investor.asml.com/static-files/44d4bee1-b2f9-41b7-b3f8-1bf28f993fe6#page=9" target="_blank" rel="noopener noreferrer">ASML, présentation aux investisseurs du T3, p. 9, ventes de systèmes par destination</a></li><li><a href="https://www.government.nl/latest/news/2024/09/06/the-netherlands-expands-export-control-measure-for-advanced-semiconductor-manufacturing-equipment" target="_blank" rel="noopener noreferrer">Gouvernement des Pays-Bas, 6 sept. 2024, élargissement des contrôles</a></li><li><a href="https://www.government.nl/latest/news/2025/01/15/klever-export-controls-on-advanced-semiconductor-manufacturing-equipment-to-be-tightened" target="_blank" rel="noopener noreferrer">Gouvernement des Pays-Bas, 15 janv. 2025, élargissement en avril</a></li></ul>',
  '<p>Vérifiez la pondération d’ASML dans les fonds de semi-conducteurs et d’actions mondiales afin de repérer les expositions qui se chevauchent. Pour évaluer l’effet sur les résultats, surveillez les machines et les installations visées ainsi que toute estimation par ASML des revenus d’entretien et de mise à niveau en cause.</p>',
  '',
  '[{"value": "150 jours", "label": "Délai après la promulgation pour les premières règles américaines sur les équipements, sous réserve d’une dérogation"}, {"value": "3,289 G€", "label": "Ventes mondiales de services et d’options sur le parc installé au T3"}, {"value": "28,2 %", "label": "Part des ventes nettes mondiales d’ASML au T3"}, {"value": "23 %", "label": "Part de la Chine dans les ventes nettes de systèmes au T3"}]',
  'geo-2026122171011.jpg',
  'Le panneau ouvert d’une machine de fabrication de puces illustre le travail nécessaire pour maintenir les équipements en service.',
  3,
  '2026-12-21T07:54:16',
  'ASML,semi-conducteurs,contrôles à l’exportation,Pays-Bas,entretien des équipements',
  1,
  'Commission bancaire du Sénat américain, 20 déc., résumé des mesures adoptées | https://www.banking.senate.gov/newsroom/minority/warren-statement-on-passage-of-export-control-bills/
GovInfo, 20 déc., texte du Sénat, art. 2 et 3(a) à (c), (f) et (g) | https://www.govinfo.gov/content/pkg/BILLS-119s6088es/html/BILLS-119s6088es.htm
ASML, 14 oct., résultats du T3 et définition de la gestion du parc installé | https://www.investor.asml.com/news-releases/news-release-details/asml-reports-eu11.7-billion-total-net-sales-and-eu5.0-billion-net-income-q3-2026
ASML, présentation aux investisseurs du T3, p. 9, ventes de systèmes par destination | https://www.investor.asml.com/static-files/44d4bee1-b2f9-41b7-b3f8-1bf28f993fe6#page=9
Gouvernement des Pays-Bas, 6 sept. 2024, élargissement des contrôles | https://www.government.nl/latest/news/2024/09/06/the-netherlands-expands-export-control-measure-for-advanced-semiconductor-manufacturing-equipment
Gouvernement des Pays-Bas, 15 janv. 2025, élargissement en avril | https://www.government.nl/latest/news/2025/01/15/klever-export-controls-on-advanced-semiconductor-manufacturing-equipment-to-be-tightened',
  '2026/12/21/c7101-a1-chip-export-bill-asml-service-deadlines'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/21/c7101-a2-ukraine-canada-besoins-financement-2027',
  'geo',
  'article',
  'L’engagement du Canada pourrait aider à couvrir 6 % des besoins de financement extérieur de l’Ukraine en 2027',
  'La contribution d’Ottawa s’étale sur cinq ans et appuie un ensemble de mesures plus vaste. Le montant et les dates des versements à Kyiv en 2027 restent à préciser.',
  '<p>Selon le président Volodymyr Zelensky, la décision du Canada pourrait débloquer environ 3,15 milliards de dollars américains pour le budget ukrainien de 2027. Si la totalité est disponible cette année-là et s’ajoute aux autres fonds déjà prévus, elle couvrirait environ 6 % des besoins de financement extérieur, estimés à 52,6 milliards de dollars américains. Ottawa a annoncé un engagement de 891,4 millions de dollars canadiens sur cinq ans, sans préciser les dates de versement.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Lorsque le Parlement a adopté le budget le 10 décembre, le ministère des Finances de l’Ukraine a évalué à 52,6 milliards de dollars américains le soutien financier international nécessaire en 2027. Dimanche, le président Zelensky a estimé à quelque 3,15 milliards de dollars américains le soutien budgétaire que la décision du Canada pourrait débloquer, selon Reuters. Les deux chiffres, exprimés dans la même monnaie, donnent un ordre de grandeur.</p>
<p>La proportion de 6 % est une estimation conditionnelle du besoin total. Le budget du 10 décembre citait déjà le Canada parmi les sources prévues, aux côtés de l’Union européenne, du G7, du Fonds monétaire international et de la Banque mondiale. Le ministère précisait alors que les négociations avec le Canada se poursuivaient. La réduction du manque à financer dépend donc de la part qui s’ajoute réellement aux sommes déjà prévues et du moment où Kyiv peut y accéder.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;background-color:#F9F9F9;border-bottom:1px solid #D0D0D0;padding:10px 14px;display:flex;align-items:baseline;gap:10px 16px;flex-wrap:wrap;"><span style="font-size:13px;font-weight:700;color:#4A5568;">Quelle part des besoins de Kyiv en 2027 l’engagement pourrait-il couvrir?</span><span style="font-size:20px;font-weight:700;color:#4A5568;">6,0 %</span><span style="font-size:13px;color:#1A3560;">Part conditionnelle des besoins de 2027</span><span style="font-size:11px;color:#56585B;margin-left:auto;">Dollars américains</span></div>
<div style="padding:10px 10px 4px;"><script>
(function () {
  const _cs = document.currentScript;
  const svg = document.createElementNS("http://www.w3.org/2000/svg", "svg");
  svg.setAttribute("viewBox", "0 0 680 300");
  svg.setAttribute("width", "100%");
  svg.setAttribute("role", "img");
  svg.setAttribute("aria-label", "Les 3,15 milliards de dollars américains pourraient couvrir environ 6 % des besoins de 52,6 milliards de dollars américains si la somme est entièrement disponible en 2027 et s’ajoute aux fonds prévus.");
  svg.setAttribute("font-family", "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif");
  const ink = "#4A5568", muted = "#56585B", grid = "#D0D0D0";
  function el(tag, attrs, txt) {
    const node = document.createElementNS("http://www.w3.org/2000/svg", tag);
    for (const [key, value] of Object.entries(attrs)) node.setAttribute(key, value);
    if (txt !== undefined) node.textContent = txt;
    svg.appendChild(node);
  }
  function text(x, y, value, attrs = {}) {
    el("text", {x, y, fill: ink, "font-size": 20, ...attrs}, value);
  }
  function rule(x1, y1, x2, y2, stroke = grid, width = 1, dash = "none") {
    el("line", {x1, y1, x2, y2, stroke, "stroke-width": width, "stroke-dasharray": dash});
  }
  function pill(x, y, value) {
    const width = Math.max(44, value.length * 9 + 14);
    const left = Math.max(6, Math.min(674 - width, x - width / 2));
    el("rect", {x: left, y, width, height: 16, fill: "#E8A825", rx: 3});
    text(left + width / 2, y + 12, value, {"text-anchor":"middle","font-size":13,"font-weight":700,fill:"#111111"});
  }
  el("rect", {x: 0, y: 0, width: 680, height: 300, fill: "#FFFFFF"});
  const left = 46, width = 590, right = left + width;
  const split = left + width * (3.15 / 52.6);
  text(left, 62, "Besoins de financement extérieur en 2027", {"font-size":24,"font-weight":700});
  text(right, 100, "52,6 G$ US", {"text-anchor":"end","font-size":24,"font-weight":700});
  el("rect", {x:left, y:123, width, height:30, fill:"#1A3560", rx:2});
  el("rect", {x:left, y:123, width:split-left, height:30, fill:"#8B99AF", rx:2});
  rule(split, 116, split, 189, ink, 1);
  pill(split, 191, "6,0 %");
  text(left, 245, "Soutien potentiel de 3,15 G$ US", {"font-size":23,"font-weight":700});
  text(left, 273, "Si la somme est disponible en 2027 et s’ajoute aux fonds prévus", {"font-size":19,fill:muted});
  _cs.parentNode.appendChild(svg);
})();
</script></div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source : Ministère des Finances de l’Ukraine, budget du 10 déc. Reuters, 20 déc., citant le président Zelensky. | hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:4px;">Le reste de la barre représente le solde du besoin total. L’état du financement varie selon le programme.</p>
<h2>Un engagement sur cinq ans pour un besoin en 2027</h2><p>Dans son compte rendu du 18 décembre, Finances Canada indique qu’Ottawa consacrera 891,4 millions de dollars canadiens sur cinq ans pour débloquer 4,4 milliards de dollars canadiens en nouveau soutien total aux besoins de l’Ukraine en 2027. La contribution canadienne fait partie du montage qui rend possible l’enveloppe plus large. Ottawa a précisé le montant et la durée de son engagement. Les dates de paiement, les instruments de financement et la répartition du risque financier restent à préciser.</p>
<h2>Le prêt européen annoncé en octobre</h2><p>Le 30 octobre, Ottawa a annoncé son intention de participer au prêt de soutien de 90 milliards d’euros de l’Union européenne à l’Ukraine. Le document canadien liait cette participation à l’achat possible de matériel de défense canadien à même les fonds européens. Le règlement de l’Union européenne rend le prêt disponible jusqu’à la fin de 2027, sous conditions, et autorise des versements jusqu’à la fin de 2028. Le compte rendu de décembre ne précise pas le lien entre le nouvel engagement et celui d’octobre.</p><p>Pour établir l’effet sur le budget, il faudra un accord qui indique quelle somme additionnelle est payable en 2027, qui la financera et quelles conditions déclencheront le versement. D’ici là, le ratio de 6 % donne la taille potentielle du soutien par rapport au besoin total.</p>
<h2>Sources</h2><ul><li><a href="https://www.canada.ca/en/department-finance/news/2026/12/g7-finance-ministers-final-meeting-of-the-year-takes-aim-at-global-imbalances-economic-impacts-of-middle-east-conflict-and-reaffirms-unwavering-sup.html" target="_blank" rel="noopener noreferrer">Finances Canada, 18 déc., compte rendu de la réunion des ministres des Finances du G7</a></li><li><a href="https://www.mof.gov.ua/en/news/parlament_ukhvaliv_derzhavnii_biudzhet_ukraini_na_2027_rik-6067" target="_blank" rel="noopener noreferrer">Ministère des Finances de l’Ukraine, 10 déc., adoption du budget de 2027</a></li><li><a href="https://www.pm.gc.ca/en/news/backgrounders/2026/10/30/canada-and-european-union-announce-new-alliance-future-create-greater" target="_blank" rel="noopener noreferrer">Premier ministre du Canada, 30 oct., document d’information Canada–UE, volet Souveraineté</a></li><li><a href="https://www.reuters.com/world/americas/ukraine-secures-315-billion-from-canada-2027-budget-zelenskiy-says-2026-12-20/" target="_blank" rel="noopener noreferrer">Reuters, 20 déc., estimation du président Zelensky</a></li><li><a href="https://eur-lex.europa.eu/eli/reg/2026/467/oj/eng" target="_blank" rel="noopener noreferrer">Règlement (UE) 2026/467, art. 4, plafond et échéances du prêt</a></li></ul>',
  '<p>Pour les portefeuilles exposés à la dette souveraine ukrainienne, comparez les dates et conditions de versement confirmées aux hypothèses de financement du gestionnaire. Suivez séparément l’engagement quinquennal d’Ottawa et les sommes auxquelles Kyiv aura accès en 2027.</p>',
  '',
  '[{"value": "52,6 G$ US", "label": "Besoins de soutien international de l’Ukraine en 2027"}, {"value": "3,15 G$ US", "label": "Soutien que la décision du Canada pourrait débloquer, selon le président Zelensky"}, {"value": "Environ 6 %", "label": "Part du besoin total si la somme est entièrement disponible en 2027 et s’ajoute aux fonds prévus"}, {"value": "891,4 M$ CA", "label": "Engagement annoncé par Ottawa sur cinq ans"}]',
  'geo-2026122171012.jpg',
  'Une scène illustrative montrant un quai de gare ukrainien à l’aube évoque les services publics soutenus par le financement extérieur.',
  3,
  '2026-12-21T07:52:16',
  'Ukraine,Canada,G7,financement souverain,Union européenne',
  1,
  'Finances Canada, 18 déc., compte rendu de la réunion des ministres des Finances du G7 | https://www.canada.ca/en/department-finance/news/2026/12/g7-finance-ministers-final-meeting-of-the-year-takes-aim-at-global-imbalances-economic-impacts-of-middle-east-conflict-and-reaffirms-unwavering-sup.html
Ministère des Finances de l’Ukraine, 10 déc., adoption du budget de 2027 | https://www.mof.gov.ua/en/news/parlament_ukhvaliv_derzhavnii_biudzhet_ukraini_na_2027_rik-6067
Premier ministre du Canada, 30 oct., document d’information Canada–UE, volet Souveraineté | https://www.pm.gc.ca/en/news/backgrounders/2026/10/30/canada-and-european-union-announce-new-alliance-future-create-greater
Reuters, 20 déc., estimation du président Zelensky | https://www.reuters.com/world/americas/ukraine-secures-315-billion-from-canada-2027-budget-zelenskiy-says-2026-12-20/
Règlement (UE) 2026/467, art. 4, plafond et échéances du prêt | https://eur-lex.europa.eu/eli/reg/2026/467/oj/eng',
  '2026/12/21/c7101-a2-ukraine-canada-2027-budget-financing-share'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/21/c7101-a3-ventes-detail-volumes-recul-octobre',
  'economy',
  'article',
  'Les volumes ont baissé dans les sept sous-secteurs du commerce de détail de base en octobre',
  'Les ventes hors véhicules et carburants ont reculé de 0,9 % à prix constants. Quatre groupes expliquent environ 84 % de la baisse.',
  '<p>Les volumes de ventes ont reculé dans les sept sous-secteurs du commerce de détail de base au Canada en octobre. Quatre groupes expliquent environ 84 % de la baisse de 354 millions de dollars aux prix de 2017. Les volumes de base restent 3,4 % au-dessus d’octobre 2025. L’estimation préliminaire de novembre porte sur l’ensemble du commerce de détail en dollars courants, ce qui laisse la direction des volumes de base ouverte.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Les concessionnaires de véhicules et de pièces automobiles ont mené le recul des ventes au détail au Canada en octobre. Le tableau publié le 18 décembre par Statistique Canada montre que les ventes hors véhicules et carburants sont passées de 40,131 milliards de dollars en septembre à 39,777 milliards en octobre, aux prix de 2017. Ce recul désaisonnalisé de 0,9 % tient compte des variations de prix.</p>
<p>Quatre sous-secteurs expliquent 299 millions de dollars, soit environ 84 % de la baisse de 354 millions. Les détaillants d’aliments et de boissons y contribuent pour 81 millions, ceux de vêtements et d’accessoires pour 76 millions, les magasins de marchandises diverses pour 75 millions, et les détaillants de meubles, d’accessoires de maison, d’appareils électroniques et d’électroménagers pour 67 millions. Les variations des sept groupes totalisent 353 millions en raison de l’arrondissement des données publiées.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;background-color:#F9F9F9;border-bottom:1px solid #D0D0D0;padding:10px 14px;display:flex;align-items:baseline;gap:10px 16px;flex-wrap:wrap;"><span style="font-size:13px;font-weight:700;color:#4A5568;">Où les volumes de ventes de base ont reculé en octobre</span><span style="font-size:20px;font-weight:700;color:#4A5568;">354 M$ CA</span><span style="font-size:13px;color:#1A3560;">Recul total à prix constants</span><span style="font-size:11px;color:#56585B;margin-left:auto;">De septembre à octobre, données désaisonnalisées</span></div>
<div style="padding:10px 10px 4px;"><script>
(function () {
  const _cs = document.currentScript;
  const svg = document.createElementNS("http://www.w3.org/2000/svg", "svg");
  svg.setAttribute("viewBox", "0 0 680 340");
  svg.setAttribute("width", "100%");
  svg.setAttribute("role", "img");
  svg.setAttribute("aria-label", "Les sept groupes de base ont reculé. Aliments et boissons, vêtements et accessoires, marchandises diverses, et meubles et électronique expliquent 299 millions de dollars, soit 84 % de la baisse de 354 millions aux prix de 2017.");
  svg.setAttribute("font-family", "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif");
  const ink = "#4A5568", muted = "#56585B", grid = "#D0D0D0";
  function el(tag, attrs, txt) {
    const node = document.createElementNS("http://www.w3.org/2000/svg", tag);
    for (const [key, value] of Object.entries(attrs)) node.setAttribute(key, value);
    if (txt !== undefined) node.textContent = txt;
    svg.appendChild(node);
  }
  function text(x, y, value, attrs = {}) {
    el("text", {x, y, fill: ink, "font-size": 20, ...attrs}, value);
  }
  function rule(x1, y1, x2, y2, stroke = grid, width = 1, dash = "none") {
    el("line", {x1, y1, x2, y2, stroke, "stroke-width": width, "stroke-dasharray": dash});
  }
  function pill(x, y, value) {
    const width = Math.max(44, value.length * 9 + 14);
    const left = Math.max(6, Math.min(674 - width, x - width / 2));
    el("rect", {x: left, y, width, height: 16, fill: "#E8A825", rx: 3});
    text(left + width / 2, y + 12, value, {"text-anchor":"middle","font-size":13,"font-weight":700,fill:"#111111"});
  }
  el("rect", {x: 0, y: 0, width: 680, height: 340, fill: "#FFFFFF"});
  const rows = [["Aliments et boissons", -81], ["Vêtements et accessoires", -76], ["Marchandises diverses", -75], ["Meubles et électronique", -67], ["Sport et articles divers", -32], ["Construction et jardinage", -15], ["Santé et soins personnels", -7]];
  const zero = 607;
  const scale = value => zero + value * 3.28;
  for (const number of [-80, -60, -40, -20, 0]) {
    const x = scale(number);
    rule(x, 48, x, 290, number === 0 ? ink : grid, number === 0 ? 1.2 : 0.7);
    text(x, 318, number.toString().replace("-", "−"), {"text-anchor":"middle","font-size":17});
  }
  rows.forEach(([category, value], index) => {
    const y = 56 + index * 33;
    if (index === 4) rule(22, y - 6, 632, y - 6, grid, 0.8, "4 4");
    text(22, y + 15, category, {"font-size":20,"font-weight":index < 4 ? 700 : 400});
    el("rect", {x:scale(value), y, width:zero-scale(value), height:17, fill:"#8A3030", rx:2, opacity:index < 4 ? 1 : 0.54});
    text(zero + 10, y + 15, "−" + Math.abs(value), {"font-size":18});
  });
  pill(456, 20, "84 %");
  text(490, 32, "dans quatre groupes", {"font-size":16,fill:muted});
  text(22, 333, "Variation en M$ CA aux prix de 2017", {"font-size":16,fill:muted});
  _cs.parentNode.appendChild(svg);
})();
</script></div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source : Statistique Canada, commerce de détail d’octobre 2026, diffusion du 18 déc., tableau 3. | hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:4px;">Libellés abrégés. Le groupe des meubles et de l’électronique comprend les électroménagers et les accessoires de maison. Celui des vêtements et accessoires comprend les chaussures, bijoux, bagages et articles de cuir. Les variations totalisent 353 M$ CA en raison de l’arrondissement.</p>
<h2>Des reculs mensuels à partir de niveaux différents</h2><p>Les magasins de marchandises diverses ont vendu 0,8 % de moins qu’en septembre, mais 8,2 % de plus qu’un an auparavant. Les appareils électroniques et électroménagers, qui font partie du groupe des meubles et articles pour la maison, ont reculé de 2,9 % sur un mois et de 7,4 % sur un an. Le volume des supermarchés et autres épiceries a baissé de 0,6 % sur un mois et de 2,6 % sur un an. Octobre correspond donc à un recul à partir d’un niveau élevé pour les marchandises diverses, et à un nouveau repli dans des catégories déjà sous leur niveau de l’an dernier.</p><p>Le communiqué de Statistique Canada indique une baisse de 1,3 % du volume global. Le tableau 3 présente pour sa part un recul de 1,4 % des ventes totales à prix constants de 2017 et précise dans une note qu’il utilise la méthode de Laspeyres. Les comparaisons de cet article reposent toutes sur le tableau 3, dont le total des ventes de base et les chiffres des sept sous-secteurs.</p>
<h2>Quelle reprise ramènerait les volumes au niveau de septembre?</h2><p>Selon les chiffres publiés en décembre, les volumes de base devraient remonter d’environ 0,89 % après octobre pour retrouver le niveau de septembre. L’estimation préliminaire de Statistique Canada indique une baisse de 0,2 % de l’ensemble des ventes en dollars courants, à partir des réponses de 54,2 % des entreprises sondées. Le taux de réponse final moyen des 12 mois précédents était de 86,4 %.</p><p>Desjardins estime qu’un rebond du volume total en novembre est probable, en s’appuyant sur le recul de 1,0 % des prix des biens dans l’indice des prix à la consommation désaisonnalisé. Cela laisse ouverte la question des volumes de base, dont la composition exclut les véhicules et les carburants. La publication prévue le 22 janvier permettra de vérifier si ces volumes ont retrouvé leur niveau de septembre.</p>
<h2>Sources</h2><ul><li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261218/dq261218a-eng.htm" target="_blank" rel="noopener noreferrer">Statistique Canada, 18 déc., commerce de détail d’octobre et estimation préliminaire de novembre</a></li><li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261218/dq261218a-eng.pdf#page=6" target="_blank" rel="noopener noreferrer">Statistique Canada, 18 déc., tableau 3, ventes désaisonnalisées aux prix de 2017</a></li><li><a href="https://economics.td.com/ca-retail-sales?linkId=122139666" target="_blank" rel="noopener noreferrer">Services économiques TD, 18 déc., analyse du commerce de détail d’octobre</a></li><li><a href="https://www.desjardins.com/en/savings-investment/economic-studies/canada-retail-sales-december-18-2026.html" target="_blank" rel="noopener noreferrer">Desjardins, 18 déc., analyse des ventes et perspective de rebond des volumes</a></li></ul>',
  '<p>Pour les clients exposés au commerce de détail canadien, comparez les quantités vendues et la gamme de produits de l’entreprise aux données de son sous-secteur. En janvier, vérifiez si les volumes de base regagnent les 0,89 % nécessaires pour retrouver leur niveau de septembre et si les catégories les plus faibles participent au rebond.</p>',
  '',
  '[{"value": "−0,9 %", "label": "Ventes au détail de base en volume, de septembre à octobre"}, {"value": "84 %", "label": "Part de la baisse attribuable aux quatre principaux groupes"}, {"value": "+3,4 %", "label": "Ventes au détail de base en volume par rapport à octobre 2025"}, {"value": "+0,89 %", "label": "Hausse nécessaire pour retrouver le niveau de septembre"}]',
  'economy-2026122171013.jpg',
  'Des tables de présentation garnies de tricots et d’articles ménagers illustrent les différentes catégories touchées par le recul des ventes en octobre.',
  3,
  '2026-12-21T07:50:16',
  'Statistique Canada,ventes au détail,dépenses des ménages,volumes de ventes,économie canadienne',
  1,
  'Statistique Canada, 18 déc., commerce de détail d’octobre et estimation préliminaire de novembre | https://www150.statcan.gc.ca/n1/daily-quotidien/261218/dq261218a-eng.htm
Statistique Canada, 18 déc., tableau 3, ventes désaisonnalisées aux prix de 2017 | https://www150.statcan.gc.ca/n1/daily-quotidien/261218/dq261218a-eng.pdf#page=6
Services économiques TD, 18 déc., analyse du commerce de détail d’octobre | https://economics.td.com/ca-retail-sales?linkId=122139666
Desjardins, 18 déc., analyse des ventes et perspective de rebond des volumes | https://www.desjardins.com/en/savings-investment/economic-studies/canada-retail-sales-december-18-2026.html',
  '2026/12/21/c7101-a3-october-retail-volumes-core-decline'
);
