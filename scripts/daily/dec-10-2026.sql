INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/10/fixed-mortgage-payment-principal-hike',
  'behaviour',
  'article',
  'The Mortgage Debit Can Stay Flat While Principal Repayment Drops 42%',
  'In one fixed-payment variable mortgage illustration, a quarter-point increase cuts the next full month’s principal repayment from $200 to about $117.',
  '<p>A household checking only its bank debit could miss most of the effect of Wednesday’s rate increase. On a $400,000 fixed-payment variable mortgage with a $1,700 monthly debit, a quarter-point increase from 4.50% moves about $83 from principal to interest in the first full month at the new rate.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>The Bank of Canada announced a quarter-point increase in its overnight target to 2.75% on Wednesday. For a client with a fixed-payment variable mortgage whose lender passes the increase through in full, the first change may show up inside the payment. The debit can stay the same while the amount applied to the balance drops.</p>
<p>HDQ tested that effect on a $400,000 balance and a $1,700 monthly payment. At a 4.50% contract rate, one month’s illustrative interest is $1,500 and the remainder pays down $200 of principal. At 4.75%, interest becomes about $1,583 and principal falls to about $117, a decline of roughly 42%. The example uses the annual rate divided by 12 on the same opening balance. A lender’s accrual convention, repricing date and actual balance govern the statement.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Principal remaining in the same payment</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">About $117</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">C$ per month · illustrative</span>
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
var margin = {left:68, right:24, top:18, bottom:46};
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
var d = {"rates":[4.5,4.75,5.0,5.1],"p":[200.0,116.67,33.33,0.0]}, lab = {"locale":"en-CA"};
var navy = "#1A3560", neutral = "#4A5568", grey = "#56585B";
var green = "#397955", red = "#8A3030";
function n(a, p){ return a.toLocaleString(lab.locale, {minimumFractionDigits:p,maximumFractionDigits:p}); }
function cash(a){ return lab.locale === "fr-CA" ? n(a,0) + " $" : "$" + n(a,0); }
function pct(a, p){ return n(a,p) + (lab.locale === "fr-CA" ? " %" : "%"); }
function xsteps(i, count){ return margin.left + (i + .5) * PW / count; }

var yp = function(a){return FLOOR - a / 240 * (PH-22);};
var xp = function(a){return margin.left + 36 + (a - 4.5) / .6 * (PW-72);};
var pts = d.rates.map(function(rate,i){return [xp(rate),yp(d.p[i])];});
grid([0,50,100,150,200],yp);
ylab([0,50,100,150,200],yp,cash);
axes();
var profile = pts.map(function(p,i){return (i?"L":"M")+p[0]+" "+p[1];}).join(" ");
Fp(profile+" L"+pts[3][0]+" "+FLOOR+" L"+pts[0][0]+" "+FLOOR+" Z",navy,.12);
Pa(profile,navy,1.8);
pts.forEach(function(p,i){
  Ci(p[0],p[1],4.5,i===3?red:navy);
  T(p[0],FLOOR+24,pct(d.rates[i],2),"middle",15,grey);
  if (i!==1) H2(p[0],p[1]-11,cash(d.p[i]),"middle",16,neutral,"700");
});
pill(pts[1][0]-5,pts[1][1],cash(d.p[1]),-19);
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">FCAC and HDQ mortgage calculation &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Four rate scenarios on the same opening $400,000 balance and $1,700 monthly payment. Monthly interest equals balance × annual rate ÷ 12.</p>

