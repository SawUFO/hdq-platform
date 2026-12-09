INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/09/cheaper-fund-higher-dollar-expense-report',
  'behaviour',
  'article',
  'A Cheaper Fund Can Still Show a Higher Dollar Cost on the Annual Report',
  'The first enhanced cost report follows the money through the year. In one December-switch example, a pre-switch balance above about $107,350 is enough to lift reported fund expenses above the old $1,200 benchmark.',
  '<p>Two investors can end December with the same $100,000 holding in the same lower-cost fund and see annual fund expenses of about $1,119 and $1,339. In HDQ’s illustration, the difference comes from the balances they carried before the switch. That is the first number to reconstruct when the new 2026 report seems to contradict a fee reduction.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>A client moves from a fund with a 1.20% expense ratio to one with a 0.25% ratio on December 1. Both cost assumptions are annualized. The account ends the year with $100,000 in the new fund. At that balance and ratio, the new fund would cost about $250 over a full year. The annual fund expense line on the first enhanced report could still come in above the $1,200 that the old fund would have cost on $100,000 for a full year.</p>
<p>The Canadian Investment Regulatory Organization’s implementation bulletin says the first enhanced annual reports cover the year ending December 31, 2026. Its fund-expense definition follows the positions held through the year, with provisions for reasonable approximations. The fund expenses are built into fund returns. A dollar amount on the report makes those costs more visible and can be read alongside separately reported charges. The combined figure has a broader scope than the fund expense line used in this example.</p>
<h2>What happened before December matters</h2>
<p>HDQ held December at 31 days, $100,000 and an annualized fund expense ratio of 0.25%. It varied only the average amount held in the old fund over the first 334 days. At $100,000 throughout those days, the full-year fund expense comes to about $1,119. At $120,000 before a withdrawal and switch at the start of December, it comes to about $1,339. Both accounts finish at $100,000 in the same fund. Keeping all balances constant, the cheaper rate lowers expenses for every day it applies.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">The past balance can reverse the expense comparison</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">$1,200</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">Fund expenses · CAD</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function(){
var _cs = document.currentScript;
var NS = "http://www.w3.org/2000/svg";
function el(tag, attrs, txt){ var e = document.createElementNS(NS, tag); for (var k in attrs) e.setAttribute(k, attrs[k]); if (txt !== undefined) e.textContent = txt; return e; }
var FF = "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif";
var svg = document.createElementNS(NS, "svg");
svg.setAttribute("viewBox","0 0 680 300");
svg.setAttribute("width","100%");
var W = 680, H = 300;
var margin = {left:70, right:24, top:18, bottom:46};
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
var navy = "#1A3560", neutral = "#4A5568", green = "#397955", red = "#8A3030";
var muted = "#56585B", paleGreen = "#F0F6F0", paleRed = "#FCF5F4";
var gridGrey = "#D0D0D0";
function pos(v, min, max){return FLOOR-(v-min)*PH/(max-min);}
function across(v, min, max){return margin.left+(v-min)*PW/(max-min);}
function axisLabel(x,y,label){T(x,y,label,"middle",14,muted);}
function horizontal(ticks,y,formatter){ticks.forEach(function(v){
  L(margin.left,y(v),RIGHT,y(v),gridGrey,0.7);
  T(margin.left-9,y(v)+5,formatter(v),"end",13,muted);
});}

var d={"balances":[90000,100000,110000,120000],"expense":[1009.51,1119.32,1229.12,1338.93],"benchmark":1200,"after_switch_days":31,"before_switch_days":334,"year_end_balance":100000,"old_ratio":0.012,"new_ratio":0.0025,"crossing":107347.80439121756};

var x = function(v){return across(v,88000,124000);};
var y = function(v){return pos(v,900,1450);};
horizontal([900,1050,1200,1350],y,function(v){return "$"+fmt(v);});
L(margin.left,y(d.benchmark),RIGHT,y(d.benchmark),neutral,1, "5 4");
H2(margin.left+9,y(d.benchmark)-12,"Old fund at $100,000 all year","start",13,neutral,"600");
var pts=d.balances.map(function(v,i){return [x(v),y(d.expense[i])];});
Pa(pts.map(function(p,i){return (i?"L":"M")+p[0]+","+p[1];}).join(" "),navy,1.8);
pts.forEach(function(p,i){
 Ci(p[0],p[1],5,navy);
 H2(p[0],p[1]+(i<2?23:-13),"$"+fmt(d.expense[i]),"middle",14,navy,"700");
 axisLabel(p[0],FLOOR+23,"$"+fmt(d.balances[i]/1000)+"k");
});
var cross=x(d.crossing);
L(cross,y(d.benchmark),cross,FLOOR,neutral,.8,"3 4");
Ci(cross,y(d.benchmark),5,navy);
pill(cross,y(d.benchmark),"$107,348",19);
axisLabel((margin.left+RIGHT)/2,FLOOR+42,"Average value held before the switch");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">CIRO rules and HDQ illustrative calculation &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">All scenarios use the same C$100,000 December balance and 0.25% fund expense ratio after a December 1 switch.</p>

