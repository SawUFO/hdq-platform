INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/08/alerte-fraude-carte-verifier-blocage',
  'behaviour',
  'article',
  'Alertes de fraude par carte : comment vérifier un blocage sans répondre au message?',
  'TD et la Banque Scotia indiquent comment joindre la banque par ses propres moyens. L’historique de 30 jours de Scotia porte sur une autre catégorie d’alertes.',
  '<p>Les deux banques indiquent que le titulaire peut appeler au numéro figurant sur sa carte pour vérifier une activité suspecte. Scotia documente aussi un historique de 30 jours pour ses alertes ordinaires. Son centre d’aide distingue ces avis des alertes de fraude. Il reste donc à savoir si une nouvelle connexion permet de retrouver et de lever le blocage d’un achat.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>À la caisse, un paiement peut être refusé presque au même moment où un texto arrive. Cette coïncidence donne de la crédibilité au message. Le titulaire doit pourtant établir deux choses : si la banque a véritablement bloqué le paiement et s’il peut régler le problème par un canal qu’il a choisi lui-même.</p>
<p>HDQ a comparé les démarches publiées par TD et la Banque Scotia pour les cartes personnelles. Scotia indique, dans son guide sur les alertes, qu’on peut appeler au numéro au verso de la carte. TD indique la même marche à suivre sur sa page consacrée aux activités suspectes. Les deux guides laissent une question en suspens : une nouvelle connexion à l’application permet-elle de retrouver la tentative d’autorisation et de lever le blocage?</p>
<h2>Une notification répond à une autre question</h2>
<p>TD décrit une procédure par texto. Si le titulaire reconnaît l’opération et répond par l’affirmative à une véritable alerte, TD indique qu’elle débloque immédiatement la carte. En l’absence de réponse, la banque tente de joindre le titulaire par téléphone. Une réponse négative maintient le blocage et invite le client à appeler pour faire examiner l’opération. Le guide décrit une démarche amorcée par un message ou un appel de TD, sans documenter l’équivalent pour une nouvelle connexion à l’application.</p>
<p>La Banque Scotia peut commencer par une notification poussée dans l’application, un texto, un courriel ou un appel. Selon son guide, le client peut réessayer après avoir confirmé l’achat. S’il laisse l’alerte sans réponse, il peut appeler au numéro au verso de sa carte. Recevoir une notification dans l’application et pouvoir la retrouver et y donner suite plus tard sont deux fonctions distinctes.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">CE QU’ONT FAIT LES CLIENTS DE WEALTHSIMPLE</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">60%</span>
<span style="font-size:13px;color:#8a3030;">Ont laissé un message sans réponse</span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">SONDAGE CLIENTS · SEPTEMBRE 2026</span>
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
var margin = {left:40, right:24, top:18, bottom:46};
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
var navy="#1A3560", ink="#4A5568", grey="#56585B", line="#D0D0D0";
var green="#397955", red="#8A3030", pale="#F0F6F0", risk="#FCF5F4";
svg.setAttribute("role","img");
svg.appendChild(el("title",{},"CE QU’ONT FAIT LES CLIENTS DE WEALTHSIMPLE"));
Rc(0,0,W,H,"#FFFFFF");

