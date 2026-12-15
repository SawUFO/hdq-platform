INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/15/holiday-card-use-spending-pressure-age-gap',
  'behaviour',
  'article',
  'Holiday Card Plans Look Alike Across Ages. Spending Pressure Does Not.',
  'Adults under 35 reported far more pressure to overspend than people 55 and older, even though both groups were about as likely to rank a credit card first.',
  '<p>Nearly 61% of Canadian adults aged 18 to 34 said they felt pressure to spend more than they could comfortably afford over the holidays, compared with about 27% of adults 55 and older. Yet roughly 63% in each group ranked a credit card as their first choice for holiday purchases. The two answers point to different conversations about the same payment method.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Choosing a credit card at checkout tells you how a purchase will be paid for. It does not tell you whether the cash to clear the statement is already set aside. In the December CTV News/Nanos survey, first-choice card use was clustered tightly across age groups even as self-reported spending pressure fell sharply with age. The distinction matters near the holidays, when a client can intend to pay in full and still be making decisions against a stretched budget.</p>
<h2>The gap is in pressure</h2>
<p>HDQ added the published shares reporting a lot and a little pressure within each age group. Among adults aged 18 to 34, 17.0% reported a lot of pressure and 43.8% a little, putting the combined figure at 60.8%. Among those 55 and older, the corresponding values were 6.9% and 19.8%, or 26.7% combined. The middle age group, 35 to 54, was at 39.4%. The gap between the youngest and oldest groups was 34.1 percentage points.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Card use and pressure by age</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">34.1 pp</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">Survey percentages · Canada</span>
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
var ages=["18–34","35–54","55+"], P=[60.8,39.4,26.7], C=[63.1,60.5,62.3], ys=[63,124,185];
function X(v){return 118+v/75*470;}
[0,15,30,45,60,75].forEach(function(v){L(X(v),39,X(v),225,"#D0D0D0",0.55);T(X(v),243,v+"%","middle",10,"#56585B");});
Rc(121,14,11,8,"#1A3560");T(138,21,"First choice: credit card","start",11,"#56585B");Rc(332,14,11,8,"#8A3030");T(349,21,"Felt pressure to overspend","start",11,"#56585B");
ages.forEach(function(age,i){var y=ys[i];T(100,y+4,age,"end",13,"#4A5568","700");L(X(P[i]),y,X(C[i]),y,"#8B99AF",1.6);Ci(X(P[i]),y,5,"#8A3030");Ci(X(C[i]),y,5,"#1A3560");T(X(P[i]),y+20,P[i].toFixed(1)+"%","middle",11,"#8A3030");T(X(C[i]),y-11,C[i].toFixed(1)+"%","middle",11,"#1A3560");});
pill(656,204,"34.1 pp",8);T(585,229,"pressure gap, 18–34 vs 55+","end",10,"#56585B");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">CTV News and Nanos, Holiday spending and payment methods, December 2026 &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Nanos Research, December 2026, pp. 4 and 6. Different question bases; age-group results do not identify individuals who both used a card and felt pressure.</p>