<h2>The distance to the trigger can shrink quickly</h2>
<p>At 5.00%, the same calculation leaves just $33 of the debit for principal. At 5.10%, interest fully absorbs the $1,700. These are sensitivity points, with the opening balance fixed for each calculation. They describe neither successive months nor the trigger written into a specific contract.</p>
<p>The Financial Consumer Agency of Canada distinguishes this product from a variable-rate mortgage with adjustable payments. With a fixed payment, the lender may require a higher payment or another remedy around the contractual trigger. Treatment of any interest shortfall also depends on the agreement. A borrower with already-adjustable payments will see the pressure elsewhere, in the amount leaving the account.</p>
<h2>The line to bring to a review</h2>
<p>The immediate budget and the balance at renewal are two different tests. An unchanged payment can leave this month’s household budget intact while the repayment path that the advisor used in a renewal forecast is deteriorating. Any forecast of that later balance needs the client’s own timing, compounding terms and prepayment assumptions. The $83 first-month difference alone is insufficient to forecast a renewal shock.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www.bankofcanada.ca/2026/12/fad-press-release-2026-12-09/">Bank of Canada, December 9, 2026 rate decision</a></li>
<li><a href="https://www.canada.ca/en/financial-consumer-agency/services/mortgages/interest-on-mortgages.html">Financial Consumer Agency of Canada, Interest on mortgages</a></li>
<li><a href="https://www.canada.ca/en/financial-consumer-agency/services/interest-rates-rise.html">Financial Consumer Agency of Canada, Managing your money when interest rates rise</a></li>
</ul>',
  '<p>Ask for the latest interest and principal split, the lender’s effective date and the contractual trigger. Reconcile the next full payment at the new rate, then rerun the renewal balance using the lender’s terms.</p>',
  '',
  '[{"value":"$200","label":"Principal before the rate increase in the illustration"},{"value":"$117","label":"Approximate principal after a quarter-point increase"},{"value":"5.10%","label":"Rate that absorbs the payment in this simplified model"}]',
  'behaviour-182.jpg',
  'Exposed pipes in a domestic utility room illustrate a change in flow behind an unchanged exterior.',
  3,
  '2026-12-10T06:26:30',
  'entity:bank-of-canada,theme:mortgages,theme:client-communication',
  1,
  'Bank of Canada, December 9, 2026 rate decision — https://www.bankofcanada.ca/2026/12/fad-press-release-2026-12-09/ | Financial Consumer Agency of Canada, Interest on mortgages — https://www.canada.ca/en/financial-consumer-agency/services/mortgages/interest-on-mortgages.html | Financial Consumer Agency of Canada, Managing your money when interest rates rise — https://www.canada.ca/en/financial-consumer-agency/services/interest-rates-rise.html'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/10/rrif-opening-age-election-first-minimum',
  'tax',
  'article',
  'One Choice on a New RRIF Can Trim Its First Minimum by $6,400',
  'On a $500,000 January 1 balance, choosing the age of a 65-year-old spouse in place of the 71-year-old holder’s age reduces the illustrative annual minimum from $26,400 to $20,000.',
  '<p>For a client converting an RRSP this December, the original RRIF application determines which age drives the future minimum. In HDQ’s $500,000 example, the age election creates $6,400 of first-year withdrawal flexibility. It has no bearing on how much the client is allowed to take above the minimum.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>A client turning 71 in 2026 has until year-end to deal with a maturing RRSP. For someone establishing a RRIF, a small line on the original application can influence cash flow for years. The Canada Revenue Agency says the holder can elect to use a spouse’s or common-law partner’s age to calculate the minimum. The choice is made on that original application and cannot subsequently be changed for the fund.</p>
<p>The establishment year has no required minimum. For a fund set up in December, the first minimum is due in 2027 and uses the January 1 fair market value and the applicable age at the start of the year. At 71, the standard factor is 5.28%. At 65, the under-71 formula is 1 ÷ (90 − 65), or 4.00%. On the same $500,000 opening value, those factors produce $26,400 and $20,000.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Retirement income minimum by age used</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">$6,400</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">C$ per year · $500,000 balance</span>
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
var d = {"ages":[65,66,70,71,72],"min":[20000.0,20833.33,25000.0,26400,27000]}, lab = {"locale":"en-CA","delta":"$6,400"};
var navy = "#1A3560", neutral = "#4A5568", grey = "#56585B";
var green = "#397955", red = "#8A3030";
function n(a, p){ return a.toLocaleString(lab.locale, {minimumFractionDigits:p,maximumFractionDigits:p}); }
function cash(a){ return lab.locale === "fr-CA" ? n(a,0) + " $" : "$" + n(a,0); }
function pct(a, p){ return n(a,p) + (lab.locale === "fr-CA" ? " %" : "%"); }
function xsteps(i, count){ return margin.left + (i + .5) * PW / count; }

