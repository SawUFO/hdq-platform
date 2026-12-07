INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/07/ontario-hybrid-investors-leverage-overlap',
  'behaviour',
  'article',
  'When an Advisor Can See the Portfolio but Miss the Debt',
  'Ontario’s investor profiles show widespread use of leverage in two groups where many investors also use advice. The published figures let HDQ bound how often the two traits overlap, under a common-base assumption.',
  '<p>The OSC reports that 84% of its most risk-exposed active investor segment used a mix of advice and self-directed investing, and 88% had used leverage. If both shares describe the same respondents, at least about 71% of that segment must have done both, allowing for rounding. The figures leave open the question that matters for suitability. Where is the debt, what secures it, and who would have to find cash if the trade went against them?</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>An investor can hold a conservative portfolio with one firm and use borrowed money to make a concentrated trade somewhere else. The conservative holdings may accurately describe that account. A review that stops there could still overstate the household’s ability to absorb a loss. New Ontario Securities Commission profiles give a way to see how often the ingredients for that problem can coexist in some groups, even though the regulator’s published slides leave the account-level answer open.</p>
<p>In the OSC’s speculative-active segment, 54% were classified as hybrid investors and 74% reported having used leverage to invest. If those figures share a respondent base, adding them gives 128%. The 28 points over 100 are the smallest possible overlap at the printed percentages. At the other extreme, all hybrid investors in the segment could have used leverage, giving a maximum of 54%. Let each published figure have been rounded by half a point and the resulting range is approximately 27% to 54.5% of the segment.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;box-sizing:border-box;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">WHERE HYBRID AND RISKY ACTIVITIES MAY OVERLAP</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">71%</span>
<span style="font-size:13px;color:#56585B;">LOWER BOUND FOR ONE PAIR</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">SHARE OF SEGMENT</span>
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
function ylab(ticks, yp, f){ ticks.forEach(function(t){ T(margin.left - 6, yp(t) + 3, f(t), "end", 8.5, "#aaaaaa"); }); }
function axes(){ L(margin.left, FLOOR, RIGHT, FLOOR, "#d8d8d8", 1); L(margin.left, MT, margin.left, FLOOR, "#d8d8d8", 1); }
function lw(s, fs){ return Math.ceil(s.length * fs * 0.68); }
function fmt(v){ return String(Math.round(v)).replace(/\B(?=(\d{3})+(?!\d))/g, ","); }
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 9 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 3, s, "middle", 9, "#111111", "700"); }
var navy = "#1A3560", dark = "#4A5568", grey = "#56585B", gridline = "#D0D0D0";
var red = "#8A3030", green = "#397955";
svg.setAttribute("role","img");
svg.appendChild(el("title",{}, "Where hybrid and risky activities may overlap"));
Rc(0,0,W,H,"#FFFFFF");
function text(x,y,value,align,size,color,weight) {
  return T(x,y,value,align || "start",size || 13,color || dark,weight);
}
function mark(x,y,s){
  var w=Math.max(36,Math.ceil(s.length*7)+12);
  x=Math.min(W-w-5,Math.max(x,2));
  svg.appendChild(el("rect",{x:x,y:y,width:w,height:16,fill:"#E8A825",rx:3}));
  text(x+w/2,y+12,s,"middle",10,"#111111","700");
}
function horizontal(ticks, y, format, x1, x2){
  ticks.forEach(function(t){
    L(x1,y(t),x2,y(t),gridline,.7,null,.7);
    text(x1-8,y(t)+4,format(t),"end",12,grey);
  });
}

var rows = [["Speculative-active","Leverage",27,54.5],["Speculative-active","Trade copying",42,54.5],["Risk-exposed active","Leverage",71,84.5],["Risk-exposed active","Trade copying",73,84.5]];
var x=function(v){return 192+v*4.35;};
[0,25,50,75,100].forEach(function(v){
  L(x(v),32,x(v),251,gridline,.7,null,.75);
  text(x(v),273,v+"%","middle",13,grey);
});
rows.forEach(function(r,i){
  var y=66+i*48+(i>=2?9:0), c=i<2?navy:red;
  text(6,y-3,r[0],"start",13,dark,"700");
  text(6,y+14,r[1],"start",12,grey);
  L(x(r[2]),y,x(r[3]),y,c,3);
  Ci(x(r[2]),y,5,c); Ci(x(r[3]),y,5,c);
  if(i===2)mark(x(r[2])-22,y-25,r[2]+"%");
  else text(x(r[2])-9,y-9,r[2]+"%","middle",12,c);
  text(x(r[3])+11,y+4,r[3]+"%","start",12,c);
});
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">OSC, Policy Forum 2026, slides 10–11 | HDQ calculation &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Ranges are mathematical bounds using rounded marginals and a common respondent base. They do not show the location or current use of leverage.</p>