<p>In the payment-method question, 63.1% of the youngest adults ranked a credit card first, compared with 60.5% of the middle group and 62.3% of the oldest. The youngest-to-oldest spread was 0.8 percentage points. These are weighted, descriptive estimates from different question bases. They show a contrast in aggregate responses. The report does not show which respondents who felt pressure planned to pay by card, much less who expected to carry a balance.</p>
<p>Actual credit records put that last distinction in context. Equifax Canada reported that among active cardholders making payments in September, 62.3% paid in full, 34.6% carried part of their balance and 3.1% made only the minimum payment. Those figures describe a separate population and an earlier month. They cannot be used to estimate holiday borrowing by age. The identical 62.3% numbers from the two sources measure entirely different things.</p>
<p>That leaves a useful distinction for a December cash-flow conversation. A card can be a way to settle a purchase backed by money already available, or it can bridge a gap that will carry into the next statement. Asking what cash is set aside and what else comes due before the payment date gets closer to the financing question than asking which card a client plans to use.</p>
<h2>Sources</h2><ul><li><a href="https://nanos.co/wp-content/uploads/2026/12/2026-3169-CTV-Nov-Holidays-Populated-report.pdf">CTV News and Nanos, Holiday spending and payment methods, December 2026</a></li><li><a href="https://assets.equifax.com/marketing/canada/assets/reports_white_papers/equifax-consumer-credit-trends-report-q3-2026-en.pdf">Equifax Canada, Q3 2026 Consumer Credit Trends</a></li></ul>',
  '<p>Ask what cash is already set aside to clear the statement and which other bills come due first. This separates payment choice from the portion of the balance a household may need to finance.</p>',
  '',
  '[{"value":"60.8%","label":"Holiday spending pressure, ages 18–34"},{"value":"26.7%","label":"Holiday spending pressure, ages 55+"},{"value":"34.1 pp","label":"Pressure gap between the two age groups"},{"value":"0.8 pp","label":"First-choice card gap between those groups"}]',
  'behaviour-186.jpg',
  'Wrapped gifts on a kitchen table illustrate a holiday spending decision made before the bill arrives.',
  3,
  '2026-12-15T05:24:04',
  'theme:household-finances,theme:holiday-spending,theme:credit-cards',
  1,
  'CTV News and Nanos, Holiday spending and payment methods, December 2026 — https://nanos.co/wp-content/uploads/2026/12/2026-3169-CTV-Nov-Holidays-Populated-report.pdf
Equifax Canada, Q3 2026 Consumer Credit Trends — https://assets.equifax.com/marketing/canada/assets/reports_white_papers/equifax-consumer-credit-trends-report-q3-2026-en.pdf'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/15/first-nations-revolving-home-finance-timing',
  'tax',
  'article',
  'Ottawa’s $150 Million Expands On-Reserve Home Financing. The Funding Starts in 2027–28.',
  'Yänonhchia’ uses a revolving lending model and a three-party arrangement. The announcement leaves local access and borrower terms to verify.',
  '<p>Ottawa’s $150-million commitment to expand Yänonhchia’ Housing Finance begins in fiscal 2027–28 and runs for five years. The program is designed to help First Nations borrowers finance homes on reserve without First Nation or Ministerial Loan Guarantees. Whether a household can borrow still depends on a participating lender, community arrangements and the borrower’s ability to repay.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>The December 14 announcement in Wendake gives prospective borrowers a clearer view of the financing model, although the amount and starting year were already in Budget 2026. Indigenous Services Canada says the funding supports a network of Indigenous Financial Institutions that can finance construction, purchases and renovations. Loan repayments go back into the fund to support later borrowers. The federal figure covers establishment and lending activities over five years. The announcement gives no loan entitlement to an individual household and no community-by-community opening date.</p>
<h2>The alternative to a loan guarantee</h2>
<p>The distinction is how the lender is protected. Under the First Nations Market Housing Fund’s separate credit-enhancement route, an approved First Nation can receive housing loan guarantee credit. Yänonhchia’ describes a different model. The lender, borrower and First Nation enter into an arrangement, and the First Nation can pass a resolution approving the occupant’s use of the lot for housing. The operator says that if a borrower defaults, the council may transfer the property to another member willing to take over the payments. The operator also assesses the borrower’s credit strength and capacity to repay.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">A five-year funding window starts in 2027–28</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">$150M</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">Federal fiscal years · C$ total</span>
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
var labels=["2026–27","2027–28","2028–29","2029–30","2030–31","2031–32"],xs=[97,191,285,379,473,567];
Rc(169,83,418,80,"#F0F6F0",1);L(88,144,610,144,"#4A5568",1.7);L(xs[1],144,xs[5],144,"#397955",2.2);
labels.forEach(function(l,i){Ci(xs[i],144,5,i===0?"#8B99AF":"#397955");T(xs[i],179,l,"middle",11,"#56585B",i===1?"700":"400");});
T(380,99,"Five-year announced funding period","middle",14,"#397955","700");pill(430,122,"$150M total",0);
T(97,203,"Before funding starts","middle",10,"#56585B");T(377,218,"No annual disbursement schedule was stated in this announcement","middle",11,"#56585B");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Indigenous Services Canada, Yänonhchia’ housing finance announcement, December 14, 2026 &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Indigenous Services Canada, December 14, 2026. The federal figure is the total over five fiscal years, not an amount per year.</p>

