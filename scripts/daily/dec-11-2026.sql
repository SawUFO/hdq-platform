INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/11/gic-accrued-interest-deposit-insurance-headroom',
  'behaviour',
  'article',
  'A $98,000 GIC Can Outgrow Its Deposit Insurance Before Maturity',
  'At 4% compounded annually, an eligible two-year GIC can sit nearly $6,000 above the current $100,000 CDIC limit by maturity.',
  '<p>The purchase amount can understate how much of a GIC will be exposed later. At 4% compounded annually, $98,000 grows to $105,997 in two years. An advisor checking full coverage through maturity would size the deposit using the maturity value and aggregate it with other eligible deposits in the same category at the issuing member.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>A client who caps each GIC purchase at $100,000 can still end up with money above the insurance limit. The Canada Deposit Insurance Corporation includes interest in the amount it insures. With a two-year GIC at 4%, even a starting balance of $98,000 leaves too little room for the interest that builds over the term.</p>
<p>HDQ calculated the balance at three points for a deposit that compounds annually and keeps the interest in the GIC. After one year it reaches $101,920. At maturity it reaches $105,996.80. The same client goes from having $2,000 of unused coverage to having roughly $6,000 above the limit, even with no new deposits. This is an illustration of coverage under current rules, assuming an eligible deposit at a CDIC member.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">Interest can use up the insured headroom</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">$5,997</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">C$ · illustrative balances</span>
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
var margin = {left:82, right:34, top:24, bottom:55};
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
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 14 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 4.5, s, "middle", 14, "#111111", "700"); }

const d = {"principal":98000,"rate":0.04,"years":[0,1,2],"cap":100000}, labs = ["Purchase","Year 1","Maturity"];
const fr = false, locale = fr ? "fr-CA" : "en-CA";
const navy="#1A3560", neutral="#4A5568", grey="#56585B", red="#8A3030", green="#397955";
function num(v,p){return v.toLocaleString(locale,{minimumFractionDigits:p,maximumFractionDigits:p});}
function cash(v,p){return fr?num(v,p)+" $":"$"+num(v,p);}
function signed(v){return (v<0?"−":"+")+num(Math.abs(v),1);}
function label(x,y,t){return T(x,y,t,"middle",15,grey);}
function tickLabels(ticks,y,fmt){ticks.forEach(v=>T(margin.left-7,y(v)+4,fmt?fmt(v):num(v,0),"end",13,grey));}

const vals = d.years.map(yr => d.principal * (1 + d.rate) ** yr);
const y = v => FLOOR - (v - 96000) / 12000 * (PH - 12);
const xx = i => 175 + i * 174;
const ticks = [96000, 100000, 104000, 108000];
Rc(margin.left, y(d.cap+300), PW, y(d.cap-300) - y(d.cap+300), "#FCF5F4");
grid(ticks, y);
tickLabels(ticks, y, u => fr ? num(u/1000,0) + " k$" : "$" + num(u/1000,0) + "k");
L(margin.left, y(d.cap), RIGHT, y(d.cap), red, 1, "4 4");
axes();
Pa(vals.map((v,i) => (i ? "L" : "M") + xx(i) + " " + y(v)).join(" "), navy, 1.8, "4 3");
vals.forEach((v,i) => {
  const x = xx(i), yv = y(v);
  Ci(x, yv, 5, i ? red : navy);
  label(x, FLOOR+27, labs[i]);
  if (i !== 2) H2(x, yv-13, cash(v,0), "middle", 15, neutral, "700");
});
pill(xx(2)+63, y(vals[2]), cash(vals[2],0), -13);

