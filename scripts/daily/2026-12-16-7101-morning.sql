-- hdq-cycle: 1
-- kind: article
-- cycle_id: 2026-12-16-7101
-- slot: 0700
-- date: 2026-12-16
-- language: en
-- articles: 3

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/16/c7101-a1-auto-tariffs-january-rate-march-content',
  'geo',
  'article',
  'Canada’s auto tariff faces a January threat and a March deadline',
  'The threatened January increase would change the rate. A March renewal determines whether approved U.S. content stays out of the duty calculation.',
  '<p>Washington has threatened to raise tariffs on Canadian autos on Jan. 1. A separate March 1 deadline governs which vehicles keep approved U.S. content out of the duty calculation. For a US$40,000 car with US$12,000 in approved U.S. content, that treatment saves US$3,000 at the current 25% rate. It would save US$6,000 at 50% if the current calculation still applied.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Prime Minister Mark Carney said Tuesday that Canada would refuse a deal aimed solely at protecting the U.S. auto industry. Reuters reported that President Donald Trump had threatened a 50% tariff on Canadian autos and parts from Jan. 1 if there were no deal. As of HDQ’s Dec. 16 cutoff, the review found no implementing text specifying what would be covered or how the duty would be calculated.</p>
<p>An existing U.S. Commerce Department notice deals with a different question: how long importers can keep approved U.S. content out of the current tariff calculation. Existing determinations apply to qualifying vehicles imported before March 1, 2027. Importers should submit new documents by Dec. 30 for timely processing on models entering from March 1. Commerce also requires a new determination when sourcing or production changes reduce the U.S. content covered by an approval.</p>
<h2>How the two changes affect the bill</h2>
<p>The published Section 232 instructions generally apply a 25% duty to the entered value of a covered passenger vehicle. If the vehicle qualifies under the United States–Mexico–Canada Agreement and Commerce has approved its U.S. content, U.S. Customs treats the approved portion at zero under tariff code 9903.94.02 and the balance at 25% under 9903.94.03. Agreement eligibility alone leaves the full value subject to duty.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">U.S. duty on an illustrative Canadian passenger vehicle</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">US$6,000</span>
<span style="font-size:13px;color:#1A3560;">Approval gap at 50%</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Unchanged duty bases assumed</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function () {
  const _cs = document.currentScript;
  const spec = {"type": "tariff", "rows": [["Current 25%", 7000, 10000], ["Scenario 50%", 14000, 20000]], "alt": "At 25%, approved duty is US$7,000 versus US$10,000 without approval. At a hypothetical 50%, it is US$14,000 versus US$20,000."};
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
    text(x(tick),254,tick===0?''0'':tick/1000+''k'',{anchor:''middle'',size:15});
  });
  spec.rows.forEach(([label,approved,full],i) => {
    const y=90+i*102;
    text(12,y+5,label,{size:16,weight:700});
    line(x(approved),y,x(full),y,i===0?palette.navy:palette.red,1.8,i===0?''none'':''5 4'');
    dot(x(approved),y,palette.navy);
    dot(x(full),y,palette.red);
    text(x(approved),y+26,''$''+approved/1000+''k'',{anchor:''middle'',weight:650});
    text(x(full),y+26,''$''+full/1000+''k'',{anchor:''middle'',weight:650});
    if(i===1) pill((x(approved)+x(full))/2,y-27,''$''+(full-approved)/1000+''k gap'');
  });
  dot(211,25,palette.navy);
  text(225,30,''With approval'',{size:15});
  dot(410,25,palette.red);
  text(424,30,''Without approval'',{size:15});
  text(417,282,''Section 232 duty per vehicle (US$)'',{anchor:''middle'',size:15,fill:palette.grey});
  _cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source: U.S. Customs and Border Protection, CSMS #64624801 and #65649652. HDQ calculations. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Section 232 only. Illustrative US$40,000 entered value and US$12,000 approved U.S. content. The 50% case assumes the same taxable bases as the current treatment.</p>