<p>The earlier Quebec experience gives a sense of what has been done. Indigenous Services says the Aboriginal Savings Corporation of Canada had invested more than $28 million in housing loans by March 2026, contributing to approximately 300 homes through construction, purchase or renovation. That is a cumulative lending figure, not the size of a single funding tranche or the average value of a new home. The projects differ in scope, and repayments can support more than one lending cycle.</p>
<p>The government release says the predecessor recorded no loan losses. Yänonhchia’ separately describes two default situations that required intervention. A default requiring intervention can end without a recorded lender loss. Neither account establishes what losses might look like when the model expands to other communities or how often a resolution would be needed.</p>
<p>For a household planning a purchase, the information that can change the timetable is local. A participating lender can identify the current application process, the documentation it needs and how its underwriting works. The First Nation can confirm the process for using the lot. The published announcement supports those questions. It does not establish a uniform rate, a national application date or the number of homes the funding will ultimately support.</p>
<h2>Sources</h2><ul><li><a href="https://www.canada.ca/en/indigenous-services-canada/news/2026/12/yanonhchia-and-indigenous-services-canada-celebrate-the-government-of-canadas-investment-of-150-million-to-expand-first-nations-homeownership-finan.html">Indigenous Services Canada, Yänonhchia’ housing finance announcement, December 14, 2026</a></li><li><a href="https://yahf.ca/">Yänonhchia’ Housing Finance, lending model and FAQ</a></li><li><a href="https://www.fnmhf.ca/our-services/credit-enhancement/">First Nations Market Housing Fund, Credit Enhancement Facility</a></li></ul>',
  '<p>Before including the program in a client’s home purchase plan, confirm current lender participation, application requirements and lot-use arrangements with the lender and First Nation.</p>',
  '',
  '[{"value":"$150M","label":"Federal commitment over five years"},{"value":"2027–28","label":"First funding year"},{"value":">$28M","label":"Predecessor housing loans by March 2026"},{"value":"≈300","label":"Quebec homes supported by the predecessor"}]',
  'tax-186.jpg',
  'Homes beside a winter woodland illustrate the distinction between an announced financing program and the availability of a loan in a particular community.',
  3,
  '2026-12-15T05:26:04',
  'theme:first-nations,theme:housing,theme:home-financing',
  1,
  'Indigenous Services Canada, Yänonhchia’ housing finance announcement, December 14, 2026 — https://www.canada.ca/en/indigenous-services-canada/news/2026/12/yanonhchia-and-indigenous-services-canada-celebrate-the-government-of-canadas-investment-of-150-million-to-expand-first-nations-homeownership-finan.html