svg.setAttribute("role","img");
svg.setAttribute("aria-label","Interest can use up the insured headroom");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Source: CDIC and HDQ calculations &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Illustration assumes a two-year GIC with 4% interest compounded annually, retained in the deposit, with no other eligible deposits in the same category at the issuer.</p>
<h2>Set the amount using the maturity balance</h2>
<p>Working backwards, $100,000 divided by 1.04 squared gives a maximum principal of about $92,456. Rounded down to a whole dollar, $92,455 stays under the limit at maturity. Existing eligible deposits and the interest those deposits earn would use some of that room. The financial institution that issues the GIC matters, including when the client buys it through a different institution. For a brokered GIC, verify whether it is held in client name or through a nominee and check the corresponding coverage and disclosure rules.</p>
<p>Budget 2026 proposed a $250,000 limit and removing the cap for eligible deposits in registered and tax-free accounts. CDIC says those changes have yet to take effect. Until implementation, a client relying on coverage can ask for principal and accrued interest by issuer and insurance category, along with where the contract sends any interest paid out during the term.</p>
<h2>Sources</h2>
<ul><li><a href="https://www.cdic.ca/depositors/videos-and-resources/faqs/">CDIC, Frequently asked questions</a></li><li><a href="https://www.cdic.ca/depositors/whats-covered/guaranteed-investment-certificates-gics/">CDIC, Guaranteed Investment Certificates</a></li><li><a href="https://www.budget.canada.ca/2026/report-rapport/anx3-en.html">Finance Canada, Budget 2026, Annex 3</a></li></ul>',
  '<p>Ask for the maturity amount and reconcile it with other eligible balances in the same category at that member. If a client plans to keep the full balance insured, reserve room for interest before placing or renewing the deposit.</p>',
  '',
  '[{"value":"$100,000","label":"Current CDIC limit per insured category at a member"},{"value":"$5,997","label":"Approximate balance above the limit at maturity"},{"value":"$92,455","label":"Maximum starting principal in whole dollars in this example"}]',
  'behaviour-183.jpg',
  'A nearly full glass illustrates how a small addition can use up the remaining headroom.',
  3,
  '2026-12-11T07:59:35',
  'theme:gics,theme:deposit-insurance,theme:client-communication',
  1,
  'CDIC, Frequently asked questions — https://www.cdic.ca/depositors/videos-and-resources/faqs/ | CDIC, Guaranteed Investment Certificates — https://www.cdic.ca/depositors/whats-covered/guaranteed-investment-certificates-gics/ | Finance Canada, Budget 2026, Annex 3 — https://www.budget.canada.ca/2026/report-rapport/anx3-en.html'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/11/fhsa-first-withdrawal-deduction-order',
  'tax',
  'article',
  'A First FHSA Withdrawal Can End the Deduction Window Before December 31',
  'For a buyer with $8,000 of available room, funding the FHSA before its first qualifying withdrawal can preserve an $8,000 deduction.',
  '<p>A December buyer can have unused FHSA room and still lose the deduction by making a first qualifying withdrawal before the cash contribution posts. At an illustrative 30% marginal rate, reversing that order can change the tax result by $2,400. The issuer’s processing dates belong on the closing checklist.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>For a buyer closing in December, the deadline for an FHSA deduction can arrive with the first qualifying withdrawal. A cash contribution made before that withdrawal may be deductible. The same contribution made after it cannot be deducted in any tax year, even if both transactions occur before December 31.</p>
<p>Take an eligible buyer who already has some money in the account and has $8,000 of remaining participation room. The buyer can contribute $8,000 of available cash before drawing on the account for the purchase. At a flat 30% marginal rate across that deduction, the difference is $2,400 in illustrative tax savings. If the buyer takes the first qualifying withdrawal before the contribution, the additional cash produces no deduction. A direct RRSP-to-FHSA transfer uses participation room and also produces no new deduction.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">The timing of the first withdrawal changes the deduction</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">$8,000</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">C$ deduction · scenarios</span>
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
var margin = {left:82, right:34, top:24, bottom:55};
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
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 14 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 4.5, s, "middle", 14, "#111111", "700"); }

const d = {"cash":8000,"deductions":[8000,0,0],"rate":0.3}, labs = ["Cash before","Cash after","RRSP transfer"];
const fr = false, locale = fr ? "fr-CA" : "en-CA";
const navy="#1A3560", neutral="#4A5568", grey="#56585B", red="#8A3030", green="#397955";
function num(v,p){return v.toLocaleString(locale,{minimumFractionDigits:p,maximumFractionDigits:p});}
function cash(v,p){return fr?num(v,p)+" $":"$"+num(v,p);}
function signed(v){return (v<0?"−":"+")+num(Math.abs(v),1);}
function label(x,y,t){return T(x,y,t,"middle",15,grey);}
function tickLabels(ticks,y,fmt){ticks.forEach(v=>T(margin.left-7,y(v)+4,fmt?fmt(v):num(v,0),"end",13,grey));}