<p>The crossing point is about $107,348. Above that average pre-switch balance, the 334 days at 1.20% plus December’s lower cost exceed the $1,200 benchmark. That figure is a property of this example. An earlier switch, a different fee gap or different balances changes the threshold. The calculation prorates fixed ratios across 365 days and omits separate dealer charges, spreads, taxes and market-driven changes within each period. It cannot predict the approximations a specific dealer will use.</p>
<p>The cleanest way to isolate the fee decision is to replay the same balance history at the old expense ratio. In the $120,000 example, keeping the 1.20% ratio on the $100,000 December balance would put full-year expenses near $1,420. The switch saves about $81 during the 31 days it applies, even though the resulting $1,339 remains above the separate $1,200 constant-balance benchmark. Both comparisons can be correct because they answer different questions.</p>
<h2>Two figures for the review conversation</h2>
<p>The first check is historical. Match the report period, trade date and balance history, then ask which part of the change came from the amount invested, how long it sat in each fund, and the fund’s expense ratio. A transfer between dealers can introduce two reporting periods; the dated records matter if the client has to reconstruct the whole year. Looking only at the position on December 31 loses the exposure that generated most of the expense in this example.</p>
<p>The second check is forward-looking. Apply the current fund expense ratio to a consistent balance and show separately any recurring account or advice charge. The $250 figure here is a run-rate illustration at an unchanged balance and ratio. As <em>Investment Executive</em> explains, the annual report also leaves out certain investor-level trading frictions such as ETF bid-ask spreads. Those frictions can matter for whether the switch paid off, while the historical fund expense line answers how much the positions cost over the reporting year.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www.asc.ca/-/media/ASC-Documents-part-1/Rule-Review/2025/07/Enhanced-Cost-Reporting-07-03-2025.pdf">CIRO bulletin 25-0176, July 3, 2025, implementation section and Attachment D</a></li>
<li><a href="https://www.investmentexecutive.com/news/product/understanding-the-true-costs-of-canadian-etfs/">Investment Executive, Understanding the true costs of Canadian ETFs, October 26, 2026</a></li>
</ul>',
  '<p>Reconstruct the historical expense from holdings and dates, then run both fee schedules over the same balance history. Show the current annualized run rate separately so the client can see the effect of the switch and the expected cost going forward.</p>',
  '',
  '[{"value":"$1,119","label":"Annual fund expenses in the steady-balance illustration"},{"value":"$1,339","label":"Annual fund expenses with $120,000 before the switch"},{"value":"$250","label":"Illustrative annual run rate on the December holding"}]',
  'behaviour-181.jpg',
  'Matched balance pans and separate stacks of brass shims illustrate how identical year-end holdings can have different expense histories.',
  3,
  '2026-12-09T07:45:21',
  'entity:ciro,theme:fund-costs,theme:client-communication',
  1,
  'CIRO bulletin 25-0176, July 3, 2025, implementation section and Attachment D — https://www.asc.ca/-/media/ASC-Documents-part-1/Rule-Review/2025/07/Enhanced-Cost-Reporting-07-03-2025.pdf | Investment Executive, Understanding the true costs of Canadian ETFs, October 26, 2026 — https://www.investmentexecutive.com/news/product/understanding-the-true-costs-of-canadian-etfs/'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/09/refundable-caregiver-credit-parent-income-tax-room',
  'tax',
  'article',
  'The Caregiver Credit Could Pay $1,260. Here’s When the Gain Is $630 or Zero.',
  'Proposed federal refundability would help eligible caregivers who have too little tax payable to use the credit. The adult dependant’s income would still determine how much credit is available.',
  '<p>Under Ottawa’s 2027 proposal, an eligible caregiver with no federal tax room could gain about $1,260 for supporting an infirm parent with net income of $21,136, about $630 at $25,636 and zero at $30,137. A second caregiver who could already use the full credit would gain nothing from refundability alone in the same cases.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Two people supporting infirm parents can face similar bills and see different changes from the proposed refundable Canada Caregiver Credit. Take a caregiver who has $300 in federal tax that this credit could otherwise offset. If the credit is worth about $1,260, the existing non-refundable design would let the caregiver use $300. Under the proposed design, the household could realize the full $1,260 through a combination of tax offset and refund. The increase attributable to refundability is about $960.</p>
