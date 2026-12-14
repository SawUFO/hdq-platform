INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/14/cash-advance-grace-period-holiday-borrowing',
  'behaviour',
  'article',
  'A $2,000 Card Advance Can Cost $36 Before the Next Payment Is Due',
  'Paying the statement in full does not erase the interest already accrued on a cash advance.',
  '<p>A holiday cash shortfall can turn a familiar credit card into a different borrowing product. On a $2,000 cash advance at an illustrative 22% annual rate, 30 days of borrowing costs about $36 in interest before fees. An eligible $2,000 purchase can cost nothing in interest when its statement balance is paid in full by the due date.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>The instinct to pay a credit card in full each month is sound. It is not, however, an interest-free borrowing strategy for every transaction on the card. The Financial Consumer Agency of Canada (FCAC) distinguishes purchases from cash advances and cash-like transactions. The latter start accruing interest when the transaction occurs, not when the statement becomes due.</p>
<p>HDQ compared the cost of a $2,000 ordinary purchase that qualifies for the grace period with a $2,000 advance at an illustrative 22% annual interest rate. If each is settled in 30 days, the first has no interest provided the applicable statement is paid in full on time. The second incurs approximately $36.16 using simple daily interest on an unchanged balance. An advance repaid in seven days costs $8.44; at 14 days the cost is $16.88. Actual issuer calculations, posting dates and fees can change the amount.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Interest begins on different clocks</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">$36.16</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">C$ · illustrative interest</span>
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
var margin = {left:65, right:24, top:18, bottom:46};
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
var labels=["7 days","14 days","30 days"], names=["Purchase","Cash advance"], fr=false;
function fmtN(v,n){return v.toFixed(n).replace(".",fr?",":".");}
function legend(x,y,i,col){Rc(x,y-9,12,8,col);T(x+17,y,names[i],"start",11,"#56585b");}

var V=[8.44,16.88,36.16], X=[7,14,30], yMax=45;
function yp(v){return FLOOR-v/yMax*PH;} function xp(v){return margin.left+v/33*PW;}
grid([0,10,20,30,40],yp);ylab([0,10,20,30,40],yp,function(v){return fmtN(v,0);});
L(xp(0),yp(0),xp(30),yp(36.16),"#8a3030",1.8);L(xp(0),yp(0),xp(30),yp(0),"#397955",1.8);
X.forEach(function(d,i){var x=xp(d),y=yp(V[i]);Ci(x,y,4,"#8a3030");Ci(x,yp(0),3.5,"#397955");T(x,FLOOR+17,labels[i],"middle",11,"#56585b");if(i<2)H2(x,y-12,fmtN(V[i],2),"middle",11,"#8a3030","700");});
pill(xp(30),yp(36.16),"$36.16",-14);legend(90,MT+15,0,"#397955");legend(90,MT+32,1,"#8a3030");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">FCAC; HDQ calculations &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Simple daily interest on $2,000 at 22%, before fees; eligible purchase paid in full by the due date.</p>