const v = d.deductions, x0 = 188, xx = a => x0 + a/8000 * 400;
const yy = i => 55 + 73*i;
[0,2000,4000,6000,8000].forEach(a => {
  L(xx(a), 26, xx(a), 229, "#D0D0D0", .6);
  label(xx(a), 250, cash(a,0));
});
v.forEach((a,i) => {
  const y = yy(i), color = i === 0 ? green : neutral;
  T(x0-14, y+5, labs[i], "end", 15, grey);
  if (a) L(x0,y,xx(a),y,color,1.8);
  Ci(xx(a),y,5,color);
  if (i) T(x0+14,y+5,cash(a,0),"start",15,neutral,"700");
});
pill(xx(v[0])+57,yy(0),cash(v[0],0),-18);

svg.setAttribute("role","img");
svg.setAttribute("aria-label","The timing of the first withdrawal changes the deduction");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Source: CRA and HDQ calculations &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Each case uses $8,000 of available FHSA participation room. The RRSP transfer is assumed to occur before the first qualifying withdrawal.</p>
<h2>Bank processing determines which transaction happens first</h2>
<p>CRA says there is no minimum holding period before an amount can be used in a qualifying withdrawal. That makes a short interval possible, but the issuer has to post the contribution and complete the withdrawal in the right sequence. If a buyer plans to withdraw after closing, one of the qualifying conditions is that the home was acquired no more than 30 days before the withdrawal. The buyer also needs to meet the other conditions, including the written purchase agreement and the principal residence requirement, and submit Form RC725 to the issuer.</p>
<p>Before a first withdrawal request goes in, reconcile remaining room across the client’s FHSAs and confirm whether incoming funds are cash or an RRSP transfer. A cash contribution made in January cannot be used as an FHSA deduction for the preceding year. For December buyers, the practical decision is when the issuer can process both steps without making closing funds late.</p>
<h2>Sources</h2>
<ul><li><a href="https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/first-home-savings-account/tax-deductions-fhsa-contributions.html">CRA, Tax deductions for FHSA contributions</a></li><li><a href="https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/first-home-savings-account/withdrawals-transfers-out-your-fhsas.html">CRA, Withdrawals and transfers out of your FHSAs</a></li></ul>',
  '<p>Confirm available room, cash source and the issuer’s posting dates before the first RC725 is processed. Compare the potential deduction with the buyer’s need for firm funds at closing.</p>',
  '',
  '[{"value":"$8,000","label":"Potential deduction if eligible cash goes in first"},{"value":"$0","label":"Deduction for the same cash after the first qualifying withdrawal"},{"value":"$2,400","label":"Illustrative tax difference at a 30% marginal rate"}]',
  'tax-183.jpg',
  'A roller and drop cloth in an empty room suggest the work that starts after a first home closes.',
  3,
  '2026-12-11T08:01:35',
  'theme:fhsa,theme:first-home-purchase,theme:year-end-planning',
  1,
  'CRA, Tax deductions for FHSA contributions — https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/first-home-savings-account/tax-deductions-fhsa-contributions.html | CRA, Withdrawals and transfers out of your FHSAs — https://www.canada.ca/en/revenue-agency/services/tax/individuals/topics/first-home-savings-account/withdrawals-transfers-out-your-fhsas.html'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/11/net-foreign-assets-third-quarter-revaluation',
  'economy',
  'article',
  'Valuation Changes Explain 93% of Canada’s $41.5 Billion Drop in Net Foreign Assets',
  'Market and currency revaluations shaved $38.5 billion from Canada’s net foreign asset position in Q3. Net transactions added $100 million.',
  '<p>Thursday’s data show a smaller net foreign asset position even though net transactions added slightly to it. The distinction matters when a client reads the headline as evidence that Canadians sold foreign assets or that foreign investors pulled back. Both sides of the country’s balance sheet grew.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Canada’s net foreign asset position fell by $41.5 billion in the third quarter. The release from Statistics Canada on Thursday shows how little of that move came from the net result of actual transactions. Those transactions added $100 million. Market prices and exchange rates together reduced the position by $38.5 billion, about 93% of the total decline.</p>
<p>HDQ reconciled the two sides of the balance sheet. Market prices raised the value of Canada’s external assets by $32.0 billion and raised the value of its external liabilities by $58.6 billion, producing a $26.6 billion net decline. Currency moves cut $20.3 billion from assets and $8.4 billion from liabilities, leaving a further $11.9 billion net decline. Other changes, a category that includes reclassifications and changes in derivatives values, reduced the position by $3.1 billion. The position ended the quarter at $2.069 trillion.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">What moved Canada’s net foreign assets?</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">−$26.6B</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">C$ billions · Q3 2026</span>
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
var margin = {left:82, right:34, top:24, bottom:55};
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
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 14 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 4.5, s, "middle", 14, "#111111", "700"); }