var rows=[["Ont ignoré un message bancaire",60],["Ont évité appli, produit ou placement",46],["Ont retardé ou suspendu une opération",12]];
var x=function(p){return 341+p*2.89;};
[0,25,50,75,100].forEach(function(p){
  L(x(p),40,x(p),258,line,.65,null,.8);
  T(x(p),282,p+"%","middle",15,grey);
});
rows.forEach(function(d,i){
  var y=78+i*73;
  T(18,y+6,d[0],"start",17,ink,i===0?"700":"400");
  L(x(0),y,x(d[1]),y,i===0?navy:ink,1.8);
  Ci(x(d[1]),y,5,i===0?navy:ink);
  if(i!==0) T(x(d[1])+12,y+5,d[1]+"%","start",16,ink,"700");
});
pill(x(rows[0][1]),78,rows[0][1]+"%",-19);
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Wealthsimple, sondage du 16 novembre &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Réponses autodéclarées de 1 038 clients de Wealthsimple. Les catégories peuvent se recouper et dépassent le cadre des alertes de fraude par carte. Le deuxième résultat vise les applications, les produits et les placements.</p>
<h2>Une liste d’opérations vide ne règle pas le blocage</h2>
<p>La Banque Scotia documente un historique de 30 jours pour les InfoAlertes. Son centre d’aide précise qu’une InfoAlerte d’achat arrive après l’utilisation de la carte. Une Alerte de fraude Scotia, elle, peut interrompre une opération inhabituelle avant qu’elle soit traitée. L’existence d’un historique indique où revoir les avis ordinaires. Elle laisse ouverte la question de savoir si le blocage précis y figure et peut y être levé.</p>
<p>La liste des achats portés au compte ne suffit pas à établir ce qu’il est advenu d’une tentative d’autorisation. Les commandes servant à verrouiller une carte et les autres notifications de l’application ne permettent pas non plus d’établir que le titulaire peut lever un blocage imposé par l’émetteur.</p>
<p>Le numéro au verso permet de poser une question précise sur l’achat tenté et l’état de la carte. Le Centre antifraude du Canada conseille de vérifier toute communication suspecte en utilisant un numéro officiel connu. En communiquant lui-même avec la banque, le client peut indiquer le commerçant, le montant approximatif et l’heure, sans utiliser les coordonnées du message reçu. Les procédures publiées ne chiffrent ni le délai d’attente ni la fréquence à laquelle le premier agent peut régler le problème.</p>
<h2>Le sondage mesure l’hésitation, sans en chiffrer le coût</h2>
<p>Dans le sondage de septembre mené auprès de 1 038 clients de Wealthsimple, 60 % ont dit avoir laissé un message d’une institution sans réponse par crainte d’une fraude. Douze pour cent ont indiqué avoir suspendu ou retardé une opération légitime. Ces réponses couvrent davantage que les seules alertes de fraude par carte. Elles ne permettent ni de comparer les résultats des deux banques, ni de mesurer l’efficacité d’une vérification dans l’application, ni de savoir combien de répondants ont fait les deux.</p>
<p>La question à régler à l’avance est simple : quel numéro utiliser et que demander si l’application n’affiche pas l’opération? Le titulaire peut vérifier qu’il y a eu blocage, demander l’état de la carte et établir s’il peut réessayer.</p>
<h2>Documents sources</h2>
<ul>
<li><a href="https://newsroom.wealthsimple.com/the-market-mindset-scams-dont-care-how-old-you-are">Wealthsimple, sondage auprès de ses clients, 16 novembre 2026</a></li>
<li><a href="https://www.td.com/ca/en/personal-banking/fraud-alerts">TD, guide sur les alertes de fraude</a></li>
<li><a href="https://www.scotiabank.com/ca/en/personal/bank-your-way/digital-banking-guide/banking-basics/scotia-fraud-alerts.html">Banque Scotia, guide sur les alertes de fraude</a></li>
<li><a href="https://antifraudcentre-centreantifraude.ca/features-vedette/2026/07/impersonation-arnaqueurs-eng.htm">Centre antifraude du Canada, fraudes par usurpation d’identité</a></li>
<li><a href="https://www.td.com/ca/en/about-td/privacy-and-security/fraud-protection/report-suspicious-activity">TD, signalement des activités suspectes</a></li>
<li><a href="https://help.scotiabank.com/en/article/how-do-i-get-notifications-about-my-accounts">Banque Scotia, historique de 30 jours des InfoAlertes</a></li>
<li><a href="https://help.scotiabank.com/article/how-are-scotia-fraud-alerts-different-from-scotia-infoalerts">Banque Scotia, différences entre les alertes de fraude et les InfoAlertes</a></li>
</ul>',
  '<p>Intégrez un numéro de rappel indépendant au plan antifraude du client. Après un refus inexpliqué, appelez au numéro imprimé sur la carte. Demandez si l’émetteur a bloqué la tentative d’autorisation, si la carte est toujours restreinte et si le client peut réessayer.</p>',
  '',
  '[{"value": "60 %", "label": "Clients sondés ayant laissé un message sans réponse"}, {"value": "12 %", "label": "Clients sondés ayant suspendu ou retardé une opération légitime"}]',
  'behaviour-180.jpg',
  'Une carte tenue au-dessus d’un terminal de paiement illustre le moment où un client doit vérifier un achat bloqué.',
  3,
  '2026-12-08T06:31:33',
  'fraude,cartes,banques,comportement financier',
  1,
  'Wealthsimple, sondage auprès de ses clients, 16 novembre 2026: https://newsroom.wealthsimple.com/the-market-mindset-scams-dont-care-how-old-you-are | TD, guide sur les alertes de fraude: https://www.td.com/ca/en/personal-banking/fraud-alerts | Banque Scotia, guide sur les alertes de fraude: https://www.scotiabank.com/ca/en/personal/bank-your-way/digital-banking-guide/banking-basics/scotia-fraud-alerts.html | Centre antifraude du Canada, fraudes par usurpation d’identité: https://antifraudcentre-centreantifraude.ca/features-vedette/2026/07/impersonation-arnaqueurs-eng.htm | TD, signalement des activités suspectes: https://www.td.com/ca/en/about-td/privacy-and-security/fraud-protection/report-suspicious-activity | Banque Scotia, historique de 30 jours des InfoAlertes: https://help.scotiabank.com/en/article/how-do-i-get-notifications-about-my-accounts | Banque Scotia, différences entre les alertes de fraude et les InfoAlertes: https://help.scotiabank.com/article/how-are-scotia-fraud-alerts-different-from-scotia-infoalerts',
  '2026/12/08/card-fraud-alert-verification'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/08/t1135-biens-etrangers-deux-seuils',
  'tax',
  'article',
  'Les deux seuils du T1135 allégeraient des tâches différentes',
  'Le seuil de production proposé dépasserait 200 000 $ CA. La méthode simplifiée serait accessible sous 500 000 $ CA. Le travail épargné dépend aussi du dépositaire.',
  '<p>Un contribuable dont le coût des biens étrangers déterminés a culminé à 180 000 $ CA n’aurait plus à produire le T1135 selon le projet de loi C-43. À 350 000 $ CA, une mesure distincte de l’ARC pourrait remplacer la déclaration détaillée par la méthode simplifiée. Le budget propose d’appliquer les deux mesures aux années se terminant après 2026. Le coût maximal en dollars canadiens se calcule par contribuable.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Ottawa propose deux allègements pour les détenteurs de biens étrangers déterminés. Le premier élèverait le seuil à partir duquel il faut produire la déclaration de renseignements T1135. Le deuxième élargirait l’accès à la méthode simplifiée pour les contribuables qui doivent encore produire le formulaire. Une personne dont le coût a culminé à 180 000 $ CA et une autre à 350 000 $ CA pourraient toutes deux bénéficier d’un allègement, mais les données à réunir changeraient de façon différente.</p>
<p>La Chambre a renvoyé le projet de loi C-43 en comité après la deuxième lecture le 7 décembre. L’article 70 fixerait le seuil de production à plus de 200 000 $ CA de coût total, contre plus de 100 000 $ CA actuellement, pour les années d’imposition et exercices se terminant après 2026. Le même jour, l’ARC a présenté sa mesure distincte pour faire passer à moins de 500 000 $ CA le plafond de la méthode simplifiée. Le budget prévoit d’appliquer les deux mesures aux années se terminant après 2026. Le communiqué de l’ARC ne donne pas de modalités de mise en œuvre propres au formulaire. Pour 2026, un particulier continue d’appliquer les règles en vigueur.</p>
<h2>Deux seuils, trois résultats possibles</h2>
<p>HDQ a appliqué les règles actuelles et les seuils proposés à quatre portefeuilles fictifs de biens étrangers déterminés. À un coût maximal de 180 000 $ CA, les règles actuelles permettent la partie A, alors que le projet de loi dispenserait le contribuable de produire le formulaire. À 225 000 $ CA, la partie A s’applique dans les deux cas si la structure actuelle est maintenue. À 350 000 $ CA, le contribuable passerait de la partie B à la partie A si la mesure simplifiée entre en vigueur sous la forme prévue. À 520 000 $ CA, la déclaration détaillée reste nécessaire. Pour les cas limites, les deux seuils sont stricts : le coût doit dépasser 200 000 $ CA pour déclencher la production et rester sous 500 000 $ CA pour permettre la méthode simplifiée.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">CE QUI POURRAIT CHANGER DANS LE T1135</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">350 000 $</span>
<span style="font-size:13px;color:#8a3030;">De la méthode détaillée à la méthode simplifiée</span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">COÛT MAXIMAL EN DOLLARS CANADIENS</span>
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
var margin = {left:40, right:24, top:18, bottom:46};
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
var navy="#1A3560", ink="#4A5568", grey="#56585B", line="#D0D0D0";
var green="#397955", red="#8A3030", pale="#F0F6F0", risk="#FCF5F4";
svg.setAttribute("role","img");
svg.appendChild(el("title",{},"CE QUI POURRAIT CHANGER DANS LE T1135"));
Rc(0,0,W,H,"#FFFFFF");