<h2>A wider overlap in the more exposed group</h2>
<p>The OSC’s risk-exposed active profile reports 84% hybrid, 88% prior use of leverage and 90% copying another investor’s trades. Under the same assumptions the minimum hybrid-and-leverage overlap is 71%, while the minimum hybrid-and-copying overlap is 73%. The corresponding floors for the speculative-active group are 27% and 42%. Each floor comes from the two relevant percentages separately. The pairs may include many of the same people, so adding the two floors would double-count an unknown share.</p>
<p>The two pairwise floors also leave a question about the same people. Using the three published shares together, at least 60.5% of the risk-exposed active group must be hybrid investors who have both used leverage and copied another investor’s trades, if all three shares use a common base and were rounded to the nearest point. The corresponding floor for the speculative-active group is 15.5%. The calculation subtracts 200 percentage points from the sum of the three rounding-adjusted shares. It identifies overlap in reported experiences. It cannot identify whether leverage financed a copied trade.</p>
<p>There is a simple way to see what the calculation says. Imagine a group of 100 at the published speculative-active percentages. Of 74 people who report leverage, at most 46 can be outside the hybrid group. That leaves at least 28 inside it. The resulting bound is arithmetic, with no independence assumption. It is also conditional. The public slides do not show the item-level bases or a cross-tab, and different question filters or significant non-response would prevent that calculation from describing actual overlap.</p>
<p>The differences across the profiles also need context. The OSC built the segments to distinguish investors with different experiences and risk characteristics. The segment-specific percentages cannot be applied to all advised clients or all Ontario investors. The published marginals cannot establish that receiving advice caused any of the behaviours. Prior use of leverage is also different from current indebtedness, and copying a trade says little about position size or financing. The figures say nothing about whether a particular advisor already knew about both sides of a client’s portfolio.</p>
<h2>A review can distinguish a position from its financing</h2>
<p>Consider two illustrative households with the same $50,000 in an advised account and the same $20,000 outside holding. One household bought that holding with savings. The other put in $8,000 and funded the remaining $12,000 with borrowing. If the outside holding falls 30%, both lose $6,000 on the position. The second household’s equity in it falls from $8,000 to $2,000 before interest and expenses. Depending on the borrowing terms, it could also need liquidity at short notice. A holdings list would show identical assets while leaving that distinction invisible.</p>
<p>The useful conversation begins with the financing. An advisor could ask whether any investments anywhere in the household are funded by margin, a line of credit or other borrowing and, where relevant, what security supports the loan and what could trigger a demand for cash. Someone who says they copy trades can also be describing anything from a small cash purchase to a strategy they repeat in size. The funding and exit terms matter more to a financial plan than the source of a trade idea alone.</p>
<p>The OSC’s contribution is to make the mix of behaviours visible in different groups. HDQ’s calculation gives a lower and upper bound on that mix under stated assumptions. A current household balance sheet and a direct conversation are what turn the possibility into a fact for an individual file.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www.capitalmarketstribunal.ca/sites/default/files/2026-11/policy-forum_20261103_risk-exposures-outcomes-segmentation.pdf">OSC policy forum, November 2026, segment profiles on slides 10–11</a></li>
<li><a href="https://www.newswire.ca/news-releases/osc-publishes-new-research-on-investor-segments-and-risk-patterns-to-strengthen-investor-protection-855934086.html">OSC research release, November 16, 2026</a></li>
</ul>',
  '<p>Ask where household investments are held and how they are financed. For each material outside position, record the borrowing balance, collateral and cash-call terms. Run the loss test against the cash the household could actually raise.</p>',
  '',
  '[{"value": "84%", "label": "Hybrid share in the OSC’s risk-exposed active segment"}, {"value": "88%", "label": "Share reporting prior use of leverage in that segment"}, {"value": "~71%", "label": "Minimum hybrid and leverage overlap, assuming a common base and allowing for rounding"}, {"value": "60.5%", "label": "Minimum overlap of hybrid investing, past leverage and trade copying in the most risk-exposed segment, assuming a common base and rounding"}]',
  'behaviour-179.jpg',
  'An illustrative counterweight hangs beneath a shelf, where a load can sit outside the visible surface.',
  3,
  '2026-12-07T07:20:32',
  'entity:osc,theme:investor-behaviour,theme:leverage,theme:suitability',
  1,
  'OSC policy forum, November 2026, segment profiles on slides 10–11 | https://www.capitalmarketstribunal.ca/sites/default/files/2026-11/policy-forum_20261103_risk-exposures-outcomes-segmentation.pdf
OSC research release, November 16, 2026 | https://www.newswire.ca/news-releases/osc-publishes-new-research-on-investor-segments-and-risk-patterns-to-strengthen-investor-protection-855934086.html'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/07/quebec-resp-age-15-fourth-qualifying-year',
  'tax',
  'article',
  'A $100 December RESP Deposit Can Keep Two Grant Years Open for a Québec Teen',
  'A fourth qualifying year can satisfy Ottawa’s older-teen test. Québec adds a separate condition at age 16 or 17 that depends on payment of the federal grant.',
  '<p>For a Québec beneficiary who turns 15 in 2026 and has exactly three qualifying $100 years, a fourth $100 year completed by December 31 can preserve eligibility for the federal education savings grant at ages 16 and 17. Québec also requires the federal grant to have been paid for the older teen for a contribution made in the relevant year. A missing contribution and a missing grant payment call for different fixes.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>A family that has put $100 into a child’s RESP in each of three prior years can face an unexpectedly small December decision. If the child turns 15 this year, another $100 contribution, retained and properly recorded for that beneficiary, can complete the four-year history required to keep the federal grant available at ages 16 and 17. A $100 contribution made in January 2027 comes after the window for that test.</p>
<p>Federal regulations offer two routes. The first is at least $2,000 in contributions made and not withdrawn before the year the beneficiary turns 16. The second is at least $100 in contributions made and not withdrawn in each of any four years before that year. The amounts are tested for the beneficiary across one or more RESPs. Each year counts once. Deposits in two plans can therefore make up one qualifying year, and two deposits in a single year cannot create two years of history.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;box-sizing:border-box;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">WHAT A DECEMBER RESP DEPOSIT CAN CHANGE</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">$100</span>
<span style="font-size:13px;color:#56585B;">CAN COMPLETE A FOURTH YEAR</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">ILLUSTRATIVE AGE-15 HISTORY</span>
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
function ylab(ticks, yp, f){ ticks.forEach(function(t){ T(margin.left - 6, yp(t) + 3, f(t), "end", 8.5, "#aaaaaa"); }); }
function axes(){ L(margin.left, FLOOR, RIGHT, FLOOR, "#d8d8d8", 1); L(margin.left, MT, margin.left, FLOOR, "#d8d8d8", 1); }
function lw(s, fs){ return Math.ceil(s.length * fs * 0.68); }
function fmt(v){ return String(Math.round(v)).replace(/\B(?=(\d{3})+(?!\d))/g, ","); }
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 9 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 3, s, "middle", 9, "#111111", "700"); }
var navy = "#1A3560", dark = "#4A5568", grey = "#56585B", gridline = "#D0D0D0";
var red = "#8A3030", green = "#397955";
svg.setAttribute("role","img");
svg.appendChild(el("title",{}, "What a December RESP deposit can change"));
Rc(0,0,W,H,"#FFFFFF");
function text(x,y,value,align,size,color,weight) {
  return T(x,y,value,align || "start",size || 13,color || dark,weight);
}
function mark(x,y,s){
  var w=Math.max(36,Math.ceil(s.length*7)+12);
  x=Math.min(W-w-5,Math.max(x,2));
  svg.appendChild(el("rect",{x:x,y:y,width:w,height:16,fill:"#E8A825",rx:3}));
  text(x+w/2,y+12,s,"middle",10,"#111111","700");
}
function horizontal(ticks, y, format, x1, x2){
  ticks.forEach(function(t){
    L(x1,y(t),x2,y(t),gridline,.7,null,.7);
    text(x1-8,y(t)+4,format(t),"end",12,grey);
  });
}