<p>The distinction matters in December because the liquidity need and the payment deadline do not necessarily coincide. A household may have ample assets in a term deposit or registered account but little immediately accessible cash. A card used for a purchase and a card used to obtain money can produce very different costs even when the household has a perfect payment record.</p>
<p>Cash-like transactions also deserve attention. FCAC notes that card agreements may treat certain money orders and similar transactions as advances; customers must check the issuer''s definitions. Balance transfers likewise do not receive the ordinary purchase grace period. A lower promotional rate or other borrowing facility may change the economics, and cash advance fees can be fixed, percentage-based or both.</p>
<p>The comparison is a planning illustration, not evidence that borrowers routinely incur this amount. It assumes no other balance, no fees, full repayment at the stated interval and no compounding. The useful question is not merely whether the client pays the card in full, but which transactions are interest-bearing from day one.</p>
<h2>Sources</h2>
<ul><li><a href="https://www.canada.ca/en/financial-consumer-agency/services/credit-cards/credit-card-work.html">FCAC, How credit cards work / ACFC, Fonctionnement des cartes de crédit</a></li></ul>',
  '<p>Ask clients who expect a temporary cash shortfall what transaction they intend to make and on what date they can repay it. Compare the total cost of available liquidity sources, including fees and the applicable timing of interest, rather than treating statement balances as equivalent.</p>',
  '',
  '[{"value":"$36.16","label":"30-day illustrative advance interest"},{"value":"$0","label":"Eligible purchase interest when paid in full on time"},{"value":"22%","label":"Illustrative annual cash-advance rate"}]',
  'behaviour-185.jpg',
  'A card at a cash machine illustrates the distinction between purchase credit and immediately interest-bearing borrowing.',
  3,
  '2026-12-14T12:47:21',
  'theme:credit-cards,theme:liquidity,theme:client-communication',
  1,
  'FCAC, How credit cards work / ACFC, Fonctionnement des cartes de crédit — https://www.canada.ca/en/financial-consumer-agency/services/credit-cards/credit-card-work.html'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/14/nonresident-tfsa-two-monthly-taxes',
  'tax',
  'article',
  'A Nonresident’s $10,000 TFSA Contribution Can Trigger Two Monthly Taxes',
  'Unused contribution room can prevent an excess-contribution tax, but it does not make a nonresident contribution tax-free.',
  '<p>A Canadian who has become a nonresident may still hold a TFSA, but a new $10,000 contribution can attract $100 in Canadian tax for the month even with sufficient room. If the entire contribution is also an excess amount, the two separate 1% monthly taxes can bring that figure to $200.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Year-end TFSA reviews frequently start with the contribution-room calculation. For a client who has moved abroad, that is only half the test. The Canada Revenue Agency (CRA) distinguishes the tax on nonresident contributions from the tax on excess amounts. Both can apply to the same contribution.</p>
<p>HDQ compared four hypothetical $10,000 deposits, assuming an ordinary contribution, no previous excess and full removal in the contribution month if taxable. A resident with sufficient available room owes neither tax. A resident with no room owes $100 in excess tax. A nonresident with sufficient room owes $100 in nonresident contribution tax. A nonresident with no room can owe both, or $200. The two taxes each apply at 1% monthly, but their bases differ.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Two independent monthly taxes</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">$200</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">C$ · one-month scenario</span>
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
var margin = {left:65, right:24, top:18, bottom:46};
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
var labels=["Resident / room","Resident / no room","Nonresident / room","Nonresident / no room"], names=["Excess tax","Nonresident tax"], fr=false;
function fmtN(v,n){return v.toFixed(n).replace(".",fr?",":".");}
function legend(x,y,i,col){Rc(x,y-9,12,8,col);T(x+17,y,names[i],"start",11,"#56585b");}

var A=[0,100,0,100],B=[0,0,100,100], ymax=250;
function yp(v){return FLOOR-v/ymax*PH;}function xp(i){return margin.left+(i+0.5)*PW/4;}
grid([0,50,100,150,200],yp);ylab([0,50,100,150,200],yp,function(v){return fmtN(v,0);});
A.forEach(function(a,i){var x=xp(i);if(a)Rc(x-32,yp(a),64,FLOOR-yp(a),"#4a5568");if(B[i])Rc(x-32,yp(a+B[i]),64,yp(a)-yp(a+B[i]),"#8a3030");if(i<3)T(x,yp(a+B[i])-8,fmtN(a+B[i],0),"middle",12,"#4a5568","700");T(x,FLOOR+18,labels[i],"middle",10,"#56585b");});
pill(xp(3)+35,yp(200),"$200",-12);legend(80,MT+10,0,"#4a5568");legend(290,MT+10,1,"#8a3030");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">CRA; HDQ calculations &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Ordinary $10,000 contribution; full removal in same month if taxable; assumes no prior excess.</p>