const d = {"transactions":0.1,"fx":-11.9,"prices":-26.6,"other":-3.1,"change":-41.5,"opening":2110.1,"closing":2068.6}, labs = ["Transactions","Exchange rates","Market prices","Other changes"];
const fr = false, locale = fr ? "fr-CA" : "en-CA";
const navy="#1A3560", neutral="#4A5568", grey="#56585B", red="#8A3030", green="#397955";
function num(v,p){return v.toLocaleString(locale,{minimumFractionDigits:p,maximumFractionDigits:p});}
function cash(v,p){return fr?num(v,p)+" $":"$"+num(v,p);}
function signed(v){return (v<0?"−":"+")+num(Math.abs(v),1);}
function label(x,y,t){return T(x,y,t,"middle",15,grey);}
function tickLabels(ticks,y,fmt){ticks.forEach(v=>T(margin.left-7,y(v)+4,fmt?fmt(v):num(v,0),"end",13,grey));}

const v = [d.transactions,d.fx,d.prices,d.other], x0 = 568;
const xx = a => x0 + a*11.6, yy = i => 53 + i*51;
[-30,-20,-10,0].forEach(a => {
  L(xx(a), 29, xx(a), 226, "#D0D0D0", a===0?1:.65);
  label(xx(a), 252, num(a,0));
});
v.forEach((a,i) => {
  const y=yy(i), pos=a>0, x=xx(a);
  T(195,y+5,labs[i],"end",15,grey);
  Rc(Math.min(x0,x),y-8,Math.abs(x-x0),16,pos?green:red);
  if (i!==2) H2(pos?x+12:x-9,y+5,signed(a),"start",15,pos?green:red,"700");
});
pill(x0-14,yy(2),signed(d.prices),0);

svg.setAttribute("role","img");
svg.setAttribute("aria-label","What moved Canada’s net foreign assets?");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Source: Statistics Canada, Table 2 &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Net effects are asset changes minus liability changes. Statistics Canada’s four components sum to a $41.5 billion decline.</p>
<h2>Positive gross flows can coexist with a shrinking net position</h2>
<p>Canadian residents acquired $40.0 billion in foreign assets on net and foreign borrowing activity increased Canada’s liabilities by $39.9 billion. The net number is their difference. That near balance conceals meaningful movement underneath it, including a $7.0 billion net reduction in foreign equity and investment fund shares and $12.7 billion in transactions adding foreign debt securities on the Canadian asset side.</p>
<p>Currency effects were uneven because 97.3% of Canada’s international assets were denominated in foreign currencies, against 35.1% of its international liabilities. That asymmetry sheds light on national exposure. Individual portfolios have their own currency mix, asset exposures and hedges. Advisors using the latest data in an allocation conversation can separate the effects of local market returns, translation into Canadian dollars and actual trades before drawing conclusions about investor behaviour.</p>
<h2>Sources</h2>
<ul><li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261210/dq261210a-eng.htm">Statistics Canada, Canada&#x27;s international investment position, Q3 2026, December 10</a></li><li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261210/t002a-eng.htm">Statistics Canada, Table 2, quarterly reconciliation</a></li></ul>',
  '<p>Treat changes in national net external wealth as a starting point for attribution. In client reporting, show the contribution from underlying security returns and currency translation separately from actual portfolio flows.</p>',
  '',
  '[{"value":"−$41.5B","label":"Change in net foreign assets in Q3"},{"value":"−$38.5B","label":"Combined market and currency revaluation"},{"value":"+$0.1B","label":"Net contribution from financial transactions"}]',
  'economy-183.jpg',
  'Two buildings reflected in the same glass facade evoke the different valuations on either side of Canada’s international balance sheet.',
  3,
  '2026-12-11T08:03:35',
  'entity:statistics-canada,theme:international-investment,theme:currency-risk',
  1,
  'Statistics Canada, Canada''s international investment position, Q3 2026, December 10 — https://www150.statcan.gc.ca/n1/daily-quotidien/261210/dq261210a-eng.htm | Statistics Canada, Table 2, quarterly reconciliation — https://www150.statcan.gc.ca/n1/daily-quotidien/261210/t002a-eng.htm'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/11/cbam-norway-iceland-shared-annual-threshold',
  'geo',
  'article',
  'From January, a Two-Tonne Iceland Shipment Can Put a Buyer’s Full 51 Tonnes Under CBAM',
  'The EU, Norway and Iceland will share one 50-tonne annual threshold per importer for specified goods, including covered cement, steel and aluminium.',
  '<p>A Canadian exporter’s order can fall below the carbon-border threshold on its own while taking the buyer above it once purchases across the EU, Norway and Iceland are combined. In an illustrative 51-tonne order book, the obligations reach the full year’s covered imports. The importer’s aggregate order book can matter more to pricing than the new shipment’s weight.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Starting January 1, a buyer measuring its carbon-border exposure by destination can miss the threshold. The European Commission says the EU, Norway and Iceland will apply the 50-tonne annual exemption jointly for covered cement, fertilisers, aluminium, iron and steel. The calculation combines the covered net mass across eligible product codes for each importer in the calendar year.</p>
