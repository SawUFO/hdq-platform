INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/03/investment-fraud-second-transfer',
  'behaviour',
  'article',
  'The Bank Warned at $1,300. The Investment Scam Ended at $52,600.',
  'An ombudsman case shows how a warning can arrive before the first payment and still fail to stop the next one. For advisors whose clients also invest elsewhere, the practical question is who can see and act on an instruction while it is still pending.',
  '<ul>
<li><strong>The bank warned before sending the first $1,300.</strong><span> The client instructed it to proceed, and later authorized another $30,000 after a second caution.</span></li>
<li><strong>Most of the eventual $52,600 loss came later.</strong><span> HDQ calculates that $51,300, or nearly 98%, followed the first batch of transfers.</span></li>
<li><strong>The bank saw the payment to crypto dealers.</strong><span> The investment pitch and subsequent bitcoin transfers sat further down the chain.</span></li>
<li><strong>The OSC reports separate investor-profile measures.</strong><span> In its established-confident segment, 21% described their approach as hybrid and 9% reported a fraud or scam loss. The published slide gives no cross-tabulation.</span></li>
<li><strong>An advisor’s role depends on the institution handling the money.</strong><span> A trusted contact and a dealer’s temporary-hold procedures serve different purposes under NI 31-103.</span></li>
</ul>',
  '<p>The bank saw enough to ask about a possible scam before it sent $1,300 from a senior’s line of credit. She said she knew the account manager and instructed the bank to proceed. About four weeks later, when she drew $30,000, the bank cautioned her again. By the time she tried to withdraw the profits the two firms claimed she had made, she had sent $52,600. The Ombudsman for Banking Services and Investments reports that she lost it all.</p>
<p>The first warning came before nearly 98% of the loss, by HDQ’s reconstruction of the case. That window matters to an advisor even if the client uses a different bank or platform. A routine file review can establish how to reach the institution that has a pending instruction and what information it will need. A warning in a conversation and an intervention in a payment are different events.</p>
<h2>Follow the money through the first payment</h2>
<p>In the OBSI case, the first batch of e-transfers went to cryptocurrency dealers. The client acquired bitcoin and sent it to the purported investment firms. The firms then displayed apparent gains and urged her to commit more. On the bank side, staff saw requests from a personal line of credit and could ask questions about where the money was going. The later transfer of bitcoin and the simulated account gains were further along the chain. The public case does not establish what the bank knew about those later steps when it handled either payment.</p>
<p>A second OBSI case isolates the same distinction without the recorded bank warnings. A new investor sent $7,000 in e-transfers over two weeks to a legitimate crypto dealer and then transferred the bitcoin to someone posing as a broker. The status of the immediate recipient provided no answer about the final destination. He realized he had been scammed only when the promised withdrawal failed. OBSI’s examples illustrate payment sequences. They do not establish the frequency of these sequences or that a separate advisor was involved.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;background-color:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:12px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">FOLLOWING THE FIRST WARNING</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">$52,600</span>
<span style="font-size:13px;color:#56585B;">Cumulative outflow</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">OBSI case reconstruction</span>
</div>
<div style="padding:4px 9px 2px;">
<script>
(function () {
  const script = document.currentScript;
  const ns = "http://www.w3.org/2000/svg";
  const ink = "#4A5568", secondary = "#56585B", grid = "#D0D0D0";
  const navy = "#1A3560", red = "#8A3030", green = "#397955", gold = "#e8a825";
  const paleRed = "#FCF5F4", paleGreen = "#F0F6F0";
  const cfg = {"type": "steps", "values": [1300, 31300, 52600], "events": ["First batch", "About four weeks later", "After six months"], "alt": "Cumulative transfers were 1,300 dollars in the initial batch, 31,300 after the second documented amount, and 52,600 by six months."};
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
      label(54,Y(n)+4,n===0?"$0":"$"+n/1000+"k",{anchor:"end",size:13});
    });
    const points=cfg.values.map(Y);
    const d="M 73 "+Y(0)+" H "+xs[0]+" V "+points[0]+" H "+xs[1]+" V "+points[1]+" H "+xs[2]+" V "+points[2]+" H 625";
    add("path",{d,stroke:red,"stroke-width":1.8,fill:"none"});
    xs.forEach((x,i)=>{
      dot(x,points[i],4.2,red);
      label(x,275,cfg.events[i],{anchor:"middle",weight:650});
    });
    label(xs[0]+12,points[0]-12,"$1,300",{fill:red,weight:650});
    label(xs[1]+12,points[1]-11,"$31,300",{fill:red,weight:650});
    pill(xs[2],points[2]-25,"$52,600");
    label(63,306,"Cumulative reported outflow · events spaced in sequence",{size:12,fill:secondary});
  }

  if (cfg.type === "dots") {
    const X=n=>173+n/160000*451;
    rect(X(60000),53,X(150000)-X(60000),199,paleRed);
    [0,50000,100000,150000].forEach(n=>{
      line(X(n),53,X(n),253);
      label(X(n),279,n===0?"$0":"$"+n/1000+"k",{anchor:"middle",size:13});
    });
    cfg.values.forEach((entry,i)=>{
      const y=88+i*65;
      const [name,n] = entry;
      label(15,y+5,name,{weight:650});
      line(X(0),y,X(n),y,i===0?navy:red,1.8);
      dot(X(n),y,6,i===0?navy:red);
      if(i===cfg.values.length-1) pill(X(n)-35,y-23,"$"+n/1000+"k");
      else label(X(n)+13,y+5,"$"+n/1000+"k",{fill:i===0?navy:red,weight:650});
    });
    label(15,308,"Share issuance under a $600,000 funded agreement",{size:12,fill:secondary});
  }

  if (cfg.type === "diverging") {
    const x0=552;
    const X=n=>x0+n*1100;
    [-0.30,-0.20,-0.10,0,0.05].forEach(n=>{
      line(X(n),25,X(n),273,n===0?ink:grid,n===0?1:0.75);
      label(X(n),294,n.toFixed(2),{anchor:"middle",size:12});
    });
    cfg.values.forEach(([name,n,kind],i)=>{
      const y=49+i*35;
      label(12,y+5,name,{weight:kind?700:500,size:13.5});
      const x=X(n);
      rect(Math.min(x,x0),y-6,Math.abs(x-x0),12,kind==="reported"?navy:kind==="remainder"?ink:n<0?red:green,2);
      const value=(n<0?"−":"+")+Math.abs(n).toFixed(3);
      if(kind==="remainder") pill(x-37,y-8,value);
      else if(x<x0 && x0-x>=49) label(x+8,y+4,value,{fill:"#FFFFFF",size:11,weight:700});
      else if(x<x0) label(x-7,y+4,value,{fill:red,size:11,weight:700,anchor:"end"});
      else label(x+8,y+4,value,{fill:green,size:11,weight:700});
    });
    label(12,315,"Percentage points of national GDP growth",{size:12,fill:secondary});
  }

  if (cfg.type === "customs") {
    const left=18, right=655;
    rect(290,22,183,221,"#F9F9F9");
    line(left,68,right,68,ink,1);
    line(289,45,289,242,grid,1,"4 4");
    line(473,45,473,242,grid,1,"4 4");
    label(289,37,"Sept. 15",{anchor:"middle",weight:750});
    label(473,37,"Sept. 29",{anchor:"middle",weight:750});
    const rows = [
      {y:85,title:"Qualifying bulk",sub:"2208.30.6085",start:290,fill:paleGreen,color:green,txt:"Section 338 surcharge removed"},
      {y:141,title:"Earlier packaged stock",sub:"Imported before Sept. 29",start:473,fill:paleRed,color:red,txt:"50% retained"},
      {y:197,title:"New covered packaged imports",sub:"E.g., 2208.30.6065",start:473,fill:paleRed,color:red,txt:"Excluded"}
    ];
    rows.forEach(({y,title,sub,start,fill,color,txt})=>{
      label(left,y+17,title,{weight:700,size:14});
      label(left,y+36,sub,{fill:secondary,size:12});
      if (start===473) line(290,y+22,start,y+22,grid,0.8,"4 4");
      rect(start,y,right-start,45,fill,3);
      label((right+start)/2,y+27,txt,{anchor:"middle",fill:color,size:13.5,weight:700});
    });
    pill(548,259,"US$"+(cfg.duty/1000)+"k");
    label(left,309,"Example duty on US$100,000 of covered older stock",{size:12,fill:secondary});
  }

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
      if(i===0) label(xs[i],Y(0)-13,"$"+base+"M",{anchor:"middle",weight:750});
      else if(i===4) pill(xs[i],Y(to)+7,"$"+cfg.values[4]+"M");
      else {
        const delta=to-from;
        const t=(delta>0?"+":"−")+"$"+Math.abs(rounded(delta))+"M";
        const inside=height>=27;
        label(xs[i],inside?top+height/2+4:top-6,t,{anchor:"middle",weight:750,size:11.5,fill:inside?"#FFFFFF":delta>0?green:red});
      }
    });
    label(50,315,"Change versus Q3 reported pre-provision earnings, C$ millions",{size:12,fill:secondary});
  }

  label(658,328,"hdq.ca",{anchor:"end",size:11,fill:secondary,weight:600});
  script.parentNode.appendChild(svg);
})();

