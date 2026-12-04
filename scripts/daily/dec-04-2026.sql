INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/04/banking-app-transaction-after-disconnect',
  'behaviour',
  'article',
  'If a Transaction Reappears After You Disconnect a Banking App, Check the Date First',
  'Under Canada’s planned open banking rules, stopping the feed and asking an app to erase the data it already holds are separate steps. A dated record of each would give a client a better starting point if a transaction later turns up.',
  '<ul>
<li><strong>The posting date is the first clue.</strong><span> Compare when the bank posted the item with the effective withdrawal date.</span></li>
<li><strong>Withdrawal stops future sharing within its scope.</strong><span> Section 90 sets out confirmation, timing and notice to the supplying entity.</span></li>
<li><strong>Deletion takes a distinct request.</strong><span> The enacted duty is conditional and section 90 was flagged as out of force at cutoff.</span></li>
<li><strong>Draft rules distinguish notices from regulatory records.</strong><span> Written reasons would apply to specified cases. The five-year consent record is for the Bank of Canada.</span></li>
<li><strong>Use a four-part complaint file.</strong><span> Keep withdrawal scope and date, the deletion request, the bank posting date and the redisplay time.</span></li>
</ul>',
  '<p>Imagine a client disconnects a budgeting app on a Monday. On Friday a transaction appears in its spending history. It looks as though the app is still talking to the bank. The most useful next step is to look up the transaction at the bank and record when it posted. If it posted before the effective withdrawal date, the app may simply be showing a copy it already had. If the bank first made it available after that date, the client has a more specific question about the feed. Either way, the date it appeared on the screen tells the client very little by itself.</p>
<p>Canada’s consumer-driven banking framework gives those possibilities different evidentiary trails. The Financial Consumer Agency of Canada outlined the planned system on December 3, following the designation of a technical standards body and an external complaints body. The legal text and the draft regulations give a client three things to distinguish: the point at which new data should stop coming in, the separate request to delete data already received, and any explanation the app gives for keeping it.</p>
<h2>The date that starts the clock</h2>
<p>Section 90 of the Consumer-Driven Banking Act puts withdrawal with the participant that obtained consent. The participant must first explain the consequences and how deletion can be requested. Once the client confirms, the participant must stop receiving the data covered by the withdrawal immediately or on a later date the client specified, and notify the participant that provided it. A withdrawal can cover part of a consent, so the account and data scope matter as much as the time. The provision is flagged as out of force in the Justice Canada consolidation available at cutoff. This is how the enacted process is designed to work once applicable.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:12px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">The open banking complaint file</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">4 records</span>
<span style="font-size:13px;color:#56585B;">Withdrawal to redisplay</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">HYPOTHETICAL SEQUENCE</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function () {
  const node = document.currentScript;
  const ns = "http://www.w3.org/2000/svg";
  const {kind, rows, title, height} = {"kind": "behaviour", "rows": [["Confirm withdrawal", "Save the effective date and data scope."], ["Request deletion", "Keep the distinct request and any response."], ["Check bank posting", "Compare the bank’s record with withdrawal."], ["Capture redisplay", "Ask whether the source was a new feed or a copy."]], "title": "The open banking complaint file", "height": 300};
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
    label(37,31,"Hypothetical sequence",{"font-weight":700});
    line(53,58,53,252,c.navy,{"stroke-width":1.8});
    rows.forEach(([name, meaning],i) => {
      const y = 76 + i*57;
      dot(53,y,6,i===2?c.gold:c.navy);
      label(78,y-4,name,{"font-weight":700});
      label(78,y+16,meaning,{fill:c.sub});
    });
    pill(459,34,"Bank posting date");
  } else if (kind === "tax") {
    const x = v => 78 + v * 0.9;
    const y = v => 240-v*17;
    [0,5,10].forEach(v => {
      line(78,y(v),625,y(v));
      label(64,y(v)+5,v===0?"$0":"$"+v+"k",{"text-anchor":"end"});
    });
    rect(78,y(10)-4,547,8,c.pg);
    for (const balance of [0,40,200,400,540,600]) {
      line(x(balance),240,x(balance),246);
      label(x(balance),265,balance===0?"$0":"$"+balance+"k",center);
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
    label(136,109,"Unused plan reaches $10k at $40k",{fill:c.green});
    label(379,181,"Previously used plan",{fill:c.navy});
    line(523,176,x(556),y(4),c.navy);
    pill(481,48,"$580k threshold");
    line(x(580),54,x(580),y(10)-5,c.navy);
    label(87,293,"Eligible year-end value of the funding plan",{fill:c.sub,"font-size":13});
  } else if (kind === "economy") {
    const [quarters, breadth, ...industries] = rows;
    const x=i=>257+i*65;
    label(24,61,"Industries rising",{"font-weight":700});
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
    pill(26,302,"1 of 16 rose in all six quarters");
    label(25,327,"Selected industries below the full-industry count",{fill:c.sub,"font-size":13});
  } else if (kind === "geo") {
    const x=v=>231+v*11.9;
    const ref=x(20);
    for(const v of [0,10,20,30]) {
      line(x(v),51,x(v),247);
      label(x(v),270,v+" t",center);
    }
    line(ref,50,ref,247,c.navy,{"stroke-dasharray":"5 4"});
    pill(ref-49,34,"20 t test");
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
    label(59,289,"Dashed reference: $486.1M of selected cash uses",{fill:c.sub,"font-size":13});
  }
  node.parentNode.appendChild(svg);
})();