<p>HDQ tested the rule for one EU-based importer buying 32 tonnes for entry into the EU, 17 for Norway and two for Iceland, all newly imported covered goods in 2027. The first two orders together come to 49 tonnes. The last order takes the total to 51. The regulation applies the obligations to the emissions embedded in the full year''s covered imports once the threshold is exceeded. That puts the whole 51 tonnes in scope in this illustration. Exactly 50 tonnes would remain within the exemption. Electricity and hydrogen are outside this mass-based exemption.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">One importer’s orders across three customs territories</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">51 t</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">Net tonnes · illustrative 2027 orders</span>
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
var margin = {left:82, right:34, top:24, bottom:55};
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
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 14 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 4.5, s, "middle", 14, "#111111", "700"); }

const d = {"eu":32,"norway":17,"iceland":2,"threshold":50,"cumulative":[32,49,51]}, labs = ["EU","With Norway","With Iceland"];
const fr = false, locale = fr ? "fr-CA" : "en-CA";
const navy="#1A3560", neutral="#4A5568", grey="#56585B", red="#8A3030", green="#397955";
function num(v,p){return v.toLocaleString(locale,{minimumFractionDigits:p,maximumFractionDigits:p});}
function cash(v,p){return fr?num(v,p)+" $":"$"+num(v,p);}
function signed(v){return (v<0?"−":"+")+num(Math.abs(v),1);}
function label(x,y,t){return T(x,y,t,"middle",15,grey);}
function tickLabels(ticks,y,fmt){ticks.forEach(v=>T(margin.left-7,y(v)+4,fmt?fmt(v):num(v,0),"end",13,grey));}

const vals = d.cumulative, xx = i => 168 + i*175;
const y = v => FLOOR - (v/60)*(PH-12);
const ticks = [0,10,20,30,40,50,60];
grid(ticks,y); tickLabels(ticks,y); axes();
vals.forEach((v,i) => {
  const x=xx(i), yp=y(v);
  Rc(x-22,yp,44,FLOOR-yp,i===2?red:navy,i===2?.90:.65);
  label(x,FLOOR+26,labs[i]);
  if (i!==2) H2(x,yp-10,num(v,0)+" t","middle",15,neutral,"700");
});
L(margin.left,y(d.threshold),RIGHT,y(d.threshold),neutral,1,"4 4");
pill(xx(2)+38,y(vals[2]),num(vals[2],0)+" t",-17);