var rows=[[180,"Partie A","Aucun T1135"],[225,"Partie A","Partie A"],[350,"Partie B","Partie A"],[520,"Partie B","Partie B"]];
T(25,56,"COÛT MAXIMAL","start",15,grey,"700");
T(283,56,"RÈGLES ACTUELLES","middle",15,grey,"700");
T(526,56,"SI LES DEUX MESURES S’APPLIQUENT","middle",15,grey,"700");
rows.forEach(function(d,i){
  var y=94+i*45;
  if(i===2) Rc(14,y-19,650,38,pale);
  L(20,y+21,660,y+21,line,.65);
  T(25,y+5,d[0]+" 000 $","start",20,ink,"700");
  T(283,y+5,d[1],"middle",18,ink,i===2?"700":"400");
  T(526,y+5,d[2],"middle",18,i===2?green:navy,i===2?"700":"400");
});
pill(650,184,"PARTIE A",0);
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">ARC, formulaire T1135; projet de loi C-43, art. 70; Finances Canada, budget de 2026 &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Scénarios fondés sur le coût total maximal au cours de l’année. Les résultats supposent l’application des deux seuils proposés et le maintien de la structure actuelle de la partie A.</p>
<p>Il faut déterminer le coût total le plus élevé des biens détenus simultanément pendant l’année. Additionner les maxima atteints à des dates différentes peut gonfler le résultat si les placements ont été transférés, vendus et remplacés. Une photo de fin d’année peut au contraire le sous-estimer. Un portefeuille qui a atteint 350 000 $ CA avant de finir décembre à 190 000 $ CA reste un cas à 350 000 $ CA. La valeur marchande au 31 décembre ne permet pas de calculer ce coût maximal.</p>
<p>Le critère s’applique à chaque entité canadienne déterminée. Si deux conjoints possèdent chacun en propre 180 000 $ CA de biens visés, chacun applique le seuil à 180 000 $ CA. Une seule personne qui détient les deux ensembles simultanément applique le seuil à 360 000 $ CA. Selon les paramètres proposés et la structure actuelle du formulaire, aucun des conjoints n’aurait de déclaration à produire dans le premier scénario, tandis que le contribuable du deuxième scénario produirait une déclaration simplifiée.</p>
<h2>L’allègement dépend du dépositaire</h2>
<p>Prenons deux clients qui détiennent les mêmes actions américaines dans des comptes imposables. Pour les biens admissibles détenus auprès d’un courtier canadien inscrit en valeurs mobilières ou d’une société de fiducie canadienne, la catégorie 7 de la partie B permet actuellement de regrouper les données par pays et par courtier ou société de fiducie. Le préparateur peut s’appuyer sur les relevés du dépositaire dans la mesure où ils contiennent les champs requis. Pour les mêmes titres détenus directement ou par l’entremise d’un courtier étranger, cette option de regroupement ne s’applique pas. Il faut généralement renseigner les champs propres à chaque bien. Selon l’exemple de l’ARC, le pays à indiquer pour les actions d’une société américaine reste les États-Unis, même si le courtier est au Royaume-Uni.</p>
<p>Si l’ARC conserve la structure de la partie A, le détenteur direct ou le client d’un courtier étranger pourrait avoir davantage de données à transcrire sous la méthode détaillée et donc en économiser davantage en passant à la partie A. Celle-ci demande actuellement les types de biens, jusqu’à trois pays selon les coûts les plus élevés à la fin d’un mois, ainsi que les totaux des revenus et des gains ou pertes de disposition. Les pièces sur les coûts, les pays, les revenus et les dispositions demeureraient utiles. Le formulaire révisé précisera les champs qui seront conservés.</p>
<p>Un contribuable dispensé de produire le formulaire sous le seuil proposé devra encore pouvoir justifier son calcul. Les revenus étrangers et les dispositions demeurent soumis aux règles canadiennes de déclaration du revenu. Pour les dossiers de 2026, il faut donc distinguer les pièces qui étayent la déclaration de revenus de celles qui servent à remplir la déclaration de renseignements.</p>
<h2>Documents sources</h2>
<ul>
<li><a href="https://www.canada.ca/en/revenue-agency/news/2026/12/cra-announces-one-agency-perspective-to-improve-service-including-a-suite-of-initiatives-to-make-life-easier-for-small-businesses.html">ARC, annonce du 7 décembre 2026</a></li>
<li><a href="https://www.parl.ca/DocumentViewer/en/45-1/bill/C-43/first-reading">Projet de loi C-43, première lecture, article 70</a></li>
<li><a href="https://www.canada.ca/en/revenue-agency/services/tax/international-non-residents/information-been-moved/foreign-reporting/questions-answers-about-form-t1135.html">ARC, questions et réponses sur le formulaire T1135</a></li>
<li><a href="https://www.parl.ca/legisinfo/en/bill/45-1/c-43">Parlement du Canada, cheminement du projet de loi C-43</a></li>
<li><a href="https://budget.canada.ca/2026/report-rapport/tm-mf-en.html">Budget de 2026, déclaration des biens étrangers</a></li>
<li><a href="https://www.canada.ca/en/revenue-agency/services/forms-publications/forms/t1135.html">ARC, formulaire T1135, parties A et B</a></li>
<li><a href="https://www.parl.ca/Content/Bills/451/Government/C-43/C-43_1/C-43_1.PDF">Projet de loi C-43 en première lecture, PDF bilingue officiel</a></li>
</ul>',
  '<p>Reconstituez le coût maximal en dollars canadiens pour chaque contribuable, en tenant compte des dates et des périodes de détention qui se chevauchent. Repérez les clients près des seuils et demandez au fiscaliste ce que le courtier peut fournir et quels documents le détenteur direct ou le client d’un courtier étranger devra produire.</p>',
  '',
  '[{"value": "> 200 000 $", "label": "Seuil de production proposé dans le projet de loi"}, {"value": "< 500 000 $", "label": "Plafond proposé pour la méthode simplifiée"}, {"value": "2026", "label": "Règles actuelles pour les années civiles 2026"}]',
  'tax-180.jpg',
  'Trois ensembles de chemises de classement illustrent comment les pièces relatives aux biens étrangers peuvent être réparties entre différents dépositaires.',
  4,
  '2026-12-08T06:33:33',
  'T1135,fiscalité,biens étrangers,ARC',
  1,
  'ARC, annonce du 7 décembre 2026: https://www.canada.ca/en/revenue-agency/news/2026/12/cra-announces-one-agency-perspective-to-improve-service-including-a-suite-of-initiatives-to-make-life-easier-for-small-businesses.html | Projet de loi C-43, première lecture, article 70: https://www.parl.ca/DocumentViewer/en/45-1/bill/C-43/first-reading | ARC, questions et réponses sur le formulaire T1135: https://www.canada.ca/en/revenue-agency/services/tax/international-non-residents/information-been-moved/foreign-reporting/questions-answers-about-form-t1135.html | Parlement du Canada, cheminement du projet de loi C-43: https://www.parl.ca/legisinfo/en/bill/45-1/c-43 | Budget de 2026, déclaration des biens étrangers: https://budget.canada.ca/2026/report-rapport/tm-mf-en.html | ARC, formulaire T1135, parties A et B: https://www.canada.ca/en/revenue-agency/services/forms-publications/forms/t1135.html | Projet de loi C-43 en première lecture, PDF bilingue officiel: https://www.parl.ca/Content/Bills/451/Government/C-43/C-43_1/C-43_1.PDF',
  '2026/12/08/t1135-foreign-property-two-thresholds'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/08/emploi-novembre-heures-finance-construction',
  'economy',
  'article',
  'La finance a mené les gains d’emploi. La construction a ajouté deux fois plus d’heures.',
  'Les heures effectivement travaillées par personne occupée ont augmenté dans la construction et diminué dans la finance. Le commerce de gros et de détail a enregistré le plus fort gain d’heures parmi les branches d’activité.',
  '<p>La construction a ajouté environ 918 000 heures pendant la semaine de référence de novembre, contre 436 000 pour le groupe de la finance, malgré un gain d’emploi plus faible. À ratio d’heures par personne occupée inchangé depuis octobre, les deux gains auraient été beaucoup plus proches. Le commerce et le transport ont ensemble ajouté plus d’heures que la hausse nette nationale.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Le groupe de la finance et la construction ont mené les gains d’emploi au Canada en novembre. Les heures rapportées au nombre de personnes occupées ont toutefois augmenté dans la construction et reculé dans le groupe de la finance. Le commerce de gros et de détail, qui ne figurait pas en tête pour l’emploi, a ajouté le plus d’heures parmi les branches d’activité.</p>