</script>
</div>
<div style="border-top:1px solid #ECECEC;padding:6px 14px;font-size:10px;color:#56585B;">Ombudsman for Banking Services and Investments, Jan. 12, 2022</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;">Three documented stages in one case. The middle level sums the two disclosed amounts. Horizontal spacing shows event sequence. The final point is the total and does not represent a single transfer.</p>
<h2>Ask about the next transfer</h2>
<p>The Ontario Securities Commission’s November policy-forum material makes outside activity a reasonable subject even with established clients. The OSC classified 21% of its established-confident segment as hybrid investors and recorded a 9% self-reported investment fraud or scam loss measure for that segment. The published marginal figures provide no hybrid-specific loss rate or point of entry. Their relevance for an advisor is that one relationship can coexist with investing activity elsewhere.</p>
<p>For a live concern, three facts change the conversation. Which institution holds the money? Has it accepted or executed the instruction? Who controls the next payment or onward transfer? A client who tells an advisor about a pending withdrawal at the advisory firm is in a different position from a client who says the bank is sending money to a crypto dealer. The first may warrant immediate escalation inside the dealer. In the second, a prompt call to the bank’s independently verified fraud number can quickly alert the institution that sees the payment. The bank’s options depend on the transaction, timing and its own procedures.</p>
<h2>A second freeze point at withdrawal</h2>
<p>The same check applies when a platform demands a fresh payment to release money the client thinks is already theirs. CIRO documents recovery schemes that pose as authorities or recovery firms and ask for money up front. Ask separately whether a withdrawal is pending and whether a new payment is pending. That distinction identifies the instruction the bank or payment provider can actually see. Preserve the demand, recipient details and prior receipts for a report to the institution and authorities.</p>
<h2>Where the registrant’s authority begins</h2>
<p>Section 13.19 of NI 31-103 sets conditions for temporary holds based on suspected exploitation of a vulnerable client or lack of mental capacity. It requires documentation, notice and review when an applicable hold is placed. The presence of a potential scam by itself does not establish the vulnerable-client or capacity criteria. Under section 13.2.01, the firm takes reasonable steps to obtain an eligible individual client’s trusted-contact details and written consent for specified purposes. A trusted contact’s role is to help the firm with those inquiries, including when there is a protection concern. It conveys no authority to approve or block a trade.</p>
<p>The practical opportunity can arise before the client asks to recover the first payment. In the senior’s case, a new request appeared about four weeks after the original one, backed by what looked like a statement of gains. A client who calls while that second instruction is pending can still describe the funding account, recipient and next destination. The dealer and bank can then evaluate the specific instruction each can see.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www.obsi.ca/en/news/posts/senior-is-targeted-by-fraudulent-investment-firms/">OBSI, Senior is targeted by fraudulent investment firms, Jan. 12, 2022</a></li>
<li><a href="https://www.obsi.ca/en/news/posts/new-investor-is-targeted-on-social-media/">OBSI, New investor is targeted on social media, Jan. 12, 2022</a></li>
<li><a href="https://www.capitalmarketstribunal.ca/sites/default/files/2026-11/policy-forum_20261103_risk-exposures-outcomes-segmentation.pdf#page=6">OSC, Risk exposures, outcomes, and segmentation insights, November 2026, slide 6</a></li>
<li><a href="https://fcnb.ca/sites/default/files/2026-01/31-103-CONS-NI-2026-01-01_0.pdf">National Instrument 31-103, consolidated Jan. 1, 2026</a></li>
<li><a href="https://www.ciro.ca/office-investor/avoiding-fraud-and-protecting-your-investments/recovery-scams" target="_blank" rel="noopener noreferrer">Canadian Investment Regulatory Organization, Recovery Scams</a></li>
</ul>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">What They''re Feeling</div>
<p>A client may be more willing to discuss a new payment than admit a first decision went badly. They may have been shown apparent profits or told that a delay will jeopardize a withdrawal.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">What to Say</div>
<div class="script-box">Is any payment waiting to go out today? Which institution has the instruction, and who receives the money after that? Let’s use a number you already know to reach that institution before you send anything else.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Who''s Affected</div>
<p><strong>High impact:</strong> Clients using outside brokerages, payment firms or exchanges alongside the advisory account.</p>
<p><strong>Time sensitive:</strong> Pending payments to a new recipient, repeated requests to send more money, or requests to pay before a withdrawal.</p>
<p><strong>Compliance referral:</strong> Suspected exploitation or incapacity involving a transaction at the firm.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Action Checklist</div>
<div class="checklist-item">Ask for the funding account, intended recipient, onward destination and instruction status.</div>
<div class="checklist-item">Use independently verified contact details for the bank or platform and follow firm escalation procedures.</div>
<div class="checklist-item">Record the client’s description, timestamps, and consent before sharing information.</div>
<div class="checklist-item">Review trusted-contact details and written consent at the next scheduled review.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Follow-Up Email Template</div>
<div class="email-box" id="respond-email">
<strong>Subject:</strong> Checking an investment payment<br><br>
Hi [Client Name],<br><br>
As discussed, let’s confirm whether any new payment is pending. If it is at another institution, please use that institution’s verified fraud contact and tell them what the next recipient is asking you to do. Keep the original messages and call me on the number you already use for our office.<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized investment advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copy email</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Client Profiles to Target</div>
<p><strong>Hybrid investors:</strong> People who use both managed and self-directed accounts.</p>
<p><strong>Families coordinating support:</strong> People considering a trusted contact and the circumstances in which a firm may reach out.</p>
<p><strong>Clients managing multiple payment channels:</strong> Individuals who use bank, exchange or brokerage accounts for separate purposes.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Opening Line</div>
<div class="script-box">If a questionable payment were due today, which institution could see it, and who would you call through a number you already trust?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Value Proposition</div>
<p>A short review can document payment channels and consent, identify who has transaction visibility, and give the client a practical point of contact when an outside instruction is still pending.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Discovery Questions</div>
<div class="checklist-item">Which accounts do you use to send money to new investment providers?</div>
<div class="checklist-item">Who could help you verify a new recipient independently?</div>
<div class="checklist-item">How would you reach each institution’s fraud team?</div>
<div class="checklist-item">When was your trusted-contact information last reviewed?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Prospecting Email Template</div>
<div class="email-box" id="prospect-email">
<strong>Subject:</strong> Who sees a pending investment payment?<br><br>
Hi [Prospect Name],<br><br>
A recent review of ombudsman case files showed how a bank payment and its ultimate investment destination can differ. I can share a checklist for identifying who can act while a payment is pending. Would a brief conversation be useful?<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized investment advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copy email</button>
</div>',
  '[{"value":"$1,300","label":"First transfer batch"},{"value":"$30,000","label":"Later withdrawal"},{"value":"$52,600","label":"Total loss in case"},{"value":"97.5%","label":"Loss after first batch"}]',
  'behaviour-176.jpg',
  'Illustrative photograph of a caller pausing to verify an investment request by phone. The next payment can give a client another opportunity to intervene.',
  4,
  '2026-12-03T09:50:28',
  'entity:osc,entity:obsi,theme:investment-fraud,theme:trusted-contact',
  1,
  'OBSI, Senior is targeted by fraudulent investment firms, Jan. 12, 2022 (First payment request, follow-up caution, cumulative transfers and loss.) https://www.obsi.ca/en/news/posts/senior-is-targeted-by-fraudulent-investment-firms/; OBSI, New investor is targeted on social media, Jan. 12, 2022 (Legitimate intermediary and subsequent transfer to the impersonator.) https://www.obsi.ca/en/news/posts/new-investor-is-targeted-on-social-media/; OSC, Risk exposures, outcomes, and segmentation insights, November 2026, slide 6 (Separate hybrid and reported loss measures.) https://www.capitalmarketstribunal.ca/sites/default/files/2026-11/policy-forum_20261103_risk-exposures-outcomes-segmentation.pdf#page=6; National Instrument 31-103, consolidated Jan. 1, 2026 (Sections 13.2.01 and 13.19.) https://fcnb.ca/sites/default/files/2026-01/31-103-CONS-NI-2026-01-01_0.pdf; Canadian Investment Regulatory Organization, Recovery Scams https://www.ciro.ca/office-investor/avoiding-fraud-and-protecting-your-investments/recovery-scams'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/03/january-founder-sale-replacement-shares',
  'tax',
  'article',
  'A January Founder Exit Could Buy Years to Reinvest. The Tax Reserve Still Matters.',
  'The proposed small-business rollover would extend a qualifying founder’s replacement window. A $1-million sale shows why capital advanced under a future-equity agreement and cash available for tax need separate budgets.',
  '<ul>
<li><strong>The current replacement window ends after the following calendar year.</strong><span> A qualifying December 2026 sale generally points to Dec. 31, 2027, for acquisition of eligible replacement shares.</span></li>
<li><strong>Finance proposes a Jan. 1, 2027 start.</strong><span> A qualifying January sale would have a proposed ordinary replacement deadline of Dec. 31, 2030.</span></li>
<li><strong>Funded future equity has a separate proposed clock.</strong><span> An eligible agreement funded in time could extend the window to the end of 2032, subject to qualifying share issuance.</span></li>
<li><strong>Partial conversion can leave a substantial taxable gain.</strong><span> In HDQ’s scenario, $300,000 of qualifying replacement costs against $1 million of proceeds leaves $420,000 of a $600,000 gain recognized if the current proportional calculation carries forward.</span></li>
<li><strong>Bill C-43 leaves the enhanced rollover out.</strong><span> A cash plan requires a current-law case and a separate proposal case, including the potential interest charge.</span></li>
</ul>',
  '<p>A founder who can legitimately close an eligible sale in January could gain more than another calendar year to buy replacement shares. Finance’s Budget 2026 proposal points to an end-2030 acquisition deadline for an ordinary qualifying January 2027 disposition, three years beyond the end-2027 deadline for a December 2026 disposition under current law. A qualifying funded future-equity agreement could extend the January deadline further, to the end of 2032. The extra time is valuable when the next startup cannot issue shares inside the current window.</p>