var xp = function(a){return margin.left + a / 32000 * PW;};
var ticks = [0,10000,20000,30000];
ticks.forEach(function(a){ L(xp(a),MT,xp(a),FLOOR,"#D0D0D0",.6);T(xp(a),FLOOR+23,cash(a),"middle",14,grey); });
var rows = d.ages.map(function(age,i){return MT + (i+.5)*PH/d.ages.length;});
d.ages.forEach(function(age,i){
  var y=rows[i], x=xp(d.min[i]), col=i===0?green:i===3?navy:neutral;
  T(margin.left-12,y+5,String(age),"end",16,grey);
  L(margin.left,y,x,y,col,i===0||i===3?2.5:1.3);
  Ci(x,y,4.8,col);
  T(x+10,y+5,cash(d.min[i]),"start",15,col,"700");
});
var xa=xp(d.min[0]), xb=xp(d.min[3]), y=MT+5;
L(xa,y,xb,y,neutral,1,"3,3");
pill(xb+2,y,lab.delta,0);
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">CRA prescribed factors and HDQ calculations &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Standard new RRIF. Amounts round to the nearest dollar. The factor changes with the age in whole years at the beginning of 2027.</p>

<h2>Flexibility matters only when the minimum binds</h2>
<p>The age election would free up $6,400 of withdrawal capacity in that first year. A household that plans to draw $30,000 for spending can do so in both cases. A household planning to draw $22,000 would be forced to take $4,400 more than planned under the higher minimum and could stick to its plan under the lower one. The gap is between gross mandatory amounts. Any tax or benefit effect depends on what is actually withdrawn and the household’s circumstances.</p>
<p>The examples use a new, ordinary RRIF and whole ages at the beginning of 2027. A holder who has already reached 72 on that date would be subject to the 5.40% standard factor if using their own age. The right inputs are the exact birth dates and opening fair market value. This is also separate from whether a partner is named as a beneficiary or successor annuitant.</p>
<h2>The file check belongs before the form is signed</h2>
<p>Show the proposed household draw beside each minimum. A smaller floor leaves the option of withdrawing more when deliberate drawdown makes sense, including years when other income is lower. Match the chosen age to the carrier’s application and retain the confirmation. A model saved in financial-planning software cannot make the election.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/rrsps-related-plans/receiving-income-rrsp.html">Canada Revenue Agency, Receiving income from an RRSP, original application election</a></li>
<li><a href="https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/registered-retirement-income-fund-rrif/receiving-income-a-rrif.html">Canada Revenue Agency, Receiving income from a RRIF, yearly minimum</a></li>
<li><a href="https://www.canada.ca/en/revenue-agency/services/tax/businesses/topics/completing-slips-summaries/t4rsp-t4rif-information-returns/payments/chart-prescribed-factors.html">Canada Revenue Agency, prescribed RRIF factors for standard funds</a></li>
</ul>',
  '<p>Run both age assumptions against the client’s proposed 2027 withdrawals and other taxable income. Where the lower floor changes the plan, confirm the age election on the original application and retain the carrier’s acknowledgement.</p>',
  '',
  '[{"value":"$26,400","label":"Minimum on $500,000 when using age 71"},{"value":"$20,000","label":"Minimum on $500,000 when using age 65"},{"value":"$6,400","label":"Difference between illustrative mandatory withdrawals"}]',
  'tax-182.jpg',
  'Two cross sections of different ages illustrate how the selected age can change the minimum retirement income withdrawal.',
  3,
  '2026-12-10T06:28:30',
  'entity:cra,theme:rrif,theme:retirement-income',
  1,
  'Canada Revenue Agency, Receiving income from an RRSP, original application election — https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/rrsps-related-plans/receiving-income-rrsp.html | Canada Revenue Agency, Receiving income from a RRIF, yearly minimum — https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/registered-retirement-income-fund-rrif/receiving-income-a-rrif.html | Canada Revenue Agency, prescribed RRIF factors for standard funds — https://www.canada.ca/en/revenue-agency/services/tax/businesses/topics/completing-slips-summaries/t4rsp-t4rif-information-returns/payments/chart-prescribed-factors.html'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/10/fed-2027-rate-revision-2029-unchanged',
  'economy',
  'article',
  'The Fed Lifted Its 2027 Rate Projection Half a Point and Left 2029 Alone',
  'Wednesday’s median projections put more restraint early in the path, even with core inflation projected to ease. The 2029 median is still 3.6%.',
  '<p>The Federal Reserve’s quarter-point increase tells only part of Wednesday’s story. Between September and December, its participants’ median appropriate end-2027 rate rose to 4.6% from 4.1%, while the 2029 median stayed at 3.6%. The change matters more to a financial plan that resets in 2027 than to one based solely on a distant policy-rate assumption.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>The Federal Open Market Committee raised its target range to 4.00%–4.25% on Wednesday in a unanimous vote. The projections released alongside the decision moved more at the end of next year than they did at the far end of the calendar. The published median for the appropriate federal funds rate at end-2027 rose half a percentage point, from 4.1% to 4.6%. The median for 2028 rose two tenths to 4.1%. The end-2029 median held at 3.6%.</p>