<p>Take a US$40,000 vehicle with US$12,000 of approved U.S. content. At 25%, the importer pays US$7,000 on the remaining US$28,000, compared with US$10,000 without approval. If the rate doubled and the same duty bases applied, those bills would become US$14,000 and US$20,000. Even if the rate stays at 25%, losing approval in March would add US$3,000 to the example.</p>
<p>The separate Section 338 measure already adds 50% to listed Canadian goods. An October proclamation allows it to apply on top of Section 232 where both cover the same entry. HDQ checked the October 30 Customs list against code 8703.23.01 for the passenger vehicle in the example and found no match. The comparison covers Section 232 only. An actual entry, particularly for parts, requires its own classification and a check of all duties in force.</p>
<h2>Sources</h2>
<ul><li><a href="https://www.govinfo.gov/content/pkg/FR-2026-11-27/html/2026-24076.htm" target="_blank" rel="noopener noreferrer">U.S. Commerce Department, 91 FR 76749–50, Nov. 27, 2026</a></li><li><a href="https://content.govdelivery.com/accounts/USDHSCBP/bulletins/3da18a1" target="_blank" rel="noopener noreferrer">U.S. Customs and Border Protection, CSMS #64624801, Apr. 2, 2025</a></li><li><a href="https://content.govdelivery.com/accounts/USDHSCBP/bulletins/3e9bbf4" target="_blank" rel="noopener noreferrer">U.S. Customs and Border Protection, CSMS #65649652, July 16, 2025</a></li><li><a href="https://content.govdelivery.com/accounts/USDHSCBP/bulletins/430e931" target="_blank" rel="noopener noreferrer">U.S. Customs and Border Protection, CSMS #70314289, Oct. 29, 2026</a></li><li><a href="https://content.govdelivery.com/attachments/USDHSCBP/2026/10/29/file_attachments/3836209/Section%20338%20Canada%20Modified%20HTS%20LIST%2010.25.2026.pdf" target="_blank" rel="noopener noreferrer">U.S. Customs and Border Protection, Section 338 list effective Oct. 30, 2026</a></li><li><a href="https://www.reuters.com/world/americas/canadas-carney-says-he-wont-make-bad-deal-with-us-2026-12-15/" target="_blank" rel="noopener noreferrer">Reuters, Dec. 15, 2026</a></li><li><a href="https://www.govinfo.gov/content/pkg/FR-2026-10-30/pdf/2026-22292.pdf" target="_blank" rel="noopener noreferrer">U.S. presidential proclamation on Section 338, published Oct. 30, 2026</a></li></ul>',
  '<h3>Your Advisory Advantage</h3>
<p>For an exporter’s margin estimate, compare duties by vehicle model and entry date. Ask who is the importer of record and which clause governs whether the duty can be passed through. Recalculate when U.S. implementing instructions establish the rate or the amount it applies to.</p>',
  '',
  '[{"value": "US$3,000", "label": "Approval gap at 25% in the example"}, {"value": "US$6,000", "label": "Approval gap at 50% if the bases survive"}, {"value": "Dec. 30", "label": "Documents due for timely processing"}, {"value": "Mar. 1", "label": "New-entry approval boundary"}]',
  'geo-2026121671011.jpg',
  'Illustrative photograph of two finished vehicles on a rail loading deck, representing the model-by-model treatment of U.S. imports.',
  3,
  '2026-12-16T06:47:03',
  'Canada,autos,tariffs,USMCA,customs',
  1,
  'U.S. Commerce Department, 91 FR 76749–50, Nov. 27, 2026 — https://www.govinfo.gov/content/pkg/FR-2026-11-27/html/2026-24076.htm; U.S. Customs and Border Protection, CSMS #64624801, Apr. 2, 2025 — https://content.govdelivery.com/accounts/USDHSCBP/bulletins/3da18a1; U.S. Customs and Border Protection, CSMS #65649652, July 16, 2025 — https://content.govdelivery.com/accounts/USDHSCBP/bulletins/3e9bbf4; U.S. Customs and Border Protection, CSMS #70314289, Oct. 29, 2026 — https://content.govdelivery.com/accounts/USDHSCBP/bulletins/430e931; U.S. Customs and Border Protection, Section 338 list effective Oct. 30, 2026 — https://content.govdelivery.com/attachments/USDHSCBP/2026/10/29/file_attachments/3836209/Section%20338%20Canada%20Modified%20HTS%20LIST%2010.25.2026.pdf; Reuters, Dec. 15, 2026 — https://www.reuters.com/world/americas/canadas-carney-says-he-wont-make-bad-deal-with-us-2026-12-15/; U.S. presidential proclamation on Section 338, published Oct. 30, 2026 — https://www.govinfo.gov/content/pkg/FR-2026-10-30/pdf/2026-22292.pdf'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/16/c7101-a2-meta-data-centre-lease-guarantees',
  'market',
  'article',
  'Meta’s four-year data-centre leases carry up to US$41.5 billion in guarantees',
  'If Meta leaves a campus, it can owe a payment tied to the property’s value. Financing terms determine how much could reach creditors.',
  '<p>Meta’s Louisiana and Texas data-centre ventures each start with a four-year lease. Its September filing shows up to US$41.493 billion in residual-value guarantees. If Meta leaves and the contract conditions apply, the property’s value can determine what Meta owes. Investors with both Meta bonds and infrastructure or private-credit funds can use those terms to trace shared exposure.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Bank of Canada Governor Tiff Macklem said Tuesday that Canadian banks’ direct exposure to AI financing was modest and growing. He also pointed to loans to funds and other non-bank financial institutions that may finance AI projects. The 60% rise he cited over three years is for lending to that whole category. The speech gives no figure for the AI subset.</p>