</script>
</div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source: Consumer-Driven Banking Act s. 90 and draft regulations ss. 43 and 45 &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:6px;">Illustrative sequence under the planned framework. A redisplay date alone does not identify when the app obtained the data.</p>
<p>For the hypothetical Monday disconnect, the useful details are which organization obtained consent, which account and data were included, when the client confirmed and whether they chose a later date. The useful question for the app is when and from whom it last received the specific item. A pending card payment, a final posting and a corrected transaction can carry different dates. In an advisor’s notes those dates should stay separate, along with the first time the client saw the app display it.</p>
<h2>One receipt cannot answer all three questions</h2>
<p>Section 90 makes deletion a separate request for the data covered by withdrawal. The request is subject to law and regulation. Draft section 45 distinguishes a legal bar on deleting data from data that has already been irreversibly altered so the client cannot reasonably be identified. Under the draft, the participant would give written reasons if it declined to delete on one of those grounds. A temporary legal bar would also require a statement of when deletion could take place and confirmation that the client need take no further action. An identifiable transaction still visible under a client’s account calls for a more specific explanation than a reference to anonymized analytics.</p>
<p>Draft section 43 would require an intelligible consent record to be kept for the Bank of Canada for five years after consent ceased to be valid, subject to specified exceptions. That is a regulatory record. The published text does not establish a universal consumer receipt, an entitlement under that draft provision to the participant’s raw logs, or proof that a cached copy was erased. The app’s written response, if one is due, and any internal complaint reference are practical records the client can keep. FCAC identifies OBSI as the planned external escalation path for unresolved complaints with participants.</p>
<h2>The evidence a client can take to a complaint</h2>
<p>A short timeline is enough to begin: the effective withdrawal and scope, the separate deletion request, the bank’s transaction date and the time the item was seen again. Keep the app’s reply with that timeline. Ask whether the entry was newly supplied, previously held under a lawful exception, or displayed from a copy. The framework is phased and these steps cannot be assumed to apply to an existing app connection. For a client today, the first question is how the app connects. FCAC distinguishes connections using an application programming interface (API) from screen scraping, which involves giving a third party online banking credentials. Establish the access method and whether the connection is covered before using the framework’s complaint sequence. A narrowly framed complaint can then ask what happened to one transaction, without requiring the client to diagnose the software.</p>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">What They''re Feeling</div>
<p>The client may feel that a visible transaction proves continued access, especially after taking an action that looked final.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">What to Say</div>
<div class="script-box">Let’s check the bank posting date against the effective withdrawal date. We can then ask the app a much more precise question about how it obtained the entry.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Who''s Affected</div>
<p>Clients connecting budgeting or other financial apps and then changing access, especially when several accounts are linked.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Action Checklist</div>
<div class="checklist-item">Save the confirmation, scope and effective date.</div>
<div class="checklist-item">Save the deletion request and its response separately.</div>
<div class="checklist-item">Check the posting date with the bank. Record redisplay separately.</div>
<div class="checklist-item">Confirm coverage and retain the complaint reference.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Follow-Up Email Template</div>
<div class="email-box" id="respond-email">
<strong>Subject:</strong> How to document the app entry<br><br>
Hi [Client Name],<br><br>
Please preserve the withdrawal confirmation and the app’s reply to your deletion request. Record which account and transaction are involved, when the bank posted it and when you saw it again. Share the timeline through our secure channel with unnecessary account details removed.<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized investment advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copy email</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Client Profiles to Target</div>
<p>Households that use several aggregation tools, clients consolidating accounts and clients who recently revoked sharing permissions.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Opening Line</div>
<div class="script-box">When you disconnect an app, which record shows what stopped and which record tells you what it still holds?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Value Proposition</div>
<p>A dated review identifies the account scopes, the app holding the data and the right question for each participant.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Discovery Questions</div>
<div class="checklist-item">Which apps still show an active connection?</div>
<div class="checklist-item">When did you confirm the withdrawal and was it partial?</div>
<div class="checklist-item">Did the app answer a separate deletion request?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Prospecting Email Template</div>
<div class="email-box" id="prospect-email">
<strong>Subject:</strong> Reviewing your account connections<br><br>
Hi [Prospect Name],<br><br>
We can help you make a short record of which services have access to which accounts and what evidence you would keep when withdrawing it. Would you like to set a time?<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized investment advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copy email</button>
</div>',
  '[{"value": "2", "label": "Separate actions"}, {"value": "5 years", "label": "Draft consent retention"}, {"value": "90", "label": "Act provision"}, {"value": "45", "label": "Draft deletion provision"}]',
  'behaviour-177.jpg',
  'A phone beside two disconnected cable ends illustrates the distinction between cutting a connection and removing data already received.',
  4,
  '2026-12-04T07:40:02',
  'entity:fcac,entity:obsi,theme:open-banking,theme:data-privacy',
  1,
  'Financial Consumer Agency of Canada (December 3, 2026), framework phases, participating organizations and external complaints: https://www.canada.ca/en/financial-consumer-agency/services/banking/open-banking.html | Justice Canada (Act consolidated to November 12, 2026), Consumer-Driven Banking Act, s. 90, withdrawal, confirmation, stop date and deletion: https://laws-lois.justice.gc.ca/eng/acts/C-36.78/section-90.html?txthl=90 | Canada Gazette Part I (June 27, 2026), proposed Consumer-Driven Banking Regulations, ss. 43 and 45: https://gazette.gc.ca/rp-pr/p1/2026/2026-06-27/html/reg3-eng.html'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/04/alda-2027-funding-plan-room',
  'tax',
  'article',
  'The Extra $10,000 of Annuity Room Could Take $580,000 in the Original Plan',
  'CRA’s 2027 increase changes the lifetime ceiling for advanced life deferred annuities. A retiree who already transferred $180,000 can use the full increase from an unused eligible plan with $40,000, if a provider accepts the purchase.',
  '<ul>
<li><strong>The 2027 lifetime limit is $190,000.</strong><span> CRA raised it $10,000 from 2026.</span></li>
<li><strong>The source plan has its own test.</strong><span> Prior-year transfers are added before applying 25%, then all earlier transfers from that plan are deducted.</span></li>
<li><strong>A previously used plan may require $580,000.</strong><span> This is the eligible year-end balance needed to fund a $10,000 first transfer after $180,000 of previous transfers from that plan.</span></li>
<li><strong>An unused plan needs $40,000 in the same scenario.</strong><span> The separate lifetime cap still applies.</span></li>
<li><strong>Confirm provider terms.</strong><span> The arithmetic establishes plan room only. Ask about premium minima, eligible funding accounts and acceptance.</span></li>
</ul>',
  '<p>Two retirees can have the same registered wealth, the same annuity purchase history and the same new $10,000 of lifetime room. One can use all of it from a $40,000 account. The other can have $550,000 in the account they intend to use and get only $2,500 through the plan-specific test. The difference comes from the plan that funded the original purchase.</p>