<p>The cash question is whether the founder can pay tax if the new company fails to issue all the expected shares. The budget proposes interest where sale proceeds ultimately go unreinvested. Meanwhile, a funded agreement can leave the original capital tied up. Bill C-43, introduced Nov. 26, includes other measures from Budget 2026 and omits this rollover change. A December closing and a January closing therefore need to be modelled under enacted rules first.</p>
<h2>The denominator is sale proceeds</h2>
<p>Section 44.1 prorates current-law deferral by the cost of qualifying replacement shares divided by sale proceeds, capped at 100%. An individual with $1 million in proceeds and a $600,000 capital gain who buys $600,000 of eligible replacement shares in time could defer $360,000 of the gain. The remaining $240,000 would be recognized before applying any inclusion rate. Reinvesting proceeds equal to the gain defers only 60% of that gain in this example. Where the rollover applies, the deferred amount reduces the adjusted cost base of the replacement shares under the statutory calculation.</p>
<p>Compare a direct purchase that issues qualifying shares in June 2028. With the same economics, a December 2026 sale misses the Dec. 31, 2027 replacement deadline. A January 2027 sale can meet current law’s Dec. 31, 2028 deadline. Investors who can acquire shares that early may already have a calendar-year reason to consider January. The proposal becomes decisive in the example if the direct issue moves into 2029 or 2030, or if a qualifying funded agreement converts later within its separate proposed window.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;background-color:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:12px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">CASH TAX IF FEWER SHARES ISSUE</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">$90,000</span>
<span style="font-size:13px;color:#56585B;">Full-to-zero conversion gap</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Illustrative, before interest</span>
</div>
<div style="padding:4px 9px 2px;">
<script>
(function () {
  const script = document.currentScript;
  const ns = "http://www.w3.org/2000/svg";
  const ink = "#4A5568", secondary = "#56585B", grid = "#D0D0D0";
  const navy = "#1A3560", red = "#8A3030", green = "#397955", gold = "#e8a825";
  const paleRed = "#FCF5F4", paleGreen = "#F0F6F0";
  const cfg = {"type": "dots", "values": [["Fully converts", 60000], ["Half converts", 105000], ["No shares issue", 150000]], "alt": "Illustrative cash tax before interest is 60,000 dollars if all 600,000 dollars of the advance qualifies, 105,000 if half qualifies and 150,000 if none qualifies."};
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
      label(54,Y(n)+4,n===0?"$0":"$"+n/1000+"k",{anchor:"end",size:13});
    });
    const points=cfg.values.map(Y);
    const d="M 73 "+Y(0)+" H "+xs[0]+" V "+points[0]+" H "+xs[1]+" V "+points[1]+" H "+xs[2]+" V "+points[2]+" H 625";
    add("path",{d,stroke:red,"stroke-width":1.8,fill:"none"});
    xs.forEach((x,i)=>{
      dot(x,points[i],4.2,red);
      label(x,275,cfg.events[i],{anchor:"middle",weight:650});
    });
    label(xs[0]+12,points[0]-12,"$1,300",{fill:red,weight:650});
    label(xs[1]+12,points[1]-11,"$31,300",{fill:red,weight:650});
    pill(xs[2],points[2]-25,"$52,600");
    label(63,306,"Cumulative reported outflow · events spaced in sequence",{size:12,fill:secondary});
  }

  if (cfg.type === "dots") {
    const X=n=>173+n/160000*451;
    rect(X(60000),53,X(150000)-X(60000),199,paleRed);
    [0,50000,100000,150000].forEach(n=>{
      line(X(n),53,X(n),253);
      label(X(n),279,n===0?"$0":"$"+n/1000+"k",{anchor:"middle",size:13});
    });
    cfg.values.forEach((entry,i)=>{
      const y=88+i*65;
      const [name,n] = entry;
      label(15,y+5,name,{weight:650});
      line(X(0),y,X(n),y,i===0?navy:red,1.8);
      dot(X(n),y,6,i===0?navy:red);
      if(i===cfg.values.length-1) pill(X(n)-35,y-23,"$"+n/1000+"k");
      else label(X(n)+13,y+5,"$"+n/1000+"k",{fill:i===0?navy:red,weight:650});
    });
    label(15,308,"Share issuance under a $600,000 funded agreement",{size:12,fill:secondary});
  }

  if (cfg.type === "diverging") {
    const x0=552;
    const X=n=>x0+n*1100;
    [-0.30,-0.20,-0.10,0,0.05].forEach(n=>{
      line(X(n),25,X(n),273,n===0?ink:grid,n===0?1:0.75);
      label(X(n),294,n.toFixed(2),{anchor:"middle",size:12});
    });
    cfg.values.forEach(([name,n,kind],i)=>{
      const y=49+i*35;
      label(12,y+5,name,{weight:kind?700:500,size:13.5});
      const x=X(n);
      rect(Math.min(x,x0),y-6,Math.abs(x-x0),12,kind==="reported"?navy:kind==="remainder"?ink:n<0?red:green,2);
      const value=(n<0?"−":"+")+Math.abs(n).toFixed(3);
      if(kind==="remainder") pill(x-37,y-8,value);
      else if(x<x0 && x0-x>=49) label(x+8,y+4,value,{fill:"#FFFFFF",size:11,weight:700});
      else if(x<x0) label(x-7,y+4,value,{fill:red,size:11,weight:700,anchor:"end"});
      else label(x+8,y+4,value,{fill:green,size:11,weight:700});
    });
    label(12,315,"Percentage points of national GDP growth",{size:12,fill:secondary});
  }

  if (cfg.type === "customs") {
    const left=18, right=655;
    rect(290,22,183,221,"#F9F9F9");
    line(left,68,right,68,ink,1);
    line(289,45,289,242,grid,1,"4 4");
    line(473,45,473,242,grid,1,"4 4");
    label(289,37,"Sept. 15",{anchor:"middle",weight:750});
    label(473,37,"Sept. 29",{anchor:"middle",weight:750});
    const rows = [
      {y:85,title:"Qualifying bulk",sub:"2208.30.6085",start:290,fill:paleGreen,color:green,txt:"Section 338 surcharge removed"},
      {y:141,title:"Earlier packaged stock",sub:"Imported before Sept. 29",start:473,fill:paleRed,color:red,txt:"50% retained"},
      {y:197,title:"New covered packaged imports",sub:"E.g., 2208.30.6065",start:473,fill:paleRed,color:red,txt:"Excluded"}
    ];
    rows.forEach(({y,title,sub,start,fill,color,txt})=>{
      label(left,y+17,title,{weight:700,size:14});
      label(left,y+36,sub,{fill:secondary,size:12});
      if (start===473) line(290,y+22,start,y+22,grid,0.8,"4 4");
      rect(start,y,right-start,45,fill,3);
      label((right+start)/2,y+27,txt,{anchor:"middle",fill:color,size:13.5,weight:700});
    });
    pill(548,259,"US$"+(cfg.duty/1000)+"k");
    label(left,309,"Example duty on US$100,000 of covered older stock",{size:12,fill:secondary});
  }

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
      if(i===0) label(xs[i],Y(0)-13,"$"+base+"M",{anchor:"middle",weight:750});
      else if(i===4) pill(xs[i],Y(to)+7,"$"+cfg.values[4]+"M");
      else {
        const delta=to-from;
        const t=(delta>0?"+":"−")+"$"+Math.abs(rounded(delta))+"M";
        const inside=height>=27;
        label(xs[i],inside?top+height/2+4:top-6,t,{anchor:"middle",weight:750,size:11.5,fill:inside?"#FFFFFF":delta>0?green:red});
      }
    });
    label(50,315,"Change versus Q3 reported pre-provision earnings, C$ millions",{size:12,fill:secondary});
  }

  label(658,328,"hdq.ca",{anchor:"end",size:11,fill:secondary,weight:600});
  script.parentNode.appendChild(svg);
})();

</script>
</div>
<div style="border-top:1px solid #ECECEC;padding:6px 14px;font-size:10px;color:#56585B;">Finance Canada Budget 2026 and Income Tax Act s. 44.1. HDQ scenario.</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;">$1 million in proceeds, $600,000 gain, $600,000 advance, proportional deferral and a 25% illustrative tax cost per dollar of recognized gain. Interest and exemptions excluded.</p>
<h2>Separate committed cash from eligible shares</h2>
<p>Take the same sale and gain and assume a January 2027 disposition and $600,000 advanced under an eligible agreement by the end of 2030. If the proposal is enacted as described, the additional period allows two more years for qualifying issuance. The planning exposure can be stated without an assumed prescribed interest rate. Using the current proportional formula as the scenario basis, $600,000 of eligible shares issued means $240,000 of gain recognized. If the amount qualifying is only $300,000, the recognized gain is $420,000. At zero issuance, none of the $600,000 gain is sheltered by this rollover. The partial outcome assumes $300,000 is recognized as eligible replacement cost under the eventual terms.</p>
<p>At a purely illustrative effective tax cost of 25 cents per dollar of recognized gain, the three outcomes imply $60,000, $105,000 and $150,000 of tax before interest. The figure excludes exemptions, other income, expenses and the timing of personal tax payments. It treats the $600,000 advance as still tied up for the liquidity test. Cash recovery or redeployment would change that assumption. Finance describes an interest period tied to the tax on proceeds ultimately left unreinvested, starting from the balance-due day for the disposition year and ending on the last day of the taxation year in which the gain is taxed. The reserve and interest amounts for a real file depend on legislation, timing and individual facts.</p>
<p>Look at the adviser’s cash ledger under the zero-conversion case. If the founder advances $600,000 and sets aside $150,000 for tax, only $250,000 of the original $1 million remains uncommitted before interest, fees and other uses. Reserving only for full conversion leaves $340,000 uncommitted on paper and overstates flexible cash by $90,000 in the downside case. Finance’s proposed capital-gains reserve would defer recognition of the gain. The cash earmarked to pay tax serves a separate purpose.</p>
<h2>When January makes little difference</h2>
<p>If replacement shares can be acquired before the end of 2027 and both dispositions and issuances qualify, timing alone provides no extra deferral in the example. If the sale is already fixed, the advisor’s question is how much liquidity to preserve. If either share fails the eligibility requirements, the comparison has to start there. Section 44.1 includes a 185-day ownership requirement and active-business rules, and the $100-million carrying-value test at share issuance is only one part of eligibility. Finance proposes changes to some active-business requirements. Counsel should check the transaction and the actual disposition date.</p>
<p>Where the timing difference survives those tests, the founder has two genuine decisions. One is when an eligible closing actually occurs. The other is how much cash can be committed before the expected issuance becomes certain. Keeping those decisions separate lets the founder negotiate a later close or an earlier equity issuance without counting the same dollars as both venture capital and a tax reserve.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://laws-lois.justice.gc.ca/eng/acts/I-3.3/section-44.1.html">Income Tax Act, section 44.1, consolidation current to Nov. 12, 2026</a></li>
<li><a href="https://budget.canada.ca/2026/report-rapport/tm-mf-en.html">Finance Canada, Budget 2026 tax measures, Nov. 5</a></li>
<li><a href="https://budget.canada.ca/2026/report-rapport/nwmm-amvm-1-en.html">Finance Canada, Budget 2026 Ways and Means Motion, Nov. 5</a></li>
<li><a href="https://www.ey.com/en_ca/technical/tax/tax-alerts/2026/tax-alert-2026-no-50">EY Canada Tax Alert 2026 No. 50, Nov. 27</a></li>
</ul>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">What They''re Feeling</div>
<p>A founder may have already counted the new investment as a rollover and earmarked the remaining proceeds for other goals. The conversion schedule and access to cash deserve a separate discussion.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">What to Say</div>
<div class="script-box">Let’s put the sale, actual issuance and tax funding on one page. We can ask your tax counsel to check the current-law result and then add the budget scenario as a separate line.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Who''s Affected</div>
<p><strong>High impact:</strong> Founders approaching a year-end disposition who have an eligible replacement investment in view.</p>
<p><strong>Liquidity exposure:</strong> Clients considering a funded agreement with uncertain conversion timing or eligible share cost.</p>
<p><strong>Limited timing value:</strong> Clients who can acquire eligible replacement shares by the end of 2027 under either closing.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Action Checklist</div>
<div class="checklist-item">Confirm disposition date, proceeds, gain and ownership facts with counsel.</div>
<div class="checklist-item">Ask when shares can actually issue and what amount would count as eligible replacement cost.</div>
<div class="checklist-item">Model current law, the proposal, partial issuance and no issuance.</div>
<div class="checklist-item">Carry an explicit reserve for tax and separately track potential interest.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Follow-Up Email Template</div>
<div class="email-box" id="respond-email">
<strong>Subject:</strong> Your sale and replacement-share timeline<br><br>
Hi [Client Name],<br><br>
Ahead of our tax-counsel call, please bring the closing schedule and any proposed subscription or future-equity terms. We will compare current law with the Budget 2026 proposal and identify what cash needs to remain available if fewer shares issue than expected.<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized investment advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copy email</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Client Profiles to Target</div>
<p><strong>Sellers with closing flexibility:</strong> Individual founders negotiating an eligible disposition around year-end.</p>
<p><strong>Angel investors:</strong> Former founders considering redeployment through an agreement for future equity.</p>
<p><strong>Counsel and accounting partners:</strong> Advisors coordinating liquidity assumptions across sale and replacement financing.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Opening Line</div>
<div class="script-box">If the next company issues half the shares you expect, where does the tax cash come from?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Value Proposition</div>
<p>A side-by-side cash calendar can show whether the closing date or the actual issuance date makes the bigger difference and make assumptions available for counsel to verify.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Discovery Questions</div>
<div class="checklist-item">When would the share disposition legally occur?</div>
<div class="checklist-item">What replacement shares are expected and when can they issue?</div>
<div class="checklist-item">How much of the advance is recoverable if no shares issue?</div>
<div class="checklist-item">What other cash is available to pay tax and any interest?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Prospecting Email Template</div>
<div class="email-box" id="prospect-email">
<strong>Subject:</strong> The cash reserve behind a founder rollover<br><br>
Hi [Prospect Name],<br><br>
The Budget 2026 proposal could extend the replacement window for certain January exits. I can share a simple comparison of the current rules and the proposal, including what happens to the cash plan if a future-equity agreement only partly converts.<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized investment advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copy email</button>
</div>',
  '[{"value":"Dec. 2027","label":"December sale deadline, current law"},{"value":"Dec. 2030","label":"January sale deadline, proposed ordinary"},{"value":"Dec. 2032","label":"January sale, proposed funded agreement"},{"value":"$90,000","label":"Illustrative tax gap, full to no conversion"}]',
  'tax-176.jpg',
  'Illustrative photograph of prototype equipment at two stages of assembly. Committing capital and receiving qualifying shares can occur years apart.',
  4,
  '2026-12-03T09:52:28',
  'entity:finance-canada,theme:small-business,theme:rollover,theme:capital-gains',
  1,
  'Income Tax Act, section 44.1, consolidation current to Nov. 12, 2026 (Definition of permitted deferral and replacement share, eligibility, basis adjustment.) https://laws-lois.justice.gc.ca/eng/acts/I-3.3/section-44.1.html; Finance Canada, Budget 2026 tax measures, Nov. 5 (Eligible Small Business Corporation Rollover, replacement period and coming into force.) https://budget.canada.ca/2026/report-rapport/tm-mf-en.html; Finance Canada, Budget 2026 Ways and Means Motion, Nov. 5 (Part 1, notice concerning the rollover.) https://budget.canada.ca/2026/report-rapport/nwmm-amvm-1-en.html; EY Canada Tax Alert 2026 No. 50, Nov. 27 (Status of C-43 and explicit rollover omission.) https://www.ey.com/en_ca/technical/tax/tax-alerts/2026/tax-alert-2026-no-50'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/03/september-gdp-mining-wholesale-october',
  'economy',
  'article',
  'Mining Drove Two-Thirds of September’s GDP Drop. Wholesale Was Weak All Quarter.',
  'The September contraction shrinks to 0.090 percentage points when mining, quarrying and oil and gas are set aside. The October advance points to a production rebound, with wholesale still moving in the other direction.',
  '<ul>