<p>L’Enquête sur la population active du 4 décembre fait état d’une hausse nette de 23 900 personnes occupées et de 0,3 % des heures effectivement travaillées. Desjardins a relevé un rebond de l’emploi dans le secteur privé, dont la finance et la construction. Le rapprochement de deux tableaux de Statistique Canada permet de mesurer la contribution des branches ainsi que les baisses qui ont compensé leurs gains.</p>
<h2>Les heures ont augmenté plus vite que l’emploi dans la construction</h2>
<p>Selon les données désaisonnalisées, la construction a gagné 17 200 personnes occupées et environ 918 000 heures pendant la semaine de référence. Dans la finance, les assurances, les services immobiliers et les services de location et de location à bail, l’emploi a progressé de 23 700 personnes et les heures de quelque 436 000. La construction a donc ajouté plus du double des heures avec un gain d’emploi plus faible. Par rapport à octobre, les heures ont progressé de 1,5 % dans la construction et l’emploi de 1,0 %. Dans le groupe de la finance, les hausses étaient de 0,9 % et de 1,6 % respectivement.</p>
<p>Les heures totales divisées par l’emploi total donnent un ratio hebdomadaire descriptif. Celui-ci est passé de 36,52 à 36,69 dans la construction, soit une hausse de 0,47 %, et de 33,96 à 33,71 dans le groupe de la finance, soit un recul de 0,73 %. Le ratio a aussi reculé dans les services publics, où le gain d’emploi partait d’un niveau beaucoup plus bas. Pour l’ensemble des branches, le ratio est passé de 32,30 à 32,35.</p>
<p>HDQ a appliqué le ratio d’octobre de chaque branche à son emploi de novembre. À ratio constant, la hausse de l’emploi aurait ajouté environ 628 000 heures dans la construction et 805 000 dans la finance. Par rapport à ce repère, les heures observées ont été supérieures d’environ 289 000 dans la construction et inférieures de 369 000 dans la finance. Cette décomposition arithmétique repose sur des estimations publiées et ne permet pas de déterminer ce qui a fait changer les horaires individuels.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">LES HEURES PAR PERSONNE OCCUPÉE</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">−0,73 %</span>
<span style="font-size:13px;color:#8a3030;">Groupe de la finance, variation mensuelle</span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">CANADA | DONNÉES DÉSAISONNALISÉES</span>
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
var margin = {left:40, right:24, top:18, bottom:46};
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
var navy="#1A3560", ink="#4A5568", grey="#56585B", line="#D0D0D0";
var green="#397955", red="#8A3030", pale="#F0F6F0", risk="#FCF5F4";
svg.setAttribute("role","img");
svg.appendChild(el("title",{},"LES HEURES PAR PERSONNE OCCUPÉE"));
Rc(0,0,W,H,"#FFFFFF");

