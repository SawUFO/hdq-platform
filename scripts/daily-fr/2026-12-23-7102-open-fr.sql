-- hdq-cycle: 1
-- kind: article
-- cycle_id: 2026-12-23-7102
-- slot: open
-- date: 2026-12-23
-- language: fr
-- articles: 1

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text, en_slug)
VALUES (
  '2026/12/23/c7102-a1-pib-concentration-emploi-salarie-octobre',
  'economy',
  'article',
  'Trois secteurs ont ajouté 16 000 emplois salariés pendant le rebond du PIB canadien',
  'La santé, les administrations publiques et les services professionnels ont généré plus que la totalité de la hausse nette de l’emploi salarié en octobre. Les postes vacants nuancent le portrait.',
  '<p>Le PIB réel du Canada a progressé de 0,2 % en octobre, mais trois secteurs de services ont ajouté 16 000 postes salariés nets, contre 14 400 à l’échelle nationale. Le reste de l’économie a perdu 1 600 postes nets. La santé arrive en tête des gains, alors que ses postes vacants ont atteint leur plus bas niveau depuis mars 2020. Cette distinction compte lorsqu’on évalue la stabilité du revenu des ménages.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Les actions canadiennes ont progressé mercredi après la publication du PIB d’octobre, conforme aux attentes. Selon Reuters, l’indice composé S&amp;P/TSX atteignait 35 141,20 points à 10 h 33 HE, en hausse de 0,54 %, les données renforçant les attentes d’un maintien du taux directeur en janvier. Mais les données sur l’emploi salarié publiées le même matin révèlent une amélioration inégale du marché du travail en octobre.</p>
<p>Les soins de santé et l’assistance sociale ont ajouté 7 800 postes, les administrations publiques 5 000, et les services professionnels, scientifiques et techniques 3 200. Ensemble, ces secteurs totalisent 16 000 postes, soit 111 % de la hausse nette nationale de 14 400. Les autres secteurs réunis ont donc perdu 1 600 postes nets. Seulement sept secteurs sur vingt ont enregistré une hausse. Il s’agit de variations des postes rémunérés, et non du nombre brut d’embauches ou de personnes nouvellement en emploi.</p><div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #D0D0D0;padding:10px 14px;display:flex;align-items:baseline;gap:10px 16px;flex-wrap:wrap;"><span style="font-size:13px;font-weight:700;color:#4A5568;">Croissance de l’emploi salarié en octobre</span><span style="font-size:20px;font-weight:700;color:#4A5568;">+16 000</span><span style="font-size:13px;color:#1A3560;">Trois secteurs réunis</span><span style="font-size:11px;color:#56585B;margin-left:auto;">Données désaisonnalisées, postes</span></div>
<div style="padding:10px 10px 4px;"><script>
(function(){
 const _cs=document.currentScript;const ns="http://www.w3.org/2000/svg",svg=document.createElementNS(ns,"svg");
 svg.setAttribute("viewBox","0 0 680 340");svg.setAttribute("width","100%");svg.setAttribute("font-family","-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif");for(const [k,v] of Object.entries({role:"img","aria-label":"Santé +7 800, administrations publiques +5 000, services professionnels +3 200, autres secteurs (solde) −1 600, Canada (solde) +14 400."}))svg.setAttribute(k,v);
 const ink="#4A5568",green="#397955",red="#8A3030",navy="#1A3560";
 const rows=[["Santé et assistance sociale", 7800], ["Administrations publiques", 5000], ["Services professionnels", 3200], ["Autres secteurs (solde)", -1600], ["Canada (solde)", 14400]];
 const x=v=>320+v/1000*20;
 function el(tag,attrs,txt){const e=document.createElementNS(ns,tag);for(const [k,v] of Object.entries(attrs))e.setAttribute(k,v);if(txt!==undefined)e.textContent=txt;svg.appendChild(e)}
 function txt(x,y,t,a={}){el("text",{x,y,fill:ink,"font-size":17,...a},t)}
 el("rect",{x:0,y:0,width:680,height:340,fill:"#FFFFFF"});
 el("rect",{x:x(-3_000),y:38,width:60,height:244,fill:"#FCF5F4"});
 el("rect",{x:x(0),y:38,width:300,height:244,fill:"#F0F6F0"});
 for(let v of [-3000,0,5000,10000,15000]){el("line",{x1:x(v),x2:x(v),y1:38,y2:282,stroke:v===0?ink:"#D0D0D0","stroke-width":v===0?1.3:0.65});txt(x(v),310,(v/1000).toString()+"k",{"text-anchor":"middle","font-size":15,fill:"#56585B"})}
 rows.forEach(([label,v],i)=>{let y=61+i*48,c=i===4?navy:(v>0?green:red);txt(8,y+6,label,{"font-weight":i===4?700:500});el("rect",{x:Math.min(x(0),x(v)),y:y-9,width:Math.abs(x(v)-x(0)),height:18,fill:c});if(i!==4)txt(v>0?x(v)+9:x(v)-7,y+6,(v>0?"+":"")+v.toLocaleString("fr-CA"),{"text-anchor":v>0?"start":"end","font-size":15,"font-weight":700,fill:c});else{const label="+14 400",w=65,left=Math.min(680-w-8,x(v)-w/2);el("rect",{x:left,y:y-27,width:w,height:16,rx:3,fill:"#E8A825"});txt(left+w/2,y-15,label,{"text-anchor":"middle","font-size":13,"font-weight":700,fill:"#111111"})}});
 el("line",{x1:8,x2:668,y1:229,y2:229,stroke:"#ECECEC","stroke-width":1});_cs.parentNode.appendChild(svg);
})();
</script></div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source : Statistique Canada, EERH, octobre 2026, diffusion du 23 déc.; calcul de HDQ. | hdq.ca</div>
</div></div><p style="font-size:11px;color:#56585B;margin-top:4px;">Les autres secteurs correspondent au solde (14 400 moins 16 000), et non au seul nombre de postes perdus. Les chiffres sont arrondis.</p>
<h2>La production et l’emploi salarié racontent des histoires différentes</h2>
<p>La production de biens a progressé de 1,2 %, tandis que celle des services a reculé de 0,2 %. L’extraction minière et l’extraction de pétrole et de gaz ont crû de 3,2 %; la fabrication, de 1,3 %. La fabrication de machines a rebondi de 10,3 %, tandis que la production des raffineries de pétrole a augmenté de 6,9 % après des travaux d’entretien. Une reprise de production peut accroître la production sans hausse équivalente de l’emploi salarié. Le PIB mesure la valeur ajoutée corrigée de l’inflation, et non le revenu des ménages.</p>
<p>Le commerce de détail illustre la pression inverse : sa production réelle a diminué de 1,3 % et il a perdu 3 300 postes salariés. Toutefois, octobre n’a annulé qu’une partie du gain révisé de 8 800 postes en septembre; le bilan sur deux mois demeure positif de 5 500 postes. La dernière publication a aussi révisé la hausse nationale de septembre à 22 000 postes. Un seul mois ne suffit pas pour établir l’évolution des dépenses ou de l’emploi des ménages.</p>
<h2>La croissance de l’emploi ne signifie pas nécessairement une pénurie de main-d’œuvre</h2>
<p>Les soins de santé et l’assistance sociale représentent 62 900 des 131 900 postes salariés supplémentaires au pays sur un an, soit environ 48 %. Quinze des dix-huit industries du secteur ont enregistré une hausse. Les administrations publiques ont ajouté 12 700 postes; ensemble, les deux secteurs représentent 57 % de la hausse nette annuelle. Il s’agit de catégories d’industries, et non de mesures de propriété ou de financement publics. Les administrations publiques n’ont récupéré en octobre que 15 % des 34 400 postes perdus entre juin et septembre.</p>
<p>Pourtant, les soins de santé et l’assistance sociale comptaient 78 200 postes vacants en octobre, soit 20 200 de moins qu’un an auparavant et le plus bas niveau depuis mars 2020. C’est une baisse d’environ 21 %, parallèlement à une croissance de l’emploi de 2,5 %. À l’inverse, les postes vacants dans la fabrication ont augmenté de 9 400 sur un an pour atteindre 44 100, une hausse de 27,1 %, et le taux de postes vacants est passé de 2,2 % à 2,8 %. L’emploi peut croître tandis que les postes vacants diminuent : des postes peuvent avoir été pourvus ou les employeurs peuvent recruter moins. Les données ne permettent pas de départager ces causes. Les postes vacants mesurent les emplois non pourvus, et non les embauches futures.</p>
<p>La rémunération hebdomadaire moyenne au pays a progressé de 3,8 % sur un an pour atteindre 1 360 $, mais a peu varié en octobre; les heures hebdomadaires moyennes ont également peu changé par rapport au mois précédent. Le nombre de chômeurs par poste vacant est passé de 2,8 à 2,9. Ces données nuancent l’idée que la croissance de l’emploi salarié suffit à signaler une amélioration généralisée du pouvoir de gain des ménages.</p>
<h2>Les taux et les prochaines données</h2>
<p>La Banque du Canada a relevé son taux cible du financement à un jour à 2,75 % le 9 décembre, invoquant des pressions inflationnistes persistantes. L’estimation provisoire du PIB de novembre indique une contraction de 0,1 %, et Statistique Canada prévient que les révisions pourraient être plus importantes qu’à l’habitude. Les prochaines données sur l’emploi salarié paraîtront le 28 janvier, au lendemain de la décision de taux prévue le 27 janvier; celles du PIB de novembre suivront le 29 janvier. Les publications de décembre ne permettent donc pas d’établir l’effet de la dernière hausse de taux sur l’emploi.</p>
<p>L’enquête sur l’emploi salarié exclut les travailleurs autonomes et la plupart des emplois agricoles de son agrégat principal. Elle ne mesure ni le revenu disponible, ni la capacité de remboursement des dettes, ni les bénéfices des entreprises. Les données établissent une concentration des gains, mais pas de lien de causalité avec les pertes sur prêts ou les décisions de taux d’intérêt.</p><h2>Sources</h2><ul><li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261223/dq261223b-eng.htm" target="_blank" rel="noopener noreferrer">Statistique Canada, 23 décembre 2026 — Emploi, rémunération et heures de travail, et postes vacants, octobre 2026</a></li><li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261223/dq261223a-eng.htm" target="_blank" rel="noopener noreferrer">Statistique Canada, 23 décembre 2026 — Produit intérieur brut par industrie, octobre 2026</a></li><li><a href="https://ca.marketscreener.com/news/tsx-climbs-as-economic-data-tempers-near-term-rate-hike-worries-ce7959dade8bf026" target="_blank" rel="noopener noreferrer">Reuters, 23 décembre — niveau du TSX à 10 h 33 HE, article publié à 10 h 53</a></li><li><a href="https://www.bankofcanada.ca/2026/12/fad-press-release-2026-12-09/" target="_blank" rel="noopener noreferrer">Banque du Canada, 9 décembre 2026 — décision de politique monétaire</a></li></ul>',
  '<h3>Votre avantage-conseil</h3><p>Distinguez le secteur d’activité et les flux de trésorerie réels du client des données nationales de croissance. Pour discuter de la stabilité de l’emploi, suivez les variations de l’emploi salarié, des postes vacants, des heures et de la rémunération dans son secteur. Une hausse de l’emploi accompagnée d’une baisse des postes vacants ne transmet pas le même signal qu’une reprise de la production accompagnée d’une hausse des postes vacants.</p>',
  '',
  '[{"value": "+16 000", "label": "Gain net d’emplois salariés dans les trois principaux secteurs"}, {"value": "−1 600", "label": "Variation nette ailleurs (calcul)"}, {"value": "−20 200", "label": "Variation annuelle des postes vacants en santé"}, {"value": "+27,1 %", "label": "Hausse annuelle des postes vacants dans la fabrication"}]',
  'economy-2026122371021.jpg',
  'Vestiaire hospitalier illustratif : les soins de santé et l’assistance sociale ont représenté la plus grande part de la hausse nette de l’emploi salarié en octobre.',
  4,
  '2026-12-23T11:34:56',
  'Canada,PIB,emploi salarié,santé,TSX,Banque du Canada',
  1,
  'Statistique Canada, 23 décembre 2026 — Emploi, rémunération et heures de travail, et postes vacants, octobre 2026 | https://www150.statcan.gc.ca/n1/daily-quotidien/261223/dq261223b-eng.htm
Statistique Canada, 23 décembre 2026 — Produit intérieur brut par industrie, octobre 2026 | https://www150.statcan.gc.ca/n1/daily-quotidien/261223/dq261223a-eng.htm
Reuters, 23 décembre — niveau du TSX à 10 h 33 HE, article publié à 10 h 53 | https://ca.marketscreener.com/news/tsx-climbs-as-economic-data-tempers-near-term-rate-hike-worries-ce7959dade8bf026
Banque du Canada, 9 décembre 2026 — décision de politique monétaire | https://www.bankofcanada.ca/2026/12/fad-press-release-2026-12-09/',
  '2026/12/23/c7102-a1-gdp-payroll-concentration-october'
);