var rows = [["3 years, $300",100,4,400],["2 years, $1,600",100,3,1700],["2 years, $1,600",400,3,2000]];
text(10,43,"History before December","start",15,dark,"700");
text(225,43,"Deposit","start",15,dark,"700");
text(329,43,"$100 years","start",15,dark,"700");
text(493,43,"Retained total","start",15,dark,"700");
rows.forEach(function(r,i){
  var y=95+i*61;
  Rc(0,y-25,675,49,i===1?"#FCF5F4":"#F0F6F0");
  text(10,y+5,r[0],"start",16,dark,"700");
  if(i===0)mark(223,y-8,"$"+r[1]);else text(226,y+5,"$"+r[1]);
  for(var j=0;j<4;j++){Ci(348+j*26,y,7,j<r[2]?(r[2]===4?green:navy):"#FFFFFF");if(j>=r[2])L(342+j*26,y,354+j*26,y,gridline,1.4);}
  text(496,y+5,"$"+fmt(r[3]),"start",16,r[3]>=2000?green:dark,"700");
});
text(10,285,"Qualifying outcome: four $100 years or at least $2,000 retained","start",14,dark,"700");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Canada Education Savings Regulations, s. 4 | HDQ scenarios &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">These are contributions retained for one beneficiary. Federal history can qualify by either route. Payment and Québec eligibility have additional conditions.</p>

<h2>What changes the December decision</h2>
<p>Suppose two grandparents each contributed $50 for the same child in 2024, and the parents contributed $100 in each of 2023 and 2025. If the deposits are documented and retained, the child enters December with three $100 years. A fresh $100 recorded in 2026 makes four. In a second example the family has only two qualifying years and $1,600 in total retained contributions. A $100 deposit still leaves both tests short, but $400 would bring the retained total to $2,000, assuming sufficient contribution capacity and all other requirements are met.</p>
<p>A withdrawal can make an old summary misleading. A file with four calendar years showing deposits may have just three years that still clear $100 under the federal rule. When a plan has moved between institutions, the current balance blends contributions, investment returns and potentially government incentives. The subscriber needs the dated contribution and withdrawal history attributed to the beneficiary, including the transfer records where applicable. A promoter can also confirm its deadline for getting an intended December deposit recorded in time.</p>
<h2>The provincial credit has a second gate</h2>
<p>Québec’s Taxation Act ties older-teen eligibility to federal grant payment. The 2021 amendment defines the eligible 16- or 17-year-old by reference to a CES grant paid for the year in relation to a contribution made for the beneficiary in that year. Revenu Québec also lists the general requirements, including Québec residence at December 31, a social insurance number and beneficiary status in the plan. The contribution-history test gets a family through one gate. The status of the grant transaction becomes important when a promoter works through the provincial claim.</p>
<p>The distinction matters when a family has already met the history requirement. An age-16 grant request may still be pending, have been rejected or show up in a different promoter’s statements. The useful evidence in that case is the transaction’s status, the contribution year to which any federal payment is attributed and which promoter will handle the Québec claim. Federal regulations generally give the trustee up to three years from the contribution date to submit a post-2004 grant application. That application period does not extend the age-15 deadline for making the earlier contributions. It also does not guarantee that a late correction will satisfy the provincial claim or processing rules.</p>
<p>The Québec and federal filing clocks also run differently. Revenu Québec says the trustee ordinarily requests the province’s annual payment within 90 days after year-end and must apply within three years after the contribution year. The federal clock generally runs from the contribution date itself. If a federal transaction is delayed or rejected, the trustee needs to confirm both deadlines and how any corrected grant will be attributed before counting on the provincial incentive.</p>
<p>For scale, an otherwise qualifying $2,500 contribution with ordinary basic room can attract $500 of basic CESG and $250 of basic QESI under the standard rates. Those amounts are illustrative and depend on eligibility, available room, eligible contributions and remaining lifetime limits. The $100 in the first example preserves the contribution history. A federal grant payment and the resulting Québec claim still depend on the later contributions and the conditions in the relevant year.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://laws-lois.justice.gc.ca/eng/regulations/SOR-2005-151/section-4.html">Canada Education Savings Regulations, s. 4(1)(b)–(c)</a></li>
<li><a href="https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/registered-education-savings-plans-resps/canada-education-savings-programs-cesp/canada-education-savings-grant-cesg.html">CRA, Canada Education Savings Grant</a></li>
<li><a href="https://www.publicationsduquebec.gouv.qc.ca/fileadmin/Fichiers_client/lois_et_reglements/RecueilsAnnuels/fr/rla_fr_2021.pdf#page=789">Québec annual statutes 2021, chapter 18, s. 134</a></li>
<li><a href="https://www.revenuquebec.ca/en/citizens/tax-credits/quebec-education-savings-incentive/eligibility-requirements/">Revenu Québec, QESI eligibility</a></li>
<li><a href="https://www.revenuquebec.ca/en/citizens/tax-credits/quebec-education-savings-incentive/determining-the-qesi-amount/">Revenu Québec, QESI calculation</a></li>
<li><a href="https://www.revenuquebec.ca/en/citizens/tax-credits/quebec-education-savings-incentive/how-to-apply-for-the-qesi/">Revenu Québec, how to apply for QESI and trustee deadline</a></li>
</ul>',
  '<p>For a beneficiary turning 15 this year, ask the promoter to reconcile retained contributions by calendar year across all plans and confirm the posting deadline. For a 16- or 17-year-old, request the federal grant transaction status and confirm who will file the Québec claim.</p>',
  '',
  '[{"value": "$100", "label": "Minimum retained contributions in each of four qualifying years"}, {"value": "$2,000", "label": "Alternative cumulative contribution-history threshold"}, {"value": "Dec. 31", "label": "Last day in the age-15 contribution window for a beneficiary turning 15 in 2026"}]',
  'tax-179.jpg',
  'Teenage skates and winter boots sit by an open doorway in this illustration of an age-based cutoff.',
  3,
  '2026-12-07T07:22:32',
  'entity:revenu-quebec,theme:resp,theme:cesg,theme:qesi,theme:year-end-planning',
  1,
  'Canada Education Savings Regulations, s. 4(1)(b)–(c) | https://laws-lois.justice.gc.ca/eng/regulations/SOR-2005-151/section-4.html