<li><strong>September was weaker than first estimated.</strong><span> Statistics Canada’s October 30 advance of a 0.1% decline became a 0.3% decline in the November 30 release.</span></li>
<li><strong>Mining and extraction supplied about 69% of the net contraction.</strong><span> The sector contributed −0.196 points against −0.286 for all industries in the published contribution chart.</span></li>
<li><strong>The drop was concentrated in dollars of output but visible elsewhere.</strong><span> Excluding mining leaves −0.090 points. Setting aside all manufacturing as well leaves −0.012 points.</span></li>
<li><strong>Wholesale declined in July, August and September.</strong><span> The November 30 vintage shows −0.1%, −1.4% and −0.2%, respectively. The October advance also describes a decline.</span></li>
<li><strong>October growth was an advance estimate.</strong><span> The tentative +0.2% increase came with gains in extraction and manufacturing and declines in wholesale and retail. Full October data are scheduled after the Dec. 9 rate decision.</span></li>
</ul>',
  '<p>September’s GDP report gives two different readings of weakness. Mining, quarrying and oil and gas extraction accounted for about 69% of Canada’s net contraction in the detailed contribution data. Remove that sector’s effect and the 0.286-percentage-point drop shrinks to 0.090 points. A different weakness persisted across the quarter. Wholesale trade fell in every month from July to September in the November 30 vintage, and Statistics Canada also flagged a decline in its advance reading for October.</p>
<p>The distinction matters because October’s preliminary 0.2% rebound was led in part by two of September’s biggest detractors, extraction and manufacturing. That is consistent with some production returning after disruptions. The advance release does not show how much of the improvement comes from restored capacity or how far growth has spread. Its wholesale and retail directions add reason to keep those questions open before the Bank of Canada’s Dec. 9 announcement.</p>
<h2>Take out the largest contributions</h2>
<p>Statistics Canada’s November 30 release reports unusually heavy maintenance at several northern Alberta upgrading facilities. Oil sands extraction fell 5.7% in September. Extraction excluding oil sands fell 0.5% against lower natural gas production and lower crude production in Atlantic Canada. A large refinery turnaround accompanied a 4.4% decline in petroleum refinery activity. Other manufacturing industries weakened as well. Machinery fell 3.1% and wood products fell 4.5%, alongside weaker exports in groups exposed to new U.S. tariffs. That timing supplies context for investigation, rather than a measured tariff effect.</p>
<p>HDQ used the official contributions to national growth. Subtract mining’s −0.196-point contribution from the −0.286-point total and the remainder is −0.090. Manufacturing supplied another −0.078 points. If the entire manufacturing contribution is also set aside, the remainder is −0.012 points. Both adjustments remove complete sectors, including declines unrelated to documented maintenance. They show concentration and give a sensitivity bound for these exclusions. A causal estimate of the outage effect would require a finer production baseline. The figures are contributions to national GDP growth, rather than growth rates for reweighted economies.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;background-color:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:12px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">SEPTEMBER GDP CONTRIBUTIONS</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">−0.090 pp</span>
<span style="font-size:13px;color:#56585B;">Remainder after mining</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Nov. 30 vintage</span>
</div>
<div style="padding:4px 9px 2px;">
<script>
(function () {
  const script = document.currentScript;
  const ns = "http://www.w3.org/2000/svg";
  const ink = "#4A5568", secondary = "#56585B", grid = "#D0D0D0";
  const navy = "#1A3560", red = "#8A3030", green = "#397955", gold = "#e8a825";
  const paleRed = "#FCF5F4", paleGreen = "#F0F6F0";
  const cfg = {"type": "diverging", "values": [["All industries", -0.286, "reported"], ["Mining and extraction", -0.196, ""], ["Remainder after mining", -0.09, "remainder"], ["Manufacturing", -0.078, ""], ["Wholesale", -0.009, ""], ["Health care and social assistance", 0.024, ""], ["Utilities", 0.022, ""]], "alt": "National growth was minus 0.286 percentage points. Mining, quarrying and extraction contributed minus 0.196, leaving minus 0.090 when that contribution is excluded."};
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
      label(54,Y(n)+4,n===0?"$0":"$"+n/1000+"k",{anchor:"end",size:13});
    });
    const points=cfg.values.map(Y);
    const d="M 73 "+Y(0)+" H "+xs[0]+" V "+points[0]+" H "+xs[1]+" V "+points[1]+" H "+xs[2]+" V "+points[2]+" H 625";
    add("path",{d,stroke:red,"stroke-width":1.8,fill:"none"});
    xs.forEach((x,i)=>{
      dot(x,points[i],4.2,red);
      label(x,275,cfg.events[i],{anchor:"middle",weight:650});
    });
    label(xs[0]+12,points[0]-12,"$1,300",{fill:red,weight:650});
    label(xs[1]+12,points[1]-11,"$31,300",{fill:red,weight:650});
    pill(xs[2],points[2]-25,"$52,600");
    label(63,306,"Cumulative reported outflow · events spaced in sequence",{size:12,fill:secondary});
  }

  if (cfg.type === "dots") {
    const X=n=>173+n/160000*451;
    rect(X(60000),53,X(150000)-X(60000),199,paleRed);
    [0,50000,100000,150000].forEach(n=>{
      line(X(n),53,X(n),253);
      label(X(n),279,n===0?"$0":"$"+n/1000+"k",{anchor:"middle",size:13});
    });
    cfg.values.forEach((entry,i)=>{
      const y=88+i*65;
      const [name,n] = entry;
      label(15,y+5,name,{weight:650});
      line(X(0),y,X(n),y,i===0?navy:red,1.8);
      dot(X(n),y,6,i===0?navy:red);
      if(i===cfg.values.length-1) pill(X(n)-35,y-23,"$"+n/1000+"k");
      else label(X(n)+13,y+5,"$"+n/1000+"k",{fill:i===0?navy:red,weight:650});
    });
    label(15,308,"Share issuance under a $600,000 funded agreement",{size:12,fill:secondary});
  }

  if (cfg.type === "diverging") {
    const x0=552;
    const X=n=>x0+n*1100;
    [-0.30,-0.20,-0.10,0,0.05].forEach(n=>{
      line(X(n),25,X(n),273,n===0?ink:grid,n===0?1:0.75);
      label(X(n),294,n.toFixed(2),{anchor:"middle",size:12});
    });
    cfg.values.forEach(([name,n,kind],i)=>{
      const y=49+i*35;
      label(12,y+5,name,{weight:kind?700:500,size:13.5});
      const x=X(n);
      rect(Math.min(x,x0),y-6,Math.abs(x-x0),12,kind==="reported"?navy:kind==="remainder"?ink:n<0?red:green,2);
      const value=(n<0?"−":"+")+Math.abs(n).toFixed(3);
      if(kind==="remainder") pill(x-37,y-8,value);
      else if(x<x0 && x0-x>=49) label(x+8,y+4,value,{fill:"#FFFFFF",size:11,weight:700});
      else if(x<x0) label(x-7,y+4,value,{fill:red,size:11,weight:700,anchor:"end"});
      else label(x+8,y+4,value,{fill:green,size:11,weight:700});
    });
    label(12,315,"Percentage points of national GDP growth",{size:12,fill:secondary});
  }

  if (cfg.type === "customs") {
    const left=18, right=655;
    rect(290,22,183,221,"#F9F9F9");
    line(left,68,right,68,ink,1);
    line(289,45,289,242,grid,1,"4 4");
    line(473,45,473,242,grid,1,"4 4");
    label(289,37,"Sept. 15",{anchor:"middle",weight:750});
    label(473,37,"Sept. 29",{anchor:"middle",weight:750});
    const rows = [
      {y:85,title:"Qualifying bulk",sub:"2208.30.6085",start:290,fill:paleGreen,color:green,txt:"Section 338 surcharge removed"},
      {y:141,title:"Earlier packaged stock",sub:"Imported before Sept. 29",start:473,fill:paleRed,color:red,txt:"50% retained"},
      {y:197,title:"New covered packaged imports",sub:"E.g., 2208.30.6065",start:473,fill:paleRed,color:red,txt:"Excluded"}
    ];
    rows.forEach(({y,title,sub,start,fill,color,txt})=>{
      label(left,y+17,title,{weight:700,size:14});
      label(left,y+36,sub,{fill:secondary,size:12});
      if (start===473) line(290,y+22,start,y+22,grid,0.8,"4 4");
      rect(start,y,right-start,45,fill,3);
      label((right+start)/2,y+27,txt,{anchor:"middle",fill:color,size:13.5,weight:700});
    });
    pill(548,259,"US$"+(cfg.duty/1000)+"k");
    label(left,309,"Example duty on US$100,000 of covered older stock",{size:12,fill:secondary});
  }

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
      if(i===0) label(xs[i],Y(0)-13,"$"+base+"M",{anchor:"middle",weight:750});
      else if(i===4) pill(xs[i],Y(to)+7,"$"+cfg.values[4]+"M");
      else {
        const delta=to-from;
        const t=(delta>0?"+":"−")+"$"+Math.abs(rounded(delta))+"M";
        const inside=height>=27;
        label(xs[i],inside?top+height/2+4:top-6,t,{anchor:"middle",weight:750,size:11.5,fill:inside?"#FFFFFF":delta>0?green:red});
      }
    });
    label(50,315,"Change versus Q3 reported pre-provision earnings, C$ millions",{size:12,fill:secondary});
  }

  label(658,328,"hdq.ca",{anchor:"end",size:11,fill:secondary,weight:600});
  script.parentNode.appendChild(svg);
})();

