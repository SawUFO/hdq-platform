INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/12/hdq-weekend-dec-12-2026',
  'weekend',
  'weekend',
  'Canadian-Dollar Holdings Drove 84% of the Slowdown in Household Deposit Additions',
  'Households added just $522 million in Canadian currency and deposits in the third quarter. Fund purchases also slowed, leaving open where that money came from.',
  '<p>Canadian currency and deposits accounted for $9.2 billion of the $10.9 billion slowdown in household additions to currency and deposits. Foreign currency and deposits still made up most of the third-quarter addition. For advisors reviewing a cash reserve, that distinction matters when the bills are in Canadian dollars.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>One number in Friday’s household accounts deserves a closer look before the next cash review. Statistics Canada reported that households added $4.5 billion to currency and deposits in the third quarter. The underlying table shows that just $522 million of that net addition was in Canadian currency and deposits. The other $4.0 billion was in foreign currency and deposits, measured in Canadian dollars. <a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261211/dq261211a-eng.htm">Statistics Canada’s December 11 release</a> and <a href="https://www150.statcan.gc.ca/t1/tbl1/en/tv.action?pid=3610057801">Financial Flow Accounts, table 36-10-0578-01</a>.</p>
<p>The currency split also explains most of the quarter-to-quarter move. Net additions to currency and deposits fell by $10.9 billion from the second quarter. HDQ’s calculation attributes $9.2 billion of that decline, or 84%, to the Canadian-dollar line. It went from $9.7 billion to $522 million. The foreign-currency line also slowed, from $5.7 billion to $4.0 billion, and still made up about 88% of the third-quarter total.</p>
<h2>The slowdown survives a same-quarter check</h2>
<p>The flows are unadjusted for seasonality. To check whether a small third quarter was typical, HDQ compared the July-to-September period with the same quarter in each of the preceding ten years in the December 11 data. Total currency and deposit additions averaged $22.4 billion across those ten third quarters. The smallest Canadian-dollar addition among them was $3.7 billion in 2025, about seven times the latest $522 million. Comparing like quarters helps address recurring seasonal patterns. It still leaves room for exceptional periods and future revisions.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">WHERE NET ADDITIONS SLOWED</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">C$9.2B</span>
<span style="font-size:13px;color:#8a3030;">smaller Canadian-dollar addition</span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">Q3 VS. Q2 2026</span>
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
var margin = {left:266, right:24, top:18, bottom:46};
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
var rows = [{"v":-9.174,"text":"\u22129.2"},{"v":-1.728,"text":"\u22121.7"},{"v":-1.66,"text":"\u22121.7"}];
var labels = ["Canadian currency and deposits","Foreign currency and deposits","Mutual fund shares"];
var ticks = ["\u221212","\u22129","\u22126","\u22123","0"];
var unit = "Change in net additions, C$ billions";
svg.setAttribute("role", "img");
svg.setAttribute("aria-label", "Change in net additions, C$ billions. Canadian currency and deposits \u22129.2, Foreign currency and deposits \u22121.7, Mutual fund shares \u22121.7");
var lo = -12;
function xVal(v) { return margin.left + (v - lo) / (0 - lo) * PW; }
var zeroX = xVal(0);
var plotTop = 37;
var plotBottom = 239;
T(margin.left, 22, unit, "start", 14, "#56585B");
[-12,-9,-6,-3,0].forEach(function(v, i) {
  var x = xVal(v);
  L(x, plotTop, x, plotBottom, v === 0 ? "#4A5568" : "#D0D0D0", v === 0 ? 1 : 0.5);
  T(x, plotBottom + 24, ticks[i], "middle", 14, "#56585B");
});
rows.forEach(function(row, i) {
  var y = 74 + i * 69;
  var tip = xVal(row.v);
  if (i === 2) L(18, y - 34, RIGHT, y - 34, "#ECECEC", 1);
  Rc(tip, y - 10, zeroX - tip, 20, "#8A3030", i === 0 ? 1 : 0.72);
  T(margin.left - 16, y + 5, labels[i], "end", 16, "#4A5568", i === 0 ? 700 : 500);
  if (i === 0) {
    pill(tip, y, row.text);
  } else {
    T(tip - 9, y + 4, row.text, "end", 14, "#4A5568", 600);
  }
});
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Statistics Canada, table 36-10-0578-01, December 11 vintage &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Figures compare two positive net flows for each category. A negative bar indicates a smaller addition than in Q2. Figures are unadjusted for seasonality.</p>

<h2>Fund flows cannot trace the missing cash</h2>
<p>Households bought a net $50.9 billion in mutual fund shares in the third quarter, down from $52.5 billion in the second. The contrast with deposits is substantial, even though purchases slowed in both lines. These figures record net transactions across the household sector. They cannot tell whether the households buying fund units were the same ones adding less to deposits, or which investments inside the funds absorbed the money. Statistics Canada identifies substitution toward funds as one possible reading. The currency breakdown identifies where deposit accumulation slowed, while the funding source for fund purchases remains open.</p>
<p>The files also describe a quarter that ended before the Bank of Canada’s October and December rate increases. Wednesday’s decision lifted the overnight target to 2.75%, so current account terms and borrowing costs still need a fresh check. A quarterly addition measures how much households added on net during the period. It cannot establish how much accessible cash clients already held or how quickly those holdings can cover a bill. <a href="https://www.bankofcanada.ca/2026/12/fad-press-release-2026-12-09/">Bank of Canada, December 9 rate decision</a>.</p>
<p><em>Method:</em> Figures are in Canadian dollars. HDQ used the December 11 vintage of table 36-10-0578-01, household financial asset transactions. The Canadian component’s share of the slowdown is ($9,696M − $522M) ÷ ($15,418M − $4,516M). The historical benchmark is the simple average of unadjusted third-quarter observations from 2016 through 2025.</p>',
  '<p>For the next 90 days, list known Canadian-dollar outlays and match them to holdings that will be accessible by the due date. For each holding, verify its currency, redemption terms or maturity, and the earliest date proceeds can be used. For a foreign-currency holding, also check the net Canadian-dollar proceeds after conversion and the time needed to make the funds available.</p>',
  NULL,
  '[{"value": "84%", "label": "Share of the deposit slowdown from the Canadian-dollar line"}, {"value": "$522M", "label": "Q3 addition in Canadian currency and deposits"}, {"value": "$4.0B", "label": "Q3 addition in foreign currency and deposits"}]',
  'weekend-184.jpg',
  'A partly open safe deposit drawer illustrates the question of access when reviewing cash reserves.',
  4,
  '2026-12-12T07:52:40',
  'household-finances,liquidity,statistics-canada,foreign-currency,bank-of-canada',
  0,
  'Statistics Canada, National balance sheet and financial flow accounts, third quarter 2026, December 11, 2026. Statistics Canada, Financial Flow Accounts, table 36-10-0578-01, December 11, 2026 vintage, household vectors v62690912, v62690913, v62690914 and v62690937. Bank of Canada, December 9, 2026 policy decision.'
);