var rows=[["Construction",0.47],["Finance",-0.73],["Services publics",-1.11],["Toutes les branches",0.14]];
var x=function(v){return 423+v*157;};
[-1.5,-1,-.5,0,.5,1,1.5].forEach(function(v){
  L(x(v),38,x(v),264,v===0?ink:line,v===0?1.45:.65,null,.85);
  T(x(v),287,(v>0?"+":"")+String(v).replace(".",",")+" %","middle",14,grey);
});
rows.forEach(function(d,i){
  var y=65+i*54, end=x(d[1]), base=x(0), color=d[1]>0?green:red;
  T(12,y+6,d[0],"start",18,ink,i<2?"700":"400");
  Rc(Math.min(base,end),y-9,Math.abs(end-base),18,color,.91);
  if(i!==1) T(end+(d[1]>0?9:-9),y+5,(d[1]>0?"+":"")+d[1].toFixed(2).replace(".",",")+" %",d[1]>0?"start":"end",15,color,"700");
});
pill(x(rows[1][1])+72,119,"−0,73 %",-20);
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Statistique Canada, tableaux 14-10-0355-02 et 14-10-0289-02. Calculs de HDQ. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Novembre par rapport à octobre 2026. Le ratio divise les heures effectivement travaillées à l’emploi principal par le nombre publié de personnes occupées. Il ne suit pas les horaires individuels.</p>
<h2>Le commerce et le transport ont pesé davantage que le classement de l’emploi ne le suggère</h2>
<p>Le commerce de gros et de détail a ajouté environ 1,073 million d’heures, et le transport et l’entreposage environ 741 000. Ensemble, ils ont ajouté 1,814 million d’heures, contre une hausse nationale nette de 1,742 million. Les hausses peuvent dépasser 100 % du solde quand d’autres branches reculent. La fabrication a cédé environ 1,075 million d’heures, et les services d’enseignement, 876 000. Dans l’ensemble, les services ont ajouté environ 1,874 million d’heures, tandis que le secteur des biens en a perdu près de 132 000, malgré le gain de la construction.</p>
<p>Un seul mois peut amplifier l’écart. Depuis novembre 2025, les heures dans la construction ont progressé de 1,8 % et l’emploi de 3,6 %, dans l’ordre inverse de la variation mensuelle. Dans le groupe de la finance, les heures ont reculé de 0,3 % et l’emploi est demeuré à peu près stable. La comparaison annuelle n’établit pas de changement durable des ratios de novembre.</p>
<h2>Ce que la lecture de novembre permet de conclure</h2>
<p>Les heures couvrent la semaine du 8 au 14 novembre et se rapportent à l’emploi principal, qu’elles soient rémunérées ou non. Le temps supplémentaire, les vacances, la maladie et la météo peuvent influer sur le numérateur. Le tableau de l’emploi donne des erreurs-types mensuelles de 11 100 pour la finance et de 13 100 pour la construction. Le tableau des heures donne des erreurs-types de variation mensuelle d’environ 615 000 heures pour la finance, 727 000 pour la construction et 2,156 millions au pays. Ces valeurs sont élevées par rapport aux variations observées et limitent la portée du classement. Pour transposer les erreurs-types au ratio, il faudrait connaître la relation statistique entre les deux estimations. Ces ratios comparent les estimations publiées et ne retracent pas les heures des mêmes personnes.</p>
<p>À la veille de la décision de la Banque du Canada du 9 décembre, l’enquête indique une progression modeste des heures à l’échelle nationale, avec des variations concentrées dans certaines branches. La construction a bénéficié à la fois d’un gain d’emploi et d’un ratio d’heures plus élevé. Pour comprendre la hausse nationale des heures, le commerce et le transport méritent autant d’attention que les branches en tête des gains d’emploi.</p>
<h2>Documents sources</h2>
<ul>
<li><a href="https://www150.statcan.gc.ca/t1/tbl1/en/tv.action?pid=1410035502&amp;request_locale=en">Statistique Canada, emploi par industrie, tableau 14-10-0355-02</a></li>
<li><a href="https://www150.statcan.gc.ca/t1/tbl1/en/tv.action?pid=1410028902&amp;request_locale=en">Statistique Canada, heures travaillées par industrie, tableau 14-10-0289-02</a></li>
<li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261204/dq261204a-eng.htm">Statistique Canada, Enquête sur la population active, 4 décembre 2026</a></li>
<li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261204/t002a-eng.htm">Statistique Canada, tableau 2 du communiqué</a></li>
<li><a href="https://www.desjardins.com/en/savings-investment/economic-studies/canada-employment-december-4-2026.html">Desjardins, analyse de l’Enquête sur la population active du 4 décembre</a></li>
<li><a href="https://www.bankofcanada.ca/2025/08/bank-canada-publishes-2026-schedule-policy-interest-rate-announcements-other-major-publications/">Banque du Canada, calendrier des annonces de taux de 2026</a></li>
</ul>',
  '<p>Comparez les heures et l’emploi dans vos échanges sur la prochaine décision de taux. Vérifiez si l’écart entre la construction et la finance se maintient dans les prochaines enquêtes avant d’en tirer une conclusion sur la demande.</p>',
  '',
  '[{"value": "+0,47 %", "label": "Heures par personne occupée dans la construction"}, {"value": "−0,73 %", "label": "Heures par personne occupée dans la finance"}, {"value": "+1,073 M", "label": "Heures dans le commerce de gros et de détail"}]',
  'economy-180.jpg',
  'Des travailleurs dans un escalier intérieur illustrent la contribution de la construction aux heures effectivement travaillées.',
  4,
  '2026-12-08T06:35:33',
  'emploi,heures travaillées,construction,finance,Statistique Canada',
  1,
  'Statistique Canada, emploi par industrie, tableau 14-10-0355-02: https://www150.statcan.gc.ca/t1/tbl1/en/tv.action?pid=1410035502&request_locale=en | Statistique Canada, heures travaillées par industrie, tableau 14-10-0289-02: https://www150.statcan.gc.ca/t1/tbl1/en/tv.action?pid=1410028902&request_locale=en | Statistique Canada, Enquête sur la population active, 4 décembre 2026: https://www150.statcan.gc.ca/n1/daily-quotidien/261204/dq261204a-eng.htm | Statistique Canada, tableau 2 du communiqué: https://www150.statcan.gc.ca/n1/daily-quotidien/261204/t002a-eng.htm | Desjardins, analyse de l’Enquête sur la population active du 4 décembre: https://www.desjardins.com/en/savings-investment/economic-studies/canada-employment-december-4-2026.html | Banque du Canada, calendrier des annonces de taux de 2026: https://www.bankofcanada.ca/2025/08/bank-canada-publishes-2026-schedule-policy-interest-rate-announcements-other-major-publications/',
  '2026/12/08/november-employment-hours-finance-construction'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/08/inde-pois-jaunes-delai-expedition-droits-douane',
  'geo',
  'article',
  'L’Inde prolonge l’accès aux pois jaunes. Deux droits de douane demeurent.',
  'Une cargaison peut satisfaire à l’échéance d’expédition du 31 mars 2027 et demeurer assujettie à deux prélèvements. La distinction indique ce qu’un accord commercial pourrait changer.',
  '<p>L’Inde permet l’importation d’une cargaison de pois jaunes dûment enregistrée si son connaissement de mise à bord est daté au plus tard du 31 mars 2027. Un texte douanier distinct prévoit un taux normal de 10 % et un prélèvement agricole de 20 % pour les connaissements visés. Une prolongation du délai et une réduction des droits modifieraient des clauses différentes d’un contrat d’exportation canadien.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Une cargaison canadienne de pois jaunes peut remplir les conditions d’entrée en Inde et être assujettie à deux prélèvements à l’importation. L’avis de politique commerciale fixe au 31 mars 2027 l’échéance du connaissement de mise à bord. Un avis douanier distinct prévoit un taux normal de 10 % et un prélèvement de 20 % pour les infrastructures et le développement agricoles. Ce dernier avis vise les connaissements délivrés à compter du 1er novembre 2025. Les deux textes règlent des questions différentes pour la même ligne tarifaire.</p>
