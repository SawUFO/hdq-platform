INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/02/alberta-bankruptcies-rose-while-consumer-insolvencies-fell',
  'behaviour',
  'article',
  'Alberta’s Bankruptcy Rate Jumped 21% as Fewer Adults Filed for Debt Relief',
  'Alberta posted the biggest increase in serious arrears in TransUnion’s provincial table. Its consumer insolvency rate still fell 1.8%, as fewer proposals offset a 20.6% increase in the bankruptcy rate.',
  '<ul>
<li><strong>Alberta led the deterioration.</strong><span> TransUnion reports a 12-basis-point rise in its 90-plus-day consumer delinquency rate, to a displayed 2.42%.</span></li>
<li><strong>Fewer Albertans filed per adult.</strong><span> Combined consumer proposals and bankruptcies fell 1.8% per 100,000 adults year over year.</span></li>
<li><strong>The two filing routes diverged.</strong><span> Alberta’s bankruptcy rate rose 20.6% while the proposal rate fell 5.1%.</span></li>
<li><strong>Saskatchewan’s rise was shorter-lived.</strong><span> Its combined filing rate rose 2.9% in the quarter but fell 1.6% over the trailing four quarters.</span></li>
<li><strong>The measures answer different questions.</strong><span> Arrears show late payments among credit-active consumers. Formal filings show the use of two legal debt-resolution routes.</span></li>
</ul>',
  '<p>Alberta had the country’s clearest deterioration in serious consumer arrears in the third quarter. Yet the rate at which adults sought formal debt relief fell. Hidden inside that falling total was a sharp rise in the rate of bankruptcy. The three readings can coexist, and their combination matters for anyone deciding when to ask a household about missed payments or whether it has already explored formal options.</p>