svg.setAttribute("role","img");
svg.setAttribute("aria-label","One importer’s orders across three customs territories");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Source: European Commission and HDQ scenario &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Illustration assumes one importer, three first entries of covered goods and no other relevant imports. The line shows the legal threshold, and the bars show cumulative net mass of goods.</p>
<h2>Different customs identifiers can belong to the same importer</h2>
<p>Importers still use the domestic identifier required where they make the customs declaration. The Commission says the identifiers for the same operator can need to be linked. Separate identifiers therefore do not establish separate allowances. Conversely, covered goods already released for free circulation and already subject to the mechanism in one participating territory can qualify for an exemption when subsequently released in another. The declarant needs evidence of the first release. The example assumes three first entries and no such exemption.</p>
<p>The 51 tonnes measure product weight. The certificate requirement and any resulting cost depend on embedded emissions and the applicable adjustments. The importer or its representative handles the customs obligation, while the commercial contract determines what the Canadian supplier must provide and who ultimately bears the cost. For a lender or advisor examining a year-end order book, the useful check is the buyer’s cumulative mass, which entries count, and whether the price allows for compliance and emissions documentation.</p>
<h2>Sources</h2>
<ul><li><a href="https://eur-lex.europa.eu/eli/reg/2023/956/2025-10-20/eng/pdf">EU CBAM Regulation 2023/956, Article 2a and Annex VII</a></li><li><a href="https://taxation-customs.ec.europa.eu/document/download/8d8c0277-4fcb-4148-a919-7e0ed5a18b68_en?filename=Notice+CBAM+implementation+following+EEA+agreement.pdf">European Commission, implementation following incorporation into the EEA Agreement, sections 1 and 7</a></li></ul>',
  '<p>When reviewing an exporter’s 2027 margin assumptions, ask the buyer or broker to confirm the importing entity and its aggregate exposure across the three territories. Verify who supplies emissions data and who absorbs any certificate-related charges.</p>',
  '',
  '[{"value":"50 t","label":"Combined annual threshold as of January 1, 2027"},{"value":"51 t","label":"Cumulative covered volume in the illustration"},{"value":"2 t","label":"Illustrative shipment that takes the importer over"}]',
  'geo-183.jpg',
  'Cement sacks on a warehouse scale illustrate how shipment weights add up at the importer level.',
  3,
  '2026-12-11T08:05:35',
  'theme:carbon-border-adjustment,theme:trade-policy,entity:european-union',
  1,
  'EU CBAM Regulation 2023/956, Article 2a and Annex VII — https://eur-lex.europa.eu/eli/reg/2023/956/2025-10-20/eng/pdf | European Commission, implementation following incorporation into the EEA Agreement, sections 1 and 7 — https://taxation-customs.ec.europa.eu/document/download/8d8c0277-4fcb-4148-a919-7e0ed5a18b68_en?filename=Notice+CBAM+implementation+following+EEA+agreement.pdf'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/11/empire-eps-share-count-denominator',
  'market',
  'article',
  'Empire Earned Less. A Lower Share Count Lifted EPS to 70 Cents.',
  'Using last year’s diluted share count, Empire’s latest $156 million profit works out to roughly 67 cents per share, against 69 cents a year earlier.',
  '<p>Empire’s diluted EPS rose a cent even as earnings attributable to shareholders fell $3 million. Holding the share count constant reverses the year-over-year EPS increase. The $75 million Empire spent repurchasing shares this quarter is a separate cash-allocation decision to weigh alongside that per-share benefit.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Empire’s second-quarter earnings per share rose to 70 cents from 69 cents. Yet net earnings attributable to shareholders fell to $156 million from $159 million. The diluted weighted-average share count fell to 223.4 million from 231.4 million, enough to turn lower aggregate profit into a per-share increase.</p>
<p>Holding the denominator at last year’s 231.4 million shares, HDQ calculates roughly 67 cents of EPS on the latest quarter’s $156 million in earnings. At the current share count, the same rounded earnings figure produces about 70 cents. The difference is about 2.4 cents before rounding. The comparison isolates the effect of the denominator using rounded figures as published. It does not model the interest income or other effects that retaining the cash used for buybacks might have produced.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">The lower share count changes the EPS comparison</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">$0.70</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">C$ per diluted share · fiscal Q2</span>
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
var margin = {left:82, right:34, top:24, bottom:55};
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
function pill(lastX, lastY, s, dy){ var k = (s === s.toUpperCase() && /[A-Z]/.test(s)) ? 0.68 : 0.58; var pillW = Math.ceil(s.length * 14 * k) + 10, pillH = 16; var pillX = lastX - pillW - 6; if (pillX < margin.left) pillX = margin.left; var pillY = lastY - pillH / 2 + (dy || 0); if (pillY < MT) pillY = MT; if (pillY + pillH > FLOOR) pillY = FLOOR - pillH; svg.appendChild(el("rect", {x:pillX, y:pillY, width:pillW, height:pillH, rx:"3", fill:"#e8a825"})); T(pillX + pillW / 2, pillY + pillH / 2 + 4.5, s, "middle", 14, "#111111", "700"); }