</script>
</div>
<div style="border-top:1px solid #ECECEC;padding:6px 14px;font-size:10px;color:#56585B;">Statistics Canada, Nov. 30 GDP by industry, Chart 4. HDQ calculation.</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;">Selected official contributions. The remainder is the official total less mining, quarrying and extraction. This calculation removes a whole sector and cannot identify the isolated effect of maintenance.</p>
<h2>The breadth test is stricter than the headline</h2>
<p>Counting the signs in the release’s one-decimal sector table adds a check. Eleven of 20 sectors printed below zero in September, six above and three at zero at the published precision. Even with mining and manufacturing removed, nine of the remaining 18 printed below zero. A small net contribution can therefore coexist with fairly widespread small declines. Health care and utilities together added 0.046 points, offsetting some of the losses elsewhere. Several declining sectors registered only a fraction of the effect of mining.</p>
<p>Wholesale provides a sequence to follow through the next release. Its September decline of 0.2% was small relative to its 1.4% August decline. But the latest vintage also showed a 0.1% drop in July, and the advance reading flags another decline in October. That is a more persistent signal than September alone. Retail’s September activity was up 0.1% after a 1.2% August gain, then fell in the October advance. The two distribution sectors entered October with distinct histories. Their preliminary direction alone cannot yield a demand estimate.</p>
<h2>How much can the advance settle?</h2>
<p>The initial estimate for September was −0.1%. The first full estimate was −0.3%. That 0.2-point difference is the same size as October’s preliminary gain, a reminder of the magnitude one revision can have. The September advance also put wholesale on the positive side of the ledger. The full release put it at −0.009 percentage points. For October, the sign of the wholesale estimate deserves the same scrutiny as the headline. An upward revision there would weaken the case that the distribution slowdown persisted into the fourth quarter. Third-quarter GDP by industry still rose 0.4%, with growth in 14 sectors on the quarter. Nor is the monthly industry measure the quarterly expenditure measure that tracks consumption, investment and external trade.</p>
<p>For a rate-sensitive portfolio or a credit file, the next test is whether distribution activity joins the recovery once October’s sector data are available. The October release is scheduled for Dec. 23. Ahead of the Dec. 9 rate announcement, the evidence supports two distinct observations: September’s headline damage was highly concentrated and the first October reading is consistent with returning production. A broader rebound remains a question for the full release.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261130/dq261130b-eng.pdf">Statistics Canada, GDP by industry, Sept. 2026, Nov. 30 release</a></li>
<li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261130/cg-b004-eng.htm">Statistics Canada, November 30 release, Chart 4 data</a></li>
<li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261030/dq261030a-eng.htm">Statistics Canada, GDP by industry, August 2026, Oct. 30 release</a></li>
<li><a href="https://www.bankofcanada.ca/2025/08/bank-canada-publishes-2026-schedule-policy-interest-rate-announcements-other-major-publications/">Bank of Canada, 2026 policy announcement schedule</a></li>
</ul>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">What They''re Feeling</div>
<p>Some clients read a contraction followed by a rebound as a clean reversal. Manufacturers, distributors and borrowers may experience very different conditions in the same month.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">What to Say</div>
<div class="script-box">The October advance suggests some production came back. Wholesale was still moving lower in that estimate. Let’s review which part of your exposure depends on demand and which depends on production capacity.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Who''s Affected</div>
<p><strong>High impact:</strong> Owners of distributors and cyclical industrial businesses, borrowers with near-term refinancing.</p>
<p><strong>Market exposure:</strong> Portfolios with concentrated domestic energy or manufacturing revenues.</p>
<p><strong>Timing:</strong> Clients whose cash or debt calendar is tied to the Dec. 9 decision.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Action Checklist</div>
<div class="checklist-item">Separate companies exposed to opening production capacity from those dependent on larger order volumes.</div>
<div class="checklist-item">Review receivables, orders and inventory with operating-company clients.</div>
<div class="checklist-item">Date the Dec. 9 policy decision and the Dec. 23 October GDP release independently.</div>
<div class="checklist-item">Treat the October figure as preliminary in any rate discussion.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Follow-Up Email Template</div>
<div class="email-box" id="respond-email">
<strong>Subject:</strong> Reading October’s early GDP estimate<br><br>
Hi [Client Name],<br><br>
October’s advance estimate points to a production rebound, while wholesale and retail were down in the preliminary detail. We can compare those drivers with the exposures in your portfolio or business before the next rate decision.<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized investment advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copy email</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Client Profiles to Target</div>
<p><strong>Distributors and exporters:</strong> Businesses whose orders or receivables may tell a different story from the national GDP headline.</p>
<p><strong>Refinancing borrowers:</strong> Owners facing a renewal or covenant reset before full October GDP data.</p>
<p><strong>Industrial families:</strong> Clients whose personal portfolio and business income share the same industry exposure.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Opening Line</div>
<div class="script-box">What would have to improve in orders or margins for the national GDP rebound to show up in your next quarter?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Value Proposition</div>
<p>A review can map the drivers of business and portfolio cash flows onto the specific industries that are improving or still under pressure.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Discovery Questions</div>
<div class="checklist-item">Which customers have changed their ordering patterns since August?</div>
<div class="checklist-item">Are capacity constraints or weaker orders driving recent results?</div>
<div class="checklist-item">When do your major borrowing costs reset?</div>
<div class="checklist-item">How much domestic industrial exposure sits outside your business?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Prospecting Email Template</div>
<div class="email-box" id="prospect-email">
<strong>Subject:</strong> From the GDP headline to your cash flow<br><br>
Hi [Prospect Name],<br><br>
The early October rebound came with a mixed sector picture. I can share an industry exposure checklist to help identify which parts of a business or portfolio would benefit if production recovers and where demand still matters.<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized investment advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copy email</button>
</div>',
  '[{"value":"−0.286 pp","label":"September all-industry contribution"},{"value":"−0.090 pp","label":"Excluding mining and extraction contribution"},{"value":"−0.012 pp","label":"Also excluding manufacturing contribution"},{"value":"+0.2%","label":"October advance estimate"}]',
  'economy-176.jpg',
  'Illustrative photograph of a quiet freight classification yard. Rail transport and wholesale added to September weakness beyond extraction and manufacturing.',
  4,
  '2026-12-03T09:54:28',
  'entity:statistics-canada,entity:bank-of-canada,theme:gdp,theme:wholesale',
  1,
  'Statistics Canada, GDP by industry, Sept. 2026, Nov. 30 release (Industry narrative, October advance and Tables 1 and 2.) https://www150.statcan.gc.ca/n1/daily-quotidien/261130/dq261130b-eng.pdf; Statistics Canada, November 30 release, Chart 4 data (Official signed percentage point contributions.) https://www150.statcan.gc.ca/n1/daily-quotidien/261130/cg-b004-eng.htm; Statistics Canada, GDP by industry, August 2026, Oct. 30 release (Advance estimate for September.) https://www150.statcan.gc.ca/n1/daily-quotidien/261030/dq261030a-eng.htm; Bank of Canada, 2026 policy announcement schedule (Dec. 9 decision date.) https://www.bankofcanada.ca/2025/08/bank-canada-publishes-2026-schedule-policy-interest-rate-announcements-other-major-publications/'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/03/canadian-whisky-two-us-customs-clocks',
  'geo',
  'article',
  'Canadian Whisky Faces Two U.S. Customs Clocks. Old Stock Can Still Owe 50%.',
  'A shipment can be in the United States and still carry the Section 338 duty. The bulk carve-out applies to a different tariff line and requires a bottling route that works beyond the border.',
  '<ul>
<li><strong>Sept. 15 removed one charge for a specified bulk line.</strong><span> Proclamation 11064 removed the 50% Section 338 levy from qualifying 2208.30.6085 entries.</span></li>
<li><strong>Sept. 29 restricted new imports on specified lines.</strong><span> Proclamation 11061 includes covered 2208.30.6065 whisky in containers of four litres or less, along with certain other whisky lines.</span></li>
<li><strong>Earlier physical arrival does not wipe away the charge.</strong><span> Covered goods already imported but still awaiting consumption entry or warehouse withdrawal retain the 50% duty under the proclamation.</span></li>
<li><strong>The rye and packaging details matter.</strong><span> The annex lists packaged over-four-litre rye under 2208.30.6075. Container size alone cannot establish the outcome.</span></li>
<li><strong>Bulk needs documented downstream capacity.</strong><span> U.S. alcohol regulators require origin documentation for Canadian whisky, including at the bottling plant for applicable bulk imports.</span></li>
</ul>',
  '<p>A Canadian whisky distributor with stock already across the U.S. border can still face a 50% cash charge when it releases covered older inventory for sale. On a hypothetical US$100,000 of customs value for covered packaged whisky, that is US$50,000 under Section 338 alone. A qualifying bulk shipment under a different tariff line can have zero liability for that specific surcharge. The difference turns on the line, the product and which customs event happened when.</p>