Yänonhchia’ Housing Finance, lending model and FAQ — https://yahf.ca/
First Nations Market Housing Fund, Credit Enhancement Facility — https://www.fnmhf.ca/our-services/credit-enhancement/'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/15/october-manufacturing-shipments-new-orders-divergence',
  'economy',
  'article',
  'Ontario and Quebec Supplied 90% of Canada’s October Factory Sales Gain',
  'The two provinces contributed $1.481 billion to the national net increase. Estimated new orders fell while shipments reached a record.',
  '<p>Canadian manufacturers shipped a record $82.3 billion in October, and Ontario and Quebec accounted for about 90% of the $1.641-billion national gain from September. New orders, a separate and less precise measure, fell 1.1%. For clients tied to manufacturing, where shipments rose and whether new work kept pace are separate questions.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>October factory sales were up 2.0% in current dollars and 1.1% in constant dollars, according to Statistics Canada’s December 14 release. Sales rose in 15 of 21 subsectors and in six provinces. That breadth coexisted with a concentration in dollars. Ontario and Quebec supplied most of the national net increase, with different industries driving the gains in the two provinces.</p>
<h2>Where the extra shipments came from</h2>
<p>HDQ compared September’s revised estimates with October’s preliminary results in the same release. Ontario added $898 million and Quebec $583 million. Together, they accounted for $1.481 billion of the $1.641-billion national gain, or 90.2%. The net contribution from the rest of the country was $160 million, combining increases and declines. The 90% describes the change from September. The two provinces accounted for about two-thirds of the October national sales level itself.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">What rose and fell in the October factory release</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">+2.0%</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">Canada · change from September</span>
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
var names=["Current-dollar shipments","Constant-dollar shipments","Estimated new orders","Unfilled orders"], vals=[2,1.1,-1.1,0.1], ys=[62,109,156,203];
function X(v){return 366+109*v;}
[-1,0,1,2].forEach(function(t){L(X(t),39,X(t),223,t===0?"#4A5568":"#D0D0D0",t===0?1.2:0.55);T(X(t),244,t+"%","middle",10,"#56585B");});
vals.forEach(function(v,i){var y=ys[i],c=v<0?"#8A3030":"#397955";T(220,y+5,names[i],"end",13,"#4A5568");Rc(Math.min(X(0),X(v)),y-9,Math.abs(X(v)-X(0)),18,c,1);if(i===0){pill(649,y,"+2.0%",0);}else{T(v<0?X(v)-6:X(v)+7,y+5,(v>0?"+":"")+v.toFixed(1)+"%",v<0?"end":"start",12,c,"700");}});
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Statistics Canada, Monthly Survey of Manufacturing, October 2026, provincial and principal statistics tables &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Statistics Canada, Monthly Survey of Manufacturing released December 14, 2026, principal statistics. The new-orders estimate is flagged for caution.</p>

<p>In Ontario, Statistics Canada pointed to petroleum and coal products, transportation equipment and machinery. In Quebec, primary metals led the rise while beverage and tobacco manufacturing sales fell. Nationally, petroleum and coal products rose 5.5% in current dollars and 3.2% in constant dollars. The agency cited increased production at some refineries following partial September shutdowns. That makes an October shipment gain meaningful without establishing the same pace for the next month.</p>
<p>The principal statistics table puts October new orders at $82.377 billion, down from September’s revised $83.309 billion, while unfilled orders edged up from $136.696 billion to $136.777 billion. Statistics Canada flags the new-orders estimates for caution. New orders reflect shipments plus the change in unfilled orders; a decline in the month-to-month flow and a small increase in the stock of outstanding work can coexist. The calculated new-orders line is not a separate direct survey of future demand.</p>
<p>Canada’s real shipment gain is worth noting, and the Ontario–Quebec concentration says where most of the extra dollars appeared. For a supplier or owner-manager, October is therefore a prompt to separate three things in a forecast: orders already delivered, the work still on the books and the pace at which new work is arriving. One national month of record sales cannot settle the last question for an individual business.</p>
<h2>Sources</h2><ul><li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261214/dq261214b-eng.pdf">Statistics Canada, Monthly Survey of Manufacturing, October 2026, provincial and principal statistics tables</a></li><li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261214/dq261214b-eng.htm">Statistics Canada, The Daily release and notes, December 14, 2026</a></li></ul>',
  '<p>For manufacturing clients, track shipments, backlog and the rate of incoming orders separately. The national October increase is a poor substitute for an individual supplier’s order book.</p>',
  '',
  '[{"value":"90.2%","label":"Ontario and Quebec share of the national net sales gain"},{"value":"$1.481B","label":"Combined shipment gain in the two provinces"},{"value":"+1.1%","label":"National sales in constant dollars"},{"value":"−1.1%","label":"Estimated new orders, month over month"}]',
  'economy-186.jpg',
  'Finished components on a factory floor illustrate the distinction between goods shipped and work newly booked.',
  3,
  '2026-12-15T05:28:04',
  'entity:statistics-canada,theme:manufacturing,theme:business-investment',
  1,
  'Statistics Canada, Monthly Survey of Manufacturing, October 2026, provincial and principal statistics tables — https://www150.statcan.gc.ca/n1/daily-quotidien/261214/dq261214b-eng.pdf