const d = {"earnings":[159,156],"shares":[231.4,223.4],"reported":[0.69,0.7],"cashBuybacks":75,"cfo":[404,544]}, labs = ["Last year","Old share count","Reported"];
const fr = false, locale = fr ? "fr-CA" : "en-CA";
const navy="#1A3560", neutral="#4A5568", grey="#56585B", red="#8A3030", green="#397955";
function num(v,p){return v.toLocaleString(locale,{minimumFractionDigits:p,maximumFractionDigits:p});}
function cash(v,p){return fr?num(v,p)+" $":"$"+num(v,p);}
function signed(v){return (v<0?"−":"+")+num(Math.abs(v),1);}
function label(x,y,t){return T(x,y,t,"middle",15,grey);}
function tickLabels(ticks,y,fmt){ticks.forEach(v=>T(margin.left-7,y(v)+4,fmt?fmt(v):num(v,0),"end",13,grey));}

const vals = [d.reported[0],d.earnings[1]/d.shares[0],d.reported[1]];
const xx = i => 172 + i * 177;
const y = v => FLOOR - (v-.65)/.06 * (PH-12);
const ticks = [.65,.67,.69,.71];
grid(ticks,y); tickLabels(ticks,y,v=>cash(v,2)); axes();
L(xx(0),y(vals[0]),xx(1),y(vals[1]),red,1.8,"5 4");
L(xx(1),y(vals[1]),xx(2),y(vals[2]),navy,1.8,"5 4");
vals.forEach((v,i) => {
  const x=xx(i), yp=y(v);
  Ci(x,yp,5,i===1?red:navy);
  label(x,FLOOR+28,labs[i]);
  if (i!==2) H2(x,yp-12,cash(v,2),"middle",15,neutral,"700");
});
pill(xx(2)+30,y(vals[2]),cash(vals[2],2),-17);

svg.setAttribute("role","img");
svg.setAttribute("aria-label","The lower share count changes the EPS comparison");
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Source: Empire fiscal Q2 2027 release and HDQ calculation &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">The middle point divides $156 million of current earnings attributable to shareholders by 231.4 million diluted weighted-average shares. The prior and current endpoints are reported EPS.</p>
<h2>Read the repurchases beside operating results</h2>
<p>Empire reported $75 million of cash consideration on about 1.55 million repurchased shares in the quarter. The decrease in the diluted weighted-average count spans a year, so the eight-million-share change cannot be assigned to this quarter’s purchases. Share count is an important part of management’s long-term EPS objective, which explicitly includes buybacks as well as net earnings. Empire said it could no longer say where this fiscal year’s adjusted EPS growth would land relative to that long-term objective.</p>
<p>The quarter also had stronger operating signals. Operating income rose to $299 million from $295 million and operating cash flow increased by $140 million to $544 million. Those figures give investors a way to test whether the per-share gain is accompanied by a durable improvement in the business. For an advisor comparing consumer staples holdings, reported EPS answers what each diluted share earned. The constant-share comparison and operating cash flow help separate the business result from the capital allocation decision.</p>
<h2>Sources</h2>
<ul><li><a href="https://www.empireco.ca/uploads/2026/12/Empire-Q2-F27-Consolidated-News-Release-SEDAR.pdf?id=axx12z">Empire Company Limited, fiscal Q2 2027 release, December 10, Net Earnings and NCIB tables</a></li><li><a href="https://www.empireco.ca/shareholders-investors-analysts">Empire Company Limited, fiscal Q2 2027 shareholder summary</a></li></ul>',
  '<p>Track Empire’s earnings and operating cash flow alongside diluted EPS and repurchases. Keep the share-count assumption explicit when comparing underlying earnings growth with peers.</p>',
  '',
  '[{"value":"$0.70","label":"Reported diluted EPS, up from $0.69"},{"value":"≈$0.67","label":"Current earnings at last year’s diluted share count"},{"value":"$75M","label":"Cash spent on share repurchases this quarter"}]',
  'market-183.jpg',
  'Crates of produce at a grocery distribution area illustrate Empire’s retail business without depicting an actual company site.',
  3,
  '2026-12-11T08:07:35',
  'entity:empire-company,ticker:emp-a,theme:share-repurchases',
  1,
  'Empire Company Limited, fiscal Q2 2027 release, December 10, Net Earnings and NCIB tables — https://www.empireco.ca/uploads/2026/12/Empire-Q2-F27-Consolidated-News-Release-SEDAR.pdf?id=axx12z | Empire Company Limited, fiscal Q2 2027 shareholder summary — https://www.empireco.ca/shareholders-investors-analysts'
);