<p>The excess tax uses the highest excess held during each month. Removing the excess before month-end generally avoids another month''s charge, not that month''s liability. The nonresident tax applies while the taxable contribution remains in the account, including the month the contribution is fully withdrawn or residence is regained. CRA warns that withdrawing only part of a nonresident contribution does not eliminate or reduce that tax.</p>
<p>A client with an existing TFSA need not close it simply because Canadian residence ends. The Canadian tax treatment of existing holdings, the client''s contribution eligibility and the treatment of the account by the country of residence are separate matters. CRA says no new annual room accumulates for a full calendar year of nonresidence; the annual limit is available in a year in which the person is resident for part of the year. Residence for tax purposes is not determined by citizenship alone.</p>
<p>Qualifying direct transfers and exempt contributions are outside the ordinary nonresident contribution rule. The illustration therefore does not apply to every movement between accounts. Confirm the effective residence date, any unused room, the specific transfer mechanism and the foreign jurisdiction''s treatment before arranging a contribution. A withdrawal and redeposit is not necessarily a qualifying direct transfer.</p>
<h2>Sources</h2>
<ul><li><a href="https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/tax-free-savings-account/owing-tax/non-resident.html">CRA, Tax on non-resident TFSA contributions / ARC, impôt sur les cotisations de non-résident</a></li><li><a href="https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/tax-free-savings-account/owing-tax/excess.html">CRA, Tax on excess TFSA amounts / ARC, impôt sur l’excédent</a></li><li><a href="https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/tax-free-savings-account/non-resident.html">CRA, How non-residency affects your TFSA / ARC, incidence de la non-résidence</a></li></ul>',
  '<p>Add a tax-residence check to year-end registered-account instructions. Review dated contribution and withdrawal records for clients with a cross-border move, and coordinate any corrective action with their tax professional; room alone is not sufficient.</p>',
  '',
  '[{"value":"1%","label":"Monthly nonresident contribution tax"},{"value":"1%","label":"Monthly tax on highest excess"},{"value":"$200","label":"One-month combined illustration"}]',
  'tax-185.jpg',
  'Two interlocking padlocks suggest two independent restrictions that can apply to one transaction.',
  3,
  '2026-12-14T12:49:21',
  'theme:tfsa,theme:cross-border-tax,theme:registered-accounts',
  1,
  'CRA, Tax on non-resident TFSA contributions / ARC, impôt sur les cotisations de non-résident — https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/tax-free-savings-account/owing-tax/non-resident.html | CRA, Tax on excess TFSA amounts / ARC, impôt sur l’excédent — https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/tax-free-savings-account/owing-tax/excess.html | CRA, How non-residency affects your TFSA / ARC, incidence de la non-résidence — https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/tax-free-savings-account/non-resident.html'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/14/november-inflation-gasoline-gap-contracts',
  'economy',
  'article',
  'Canada’s Inflation Rate Fell 0.7 Points. Excluding Gasoline, It Fell 0.2.',
  'November’s gasoline-driven deceleration coincides with a faster increase in airfares, underscoring the limits of the headline for client budgets.',
  '<p>Canadian CPI inflation slowed from 3.1% to 2.4% in November, while the measure excluding gasoline moved from 2.2% to 2.0%. The difference between the two published rates narrowed by half a percentage point. That is useful evidence for separating the headline relief from the pressure elsewhere in a client''s budget.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Statistics Canada’s November consumer price report, released this morning, contains two very different inflation signals. The annual all-items rate fell seven-tenths of a percentage point. Removing gasoline leaves a much smaller two-tenths decline. Both measures slowed, but the magnitude differs sharply.</p>
<p>HDQ calculated the difference between the published all-items and ex-gasoline annual rates: 0.9 percentage points in October and 0.4 in November. The gap contracted by 0.5 points. Because these are separately constructed indexes with rounded published changes, this is not a formal contribution decomposition. It is a comparison of the headline and a defined alternative measure, showing how much closer they now sit.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">The headline and ex-gasoline readings converge</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">0.4 pp</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">12-month change · %</span>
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
var margin = {left:65, right:24, top:18, bottom:46};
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
var labels=["Oct.","Nov."], names=["All items","Excluding gasoline"], fr=false;
function fmtN(v,n){return v.toFixed(n).replace(".",fr?",":".");}
function legend(x,y,i,col){Rc(x,y-9,12,8,col);T(x+17,y,names[i],"start",11,"#56585b");}