<p>Coverage of the U.S. ban highlighted the over-four-litre exception, and MarketWatch identified Crown Royal’s existing U.S. bottling as an example of how a brand could retain access. The operational issue for a lender or supplier is more specific. Old packaged stock can require cash to release even as qualifying bulk avoids the surcharge. And a producer that used to ship finished bottles needs a route to sell them in the U.S. after importation. A tariff classification can settle one part of that question.</p>
<h2>The dates refer to different events</h2>
<p>On Sept. 15, Proclamation 11064 removed the 50% additional Section 338 duty for goods entered for consumption or withdrawn from warehouse for consumption on or after 12:01 a.m. Eastern under a limited list that includes 2208.30.6085. That line covers specified other whiskies in containers each holding over four litres. The change is to the Section 338 duty. Ordinary entry requirements and any other applicable duties or taxes still need to be evaluated on their own terms.</p>
<p>On Sept. 29, at 12:01 a.m. Eastern, Proclamation 11061 excluded new imports of designated Canadian alcoholic beverages. Its annex includes 2208.30.6065, the specified other-whisky line for containers holding no more than four litres. The operative text expressly keeps the 50% duty on covered goods imported before the ban that had yet to complete entry for consumption or warehouse withdrawal for consumption before Sept. 29. A distributor reviewing its invoices needs the customs status of the lot as well as its physical location and applicable classification.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;background-color:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:12px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">TWO U.S. CUSTOMS CLOCKS</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">US$50,000</span>
<span style="font-size:13px;color:#56585B;">Section 338 per US$100,000</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Canadian-origin lots, scenario</span>
</div>
<div style="padding:4px 9px 2px;">
<script>
(function () {
  const script = document.currentScript;
  const ns = "http://www.w3.org/2000/svg";
  const ink = "#4A5568", secondary = "#56585B", grid = "#D0D0D0";
  const navy = "#1A3560", red = "#8A3030", green = "#397955", gold = "#e8a825";
  const paleRed = "#FCF5F4", paleGreen = "#F0F6F0";
  const cfg = {"type": "customs", "duty": 50000, "alt": "Qualifying bulk lost the specific surcharge on September 15. From September 29 older covered packaged goods retained the 50 percent duty while new covered packaged imports were excluded."};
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
      label(54,Y(n)+4,n===0?"$0":"$"+n/1000+"k",{anchor:"end",size:13});
    });
    const points=cfg.values.map(Y);
    const d="M 73 "+Y(0)+" H "+xs[0]+" V "+points[0]+" H "+xs[1]+" V "+points[1]+" H "+xs[2]+" V "+points[2]+" H 625";
    add("path",{d,stroke:red,"stroke-width":1.8,fill:"none"});
    xs.forEach((x,i)=>{
      dot(x,points[i],4.2,red);
      label(x,275,cfg.events[i],{anchor:"middle",weight:650});
    });
    label(xs[0]+12,points[0]-12,"$1,300",{fill:red,weight:650});
    label(xs[1]+12,points[1]-11,"$31,300",{fill:red,weight:650});
    pill(xs[2],points[2]-25,"$52,600");
    label(63,306,"Cumulative reported outflow · events spaced in sequence",{size:12,fill:secondary});
  }

  if (cfg.type === "dots") {
    const X=n=>173+n/160000*451;
    rect(X(60000),53,X(150000)-X(60000),199,paleRed);
    [0,50000,100000,150000].forEach(n=>{
      line(X(n),53,X(n),253);
      label(X(n),279,n===0?"$0":"$"+n/1000+"k",{anchor:"middle",size:13});
    });
    cfg.values.forEach((entry,i)=>{
      const y=88+i*65;
      const [name,n] = entry;
      label(15,y+5,name,{weight:650});
      line(X(0),y,X(n),y,i===0?navy:red,1.8);
      dot(X(n),y,6,i===0?navy:red);
      if(i===cfg.values.length-1) pill(X(n)-35,y-23,"$"+n/1000+"k");
      else label(X(n)+13,y+5,"$"+n/1000+"k",{fill:i===0?navy:red,weight:650});
    });
    label(15,308,"Share issuance under a $600,000 funded agreement",{size:12,fill:secondary});
  }

  if (cfg.type === "diverging") {
    const x0=552;
    const X=n=>x0+n*1100;
    [-0.30,-0.20,-0.10,0,0.05].forEach(n=>{
      line(X(n),25,X(n),273,n===0?ink:grid,n===0?1:0.75);
      label(X(n),294,n.toFixed(2),{anchor:"middle",size:12});
    });
    cfg.values.forEach(([name,n,kind],i)=>{
      const y=49+i*35;
      label(12,y+5,name,{weight:kind?700:500,size:13.5});
      const x=X(n);
      rect(Math.min(x,x0),y-6,Math.abs(x-x0),12,kind==="reported"?navy:kind==="remainder"?ink:n<0?red:green,2);
      const value=(n<0?"−":"+")+Math.abs(n).toFixed(3);
      if(kind==="remainder") pill(x-37,y-8,value);
      else if(x<x0 && x0-x>=49) label(x+8,y+4,value,{fill:"#FFFFFF",size:11,weight:700});
      else if(x<x0) label(x-7,y+4,value,{fill:red,size:11,weight:700,anchor:"end"});
      else label(x+8,y+4,value,{fill:green,size:11,weight:700});
    });
    label(12,315,"Percentage points of national GDP growth",{size:12,fill:secondary});
  }

  if (cfg.type === "customs") {
    const left=18, right=655;
    rect(290,22,183,221,"#F9F9F9");
    line(left,68,right,68,ink,1);
    line(289,45,289,242,grid,1,"4 4");
    line(473,45,473,242,grid,1,"4 4");
    label(289,37,"Sept. 15",{anchor:"middle",weight:750});
    label(473,37,"Sept. 29",{anchor:"middle",weight:750});
    const rows = [
      {y:85,title:"Qualifying bulk",sub:"2208.30.6085",start:290,fill:paleGreen,color:green,txt:"Section 338 surcharge removed"},
      {y:141,title:"Earlier packaged stock",sub:"Imported before Sept. 29",start:473,fill:paleRed,color:red,txt:"50% retained"},
      {y:197,title:"New covered packaged imports",sub:"E.g., 2208.30.6065",start:473,fill:paleRed,color:red,txt:"Excluded"}
    ];
    rows.forEach(({y,title,sub,start,fill,color,txt})=>{
      label(left,y+17,title,{weight:700,size:14});
      label(left,y+36,sub,{fill:secondary,size:12});
      if (start===473) line(290,y+22,start,y+22,grid,0.8,"4 4");
      rect(start,y,right-start,45,fill,3);
      label((right+start)/2,y+27,txt,{anchor:"middle",fill:color,size:13.5,weight:700});
    });
    pill(548,259,"US$"+(cfg.duty/1000)+"k");
    label(left,309,"Example duty on US$100,000 of covered older stock",{size:12,fill:secondary});
  }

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
      if(i===0) label(xs[i],Y(0)-13,"$"+base+"M",{anchor:"middle",weight:750});
      else if(i===4) pill(xs[i],Y(to)+7,"$"+cfg.values[4]+"M");
      else {
        const delta=to-from;
        const t=(delta>0?"+":"−")+"$"+Math.abs(rounded(delta))+"M";
        const inside=height>=27;
        label(xs[i],inside?top+height/2+4:top-6,t,{anchor:"middle",weight:750,size:11.5,fill:inside?"#FFFFFF":delta>0?green:red});
      }
    });
    label(50,315,"Change versus Q3 reported pre-provision earnings, C$ millions",{size:12,fill:secondary});
  }

  label(658,328,"hdq.ca",{anchor:"end",size:11,fill:secondary,weight:600});
  script.parentNode.appendChild(svg);
})();