CRA, Canada Education Savings Grant | https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/registered-education-savings-plans-resps/canada-education-savings-programs-cesp/canada-education-savings-grant-cesg.html
Québec annual statutes 2021, chapter 18, s. 134 | https://www.publicationsduquebec.gouv.qc.ca/fileadmin/Fichiers_client/lois_et_reglements/RecueilsAnnuels/fr/rla_fr_2021.pdf#page=789
Revenu Québec, QESI eligibility | https://www.revenuquebec.ca/en/citizens/tax-credits/quebec-education-savings-incentive/eligibility-requirements/
Revenu Québec, QESI calculation | https://www.revenuquebec.ca/en/citizens/tax-credits/quebec-education-savings-incentive/determining-the-qesi-amount/
Revenu Québec, how to apply for QESI and trustee deadline | https://www.revenuquebec.ca/en/citizens/tax-credits/quebec-education-savings-incentive/how-to-apply-for-the-qesi/'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/07/ontario-hospitality-insolvency-estates-monthly-breadth',
  'economy',
  'article',
  'Ontario Hospitality Insolvencies Rose in Nine of 12 Months. The Count Is Still Below 2024.',
  'Filings rose from 163 to 236 in the year to September. They were still below the 271 recorded two years earlier, and the increase survives a test that removes the three strongest months.',
  '<p>Ontario accommodation and food-service businesses recorded 236 insolvency filings in the year through September, up from 163. Nine of twelve months rose, and removing the three biggest increases still leaves 38 extra filings. The same 12-month count stood at 271 in September 2024. The rebound is broad across the calendar, with a lower level than two years earlier.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Ontario’s accommodation and food-service industry recorded 73 more insolvency filings in the 12 months through September than in the preceding 12 months. The increase, from 163 to 236, came during a period when business insolvencies nationally fell 5.6%, according to the Office of the Superintendent of Bankruptcy. The national release singled out accommodation and food services as one of the industries with a large increase. The Ontario data reveal how consistently that increase appeared over the year.</p>
<p>HDQ rebuilt both Ontario windows from the OSB’s September industry file, using October through September in each year. Nine of the twelve matched months were higher. The biggest increases were 12 apiece in March and June. September added ten, but October, March and June each added more. Even leaving September out of both windows produces 213 versus 150 filings, an increase of 63 across the remaining eleven months.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;box-sizing:border-box;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">ONTARIO HOSPITALITY FILINGS ROSE IN MOST MATCHED MONTHS</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">+73</span>
<span style="font-size:13px;color:#56585B;">FILINGS YEAR OVER YEAR</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">LATEST 12 MONTHS TO SEPTEMBER</span>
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
function ylab(ticks, yp, f){ ticks.forEach(function(t){ T(margin.left - 6, yp(t) + 3, f(t), "end", 8.5, "#aaaaaa"); }); }
function axes(){ L(margin.left, FLOOR, RIGHT, FLOOR, "#d8d8d8", 1); L(margin.left, MT, margin.left, FLOOR, "#d8d8d8", 1); }
function lw(s, fs){ return Math.ceil(s.length * fs * 0.68); }
function fmt(v){ return String(Math.round(v)).replace(/\B(?=(\d{3})+(?!\d))/g, ","); }
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 9 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 3, s, "middle", 9, "#111111", "700"); }
var navy = "#1A3560", dark = "#4A5568", grey = "#56585B", gridline = "#D0D0D0";
var red = "#8A3030", green = "#397955";
svg.setAttribute("role","img");
svg.appendChild(el("title",{}, "Ontario hospitality filings rose in most matched months"));
Rc(0,0,W,H,"#FFFFFF");
function text(x,y,value,align,size,color,weight) {
  return T(x,y,value,align || "start",size || 13,color || dark,weight);
}
function mark(x,y,s){
  var w=Math.max(36,Math.ceil(s.length*7)+12);
  x=Math.min(W-w-5,Math.max(x,2));
  svg.appendChild(el("rect",{x:x,y:y,width:w,height:16,fill:"#E8A825",rx:3}));
  text(x+w/2,y+12,s,"middle",10,"#111111","700");
}
function horizontal(ticks, y, format, x1, x2){
  ticks.forEach(function(t){
    L(x1,y(t),x2,y(t),gridline,.7,null,.7);
    text(x1-8,y(t)+4,format(t),"end",12,grey);
  });
}

var rows = [{"month":"Oct","prior":11,"latest":22,"prior_bankruptcies":8,"prior_proposals":3,"latest_bankruptcies":18,"latest_proposals":4,"delta":11},{"month":"Nov","prior":10,"latest":17,"prior_bankruptcies":8,"prior_proposals":2,"latest_bankruptcies":14,"latest_proposals":3,"delta":7},{"month":"Dec","prior":15,"latest":14,"prior_bankruptcies":9,"prior_proposals":6,"latest_bankruptcies":7,"latest_proposals":7,"delta":-1},{"month":"Jan","prior":15,"latest":11,"prior_bankruptcies":14,"prior_proposals":1,"latest_bankruptcies":10,"latest_proposals":1,"delta":-4},{"month":"Feb","prior":13,"latest":16,"prior_bankruptcies":12,"prior_proposals":1,"latest_bankruptcies":11,"latest_proposals":5,"delta":3},{"month":"Mar","prior":15,"latest":27,"prior_bankruptcies":11,"prior_proposals":4,"latest_bankruptcies":20,"latest_proposals":7,"delta":12},{"month":"Apr","prior":19,"latest":27,"prior_bankruptcies":17,"prior_proposals":2,"latest_bankruptcies":22,"latest_proposals":5,"delta":8},{"month":"May","prior":14,"latest":20,"prior_bankruptcies":10,"prior_proposals":4,"latest_bankruptcies":17,"latest_proposals":3,"delta":6},{"month":"Jun","prior":8,"latest":20,"prior_bankruptcies":7,"prior_proposals":1,"latest_bankruptcies":19,"latest_proposals":1,"delta":12},{"month":"Jul","prior":13,"latest":23,"prior_bankruptcies":11,"prior_proposals":2,"latest_bankruptcies":19,"latest_proposals":4,"delta":10},{"month":"Aug","prior":17,"latest":16,"prior_bankruptcies":12,"prior_proposals":5,"latest_bankruptcies":10,"latest_proposals":6,"delta":-1},{"month":"Sep","prior":13,"latest":23,"prior_bankruptcies":11,"prior_proposals":2,"latest_bankruptcies":20,"latest_proposals":3,"delta":10}];
var y=function(v){return 197-v*11;};
horizontal([-5,0,5,10,15],y,function(v){return v>0?"+"+v:v;},50,652);
L(50,y(0),652,y(0),dark,1.2);
rows.forEach(function(r,i){
  var x=62+i*49,v=r.delta;
  Rc(x,Math.min(y(0),y(v)),31,Math.abs(y(0)-y(v)),v>0?red:green);
  text(x+15,y(v)+(v>0?-6:15),(v>0?"+":"")+v,"middle",12,dark,"700");
  text(x+15,275,r.month,"middle",12,grey);
  if(i===11){
    L(x-3,y(7),x+34,y(7),"#FFFFFF",1.4,"3 2");
    mark(x-34,y(7)+6,"+7 grouped");
  }
});
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">OSB, September 2026 NAICS monthly file | HDQ calculation &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Monthly change compares each month with the same month a year earlier. One September grouping sensitivity lowers the September increase from 10 to 7.</p>