<p>The Canada Revenue Agency announced December 1 that the 2027 advanced life deferred annuity limit will be $190,000, up from $180,000 in 2026. An ALDA can defer the start of payments as late as the end of the year the annuitant turns 85. The additional room is for a premium funded by an eligible registered transfer. When a client is considering a 2027 transfer, the balance that enters the plan test is the eligible fair market value at December 31, 2026. Under CRA’s worksheet, the amount previously transferred from that particular plan can make the balance required for the same premium vary substantially.</p>
<h2>The two numbers to obtain from the carrier</h2>
<p>Start with two facts: eligible value at the prior year-end and the history of ALDA transfers from that plan. CRA Chart A adds prior-year transfers from the plan to the eligible balance and takes 25% of that sum. It then subtracts all earlier transfers from the plan, including any already made in the current year. If the result is negative, remaining plan room is zero. The proposed premium also has to fit under the separate lifetime limit across plans. Certain existing annuity or pension interests are excluded from the fair-market-value input under the worksheet. A broker statement total may need adjustment.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:12px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">ALDA room by originating plan</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">$10,000</span>
<span style="font-size:13px;color:#56585B;">Lifetime room in example</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">2027 TRANSFER</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function () {
  const node = document.currentScript;
  const ns = "http://www.w3.org/2000/svg";
  const {kind, rows, title, height} = {"kind": "tax", "rows": [[0.0, 0.0, 0.0], [40.0, 0.0, 10.0], [540.0, 0.0, 10.0], [560.0, 5.0, 10.0], [580.0, 10.0, 10.0], [600.0, 10.0, 10.0]], "title": "ALDA room by originating plan", "height": 300};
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
    label(37,31,"Hypothetical sequence",{"font-weight":700});
    line(53,58,53,252,c.navy,{"stroke-width":1.8});
    rows.forEach(([name, meaning],i) => {
      const y = 76 + i*57;
      dot(53,y,6,i===2?c.gold:c.navy);
      label(78,y-4,name,{"font-weight":700});
      label(78,y+16,meaning,{fill:c.sub});
    });
    pill(459,34,"Bank posting date");
  } else if (kind === "tax") {
    const x = v => 78 + v * 0.9;
    const y = v => 240-v*17;
    [0,5,10].forEach(v => {
      line(78,y(v),625,y(v));
      label(64,y(v)+5,v===0?"$0":"$"+v+"k",{"text-anchor":"end"});
    });
    rect(78,y(10)-4,547,8,c.pg);
    for (const balance of [0,40,200,400,540,600]) {
      line(x(balance),240,x(balance),246);
      label(x(balance),265,balance===0?"$0":"$"+balance+"k",center);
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
    label(136,109,"Unused plan reaches $10k at $40k",{fill:c.green});
    label(379,181,"Previously used plan",{fill:c.navy});
    line(523,176,x(556),y(4),c.navy);
    pill(481,48,"$580k threshold");
    line(x(580),54,x(580),y(10)-5,c.navy);
    label(87,293,"Eligible year-end value of the funding plan",{fill:c.sub,"font-size":13});
  } else if (kind === "economy") {
    const [quarters, breadth, ...industries] = rows;
    const x=i=>257+i*65;
    label(24,61,"Industries rising",{"font-weight":700});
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
    pill(26,302,"1 of 16 rose in all six quarters");
    label(25,327,"Selected industries below the full-industry count",{fill:c.sub,"font-size":13});
  } else if (kind === "geo") {
    const x=v=>231+v*11.9;
    const ref=x(20);
    for(const v of [0,10,20,30]) {
      line(x(v),51,x(v),247);
      label(x(v),270,v+" t",center);
    }
    line(ref,50,ref,247,c.navy,{"stroke-dasharray":"5 4"});
    pill(ref-49,34,"20 t test");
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
    label(59,289,"Dashed reference: $486.1M of selected cash uses",{fill:c.sub,"font-size":13});
  }
  node.parentNode.appendChild(svg);
})();

</script>
</div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source: Canada Revenue Agency Chart A and December 1, 2026 limit notice &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:6px;">First 2027 transfer, $180,000 lifetime history, all in prior years. The blue line assumes that history came from the source plan and the dashed line assumes an unused source plan.</p>
<p>Here is the calculation for a first 2027 transfer when all earlier purchases came from one eligible plan in prior years. That plan supplied $180,000. At a $550,000 eligible year-end value, one-quarter of $730,000 is $182,500. The amount left after the earlier $180,000 is $2,500. At $580,000 of eligible value the intermediate limit is $190,000, leaving the full $10,000.</p>
<p>A different eligible plan with no earlier ALDA transfers needs a quarter of $40,000, or $10,000. To hold everything else constant, imagine each retiree has a used plan worth $550,000 and a separate unused plan worth $40,000. Total eligible assets are $590,000 in both cases. Starting with the used account produces $2,500 of permitted room. Starting with the unused account produces $10,000, provided both are genuine eligible funding plans and the unused plan can fund the transfer. The same $190,000 lifetime cap binds the second choice.</p>
<h2>Where a quote changes the answer</h2>
<p>This is a statutory funding comparison, with no assumption that a carrier will accept a $10,000 add-on. Desjardins publicly announced an ALDA product in December 2023. A launch announcement cannot establish a current minimum premium, acceptance of multiple funding sources, or whether an existing contract allows an additional premium. Before treating the extra room as actionable, an advisor can ask a provider to identify the acceptable originating plan, contract and minimum premium in writing. The analysis assumes one first 2027 transfer and does not assume moving assets or changing a plan number resets the prior transfer history.</p>
<p>The $7,500 difference in available room also has a tax consequence. In this example, transferring $10,000 from the used plan despite the $2,500 plan limit would create a $7,500 excess. At the monthly 1% rate used on the CRA worksheet, that is $75 for a month in which the whole excess remains taxable. Before committing a premium, check the December 31 eligible value and transfer ledger for the exact funding plan.</p>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">What They''re Feeling</div>
<p>Clients may assume that a higher lifetime limit automatically adds the same purchasable premium from any registered account.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">What to Say</div>
<div class="script-box">The limit across your accounts has gone up. Let’s verify what the proposed source plan can transfer and whether the carrier can accept it.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Who''s Affected</div>
<p>Retirees who previously bought an ALDA, hold multiple eligible registered plans and want to allocate more income to later life.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Action Checklist</div>
<div class="checklist-item">Request the eligible December 31 fair market value for each funding plan.</div>
<div class="checklist-item">Reconcile earlier ALDA purchases by plan and calendar year.</div>
<div class="checklist-item">Test both the plan-specific and lifetime room.</div>
<div class="checklist-item">Confirm the provider’s minimum, timing and accepting contract in writing.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Follow-Up Email Template</div>
<div class="email-box" id="respond-email">
<strong>Subject:</strong> The account that could fund a 2027 ALDA purchase<br><br>
Hi [Client Name],<br><br>
Please bring the year-end values for the registered accounts you might use and the transfer records from any earlier annuity purchase. Once we have both, we can compare available room with written product terms.<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized investment advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copy email</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Client Profiles to Target</div>
<p>Households with several retirement accounts and previous ALDA buyers approaching a year-end planning review.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Opening Line</div>
<div class="script-box">Could your new annuity room depend on which account you use?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Value Proposition</div>
<p>We can test potential funding accounts using the same worksheet and flag any provider condition that changes the result.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Discovery Questions</div>
<div class="checklist-item">What purpose would the additional late-life income serve?</div>
<div class="checklist-item">Which account funded earlier purchases?</div>
<div class="checklist-item">What eligible value and minimum premium has each institution confirmed?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Prospecting Email Template</div>
<div class="email-box" id="prospect-email">
<strong>Subject:</strong> Checking the new annuity room<br><br>
Hi [Prospect Name],<br><br>
The 2027 lifetime limit is higher. The amount you can use can still depend on your earlier transfers and the specific plan that funds the next one. We can review those inputs together if this is on your retirement agenda.<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized investment advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copy email</button>
</div>',
  '[{"value": "$190,000", "label": "2027 lifetime ceiling"}, {"value": "$10,000", "label": "Increase from 2026"}, {"value": "$580,000", "label": "Used-plan threshold in example"}, {"value": "$40,000", "label": "Unused-plan threshold in example"}]',
  'tax-177.jpg',
  'Two channels at a winter reservoir illustrate why the account that funds an annuity can determine how much new room a retiree can use.',
  4,
  '2026-12-04T07:42:02',
  'entity:cra,theme:alda,theme:retirement-income,theme:registered-plans',
  1,
  'Canada Revenue Agency (December 1, 2026), 2027 advanced life deferred annuity dollar limit announcement: https://www.canada.ca/en/revenue-agency/services/tax/registered-plans-administrators/whats-new.html | Canada Revenue Agency (2026 calculation worksheet), How to purchase an ALDA, Chart A columns B–H, Chart B and chart notes: https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/rrsps-related-plans/alda.html | Finance Canada (March 19, 2019), Budget 2019, tax measures supplementary information, ALDA limits: https://publications.gc.ca/collections/collection_2019/fin/F1-23-3-2019-eng.pdf#page=363 | Desjardins (December 6, 2023), launch release, product availability at launch: https://www.desjardins.com/en/news/desjardins-advanced-life-deferred-annuities.html'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/04/unit-labour-cost-streak-industry-breadth',
  'economy',
  'article',
  'Canada’s Labour Costs Rose for Six Quarters. The Agriculture Group Went the Other Way.',
  'Unit labour costs finished higher in 15 of 16 industries. Agriculture, forestry, fishing and hunting was the exception, while accommodation and food services gave back nearly all of its early increase.',
  '<ul>