<p>The change lands during an anticipated slowdown in inflation. December’s median core PCE inflation reading for 2027 is 2.7%, down from the 3.3% projected for 2026. That is also two tenths higher than September’s projection for 2027. The same release put the median 2027 unemployment rate at 4.2%, up from 4.1% in September.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">The rate revision sits in 2027 and 2028</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">+0.5 pp</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">Fed funds rate · year-end medians</span>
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
var d = {"sep":[4.1,4.1,3.9,3.6],"dec":[4.1,4.6,4.1,3.6]}, lab = {"locale":"en-CA","sep":"September","dec":"December","delta":"+0.5 pp"};
var navy = "#1A3560", neutral = "#4A5568", grey = "#56585B";
var green = "#397955", red = "#8A3030";
function n(a, p){ return a.toLocaleString(lab.locale, {minimumFractionDigits:p,maximumFractionDigits:p}); }
function cash(a){ return lab.locale === "fr-CA" ? n(a,0) + " $" : "$" + n(a,0); }
function pct(a, p){ return n(a,p) + (lab.locale === "fr-CA" ? " %" : "%"); }
function xsteps(i, count){ return margin.left + (i + .5) * PW / count; }

var yp = function(a){return MT + 22 + (4.95 - a) / 1.55 * (PH-22);};
var xp = function(i){return xsteps(i,4);};
var ticks=[3.5,4,4.5];
grid(ticks,yp);ylab(ticks,yp,function(a){return pct(a,1);});axes();
var deltaX=xp(1);
L(deltaX,yp(d.sep[1]),deltaX,yp(d.dec[1]),red,1,"3,3");
function trace(a,col,dash){
 var profile=a.map(function(v,i){return (i?"L":"M")+xp(i)+" "+yp(v);}).join(" ");
 Pa(profile,col,1.8,dash);
 a.forEach(function(v,i){Ci(xp(i),yp(v),4,col);});
}
trace(d.sep,neutral,"5,4");trace(d.dec,navy);
d.dec.forEach(function(v,i){
 H2(xp(i),yp(v)-12,pct(v,1),"middle",16,navy,"700");
 if(d.sep[i]!==v) H2(xp(i),yp(d.sep[i])+22,pct(d.sep[i],1),"middle",14,grey,"700");
 T(xp(i),FLOOR+23,String(2026+i),"middle",15,grey);
});
pill(deltaX+63,yp(4.38),lab.delta,0);
L(margin.left+5,MT+2,margin.left+28,MT+2,navy,1.8);
T(margin.left+34,MT+7,lab.dec,"start",15,navy);
L(margin.left+153,MT+2,margin.left+176,MT+2,neutral,1.8,"5,4");
T(margin.left+182,MT+7,lab.sep,"start",15,grey);
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Federal Reserve, December 2026 SEP table 1 &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Published medians, rounded to one decimal. These are participants’ judgments about appropriate policy under their assumptions.</p>