<p>Meta’s September filing shows how risk moves between the tenant and the owners of a data-centre project. Meta holds 20% of each of its Texas and Louisiana ventures. The filing says their leases will start in 2028 and 2029, respectively. Both start with four years and can run to 20 years if Meta exercises its renewal options.</p>
<h2>When a departure can trigger a payment</h2>
<p>If Meta terminates or declines to renew a lease and the other contract conditions are met, the most it would pay under the guarantee for a property is the gap between its fair value and an agreed threshold. With a hypothetical US$1 billion threshold and US$800 million fair value, that gap would be US$200 million. At or above the threshold, the gap would be zero.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">How a residual-value guarantee can work</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">US$200M</span>
<span style="font-size:13px;color:#1A3560;">Illustrative fair-value shortfall</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Modelled example</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function () {
  const _cs = document.currentScript;
  const spec = {"type": "guarantee", "rows": [[600, 400], [800, 200], [1000, 0], [1200, 0]], "alt": "At a hypothetical US$1 billion threshold, US$800 million in property value leaves a US$200 million shortfall. At and above the threshold there is no shortfall."};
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
    text(87,y(tick)+5,''$''+tick,{size:15,anchor:''end''});
  });
  text(100,24,''Potential payment (US$ millions)'',{size:16,weight:700});
  line(x(1000),41,x(1000),225,palette.navy,1,''4 4'');
  const path=points.map(([px,py],i)=>(i===0?''M'':''L'')+px+'' ''+py).join('' '');
  add(''path'',{d:path+'' L ''+x(1200)+'' ''+y(0)+'' L ''+x(600)+'' ''+y(0)+'' Z'',fill:palette.paleRed});
  add(''path'',{d:path,fill:''none'',stroke:palette.red,''stroke-width'':1.8});
  spec.rows.forEach(([fair],i)=>{
    const [px,py]=points[i];
    dot(px,py,i===1?palette.red:palette.navy);
    text(px,251,''$''+fair.toLocaleString(''en-CA''),{size:15,anchor:''middle''});
  });
  pill(points[1][0],points[1][1]-31,''$200M'');
  text(x(1000)+14,72,''Illustrative threshold'',{size:15,weight:650});
  text(375,280,''Property fair value (US$ millions)'',{size:15,anchor:''middle'',fill:palette.grey});
  _cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source: Meta Platforms, Sept. 30, 2026 Form 10-Q, Note 5. HDQ calculation. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Illustrative US$1 billion threshold for one property. A shortfall translates into a payment only if the contract conditions are met.</p>