<p>Selon Affaires mondiales Canada, le Canada et l’Inde ont achevé sept cycles de négociation en vue d’un accord de partenariat économique global. Le compte rendu du 6 décembre fait état de progrès, sans concession publiée sur les pois jaunes. Les deux avis indiens permettent de préciser ce qu’une concession pourrait apporter à un exportateur.</p>
<h2>Ce que le contrat peut chiffrer avant un accord</h2>
<p>La Direction générale du commerce extérieur de l’Inde classe les pois jaunes, sous le numéro 07131010, dans la catégorie des importations libres si les conditions d’enregistrement et de connaissement prévues par l’avis 70/2025-26 sont satisfaites. Cette prorogation n’impose ni prix minimal d’importation ni restriction de port. C’est la date du connaissement de mise à bord qui compte. La date de la prise de contact par l’acheteur ou de l’arrivée de la cargaison n’entre pas dans ce critère. Pour un contrat à terme qui approche de l’échéance, la date d’expédition a donc sa propre valeur commerciale.</p>
<p>L’avis 46/2025-Customs du ministère des Finances fixe séparément le taux normal et le prélèvement agricole. Reuters a indiqué en octobre que l’Inde envisageait des changements et a cité un taux de 30 % pour les pois jaunes. La seule prolongation de la période d’importation ne permet pas de retirer cette charge d’un prix d’hiver. Le graphique isole les deux composantes prévues par l’avis. Il exclut les autres taxes, frais, coûts de transport ou de conformité. Il ne donne pas de prix rendu complet.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">DEUX RÈGLES INDIENNES SUR LES POIS JAUNES</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">10 % + 20 %</span>
<span style="font-size:13px;color:#8a3030;">Deux prélèvements douaniers</span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">NUMÉRO TARIFAIRE 07131010</span>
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
var margin = {left:40, right:24, top:18, bottom:46};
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
var navy="#1A3560", ink="#4A5568", grey="#56585B", line="#D0D0D0";
var green="#397955", red="#8A3030", pale="#F0F6F0", risk="#FCF5F4";
svg.setAttribute("role","img");
svg.appendChild(el("title",{},"DEUX RÈGLES INDIENNES SUR LES POIS JAUNES"));
Rc(0,0,W,H,"#FFFFFF");