<li><strong>National unit labour costs rose for six quarters.</strong><span> The latest increase was 0.9% in Q3 2026.</span></li>
<li><strong>Fifteen industries finished higher.</strong><span> Agriculture, forestry, fishing and hunting recorded the only cumulative decline, at about 8%.</span></li>
<li><strong>Only one industry rose all six times.</strong><span> Professional services qualified on unrounded levels and had one rise of just 0.03%.</span></li>
<li><strong>Two customer-facing sectors split.</strong><span> Hospitality fell 1.1% in Q3 and arts, entertainment and recreation rose 2.7%.</span></li>
<li><strong>Test an issuer’s own economics.</strong><span> Hours, labour expense, output and realized selling prices help locate the margin impact.</span></li>
</ul>',
  '<p>Canada’s business labour cost rose for a sixth consecutive quarter in the December 3 productivity release. Across the six-quarter interval, 15 of 16 industries ended above their starting level. Agriculture, forestry, fishing and hunting was the only exception, down 8.0%. Accommodation and food services finished just 0.08% higher after declines in each of the last three quarters.</p>
<p>That distinction matters for lenders and investors who use a national cost figure as a shorthand for what is happening to a borrower’s margins. The national reading is evidence of a recurring economy-wide pressure. It provides a poor rule for deciding which client or company has faced that pressure without a break. Even two sectors whose customers spend part of the same discretionary budget went in opposite directions.</p>
<h2>How many rose, and how often?</h2>
<p>HDQ calculated six quarterly changes for each of the 16 business industries in Statistics Canada table 36-10-0207-01, using index levels from 2025 Q1 through 2026 Q3 in the December 3 vintage. An industry counted as rising when the later index exceeded the earlier one. The rising counts were 11, 13, 11, 11, nine and 13. These are unweighted counts. Using the published three-decimal levels preserves small positive changes that would display as zero at one decimal place. Professional services’ second-quarter 2026 increase was about 0.03%, so a screen that requires at least 0.05% would leave zero industries with six clear increases. At that threshold, between seven and 13 industries posted gains in a given quarter.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:12px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">Unit labour cost: breadth and persistence</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">9–13 of 16</span>
<span style="font-size:13px;color:#56585B;">Industries rising per quarter</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">DECEMBER 3 VINTAGE</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function () {
  const node = document.currentScript;
  const ns = "http://www.w3.org/2000/svg";
  const {kind, rows, title, height} = {"kind": "economy", "rows": [["25 Q2", "25 Q3", "25 Q4", "26 Q1", "26 Q2", "26 Q3"], [11, 13, 11, 11, 9, 13], ["Professional services", [0.8805669548889172, 1.86809970203472, 1.406510174911202, 1.2540414865404914, 0.02941999555112762, 0.6886558299020074]], ["Accommodation & food", [0.045725748759117835, 1.411690121117859, 0.36854501046752475, -0.35270686221255954, -0.26819199348779854, -1.1106333670993118]], ["Arts & recreation", [-1.8521783666238356, 1.2985790909946449, 2.4312798209686237, 4.114795455669684, 1.7690145306251903, 2.6852060784786635]], ["Retail trade", [-1.3982179575051434, 1.728242735993324, 1.7108398746124243, 0.9984884111521763, 2.6033308666406185, 0.8987034035656372]], ["Manufacturing", [2.939895631121714, 0.37357310847245806, 1.6923241775904652, 0.38214591792291586, -1.2540413441755716, 1.0963389225121523]], ["Construction", [0.09863342672538078, 0.020706890396282596, 1.441329535476421, 3.2484623288153047, 0.011587169595261848, -0.935725920221353]], ["Mining, oil & gas", [3.065168910547622, 0.48404805218742464, 0.5981576743629535, 0.4677528045348156, -0.17833892286447384, 4.834030308539994]]], "title": "Unit labour cost: breadth and persistence", "height": 340};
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
    label(37,31,"Hypothetical sequence",{"font-weight":700});
    line(53,58,53,252,c.navy,{"stroke-width":1.8});
    rows.forEach(([name, meaning],i) => {
      const y = 76 + i*57;
      dot(53,y,6,i===2?c.gold:c.navy);
      label(78,y-4,name,{"font-weight":700});
      label(78,y+16,meaning,{fill:c.sub});
    });
    pill(459,34,"Bank posting date");
  } else if (kind === "tax") {
    const x = v => 78 + v * 0.9;
    const y = v => 240-v*17;
    [0,5,10].forEach(v => {
      line(78,y(v),625,y(v));
      label(64,y(v)+5,v===0?"$0":"$"+v+"k",{"text-anchor":"end"});
    });
    rect(78,y(10)-4,547,8,c.pg);
    for (const balance of [0,40,200,400,540,600]) {
      line(x(balance),240,x(balance),246);
      label(x(balance),265,balance===0?"$0":"$"+balance+"k",center);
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
    label(136,109,"Unused plan reaches $10k at $40k",{fill:c.green});
    label(379,181,"Previously used plan",{fill:c.navy});
    line(523,176,x(556),y(4),c.navy);
    pill(481,48,"$580k threshold");
    line(x(580),54,x(580),y(10)-5,c.navy);
    label(87,293,"Eligible year-end value of the funding plan",{fill:c.sub,"font-size":13});
  } else if (kind === "economy") {
    const [quarters, breadth, ...industries] = rows;
    const x=i=>257+i*65;
    label(24,61,"Industries rising",{"font-weight":700});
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
    pill(26,302,"1 of 16 rose in all six quarters");
    label(25,327,"Selected industries below the full-industry count",{fill:c.sub,"font-size":13});
  } else if (kind === "geo") {
    const x=v=>231+v*11.9;
    const ref=x(20);
    for(const v of [0,10,20,30]) {
      line(x(v),51,x(v),247);
      label(x(v),270,v+" t",center);
    }
    line(ref,50,ref,247,c.navy,{"stroke-dasharray":"5 4"});
    pill(ref-49,34,"20 t test");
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
    label(59,289,"Dashed reference: $486.1M of selected cash uses",{fill:c.sub,"font-size":13});
  }
  node.parentNode.appendChild(svg);
})();