Statistics Canada, The Daily release and notes, December 14, 2026 — https://www150.statcan.gc.ca/n1/daily-quotidien/261214/dq261214b-eng.htm'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/15/defence-critical-minerals-production-gap',
  'geo',
  'article',
  'Canada Produces Nine of the 18 Minerals on Its New Defence List',
  'National Defence puts seven more in the potential-production group and two outside current production. The list sets priorities for analysis.',
  '<p>Canada’s new defence critical minerals framework divides its 18 entries evenly between nine in current Canadian production and nine outside that group. Seven are labelled potential production and two are labelled no production. The categories describe where supply stands in the framework. They provide no timetable for a contract or a project.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>The release published on December 14 gives a defence-specific list with three distinct supply categories. Counting those groups in Figure 1 gives nine in current Canadian production, seven that Canada could potentially produce and two that Canada does not produce. Inclusion has commercial significance as a policy signal. Which group an entry belongs to changes the question investors can reasonably ask about the signal.</p>
<h2>Where the 18 minerals sit today</h2>
<p>The current-production group includes aluminum, copper, gallium, graphite, lithium and nickel, alongside cobalt, germanium and titanium. The potential group includes antimony, bismuth, chromium, manganese, rare earth elements, tantalum and tungsten. Arsenic and beryllium sit in the no-production group. These are National Defence’s classifications. The adjacent activity column describes a different dimension of supply.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">How National Defence groups the 18 minerals</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">9 of 18</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">Count by production category</span>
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
var labels=["Current","Potential","No production"],v=[9,7,2],c=["#1A3560","#397955","#8A3030"];
var X=66, w=550/18;T(66,69,"18 minerals in the initial defence framework","start",15,"#4A5568","700");
for(var i=0;i<3;i++){var n=v[i]*w;Rc(X,109,n-1,49,c[i],1);T(X+n/2,140,String(v[i]),"middle",19,"#FFFFFF","700");T(X+n/2,182,labels[i],"middle",11,"#56585B","700");X+=n;}
pill(260,93,"9 of 18",0);T(66,221,"Potential or no Canadian production: 9 minerals combined","start",12,"#4A5568");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">National Defence, Defence Critical Minerals Framework, Figure 1 and priority areas &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">National Defence, Defence Critical Minerals Framework, Figure 1. Categories are National Defence’s own production classifications.</p>