var rates=[10,20];
T(39,44,"ADMISSIBILITÉ DE LA CARGAISON","start",17,navy,"700");
L(45,82,627,82,navy,1.8);
Ci(606,82,5,navy);
T(43,114,"Inscrire la cargaison au système de suivi des importations","start",16,ink);
T(628,67,"31 MARS 2027","end",17,navy,"700");
T(628,141,"Échéance du connaissement de mise à bord","end",15,grey);
L(40,159,635,159,line,.7);
T(39,194,"DEUX PRÉLÈVEMENTS PRÉVUS PAR L’AVIS DOUANIER","start",17,navy,"700");
var x=42, unit=16;
Rc(x,213,rates[0]*unit,22,navy);
Rc(x+rates[0]*unit,213,rates[1]*unit,22,ink);
T(x+rates[0]*unit/2,260,"Taux normal de 10 %","middle",16,ink,"700");
T(x+(rates[0]+rates[1]/2)*unit,260,"Prélèvement agricole de 20 %","middle",16,ink,"700");
pill(x+(rates[0]+rates[1])*unit+64,224,"TOTAL 30 %",0);
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Inde, avis 70/2025-26 de la DGFT et avis 46/2025-Customs du ministère des Finances &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Les taux visent les connaissements admissibles à compter du 1er novembre 2025. Le total couvre les deux prélèvements de l’avis et exclut les autres frais.</p>
<h2>Trois modifications aux effets financiers distincts</h2>
<p>Une prolongation de la période d’expédition donnerait accès à de nouvelles dates de mise à bord selon les conditions prévues. Une baisse de taux au cours de la période déjà ouverte réduirait le coût des cargaisons actuellement admissibles. Un engagement durable sur les droits et les conditions d’accès permettrait de fixer des prix plus longtemps à l’avance en réduisant le risque que les règles changent avant l’expédition.</p>
<p>Une concession publiée devrait préciser quel prélèvement elle touche, si une taxe distincte subsiste et comment l’admissibilité est établie. Le passage du taux normal de 10 % à zéro laisserait subsister le prélèvement de 20 % si l’avis qui le prévoit demeurait inchangé. Une prolongation de la seule période d’expédition maintiendrait les deux taux publiés. La distinction compte pour les contrats déjà admissibles.</p>
<p>Les données canadiennes illustrent l’intérêt de disposer de plusieurs débouchés. Elles ne disent pas à quelle vitesse une cargaison de pois jaunes pourrait être réacheminée. Les perspectives de novembre d’Agriculture et Agroalimentaire Canada placent la Chine et l’Inde en tête des débouchés canadiens pour les pois secs en août et en septembre, toutes variétés de pois confondues. Le rapport chiffre par ailleurs à environ 200 $ CA la tonne la prime des pois verts sur les pois jaunes depuis le début de la campagne, contre 86 $ CA durant la campagne précédente. Le classement agrégé des destinations ne donne donc pas le prix auquel pourrait être réacheminée une cargaison de pois jaunes.</p>
<p>Le prochain document à examiner est un texte tarifaire ou commercial indien daté, ou le texte d’un accord s’il est publié. Un communiqué peut faire avancer le calendrier des négociations. Pour rendre une cargaison moins coûteuse ou plus facile à expédier, une modification doit toucher les droits, les dates ou les conditions d’admissibilité applicables au connaissement.</p>
<h2>Documents sources</h2>
<ul>
<li><a href="https://www.canada.ca/en/global-affairs/news/2026/12/minister-sidhu-strengthens-canada-india-economic-ties-during-visit-to-mumbai-and-new-delhi.html">Affaires mondiales Canada, bilan de la visite commerciale du 6 décembre</a></li>
<li><a href="https://egazette.gov.in/WriteReadData/2026/271571.pdf#page=2">Inde, DGFT, avis 70/2025-26</a></li>
<li><a href="https://egazette.gov.in/WriteReadData/2025/267254.pdf#page=2">Inde, ministère des Finances, avis 46/2025-Customs</a></li>
<li><a href="https://agriculture.canada.ca/en/sector/crops/reports-statistics/canada-outlook-principal-field-crops-2026-11-19">Agriculture et Agroalimentaire Canada, perspectives du 19 novembre</a></li>
<li><a href="https://www.reuters.com/world/americas/india-considers-cutting-import-duties-pulses-cool-prices-sources-say-2026-10-01/">Reuters, article du 1er octobre sur les droits applicables aux légumineuses</a></li>
<li><a href="https://www.caalley.com/cus25/cst-46-2025.pdf#page=1">Ministère des Finances, autre copie de l’avis 46/2025-Customs</a></li>
</ul>',
  '<p>Pour évaluer la marge d’un exportateur de légumineuses, demandez qui assume le droit ordinaire, le prélèvement agricole et les coûts d’un retard d’expédition. Suivez les textes officiels indiens pour repérer quelle condition modifierait ces risques.</p>',
  '',
  '[{"value": "31 mars 2027", "label": "Échéance du connaissement de mise à bord"}, {"value": "10 %", "label": "Taux normal indiqué dans l’avis douanier"}, {"value": "20 %", "label": "Prélèvement pour les infrastructures et le développement agricoles"}]',
  'geo-180.jpg',
  'Des pois secs tombent d’une pelle d’échantillonnage, dans une scène illustrative de la récolte visée par les règles d’importation indiennes.',
  3,
  '2026-12-08T06:37:33',
  'Inde,pois jaunes,droits de douane,commerce',
  1,
  'Affaires mondiales Canada, bilan de la visite commerciale du 6 décembre: https://www.canada.ca/en/global-affairs/news/2026/12/minister-sidhu-strengthens-canada-india-economic-ties-during-visit-to-mumbai-and-new-delhi.html | Inde, DGFT, avis 70/2025-26: https://egazette.gov.in/WriteReadData/2026/271571.pdf#page=2 | Inde, ministère des Finances, avis 46/2025-Customs: https://egazette.gov.in/WriteReadData/2025/267254.pdf#page=2 | Agriculture et Agroalimentaire Canada, perspectives du 19 novembre: https://agriculture.canada.ca/en/sector/crops/reports-statistics/canada-outlook-principal-field-crops-2026-11-19 | Reuters, article du 1er octobre sur les droits applicables aux légumineuses: https://www.reuters.com/world/americas/india-considers-cutting-import-duties-pulses-cool-prices-sources-say-2026-10-01/ | Ministère des Finances, autre copie de l’avis 46/2025-Customs: https://www.caalley.com/cus25/cst-46-2025.pdf#page=1',
  '2026/12/08/india-yellow-peas-import-window-customs-duty'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/08/ovintiv-albright-redemarrage-responsabilite-vendeurs',
  'market',
  'article',
  'Ovintiv achète Albright après sa remise en service. Que couvre le contrat?',
  'Le contrat de rachat de CSV limite la responsabilité des vendeurs quant au rendement d’Albright. La hausse de trésorerie prévue par Ovintiv reste chiffrée à l’échelle du réseau.',
  '<p>Ovintiv a annoncé l’achat de CSV Midstream huit jours après la remise en service d’Albright. Le contrat limite la responsabilité des vendeurs liée au rendement de l’usine. Si la transaction se conclut, il attribue à l’acheteur le bénéfice de certaines indemnités d’assurance pour interruption des activités. Les documents publics ne chiffrent ni ces indemnités ni le débit réel depuis la reprise.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Ovintiv a annoncé son acquisition de CSV Midstream pour environ 1,2 G$ US huit jours après la reprise à l’usine de traitement de gaz d’Albright. La société prévoit une hausse annuelle d’environ 170 M$ US des flux de trésorerie d’exploitation, selon une mesure non conforme aux PCGR, pour l’ensemble du réseau acquis. Le contrat limite la responsabilité des vendeurs pour les problèmes de rendement d’Albright, dont l’arrêt qui a pris fin le 29 novembre. La vitesse du retour à la normale et les protections contractuelles répondent à deux questions distinctes.</p>
<p>Le contrat situe le début de la panne vers le 21 juillet. Le 7 décembre, Ovintiv a indiqué qu’Albright était en service et que le débit augmentait graduellement. Le communiqué ne donne pas de série de mesures du débit depuis la reprise. Remettre une usine en service, retrouver son plein débit et disposer d’un recours sont trois étapes distinctes. Le communiqué confirme la première et décrit des progrès vers la deuxième. Le contrat fixe la portée de la troisième.</p>
<h2>La clause couvre davantage que le précédent arrêt</h2>
<p>L’article 11.3 limite largement la responsabilité contractuelle des vendeurs pour les problèmes de rendement d’Albright. La définition de l’article 1.1 englobe la panne et s’étend aux questions passées, présentes ou futures touchant le rendement, l’état, la réparation ou le débit. Une exception encadrée vise l’inexactitude ou le manquement à une déclaration ou garantie de l’article 4 dans la mesure où elle porte sur l’exploitation, l’entretien, la réparation, le rendement ou l’état à compter de la signature. Un débit inférieur aux attentes ne suffit pas à établir un tel manquement.</p>
<p>L’article 11.3 réserve expressément l’application de l’article 11.1. Celui-ci prévoit en principe que les déclarations et garanties des vendeurs prennent fin à la clôture et limite leur responsabilité correspondante, sous réserve notamment de la fraude. Il préserve aussi un recours éventuel à l’assurance des déclarations et garanties, selon les conditions de la police.</p>
<p>Une disposition distincte, l’article 7.3(b), attribue au bénéfice de l’acheteur, si la transaction se conclut, les indemnités reçues par les entités acquises au titre des interruptions d’activité ou des pertes de revenus visées. Elle englobe expressément les indemnités attribuables à une période antérieure à la signature. Cette affectation représente une source de trésorerie éventuelle distincte d’un recours contre les vendeurs. Le contrat publié ne chiffre aucune indemnité liée à Albright. Il mentionne des informations propres à l’usine qui nuancent certaines déclarations des vendeurs, sans publier tout le détail nécessaire pour estimer le montant assuré en cas de nouvel arrêt.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">L’ESTIMATION DES FLUX DE TRÉSORERIE DE CSV</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">170 M$ US</span>
<span style="font-size:13px;color:#8a3030;">Estimation de la société</span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">HAUSSE ANNUELLE HORS PCGR | M$ US</span>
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
var margin = {left:40, right:24, top:18, bottom:46};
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
var navy="#1A3560", ink="#4A5568", grey="#56585B", line="#D0D0D0";
var green="#397955", red="#8A3030", pale="#F0F6F0", risk="#FCF5F4";
svg.setAttribute("role","img");
svg.appendChild(el("title",{},"L’ESTIMATION DES FLUX DE TRÉSORERIE DE CSV"));
Rc(0,0,W,H,"#FFFFFF");