var A=[3.1,2.4],B=[2.2,2.0],x=[margin.left+95,RIGHT-90];
function yp(v){return FLOOR-v/4*PH;}
grid([0,1,2,3,4],yp);ylab([0,1,2,3,4],yp,function(v){return fmtN(v,0)+"%";});
Pa("M"+x[0]+" "+yp(A[0])+" L"+x[1]+" "+yp(A[1]),"#1a3560",1.8);
Pa("M"+x[0]+" "+yp(B[0])+" L"+x[1]+" "+yp(B[1]),"#397955",1.8);
for(var i=0;i<2;i++){Ci(x[i],yp(A[i]),4,"#1a3560");Ci(x[i],yp(B[i]),4,"#397955");T(x[i],FLOOR+17,labels[i],"middle",12,"#56585b");H2(x[i],yp(A[i])-12,fmtN(A[i],1)+"%","middle",12,"#1a3560","700");H2(x[i],yp(B[i])+18,fmtN(B[i],1)+"%","middle",12,"#397955","700");}
L(x[0]+18,yp(A[0]),x[0]+18,yp(B[0]),"#4a5568",1,"3,3");L(x[1]+18,yp(A[1]),x[1]+18,yp(B[1]),"#4a5568",1,"3,3");
pill(RIGHT, (yp(A[1])+yp(B[1]))/2,"0.4 pp",-1);legend(90,MT+11,0,"#1a3560");legend(255,MT+11,1,"#397955");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Statistics Canada, December 14, 2026; HDQ &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">October and November published year-over-year changes; the gap is not an exact gasoline contribution.</p>

<p>The underlying gasoline series explains the direction. Gasoline prices were 11.1% above November 2025 levels, versus 30.9% in October. On a monthly basis the index fell 13.6%. But air transportation prices accelerated to 26.0% annually from 21.6%, with Statistics Canada pointing to elevated jet fuel costs and reduced seat availability alongside continued demand. Transportation exposure is not homogeneous.</p>
<p>The food picture is also more nuanced than the lower annual rate alone. Grocery inflation slowed to 1.5% from 2.0%, yet grocery prices remained 33% above November 2020 levels. Slower price growth does not undo the cumulative increase. The distinction is important when testing whether a client''s budget can support the same withdrawals in real terms.</p>
<p>One change in the data infrastructure starts today: Statistics Canada has stopped publishing CPI-common, while CPI-trim and CPI-median continue. The ex-gasoline comparison used here is not a substitute for the Bank of Canada''s core measures; it isolates one item for a specific diagnostic purpose. The December CPI release is scheduled for January 18. The next useful test is whether the gap remains narrow even as energy prices move.</p>
<h2>Sources</h2>
<ul><li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261214/dq261214a-eng.htm">Statistics Canada, Consumer Price Index, November 2026 / Statistique Canada, Indice des prix à la consommation, novembre 2026</a></li></ul>',
  '<p>Stress-test transport, food and housing assumptions separately for clients with concentrated spending patterns. A single inflation adjustment may be particularly misleading for households whose travel or heating budgets differ substantially from the national basket.</p>',
  '',
  '[{"value":"2.4%","label":"November headline inflation"},{"value":"2.0%","label":"November inflation excluding gasoline"},{"value":"0.5 pp","label":"Contraction of the headline/ex-gasoline gap"},{"value":"26.0%","label":"Annual air transportation inflation"}]',
  'economy-185.jpg',
  'An aircraft on a winter tarmac illustrates the different price pressures affecting road and air transportation.',
  3,
  '2026-12-14T12:51:21',
  'theme:inflation,theme:gasoline,theme:consumer-prices',
  1,
  'Statistics Canada, Consumer Price Index, November 2026 / Statistique Canada, Indice des prix à la consommation, novembre 2026 — https://www150.statcan.gc.ca/n1/daily-quotidien/261214/dq261214a-eng.htm'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/14/china-building-cable-exporter-specific-trade-remedies',
  'geo',
  'article',
  'Canada’s Cable Finding Covers Dumping, but Not Every Exporter’s Subsidies',
  'One Chinese exporter’s subsidy investigation was terminated. Its dumping determination stands, exposing a distinction for Canadian procurement.',
  '<p>Canada’s final determination on certain Chinese unarmoured building cables found a 90.3% dumping margin for all other exporters, against 25.2% to 55.6% for three named exporters. One of the named exporters also had its subsidy investigation terminated. These investigation results illustrate why an importer must establish product, producer and shipment-specific treatment rather than use one country-wide rate.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Canadian construction and electrical supply chains face a new trade-remedy regime following the Canadian International Trade Tribunal’s November 26 injury finding on certain unarmoured building cables from China. The Canada Border Services Agency had delivered its final decisions on October 27, including an important distinction between dumping and subsidization.</p>