</script>
</div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source: Statistics Canada table 36-10-0207-01 &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:6px;">Each square compares adjacent seasonally adjusted index levels. Plus means higher cost per unit of output. The count covers all 16 industries. The grid displays seven selected industries.</p>
<p>The two top-level industry groups tell a complementary story. The services business aggregate rose in all six quarters and gained about 4.2% across the interval, while the goods business aggregate rose in five quarters and gained about 4.9%. The national expenditure-based measure is a different set of estimates from the industry series built on value added at basic prices. The industry counts show how often costs rose within industries. They do not add up to an explanation of how much each industry contributed to the national figure.</p>
<h2>Hospitality and entertainment split on compensation</h2>
<p>Accommodation and food services saw output per hour fall approximately 0.8% in the third quarter, but compensation per hour fell roughly 1.9%. Compensation therefore declined faster than productivity and the labour cost of producing one unit of output fell about 1.1%. Arts, entertainment and recreation saw output per hour fall about 2.3% while hourly compensation increased about 0.3%. Its unit labour cost rose about 2.7%. Retail, another business often grouped under consumer demand, saw unit labour costs increase about 0.9%. Over the full six-quarter interval, the entertainment industry’s cost per unit rose about 10.8%, compared with 0.08% in hospitality.</p>
<p>The release measures aggregate compensation, hours and real output, and a falling hourly figure can also reflect changes in the mix of workers and hours. The data do not by themselves show wage cuts for individuals or improved margins for employers. In a credit or portfolio review the next step is to compare the individual company’s hours and wage bill with its volume and realized prices. Two firms exposed to the same customer can face different labour arithmetic well before those differences show up in reported revenue.</p>
<p>A manufacturing borrower, for example, was in an industry with an approximately 1.1% Q3 increase after a 1.3% Q2 decline. Reading the quarter as part of an uninterrupted industry cost climb would miss that reversal. The Canada-wide streak establishes the macro backdrop. The sector calculation tells the advisor where to start asking for operating evidence.</p>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">What They''re Feeling</div>
<p>Business owners may hear that labour costs rose nationally and wonder why the numbers do not match their own recent payroll or volumes.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">What to Say</div>
<div class="script-box">We can compare compensation per hour with output per hour in your industry, then check what actually happened in your business.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Who''s Affected</div>
<p>Owners and investors with exposure to hospitality, entertainment, retail or labour-intensive service companies.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Action Checklist</div>
<div class="checklist-item">Identify the appropriate business industry classification.</div>
<div class="checklist-item">Compare hours, total compensation and physical or real output.</div>
<div class="checklist-item">Check changes in staffing mix and overtime.</div>
<div class="checklist-item">Reconcile any pricing response with realized prices or gross margins.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Follow-Up Email Template</div>
<div class="email-box" id="respond-email">
<strong>Subject:</strong> The labour-cost measures behind your margin review<br><br>
Hi [Client Name],<br><br>
For our next review, please bring the quarter’s payroll, hours and a measure of volume. We can use them to distinguish a change in labour cost per unit from a change in how much you sold.<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized investment advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copy email</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Client Profiles to Target</div>
<p>Owners reviewing pricing, lenders assessing cash-flow resilience and investors concentrated in service industries.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Opening Line</div>
<div class="script-box">Where did the quarter’s margin change start: paid hours, pay per hour, output or selling prices?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Value Proposition</div>
<p>A short operating bridge gives an owner or investor a better way to assess exposure than applying the national increase uniformly.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Discovery Questions</div>
<div class="checklist-item">Which cost is rising relative to the unit you sell?</div>
<div class="checklist-item">Have staffing or opening hours changed?</div>
<div class="checklist-item">How much of the latest price move actually reached realized revenue?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Prospecting Email Template</div>
<div class="email-box" id="prospect-email">
<strong>Subject:</strong> A labour-cost comparison for your business<br><br>
Hi [Prospect Name],<br><br>
The latest Canadian industry data show that hospitality and entertainment labour costs per unit moved in opposite directions. We can compare this backdrop with your own hours, payroll and output in a short operating review.<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized investment advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copy email</button>
</div>',
  '[{"value": "6", "label": "National quarters rising"}, {"value": "15 of 16", "label": "Industries rising over six quarters"}, {"value": "−8.0%", "label": "Agriculture group, cumulative"}, {"value": "−1.1%", "label": "Hospitality Q3 unit cost"}]',
  'economy-177.jpg',
  'A worker moving linens through an illustrative hotel corridor evokes the different labour and output measures within customer-facing services.',
  4,
  '2026-12-04T07:44:02',
  'entity:statistics-canada,theme:productivity,theme:labour-costs,theme:margins',
  1,
  'Statistics Canada (December 3, 2026), The Daily, labour productivity, hourly compensation and unit labour cost, tables 1 and 2 and methodology notes: https://www150.statcan.gc.ca/n1/daily-quotidien/261203/dq261203b-eng.htm | Statistics Canada (December 3, 2026 common vintage), Table 36-10-0207-01, seasonally adjusted index levels, Q1 2025–Q3 2026: https://www150.statcan.gc.ca/n1/tbl/csv/36100207-eng.zip'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/04/prepainted-steel-quota-two-constraints',
  'geo',
  'article',
  'A 20-Tonne Steel Order Exposes Two Bottlenecks in Canada’s Import Quotas',
  'Korea was down to 25 kilograms of product room, and Taiwan’s country limit left about 2.6 tonnes in one official snapshot. A switch to another origin depends on which federal product balance is correct.',
  '<ul>
<li><strong>Two quota limits apply.</strong><span> Product and country room both matter for shipment-specific permits.</span></li>
<li><strong>Korea had only 25 kg of product room.</strong><span> Its class 9 country cap still had more than two million kg of capacity.</span></li>
<li><strong>Taiwan showed about 2.6 tonnes of country room.</strong><span> The same report showed 31.373 tonnes left in the product pool.</span></li>
<li><strong>The official non-FTA snapshots disagree.</strong><span> An archived CSV showed only 63 kg of product room. Another origin could fit the HTML screen and fail the CSV screen.</span></li>
<li><strong>The current period ends December 29.</strong><span> Confirm actual origin, classification, permit status and any applicable charges before pricing a delivery.</span></li>
</ul>',
  '<p>A buyer planning to bring in 20 tonnes of pre-painted steel sheet before December 29 could find a different mill and run into the same Canadian quota. Global Affairs Canada administers two gates: the remaining quantity for the product and the remaining share for the origin country. A shipment has to fit through both for the full quantity to obtain in-quota treatment. The smaller figure matters, even when the other looks ample.</p>