<h2>The rate revision is concentrated in the middle</h2>
<p>Using the displayed medians, the December gap between end-2027 and end-2029 is one percentage point. It was half a point in September. This widening puts the strongest increase in the nearer planning window. The separate longer-run estimate did rise, to 3.4% from 3.2%. That estimate describes a different horizon and should not be substituted for the unchanged 2029 calendar projection.</p>
<p>The December range for the 2027 funds rate spans 3.6% to 4.9%. Each marker conditions on a participant’s own economic outlook and view of appropriate policy. Medians for growth, inflation and rates can come from different participants, so the table cannot identify how a given policymaker would respond to a particular inflation outcome. The median is also distinct from a traded yield or an implied market probability.</p>
<h2>Two horizons for a Canadian portfolio</h2>
<p>A U.S. cash position that must be reinvested next year and a long-duration Treasury allocation are exposed to different parts of the rate curve. A scenario that puts more restraint into 2027 can help test the first exposure. The second still needs assumptions about longer yields, inflation compensation and the term premium. A Canadian investor holding U.S. assets unhedged also faces a separate currency exposure. Wednesday’s decision settles none of those prices by itself.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www.federalreserve.gov/newsevents/pressreleases/monetary20261209a.htm">Federal Reserve, December 9, 2026 policy statement</a></li>
<li><a href="https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20261209.htm">Federal Reserve, December 2026 Summary of Economic Projections, Table 1 and notes</a></li>
</ul>',
  '<p>Separate USD cash, borrowing or hedge dates that reset in 2027 from long-duration bond exposure. Use observed yields and forward quotes for implementation and the Fed’s revised medians to frame a conditional scenario.</p>',
  '',
  '[{"value":"4.6%","label":"December median for end-2027 federal funds rate"},{"value":"+0.5 pp","label":"Revision to end-2027 median from September"},{"value":"3.6%","label":"End-2029 median in both releases"}]',
  'economy-182.jpg',
  'Diverging railway tracks illustrate how the near and distant portions of a projected rate path can move differently.',
  3,
  '2026-12-10T06:30:30',
  'entity:federal-reserve,theme:interest-rates,theme:inflation',
  1,
  'Federal Reserve, December 9, 2026 policy statement — https://www.federalreserve.gov/newsevents/pressreleases/monetary20261209a.htm | Federal Reserve, December 2026 Summary of Economic Projections, Table 1 and notes — https://www.federalreserve.gov/monetarypolicy/fomcprojtabl20261209.htm'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/10/steel-surtax-remission-importer-contract',
  'geo',
  'article',
  'The Same Steel Can Carry a $25,000 Surtax Difference on a $50,000 Shipment',
  'Canada’s revised steel remission list ties certain relief to the importer, exact specifications and named contracts. The product description alone can leave half the shipment’s value in question.',
  '<p>Canada’s December 7 steel remission changes create a new reason for two otherwise identical quotes to diverge. Schedule 2 can limit relief to a specified importer and contract. On a hypothetical $50,000 in-scope shipment assessed at the full 50% steel quota surtax, that eligibility difference can be worth $25,000.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Finance Canada says amendments that took effect December 7 provide targeted relief from Canada’s 50% steel tariff-rate quota surtax. The consolidated list, incorporated by reference into the remission order, distinguishes relief available by product under Schedule 1 from relief specific to an importer under Schedule 2. The distinction can matter immediately to a business quoting an order using imported inputs.</p>