<p>Rare earth elements illustrate that gap. Figure 1 places them in the potential-production group while listing Canadian processing and advanced projects. Tungsten also appears in that group and has recycling activity listed. The framework separately notes emerging commercial-scale rare earth separation and metallization. Those steps can matter to supply without establishing material volumes in a specific category for a particular buyer. An investor comparing Canadian exposures needs to identify whether an issuer mines feedstock, converts it or proposes to build that capability.</p>
<p>National Defence says the list will inform demand analysis, supply-chain mapping and consideration of options such as stockpiling and offtake. The document describes Natural Resources Canada’s role in existing critical-minerals initiatives. A ranking in Figure 1 therefore tells a reader where government attention is directed. The evidence of a commercial commitment would be a separate award, contract, financing decision or operating announcement with defined terms.</p>
<p>The release also announced a $2-million investment to establish the Northern Defence Innovation Centre at Cambrian College. That announced funding has a stated recipient and a purpose. The mineral list itself has neither project-by-project awards nor production targets. Keeping those two pieces of Monday’s announcement separate helps an adviser distinguish an opportunity to investigate from a commitment that can already be traced.</p>
<h2>Sources</h2><ul><li><a href="https://www.canada.ca/en/department-national-defence/corporate/reports-publications/industrial-strategy/engage-defence-critical-minerals-framework/defence-critical-minerals-framework.html">National Defence, Defence Critical Minerals Framework, Figure 1 and priority areas</a></li><li><a href="https://www.canada.ca/en/department-national-defence/news/2026/12/government-of-canada-announces-first-ever-defence-critical-minerals-framework.html">National Defence, launch announcement, December 14, 2026</a></li></ul>',
  '<p>Identify whether an issuer controls feedstock, processing or prospective capacity. Look for a storage, purchasing, financing or operating commitment with disclosed terms.</p>',
  '',
  '[{"value":"18","label":"Minerals on the initial list"},{"value":"9","label":"Current Canadian production"},{"value":"7","label":"Potential Canadian production"},{"value":"2","label":"No Canadian production"}]',
  'geo-186.jpg',
  'Ore samples beside a finished ingot illustrate the difference between a material in the ground and usable industrial supply.',
  3,
  '2026-12-15T05:30:04',
  'entity:national-defence,theme:critical-minerals,theme:supply-chains',
  1,
  'National Defence, Defence Critical Minerals Framework, Figure 1 and priority areas — https://www.canada.ca/en/department-national-defence/corporate/reports-publications/industrial-strategy/engage-defence-critical-minerals-framework/defence-critical-minerals-framework.html
National Defence, launch announcement, December 14, 2026 — https://www.canada.ca/en/department-national-defence/news/2026/12/government-of-canada-announces-first-ever-defence-critical-minerals-framework.html'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/15/advantage-debentures-make-whole-election',
  'market',
  'article',
  'Advantage’s Debenture Election Is Worth $56.72 Above Par Before Interest, If the Deal Closes',
  'The two early conversion choices reach the same stated make-whole amount on closing. They leave holders with different securities if the acquisition fails.',
  '<p>Advantage Energy’s December 14 notice puts qualifying make-whole conversion at $1,056.72 per $1,000 principal on its closing assumptions, compared with a $1,000 change-of-control offer before interest. A conditional election would lapse if the Canadian Natural deal fails. An unconditional early conversion would leave the holder with common shares.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Advantage common shareholders already know the proposed $13.55 cash terms. For holders of the company’s 5% convertible subordinated debentures due June 2029, Monday evening’s announcement adds a choice with a different downside. The choice is not captured by subtracting the par offer from the headline conversion payment. It depends on which election is available, how the debenture accrues interest under that election and what the holder owns if the arrangement fails.</p>