<p>The increase also survives removing October, March and June, the three largest contributors. The other nine months account for 38 extra filings, with six registering increases. A longer comparison changes the reading of the headline. The September 2024 trailing total was 271 in the same OSB vintage, so the latest 236 is still 35 filings, or about 13%, below the level two years earlier. The rebound is spread across months, while its size depends on the unusually low year used for comparison.</p>
<h2>What four court orders can do to the count</h2>
<p>MNP lists four separate September 9 bankruptcy orders on one engagement page for related Popeyes restaurant operators. Those are four legal estates. A lender trying to count independent shocks might treat them as one event after verifying the relationships. In a sensitivity test that assumes all four are included in the Ontario industry series, replacing four filings with one lowers the latest full-year figure from 236 to 233. The rise falls from 73 to 70, or from about 45% to about 43%. In September itself that change would reduce the increase from ten to seven.</p>
<p>The public OSB table doesn’t identify the estates that make up each industry cell. The trustee page independently documents the four orders, but it doesn’t tell a reader how each entity was coded in the aggregate file. The grouping is therefore a test of how much one plausible concentration could matter. Other linked cases could change the result, including in the earlier window. The evidence establishes breadth across calendar months. It cannot establish the number of distinct owners, locations or financing events.</p>
<p>The mix of filings adds another detail. Bankruptcies rose from 130 to 187 and proposals from 33 to 49. Bankruptcies contributed 57 of the 73 extra filings, about 78%. Their share of all filings actually edged down, from roughly 80% to 79%. The rise therefore reflects more filings in both categories, with no meaningful shift toward a larger bankruptcy share.</p>
<h2>The relevant exposure depends on the borrower</h2>
<p>A landlord with leases to four legal entities might need to deal with four insolvency estates but be exposed to one operator’s funding problem. A supplier with unrelated franchisees may face several separate exposures to the same brand or operating conditions. The public counts show changes in the volume of formal filings. They lack a denominator for the number of businesses at risk and cannot identify which exposures share guarantees or ownership.</p>
<p>The most informative comparison is between the filing data and the relationships inside a portfolio. One linked case can matter to a particular creditor out of proportion to its weight in the province. At the industry level, the September cluster leaves the increase visible across other months and in both bankruptcies and proposals. Establishing how much of that increase came from independent borrowers would require estate-level matching in both years.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://ised-isde.canada.ca/site/office-superintendent-bankruptcy/sites/default/files/documents/historical_insolvency_statistics_-_naics_monthly_sept_2026.csv">Office of the Superintendent of Bankruptcy, September 2026 NAICS monthly CSV, Ontario</a></li>
<li><a href="https://ised-isde.canada.ca/site/office-superintendent-bankruptcy/en/statistics-and-research/insolvency-statistics-canada-september-2026">OSB, September 2026 release</a></li>
<li><a href="https://mnpdebt.ca/en/corporate/corporate-engagements/popeyes">MNP, four Popeyes bankruptcy orders and trustee notices, September 9, 2026</a></li>
</ul>',
  '<p>Use the 2024 and 2025 comparators when discussing the increase. For clients with commercial exposure, map leases and receivables to related operators, guarantors and lenders. Legal estate counts and independent borrower exposures answer different questions.</p>',
  '',
  '[{"value": "236", "label": "Ontario accommodation and food-service filings in the latest 12 months"}, {"value": "+73", "label": "Change from the previous 12 months"}, {"value": "9 of 12", "label": "Months with higher filings than a year earlier"}, {"value": "271", "label": "Comparable twelve-month count through September 2024"}]',
  'economy-179.jpg',
  'An illustrative restaurant kitchen after service, with several vacant equipment connections.',
  3,
  '2026-12-07T07:24:32',
  'entity:osb,theme:insolvency,theme:ontario,theme:food-services,theme:commercial-credit',
  1,
  'Office of the Superintendent of Bankruptcy, September 2026 NAICS monthly CSV, Ontario | https://ised-isde.canada.ca/site/office-superintendent-bankruptcy/sites/default/files/documents/historical_insolvency_statistics_-_naics_monthly_sept_2026.csv
OSB, September 2026 release | https://ised-isde.canada.ca/site/office-superintendent-bankruptcy/en/statistics-and-research/insolvency-statistics-canada-september-2026
MNP, four Popeyes bankruptcy orders and trustee notices, September 9, 2026 | https://mnpdebt.ca/en/corporate/corporate-engagements/popeyes'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/07/solar-module-us-certification-duty-border-cost',
  'geo',
  'article',
  'A Solar Importer’s Certification Can Move the U.S. Duty Bill by US$200,000',
  'On a covered one-megawatt shipment valued at US$0.20 per watt, the new Section 232 charge turns on whether the importer can certify the sale or contract.',
  '<p>A covered one-megawatt solar shipment entered at US$0.20 per watt would incur US$210,000 of Section 232 duties under the U.S. certification path and US$410,000 at the full specific rate, assuming the same 15% ad valorem duty. Canada’s September decision ending duties on certain Chinese modules does not change the U.S. calculation. For a buyer or lender, the entry classification and sale terms can move the cost as much as the factory quote.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Two consignments can have the same customs value and nameplate wattage and still incur different U.S. border charges. Under U.S. solar duties effective December 4, the difference can depend on what the importer is able to certify about a subsequent sale or a pre-existing contract. That distinction matters for a Canadian supplier weighing cross-border orders and for a project lender using delivered equipment cost as an input.</p>