<p>A second caregiver with enough federal tax payable to absorb the full amount could already use the $1,260 under a non-refundable design at the same parameters. The switch to refundability alone adds zero to that caregiver’s total benefit. A caregiver with no such tax liability would gain the full eligible amount, subject to the adult dependant’s income and the final legislation.</p>
<h2>The parent’s income sets a separate limit</h2>
<p>Finance Canada’s budget annex gives a maximum 2027 credit amount of $9,001 for qualifying adult relatives such as an infirm parent. The amount is multiplied by the lowest federal personal tax rate, 14% in this comparison. The $9,001 base falls by a dollar for each dollar of the dependant’s net income above $21,136. At $25,636 of parent income, that leaves a $4,501 base and $630.14 of federal relief. If the same caregiver has $300 of tax room, the increase from refundability is then about $330.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Refundability adds less as the parent’s income rises</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">$1,260</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">Incremental federal benefit · CAD</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function(){
var _cs = document.currentScript;
var NS = "http://www.w3.org/2000/svg";
function el(tag, attrs, txt){ var e = document.createElementNS(NS, tag); for (var k in attrs) e.setAttribute(k, attrs[k]); if (txt !== undefined) e.textContent = txt; return e; }
var FF = "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif";
var svg = document.createElementNS(NS, "svg");
svg.setAttribute("viewBox","0 0 680 300");
svg.setAttribute("width","100%");
var W = 680, H = 300;
var margin = {left:70, right:24, top:18, bottom:46};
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
var navy = "#1A3560", neutral = "#4A5568", green = "#397955", red = "#8A3030";
var muted = "#56585B", paleGreen = "#F0F6F0", paleRed = "#FCF5F4";
var gridGrey = "#D0D0D0";
function pos(v, min, max){return FLOOR-(v-min)*PH/(max-min);}
function across(v, min, max){return margin.left+(v-min)*PW/(max-min);}
function axisLabel(x,y,label){T(x,y,label,"middle",14,muted);}
function horizontal(ticks,y,formatter){ticks.forEach(function(v){
  L(margin.left,y(v),RIGHT,y(v),gridGrey,0.7);
  T(margin.left-9,y(v)+5,formatter(v),"end",13,muted);
});}

var d={"income":[21136,25636,27994.142857,30137],"rate":0.14,"threshold":21136,"max_base":9001,"no_room":[1260.14,630.14,300.0,0],"room_300":[960.14,330.14,0.0,0],"full_room":[0,0,0,0]};

var x=function(v){return across(v,20000,31000);};
var y=function(v){return pos(v,0,1450);};
horizontal([0,300,600,900,1200],y,function(v){return "$"+fmt(v);});
function path(vals){return vals.map(function(v,i){return (i?"L":"M")+x(d.income[i])+","+y(v);}).join(" ");}
Fp(path(d.no_room)+" L"+x(d.income[0])+","+y(0)+" Z",green,.13);
Pa(path(d.no_room),green,1.8);
Pa(path(d.room_300),navy,1.8,"5 3");
Pa(path(d.full_room),neutral,1.2);
Ci(x(d.income[0]),y(d.no_room[0]),5,green);
pill(x(d.income[0])+100,y(d.no_room[0]),"$1,260",-9);
H2(x(d.income[1])+10,y(d.no_room[1])-15,"No tax room","start",14,green,"700");
H2(x(d.income[1])+10,y(d.room_300[1])+34,"$300 tax room","start",14,navy,"700");
H2(RIGHT-6,y(0)-8,"Enough tax room: $0","end",13,neutral,"600");
[21136,25636,30137].forEach(function(v){axisLabel(x(v),FLOOR+23,"$"+fmt(v));});
axisLabel((margin.left+RIGHT)/2,FLOOR+42,"Parent’s net income");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Finance Canada, Budget 2026 · HDQ scenarios &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Adult-parent example, proposed 2027 parameters. The increase is the credit amount the caregiver could not already use. Values rounded to the nearest dollar.</p>

<p>At $30,137, the parent’s income is $9,001 above the threshold, exhausting the base. All three illustrative caregivers reach zero there, regardless of how much federal tax they owe. The chart holds 2027 parameters fixed on both sides of the comparison so an indexed increase in the credit amount does not get counted as a benefit from changing its design. The measure applies to the credit calculation, which is why identical caregiving outlays alone do not determine a household’s result.</p>
<p>For the caregiver with $300 of usable federal tax, the incremental gain falls to zero at about $27,994 of parental net income. The credit remains available until $30,137. That roughly $2,143 interval separates the point where refundability stops adding dollars for this caregiver from the point where the credit itself is exhausted.</p>
<h2>Keep the relationship and the filing year in view</h2>
<p>The worked example assumes an eligible adult-parent claim using the higher amount and no claim for the same person that changes the calculation. A spouse or eligible dependant can bring a lower caregiver amount and a top-up interacting with a related credit. Finance also describes a separate rule for an infirm child under 18. An example based on an adult parent cannot be carried across those cases without redoing the eligibility and ordering checks.</p>
<p>The budget describes the measure as a proposal for 2027 and later tax years. The existing non-refundable treatment governs 2026. In planning the timing of household cash, distinguish the 2026 return usually filed in 2027 from a 2027 claim normally reconciled on the return filed in 2028. The federal figures here exclude provincial credits and other offsets. The inputs that move the result are the dependant’s projected net income and the federal tax the caregiver could otherwise reduce with the credit, after the relevant credits and ordering rules.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www.budget.canada.ca/2026/report-rapport/tm-mf-en.html">Finance Canada, Budget 2026 tax measures, Canada Caregiver Credit, November 5, 2026</a></li>
<li><a href="https://www.pwc.com/ca/en/services/tax/budgets/2026/2026-federal-budget-analysis.html">PwC Canada, 2026 federal budget analysis, Canada Caregiver Credit</a></li>
<li><a href="https://www.budget.canada.ca/2026/report-rapport/chap3-en.html">Finance Canada, Budget 2026, Chapter 3, making the credit refundable</a></li>
</ul>',
  '<p>For an eligible adult-parent claim, project the parent’s net income and the caregiver’s usable federal tax separately. The first determines the available credit. The second determines how much extra the proposed refundable design could deliver on the 2027 return.</p>',
  '',
  '[{"value":"$1,260","label":"Maximum federal relief in the eligible adult-parent example"},{"value":"$21,136","label":"Proposed 2027 dependant-income phase-out begins above this level"},{"value":"$30,137","label":"Adult-parent credit exhausted in the 2027 example"}]',
  'tax-181.jpg',
  'An adult caregiver helps an older parent with a cardigan cuff, illustrating the family support covered by the proposed credit.',
  3,
  '2026-12-09T07:47:21',
  'entity:finance-canada,theme:caregiver-credit,theme:refundable-tax-credits',
  1,
  'Finance Canada, Budget 2026 tax measures, Canada Caregiver Credit, November 5, 2026 — https://www.budget.canada.ca/2026/report-rapport/tm-mf-en.html | PwC Canada, 2026 federal budget analysis, Canada Caregiver Credit — https://www.pwc.com/ca/en/services/tax/budgets/2026/2026-federal-budget-analysis.html | Finance Canada, Budget 2026, Chapter 3, making the credit refundable — https://www.budget.canada.ca/2026/report-rapport/chap3-en.html'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/09/september-services-trade-revision-commercial-exports',
  'economy',
  'article',
  'September’s Services Surplus Became a Deficit. October Added Just $63 Million.',
  'Statistics Canada’s December revision moved the September services balance down $818 million. Lower commercial exports and higher transportation imports accounted for most of that change.',
  '<p>Canada’s September services balance moved from a $326 million surplus to a $492 million deficit across two Statistics Canada releases. All three months of the third quarter flipped into deficit. In the revised series, the deficit grew by only $63 million in October, as a weaker travel balance was largely offset by commercial services.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>In Statistics Canada’s November 4 release, Canada exported $326 million more services than it imported in September. The December 8 release puts the same month $492 million in deficit. That $818 million revision is thirteen times the $63 million widening from September to October in the new monthly figures.</p>
<p>The change reaches beyond September. The November tables put July at a $132 million surplus and August at $451 million. In the revised tables those months show deficits of $540 million and $414 million. On the same seasonally adjusted monthly basis, the three months sum to a $909 million surplus in the first vintage and a $1.446 billion deficit in the second. June already showed a deficit, which was revised from $136 million to $447 million.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Three months flipped into services deficits</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">−$818M</span>
<span style="font-size:13px;color:#8a3030;">&#9660; September revision</span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">Seasonally adjusted · CAD millions</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function(){
var _cs = document.currentScript;
var NS = "http://www.w3.org/2000/svg";
function el(tag, attrs, txt){ var e = document.createElementNS(NS, tag); for (var k in attrs) e.setAttribute(k, attrs[k]); if (txt !== undefined) e.textContent = txt; return e; }
var FF = "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif";
var svg = document.createElementNS(NS, "svg");
svg.setAttribute("viewBox","0 0 680 300");
svg.setAttribute("width","100%");
var W = 680, H = 300;
var margin = {left:64, right:24, top:18, bottom:46};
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
var navy = "#1A3560", neutral = "#4A5568", green = "#397955", red = "#8A3030";
var muted = "#56585B", paleGreen = "#F0F6F0", paleRed = "#FCF5F4";
var gridGrey = "#D0D0D0";
function pos(v, min, max){return FLOOR-(v-min)*PH/(max-min);}
function across(v, min, max){return margin.left+(v-min)*PW/(max-min);}
function axisLabel(x,y,label){T(x,y,label,"middle",14,muted);}
function horizontal(ticks,y,formatter){ticks.forEach(function(v){
  L(margin.left,y(v),RIGHT,y(v),gridGrey,0.7);
  T(margin.left-9,y(v)+5,formatter(v),"end",13,muted);
});}

var d={"months":["Jun","Jul","Aug","Sep","Oct"],"before":[-136,132,451,326,null],"after":[-447,-540,-414,-492,-555],"quarter_revision":-2355,"september_revision":-818,"october_change":-63,"september_exports":[21373,20880],"september_imports":[21047,21372],"september_component_balances":{"commercial":[955,346],"travel":[815,834],"transport":[-1416,-1609],"government":[-29,-63]},"october_component_balances":{"commercial":631,"travel":540,"transport":-1655,"government":-71}};

var x=function(i){return margin.left+PW*(i+.5)/5;};
var y=function(v){return pos(v,-720,680);};
Rc(margin.left,y(0),PW,FLOOR-y(0),paleRed);
horizontal([-600,-300,0,300,600],y,function(v){return fmt(v);});
L(margin.left,y(0),RIGHT,y(0),neutral,1);
function bar(cx,v,c){Rc(cx-12,Math.min(y(0),y(v)),24,Math.abs(y(v)-y(0)),c);}
d.months.forEach(function(label,i){
 if(d.before[i]!==null){bar(x(i)-14,d.before[i],navy);}
 bar(x(i)+14,d.after[i],red);
 axisLabel(x(i),FLOOR+24,label);
});
T(margin.left+10,MT+12,"NOV. 4 RELEASE","start",13,navy,"700");
T(margin.left+151,MT+12,"DEC. 8 RELEASE","start",13,red,"700");
H2(x(3)-14,y(d.before[3])-11,"+326","middle",13,navy,"700");
H2(x(3)+14,y(d.after[3])+19,"−492","middle",13,red,"700");
pill(x(3)+7,y(-220),"−$818M",0);
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Statistics Canada, The Daily · November 4 and December 8 vintages &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">October appears only in the December release. The selected months show a release-to-release comparison.</p>

<h2>Commercial exports led the September reset</h2>
<p>The monthly tables put total September exports $493 million lower and imports $325 million higher in the second vintage. The biggest individual change was a $635 million reduction to commercial services exports, from $13.066 billion to $12.431 billion. A $25 million reduction to commercial services imports partly offset it. On the published balance rows, the commercial surplus shrank by $609 million, from $955 million to $346 million.</p>
<p>Transportation imports rose $307 million in the revision and transportation exports rose $113 million. The published transportation deficit widened by $193 million. Government services made the September balance another $34 million weaker, while travel contributed a $19 million improvement. Components sum to within $1 million of the reported total because the published lines are rounded.</p>
<p>Statistics Canada says the annual exercise incorporated benchmark survey data and information from supply-use tables, with revisions back to January 2023. The two fixed releases establish which cells changed and by how much. Their note does not identify which survey or supply-use adjustment caused the change in a given cell. The November 27 balance-of-payments release incorporated the benchmark revisions first. Its headline quarterly services measure is a separate published comparison. The figures above use the same monthly Table 1 across both vintages.</p>
<h2>October’s weakness came from a different line</h2>
<p>Within the December vintage, the travel surplus fell $294 million to $540 million between September and October. Statistics Canada linked part of the export decline to lower spending by U.S. travellers in Canada. The commercial services surplus rose $285 million to $631 million as imports fell. Transportation and government services balances weakened by $46 million and $8 million. That offset is why a pronounced travel move produced a much smaller deterioration in the overall services balance.</p>
<p>The $609 million commercial-services balance revision explains about 74% of the national September revision. Yet within the revised vintage, commercial services improved by $285 million in October while travel deteriorated by $294 million. The first comparison identifies the biggest change in what we knew about September. The second isolates what changed in the following month.</p>
<p>HDQ’s <a href=''/2026/12/08/hdq-thread-dec-08-2026''>December 8 Daily Thread</a> examined engines, parts and finished vehicles in merchandise trade. Those goods flows offer a different view of U.S. demand. For services exposures, an analyst using the September headline as a starting point would assign most of the apparent deterioration to the wrong month and could miss the specific weakness in travel services that was new in October.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261104/dq261104c-eng.pdf#page=5">Statistics Canada, September 2026 services trade, November 4 release, PDF Table 1 p. 5</a></li>
<li><a href="https://www.statcan.gc.ca/daily-quotidien/261104/dq261104c-eng.htm">Statistics Canada, September 2026 services trade, November 4 release, archive locator</a></li>
<li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261208/dq261208b-eng.pdf#page=5">Statistics Canada, October 2026 services trade, December 8 release, PDF Table 1 p. 5 and revision note</a></li>
<li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261127/dq261127a-eng.htm">Statistics Canada, Q3 balance of international payments, November 27</a></li>
</ul>',
  '<p>Rebase September comparisons to the December release before assessing October. For clients with sector exposure, track the travel and commercial-services balances separately. Their October moves nearly offset each other in the aggregate.</p>',
  '',
  '[{"value":"−$818M","label":"September services balance revision"},{"value":"−$2.355B","label":"Combined July–September revision in the monthly release"},{"value":"−$63M","label":"October move within the December vintage"}]',
  'economy-181.jpg',
  'A quiet passenger jet bridge illustrates the travel services that weakened in October within the revised trade series.',
  3,
  '2026-12-09T07:49:21',
  'entity:statistics-canada,theme:services-trade,theme:data-revisions',
  1,
  'Statistics Canada, September 2026 services trade, November 4 release, PDF Table 1 p. 5 — https://www150.statcan.gc.ca/n1/daily-quotidien/261104/dq261104c-eng.pdf#page=5 | Statistics Canada, September 2026 services trade, November 4 release, archive locator — https://www.statcan.gc.ca/daily-quotidien/261104/dq261104c-eng.htm | Statistics Canada, October 2026 services trade, December 8 release, PDF Table 1 p. 5 and revision note — https://www150.statcan.gc.ca/n1/daily-quotidien/261208/dq261208b-eng.pdf#page=5 | Statistics Canada, Q3 balance of international payments, November 27 — https://www150.statcan.gc.ca/n1/daily-quotidien/261127/dq261127a-eng.htm'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/09/indonesia-frozen-beef-permit-tariff-calendar',
  'geo',
  'article',
  'Indonesia’s Beef Permit Commitment Is Live. The Next Duty Cut Is January 1.',
  'The Canadian trade agreement gives one frozen beef line a December permit commitment and a January tariff step. Approved plants, certificates and importer execution still matter to a shipment quote.',
  '<p>For originating Canadian frozen boneless beef, Indonesia’s agreement commits to automatic, non-seasonal import authorization from December 1. On a customs value equivalent to C$100,000, scheduled duty falls from C$4,000 in December to C$3,000 in January. The record establishes the change in terms. Actual approval times remain unverified.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Two provisions of the Canada–Indonesia trade agreement can change the economics of the same order. For frozen boneless bovine meat, Indonesia committed to issue an import permit or equivalent authorization automatically and without seasonality for originating goods. The agreement entered into force December 1. The tariff then drops another percentage point on January 1, 2027. A December purchase order can therefore benefit from the permit commitment, while the applicable preferential rate depends on the timing of entry.</p>
<p>Indonesia’s schedule lists 0202.30.00 with a 5% base and staging category NT1. The annex divides the reduction into five equal annual steps. The first cut runs from December 1 to December 31, 2026. The remaining cuts begin January 1 in successive years. The rate moves to 4% in December, 3% in 2027, 2% in 2028, 1% in 2029 and zero in 2030.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Beef duty steps down each January</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">4% → 3%</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">Originating goods · tariff line 0202.30.00</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function(){
var _cs = document.currentScript;
var NS = "http://www.w3.org/2000/svg";
function el(tag, attrs, txt){ var e = document.createElementNS(NS, tag); for (var k in attrs) e.setAttribute(k, attrs[k]); if (txt !== undefined) e.textContent = txt; return e; }
var FF = "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif";
var svg = document.createElementNS(NS, "svg");
svg.setAttribute("viewBox","0 0 680 300");
svg.setAttribute("width","100%");
var W = 680, H = 300;
var margin = {left:62, right:24, top:18, bottom:46};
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
var navy = "#1A3560", neutral = "#4A5568", green = "#397955", red = "#8A3030";
var muted = "#56585B", paleGreen = "#F0F6F0", paleRed = "#FCF5F4";
var gridGrey = "#D0D0D0";
function pos(v, min, max){return FLOOR-(v-min)*PH/(max-min);}
function across(v, min, max){return margin.left+(v-min)*PW/(max-min);}
function axisLabel(x,y,label){T(x,y,label,"middle",14,muted);}
function horizontal(ticks,y,formatter){ticks.forEach(function(v){
  L(margin.left,y(v),RIGHT,y(v),gridGrey,0.7);
  T(margin.left-9,y(v)+5,formatter(v),"end",13,muted);
});}

var d={"calendar":["Dec \u201926","Jan \u201927","Jan \u201928","Jan \u201929","Jan \u201930"],"base":5,"rates":[4,3,2,1,0],"customs_value_cad_equivalent":100000,"duty_cad_equivalent":[4000,3000,2000,1000,0]};

var x=function(i){return margin.left+PW*(i+.5)/5;};
var y=function(v){return pos(v,0,5.8);};
horizontal([0,1,2,3,4,5],y,function(v){return v+"%";});
Rc(x(0)-35,MT,70,FLOOR-MT,paleGreen,.8);
L(margin.left,y(d.base),RIGHT,y(d.base),neutral,1,"5 4");
H2(RIGHT-6,y(d.base)-8,"5% staging base","end",13,neutral,"600");
var path="M"+x(0)+","+y(d.rates[0]);
d.rates.forEach(function(v,i){if(i){path+=" H"+x(i)+" V"+y(v);}});
path+=" H"+(RIGHT-12);
Pa(path,green,1.8);
d.rates.forEach(function(v,i){
 Ci(x(i),y(v),5,green);
 if(i!==1){H2(x(i)+10,y(v)-11,v+"%","start",14,green,"700");}
 axisLabel(x(i),FLOOR+24,d.calendar[i]);
});
pill(x(1)+4,y(3),"3%",23);
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Canada–Indonesia CEPA, Annex 2-A and Indonesia’s schedule &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Preferential rates, from a 5% staging base. The December 2026 rate applies from December 1 through December 31. Later steps start January 1.</p>

<p>On a fixed customs value equivalent to C$100,000, the January step saves the equivalent of C$1,000 in customs duty compared with December, if the shipment qualifies for the preference. That isolates the scheduled duty. Freight, cold storage, clearance, taxes, exchange-rate conversion and contractual timing can move the landed cost by different amounts. The agreement’s 5% base is the staging reference. A trader comparing the preference with a live alternative should confirm the rates actually available for that shipment.</p>
<p>The January saving is 1% of customs value under these assumptions. For a shipment worth the equivalent of C$100,000, an importer weighing a later entry has only C$1,000 of duty savings to set against incremental storage, financing and any contractual cost of waiting. If those costs exceed C$1,000, the lower rate alone cannot improve the landed-cost calculation.</p>
<h2>Automatic issuance still has prerequisites</h2>
<p>The permit provision names this line among a finite list. It applies to originating goods. CFIA’s export requirements separately describe eligible products and establishment approval, recognized halal certification and shipment documents, including CFIA form 1454, the beef annex and the import recommendation number required on both documents. Preferential origin and eligibility to ship meat are distinct checks. A qualifying origin claim does not establish that the facility and shipment documents meet the importer’s requirements.</p>
<p>CFIA was already reporting broader Canadian access in December 2025, including more eligible establishments. That is evidence that some market-access improvements predated the treaty’s effective date. It does not establish whether the same buyer previously had an equivalent year-round permit route. This review found no matched pre- and post-entry permit records from which to measure approval time, frequency of delays or a change in the buyer’s order window.</p>
<p>The commercial distinction is concrete. A tariff quote can be checked against the treaty calendar now. An operator building delivery assumptions still needs an eligible plant, a buyer able to document the authorization route and evidence of clearance timing. A December contract and a January entry can carry different numbers. Determining who keeps the difference requires the sales terms and the relevant import event.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www.international.gc.ca/trade-commerce/trade-agreements-accords-commerciaux/agr-acc/indonesia-indonesie/cepa-apeg/text-texte.aspx?lang=eng">Global Affairs Canada, Canada–Indonesia CEPA, Annex 2-A paragraphs 2, 5 and 9 and Indonesia tariff schedule line 0202.30.00</a></li>
<li><a href="https://www.canada.ca/en/global-affairs/news/2026/12/minister-sidhu-announces-entry-into-force-of-canada-indonesia-comprehensive-economic-partnership-agreement-creating-new-opportunities-for-canadian-.html">Global Affairs Canada, entry into force announcement, December 1, 2026</a></li>
<li><a href="https://inspection.canada.ca/en/exporting-food-plants-animals/food-exports/requirements-library/indonesia-meat-and-poultry">CFIA, Indonesia export requirements for meat and poultry products</a></li>
<li><a href="https://www.canada.ca/en/food-inspection-agency/news/2025/12/canada-secures-expanded-market-access-for-canadian-meat-products-following-ministerial-mission-to-indonesia.html">CFIA, expanded market access announcement, December 2025</a></li>
</ul>',
  '<p>For clients exposed to beef exporters or importers, ask when the shipment is expected to enter Indonesia, whether origin is documented and which party retains the duty saving. Compare the one-point January step with the incremental cost of waiting.</p>',
  '',
  '[{"value":"0202.30.00","label":"Indonesia’s frozen boneless bovine meat tariff line"},{"value":"4%","label":"Preferential rate in December 2026"},{"value":"3%","label":"Preferential rate from January 1, 2027"},{"value":"0%","label":"Scheduled preferential rate from January 1, 2030"}]',
  'geo-181.jpg',
  'Frosted packages of boneless beef in a cold room illustrate the product covered by Indonesia’s tariff and permit provisions.',
  3,
  '2026-12-09T07:51:21',
  'entity:global-affairs-canada,entity:cfia,theme:indonesia,theme:trade-agreements',
  1,
  'Global Affairs Canada, Canada–Indonesia CEPA, Annex 2-A paragraphs 2, 5 and 9 and Indonesia tariff schedule line 0202.30.00 — https://www.international.gc.ca/trade-commerce/trade-agreements-accords-commerciaux/agr-acc/indonesia-indonesie/cepa-apeg/text-texte.aspx?lang=eng | Global Affairs Canada, entry into force announcement, December 1, 2026 — https://www.canada.ca/en/global-affairs/news/2026/12/minister-sidhu-announces-entry-into-force-of-canada-indonesia-comprehensive-economic-partnership-agreement-creating-new-opportunities-for-canadian-.html | CFIA, Indonesia export requirements for meat and poultry products — https://inspection.canada.ca/en/exporting-food-plants-animals/food-exports/requirements-library/indonesia-meat-and-poultry | CFIA, expanded market access announcement, December 2025 — https://www.canada.ca/en/food-inspection-agency/news/2025/12/canada-secures-expanded-market-access-for-canadian-meat-products-following-ministerial-mission-to-indonesia.html'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/09/groupe-dynamite-dividend-lease-cash-hurdle',
  'market',
  'article',
  'Groupe Dynamite’s Special Dividend Is About $74 Million Above Its October Cash',
  'The $2.05 payout is roughly $224 million on the disclosed share count. Cash after lease principal and received tariff refunds shows how to test the retailer’s capacity to replenish it.',
  '<p>Groupe Dynamite’s special dividend would use about $223.5 million on the October 31 share count, against $149.7 million of cash at that date. Its nine-month cash generation was $223.7 million after capital spending and net lease principal, and after removing received tariff refunds. The comparison gives investors a funding hurdle to test against cash earned since October.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Groupe Dynamite says it will pay its December 29 special dividend with available cash. The amount is $2.05 on both classes of common shares. The 88,615,622 multiple voting shares and 20,423,574 subordinate voting shares outstanding on October 31 imply an estimated payout of $223.53 million. Against the $149.70 million of cash on the same date, the difference is $73.83 million. The eventual amount depends on the share count at the December 18 record date.</p>
<p>That difference gives a starting point for measuring the business’s ability to pay without borrowing. For every dollar of cash the retailer wants left after paying the dividend, it needs another dollar beyond the $73.83 million October gap, assuming no other sources of cash. For example, keeping a $50 million cash balance would require about $124 million of net cash since October 31. No such buffer was announced. This is a sensitivity using the disclosed starting point.</p>
<h2>Two cash lines change the comparison</h2>
<p>The December 8 release shows $264.1 million of free cash flow through the first 39 weeks. It deducts $81.8 million of additions to property, equipment and intangibles from $345.9 million of operating cash flow. The cash-flow statement separately puts $23.2 million of lease principal, net of lease incentives received, in financing activities. Deducting that brings the cash measure to $241.0 million.</p>
<p>Note 7 says the $17.25 million of recognized U.S. tariff refunds through October had already been received. Taking those receipts out to see what the period would look like without them leaves $223.7 million. That is close to the estimated one-time distribution. The comparison covers 39 weeks of cash generation and a payout at one date. The earlier cash is already reflected in the October balance after buybacks and other flows, so adding the nine-month result to October cash would double-count cash already earned.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">The payout exceeds the October cash balance</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">$73.8M</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">CAD millions</span>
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
var margin = {left:232, right:24, top:18, bottom:46};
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
var navy = "#1A3560", neutral = "#4A5568", green = "#397955", red = "#8A3030";
var muted = "#56585B", paleGreen = "#F0F6F0", paleRed = "#FCF5F4";
var gridGrey = "#D0D0D0";
function pos(v, min, max){return FLOOR-(v-min)*PH/(max-min);}
function across(v, min, max){return margin.left+(v-min)*PW/(max-min);}
function axisLabel(x,y,label){T(x,y,label,"middle",14,muted);}
function horizontal(ticks,y,formatter){ticks.forEach(function(v){
  L(margin.left,y(v),RIGHT,y(v),gridGrey,0.7);
  T(margin.left-9,y(v)+5,formatter(v),"end",13,muted);
});}

var d={"cash":149.699,"payout":223.53035179999998,"gap":73.83135179999996,"after_lease_reported_fcf":240.95600000000002,"after_lease_and_refunds":223.709,"reported_fcf":264.108,"net_lease_principal":23.152,"tariff_refunds":17.247,"last_holiday":91.141,"last_holiday_working_capital":23.529};

var x=function(v){return across(v,0,290);};
[0,50,100,150,200,250].forEach(function(v){
 L(x(v),MT+19,x(v),FLOOR,gridGrey,0.6);
 axisLabel(x(v),FLOOR+23,"$"+v);
});
var rows=[
 ["October cash",d.cash,navy],
 ["Estimated dividend",d.payout,red],
 ["Reported free cash flow",d.reported_fcf,neutral],
 ["After leases and refunds",d.after_lease_and_refunds,green]
];
var ys=[60,110,190,240];
rows.forEach(function(row,i){
 var yy=ys[i];
 Rc(margin.left,yy,x(row[1])-margin.left,16,row[2]);
 T(margin.left-9,yy+12,row[0],"end",14,neutral,"600");
 T(x(row[1])+7,yy+12,"$"+row[1].toFixed(1),"start",13,row[2],"700");
});
L(margin.left,151,RIGHT,151,gridGrey,.8);
L(x(d.cash),97,x(d.payout),97,red,1);
L(x(d.cash),93,x(d.cash),100,red,1);
L(x(d.payout),93,x(d.payout),101,red,1);
pill(x(d.payout)+1,87,"$73.8M",0);
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Groupe Dynamite interim statements and December 8 results · HDQ calculation &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">The payout uses the October 31 share count. The lower pair shows cash measures for the 39 weeks, not cash balances available on payment day.</p>

<p>The lease adjustment uses principal net of incentives as shown in financing cash flow. The company’s after-rent EBITDA measure instead deducts right-of-use depreciation and lease interest as accrual measures. Adding that proxy to the cash adjustments here would mix accounting bases and could count parts of the same occupancy expense twice. Long-term lease liabilities increased $140.6 million to $584.9 million from January to October. The rise describes contracted obligations across periods, not a December cash bill.</p>
<h2>What the holiday quarter has to deliver</h2>
<p>Fiscal-year capital spending guidance of $100 million to $110 million implies $18.2 million to $28.2 million remaining after October if the company meets the range. The balance sheet shows inventory rose to $82.8 million from $51.2 million in January. Holiday sell-through and supplier-payment dates can turn those positions into very different amounts of cash by December 29. A $325 million undrawn credit facility at October 31 gives additional liquidity, subject to its terms. Management said the dividend would be paid from available cash.</p>
<p>The previous holiday quarter offers a scale check. Subtracting Groupe Dynamite’s 39-week figures from its full-year fiscal 2025 statements gives $127.9 million of fourth-quarter operating cash. After $26.4 million of capital spending and $10.3 million of net lease principal, $91.1 million remained before dividends and buybacks. The working-capital release accounted for $23.5 million of the quarter’s operating cash. Repeating that full-quarter cash result would cover the current October funding gap with about $17.3 million left, below the illustrative $50 million buffer. This year’s sales and cash conversion can differ. The old quarter also includes January cash movements, giving it a longer window than the current payment date.</p>
<p>Last year provides another useful benchmark. The audited statements record a $252.4 million special dividend paid on December 29, 2025. Its November 1, 2025 cash balance of $253.8 million exceeded that payout by $1.4 million. This year’s estimated payout is $28.9 million smaller, yet it starts $73.8 million above the comparably timed cash balance. The comparison does not measure payment-day cash. It shows how much more the current payout depends on cash movements after quarter-end.</p>
<p>The October balance and the 39-week cash-flow statement do not show the cash available on the payment date. They do identify the test for the next disclosure. Compare net cash earned through the dividend date with the $73.8 million starting gap, after cash occupancy costs, capital spending and working capital. Separately check the balance left for a store-opening plan of 24 to 26 new sites for the fiscal year. A large payout can fit a strong holiday cash conversion cycle while still reducing the room available for expansion if inventory takes longer to turn.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://investors.groupedynamite.com/image/GDI_Q3_2026_Groupe_Dynamite_Inc-FS_EN.pdf">Groupe Dynamite, Q3 2026 interim consolidated financial statements, statements of cash flows and notes 7, 11, 14 and 22</a></li>
<li><a href="https://investors.groupedynamite.com/image/GDI_Q3_2026_Groupe_Dynamite_Inc-MDA_EN.pdf">Groupe Dynamite, Q3 2026 MD&amp;A, Special Dividend and Liquidity</a></li>
<li><a href="https://investors.groupedynamite.com/2026-12-08-GROUPE-DYNAMITE-REPORTS-STRONG-THIRD-QUARTER-FISCAL-2026-RESULTS-AS-THE-ELEVATION-OF-ITS-BRANDS-AND-REAL-ESTATE-MODEL-CONTINUE-TO-FUEL-GROWTH">Groupe Dynamite, December 8, 2026 results and free cash flow reconciliation</a></li>
<li><a href="https://ceo.ca/api/sedar-document/GRGD-2026-04-01-audited-annual-financial-statements-english-8b1a.pdf#page=30">Groupe Dynamite, fiscal 2025 consolidated financial statements, full-year cash flow statement</a></li>
<li><a href="https://investors.groupedynamite.com/2025-12-09-GROUPE-DYNAMITE-DELIVERS-UNPRECEDENTED-Q3-RESULTS-ON-EXCEPTIONAL-31-6-COMPARABLE-STORE-SALES-GROWTH-1-AND-INCREASES-FULL-YEAR-GUIDANCE?asPDF=1#page=6">Groupe Dynamite, December 9, 2025 Q3 release, November 1 cash balance</a></li>
</ul>',
  '<p>On the next filing, reconcile the October cash balance to the post-dividend position. Track holiday working capital, lease principal, capital spending and revolver use before judging how much capacity remains for store expansion.</p>',
  '',
  '[{"value":"$223.5M","label":"Estimated dividend using the October 31 share count"},{"value":"$73.8M","label":"Payout above October 31 cash on that count"},{"value":"$223.7M","label":"Nine-month cash after capex, net lease principal and received tariff refunds"},{"value":"$325M","label":"Undrawn revolver at October 31"}]',
  'market-181.jpg',
  'A fitting-room curtain and a denim rail illustrate the leased retail space behind Groupe Dynamite’s expansion.',
  4,
  '2026-12-09T07:53:21',
  'entity:groupe-dynamite,entity:grgd,theme:dividends,theme:leases',
  1,
  'Groupe Dynamite, Q3 2026 interim consolidated financial statements, statements of cash flows and notes 7, 11, 14 and 22 — https://investors.groupedynamite.com/image/GDI_Q3_2026_Groupe_Dynamite_Inc-FS_EN.pdf | Groupe Dynamite, Q3 2026 MD&A, Special Dividend and Liquidity — https://investors.groupedynamite.com/image/GDI_Q3_2026_Groupe_Dynamite_Inc-MDA_EN.pdf | Groupe Dynamite, December 8, 2026 results and free cash flow reconciliation — https://investors.groupedynamite.com/2026-12-08-GROUPE-DYNAMITE-REPORTS-STRONG-THIRD-QUARTER-FISCAL-2026-RESULTS-AS-THE-ELEVATION-OF-ITS-BRANDS-AND-REAL-ESTATE-MODEL-CONTINUE-TO-FUEL-GROWTH | Groupe Dynamite, fiscal 2025 consolidated financial statements, full-year cash flow statement — https://ceo.ca/api/sedar-document/GRGD-2026-04-01-audited-annual-financial-statements-english-8b1a.pdf#page=30 | Groupe Dynamite, December 9, 2025 Q3 release, November 1 cash balance — https://investors.groupedynamite.com/2025-12-09-GROUPE-DYNAMITE-DELIVERS-UNPRECEDENTED-Q3-RESULTS-ON-EXCEPTIONAL-31-6-COMPARABLE-STORE-SALES-GROWTH-1-AND-INCREASES-FULL-YEAR-GUIDANCE?asPDF=1#page=6'
);