</script>
</div>
<div style="border-top:1px solid #ECECEC;padding:6px 14px;font-size:10px;color:#56585B;">U.S. Proclamations 11061 and 11064, published Sept. 14, 2026. HDQ scenario.</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;">Older covered stock means imported before Sept. 29 and still awaiting consumption entry or warehouse withdrawal at that cutoff. Example covers only the 50% Section 338 duty. Dates refer to different customs events.</p>
<p>CBP’s September 28 implementation bulletin adds a distinction a lot-level lender can check. Covered stock admitted to a foreign-trade zone or bonded warehouse before the cutoff can be withdrawn for U.S. consumption with the 50% duty. For covered entries filed in the Automated Commercial Environment but still unreleased at the cutoff, CBP said it would cancel the entry. A filing confirmation alone is therefore insufficient evidence of a release route. Ask for the admission, entry and release records that establish which treatment applies.</p>
<h2>A four-litre rule has a classification limit</h2>
<p>The annex also lists rye whisky in certain small containers under 2208.30.6055 and packaged over-four-litre rye under 2208.30.6075. A business should verify the tariff classification with its customs broker using the legally applicable product description and packaging. A label, trade name or package size alone will not settle it. In particular, a quoted bulk price is commercially relevant only when the actual product is eligible and can enter under the expected line. These provisions are specific to Canadian-origin goods and the measures summarized here.</p>
<p>A second constraint begins after customs. The U.S. Alcohol and Tobacco Tax and Trade Bureau says importers of Canadian whisky must obtain age and origin certification. For applicable bulk spirits, the U.S. bottling plant must have and maintain that certification before commercial bottling and release. A plan also has to cover timely bottling slots, bottles and closures, inventory funding and a distribution channel. Existing U.S. bottling arrangements document an operating route for a brand already using one. They do not show whether a different distiller can secure capacity or maintain margins.</p>
<h2>Two different assets in a lender’s base case</h2>
<p>A distributor with eligible older packaged inventory and a producer with a contracted bulk channel face different cash calendars. For the distributor, the useful records are lot-level entry and warehouse status, the duty base and the timing of release. For the producer, they are a broker’s classification, the origin documentation and the first firm bottling slot. The same Canadian-origin spirit could support different borrowings depending on which form and obligations the invoice actually describes.</p>
<p>A matched Canadian-origin customs-value and quantity series by detailed code was not verified in time for this edition. U.S. imports reported at the broader whisky heading mix the applicable classifications and cannot size a Canadian producer’s substitute route. The public rules are precise enough to put a dollar liability on a hypothetical covered lot and to specify the evidence that would support an alternative. Any broader market estimate still needs those matched customs records.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www.govinfo.gov/content/pkg/FR-2026-09-14/pdf/2026-18835.pdf">U.S. Proclamation 11061, Sept. 8, published Sept. 14, 2026</a></li>
<li><a href="https://www.govinfo.gov/content/pkg/FR-2026-09-14/pdf/2026-18838.pdf">U.S. Proclamation 11064, Sept. 8, published Sept. 14, 2026</a></li>
<li><a href="https://content.govdelivery.com/accounts/USDHSCBP/bulletins/429db0c">CBP CSMS 69851916, Sept. 11, 2026</a></li>
<li><a href="https://www.ttb.gov/import-export/itd/certificate-of-age-and-origin-requirements-for-imported-alcohol-beverages">TTB, certificate of age and origin requirements for imported alcohol beverages</a></li>
<li><a href="https://www.marketwatch.com/story/canadian-whisky-on-the-rocks-crown-royal-is-set-to-avoid-trumps-new-ban-2953bea3">MarketWatch, Sept. 10, 2026</a></li>
<li><a href="https://content.govdelivery.com/accounts/USDHSCBP/bulletins/42ce49a" target="_blank" rel="noopener noreferrer">U.S. Customs and Border Protection, CSMS 70050970, Sept. 28, 2026</a></li>
</ul>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">What They''re Feeling</div>
<p>A company may regard older inventory already across the border as available working capital. The cash requirement could change if that inventory is still waiting for withdrawal for consumption.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">What to Say</div>
<div class="script-box">For the lot you expect to sell next, can your customs broker confirm the import date, tariff line, and whether consumption entry or warehouse withdrawal is complete?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Who''s Affected</div>
<p><strong>High impact:</strong> Distillers, importers and distributors with older packaged stock or new bulk plans.</p>
<p><strong>Credit exposure:</strong> Lenders relying on restricted inventory or a forecast rapid rerouting to bulk.</p>
<p><strong>Operating exposure:</strong> Businesses still arranging compliant U.S. bottling slots.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Action Checklist</div>
<div class="checklist-item">Ask for customs documents by lot and confirm classification with the licensed broker.</div>
<div class="checklist-item">Price any retained Section 338 duty separately from other charges.</div>
<div class="checklist-item">Check certificate availability and the bottling plant’s contracted capacity.</div>
<div class="checklist-item">Stress-test liquidity if bulk sales start later than planned.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Follow-Up Email Template</div>
<div class="email-box" id="respond-email">
<strong>Subject:</strong> U.S. whisky inventory and duty timing<br><br>
Hi [Client Name],<br><br>
Could you ask your broker for the classification, import date and consumption-entry or withdrawal status of the lots included in your next cash forecast? If you also plan to ship bulk, let’s review the bottling schedule and available origin documentation.<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized investment advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copy email</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Client Profiles to Target</div>
<p><strong>Canadian distillers:</strong> Firms evaluating a first U.S. bulk shipment.</p>
<p><strong>Distributors:</strong> Businesses carrying Canadian inventory imported before Sept. 29.</p>
<p><strong>Lenders and business owners:</strong> People assessing warehouse stock as dependable near-term cash.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Opening Line</div>
<div class="script-box">Is the inventory already cleared for consumption, or does the next withdrawal create a duty payment?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Value Proposition</div>
<p>A trade-exposure review can translate customs dates and bottling commitments into separate assumptions for liquidity, margin and availability of goods.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Discovery Questions</div>
<div class="checklist-item">How is each lot classified?</div>
<div class="checklist-item">Which stock was imported and entered before Sept. 29?</div>
<div class="checklist-item">Which bottling slots and volumes are contracted?</div>
<div class="checklist-item">How would an additional duty or bottling delay change your forecast?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Prospecting Email Template</div>
<div class="email-box" id="prospect-email">
<strong>Subject:</strong> Two cash calendars for U.S. whisky sales<br><br>
Hi [Prospect Name],<br><br>
The bulk tariff carve-out and the treatment of older packaged stock can have very different effects on working capital. I can share a checklist of the customs and bottling records that help verify either scenario.<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized investment advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copy email</button>
</div>',
  '[{"value":"50%","label":"Section 338 rate on covered older stock"},{"value":"US$50,000","label":"Example duty on US$100,000 customs value"},{"value":"Sept. 15","label":"Section 338 removal for qualifying bulk"},{"value":"Sept. 29","label":"Import exclusion on specified lines"}]',
  'geo-176.jpg',
  'Illustrative photograph of a whisky bottling line. A bulk shipment’s continued access to the U.S. depends in part on commercial bottling and documentation after entry.',
  4,
  '2026-12-03T09:56:28',
  'entity:cbp,entity:ttb,theme:whisky,theme:customs,theme:trade',
  1,
  'U.S. Proclamation 11061, Sept. 8, published Sept. 14, 2026 (Operative paragraphs 1–2 and Annex: new import exclusion, older stock and listed whisky lines.) https://www.govinfo.gov/content/pkg/FR-2026-09-14/pdf/2026-18835.pdf; U.S. Proclamation 11064, Sept. 8, published Sept. 14, 2026 (Annex I Part B and Annex II A, over-four-litre other whiskies and Section 338 timing.) https://www.govinfo.gov/content/pkg/FR-2026-09-14/pdf/2026-18838.pdf; CBP CSMS 69851916, Sept. 11, 2026 (Implementation guidance.) https://content.govdelivery.com/accounts/USDHSCBP/bulletins/429db0c; TTB, certificate of age and origin requirements for imported alcohol beverages (Canadian whisky and bulk bottling-plant certificate obligations.) https://www.ttb.gov/import-export/itd/certificate-of-age-and-origin-requirements-for-imported-alcohol-beverages; MarketWatch, Sept. 10, 2026 (Reported Crown Royal U.S. bottling arrangement.) https://www.marketwatch.com/story/canadian-whisky-on-the-rocks-crown-royal-is-set-to-avoid-trumps-new-ban-2953bea3; U.S. Customs and Border Protection, CSMS 70050970, Sept. 28, 2026 https://content.govdelivery.com/accounts/USDHSCBP/bulletins/42ce49a'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/03/cibc-wealth-pre-provision-cost-hurdle',
  'market',
  'article',
  'CIBC Wealth Needs $22 Million More Revenue to Restore Its Q3 Pre-Provision Earnings at Q4 Costs',
  'Fourth-quarter segment revenue rose $9 million from Q3, while expenses rose $31 million. The reported bridge isolates a hurdle for the next quarter and a question for Investor Day about compensation and recurring fee revenue.',
  '<ul>
<li><strong>Wealth Management’s annual gain and sequential change diverged.</strong><span> Net income rose to $323 million from $260 million a year earlier and fell from $337 million in Q3.</span></li>
<li><strong>Canadian revenue barely moved from Q3.</strong><span> It fell $1 million to $1.284 billion, while reported U.S. revenue rose $10 million in Canadian dollars.</span></li>
<li><strong>Interest income supplied more than the net revenue gain.</strong><span> Segment net interest income rose $15 million, while non-interest income fell $6 million.</span></li>
<li><strong>Costs rose $31 million sequentially.</strong><span> Reported revenue less expenses fell to $430 million from $452 million, before credit and tax.</span></li>
<li><strong>At Q4 costs the segment would need $1.556 billion in revenue.</strong><span> That is $22 million more than reported Q4 revenue, or about 1.4%, to reach Q3 reported pre-provision earnings.</span></li>
</ul>',
  '<p>CIBC’s Wealth Management segment needs $22 million more quarterly revenue to match its third-quarter reported earnings before provisions and taxes if its fourth-quarter cost base holds. That arithmetic gives investors a way to test the durability of the strong year-over-year result. The segment made $323 million of net income in Q4, up $63 million from a year earlier. Sequentially, its reported revenue less expenses dropped $22 million, to $430 million. The near-flat Canadian revenue line was a major feature of that smaller comparison.</p>
<p>The Dec. 3 release supplies two independent views of the $9-million sequential revenue gain. Geographically, Canada declined $1 million to $1.284 billion and the U.S. line rose $10 million to $250 million, both in Canadian dollars. The U.S. line also grew in local currency to US$179 million from US$172 million, so movement in the exchange rate alone is insufficient to explain the gain. By revenue type for the segment, net interest income rose $15 million to $240 million and non-interest income fell $6 million to $1.294 billion. Those are two decompositions of one total. Neither provides the geographic allocation of the change in non-interest income.</p>
<h2>The pressure shows up before provisions</h2>
<p>Expenses rose $31 million to $1.104 billion. That cost increase was bigger than the $9-million revenue gain by $22 million. The credit reversal was $5 million, versus $9 million in Q3, adding a further $4-million headwind to reported pretax income. Income before taxes therefore fell $26 million, from $461 million to $435 million. A $12-million reduction in income taxes cushioned the difference, leaving the reported $14-million drop in net income.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;background-color:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:12px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">CIBC WEALTH EARNINGS BRIDGE</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">−$22M</span>
<span style="font-size:13px;color:#56585B;">Reported pre-provision</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Q3 → Q4 2026 · C$ millions</span>
</div>
<div style="padding:4px 9px 2px;">
<script>
(function () {
  const script = document.currentScript;
  const ns = "http://www.w3.org/2000/svg";
  const ink = "#4A5568", secondary = "#56585B", grid = "#D0D0D0";
  const navy = "#1A3560", red = "#8A3030", green = "#397955", gold = "#e8a825";
  const paleRed = "#FCF5F4", paleGreen = "#F0F6F0";
  const cfg = {"type": "waterfall", "values": [452, 15, -6, -31, 430], "events": [["Q3 reported", "base"], ["Net interest", "income"], ["Non-interest", "income"], ["Non-interest", "expenses"], ["Q4 reported", "result"]], "alt": "Reported pre-provision earnings fell from 452 to 430 million dollars. Net interest added 15 million, non-interest income subtracted 6 million and expenses subtracted 31 million."};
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
      label(54,Y(n)+4,n===0?"$0":"$"+n/1000+"k",{anchor:"end",size:13});
    });
    const points=cfg.values.map(Y);
    const d="M 73 "+Y(0)+" H "+xs[0]+" V "+points[0]+" H "+xs[1]+" V "+points[1]+" H "+xs[2]+" V "+points[2]+" H 625";
    add("path",{d,stroke:red,"stroke-width":1.8,fill:"none"});
    xs.forEach((x,i)=>{
      dot(x,points[i],4.2,red);
      label(x,275,cfg.events[i],{anchor:"middle",weight:650});
    });
    label(xs[0]+12,points[0]-12,"$1,300",{fill:red,weight:650});
    label(xs[1]+12,points[1]-11,"$31,300",{fill:red,weight:650});
    pill(xs[2],points[2]-25,"$52,600");
    label(63,306,"Cumulative reported outflow · events spaced in sequence",{size:12,fill:secondary});
  }

  if (cfg.type === "dots") {
    const X=n=>173+n/160000*451;
    rect(X(60000),53,X(150000)-X(60000),199,paleRed);
    [0,50000,100000,150000].forEach(n=>{
      line(X(n),53,X(n),253);
      label(X(n),279,n===0?"$0":"$"+n/1000+"k",{anchor:"middle",size:13});
    });
    cfg.values.forEach((entry,i)=>{
      const y=88+i*65;
      const [name,n] = entry;
      label(15,y+5,name,{weight:650});
      line(X(0),y,X(n),y,i===0?navy:red,1.8);
      dot(X(n),y,6,i===0?navy:red);
      if(i===cfg.values.length-1) pill(X(n)-35,y-23,"$"+n/1000+"k");
      else label(X(n)+13,y+5,"$"+n/1000+"k",{fill:i===0?navy:red,weight:650});
    });
    label(15,308,"Share issuance under a $600,000 funded agreement",{size:12,fill:secondary});
  }

  if (cfg.type === "diverging") {
    const x0=552;
    const X=n=>x0+n*1100;
    [-0.30,-0.20,-0.10,0,0.05].forEach(n=>{
      line(X(n),25,X(n),273,n===0?ink:grid,n===0?1:0.75);
      label(X(n),294,n.toFixed(2),{anchor:"middle",size:12});
    });
    cfg.values.forEach(([name,n,kind],i)=>{
      const y=49+i*35;
      label(12,y+5,name,{weight:kind?700:500,size:13.5});
      const x=X(n);
      rect(Math.min(x,x0),y-6,Math.abs(x-x0),12,kind==="reported"?navy:kind==="remainder"?ink:n<0?red:green,2);
      const value=(n<0?"−":"+")+Math.abs(n).toFixed(3);
      if(kind==="remainder") pill(x-37,y-8,value);
      else if(x<x0 && x0-x>=49) label(x+8,y+4,value,{fill:"#FFFFFF",size:11,weight:700});
      else if(x<x0) label(x-7,y+4,value,{fill:red,size:11,weight:700,anchor:"end"});
      else label(x+8,y+4,value,{fill:green,size:11,weight:700});
    });
    label(12,315,"Percentage points of national GDP growth",{size:12,fill:secondary});
  }

  if (cfg.type === "customs") {
    const left=18, right=655;
    rect(290,22,183,221,"#F9F9F9");
    line(left,68,right,68,ink,1);
    line(289,45,289,242,grid,1,"4 4");
    line(473,45,473,242,grid,1,"4 4");
    label(289,37,"Sept. 15",{anchor:"middle",weight:750});
    label(473,37,"Sept. 29",{anchor:"middle",weight:750});
    const rows = [
      {y:85,title:"Qualifying bulk",sub:"2208.30.6085",start:290,fill:paleGreen,color:green,txt:"Section 338 surcharge removed"},
      {y:141,title:"Earlier packaged stock",sub:"Imported before Sept. 29",start:473,fill:paleRed,color:red,txt:"50% retained"},
      {y:197,title:"New covered packaged imports",sub:"E.g., 2208.30.6065",start:473,fill:paleRed,color:red,txt:"Excluded"}
    ];
    rows.forEach(({y,title,sub,start,fill,color,txt})=>{
      label(left,y+17,title,{weight:700,size:14});
      label(left,y+36,sub,{fill:secondary,size:12});
      if (start===473) line(290,y+22,start,y+22,grid,0.8,"4 4");
      rect(start,y,right-start,45,fill,3);
      label((right+start)/2,y+27,txt,{anchor:"middle",fill:color,size:13.5,weight:700});
    });
    pill(548,259,"US$"+(cfg.duty/1000)+"k");
    label(left,309,"Example duty on US$100,000 of covered older stock",{size:12,fill:secondary});
  }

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
      if(i===0) label(xs[i],Y(0)-13,"$"+base+"M",{anchor:"middle",weight:750});
      else if(i===4) pill(xs[i],Y(to)+7,"$"+cfg.values[4]+"M");
      else {
        const delta=to-from;
        const t=(delta>0?"+":"−")+"$"+Math.abs(rounded(delta))+"M";
        const inside=height>=27;
        label(xs[i],inside?top+height/2+4:top-6,t,{anchor:"middle",weight:750,size:11.5,fill:inside?"#FFFFFF":delta>0?green:red});
      }
    });
    label(50,315,"Change versus Q3 reported pre-provision earnings, C$ millions",{size:12,fill:secondary});
  }

  label(658,328,"hdq.ca",{anchor:"end",size:11,fill:secondary,weight:600});
  script.parentNode.appendChild(svg);
})();