<p>For a covered crystalline module shipment under the general 15% rate, U.S. Customs and Border Protection describes two layers of Section 232 duty. The percentage charge applies to entered value. A second charge is tied to US$0.38 a watt. Under the certified module heading 9903.45.46, it is the shortfall between the floor and entered value per watt, with zero due for that layer at or above the floor. Under heading 9903.45.50, the specific duty is the entire US$0.38 a watt. This comparison assumes a shipment covered by those headings and no applicable exclusions.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;box-sizing:border-box;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">TWO U.S. DUTY PATHS FOR IDENTICAL SOLAR MODULES</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">20¢/W</span>
<span style="font-size:13px;color:#56585B;">DUTY GAP AT 20¢ ENTERED VALUE</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">U.S. CENTS PER WATT</span>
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
function ylab(ticks, yp, f){ ticks.forEach(function(t){ T(margin.left - 6, yp(t) + 3, f(t), "end", 8.5, "#aaaaaa"); }); }
function axes(){ L(margin.left, FLOOR, RIGHT, FLOOR, "#d8d8d8", 1); L(margin.left, MT, margin.left, FLOOR, "#d8d8d8", 1); }
function lw(s, fs){ return Math.ceil(s.length * fs * 0.68); }
function fmt(v){ return String(Math.round(v)).replace(/\B(?=(\d{3})+(?!\d))/g, ","); }
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 9 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 3, s, "middle", 9, "#111111", "700"); }
var navy = "#1A3560", dark = "#4A5568", grey = "#56585B", gridline = "#D0D0D0";
var red = "#8A3030", green = "#397955";
svg.setAttribute("role","img");
svg.appendChild(el("title",{}, "Two U.S. duty paths for identical solar modules"));
Rc(0,0,W,H,"#FFFFFF");
function text(x,y,value,align,size,color,weight) {
  return T(x,y,value,align || "start",size || 13,color || dark,weight);
}
function mark(x,y,s){
  var w=Math.max(36,Math.ceil(s.length*7)+12);
  x=Math.min(W-w-5,Math.max(x,2));
  svg.appendChild(el("rect",{x:x,y:y,width:w,height:16,fill:"#E8A825",rx:3}));
  text(x+w/2,y+12,s,"middle",10,"#111111","700");
}
function horizontal(ticks, y, format, x1, x2){
  ticks.forEach(function(t){
    L(x1,y(t),x2,y(t),gridline,.7,null,.7);
    text(x1-8,y(t)+4,format(t),"end",12,grey);
  });
}

var rows = [[0.1,0.295,0.395],[0.2,0.21,0.41],[0.3,0.125,0.425],[0.38,0.057,0.437],[0.45,0.0675,0.4475]];
var x=function(v){return 55+(v-.10)/.35*580;};
var y=function(v){return 250-v/.50*185;};
horizontal([0,.1,.2,.3,.4,.5],y,function(v){return Math.round(v*100)+"¢";},55,636);
[.10,.20,.30,.38,.45].forEach(function(v){
  text(x(v),273,Math.round(v*100)+"¢","middle",13,grey);
});
text(344,293,"Entered value per watt","middle",13,grey);
text(58,20,"●  Full specific rate","start",14,red,"700");
text(275,20,"●  Certified shortfall","start",14,navy,"700");
[1,2].forEach(function(k){
  var c=k===1?navy:red;
  var p=rows.map(function(r,i){return (i?"L":"M")+x(r[0])+","+y(r[k]);}).join(" ");
  Pa(p,c,1.8);
  Ci(x(.20),y(rows[1][k]),5,c);
});
L(x(.20),y(.21),x(.20),y(.41),dark,1.2,"3 3");
mark(x(.20)+7,y(.31)-8,"20¢ gap");
L(x(.38),56,x(.38),y(0),dark,.75,"3 3");
text(x(.38)-5,48,"38¢ floor","end",13,grey);
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">U.S. Customs and Border Protection, CSMS 70580692 | HDQ scenarios &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Section 232 layers only. Assumes a covered module and 15% ad valorem duty, with no exclusion. One cent per watt equals US$10,000 per megawatt.</p>

<h2>What a one-megawatt example shows</h2>
<p>At one million watts and US$0.20 a watt, the entered value is US$200,000 and the 15% charge is US$30,000 in either example. The certified shortfall charge adds US$180,000, while the full specific rate adds US$380,000. That yields respective charges of US$210,000 and US$410,000 before duties or fees outside the example. At US$0.30 of entered value per watt, the same calculation produces duties of US$125,000 and US$425,000. As entered value rises toward the floor, the certified shortfall falls while the specific charge holds steady.</p>
<p>Adding the entered value to the Section 232 charges gives US$410,000 under certification and US$610,000 at the full specific rate in the US$0.20 example. While both quotes are below the US$0.38 floor, a one-cent reduction in entered value per watt cuts this measure of border cost by only 0.15 cent under certification, versus 1.15 cents at the full specific rate. The shortfall charge absorbs the rest of the certified price concession. For 1 MW that is US$1,500 versus US$11,500 before freight and any other charges.</p>
<p>Certification is about the commercial arrangement. The CBP bulletin describes a qualifying first sale to an unaffiliated U.S. party at or above the relevant price, a path for the qualifying first sale of a downstream product and a path for a time-limited contract fixed on both price and quantity before August 6. A low invoice value alone cannot tell a reader whether certification is available. Nor does eligibility under one provision settle origin or other tariffs. The importer needs enough information to substantiate the treatment for the goods in the entry.</p>
<h2>The Canadian decision changes a different duty</h2>
<p>Canada’s trade tribunal rescinded its order on certain Chinese photovoltaic modules and laminates in September. That ended the Canadian anti-dumping and countervailing duties associated with that order. It was an action on specified imports into Canada. A shipment moving from a Canadian warehouse into the U.S. has its own product, origin and entry analysis. Customs value under the U.S. rule should also be kept separate from the first unaffiliated sale price on which certification can depend.</p>
<p>The size of the illustration shows why sourcing could change. Canadian Solar disclosed in its December 3 results that its Texas module lines reached 10 GWp of nameplate capacity and that its first Indiana cell phase entered full-scale production October 1. Those facts demonstrate a manufacturing alternative within one supplier’s network. They give no shipment-level basis for estimating Canadian industry exposure or the share of U.S. orders that can use domestic production.</p>
<p>The exposed dollars on an actual contract can be estimated when classification, origin, wattage, entered value and the certification basis are available. HDQ’s comparison fixes those physical inputs and changes the documented entry path. The difference is a conditional procurement exposure. An industry-wide estimate would also need current, in-scope wattage and contract coverage.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://content.govdelivery.com/accounts/USDHSCBP/bulletins/434f9d4">U.S. CBP CSMS 70580692, December 3, 2026, headings 9903.45.40, .46 and .50</a></li>
<li><a href="https://tcce-citt.gc.ca/en/news/tribunal-terminates-expiry-review-photovoltaic-modules-and-laminates-china">Canadian International Trade Tribunal, RR-2020-001, September 17, 2026</a></li>
<li><a href="https://canadiansolar.gcs-web.com/news-releases/news-release-details/canadian-solar-reports-third-quarter-2026-results">Canadian Solar, third-quarter results, December 3, 2026</a></li>
</ul>',
  '<p>Ask the importer or broker for a written duty build-up showing origin, classification, entered value, wattage and the certification basis. Compare bids on the same delivered-cost scope and ask who bears the cost if a qualifying sale or contract falls through.</p>',
  '',
  '[{"value": "US$0.38/W", "label": "U.S. module minimum price or specific duty, depending on entry treatment"}, {"value": "US$200,000", "label": "Certification-related difference in the 1 MW example"}, {"value": "Dec. 4", "label": "Effective date for covered U.S. entries"}]',
  'geo-179.jpg',
  'A crystalline photovoltaic module sits edge-on in a quality-control fixture in this illustrative photograph.',
  3,
  '2026-12-07T07:26:32',
  'entity:cbp,entity:citt,theme:solar,theme:section-232,theme:import-duties',
  1,
  'U.S. CBP CSMS 70580692, December 3, 2026, headings 9903.45.40, .46 and .50 | https://content.govdelivery.com/accounts/USDHSCBP/bulletins/434f9d4