<p>Consider item 214 of Schedule 2. It describes a specified grade and specification of seamless pipe within a particular outside-diameter range. It associates that line with a particular importer account and a list of contracts. Item 215 covers a larger outside-diameter range with the same grade and specification and lists the same contracts. A pipe can meet the physical description while the importer or contract falls outside the entry.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">The steel surtax with and without remission</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">$25,000</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">C$ · illustrative entry</span>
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
var margin = {left:78, right:24, top:18, bottom:46};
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
var d = {"surtax":[0,25000]}, lab = {"locale":"en-CA","cols":["Full remission","No remission"]};
var navy = "#1A3560", neutral = "#4A5568", grey = "#56585B";
var green = "#397955", red = "#8A3030";
function n(a, p){ return a.toLocaleString(lab.locale, {minimumFractionDigits:p,maximumFractionDigits:p}); }
function cash(a){ return lab.locale === "fr-CA" ? n(a,0) + " $" : "$" + n(a,0); }
function pct(a, p){ return n(a,p) + (lab.locale === "fr-CA" ? " %" : "%"); }
function xsteps(i, count){ return margin.left + (i + .5) * PW / count; }

var yp = function(a){return FLOOR - a / 31000 * PH;};
var ticks=[0,5000,10000,15000,20000,25000];
grid(ticks,yp);ylab(ticks,yp,cash);axes();
var x0=xsteps(0,2), x1=xsteps(1,2);
Rc(x1-51,yp(25000),102,FLOOR-yp(25000),"#FCF5F4");
Rc(x1-40,yp(d.surtax[1]),80,FLOOR-yp(d.surtax[1]),red,.9);
L(x1-40,yp(d.surtax[1]),x1+40,yp(d.surtax[1]),red,1.6);
Ci(x0,FLOOR,5,green);
H2(x0,FLOOR-13,cash(d.surtax[0]),"middle",17,green,"700");
pill(x1+44,yp(d.surtax[1]),cash(d.surtax[1]),-12);
lab.cols.forEach(function(s,i){T(xsteps(i,2),FLOOR+24,s,"middle",16,grey);});
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Finance Canada, steel TRQ remission and HDQ calculation &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Assumes a $50,000 value for duty subject to the 50% surtax in full before relief. Other duties, charges or relief are excluded.</p>