<p>The December 4 federal reports offer an unusually sharp test. On the non-CUSMA free-trade partner side, the pre-painted class showed just 25 kilograms remaining against a 23,763,800-kilogram ceiling. On the non-FTA side, the federal HTML report stamped 12:47 a.m. Eastern showed 31,373 kilograms remaining. An archived official CSV observation from 2:39 a.m. Eastern showed 63 kilograms for that second pool. These are separate snapshots, and the amount or timing of any change between them could not be established by the reporting cutoff. Taken together, they make a switch of origin a question for a live permit check.</p>
<h2>Test the country and product limits together</h2>
<p>Korea had used 19,310,311 kilograms in the FTA HTML report. Its published maximum is 90% of the product ceiling, or 21,387,420 kilograms. With more than two million kilograms left under the country cap, Korea still fails the 20-tonne screen because there are only 25 kilograms of product room. Moving between countries within the same FTA pool does not change that shared figure.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:12px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">Effective room for a pre-painted steel order</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">20 tonnes</span>
<span style="font-size:13px;color:#56585B;">Full-shipment screen</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">DECEMBER 4 SNAPSHOTS</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function () {
  const node = document.currentScript;
  const ns = "http://www.w3.org/2000/svg";
  const {kind, rows, title, height} = {"kind": "geo", "rows": [["Korea • FTA HTML", 0.025, "25 kg"], ["Taiwan • non-FTA HTML", 2.595, "2.595 t"], ["India • non-FTA HTML", 31.373, "31.373 t"], ["Non-FTA • archived CSV", 0.063, "63 kg"]], "title": "Effective room for a pre-painted steel order", "height": 300};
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
    label(37,31,"Hypothetical sequence",{"font-weight":700});
    line(53,58,53,252,c.navy,{"stroke-width":1.8});
    rows.forEach(([name, meaning],i) => {
      const y = 76 + i*57;
      dot(53,y,6,i===2?c.gold:c.navy);
      label(78,y-4,name,{"font-weight":700});
      label(78,y+16,meaning,{fill:c.sub});
    });
    pill(459,34,"Bank posting date");
  } else if (kind === "tax") {
    const x = v => 78 + v * 0.9;
    const y = v => 240-v*17;
    [0,5,10].forEach(v => {
      line(78,y(v),625,y(v));
      label(64,y(v)+5,v===0?"$0":"$"+v+"k",{"text-anchor":"end"});
    });
    rect(78,y(10)-4,547,8,c.pg);
    for (const balance of [0,40,200,400,540,600]) {
      line(x(balance),240,x(balance),246);
      label(x(balance),265,balance===0?"$0":"$"+balance+"k",center);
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
    label(136,109,"Unused plan reaches $10k at $40k",{fill:c.green});
    label(379,181,"Previously used plan",{fill:c.navy});
    line(523,176,x(556),y(4),c.navy);
    pill(481,48,"$580k threshold");
    line(x(580),54,x(580),y(10)-5,c.navy);
    label(87,293,"Eligible year-end value of the funding plan",{fill:c.sub,"font-size":13});
  } else if (kind === "economy") {
    const [quarters, breadth, ...industries] = rows;
    const x=i=>257+i*65;
    label(24,61,"Industries rising",{"font-weight":700});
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
    pill(26,302,"1 of 16 rose in all six quarters");
    label(25,327,"Selected industries below the full-industry count",{fill:c.sub,"font-size":13});
  } else if (kind === "geo") {
    const x=v=>231+v*11.9;
    const ref=x(20);
    for(const v of [0,10,20,30]) {
      line(x(v),51,x(v),247);
      label(x(v),270,v+" t",center);
    }
    line(ref,50,ref,247,c.navy,{"stroke-dasharray":"5 4"});
    pill(ref-49,34,"20 t test");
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
    label(59,289,"Dashed reference: $486.1M of selected cash uses",{fill:c.sub,"font-size":13});
  }
  node.parentNode.appendChild(svg);
})();

</script>
</div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source: Global Affairs Canada Year 2 Q2 utilization reports and archived CSV &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:6px;">HTML examples show the smaller of product and country room. CSV shows reported product room only. The federal snapshots differ in vintage or endpoint.</p>
<p>Taiwan shows the reverse. In the non-FTA HTML report it had used 2,007,685 kilograms of a calculated 2,010,280-kilogram country maximum, leaving 2,595 kilograms. Even on the more generous HTML product balance, that origin falls short by 17,405 kilograms. Another non-FTA source could produce a different result. India had used 81,738 kilograms in that same HTML report, leaving enough country room for the example and, in the HTML view, enough product room as well. The later archived CSV product figure would rule out a full 20-tonne permit regardless of those country calculations. There is no assumed supplier, specification match or reservation of quota in the India example.</p>
<p>Other steel classes confirm that this is a product-specific problem. Non-FTA wire rod showed 314,519 kilograms of remaining product room in the same HTML snapshot. That is a useful control on the claim that the whole system is closed. It does not create capacity for pre-painted sheet or make a different classification permissible.</p>
<h2>The permit is the commercial hinge</h2>
<p>Global Affairs’ notice allows an application for a shipment-specific permit up to 15 days before expected entry. Under the notice, issuing a permit draws down the quota before the shipment arrives. A low published balance is therefore a measure of capacity for a new permit, while recorded shipments and duties are different questions. The current quarter ends December 29. The applicable order generally imposes a 50% surtax on covered over-quota steel, measured on value for duty. At an illustrative value for duty of $30,000, a full 50% charge would be $15,000 before evaluating other applicable measures. Neither report shows duties actually paid, finished shipments or the status of an individual permit. A valid permit already obtained, later capacity becoming available, or an entry in the next quarter could change the outcome.</p>
<p>A qualified United States or Mexican origin sits outside this particular tariff-rate quota, but a supplier’s ship-from address does not establish origin. A broker would still need to confirm classification, actual origin, specification, timing and any applicable separate surtax before quoting landed cost. For a December purchase the practical margin question is which party absorbs the extra charge if the permit is unavailable when needed. The conflicting public balances make that question immediate even for a buyer with several mills to call.</p>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">What They''re Feeling</div>
<p>Importers may expect a different mill or trade partner to resolve a delayed permit and feel pressure to commit before an order window closes.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">What to Say</div>
<div class="script-box">Before relying on that origin, let’s have your broker verify type, origin, available product room, available country room and the charge if it ships outside quota.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Who''s Affected</div>
<p>Steel processors and importers, companies with fixed-price customer commitments and lender files with working-capital exposure to a shipment.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Action Checklist</div>
<div class="checklist-item">Confirm the tariff classification and regulatory origin with the broker.</div>
<div class="checklist-item">Ask for dated product and country headroom and permit status.</div>
<div class="checklist-item">Price landed-cost and delivery sensitivities.</div>
<div class="checklist-item">Review the contract’s allocation of surtax and delay costs.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Follow-Up Email Template</div>
<div class="email-box" id="respond-email">
<strong>Subject:</strong> Two steel quota numbers to confirm<br><br>
Hi [Client Name],<br><br>
Please ask the broker for the class and origin-specific headroom, the permit status and the backup landed cost for the expected entry date. We can compare the results with the customer contract and cash plan.<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized investment advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copy email</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Client Profiles to Target</div>
<p>Owners financing December purchases, fabricators with imported inputs and credit teams funding inventory.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Opening Line</div>
<div class="script-box">Would a new supplier actually change the product and country quota limits affecting your order?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Value Proposition</div>
<p>A margin and cash bridge can quantify what a missed permit, delay or origin change means for a fixed-price sale.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Discovery Questions</div>
<div class="checklist-item">Which specific class and origin support the current quote?</div>
<div class="checklist-item">Who absorbs the charge if the permit is unavailable?</div>
<div class="checklist-item">What arrival dates and qualified alternatives fit the customer specification?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Prospecting Email Template</div>
<div class="email-box" id="prospect-email">
<strong>Subject:</strong> Testing the landed cost of a December steel order<br><br>
Hi [Prospect Name],<br><br>
Recent federal reports show why country and product room can give different answers. If your team has a time-sensitive steel order, we can review the cash impact using the broker’s permit and landed-cost estimates.<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized investment advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copy email</button>
</div>',
  '[{"value": "25 kg", "label": "FTA class 9 product room"}, {"value": "2,595 kg", "label": "Taiwan country room in HTML"}, {"value": "63 kg", "label": "Non-FTA product room in archived CSV"}, {"value": "50%", "label": "General over-quota surtax"}]',
  'geo-177.jpg',
  'Coils of painted sheet steel show the specific product class where a shipment may run up against both Canadian quota limits.',
  4,
  '2026-12-04T07:46:02',
  'entity:global-affairs-canada,theme:steel,theme:tariff-rate-quotas,theme:procurement',
  1,
  'Global Affairs Canada (December 4, 2026 00:47:05 ET), FTA Year 2 Q2 HTML class 9 product and Korea use: https://www.eics-scei.gc.ca/report-rapport/TRQ_FTA-Y2Q2.htm | Global Affairs Canada (December 4, 2026 00:47:05 ET), Non-FTA Year 2 Q2 HTML class 9 product, Taiwan and India, and class 12 control: https://www.eics-scei.gc.ca/report-rapport/TRQ_NFTA-Y2Q2.htm | HDQ archive of Global Affairs Canada CSV (December 4, 2026 07:39:35 UTC), Non-FTA Year 2 Q2 CSV record 13, as recorded in Ground Zero evidence; live endpoint can change: https://www.eics-scei.gc.ca/report-rapport/TRQ_NFTA-Y2Q2.csv | HDQ archive of Global Affairs Canada CSV (December 4, 2026 07:39:41 UTC), FTA Year 2 Q2 CSV record 13, as recorded in Ground Zero evidence; live endpoint can change: https://www.eics-scei.gc.ca/report-rapport/TRQ_FTA-Y2Q2.csv | Global Affairs Canada (June 13, 2026), Notice to Importers 1163, sections 1 and 3, administration and application timing: https://www.international.gc.ca/trade-commerce/controls-controles/notices-avis/1163.aspx?lang=eng | Canadian Society of Customs Brokers (June 2026), text of Global Affairs Notice 1163: https://cscb.ca/en/article/notice-importers-item-82-steel-goods-serial-no-1163'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/04/brp-free-cash-flow-timing-bridge',
  'market',
  'article',
  'BRP’s Cash Windfall Leaves a $65 Million Cushion in a Buyback Stress Test',
  'BRP reported $856.8 million of nine-month free cash flow. Holding two cash lines at year-earlier levels cuts the result to $551 million. The company’s filing also points to greater use of factoring.',
  '<ul>