<p>Meta reported a US$41.493 billion maximum across the two guarantees as of Sept. 30, alongside US$18.476 billion of lease commitments. Meta judged payments under the guarantees were not probable and recorded no liability for them. The US$28.091 billion year-end 2025 figure covered Louisiana before the Texas venture was added in July 2026. The US$13.402 billion increase in the reported maximum therefore cannot tell investors how the risk at the Louisiana campus changed.</p>
<p>Meta provided the guarantees to the ventures. For a holder of Meta bonds, a payment would be a cash outflow from Meta. For a project lender, the effect depends on whether guarantee proceeds are pledged to creditors, who gets paid first, and how much the site could earn from a replacement tenant. Even when the guarantee pays, those terms can leave some loss with the project’s investors or creditors. The public records reviewed do not identify a Canadian bank or fund as a lender to either venture.</p>
<h2>Sources</h2>
<ul><li><a href="https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm" target="_blank" rel="noopener noreferrer">Meta Platforms, Sept. 30, 2026 Form 10-Q</a></li><li><a href="https://www.bankofcanada.ca/2026/12/financial-stability-in-the-age-of-ai/" target="_blank" rel="noopener noreferrer">Bank of Canada, Financial stability in the age of AI, Dec. 15, 2026</a></li><li><a href="https://investor.atmeta.com/investor-news/press-release-details/2025/Meta-Announces-Joint-Venture-with-Funds-Managed-by-Blue-Owl-Capital-to-Develop-Hyperion-Data-Center/" target="_blank" rel="noopener noreferrer">Meta Platforms, Hyperion venture announcement, Oct. 21, 2025</a></li></ul>',
  '<h3>Your Advisory Advantage</h3>
<p>When a portfolio owns Meta bonds and infrastructure or private-credit funds, check whether the same projects appear in the funds. Ask the manager to identify the borrower, the collateral and who receives a guarantee payment.</p>',
  '',
  '[{"value": "US$41.493B", "label": "Maximum guarantees across both ventures at Sept. 30"}, {"value": "US$18.476B", "label": "Reported lease commitments"}, {"value": "4 years", "label": "Initial lease term at each campus"}, {"value": "20 years", "label": "Total lease period with renewals"}]',
  'market-2026121671012.jpg',
  'Illustrative photograph of outdoor cooling equipment on a data-centre campus. The guarantees discussed in the article are tied to property value under specified conditions.',
  3,
  '2026-12-16T06:45:03',
  'AI,data centres,Meta,credit,guarantees',
  1,
  'Meta Platforms, Sept. 30, 2026 Form 10-Q — https://www.sec.gov/Archives/edgar/data/1326801/000162828026066773/meta-20260930.htm; Bank of Canada, Financial stability in the age of AI, Dec. 15, 2026 — https://www.bankofcanada.ca/2026/12/financial-stability-in-the-age-of-ai/; Meta Platforms, Hyperion venture announcement, Oct. 21, 2025 — https://investor.atmeta.com/investor-news/press-release-details/2025/Meta-Announces-Joint-Venture-with-Funds-Managed-by-Blue-Owl-Capital-to-Develop-Hyperion-Data-Center/'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/16/c7101-a3-battery-production-support-funding-lapse',
  'economy',
  'article',
  'Ottawa used less than 3% of its battery production funding in 2025–26',
  'The C$2.08 billion gap measures unused fiscal-year spending authority. Future payments turn on eligible output and quarterly claims at two Ontario plants.',
  '<p>Innovation, Science and Economic Development Canada spent C$56.6 million of C$2.14 billion available for two battery production agreements in 2025–26, or 2.65%. The Parliamentary Budget Officer confirmed the C$2.08 billion in unused funds is already reflected in lower capital investment. Future payments depend on eligible production and claims at the Windsor and St. Thomas plants.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>The Parliamentary Budget Officer (PBO) reported Tuesday that about C$2.1 billion in battery manufacturing support went unused in 2025–26. Innovation, Science and Economic Development Canada’s figures put it at C$2,079,938,817: C$2,136,563,719 available to spend less C$56,624,902 spent. The department attributed the gap to lower-than-forecast cell and module production after demand projections changed and production shifted toward energy storage.</p>