<h2>What is on the quote versus what clears customs</h2>
<p>HDQ applied the 50% surtax to an illustrative $50,000 value for duty. If the entire shipment is otherwise subject to the surtax, full remission makes that component zero, while an unrelieved entry carries $25,000. A supplier switch that changes the importer of record could therefore change the cost even when the steel meets the same physical requirements. Other relief, quota availability, origin rules and other duties can change the actual landed cost. The comparison isolates this surtax and assumes no other remission.</p>
<p>The conditions vary by line. Item 216, for example, specifies an importer account, automotive supplier qualifications, a wire grade and diameter range, and a time window through May 31, 2027. Finance Canada also says qualifying steel originating in Canada, the United States or Mexico is outside the quota measure. Shipment from a country and origin for customs purposes can differ.</p>
<h2>Make the cash assumption auditable</h2>
<p>The financial distinction is between documented eligibility, a pending claim and a price based on the assumption that relief will be available. They can produce the same long-term margin in a model while generating very different cash needs. The current list has version information, so the record used for a quote can be pinned and checked against the entry documentation.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www.canada.ca/en/department-finance/programs/international-trade-finance-policy/canadas-tariff-responses/tariff-relief-canadian-importing-steel-products-trq.html">Finance Canada, steel TRQ relief, December 8, 2026 update</a></li>
<li><a href="https://www.canada.ca/en/department-finance/programs/international-trade-finance-policy/canadas-tariff-responses/tariff-relief-canadian-importing-steel-products-trq/remission-list-importation-certain-steel-goods.html">Finance Canada, incorporated remission list and version history</a></li>
<li><a href="https://www.canada.ca/en/department-finance/programs/international-trade-finance-policy/canadas-tariff-responses/tariff-relief-canadian-importing-steel-products-trq/remission-list-importation-certain-steel-goods/version-1.html">Finance Canada, Remission List Version 1, December 3, 2026, Schedule 2, items 214–216</a></li>
</ul>',
  '<p>For a steel-dependent borrower or business owner, ask the broker for the schedule item, importer account, origin and matching order or contract before counting remission in the cash forecast. Keep the gross surtax in a sensitivity until the filing and cash timing are clear.</p>',
  '',
  '[{"value":"50%","label":"Steel quota surtax rate referenced by Finance Canada"},{"value":"$25,000","label":"Illustrative exposure on a $50,000 fully dutiable entry"},{"value":"Dec. 7","label":"Effective date of the remission amendments"}]',
  'geo-182.jpg',
  'Machined steel tubes illustrate the physical specifications that can determine whether a shipment qualifies for remission.',
  3,
  '2026-12-10T06:32:30',
  'entity:finance-canada,theme:trade-policy,theme:steel-tariffs',
  1,
  'Finance Canada, steel TRQ relief, December 8, 2026 update — https://www.canada.ca/en/department-finance/programs/international-trade-finance-policy/canadas-tariff-responses/tariff-relief-canadian-importing-steel-products-trq.html | Finance Canada, incorporated remission list and version history — https://www.canada.ca/en/department-finance/programs/international-trade-finance-policy/canadas-tariff-responses/tariff-relief-canadian-importing-steel-products-trq/remission-list-importation-certain-steel-goods.html | Finance Canada, Remission List Version 1, December 3, 2026, Schedule 2, items 214–216 — https://www.canada.ca/en/department-finance/programs/international-trade-finance-policy/canadas-tariff-responses/tariff-relief-canadian-importing-steel-products-trq/remission-list-importation-certain-steel-goods/version-1.html'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/10/dollarama-australia-sales-ebitda-compare',
  'market',
  'article',
  'Australia Drove 53% of Dollarama’s Q2 Sales Gain and 11% of Its EBITDA Gain',
  'The prior-year comparison included Australia for only 13 days. Dollarama’s next filing gives investors a full-quarter comparison and a better way to judge how the business is scaling.',
  '<p>Dollarama’s Q2 growth rates reflect different ownership periods in Australia. HDQ’s segment reconciliation shows Australia supplied 52.5% of the reported sales increase and 10.7% of EBITDA growth. The comparable-duration quarter makes Australian operating margins and earnings the better next test.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Dollarama’s September filing showed consolidated sales up 17.6% and EBITDA up 11.0%. The company included a full Australian quarter in the latest figures and 13 days in the year-earlier results after it acquired The Reject Shop on July 22, 2025. That makes the segment contribution a useful way of seeing what had to change in the numbers, before asking how much customers bought or stores earned on a comparable basis.</p>
<p>HDQ subtracted the Canadian sales increase of $143.8 million from the consolidated rise of about $302.8 million. Australia accounts for the remaining $159.0 million, or 52.5%. The equivalent EBITDA calculation puts the Canadian gain at $57.7 million and Australia’s at $6.9 million of the $64.6 million consolidated increase. That is 10.7% of the reported EBITDA growth. The ratios describe the composition of incremental reported results and have no direct interpretation as an Australian organic growth rate.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Australia’s share of the Q2 increase</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">52.5% vs. 10.7%</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">Dollarama · reported segment contribution</span>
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
var margin = {left:104, right:24, top:18, bottom:46};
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
var d = {"shares":[52.5,10.7]}, lab = {"locale":"en-CA","metrics":["Sales","EBITDA"],"other":"Canada","focus":"Australia"};
var navy = "#1A3560", neutral = "#4A5568", grey = "#56585B";
var green = "#397955", red = "#8A3030";
function n(a, p){ return a.toLocaleString(lab.locale, {minimumFractionDigits:p,maximumFractionDigits:p}); }
function cash(a){ return lab.locale === "fr-CA" ? n(a,0) + " $" : "$" + n(a,0); }
function pct(a, p){ return n(a,p) + (lab.locale === "fr-CA" ? " %" : "%"); }
function xsteps(i, count){ return margin.left + (i + .5) * PW / count; }