Canadian International Trade Tribunal, RR-2020-001, September 17, 2026 | https://tcce-citt.gc.ca/en/news/tribunal-terminates-expiry-review-photovoltaic-modules-and-laminates-china
Canadian Solar, third-quarter results, December 3, 2026 | https://canadiansolar.gcs-web.com/news-releases/news-release-details/canadian-solar-reports-third-quarter-2026-results'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/07/descartes-baseline-margin-conversion-hurdle',
  'market',
  'article',
  'Descartes Starts Below 40% Again. The Revenue It Needs Depends on What It Keeps.',
  'Eight quarters of disclosures show how far reported margins have landed above the opening baseline. The latest quarter’s dollar hurdle can be calculated, but the historical gap includes acquisitions and currency.',
  '<p>Descartes opened fiscal Q4 with US$72.5 million of baseline calibration on US$187 million of baseline revenue, or 38.8%. Its prior eight baseline ratios were also below 40%, and subsequent reported adjusted EBITDA margins exceeded 44% in each. A simplified bridge puts the initial gap to 40% at US$2.3 million. The amount of additional revenue required depends on what it contributes after associated costs.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Descartes’ 38.8% opening calibration for the January quarter looks low beside its 40%–45% adjusted EBITDA operating range. The apparent gap has a history. HDQ matched the Waterloo logistics software company’s baseline disclosures to reported results across eight completed quarters. Every baseline ratio was below 40%. Every reported adjusted EBITDA margin was above 44%. The opening figure measures contracted and visible activity on the company’s planning assumptions, which leaves room for revenue and costs to develop during the quarter.</p>
<p>In the latest baseline, dated November 1, Descartes estimated US$187 million in revenue and US$114.5 million in operating expenses, a spread of US$72.5 million. The comparable September 1 snapshot for fiscal Q3 was US$69.5 million on US$181 million in revenue. That quarter eventually produced US$99.9 million of adjusted EBITDA on US$218.3 million of revenue. The differences were US$30.4 million and US$37.3 million, respectively, using the published rounded figures.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;box-sizing:border-box;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">DESCARTES’ PLANNING SNAPSHOTS WERE ALL BELOW 40%</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">38.8%</span>
<span style="font-size:13px;color:#56585B;">LATEST OPENING BASELINE RATIO</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">FISCAL QUARTERS</span>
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
function ylab(ticks, yp, f){ ticks.forEach(function(t){ T(margin.left - 6, yp(t) + 3, f(t), "end", 8.5, "#aaaaaa"); }); }
function axes(){ L(margin.left, FLOOR, RIGHT, FLOOR, "#d8d8d8", 1); L(margin.left, MT, margin.left, FLOOR, "#d8d8d8", 1); }
function lw(s, fs){ return Math.ceil(s.length * fs * 0.68); }
function fmt(v){ return String(Math.round(v)).replace(/\B(?=(\d{3})+(?!\d))/g, ","); }
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 9 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 3, s, "middle", 9, "#111111", "700"); }
var navy = "#1A3560", dark = "#4A5568", grey = "#56585B", gridline = "#D0D0D0";
var red = "#8A3030", green = "#397955";
svg.setAttribute("role","img");
svg.appendChild(el("title",{}, "Descartes planning snapshots versus reported adjusted EBITDA margins"));
Rc(0,0,W,H,"#FFFFFF");
function text(x,y,value,align,size,color,weight) {
  return T(x,y,value,align || "start",size || 13,color || dark,weight);
}
function mark(x,y,s){
  var w=Math.max(36,Math.ceil(s.length*7)+12);
  x=Math.min(W-w-5,Math.max(x,2));
  svg.appendChild(el("rect",{x:x,y:y,width:w,height:16,fill:"#E8A825",rx:3}));
  text(x+w/2,y+12,s,"middle",10,"#111111","700");
}
function horizontal(ticks, y, format, x1, x2){
  ticks.forEach(function(t){
    L(x1,y(t),x2,y(t),gridline,.7,null,.7);
    text(x1-8,y(t)+4,format(t),"end",12,grey);
  });
}

var rows = [["Q4 FY25",38.062283737024224,44.776119402985074],["Q1 FY26",38.275862068965516,44.516893894487254],["Q2 FY26",38.538205980066444,44.605116796440484],["Q3 FY26",38.73015873015873,45.55141182738413],["Q4 FY26",38.81987577639752,46.00622406639004],["Q1 FY27",39.329268292682926,46.38429752066116],["Q2 FY27",39.349112426035504,46.941819990054704],["Q3 FY27",38.39779005524862,45.762711864406775],["Q4 FY27",38.770053475935825,null]];
var x=function(v){return 116+(v-36)/13*526;};
[36,38,40,42,44,46,48].forEach(function(v){
  L(x(v),51,x(v),309,v===40?dark:gridline,v===40?1.3:.6,v===40?"3 3":null,.85);
  text(x(v),329,v+"%","middle",12,grey);
});
text(8,23,"●  Baseline ratio","start",14,navy,"700");
text(244,23,"●  Reported adjusted EBITDA margin","start",14,green,"700");
rows.forEach(function(r,i){
  var y=65+i*27;
  text(8,y+4,r[0],"start",13,dark);
  if(r[2]!==null){L(x(r[1]),y,x(r[2]),y,gridline,1.5);Ci(x(r[2]),y,5,green);}
  Ci(x(r[1]),y,4.5,navy);
  if(r[2]===null)mark(x(r[1])+9,y-8,"38.8% baseline");
});
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Descartes MD&amp;A, investor presentation and releases | HDQ calculation &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Baseline calibration divided by baseline revenue versus reported adjusted EBITDA divided by reported revenue. The two measures differ in scope. FY27 Q4 is open.</p>