<li><strong>Reported free cash flow rose $290.7 million.</strong><span> BRP reported $856.8 million for nine months on a consolidated basis.</span></li>
<li><strong>Two cash lines explain more than the gain.</strong><span> Working capital improved $242.3 million and net cash taxes improved $63.5 million.</span></li>
<li><strong>The matched-timing result is $551.0 million.</strong><span> That is $15.1 million below the prior consolidated period.</span></li>
<li><strong>Continuing operations improved $235.4 million as reported.</strong><span> The discontinued operation comparison explains the difference from consolidated growth.</span></li>
<li><strong>Returns still clear the financing-adjusted test.</strong><span> The scenario leaves $64.9 million after interest, leases, debt repayments, dividends and repurchases.</span></li>
</ul>',
  '<p>BRP’s December 3 results show a powersports manufacturer able to release cash while operating margins are under pressure. The cash question for investors is how much of the release they can plausibly carry into another year. In the nine months ended October 31, BRP reported $856.8 million in consolidated free cash flow, up $290.7 million. Two lines in the cash-flow bridge improved by more than that entire increase.</p>
<p>Working capital contributed $411.1 million, compared with $168.8 million a year earlier. Cash taxes moved from a $56.3 million net payment to a $7.2 million net refund. That is $242.3 million in extra working-capital cash and a $63.5 million change in net cash taxes. BRP attributed the working-capital change primarily to higher provisions and lower receivables, partly offset by inventories. This is cash the company actually generated or retained. The repeatability question is how much can come through those same lines again.</p>
<h2>The arithmetic and the discontinued business</h2>
<p>Holding just those two contributions at their last-year values reduces this year’s reported free cash flow by $305.8 million, to $551.0 million. Against the published prior consolidated $566.1 million, the result is $15.1 million lower. In the rest of the bridge, net income plus non-cash and non-operating adjustments contributed $648.3 million against $671.8 million, and capital plus intangible investment was $8.4 million lower. Together those movements explain the $15.1 million difference. These are matched nine-month periods. The calculation is a sensitivity to two cash-flow inputs, with cash taxes and working-capital releases still present at their prior-year levels.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:12px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">BRP nine-month free-cash-flow bridge</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">$551.0M</span>
<span style="font-size:13px;color:#56585B;">At prior-year timing</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">C$ MILLIONS</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function () {
  const node = document.currentScript;
  const ns = "http://www.w3.org/2000/svg";
  const {kind, rows, title, height} = {"kind": "market", "rows": [["Reported", "856.8", 856.8, 0, "navy"], ["Working capital", "−242.3", 856.8, 614.5, "red"], ["Cash taxes", "−63.5", 614.5, 551, "red"], ["Scenario", "551.0", 551, 0, "navy"], ["Prior period", "566.1", 566.1, 0, "ink"]], "title": "BRP nine-month free-cash-flow bridge", "height": 300};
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
    label(37,31,"Hypothetical sequence",{"font-weight":700});
    line(53,58,53,252,c.navy,{"stroke-width":1.8});
    rows.forEach(([name, meaning],i) => {
      const y = 76 + i*57;
      dot(53,y,6,i===2?c.gold:c.navy);
      label(78,y-4,name,{"font-weight":700});
      label(78,y+16,meaning,{fill:c.sub});
    });
    pill(459,34,"Bank posting date");
  } else if (kind === "tax") {
    const x = v => 78 + v * 0.9;
    const y = v => 240-v*17;
    [0,5,10].forEach(v => {
      line(78,y(v),625,y(v));
      label(64,y(v)+5,v===0?"$0":"$"+v+"k",{"text-anchor":"end"});
    });
    rect(78,y(10)-4,547,8,c.pg);
    for (const balance of [0,40,200,400,540,600]) {
      line(x(balance),240,x(balance),246);
      label(x(balance),265,balance===0?"$0":"$"+balance+"k",center);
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
    label(136,109,"Unused plan reaches $10k at $40k",{fill:c.green});
    label(379,181,"Previously used plan",{fill:c.navy});
    line(523,176,x(556),y(4),c.navy);
    pill(481,48,"$580k threshold");
    line(x(580),54,x(580),y(10)-5,c.navy);
    label(87,293,"Eligible year-end value of the funding plan",{fill:c.sub,"font-size":13});
  } else if (kind === "economy") {
    const [quarters, breadth, ...industries] = rows;
    const x=i=>257+i*65;
    label(24,61,"Industries rising",{"font-weight":700});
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
    pill(26,302,"1 of 16 rose in all six quarters");
    label(25,327,"Selected industries below the full-industry count",{fill:c.sub,"font-size":13});
  } else if (kind === "geo") {
    const x=v=>231+v*11.9;
    const ref=x(20);
    for(const v of [0,10,20,30]) {
      line(x(v),51,x(v),247);
      label(x(v),270,v+" t",center);
    }
    line(ref,50,ref,247,c.navy,{"stroke-dasharray":"5 4"});
    pill(ref-49,34,"20 t test");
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
    label(59,289,"Dashed reference: $486.1M of selected cash uses",{fill:c.sub,"font-size":13});
  }
  node.parentNode.appendChild(svg);
})();