var xp=function(a){return margin.left + a/100*PW;};
[0,25,50,75,100].forEach(function(a){
  L(xp(a),MT+32,xp(a),FLOOR,"#D0D0D0",.6);
  T(xp(a),FLOOR+23,pct(a,0),"middle",13,grey);
});
d.shares.forEach(function(a,i){
 var y=MT+81+i*85,end=xp(a);
 T(margin.left-11,y+5,lab.metrics[i],"end",16,grey,"700");
 Rc(xp(0),y-12,end-xp(0),24,navy);
 Rc(end,y-12,RIGHT-end,24,neutral,.21);
 Ci(end,y,4,navy);
 if(i===0) pill(end+10,y,pct(a,1),-26);
 else H2(end+10,y+5,pct(a,1),"start",15,navy,"700");
});
Rc(margin.left+10,MT+3,14,8,navy);T(margin.left+30,MT+12,lab.focus,"start",15,grey);
Rc(margin.left+150,MT+3,14,8,neutral,.21);T(margin.left+170,MT+12,lab.other,"start",15,grey);
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Dollarama Q2 fiscal 2027 segmented data and HDQ calculations &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Australia supplied C$159.0 million of the sales gain and C$6.9 million of the EBITDA gain. The year-earlier quarter included only 13 days in Australia.</p>

<h2>Why the third-quarter comparison changes</h2>
<p>This morning’s scheduled release covers the period from August 3 to November 1, 2026. Both the new quarter and its year-earlier counterpart follow the July 2025 acquisition, giving Australia comparable periods of consolidation. The useful comparison is how the segment’s EBITDA, operating income and sales move against that full-period baseline. A sales increase can reflect more stores, same-store performance or currency translation. Even periods of equal length cannot separate these effects by themselves.</p>
<p>In Q2, consolidated EBITDA margin fell to 32.2% from 34.1%, while the Canadian segment margin improved to 34.9% from 34.5%. Dollarama attributed the consolidated compression mainly to the full-quarter inclusion of Australia and the segment’s lower margin compared with the earlier reported period. The company separately reported that Australia reduced consolidated diluted earnings per share by $0.05. EBITDA and earnings answer different questions, particularly while lease, depreciation and financing costs are material.</p>
<h2>What to do with the Q2 numbers</h2>
<p>Investors can keep the 52.5% and 10.7% proportions as a record of where last quarter’s reported growth came from. For the new comparison, first line up local-currency sales if disclosed, then segment EBITDA and operating earnings, and finally capital spending and evidence of store conversion. Dollarama uses the equity method for Dollarcity, a separate business, so its store sales do not flow into consolidated sales line by line.</p>
<h2>Sources</h2>
<ul>
<li><a href="https://www-prd.dollarama.com/en-CA/corp/news-release?id=122746">Dollarama, September 16, 2026, fiscal 2027 Q2 results, selected consolidated and segmented financial information</a></li>
<li><a href="https://www.dollarama.com/en-CA/corp/news-release?id=122747">Dollarama, November 9, 2026, fiscal 2027 third-quarter reporting schedule</a></li>
</ul>',
  '<p>In a client review of a Dollarama holding, compare the Australian segment with the corresponding full quarter. Show the gap between sales contribution and operating return, and keep the Australian segment separate from the equity-accounted Dollarcity position.</p>',
  '',
  '[{"value":"52.5%","label":"Australian share of reported Q2 sales increase"},{"value":"10.7%","label":"Australian share of reported Q2 EBITDA increase"},{"value":"13 days","label":"Australia included in the prior-year Q2"}]',
  'market-182.jpg',
  'Shelving in an illustrative discount-store aisle evokes the comparable retail operations behind the next set of results.',
  3,
  '2026-12-10T06:34:30',
  'entity:dollarama,ticker:dol,theme:earnings,theme:retail',
  1,
  'Dollarama, September 16, 2026, fiscal 2027 Q2 results, selected consolidated and segmented financial information — https://www-prd.dollarama.com/en-CA/corp/news-release?id=122746 | Dollarama, November 9, 2026, fiscal 2027 third-quarter reporting schedule — https://www.dollarama.com/en-CA/corp/news-release?id=122747'
);