<p>HDQ compared the four exporter categories in the final determination. Hebei Huatong had a dumping margin of 25.2%, Tianjin Feiya Fengda 45.3%, Zhejiang Cardiff 55.6% and all other exporters 90.3%. The gap between the lowest named margin and the residual category was 65.1 percentage points. The investigation found subsidy amounts of 3.1%, 0.5%, 2.2% and 45.2% respectively, expressed relative to export price. The 0.5% subsidy was considered insignificant, resulting in termination of that subsidy investigation.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Final investigation margins by exporter</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">90.3%</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">% of export price</span>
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
var margin = {left:108, right:24, top:18, bottom:46};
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
var labels=["Hebei","Tianjin","Zhejiang","All others"], names=["Dumping margin","Subsidy amount"], fr=false;
function fmtN(v,n){return v.toFixed(n).replace(".",fr?",":".");}
function legend(x,y,i,col){Rc(x,y-9,12,8,col);T(x+17,y,names[i],"start",11,"#56585b");}

var A=[25.2,45.3,55.6,90.3],B=[3.1,.5,2.2,45.2];
function xp(v){return margin.left+v/100*PW;}function yp(i){return MT+48+i*52;}
[0,25,50,75,100].forEach(function(v){L(xp(v),MT+25,xp(v),FLOOR,"#d0d0d0",.5);T(xp(v),FLOOR+15,fmtN(v,0)+"%","middle",10,"#56585b");});
A.forEach(function(a,i){var y=yp(i);T(margin.left-10,y+4,labels[i],"end",12,"#56585b");L(xp(B[i]),y,xp(a),y,"#4a5568",1.6);Ci(xp(B[i]),y,5,"#4a5568");Ci(xp(a),y,5,"#8a3030");T(xp(B[i]),y+17,fmtN(B[i],1)+"%","middle",10,"#56585b");if(i!==3)H2(xp(a),y-10,fmtN(a,1)+"%","middle",11,"#8a3030","700");});
pill(xp(90.3)+8,yp(3),"90.3%",-14);legend(130,MT+10,0,"#8a3030");legend(335,MT+10,1,"#4a5568");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">CBSA, October 27, 2026; HDQ &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Historical dumping margins; not future anti-dumping duty rates. The separate subsidy investigation was terminated for Tianjin.</p>