<h2>What changes when the deal does not close</h2>
<p>Advantage says $1,000 principal initially converts into 68.5871 shares. The assumed January 11 close adds 9.3998 make-whole shares per $1,000 for a qualifying conversion. Multiplying 77.9869 shares by the $13.55 cash consideration gives $1,056.72 after rounding. Of that total, about $127.37 comes from the additional shares. The base conversion shares alone are worth about $929.36 at the transaction price. The company expects a separate change-of-control cash offer at par plus accrued and unpaid interest if the transaction closes.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">The $56.72 difference before interest</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">$56.72</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">C$ per $1,000 principal · conditional closing</span>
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
var base=68.5871*13.55,extra=9.3998*13.55;
function X(v){return 151+0.419*v;}
[0,250,500,750,1000].forEach(function(v){L(X(v),55,X(v),219,v===0?"#4A5568":"#D0D0D0",0.65);T(X(v),238,"$"+fmt(v),"middle",10,"#56585B");});
Rc(175,19,11,8,"#1A3560");T(192,27,"Base conversion shares","start",11,"#56585B");Rc(353,19,11,8,"#397955");T(370,27,"Additional make-whole shares","start",11,"#56585B");
T(138,112,"Par offer","end",12,"#4A5568","700");Rc(X(0),92,X(1000)-X(0),24,"#4A5568",0.9);T(X(1000)+8,108,"$1,000","start",12,"#4A5568","700");
T(138,175,"Conversion","end",12,"#4A5568","700");Rc(X(0),156,X(base)-X(0),24,"#1A3560",1);Rc(X(base),156,X(extra)-X(0),24,"#397955",1);
T(644,153,"$1,056.72","end",12,"#397955","700");pill(645,202,"+$56.72",0);
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Advantage Energy, Management Information Circular announcement, December 14, 2026 &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Advantage Energy, December 14, 2026. Issuer’s January 11 closing assumption. Excludes accrued interest, tax and costs. Bars start at zero.</p>

<p>A conditional early election preserves the debenture if the arrangement does not complete, because the conversion notice then lapses. An unconditional early election is different. Under the company’s notice, it irrevocably converts the holder into shares at the original conversion ratio if the deal fails, with no make-whole shares. The shares would then be exposed to whatever market price prevails. The $929.36 figure uses the proposed acquisition price for illustration and is not a forecast of what those shares would be worth in a failed deal.</p>
<p>The issuer currently expects the conversion window to open December 23. It describes January 6 at 4 p.m. Calgary time as the expected early election cutoff, subject to the actual closing date, and illustrates an end date of February 11 if the stated closing and offer dates hold. Advantage says all debentures are registered in the name of a CDS nominee, so beneficial holders normally give instructions through their broker or other intermediary. Its notice does not provide a universal broker cutoff.</p>
<p>Interest also runs to different endpoints depending on the route. The $56.72 is therefore a difference in principal-equivalent cash flows before interest, fees and tax, rather than an investment return against a current trade price. The first comparison for a holder is the election the intermediary can actually process and the resulting security or cash claim in each outcome. The issuer’s own notice and the intermediary’s timetable govern that decision.</p>
<h2>Sources</h2><ul><li><a href="https://www.advantageog.com/investors/newsreleases/article?id=122777">Advantage Energy, Management Information Circular announcement, December 14, 2026</a></li><li><a href="https://www.advantageog.com/investors/newsreleases/article?id=122778">Advantage Energy, Announcement of intent to defease debentures and make-whole conversion, December 14, 2026</a></li></ul>',
  '<p>Confirm the intermediary’s actionable deadline and interest treatment. Compare the securities or cash the client would hold in each closing and failed-deal scenario.</p>',
  '',
  '[{"value":"$1,056.72","label":"Qualifying conversion per $1,000, if the deal closes"},{"value":"$1,000","label":"Change-of-control offer before interest"},{"value":"$56.72","label":"Gross difference on the issuer’s closing assumptions"},{"value":"Dec. 23","label":"Expected opening of conversion window"}]',
  'market-186.jpg',
  'A gas wellhead at dusk illustrates the underlying business in an acquisition with different terms for shares and convertible debt.',
  3,
  '2026-12-15T05:32:04',
  'ticker:AAV,entity:advantage-energy,theme:convertible-debt,theme:mergers-acquisitions',
  1,
  'Advantage Energy, Management Information Circular announcement, December 14, 2026 — https://www.advantageog.com/investors/newsreleases/article?id=122777
Advantage Energy, Announcement of intent to defease debentures and make-whole conversion, December 14, 2026 — https://www.advantageog.com/investors/newsreleases/article?id=122778'
);