<p>TransUnion’s November industry report puts Alberta’s 90-plus-day delinquency rate at 2.42%, the highest provincial rate in its table. The bureau reports a rise of 12 basis points from a year earlier, based on figures more precise than the displayed percentages. Saskatchewan’s reported increase of 10 basis points was the next largest. At the national level, the rate moved only three basis points to 1.80%.</p>
<p>The Office of the Superintendent of Bankruptcy recorded 4,733 Alberta consumer insolvencies in Q3, eight fewer than a year earlier. Over the same period the province’s July population aged 18 and over grew to 4.03 million from 3.96 million. Using Statistics Canada’s September population vintage, HDQ calculates a decline from 119.6 to 117.5 filings per 100,000 adults. Alberta still had more filings per adult than Ontario, British Columbia or Saskatchewan in the quarter. Its rate was moving in the opposite direction from theirs.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #D0D0D0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">Alberta consumer filings per 100,000 adults</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">+20.6%</span>
<span style="font-size:13px;color:#4A5568;">Bankruptcy rate</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Q3 2026 vs. Q3 2025</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function(){
var _cs = document.currentScript;
var NS = "http://www.w3.org/2000/svg";
function el(tag, attrs, txt){ var e = document.createElementNS(NS, tag); for (var k in attrs) e.setAttribute(k, attrs[k]); if (txt !== undefined) e.textContent = txt; return e; }
var FF = "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif";
var svg = document.createElementNS(NS, "svg");
svg.setAttribute("viewBox","0 0 680 194");
svg.setAttribute("width","100%");
var W = 680, H = 194;
var margin = {left:163, right:24, top:18, bottom:46};
var PW = W - margin.left - margin.right, PH = H - margin.top - margin.bottom;
var MT = margin.top, FLOOR = MT + PH, RIGHT = margin.left + PW;
function T(x, y, s, a, fs, fill, fw){ var e = el("text", {x:x, y:y, "text-anchor":a, "font-size":fs, "font-family":FF, fill:fill}, s); if (fw) e.setAttribute("font-weight", fw); svg.appendChild(e); return e; }
function H2(x, y, s, a, fs, fill, fw){ var e = T(x, y, s, a, fs, fill, fw); e.setAttribute("stroke", "#FFFFFF"); e.setAttribute("stroke-width", "3"); e.setAttribute("paint-order", "stroke"); return e; }
function L(x1, y1, x2, y2, st, sw, da, op){ var a = {x1:x1, y1:y1, x2:x2, y2:y2, stroke:st, "stroke-width":sw}; if (da) a["stroke-dasharray"] = da; if (op) a["stroke-opacity"] = op; svg.appendChild(el("line", a)); }
function Rc(x, y, w, h, fill, op){ var a = {x:x, y:y, width:w, height:h, fill:fill}; if (op) a.opacity = op; svg.appendChild(el("rect", a)); }
function Pa(d, st, sw, da){ var a = {d:d, fill:"none", stroke:st, "stroke-width":sw, "stroke-linejoin":"round"}; if (da) a["stroke-dasharray"] = da; svg.appendChild(el("path", a)); }
function Fp(d, fill, op){ svg.appendChild(el("path", {d:d, fill:fill, opacity:op})); }
function Ci(x, y, r, fill){ svg.appendChild(el("circle", {cx:x, cy:y, r:r, fill:fill, stroke:"#FFFFFF", "stroke-width":1})); }
function grid(ticks, yp){ ticks.forEach(function(t){ L(margin.left, yp(t), RIGHT, yp(t), "#ECECEC", 0.5); }); }
function ylab(ticks, yp, f){ ticks.forEach(function(t){ T(margin.left - 6, yp(t) + 3, f(t), "end", 8.5, "#8B99AF"); }); }
function axes(){ L(margin.left, FLOOR, RIGHT, FLOOR, "#D0D0D0", 1); L(margin.left, MT, margin.left, FLOOR, "#D0D0D0", 1); }
function lw(s, fs){ return Math.ceil(s.length * fs * 0.68); }
function fmt(v){ return String(Math.round(v)).replace(/\B(?=(\d{3})+(?!\d))/g, ","); }
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 9 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#E8A825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 3, s, "middle", 9, "#111111", "700"); }
var points = [["Combined filings",-1.8],["Bankruptcies",20.6],["Proposals",-5.1]], ticks = [-10,0,10,20], colors = ["#1A3560","#8A3030","#1A3560"], suffix = "%";
var lo = -10, hi = 24, focal = 1;
var left = margin.left, end = 602, top = 26, bottom = H - 30;
var X = function(v) { return left + (v-lo)/(hi-lo)*(end-left); };
ticks.forEach(function(t) {
  L(X(t), top-11, X(t), bottom, t===0 ? "#4A5568" : "#D0D0D0", t===0 ? 0.9 : 0.55, null, t===0 ? 1 : 0.75);
  T(X(t),bottom+16,String(t)+suffix,"middle",10,"#56585B");
});
points.forEach(function(p,i){
  var y = top+15+i*42, v = p[1], endpoint = X(v), base = X(0), c = colors[i];
  T(left-12, y+4, p[0], "end", 11, "#4A5568", "600");
  Rc(Math.min(base, endpoint), y-5, Math.max(1,Math.abs(endpoint-base)), 10, c);
  var val=(v>0?"+":"")+(suffix==="%"?v.toFixed(1):String(v))+suffix;
  if(i===focal){
    var w = Math.max(36,Math.ceil(val.length*6)+12);
    var anchor = v < 0 ? endpoint-w-7 : endpoint+7;
    svg.appendChild(el("rect",{x:anchor,y:y-8,width:w,height:16,rx:3,fill:"#E8A825"}));
    T(anchor+w/2,y+3.5,val,"middle",10,"#222222","700");
  } else {
    T(v<0?endpoint-7:endpoint+7,y+3.5,val,v<0?"end":"start",10,"#4A5568","700");
  }
});
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">OSB Table 2 and Statistics Canada 17-10-0005-01 &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Year-over-year change in the filing rate by category. Each year uses its own July 1 adult population estimate.</p>

<h2>A flat total concealed 139 additional bankruptcies</h2>
<p>Bankruptcies accounted for 16.0% of Alberta’s consumer filings, up from 13.0% a year earlier. Applying the earlier mix to this quarter’s 4,733 filings would yield about 615 bankruptcies, roughly 140 fewer than the 755 observed. Ontario’s bankruptcy share rose from 19.2% to 21.5%, so the shift was not unique to Alberta. The distinctive Alberta result was the change in mix alongside a falling overall filing rate. The share is calculated among filings and does not assume that individuals switched from one route to the other.</p>
<p>Alberta recorded 755 consumer bankruptcies, up from 616, alongside 3,978 proposals, down from 4,125. The adult-adjusted bankruptcy rate climbed to 18.7 per 100,000 from 15.5. The proposal rate fell to 98.7 from 104.1. In the 12 months to September, Alberta’s total consumer filing rate fell 1.7% while its bankruptcy rate rose 15.7%. That second window makes the change in the Alberta filing mix harder to explain away as a single quarter.</p>
<p>Saskatchewan gives a useful check. Its rate of combined consumer filings rose from 93.6 to 96.3 per 100,000 adults in Q3. In the trailing year it fell from 373.9 to 367.9. Ontario and British Columbia had smaller serious-arrears moves than either Prairie province, yet their trailing-year consumer filing rates increased 8.1% and 10.2%, respectively. A decision based exclusively on the latest increase in credit delinquency would direct attention toward a different set of provinces from one based on sustained growth in formal cases.</p>
<h2>Two records, two points in a household’s financial life</h2>
<p>The denominator matters. TransUnion measures serious lateness for consumers with credit files in its coverage. The insolvency rates here divide statutory consumer filings by the adult resident population, including people who may have no active credit account. The two series cannot be divided to estimate the share of delinquent people who enter bankruptcy. Nor does the rising bankruptcy share tell us whether filing rules, asset and income differences, earlier arrears, access to advice or a change in household choice explains the shift. The records do not link households across the two systems.</p>
<p>An advisor who sees rising arrears and flat insolvency totals has good reason to ask earlier about which obligations are overdue and which next payment will be hard to make. A debt-resolution team allocating capacity has a separate question about whether to expect more proposals, more bankruptcies or both. Alberta’s own data show why the combined court-and-administrative count is too coarse for that second decision. The next comparison worth making is whether the increase in the bankruptcy share survives a further quarter of proposal and bankruptcy counts broken out separately.</p>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">What They&#x27;re Feeling</div>
<p>A client may see a missed payment as a private embarrassment and may have rolled one overdue bill into another. Start with the obligation they are least confident they can cover over the next 30 days.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">What to Say</div>
<div class="script-box">Let’s list the payments coming due and check which are already late. We can then decide whether a budgeting conversation or a referral would be more useful.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Who&#x27;s Affected</div>
<p><strong>Immediate review:</strong> Clients with recurring missed minimums or borrowing to pay essentials.</p>
<p><strong>Different decision:</strong> Practice teams reviewing whether contacts require budgeting support or a referral for statutory debt options.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Action Checklist</div>
<div class="checklist-item">Ask which accounts are behind and by how long.</div>
<div class="checklist-item">Identify the next dated shortfall and the essential costs due first.</div>
<div class="checklist-item">Document available income, required payments and any existing arrangements.</div>
<div class="checklist-item">When formal options are relevant, offer a Licensed Insolvency Trustee referral and set a follow-up date.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Follow-Up Email Template</div>
<div class="email-box" id="respond-email">
<strong>Subject:</strong> A review of your next payment dates<br><br>
Hi [Client Name],<br><br>
We can go through the obligations that are already late and the bills coming due in the next 30 days. A list of due dates and approximate amounts is enough to start. If you want to understand what a formal debt option involves, we can also identify a Licensed Insolvency Trustee to explain it.<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copy email</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Client Profiles to Target</div>
<p><strong>Variable-income households:</strong> Income dates and borrowing costs can be out of step.</p>
<p><strong>Households using credit for essentials:</strong> Minimum payments may hide mounting cash pressure.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Opening Line</div>
<div class="script-box">Would it help to map which amounts are actually overdue and which payments are at risk next?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Value Proposition</div>
<p>A dated cash map puts the first decision in view. If the case calls for formal options, a trustee can explain the eligibility and consequences independently.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Discovery Questions</div>
<div class="checklist-item">Which payment is most likely to be late next month?</div>
<div class="checklist-item">What has changed in monthly take-home cash?</div>
<div class="checklist-item">Are current payments reducing principal?</div>
<div class="checklist-item">Has anyone explained the difference between a proposal and bankruptcy in your circumstances?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Prospecting Email Template</div>
<div class="email-box" id="prospect-email">
<strong>Subject:</strong> A short cash-flow review<br><br>
Hi [Prospect Name],<br><br>
A regional filing statistic tells us little about one household. A quick inventory of payment dates and obligations can identify where help is needed first. If you would like, we can arrange a short call.<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copy email</button>
</div>',
  '[{"value":"12 bp","label":"Alberta serious-arrears increase"},{"value":"+20.6%","label":"Alberta Q3 bankruptcy rate"},{"value":"−5.1%","label":"Alberta Q3 proposal rate"},{"value":"−1.8%","label":"Alberta Q3 combined filing rate"}]',
  'behaviour-175.jpg',
  'Illustrative scene of a household credit conversation. Serious arrears and formal filings capture different stages of financial distress.',
  3,
  '2026-12-02T09:20:56',
  'entity:transunion,theme:consumer-credit,theme:insolvency,region:alberta,region:saskatchewan',
  1,
  'TransUnion, Q3 2026 Canada Industry Insights Report, Nov. 25, p. 6, consumer 90-plus DPD table; Office of the Superintendent of Bankruptcy, Insolvency Statistics in Canada, Q3 2026, Nov. 16, Table 2 consumer panel; Statistics Canada, 17-10-0005-01, September 2026 vintage, July 1 population by single age. Rates per 100,000 adults and relative movements are HDQ calculations.'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/02/same-tax-different-instalment-calendar-bill-c43',
  'tax',
  'article',
  'Same $9,000 Tax Bill, Three Cash-Flow Calendars Under Bill C-43',
  'A single lookback year could trigger four $2,250 payments for an Ontario taxpayer. An eligible business earner with the same tax history could hold on to that cash longer and face a $6,000 transfer at year-end.',
  '<ul>
<li><strong>The December 15 deadline still applies.</strong><span> The new individual instalment rules in Bill C-43 are proposed for 2028 onward.</span></li>
<li><strong>A $9,000 balance can require zero instalments.</strong><span> Outside Quebec, an individual with both lookback years at $7,500 or below could owe the full balance later.</span></li>
<li><strong>One higher lookback year changes the result.</strong><span> Under the current-year calculation baseline, $9,000 can require four payments of $2,250.</span></li>
<li><strong>An eligible business earner can consolidate.</strong><span> Two-thirds of $9,000 is $6,000 on December 31. The remaining $3,000 would be due on the balance-due date.</span></li>
<li><strong>The size of the transfer matters.</strong><span> A $6,000 December payment is 2.67 times the largest payment under the quarterly baseline.</span></li>
</ul>',
  '<p>Two Ontario clients can expect to owe the same $9,000 in net tax for 2028 and need radically different amounts available before year-end. The deciding figures could include net tax from 2026, the return many households will prepare next spring. A business owner whose main income qualifies would have another choice, and taking the longest deferral can produce the largest single payment of the year.</p>
<p>That is the cash consequence of two proposals in Bill C-43, introduced November 26. Clauses 60 and 61 would extend the December 31 instalment method to individuals whose primary source is business income and raise individual thresholds in 2028 to $7,500 outside Quebec and $4,500 for Quebec residents. The Quebec federal calculation has a different threshold because CRA does not collect Quebec provincial income tax. The examples below are for Ontario. The bill was at second reading as of the December 2 cutoff, and the ordinary December 15, 2026 deadline still operates under existing rules.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #D0D0D0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">Same 2028 net tax, three payment calendars</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">$6,000</span>
<span style="font-size:13px;color:#4A5568;">Single business instalment</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Ontario scenarios</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function(){
var _cs = document.currentScript;
var NS = "http://www.w3.org/2000/svg";
function el(tag, attrs, txt){ var e = document.createElementNS(NS, tag); for (var k in attrs) e.setAttribute(k, attrs[k]); if (txt !== undefined) e.textContent = txt; return e; }
var FF = "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif";
var svg = document.createElementNS(NS, "svg");
svg.setAttribute("viewBox","0 0 680 256");
svg.setAttribute("width","100%");
var W = 680, H = 256;
var margin = {left:70, right:24, top:18, bottom:46};
var PW = W - margin.left - margin.right, PH = H - margin.top - margin.bottom;
var MT = margin.top, FLOOR = MT + PH, RIGHT = margin.left + PW;
function T(x, y, s, a, fs, fill, fw){ var e = el("text", {x:x, y:y, "text-anchor":a, "font-size":fs, "font-family":FF, fill:fill}, s); if (fw) e.setAttribute("font-weight", fw); svg.appendChild(e); return e; }
function H2(x, y, s, a, fs, fill, fw){ var e = T(x, y, s, a, fs, fill, fw); e.setAttribute("stroke", "#FFFFFF"); e.setAttribute("stroke-width", "3"); e.setAttribute("paint-order", "stroke"); return e; }
function L(x1, y1, x2, y2, st, sw, da, op){ var a = {x1:x1, y1:y1, x2:x2, y2:y2, stroke:st, "stroke-width":sw}; if (da) a["stroke-dasharray"] = da; if (op) a["stroke-opacity"] = op; svg.appendChild(el("line", a)); }
function Rc(x, y, w, h, fill, op){ var a = {x:x, y:y, width:w, height:h, fill:fill}; if (op) a.opacity = op; svg.appendChild(el("rect", a)); }
function Pa(d, st, sw, da){ var a = {d:d, fill:"none", stroke:st, "stroke-width":sw, "stroke-linejoin":"round"}; if (da) a["stroke-dasharray"] = da; svg.appendChild(el("path", a)); }
function Fp(d, fill, op){ svg.appendChild(el("path", {d:d, fill:fill, opacity:op})); }
function Ci(x, y, r, fill){ svg.appendChild(el("circle", {cx:x, cy:y, r:r, fill:fill, stroke:"#FFFFFF", "stroke-width":1})); }
function grid(ticks, yp){ ticks.forEach(function(t){ L(margin.left, yp(t), RIGHT, yp(t), "#ECECEC", 0.5); }); }
function ylab(ticks, yp, f){ ticks.forEach(function(t){ T(margin.left - 6, yp(t) + 3, f(t), "end", 8.5, "#8B99AF"); }); }
function axes(){ L(margin.left, FLOOR, RIGHT, FLOOR, "#D0D0D0", 1); L(margin.left, MT, margin.left, FLOOR, "#D0D0D0", 1); }
function lw(s, fs){ return Math.ceil(s.length * fs * 0.68); }
function fmt(v){ return String(Math.round(v)).replace(/\B(?=(\d{3})+(?!\d))/g, ","); }
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 9 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#E8A825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 3, s, "middle", 9, "#111111", "700"); }
var labels=["Start","Mar 15","Jun 15","Sep 15","Dec 15","Dec 31"];
var data=[[[0,0,0,0,0,0],"#56585B","3 3"],[[0,2250,4500,6750,9000,9000],"#4A5568",null],[[0,0,0,0,0,6000],"#1A3560",null]], left=70,right=552,lo=30,hi=213;
var offsets=[0,74,166,258,349,365];
var X=function(i){return left+(right-left)*offsets[i]/365;},Y=function(y){return hi-(hi-lo)*y/9500;};
[0,2250,4500,6750,9000].forEach(function(v){
  L(left,Y(v),right,Y(v),"#D0D0D0",0.6);
  T(left-9,Y(v)+3,"$"+fmt(v),"end",10,"#56585B");
});
labels.forEach(function(l,i){T(X(i),hi+(i===5?34:19),l,"middle",10,"#56585B");});
data.forEach(function(p){
  var d="M"+X(0)+" "+Y(p[0][0]);
  p[0].slice(1).forEach(function(v,i){d+=" H"+X(i+1)+" V"+Y(v);});
  Pa(d,p[1],1.7,p[2]);
  Ci(right,Y(p[0][5]),3.4,p[1]);
});
T(right+10,Y(data[0][0][5])+3,"$0  No instalments","start",10,"#56585B");
T(right+10,Y(data[1][0][5])+3,"$9,000  Quarterly","start",10,"#4A5568","600");
var y=Y(data[2][0][5]);
svg.appendChild(el("rect",{x:right+8,y:y-8,width:48,height:16,rx:3,fill:"#E8A825"}));
T(right+32,y+3.5,"$6,000","middle",10,"#222222","700");
T(right+61,y+3.5,"Annual","start",10,"#1A3560","700");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Bill C-43 and CRA calculation methods &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Cumulative transfers at statutory instalment dates. All three examples assume $9,000 of 2028 net tax owing. Balance payments in 2029 and weekend adjustments are excluded.</p>

<h2>One dollar over the lookback line can change the calendar</h2>
<p>The threshold test for a typical non-farming, non-fishing Ontario individual has two parts. Net tax owing must exceed $7,500 in the current year and in at least one of the preceding two years. An Ontario retiree could have $9,000 of 2028 net tax owing, with $7,000 in 2026 and $7,400 in 2027. With both lookback amounts below the proposed threshold, there would be no 2028 instalments. The $9,000 would still be payable by the balance-due date.</p>
<p>Take a second retiree with the same 2028 and 2027 balances and $8,000 of net tax owing in 2026. That one higher lookback year satisfies the historical part of the test. With a defensible $9,000 current-year estimate and no other adjustment, the equal-quarter calculation means four $2,250 transfers in March, June, September and December. The CRA also offers prior-year and no-calculation methods, so other qualifying payment paths can produce a different actual schedule. Hold the calculation method constant when comparing the liquidity impact.</p>
<h2>December deferral concentrates the payment</h2>
<p>The biggest timing gap in the example opens after the December 15 quarterly deadline. At that point a taxpayer using the current-year quarterly calculation would have remitted $9,000. A taxpayer using the annual business method would still hold that entire amount until the annual transfer, then retain $3,000 until the balance-due date. Holding the funds is a timing benefit. The value depends on what the taxpayer can earn on the reserve or save in borrowing costs before each payment.</p>
<p>A third taxpayer has the same history as the second retiree and the same net tax owing, with business income as their primary source. Using the annual method and the current-year estimate would put $6,000 on the statutory December 31 date, with the remaining $3,000 due at the applicable balance date. Section 155 also has a preceding-year instalment-base calculation. Comparing the two current-year methods isolates the change in the schedule. December 31, 2028 falls on a Sunday. Under the CRA’s existing weekend and holiday policy, a payment received on the next business day would be on time. The elected schedule leaves more cash with the business through September. It also requires $3,750 more in a single transfer than the largest quarterly payment. If a late revision to projected income pushes net tax up from $9,000 to $12,000, the two-thirds payment rises from $6,000 to $8,000. The timing and uncertainty of client receipts then matter as much as the intended disbursement date.</p>
<p>The effect can be managed by reserving funds during the year. In a steady illustrative reserve schedule, setting aside $500 each month would cover the $6,000 December transfer, with the separate $3,000 balance still to be funded. A business that earns disproportionately in the summer could build that reserve when the revenue arrives. Waiting for cash receipts expected in December leaves the option vulnerable to a late invoice or a higher tax estimate. None of the three examples reduces the $9,000 liability.</p>
<p>For a year-end review, the concrete input to retain is the client’s actual 2026 net tax owing, alongside the projection for 2027. For a future business election, a second check belongs alongside the eligibility decision. Compare the date cash is expected with the date it has to leave, and run the amount again with a plausible higher profit estimate. The benefit of delaying the remittance depends on how the business funds it.</p>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">What They&#x27;re Feeling</div>
<p>A client may have heard that the December payment is being abolished or that a higher instalment threshold reduces the tax itself. Confirm which year they mean and whether the question is the obligation or the cash date.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">What to Say</div>
<div class="script-box">Let’s check your current December obligation first. For the 2028 proposal, we can model the same tax bill under different calendars and see which month needs the largest reserve.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Who&#x27;s Affected</div>
<p><strong>Current deadline:</strong> Individuals who already owe ordinary 2026 quarterly instalments.</p>
<p><strong>Future comparison:</strong> Self-employed clients with seasonal receipts and retirees with uneven taxable withdrawals.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Action Checklist</div>
<div class="checklist-item">Record the client’s current CRA calculation method and reminder dates.</div>
<div class="checklist-item">Preserve 2026 and 2027 net-tax-owing figures together.</div>
<div class="checklist-item">Confirm the main income source and province before modelling 2028.</div>
<div class="checklist-item">Stress a higher tax estimate and a late customer payment in the same month.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Follow-Up Email Template</div>
<div class="email-box" id="respond-email">
<strong>Subject:</strong> Your tax payment dates<br><br>
Hi [Client Name],<br><br>
For December 2026, we will use your current CRA instalment information. For 2028, I can prepare a separate scenario once we have your 2026 net tax figure and the timing of business receipts. We can then review the assumptions with your tax preparer.<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copy email</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Client Profiles to Target</div>
<p><strong>Seasonal operators:</strong> Possible December concentration of a business instalment.</p>
<p><strong>Retirees with uneven withdrawals:</strong> The two-year lookback can affect instalments even at the same projected balance.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Opening Line</div>
<div class="script-box">Which month is hardest to fund if your largest tax transfer falls close to a large expense?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Value Proposition</div>
<p>An instalment calendar grounded in actual cash receipts gives the client and tax preparer a common planning view.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Discovery Questions</div>
<div class="checklist-item">What was net tax owing in each available year?</div>
<div class="checklist-item">Which months generate most of your available cash?</div>
<div class="checklist-item">How sensitive is this year’s estimate to a single invoice?</div>
<div class="checklist-item">What amount stays set aside for the balance after the final instalment?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Prospecting Email Template</div>
<div class="email-box" id="prospect-email">
<strong>Subject:</strong> A payment calendar for irregular income<br><br>
Hi [Prospect Name],<br><br>
When tax withholding is incomplete, the size and date of a payment can be as important as the final tax bill. We can build a short cash calendar with the assumptions your tax preparer uses.<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copy email</button>
</div>',
  '[{"value":"$7,500","label":"Proposed threshold outside Quebec"},{"value":"$2,250","label":"Each quarterly instalment in example"},{"value":"$6,000","label":"Annual business instalment in example"},{"value":"$3,000","label":"Remaining business balance in example"}]',
  'tax-175.jpg',
  'Illustrative seasonal workshop. A business’s cash receipts can arrive on a different schedule from its tax instalments.',
  3,
  '2026-12-02T09:22:56',
  'entity:cra,theme:tax-instalments,theme:cash-flow,region:ontario',
  1,
  'Parliament of Canada, Bill C-43, first reading Nov. 26, 2026, clauses 60–62 and LEGISinfo; Finance Canada, Budget 2026, Nov. 5, Tax Measures, Instalment Payments for Individuals and Corporations; CRA, Required Tax Instalments for Individuals, 2026 due dates and calculation options. All dollar comparisons are HDQ scenarios for Ontario. Income Tax Act, s. 155(1)(a)–(b), current-year estimate and preceding instalment base.'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/02/alberta-diluent-import-receipts-fell-as-bitumen-rose',
  'economy',
  'article',
  'Alberta Bitumen Output Rose 9% as Imported Blending Inputs Fell 11%',
  'Alberta’s reported daily receipts of two imported blending inputs fell 11.2% as daily non-upgraded output rose 9.0%. The provincial supply data narrow the explanations for a decline that also features in Canada’s GDP report.',
  '<ul>
<li><strong>Imports added 0.299 percentage points.</strong><span> Statistics Canada estimates that falling real imports supported Q3 GDP growth, while lower exports subtracted 0.211 points.</span></li>
<li><strong>The physical inputs fell.</strong><span> Alberta’s reported imports of estimated diluent condensates and pentanes plus combined dropped to 47,546 cubic metres a day from 53,543.</span></li>
<li><strong>Non-upgraded output rose.</strong><span> Alberta’s average daily non-upgraded oil-sands output increased 9.0% between the second and third quarters.</span></li>
<li><strong>September maintenance was uneven.</strong><span> National synthetic crude production fell 20.7% from a year earlier while crude bitumen production rose 3.4%.</span></li>
<li><strong>No direct GDP conversion is available.</strong><span> Provincial physical receipts and national real import expenditure cover different boundaries and units.</span></li>
</ul>',
  '<p>Canada’s third-quarter GDP report says a drop in imports added almost three-tenths of a percentage point to growth. Part of the story was a decline in basic and industrial chemical imports, led by diluents. It is tempting to read that as a sign that the oil sands needed fewer blending inputs because they produced less bitumen. The relevant physical output series points the other way.</p>
<p>HDQ compared the Alberta Energy Regulator’s September-vintage monthly supply data for April through September. Two externally sourced receipts, condensate adjusted by the regulator to estimate diluent imports and a separate pentanes-plus line, came to 4.37 million cubic metres over the third quarter, versus 4.87 million in the second. Adjust for the extra day in Q3 and the combined daily volume fell 11.2%. Average daily non-upgraded oil-sands production rose 9.0% over the same window, to 367,139 cubic metres.</p>
<p>The contrast narrows the explanation. Imports can fall while non-upgraded output rises if supply is drawn from elsewhere, if blend requirements or timing change, or if the economy is recording import purchases and oil production at different points in the supply chain. A smaller unadjusted provincial input count alone cannot distinguish among them. It does rule out using a fall in quarter-average non-upgraded production as the simple explanation for the drop in those Alberta input receipts.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #D0D0D0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">Alberta blending inputs and oil-sands production</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">−11.2%</span>
<span style="font-size:13px;color:#4A5568;">Combined imported flows</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Q3 vs. Q2 2026</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function(){
var _cs = document.currentScript;
var NS = "http://www.w3.org/2000/svg";
function el(tag, attrs, txt){ var e = document.createElementNS(NS, tag); for (var k in attrs) e.setAttribute(k, attrs[k]); if (txt !== undefined) e.textContent = txt; return e; }
var FF = "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif";
var svg = document.createElementNS(NS, "svg");
svg.setAttribute("viewBox","0 0 680 278");
svg.setAttribute("width","100%");
var W = 680, H = 278;
var margin = {left:163, right:24, top:18, bottom:46};
var PW = W - margin.left - margin.right, PH = H - margin.top - margin.bottom;
var MT = margin.top, FLOOR = MT + PH, RIGHT = margin.left + PW;
function T(x, y, s, a, fs, fill, fw){ var e = el("text", {x:x, y:y, "text-anchor":a, "font-size":fs, "font-family":FF, fill:fill}, s); if (fw) e.setAttribute("font-weight", fw); svg.appendChild(e); return e; }
function H2(x, y, s, a, fs, fill, fw){ var e = T(x, y, s, a, fs, fill, fw); e.setAttribute("stroke", "#FFFFFF"); e.setAttribute("stroke-width", "3"); e.setAttribute("paint-order", "stroke"); return e; }
function L(x1, y1, x2, y2, st, sw, da, op){ var a = {x1:x1, y1:y1, x2:x2, y2:y2, stroke:st, "stroke-width":sw}; if (da) a["stroke-dasharray"] = da; if (op) a["stroke-opacity"] = op; svg.appendChild(el("line", a)); }
function Rc(x, y, w, h, fill, op){ var a = {x:x, y:y, width:w, height:h, fill:fill}; if (op) a.opacity = op; svg.appendChild(el("rect", a)); }
function Pa(d, st, sw, da){ var a = {d:d, fill:"none", stroke:st, "stroke-width":sw, "stroke-linejoin":"round"}; if (da) a["stroke-dasharray"] = da; svg.appendChild(el("path", a)); }
function Fp(d, fill, op){ svg.appendChild(el("path", {d:d, fill:fill, opacity:op})); }
function Ci(x, y, r, fill){ svg.appendChild(el("circle", {cx:x, cy:y, r:r, fill:fill, stroke:"#FFFFFF", "stroke-width":1})); }
function grid(ticks, yp){ ticks.forEach(function(t){ L(margin.left, yp(t), RIGHT, yp(t), "#ECECEC", 0.5); }); }
function ylab(ticks, yp, f){ ticks.forEach(function(t){ T(margin.left - 6, yp(t) + 3, f(t), "end", 8.5, "#8B99AF"); }); }
function axes(){ L(margin.left, FLOOR, RIGHT, FLOOR, "#D0D0D0", 1); L(margin.left, MT, margin.left, FLOOR, "#D0D0D0", 1); }
function lw(s, fs){ return Math.ceil(s.length * fs * 0.68); }
function fmt(v){ return String(Math.round(v)).replace(/\B(?=(\d{3})+(?!\d))/g, ","); }
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 9 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#E8A825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 3, s, "middle", 9, "#111111", "700"); }
var points = [["Condensate imports",-5.8],["Pentanes-plus imports",-23.5],["Combined imports",-11.2],["Non-upgraded output",9.0],["Upgraded output",-1.7]], ticks = [-25,-15,-5,0,5,10], colors = ["#8A3030","#8A3030","#8A3030","#397955","#8A3030"], suffix = "%";
var lo = -27, hi = 12, focal = 2;
var left = margin.left, end = 602, top = 26, bottom = H - 30;
var X = function(v) { return left + (v-lo)/(hi-lo)*(end-left); };
ticks.forEach(function(t) {
  L(X(t), top-11, X(t), bottom, t===0 ? "#4A5568" : "#D0D0D0", t===0 ? 0.9 : 0.55, null, t===0 ? 1 : 0.75);
  T(X(t),bottom+16,String(t)+suffix,"middle",10,"#56585B");
});
points.forEach(function(p,i){
  var y = top+15+i*42, v = p[1], endpoint = X(v), base = X(0), c = colors[i];
  T(left-12, y+4, p[0], "end", 11, "#4A5568", "600");
  Rc(Math.min(base, endpoint), y-5, Math.max(1,Math.abs(endpoint-base)), 10, c);
  var val=(v>0?"+":"")+(suffix==="%"?v.toFixed(1):String(v))+suffix;
  if(i===focal){
    var w = Math.max(36,Math.ceil(val.length*6)+12);
    var anchor = v < 0 ? endpoint-w-7 : endpoint+7;
    svg.appendChild(el("rect",{x:anchor,y:y-8,width:w,height:16,rx:3,fill:"#E8A825"}));
    T(anchor+w/2,y+3.5,val,"middle",10,"#222222","700");
  } else {
    T(v<0?endpoint-7:endpoint+7,y+3.5,val,v<0?"end":"start",10,"#4A5568","700");
  }
});
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Alberta Energy Regulator ST3, September release vintage &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Change in average cubic metres per day. Calendar-day normalization, no seasonal adjustment. Import receipts are two named AER streams.</p>

<h2>The quarter and the September slowdown describe different things</h2>
<p>Putting the two Alberta series on the same physical scale makes the divergence clearer. The province recorded 13.0 cubic metres of the two inbound streams for every 100 cubic metres of non-upgraded output in Q3, down from 15.9 in Q2. That is an 18.6% decline in the receipts-to-output ratio. The ratio compares two reported flows. It cannot measure the actual blending recipe, the share of production transported as diluted bitumen or changes in the inventory of those inputs.</p>
<p>Statistics Canada’s November 30 energy release documented fall maintenance at oil-sands facilities. National September synthetic crude output fell 20.7% from a year earlier, while crude bitumen output rose 3.4%. Much of the direct September production weakness was in synthetic crude. The Alberta quarter-on-quarter physical comparison, which is also unadjusted, reinforces the distinction. Upgraded output fell 1.7% per day from Q2 to Q3, even as non-upgraded output rose. Looking only at the September headline obscures both the difference between the products and the rest of the quarter.</p>
<p>The receipts bridge offers a check on one possible replacement source. AER’s Alberta condensate production measure was about flat on a daily basis, slipping 0.5%. Its plant and fractionation pentanes-plus lines together increased about 2,160 cubic metres per day, against a drop of about 6,000 in the two incoming receipt lines. Those series cannot be matched barrel for barrel with final blending demand. They show why it is premature to attribute the entire decline to a boom in local condensate production. The available stock line covers oil and equivalent products in aggregate and cannot pin down a draw of the specific blending streams.</p>
<h2>Keep the GDP contribution and the supply bridge separate</h2>
<p>StatCan reports that real imports fell 0.9%. The contribution to GDP was positive because imported purchases are subtracted in the expenditure calculation. Exports subtracted 0.211 percentage points. The two aggregate trade terms together therefore added about 0.088 points, while real GDP rose 0.5%. That arithmetic is for the entire trade account and includes merchandise and services. It says nothing about the precise share attributable to a litre of diluent.</p>
<p>The GDP release identifies diluents as the main driver within the basic and industrial chemicals category and lists falling aircraft and intermediate-metal imports plus offsetting increases elsewhere. It does not give a stand-alone diluent contribution in the published chart. The Alberta series measures flows into the province and is not a dollar-valued national customs or expenditure series. A defensible estimate of the diluent share of the GDP contribution would require a compatible national price-and-volume bridge. The release did not provide one.</p>
<p>For the next Canadian growth read, keep the published import contribution in the GDP bridge and treat non-upgraded and upgraded oil output as separate operational indicators. A rebound in purchases of blending inputs could trim the arithmetic support from net trade while accompanying firmer production. The third-quarter data make that combination plausible without making it a forecast.</p>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">What They&#x27;re Feeling</div>
<p>A client seeing lower imports and a September oil slowdown may assume both measure the same loss of demand. The distinction can matter for integrated producers, upstream-only companies and transport exposure.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">What to Say</div>
<div class="script-box">We can separate what added to the national GDP calculation from what happened to physical output. Alberta’s two imported input streams fell even as average daily non-upgraded production rose.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Who&#x27;s Affected</div>
<p><strong>Production-sensitive:</strong> Energy issuers with different mixes of raw bitumen and upgraded crude.</p>
<p><strong>Macro-sensitive:</strong> Balanced portfolios and businesses using headline GDP to plan for Canadian demand.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Action Checklist</div>
<div class="checklist-item">Identify whether the client’s operating exposure is to raw bitumen, synthetic crude or both.</div>
<div class="checklist-item">Distinguish quarter averages from September maintenance figures.</div>
<div class="checklist-item">Record the relevant release vintage and seasonal adjustment.</div>
<div class="checklist-item">Monitor matching input, output and export measures before revising the demand view.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Follow-Up Email Template</div>
<div class="email-box" id="respond-email">
<strong>Subject:</strong> The oil-sands detail inside Q3 GDP<br><br>
Hi [Client Name],<br><br>
The national GDP release and Alberta’s physical records measure different things. If energy exposures matter to your portfolio or business, we can review whether they are tied most directly to raw output, upgrading, or transportation.<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copy email</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Client Profiles to Target</div>
<p><strong>Energy-linked executives:</strong> Operating income and portfolio exposures may respond to different production streams.</p>
<p><strong>Cross-sector asset allocators:</strong> Imports can support measured GDP even when an industrial input stream falls.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Opening Line</div>
<div class="script-box">Which part of the energy supply chain actually drives the cash flow you are concerned about?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Value Proposition</div>
<p>Mapping exposures to an operating measure keeps the GDP contribution from being mistaken for the company’s sales or throughput.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Discovery Questions</div>
<div class="checklist-item">What production stream drives the largest exposure?</div>
<div class="checklist-item">Which maintenance windows are material?</div>
<div class="checklist-item">How sensitive is the position to imported blending costs?</div>
<div class="checklist-item">Which observations would change your next-quarter view?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Prospecting Email Template</div>
<div class="email-box" id="prospect-email">
<strong>Subject:</strong> A closer look at Canadian energy exposure<br><br>
Hi [Prospect Name],<br><br>
The latest trade and production records offer different readings. I can walk through how those measures line up with a portfolio or business risk you are tracking.<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copy email</button>
</div>',
  '[{"value":"+0.299 pp","label":"GDP contribution from lower imports"},{"value":"−11.2%","label":"Alberta imported input receipts per day"},{"value":"+9.0%","label":"Alberta non-upgraded output per day"},{"value":"−1.7%","label":"Alberta upgraded output per day"}]',
  'economy-175.jpg',
  'Illustrative oil-sands processing facility at dusk. The quarter’s changes in upgraded and non-upgraded production moved in different directions.',
  3,
  '2026-12-02T09:24:56',
  'entity:statistics-canada,entity:aer,theme:oil-sands,theme:real-gdp',
  1,
  'Statistics Canada, Nov. 30, 2026, GDP income and expenditure Q3 2026 (Chart 2 data table and trade discussion), and Energy Statistics, September 2026; Alberta Energy Regulator, ST3, September 2026 vintage, pp. 3–4, supply and disposition. HDQ sums selected physical months, divides by calendar days and compares period averages.'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/02/trailer-surtax-remission-platform-versus-van-imports',
  'geo',
  'article',
  'Canada’s Trailer Surtax Hits Two Markets With Very Different Options',
  'The U.S. supplied 97% of Canada’s platform trailer imports and 59% of van-type imports. Mexico gave van buyers a sizeable alternative import channel before December 1, when four trailer lines lost access to a broad form of surtax relief.',
  '<ul>
<li><strong>December 1 was the first exclusion date.</strong><span> Four trailer tariff items lost eligibility for Section 3 horizontal remission for imports on or after that date.</span></li>
<li><strong>The listed gross surtax is 25%.</strong><span> Eligible entry-specific remission can change the ultimate liability.</span></li>
<li><strong>U.S. origin supplied $680 million.</strong><span> The four affected items represented $857 million of global imports in the September-vintage January–September file.</span></li>
<li><strong>Commercial subclasses differed sharply.</strong><span> U.S. shares were 59% for van-type, 86% for lowbed and 97% for platform imports by customs value.</span></li>
<li><strong>The resulting $170 million is a historical stress benchmark.</strong><span> It applies 25% to all in-scope U.S.-origin imports in the sample. It is neither assessed duty nor a forecast.</span></li>
</ul>',
  '<p>The federal trailer exception that took effect December 1 removes a route to relief from the same gross surtax for four U.S.-origin tariff items. The industries that buy those trailers have sharply different histories of sourcing abroad. Canada already imported sizable volumes of commercial van-type trailers from outside the United States. The equivalent stream for platform trailers was much thinner.</p>
<p>HDQ extracted the four affected tariff items from Statistics Canada’s September-vintage customs import file. Between January and September, the United States supplied $680.0 million of the $856.6 million Canada imported under those items, or 79.4% by value. Below the eight-digit tariff lines, the commercial trailer codes reveal a much more useful breakdown. The United States supplied $178.6 million of the $302.8 million in van-type imports, or 59%. For platforms, it supplied $44.2 million out of $45.6 million, or 97%. Lowbeds fell in between at about 86%, with $10.2 million of $11.9 million imported from the United States.</p>
<p>These are import values, so they do not include Canadian-made sales or identify domestic spare production capacity. They establish the difference in existing non-U.S. import channels. Canada recorded $124.2 million in van-type imports from non-U.S. origins, compared with $1.4 million for platforms. The difference survives normalizing for the size of the two import markets. A buyer with a U.S.-origin platform on order would have far less evidence of an established alternative import stream at the same tariff-code level.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #D0D0D0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">U.S. share of Canada’s commercial trailer imports</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">96.8%</span>
<span style="font-size:13px;color:#4A5568;">Platform trailers</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Jan–Sep 2026</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function(){
var _cs = document.currentScript;
var NS = "http://www.w3.org/2000/svg";
function el(tag, attrs, txt){ var e = document.createElementNS(NS, tag); for (var k in attrs) e.setAttribute(k, attrs[k]); if (txt !== undefined) e.textContent = txt; return e; }
var FF = "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif";
var svg = document.createElementNS(NS, "svg");
svg.setAttribute("viewBox","0 0 680 222");
svg.setAttribute("width","100%");
var W = 680, H = 222;
var margin = {left:151, right:24, top:18, bottom:46};
var PW = W - margin.left - margin.right, PH = H - margin.top - margin.bottom;
var MT = margin.top, FLOOR = MT + PH, RIGHT = margin.left + PW;
function T(x, y, s, a, fs, fill, fw){ var e = el("text", {x:x, y:y, "text-anchor":a, "font-size":fs, "font-family":FF, fill:fill}, s); if (fw) e.setAttribute("font-weight", fw); svg.appendChild(e); return e; }
function H2(x, y, s, a, fs, fill, fw){ var e = T(x, y, s, a, fs, fill, fw); e.setAttribute("stroke", "#FFFFFF"); e.setAttribute("stroke-width", "3"); e.setAttribute("paint-order", "stroke"); return e; }
function L(x1, y1, x2, y2, st, sw, da, op){ var a = {x1:x1, y1:y1, x2:x2, y2:y2, stroke:st, "stroke-width":sw}; if (da) a["stroke-dasharray"] = da; if (op) a["stroke-opacity"] = op; svg.appendChild(el("line", a)); }
function Rc(x, y, w, h, fill, op){ var a = {x:x, y:y, width:w, height:h, fill:fill}; if (op) a.opacity = op; svg.appendChild(el("rect", a)); }
function Pa(d, st, sw, da){ var a = {d:d, fill:"none", stroke:st, "stroke-width":sw, "stroke-linejoin":"round"}; if (da) a["stroke-dasharray"] = da; svg.appendChild(el("path", a)); }
function Fp(d, fill, op){ svg.appendChild(el("path", {d:d, fill:fill, opacity:op})); }
function Ci(x, y, r, fill){ svg.appendChild(el("circle", {cx:x, cy:y, r:r, fill:fill, stroke:"#FFFFFF", "stroke-width":1})); }
function grid(ticks, yp){ ticks.forEach(function(t){ L(margin.left, yp(t), RIGHT, yp(t), "#ECECEC", 0.5); }); }
function ylab(ticks, yp, f){ ticks.forEach(function(t){ T(margin.left - 6, yp(t) + 3, f(t), "end", 8.5, "#8B99AF"); }); }
function axes(){ L(margin.left, FLOOR, RIGHT, FLOOR, "#D0D0D0", 1); L(margin.left, MT, margin.left, FLOOR, "#D0D0D0", 1); }
function lw(s, fs){ return Math.ceil(s.length * fs * 0.68); }
function fmt(v){ return String(Math.round(v)).replace(/\B(?=(\d{3})+(?!\d))/g, ","); }
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 9 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#E8A825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 3, s, "middle", 9, "#111111", "700"); }
var data=[["Van-type",59.0],["Other road trailers",82.7],["Lowbed",85.8],["Platform",96.8]],left=151,end=595,top=23,bottom=191;
var X=function(v){return left+(end-left)*v/100;};
[0,25,50,75,100].forEach(function(v){
  L(X(v),top,X(v),bottom,"#D0D0D0",0.7);
  T(X(v),bottom+18, v+"%","middle",10,"#56585B");
});
data.forEach(function(p,i){
  var y=46+i*38,x=X(p[1]);
  T(left-12,y+4,p[0],"end",11,"#4A5568","600");
  L(left,y,end,y,"#ECECEC",1.3);
  L(left,y,x,y,"#1A3560",1.8);
  Ci(x,y,4,"#1A3560");
  var v=p[1].toFixed(1)+"%";
  if(p[0]==="Platform"){
    svg.appendChild(el("rect",{x:x+7,y:y-8,width:44,height:16,rx:3,fill:"#E8A825"}));
    T(x+29,y+3.5,v,"middle",10,"#222222","700");
  } else {
    T(x+8,y+3.5,v,"start",10,"#4A5568","700");
  }
});
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Statistics Canada CIMT, September 2026 vintage &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Share of Canadian customs import value by origin for subclasses of item 8716.39.30. Domestic sales are outside this denominator.</p>

<h2>Start with the entry, then trace what could change the cash draw</h2>
<p>The November order amending the U.S. Surtax Remission Order incorporates Finance’s Schedule 7. The date condition requires listed goods using Section 3 remission to be imported before the date shown. For the four trailer lines, that means an entry imported on December 1 or later cannot use that horizontal route. An earlier purchase order alone does not move the import date. As Traverse Analysis pointed out when the change was announced, the broader extension of Section 3 relief did not extend this deadline for the listed trailers.</p>
<p>The 2026 counter-tariff schedule puts all four lines at 25% of value for duty for covered U.S.-origin goods. Classification and origin come first. A trailer sold by a U.S. dealer can present a different question from a trailer of U.S. origin. Then there is eligibility under any separate remission route. The existence of a targeted remission provision elsewhere in the order does not establish that a particular purchaser qualifies or when a refund would be recovered.</p>
<p>If the entire January–September U.S. import base were assessed at 25% without relief, the arithmetic amounts to $170.0 million. This is a gross sensitivity on a historical base. Part of that base predates the September surtax and all of it predates the December exclusion, so the result cannot stand in for a duty bill. At the entry level, a covered trailer on a $120,000 value for duty would present a $30,000 gross surtax before other relief, financing effects or changes to the order. That figure is a straightforward cash buffer to test on the actual landed-cost schedule.</p>
<h2>Domestic supply remains a separate test</h2>
<p>Nearly all of the $124.2 million in non-U.S. van-type imports came from Mexico: $124.1 million, or 41.0% of total Canadian imports in that subclass. Mexico supplied only $0.89 million of platforms and Germany $0.52 million. Together those two countries represented 3.1% of the platform import market. The sourcing contrast therefore reflects a large, established Mexican van channel. It cannot establish how much spare capacity that channel had or whether its units can replace a particular order.</p>
<p>A Canadian manufacturer’s catalogue offers evidence that a category can be made in Canada. Specifications, axle spacing, payload and delivery windows determine whether a model can replace a booked unit, and the factory of origin matters when a manufacturer operates on both sides of the border. Available customs data do not value those compatibility constraints or show whether a buyer can get a matching delivery slot.</p>
<p>The import-history comparison is therefore most useful as a way to prioritize procurement reviews. Start with the coded entry and any proven relief. Then ask, for the equipment most reliant on U.S. import channels, which physical specification rules out substitutes and what an alternative can deliver by the date the work is scheduled to begin.</p>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">What They&#x27;re Feeling</div>
<p>Fleet clients may have placed orders before December and budgeted for the original landed cost. Manufacturers may know the quoted price without knowing the customs value or origin used for a broker’s entry.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">What to Say</div>
<div class="script-box">Let’s ask for the tariff item, country of origin, import date and value for duty on each open order. That gives us a defensible gross cash estimate and tells us which orders need a second sourcing quote.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Who&#x27;s Affected</div>
<p><strong>Immediate exposure:</strong> Importers with covered U.S.-origin units entering after the cutoff and no identified alternative remission.</p>
<p><strong>Sourcing comparison:</strong> Fleet operators seeking like-for-like platforms, vans or lowbeds.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Action Checklist</div>
<div class="checklist-item">Collect contract terms, import records and the broker’s classification.</div>
<div class="checklist-item">Check origin and date against the applicable schedules.</div>
<div class="checklist-item">Build working-capital sensitivity at gross surtax and separately track verified relief.</div>
<div class="checklist-item">Check substitute specifications, capacity, delivery and installation before scheduling work.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Follow-Up Email Template</div>
<div class="email-box" id="respond-email">
<strong>Subject:</strong> Confirming the landed cost on trailer orders<br><br>
Hi [Client Name],<br><br>
For the open trailer orders, please gather the broker’s tariff classification, country of origin, expected entry date and value for duty. We can test cash requirements while your broker verifies any remaining relief.<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copy email</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Client Profiles to Target</div>
<p><strong>Fleet operators:</strong> Timing and gross surtax can affect the same capital budget.</p>
<p><strong>Cross-border dealers:</strong> Origin, classification and the route to remission vary across inventory.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Opening Line</div>
<div class="script-box">If a unit is due this month, which number in your cash plan comes from the customs entry and which still comes from the quotation?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Value Proposition</div>
<p>Testing the landed-cost bridge by order separates the contingency amount from a hoped-for sourcing or remission outcome.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Discovery Questions</div>
<div class="checklist-item">Which units were due before December and were delayed?</div>
<div class="checklist-item">What does the broker expect at entry?</div>
<div class="checklist-item">Which specs rule out a locally available unit?</div>
<div class="checklist-item">Could a changed delivery date trigger other costs?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Prospecting Email Template</div>
<div class="email-box" id="prospect-email">
<strong>Subject:</strong> Trailer orders and your cash forecast<br><br>
Hi [Prospect Name],<br><br>
The latest cutoff can change the cash required on an open order. A short review of the expected entry records and alternatives can give you a clearer working-capital range.<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copy email</button>
</div>',
  '[{"value":"25%","label":"Listed gross U.S. surtax"},{"value":"$680.0M","label":"Covered U.S. imports, Jan–Sep"},{"value":"97%","label":"U.S. share of platform imports"},{"value":"59%","label":"U.S. share of van-type imports"}]',
  'geo-175.jpg',
  'Illustrative commercial flatdeck trailer. Platforms and van-type trailers fall under the same road-trailer tariff item, with very different import mixes.',
  3,
  '2026-12-02T09:26:56',
  'entity:cbsa,theme:counter-tariffs,theme:trailers,theme:working-capital',
  1,
  'Canada Gazette, SOR/2026-235, Nov. 18, 2026, amended section 5(b); Finance Canada, Consolidated List of Remission on U.S. Surtaxes, version 1, Schedule 7 items 15–18, and September 8 counter-tariff list; Statistics Canada, CIMT imports ZIP, September 2026 vintage, ODPFN014_202609N.csv, codes 87163910/20/30/90, all covered 10-digit subclasses and origins; CBSA 2026 Customs Tariff, Chapter 87; Traverse Analysis, November 2026, cutoff analysis; Manac, flatbed catalogue and manufacturing overview. HDQ sums customs import values and models gross exposure.'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/02/scotiabank-bmo-credit-provision-ranking-reverses-in-canada',
  'market',
  'article',
  'Scotiabank Led on Lower Impaired Provisions. In Canada, BMO Led.',
  'Scotiabank’s group provision on impaired loans fell twice as much as BMO’s in the fourth quarter. BMO had the bigger Canadian decline, and the full-year Canadian results put the banks on opposite sides of zero.',
  '<ul>
<li><strong>Both banks reported lower group provisions.</strong><span> BMO declined to $718 million from $755 million. Scotiabank declined to $991 million from $1.113 billion.</span></li>
<li><strong>Impaired loans explain most of the group change.</strong><span> BMO’s impaired provision fell $55 million and Scotiabank’s fell $110 million.</span></li>
<li><strong>The reported Canadian ranking reversed.</strong><span> BMO’s Canadian impaired provision fell $69 million versus $8 million at Scotiabank.</span></li>
<li><strong>Scotiabank’s international shift exceeded the group gain.</strong><span> International impaired provisions fell $168 million, with divestitures and lower corporate provisions both cited.</span></li>
<li><strong>BMO’s U.S. impaired provision increased.</strong><span> The U.S. Personal and Commercial Banking provision increased $35 million, tempering the Canadian read-through.</span></li>
</ul>',
  '<p>Scotiabank showed the bigger year-over-year reduction in group impaired credit provisions this morning. BMO showed the bigger reduction in Canadian Banking. The ranking changes because the two reported provision declines arose in different businesses, and both banks still have portfolios moving the other way.</p>
<p>Scotiabank’s fourth-quarter provision on impaired loans fell $110 million, to $932 million. BMO’s fell $55 million, to $695 million. The bank with the larger decline at group level looked like the stronger credit improver on that measure alone. On the closest disclosed domestic reporting segments, BMO’s impaired provisions fell to $427 million from $496 million, a $69 million reduction. Scotiabank’s Canadian Banking impaired provision fell to $464 million from $472 million, an $8 million reduction. This is a comparison of reported movements by segment, not a match of borrower pools or lending mix.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #D0D0D0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">Impaired credit provisions by reporting perimeter</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">$61M</span>
<span style="font-size:13px;color:#4A5568;">BMO’s larger decline in Canada</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Q4 2026 vs. Q4 2025</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function(){
var _cs = document.currentScript;
var NS = "http://www.w3.org/2000/svg";
function el(tag, attrs, txt){ var e = document.createElementNS(NS, tag); for (var k in attrs) e.setAttribute(k, attrs[k]); if (txt !== undefined) e.textContent = txt; return e; }
var FF = "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif";
var svg = document.createElementNS(NS, "svg");
svg.setAttribute("viewBox","0 0 680 236");
svg.setAttribute("width","100%");
var W = 680, H = 236;
var margin = {left:163, right:24, top:18, bottom:46};
var PW = W - margin.left - margin.right, PH = H - margin.top - margin.bottom;
var MT = margin.top, FLOOR = MT + PH, RIGHT = margin.left + PW;
function T(x, y, s, a, fs, fill, fw){ var e = el("text", {x:x, y:y, "text-anchor":a, "font-size":fs, "font-family":FF, fill:fill}, s); if (fw) e.setAttribute("font-weight", fw); svg.appendChild(e); return e; }
function H2(x, y, s, a, fs, fill, fw){ var e = T(x, y, s, a, fs, fill, fw); e.setAttribute("stroke", "#FFFFFF"); e.setAttribute("stroke-width", "3"); e.setAttribute("paint-order", "stroke"); return e; }
function L(x1, y1, x2, y2, st, sw, da, op){ var a = {x1:x1, y1:y1, x2:x2, y2:y2, stroke:st, "stroke-width":sw}; if (da) a["stroke-dasharray"] = da; if (op) a["stroke-opacity"] = op; svg.appendChild(el("line", a)); }
function Rc(x, y, w, h, fill, op){ var a = {x:x, y:y, width:w, height:h, fill:fill}; if (op) a.opacity = op; svg.appendChild(el("rect", a)); }
function Pa(d, st, sw, da){ var a = {d:d, fill:"none", stroke:st, "stroke-width":sw, "stroke-linejoin":"round"}; if (da) a["stroke-dasharray"] = da; svg.appendChild(el("path", a)); }
function Fp(d, fill, op){ svg.appendChild(el("path", {d:d, fill:fill, opacity:op})); }
function Ci(x, y, r, fill){ svg.appendChild(el("circle", {cx:x, cy:y, r:r, fill:fill, stroke:"#FFFFFF", "stroke-width":1})); }
function grid(ticks, yp){ ticks.forEach(function(t){ L(margin.left, yp(t), RIGHT, yp(t), "#ECECEC", 0.5); }); }
function ylab(ticks, yp, f){ ticks.forEach(function(t){ T(margin.left - 6, yp(t) + 3, f(t), "end", 8.5, "#8B99AF"); }); }
function axes(){ L(margin.left, FLOOR, RIGHT, FLOOR, "#D0D0D0", 1); L(margin.left, MT, margin.left, FLOOR, "#D0D0D0", 1); }
function lw(s, fs){ return Math.ceil(s.length * fs * 0.68); }
function fmt(v){ return String(Math.round(v)).replace(/\B(?=(\d{3})+(?!\d))/g, ","); }
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 9 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#E8A825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 3, s, "middle", 9, "#111111", "700"); }
var points = [["Scotiabank Group",-110],["BMO Group",-55],["Scotiabank Canada",-8],["BMO Canada",-69]], ticks = [-120,-90,-60,-30,0], colors = ["#1A3560","#4A5568","#1A3560","#4A5568"], suffix = "";
var lo = -123, hi = 4, focal = 3;
var left = margin.left, end = 602, top = 26, bottom = H - 30;
var X = function(v) { return left + (v-lo)/(hi-lo)*(end-left); };
ticks.forEach(function(t) {
  L(X(t), top-11, X(t), bottom, t===0 ? "#4A5568" : "#D0D0D0", t===0 ? 0.9 : 0.55, null, t===0 ? 1 : 0.75);
  T(X(t),bottom+16,String(t)+suffix,"middle",10,"#56585B");
});
points.forEach(function(p,i){
  var y = top+15+i*42, v = p[1], endpoint = X(v), base = X(0), c = colors[i];
  T(left-12, y+4, p[0], "end", 11, "#4A5568", "600");
  Rc(Math.min(base, endpoint), y-5, Math.max(1,Math.abs(endpoint-base)), 10, c);
  var val=(v>0?"+":"")+(suffix==="%"?v.toFixed(1):String(v))+suffix;
  if(i===focal){
    var w = Math.max(36,Math.ceil(val.length*6)+12);
    var anchor = v < 0 ? endpoint-w-7 : endpoint+7;
    svg.appendChild(el("rect",{x:anchor,y:y-8,width:w,height:16,rx:3,fill:"#E8A825"}));
    T(anchor+w/2,y+3.5,val,"middle",10,"#222222","700");
  } else {
    T(v<0?endpoint-7:endpoint+7,y+3.5,val,v<0?"end":"start",10,"#4A5568","700");
  }
});
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">BMO and Scotiabank Q4 2026 earnings releases &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Year-over-year changes in Canadian dollars, millions. A negative value is a lower provision. Canadian segments have different lending mixes.</p>

<h2>Scotiabank’s international improvement was larger than the group total</h2>
<p>Scotiabank identifies divested operations as the main reason for the group’s impaired provision decline, with higher corporate provisions partly offsetting the effect. Its International Banking segment recorded a $168 million drop in impaired provisions to $428 million. The international disclosure credits divested operations and lower provisions in that segment’s corporate portfolio. The group and international explanations are compatible because their reporting perimeters differ. The segment’s $168 million decline exceeded the group reduction by $58 million. That difference is the combined net offset across all other reported group components, not the isolated effect of divestitures.</p>
<p>There is some evidence of improvement outside that disposal comparison. Against the immediately previous quarter, Scotiabank attributed a $70 million decline in International Banking impaired provisions mainly to lower corporate provisions. A one-quarter comparison helps locate the change without offering a clean year-over-year retained-book bridge. It cannot tell the analyst what the missing loans would have contributed to this year’s provisions or whether a few large exposures moved the number.</p>
<h2>BMO’s Canadian commercial result had a counterweight in the U.S.</h2>
<p>The full fiscal year puts a harder test to the quarterly decline. BMO’s Canadian impaired provision fell $104 million to $1.848 billion in fiscal 2026. Scotiabank’s rose $105 million to $1.999 billion. Scotiabank’s domestic provision on performing loans fell $312 million, more than offsetting that increase and leaving total Canadian provisions down $207 million. The lower Canadian expense at Scotiabank therefore came with higher full-year impaired provisions, even though its fourth-quarter impaired charge was lower.</p>
<p>BMO attributes its Canadian impaired reduction primarily to commercial banking. Its U.S. Personal and Commercial Banking impaired provision increased to $244 million from $209 million. The U.S. move absorbed about half the Canadian reduction before other segments entered the group bridge.</p>
<p>The distinction between impaired and performing loans matters even within Canada. BMO’s reported Canadian performing provision fell $120 million and Scotiabank’s fell $49 million, in the latter case moving from a positive $22 million provision to a $27 million net reversal. At group level, BMO’s performing provision actually rose to $23 million from $5 million. Scotiabank’s fell $12 million to $59 million. Performing provisions can move with economic assumptions, credit migration and loan growth. A lower expense on performing loans and an improvement in the state of already impaired borrowers therefore require separate evidence.</p>
<p>For a sense of scale, BMO’s group impaired provision ratio fell from 44 to 39 basis points, while Scotiabank’s fell from 54 to 48. This preserves the Scotiabank group lead in year-over-year ratio improvement by one basis point, with both ratios measured against each bank’s own loans. That small difference and the sizeable divergence by geography argue against treating the aggregate result as a broad, repeatable peer advantage.</p>
<p>For an earnings model, the cleanest carry-forward is a geographical and accounting breakdown alongside the headline provision. Identify changes from portfolio exits, follow impaired formation and write-offs on comparable balances, and distinguish a temporarily smaller expense from a sustainably healthier book. These releases establish a Canada-versus-group reversal. They do not establish either bank’s like-for-like retained portfolio improvement to the dollar.</p>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">What They&#x27;re Feeling</div>
<p>Clients may see stronger bank earnings and expect lower provisions to apply across the entire sector. Shareholders with similar weights in two banks can have different underlying geographic and credit exposures.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">What to Say</div>
<div class="script-box">The group numbers tell you about earnings. The segment results tell you where provision expense moved. For these two banks, Canada reverses the group ranking.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Who&#x27;s Affected</div>
<p><strong>Equity portfolios:</strong> Bank-heavy Canadian allocations assessed mainly through headline earnings.</p>
<p><strong>Credit portfolios:</strong> Holdings exposed to different domestic and foreign commercial loan books.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Action Checklist</div>
<div class="checklist-item">Bridge group performing and impaired provisions separately.</div>
<div class="checklist-item">Record which movements management attributes to an exited portfolio or model assumptions.</div>
<div class="checklist-item">Check Canadian commercial, U.S. and International segments independently.</div>
<div class="checklist-item">Seek comparable loan balances, new formations and write-offs before extrapolating.</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Follow-Up Email Template</div>
<div class="email-box" id="respond-email">
<strong>Subject:</strong> Where the credit improvement showed up<br><br>
Hi [Client Name],<br><br>
The latest reports show smaller group provisions at both banks. The Canadian impaired-provision comparison points in a different direction from the group comparison. We can review how those exposures show up in your portfolio.<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''respond-email'', this)">Copy email</button>
</div>',
  '<div class="toolkit-section">
<div class="toolkit-section-label">Client Profiles to Target</div>
<p><strong>Owners of concentrated Canadian bank shares:</strong> Headline earnings can mask the sources of credit expense.</p>
<p><strong>Institutional income allocators:</strong> Segment results help identify exposures that are moving in different directions.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Opening Line</div>
<div class="script-box">Are your bank holdings diversified across credit exposure as well as across ticker symbols?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Value Proposition</div>
<p>Comparing the operating books helps locate repeatable changes and earnings effects driven by disposals or model shifts.</p>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Discovery Questions</div>
<div class="checklist-item">What share of the portfolio depends on Canadian bank earnings?</div>
<div class="checklist-item">Which geography matters most to the exposure?</div>
<div class="checklist-item">What is already in your provision assumptions?</div>
<div class="checklist-item">Would a reversal in U.S. commercial credit change the portfolio view?</div>
</div>
<div class="toolkit-section">
<div class="toolkit-section-label">Prospecting Email Template</div>
<div class="email-box" id="prospect-email">
<strong>Subject:</strong> Reading bank credit beyond the headlines<br><br>
Hi [Prospect Name],<br><br>
Two banks can both report lower provision expense for very different reasons. I can walk through the reported segment changes and how they relate to the exposures you are monitoring.<br><br>
[Your Name]<br><br>
<em>This communication is for educational purposes only and does not constitute personalized advice.</em>
</div>
<button class="btn-copy" onclick="copyEmail(''prospect-email'', this)">Copy email</button>
</div>',
  '[{"value":"−$110M","label":"Scotiabank group impaired PCL"},{"value":"−$55M","label":"BMO group impaired PCL"},{"value":"−$69M","label":"BMO Canada impaired PCL"},{"value":"−$8M","label":"Scotiabank Canada impaired PCL"}]',
  'market-175.jpg',
  'Illustrative bank deposit hatch. Fourth-quarter credit expenses at the two banks tell different stories across their operating segments.',
  3,
  '2026-12-02T09:28:56',
  'entity:bmo,entity:scotiabank,theme:credit-provisions,theme:bank-earnings',
  1,
  'BMO Financial Group, Q4 and fiscal 2026 release, Dec. 2, 2026, consolidated, Canadian P&C and U.S. P&C provision tables; Scotiabank, Q4 2026 release, consolidated, Canadian Banking and International Banking provision tables and credit commentary. HDQ bridges year-over-year reported changes in CAD millions and compares segments within their disclosed reporting boundaries. Scotiabank 2026 Annual Report, MD&A table T16, and BMO earnings release, table 7, for full-year domestic stage 3 and performing provisions.'
);