<p>These are historical investigation margins, not a schedule of duties to apply to future consignments. CBSA explicitly warns that final dumping margins do not represent the anti-dumping duty assessed on future transactions. Named cooperating exporters can receive normal values; the relation of the applicable normal value to the export price determines whether and how much dumping duty is owing. The residual ministerial specification, subsidy amounts per metre and product scope also matter.</p>
<p>The legal distinction is not academic for procurement: a distributor changing its source within China cannot assume equivalent treatment based on the supplier''s catalogue or country alone. The determination and finding are limited to covered goods; full product definitions and exclusions must be reviewed independently of tariff classification headings.</p>
<p>A separate preliminary injury inquiry concerning low-voltage power cables from China began December 7. Its determination is scheduled for February 2, 2027. It is not a completed finding and should not be confused with the unarmoured building cable measure. Suppliers operating in both categories may face different regulatory timelines.</p>
<p>For portfolio research, the useful questions include whether an issuer buys subject products, knows their actual producing exporter and has contract terms that allocate any incremental charges. The evidence does not quantify a particular company''s tariff expense or establish a blanket duty on every Chinese cable.</p>
<h2>Sources</h2>
<ul><li><a href="https://cbsa-asfc.gc.ca/sima-lmsi/i-e/ubc2026/ubc2026-nf-eng.html">CBSA, Notice of final decisions / ASFC, avis de décisions définitives, 27 Oct. 2026</a></li><li><a href="https://www.canada.ca/en/international-trade-tribunal/news/2026/11/tribunal-finds-injurycertain-unarmoured-building-cables-from-china.html">CITT, injury finding / TCCE, conclusions de dommage, 26 Nov. 2026</a></li><li><a href="https://citt-tcce.gc.ca/en/news/tribunal-initiates-inquiry-low-voltage-power-cables-china">CITT, Low Voltage Power Cables inquiry / TCCE, enquête sur les câbles basse tension, 7 Dec. 2026</a></li></ul>',
  '<p>Ask industrial and construction clients to map affected input specifications to their actual producer and importer of record. For listed companies, monitor disclosure of sourcing changes and pricing pass-through rather than using investigation margins as a forecast of landed costs.</p>',
  '',
  '[{"value":"90.3%","label":"All-other-exporter investigation dumping margin"},{"value":"65.1 pp","label":"Gap versus lowest named margin"},{"value":"0.5%","label":"Insignificant subsidy for Tianjin exporter"}]',
  'geo-185.jpg',
  'A cut electrical cable illustrates the product-specific scope of the Canadian trade remedy.',
  3,
  '2026-12-14T12:53:21',
  'theme:trade-remedies,theme:china,theme:construction',
  1,
  'CBSA, Notice of final decisions / ASFC, avis de décisions définitives, 27 Oct. 2026 — https://cbsa-asfc.gc.ca/sima-lmsi/i-e/ubc2026/ubc2026-nf-eng.html | CITT, injury finding / TCCE, conclusions de dommage, 26 Nov. 2026 — https://www.canada.ca/en/international-trade-tribunal/news/2026/11/tribunal-finds-injurycertain-unarmoured-building-cables-from-china.html | CITT, Low Voltage Power Cables inquiry / TCCE, enquête sur les câbles basse tension, 7 Dec. 2026 — https://citt-tcce.gc.ca/en/news/tribunal-initiates-inquiry-low-voltage-power-cables-china'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/14/terravest-distribution-cash-working-capital-capex',
  'market',
  'article',
  'TerraVest Reported $80 Million Available for Distribution. Actual Cash After Capital and Leases Was $8 Million.',
  'The dividend increase comes alongside working-capital investment and growth capital expenditure, neither of which is deducted in the company’s distribution cash measure.',
  '<p>TerraVest’s latest quarter produced $80.2 million of company-defined cash available for distribution. HDQ calculated that operating cash less all paid property, plant and equipment purchases and lease repayments was $8.3 million. This still exceeded the $4.3 million dividends paid, but gives a different view of near-term cash retention.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>TerraVest Industries raised its quarterly dividend by 12.5% on Friday as it reported fiscal 2026 results. The industrial manufacturer’s cash available for distribution (CAD), a management-defined liquidity measure, rose to $80.188 million in the fourth quarter from $43.496 million a year earlier. The distinction between that measure and money actually retained after capital spending matters to an income-oriented shareholder.</p>
<p>Start with the company''s reconciliation for the quarter ended September 30. Cash flow from operating activities was $30.004 million. TerraVest added back $59.102 million of changes in non-cash working capital, then deducted $4.515 million in maintenance capital expenditures and $4.403 million in lease repayments. That reconciles exactly to $80.188 million of CAD.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">From distribution cash to actual quarterly cash residual</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">$8.3M</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">C$ millions · Q4 FY2026</span>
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
var margin = {left:65, right:24, top:18, bottom:46};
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
var labels=["Company CAD","Working capital","Growth capex","Cash residual","Dividends","After dividends"], names=["Starting / ending amounts","Cash uses"], fr=false;
function fmtN(v,n){return v.toFixed(n).replace(".",fr?",":".");}
function legend(x,y,i,col){Rc(x,y-9,12,8,col);T(x+17,y,names[i],"start",11,"#56585b");}