</script>
</div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source: BRP December 3 financial release and Q3 fiscal 2027 MD&amp;A &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:6px;">Consolidated reported free cash flow and one sensitivity. The reference line includes dividends, buybacks, cash interest, lease payments and long-term debt repayments.</p>
<p>BRP separately reports continuing-operation free cash flow of $621.4 million in the prior period and $856.8 million in the latest one. On that basis the reported improvement is $235.4 million. Prior discontinued operations used $55.3 million of free cash flow, which makes the consolidated comparison easier. The working-capital and tax bridge is consolidated. Subtracting its adjustments from the prior continuing-only figure would combine two reporting scopes. The continuing series establishes the effect of the discontinued business on the reported comparison, while the consolidated sensitivity establishes how large the two cash movements were.</p>
<h2>How much of the payout relied on the release?</h2>
<p>BRP paid $54.2 million in dividends and spent $234.0 million repurchasing shares. It classified $125.9 million of cash interest and $40.0 million in lease repayments as financing cash flows, outside the company’s free-cash-flow definition. Subtract those financing uses from the $551.0 million scenario and $385.1 million remains before distributions. Dividends and buybacks together leave $96.9 million, or $64.9 million after the reported $32.0 million of long-term debt repayment. Holding the latter group of cash uses fixed, the comparable free-cash-flow threshold is $486.1 million. Leaving out the discretionary buybacks lowers that threshold to $252.1 million and raises the cushion to $298.9 million.</p>
<p>The trade and other receivables cash-flow line improved to a $162.6 million release from $16.7 million. BRP’s management discussion says additional factoring of trade receivables was the main reason for the $172.8 million decline in its trade and other receivables balance before currency effects since fiscal year-end. The balance-sheet movement and the cash-flow line measure different things. The disclosure identifies a route to quicker cash collection without quantifying its contribution to the cash release. In the third quarter BRP reported a 4% decline in North American powersports retail sales and a gross margin of 19.6%, down from 24.1%.</p>
<p>The next useful disclosure is how much of the cash release persists through the seasonal inventory cycle. In HDQ’s scenario, another $64.9 million deterioration would exhaust the cushion after the selected cash uses. The dividend has much more room when measured separately from buybacks.</p>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">What They''re Feeling</div>
<p>A sharp free-cash-flow increase can be reassuring when operating profit and retail volumes are pressured.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">What to Say</div>
<div class="script-box">Some of the cash came from working capital and tax timing. We can test what the same payout would look like if those lines moved back toward last year.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Who''s Affected</div>
<p>Investors with BRP exposure, income-oriented clients and portfolios with several discretionary-goods manufacturers.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Action Checklist</div>
<div class="checklist-item">Compare continuing and consolidated cash flow separately.</div>
<div class="checklist-item">Rebuild the working-capital and cash-tax bridge.</div>
<div class="checklist-item">Deduct financing interest and lease cash flows before testing payouts.</div>
<div class="checklist-item">Track future receivables, inventories and dealer retail volumes.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Follow-Up Email Template</div>
<div class="email-box" id="respond-email">
<strong>Subject:</strong> What supported BRP’s recent cash generation<br><br>
Hi [Client Name],<br><br>
BRP’s cash flow increased during the period. We can review what the cash bridge implies for dividend and buyback coverage under different timing assumptions, alongside the retail and inventory figures.<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized investment advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copy email</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Client Profiles to Target</div>
<p>Investors who screen on reported free cash flow and owners benchmarking seasonal inventory financing.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Opening Line</div>
<div class="script-box">How much of your cash-flow screen survives if you hold receivable releases and tax timing steady?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Value Proposition</div>
<p>A matched-period sensitivity separates operating and cash-timing changes and tests discretionary buybacks after financing uses.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Discovery Questions</div>
<div class="checklist-item">Does your model adjust financing cash flows consistently?</div>
<div class="checklist-item">What cash did the business release from receivables and inventory?</div>
<div class="checklist-item">Which return of capital could change if the next year is weaker?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Prospecting Email Template</div>
<div class="email-box" id="prospect-email">
<strong>Subject:</strong> A second look at cash-flow coverage<br><br>
Hi [Prospect Name],<br><br>
We can show how changes in working capital and tax payments affect the cash remaining for distributions. The approach is useful when cash flow and margin trends are telling different stories.<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized investment advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copy email</button>
</div>',
  '[{"value": "$856.8M", "label": "Reported nine-month free cash flow"}, {"value": "$551.0M", "label": "Prior-year-timing scenario"}, {"value": "$288.2M", "label": "Dividends and repurchases"}, {"value": "$64.9M", "label": "Scenario surplus after selected uses"}]',
  'market-177.jpg',
  'Snowmobiles in an illustrative powersports showroom evoke the relationship between seasonal dealer inventory and the manufacturer’s cash flows.',
  4,
  '2026-12-04T07:48:02',
  'entity:brp,theme:free-cash-flow,theme:working-capital,theme:capital-allocation',
  1,
  'BRP Inc. (December 3, 2026, 06:00 ET), Fiscal 2027 Q3 earnings release, Q3 retail, gross margin, dividends and non-IFRS free cash flow: https://www.newswire.ca/news-releases/brp-presents-its-third-quarter-results-for-fiscal-year-2027-824133379.html | BRP Inc. SEC Exhibit 99.2 (December 3, 2026), FY27 Q3 MD&A, pp. 21–23 liquidity and cash flow and p. 27 financing arrangements: https://www.sec.gov/Archives/edgar/data/1748797/000119312526485844/d188040dex992.htm | BRP Inc. SEC Exhibit 99.1 (December 3, 2026), unaudited interim financial statements, consolidated cash flow and receivables: https://www.sec.gov/Archives/edgar/data/1748797/000119312526485844/d188040dex991.htm'
);