<p>Finance Canada already counted the battery amount in the C$3.0 billion of lower capital investment it identified between the spring forecast and Budget 2026. The PBO classifies the amount as lapsed: Ottawa neither spent it that year nor moved those particular funds to later years. Future payments can still arise under the agreements if production qualifies and Parliament provides spending authority.</p>
<h2>How production turns into a claim</h2>
<p>The two agreements cover production at NextStar Energy in Windsor and PowerCo in St. Thomas. Parliament provides annual spending authority through the Estimates. Manufacturers submit production claims every quarter and a progress report once a year.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">Federal battery production support</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">2.65%</span>
<span style="font-size:13px;color:#1A3560;">Share of authority used</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Fiscal 2025–26</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function () {
  const _cs = document.currentScript;
  const spec = {"type": "battery", "authority": 2136563719, "used": 56624902, "alt": "The program used C$56.6 million, or 2.65% of C$2.137 billion in available federal authority in 2025\u201326."};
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
  text(boundary+47,57,''C$56.6M used'',{size:18,weight:700});
  pill(boundary+71,73,''2.65%'');
  text((boundary+start+span)/2,150,''C$2.080B unused'',{anchor:''middle'',size:19,weight:700,fill:palette.red});
  line(start,195,start+span,195,palette.grid);
  line(start,188,start,202,palette.grid);
  line(start+span,188,start+span,202,palette.grid);
  text((start+start+span)/2,221,''C$2.137B total authority'',{anchor:''middle'',size:17,weight:700});
  text((start+start+span)/2,265,''Federal fiscal year 2025–26'',{anchor:''middle'',size:15,fill:palette.grey});
  _cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source: ISED, 2025–26 Supplementary Information Tables. HDQ calculations. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Federal authorities available and used for the two production agreements combined.</p>
<p>The plants were at different stages. NextStar reported making its millionth cell in February 2026, after commercial cell production started in November 2025. The department said PowerCo’s St. Thomas facility was still under construction during the reporting period. The department’s spending table combines both agreements. It gives no product-level rates or basis for translating a disclosed cell count into a subsidy payment, and it does not show how storage cells qualify. Construction or investment support follows separate terms.</p>
<h2>Sources</h2>
<ul><li><a href="https://ised-isde.canada.ca/site/planning-performance-reporting/en/planning-and-performance-reporting/departmental-results-reports/2025-26-departmental-results-report/2025-26-supplementary-information-tables" target="_blank" rel="noopener noreferrer">ISED, 2025–26 Supplementary Information Tables</a></li><li><a href="https://www.pbo-dpb.ca/en/publications/NT-2627-019-S--why-direct-program-expenses-2025-26-were-lower-in-budget-2026-than-projected--pourquoi-charges-programmes-directes-2025-2026-etaient-inferieures-previsions-dans-budget-2026" target="_blank" rel="noopener noreferrer">Parliamentary Budget Officer, Dec. 15, 2026</a></li><li><a href="https://www.budget.canada.ca/2026/report-rapport/anx1-en.html" target="_blank" rel="noopener noreferrer">Finance Canada, Budget 2026, Annex 1, Nov. 5, 2026</a></li><li><a href="https://nextstar-energy.com/nextstar-energy-celebrates-one-millionth-battery-cell-made/" target="_blank" rel="noopener noreferrer">NextStar Energy, millionth battery cell announcement, Feb. 12, 2026</a></li></ul>',
  '<h3>Your Advisory Advantage</h3>
<p>For a supplier or issuer tied to either plant, watch for new spending authority in the Estimates, confirmed eligible production and disclosed payment claims. Those milestones can change a forward cash-flow estimate.</p>',
  '',
  '[{"value": "C$2.137B", "label": "2025–26 spending authority"}, {"value": "C$56.625M", "label": "2025–26 authority used"}, {"value": "C$2.080B", "label": "Unused during the fiscal year"}, {"value": "2.65%", "label": "Share of authority used"}]',
  'economy-2026121671013.jpg',
  'Illustrative photograph of prismatic battery cells in an inspection fixture, a view of the kind of output that underlies a production-based claim.',
  3,
  '2026-12-16T06:43:03',
  'Canada,batteries,federal spending,NextStar,PowerCo',
  1,
  'ISED, 2025–26 Supplementary Information Tables — https://ised-isde.canada.ca/site/planning-performance-reporting/en/planning-and-performance-reporting/departmental-results-reports/2025-26-departmental-results-report/2025-26-supplementary-information-tables; Parliamentary Budget Officer, Dec. 15, 2026 — https://www.pbo-dpb.ca/en/publications/NT-2627-019-S--why-direct-program-expenses-2025-26-were-lower-in-budget-2026-than-projected--pourquoi-charges-programmes-directes-2025-2026-etaient-inferieures-previsions-dans-budget-2026; Finance Canada, Budget 2026, Annex 1, Nov. 5, 2026 — https://www.budget.canada.ca/2026/report-rapport/anx1-en.html; NextStar Energy, millionth battery cell announcement, Feb. 12, 2026 — https://nextstar-energy.com/nextstar-energy-celebrates-one-millionth-battery-cell-made/'
);