var V=[80.188,-59.102,-12.748,8.338,-4.285,4.053], from=[0,21.086,8.338,0,4.053,0], to=[80.188,80.188,21.086,8.338,8.338,4.053], col=["#1a3560","#8a3030","#8a3030","#397955","#8a3030","#397955"];
function yp(v){return FLOOR-v/100*PH;} function xp(i){return margin.left+(i+.5)*PW/6;}
grid([0,20,40,60,80,100],yp);ylab([0,20,40,60,80,100],yp,function(v){return fmtN(v,0);});
V.forEach(function(v,i){var x=xp(i);Rc(x-27,yp(to[i]),54,yp(from[i])-yp(to[i]),col[i]);if(i<5){var dest=i===0?to[i]:i===3?to[i]:from[i];L(x+27,yp(dest),xp(i+1)-27,yp(dest),"#4a5568",.9,"3,3");}T(x,FLOOR+17,labels[i],"middle",9,"#56585b");if(i!==3)H2(x,yp(to[i])-8,(v<0?"−":"")+fmtN(Math.abs(v),1),"middle",11,col[i],"700");});
pill(xp(3)+27,yp(8.338),"$8.3M",-12);legend(90,MT+12,0,"#1a3560");legend(290,MT+12,1,"#8a3030");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">TerraVest, December 11, 2026; HDQ &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Remove the working-capital add-back and growth capex from company-defined CAD; remaining cash excludes other investing and financing.</p>

<p>The company also disclosed $17.263 million in total paid purchases of property, plant and equipment, including $12.748 million considered growth capital. HDQ subtracted total paid PP&amp;E and the same lease repayments from operating cash: $30.004 million less $17.263 million less $4.403 million equals $8.338 million. Compared with the $4.285 million dividends actually paid, this alternative quarterly cash residual was 1.95 times the distribution, leaving about $4.053 million after it.</p>
<p>That is not TerraVest’s own free cash flow measure or a standardized IFRS metric. It does not subtract acquisitions, financing transactions or other investing activity. The company''s CAD measure is designed to smooth working-capital swings and distinguish maintenance from growth investment, useful for assessing recurring operations. Growth capital may create future value; seasonal working-capital movements may reverse. Neither conclusion makes those cash uses imaginary.</p>
<p>TerraVest attributed the latest quarterly operating cash increase partly to higher adjusted EBITDA, offset in part by an adverse working-capital movement. Management also noted unusually strong profitability on data-centre projects in the quarter that it does not expect to sustain at that level. The annual cash picture was stronger than a single-quarter snapshot: operating cash of $216.048 million, though not directly comparable to the quarterly residual without matching annual total capex.</p>
<p>The divergence between the two cash measures is the monitoring opportunity. Track collections, inventory and deposits as data-centre projects are delivered, total capex versus maintenance spending, and actual payments after the new dividend takes effect. The calculation is not a prediction of a dividend cut or a judgement on the long-run economics of the investment.</p>
<h2>Sources</h2>
<ul><li><a href="https://www.newswire.ca/news-releases/terravest-announces-fourth-quarter-and-year-end-results-for-fiscal-2026-a-12-5-dividend-increase-and-announces-board-changes-825231123.html">TerraVest Industries, fiscal 2026 results / résultats de l’exercice 2026, 11 Dec. 2026</a></li></ul>',
  '<p>When reviewing a dividend-growth mandate, reconcile issuer-defined payout measures with actual cash movements after total capital spending and leases. Distinguish the ability to defer investment from cash already consumed; use multiple quarters to evaluate seasonal swings.</p>',
  '',
  '[{"value":"$80.2M","label":"Company-defined Q4 cash available for distribution"},{"value":"$8.3M","label":"HDQ operating cash less all paid PP&E and leases"},{"value":"1.95×","label":"Residual / dividends paid"}]',
  'market-185.jpg',
  'Cooling infrastructure in an illustrative data centre reflects the industrial project activity discussed in TerraVest’s results.',
  3,
  '2026-12-14T12:55:21',
  'company:TerraVest,theme:cash-flow,theme:dividends',
  1,
  'TerraVest Industries, fiscal 2026 results / résultats de l’exercice 2026, 11 Dec. 2026 — https://www.newswire.ca/news-releases/terravest-announces-fourth-quarter-and-year-end-results-for-fiscal-2026-a-12-5-dividend-increase-and-announces-board-changes-825231123.html'
);