var parts=[["Économies de frais",80],["Droits fixes de tiers",40],["Synergies",50]];
var total=parts.reduce(function(s,d){return s+d[1];},0);
var x=function(v){return 205+v*2.43;};
var sum=0;
[0,40,80,120,160].forEach(function(v){
  L(x(v),32,x(v),270,line,.7,null,.85);
  T(x(v),288,String(v),"middle",14,grey);
});
parts.forEach(function(d,i){
  var y=58+i*54, prior=sum;
  sum+=d[1];
  T(12,y+5,d[0],"start",17,ink,"700");
  Rc(x(prior),y-10,x(sum)-x(prior),20,i===2?green:navy);
  T((x(prior)+x(sum))/2,y+5,String(d[1]),"middle",15,"#FFFFFF","700");
  L(x(sum),y+10,x(sum),y+44,ink,.7,"3 3",.75);
});
T(12,225,"Total estimé","start",17,ink,"700");
L(x(0),220,x(total),220,navy,1.8);
Ci(x(total),220,5,navy);
pill(x(total),220,total+" M$ US",-17);
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Ovintiv, formulaire 8-K, pièce 99.1, 7 décembre 2026 &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Estimation de la direction pour tout le réseau. Les synergies comprennent le temps de fonctionnement, l’optimisation du réseau et les frais généraux. La part d’Albright demeure inconnue.</p>
<h2>Une seule rubrique du calcul mentionne le temps de fonctionnement</h2>
<p>Ovintiv estime les économies de frais de capital à quelque 80 M$ US par an, les revenus tirés de droits fixes facturés à des tiers à 40 M$ US et les synergies à 50 M$ US. Ces dernières comprennent l’amélioration du temps de fonctionnement, l’optimisation du réseau et la diminution des frais généraux. Les synergies représentent environ 29 % de l’amélioration annoncée. Ce pourcentage ne plafonne pas l’exposition à Albright. Un débit plus faible pourrait toucher plusieurs éléments selon les modalités de traitement, d’acheminement et de tarification. Inversement, les 50 M$ US ne sont pas entièrement menacés si la reprise est lente dans une seule usine. La société n’isole pas la part d’Albright.</p>
<p>Ovintiv soutient que la propriété commune doit faciliter la coordination des arrêts et permettre aux usines de prendre le relais. La possibilité de traiter le gaz ailleurs à un coût comparable ou d’assurer les revenus de tiers par contrat pourrait limiter les conséquences d’un retard. Le communiqué ne précise pas assez les modalités et les volumes par installation pour chiffrer ces avantages. Retrancher les 170 M$ US en bloc masquerait les hypothèses qui restent à vérifier.</p>
<p>Le contrat fixe un prix de base ajustable de 1,7 G$ CA, annoncé par Ovintiv à environ 1,2 G$ US. Ovintiv prévoit une clôture au premier trimestre de 2027, sous réserve de l’autorisation canadienne en matière de concurrence et d’autres conditions. Elle prévoit aussi une hausse d’environ 4 % de ses flux de trésorerie disponibles par action en 2027, selon une mesure non conforme aux PCGR, et une dette nette d’environ 4,5 G$ US à la fin du trimestre après les acquisitions de CSV et de Logan, sur la base des prix à terme de l’époque. Le calendrier des économies importe. Les données les plus utiles seraient le débit mensuel réel, les coûts et la capacité de traitement disponible. Les recours financiers demandent un examen distinct des clauses qui s’appliqueraient en cas de débit insuffisant.</p>
<h2>Documents sources</h2>
<ul>
<li><a href="https://www.sec.gov/Archives/edgar/data/1792580/000095014226003215/eh260864030_ex0201.htm">Ovintiv, convention d’achat, articles 1.1, 1.5, 2.2, 7.3, 11.1 et 11.3</a></li>
<li><a href="https://www.sec.gov/Archives/edgar/data/1792580/000095014226003215/eh260864030_ex9901.htm">Ovintiv, communiqué sur l’acquisition du 7 décembre 2026</a></li>
</ul>',
  '<p>Évaluez l’acquisition à partir du débit, de la capacité disponible ailleurs et des conditions tarifaires avant de retenir l’estimation d’Ovintiv. Suivez les indemnités d’assurance confirmées séparément des flux récurrents et des recours contre les vendeurs.</p>',
  '',
  '[{"value": "1,2 G$ US", "label": "Prix annoncé pour l’acquisition de CSV"}, {"value": "170 M$ US", "label": "Hausse annuelle attendue pour tout le réseau"}, {"value": "29 nov.", "label": "Remise en service d’Albright"}]',
  'market-180.jpg',
  'Le carter d’un compresseur illustre le type d’équipement en jeu dans la fiabilité du traitement du gaz.',
  4,
  '2026-12-08T06:39:33',
  'Ovintiv,Albright,CSV Midstream,traitement du gaz',
  1,
  'Ovintiv, convention d’achat, articles 1.1, 1.5, 2.2, 7.3, 11.1 et 11.3: https://www.sec.gov/Archives/edgar/data/1792580/000095014226003215/eh260864030_ex0201.htm | Ovintiv, communiqué sur l’acquisition du 7 décembre 2026: https://www.sec.gov/Archives/edgar/data/1792580/000095014226003215/eh260864030_ex9901.htm',
  '2026/12/08/ovintiv-albright-outage-vendor-liability'
);