</script>
</div>
<div style="border-top:1px solid #ECECEC;padding:6px 14px;font-size:10px;color:#56585B;">CIBC Q4 2026 news release, p. 6. HDQ calculation.</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;">Reported Wealth Management revenue less reported non-interest expenses. Changes are in C$ millions on the restated Q3 base. Credit and tax effects excluded.</p>
<h2>What would restore the earnings level?</h2>
<p>At the Q4 expense level, adding the Q3 reported pre-provision result of $452 million to $1.104 billion of costs yields the $1.556-billion revenue threshold. That is 1.43% above Q4 revenue. If revenue stays flat at $1.534 billion, costs would need to decline to $1.082 billion to achieve the same earnings level. That is $22 million below Q4 and $9 million above Q3. If costs simply returned to Q3’s $1.073 billion with Q4 revenue unchanged, the same measure would reach $461 million. These are break-even comparisons, independent of any forecast for fee markets, asset flows or employee pay.</p>
<p>The bank reports a 72.0% segment efficiency ratio for Q4 against 70.2% for the restated Q3, meaning about 1.8 more cents of expense per dollar of revenue on its published ratios. CIBC also reports positive operating leverage of 4.5% on its year-over-year comparison. Both readings have value. The annual comparison shows a bigger revenue base and the sequential one shows that the latest increment of revenue lagged expenses. Quarter-end full-time equivalents fell by 76, from 5,828 to 5,752, even as costs rose. That rules out an increase in reported period-end headcount as a sufficient explanation. The table does not disclose the sequential effect of compensation per employee, staffing mix or timing. Reported and adjusted measures should stay distinct. CIBC’s reported revenue less expenses was $430 million in Q4 and its disclosed adjusted pre-provision, pre-tax result was $438 million.</p>
<h2>What the annual explanation can tell us</h2>
<p>CIBC attributes the $142-million year-over-year Canadian revenue increase principally to market appreciation supporting fee-based revenue through higher assets, alongside higher net interest income and commissions. It attributes most of the annual cost increase to higher performance-based and other employee compensation. Those disclosures describe the annual change. They do not quantify how much of the $31-million sequential cost increase would reverse in a flat market. Similarly, reported non-interest income includes internal commissions and allocations. It is wider than recurring asset-based fees.</p>
<p>At the Dec. 9 Investor Day, the question is how much average fee-bearing Canadian wealth assets changed through net flows, markets and mix, and how much of the cost movement followed variable pay. An end-of-period assets-under-administration figure cannot fill that bridge. If the next quarter begins with higher average fee-bearing assets and lower variable pay, the $22-million reported hurdle can narrow. If neither changes, the fourth-quarter disclosure shows how much additional revenue the segment needs just to regain its Q3 earnings level at those costs.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www.cibc.com/content/dam/cibc-public-assets/about-cibc/investor-relations/pdfs/quarterly-results/2026/q426newsrelease-en.pdf#page=7">CIBC, Q4 and fiscal 2026 results, Dec. 3, printed p. 6</a></li>
<li><a href="https://www.cibc.com/content/dam/cibc-public-assets/about-cibc/investor-relations/pdfs/quarterly-results/2026/q326financials-restated-en.pdf#page=9">CIBC, Q3 2026 supplementary financial information, restated, p. 9</a></li>
<li><a href="https://cibc.mediaroom.com/2026-11-05-Media-Advisory-CIBC-to-Announce-Fourth-Quarter-2026-Results-on-December-3,-2026">CIBC, Nov. 5 media advisory</a></li>
<li><a href="https://www.cibc.com/en/about-cibc/investor-relations.html">CIBC Investor Relations, 2026 events</a></li>
</ul>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">What They''re Feeling</div>
<p>A shareholder may focus on the strong year-over-year increase and naturally expect the same momentum to carry into the next quarter. Growth and its associated costs need to be considered together.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">What to Say</div>
<div class="script-box">Before we extrapolate the annual gain, let’s compare the latest revenue with the costs at which it was earned. At Q4 costs, another $22 million would bring reported pre-provision earnings back to Q3 dollars.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Who''s Affected</div>
<p><strong>High impact:</strong> Investors with concentrated CIBC holdings or substantial Canadian bank exposure.</p>
<p><strong>Earnings sensitivity:</strong> Portfolios whose thesis assumes market appreciation translates cleanly into wealth margins.</p>
<p><strong>Monitoring:</strong> Readers following asset-gathering or compensation disclosure at Investor Day.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Action Checklist</div>
<div class="checklist-item">Review direct and fund-level exposure together.</div>
<div class="checklist-item">Keep sequential and annual comparisons in separate columns.</div>
<div class="checklist-item">Ask for organic fee-bearing balances, revenue mix and compensation explanations.</div>
<div class="checklist-item">Recalculate the revenue hurdle as expense guidance changes.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Follow-Up Email Template</div>
<div class="email-box" id="respond-email">
<strong>Subject:</strong> Reading CIBC’s wealth earnings<br><br>
Hi [Client Name],<br><br>
The segment’s annual income rose, while the latest quarter’s higher expenses exceeded its sequential revenue gain. We can revisit the earnings assumptions after Investor Day provides more detail.<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized investment advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copy email</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Client Profiles to Target</div>
<p><strong>Bank-sector investors:</strong> Shareholders comparing wealth growth and group credit trends across Canadian banks.</p>
<p><strong>Bank employees with employer equity:</strong> Prospects with a personal portfolio sensitive to one issuer.</p>
<p><strong>Income-oriented investors:</strong> People relying on banks both directly and through Canadian equity funds.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Opening Line</div>
<div class="script-box">Does your earnings thesis assume another market tailwind, or can it work at the reported cost base with flat wealth revenue?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Value Proposition</div>
<p>A short issuer and portfolio review can connect observable segment bridges to actual holdings and show where a thesis depends on a specific assumption about costs or fee revenue.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Discovery Questions</div>
<div class="checklist-item">What exposure is embedded in your funds as well as direct holdings?</div>
<div class="checklist-item">Which segment drives your thesis at today’s valuation?</div>
<div class="checklist-item">What expense assumption is built into your next-quarter comparison?</div>
<div class="checklist-item">Which Investor Day disclosure would make you update the thesis?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Prospecting Email Template</div>
<div class="email-box" id="prospect-email">
<strong>Subject:</strong> A revenue hurdle for CIBC Wealth<br><br>
Hi [Prospect Name],<br><br>
The latest wealth disclosures point to strong annual growth and a higher sequential cost base. I can share the calculation that links those facts and use it to review how much of your portfolio depends on Canadian bank earnings.<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized investment advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copy email</button>
</div>',
  '[{"value":"−$22M","label":"Sequential reported pre-provision change"},{"value":"−$1M","label":"Canadian revenue change"},{"value":"+$31M","label":"Non-interest expense change"},{"value":"$1.556B","label":"Revenue hurdle at Q4 expenses"}]',
  'market-176.jpg',
  'Illustrative photograph of a wealth office after hours. The quarter’s expense base sets the revenue hurdle even when Canadian revenue is flat.',
  3,
  '2026-12-03T09:58:28',
  'entity:cibc,theme:bank-earnings,theme:wealth-management,theme:operating-leverage',
  1,
  'CIBC, Q4 and fiscal 2026 results, Dec. 3, printed p. 6 (Restated segment comparatives, revenue lines, income and expenses, and annual management explanation.) https://www.cibc.com/content/dam/cibc-public-assets/about-cibc/investor-relations/pdfs/quarterly-results/2026/q426newsrelease-en.pdf#page=7; CIBC, Q3 2026 supplementary financial information, restated, p. 9 (Restated prior-period segment revenue.) https://www.cibc.com/content/dam/cibc-public-assets/about-cibc/investor-relations/pdfs/quarterly-results/2026/q326financials-restated-en.pdf#page=9; CIBC, Nov. 5 media advisory (Release and call schedule, Eastern time.) https://cibc.mediaroom.com/2026-11-05-Media-Advisory-CIBC-to-Announce-Fourth-Quarter-2026-Results-on-December-3,-2026; CIBC Investor Relations, 2026 events (Dec. 9 Investor Day schedule.) https://www.cibc.com/en/about-cibc/investor-relations.html'
);