<h2>The historical spread includes more than conversion</h2>
<p>Across the eight completed quarters, the adjusted EBITDA outcome exceeded the baseline calibration by US$19.6 million to US$30.4 million. Six quarters landed between about US$19.6 million and US$26.2 million. The two most recent printed gaps were US$27.9 million and US$30.4 million. The revenue base grew over the sample, and the comparison mixes a planning measure with a reported non-GAAP result. It provides historical scale while leaving the sources of the difference unresolved.</p>
<p>Descartes excludes expected new business and associated costs from its baseline and measures it using specified exchange rates. Management sometimes adjusts the snapshot for acquisitions closed after the first day and before filing. The company dated the Q3 snapshot September 1, one month into the quarter. Extensiv closed on that date, and the company’s latest filings detail the acquisition period and combined contributions from multiple acquisitions. They do not report a separate integration margin for each deal. Comparing two spreads cannot isolate organic sales, foreign exchange, the timing of consolidation or the cost effects of integration.</p>
<p>The acquisition note gives one cross-check on scale. The five fiscal 2027 acquisitions contributed US$18.3 million of revenue recognized in Q3 from their respective acquisition dates. The unaudited pro forma table, which assumes a broader set of deals closed on February 1, 2025, puts Q3 revenue at US$223.1 million, or US$4.8 million above actual reported revenue. The two disclosures answer different timing questions. Neither isolates the deal contribution to the US$30.4 million difference between actual adjusted EBITDA and the planning baseline.</p>
<h2>A sales hurdle with a moving denominator</h2>
<p>On its opening base, 40% of US$187 million is US$74.8 million. That is US$2.3 million above the US$72.5 million starting spread. Additional revenue also raises the denominator. In a simplified bridge with all other differences held aside, each US$1 of extra revenue contributing US$0.60 toward adjusted EBITDA advances the company only US$0.20 toward the 40% threshold. The remaining US$0.40 goes toward keeping the ratio at 40% on the larger revenue base.</p>
<p>At that illustrative 60% contribution rate the bridge requires US$11.5 million of revenue above the baseline. At 50% it requires US$23 million. At 70% it takes about US$7.7 million. At 40% added revenue alone never closes the initial dollar gap. A spending change, different mix or currency shift can move the result even when new sales are identical.</p>
<p>The historical numbers make a sub-40% opening ratio familiar for Descartes. The sensitivity identifies the assumption an investor needs to make to connect that starting point to a reported margin. It also shows why comparing the US$2.3 million opening gap with the entire historical EBITDA spread would overstate what the figures tell us about the next quarter.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www.sec.gov/Archives/edgar/data/1050140/000092963826004568/exhibit99-1.htm">Descartes fiscal Q3 2027 MD&amp;A and financial statements, December 2026</a></li>
<li><a href="https://www.descartes.com/resources/news/descartes-announces-fiscal-2027-third-quarter-financial-results">Descartes fiscal Q3 2027 results, December 2, 2026</a></li>
<li><a href="https://www.fool.com/earnings/call-transcripts/2026/12/03/descartes-dsgx-q3-2027-earnings-call-transcript/">Descartes December 2 earnings call, transcript published December 3</a></li>
<li><a href="https://www.descartes.com/resources/news/descartes-announces-fiscal-2027-second-quarter-financial-results">Descartes fiscal Q2 2027 results</a></li>
<li><a href="https://www.descartes.com/sites/default/files/media/documents/2026-09/Q2FY27%20Shareholder%20Report%20Final.pdf">Descartes fiscal Q2 2027 MD&amp;A, September 2026</a></li>
<li><a href="https://www.descartes.com/sites/default/files/media/documents/2026-06/Q1FY27%20Shareholder%20Report%20Final.pdf">Descartes fiscal Q1 2027 MD&amp;A, June 2026</a></li>
<li><a href="https://www.descartes.com/sites/default/files/media/documents/2026-03/Q4FY26%20Shareholder%20Report%20Final.pdf">Descartes fiscal Q4 2026 MD&amp;A, March 2026</a></li>
<li><a href="https://www.descartes.com/sites/default/files/media/documents/2025-12/IR-Presentation-FY26Q3-Final.pdf">Descartes fiscal Q3 2026 investor deck, baseline calibration, December 2025</a></li>
</ul>',
  '<p>Model the January quarter at several contribution rates and track acquisitions and currency separately. When results arrive, compare the EBITDA bridge with operating cash flow and the acquisition note before attributing the spread to organic conversion.</p>',
  '',
  '[{"value": "38.8%", "label": "Fiscal Q4 2027 opening calibration divided by baseline revenue"}, {"value": "US$2.3M", "label": "Baseline-dollar gap to 40% on the opening revenue base"}, {"value": "US$11.5M", "label": "Illustrative extra revenue required at a 60% incremental contribution rate"}]',
  'market-179.jpg',
  'Cartons move toward two lanes on an illustrative logistics conveyor.',
  3,
  '2026-12-07T07:28:32',
  'entity:descartes,theme:logistics-software,theme:adjusted-ebitda,theme:acquisitions',
  1,
  'Descartes fiscal Q3 2027 MD&A and financial statements, December 2026 | https://www.sec.gov/Archives/edgar/data/1050140/000092963826004568/exhibit99-1.htm
Descartes fiscal Q3 2027 results, December 2, 2026 | https://www.descartes.com/resources/news/descartes-announces-fiscal-2027-third-quarter-financial-results
Descartes December 2 earnings call, transcript published December 3 | https://www.fool.com/earnings/call-transcripts/2026/12/03/descartes-dsgx-q3-2027-earnings-call-transcript/
Descartes fiscal Q2 2027 results | https://www.descartes.com/resources/news/descartes-announces-fiscal-2027-second-quarter-financial-results
Descartes fiscal Q2 2027 MD&A, September 2026 | https://www.descartes.com/sites/default/files/media/documents/2026-09/Q2FY27%20Shareholder%20Report%20Final.pdf
Descartes fiscal Q1 2027 MD&A, June 2026 | https://www.descartes.com/sites/default/files/media/documents/2026-06/Q1FY27%20Shareholder%20Report%20Final.pdf
Descartes fiscal Q4 2026 MD&A, March 2026 | https://www.descartes.com/sites/default/files/media/documents/2026-03/Q4FY26%20Shareholder%20Report%20Final.pdf
Descartes fiscal Q3 2026 investor deck, baseline calibration, December 2025 | https://www.descartes.com/sites/default/files/media/documents/2025-12/IR-Presentation-FY26Q3-Final.pdf'
);
