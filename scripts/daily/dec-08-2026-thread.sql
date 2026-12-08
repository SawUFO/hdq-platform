INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/08/hdq-thread-dec-08-2026',
  'thread',
  'thread',
  'Canada Sent More Auto Parts to the U.S. as Its Car Exports Fell',
  'Canadian-made cars and light trucks lost C$1.41 billion in U.S. shipments over three matched months against 2024. Engines and parts gained C$786 million across the same border.',
  '<p>From August to October 2026, Canada exported almost C$1 billion less in Canadian-made passenger cars and light trucks than in the same months of 2024. Mexico and other markets offset 29% of the U.S. shortfall. Meanwhile, the U.S. accounted for 98% of the worldwide gain in Canadian-made engines and parts, a split worth tracking when comparing automakers with suppliers.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Canada’s passenger car and light truck exports to the United States were C$1.41 billion lower from August through October 2026 than in the same months of 2024. Over that stretch, U.S.-bound exports of Canadian-made engines and parts rose C$786 million. The split held in each of the three months, with the largest moves in both categories in October.</p>

<p>HDQ calculated that the U.S. share of worldwide domestic passenger car and light truck exports fell from 94.9% to 90.8% over the matched three-month periods. For engines and parts it rose from 90.6% to 91.5%. The same comparison from January through October yields the same direction in both categories. U.S. concentration is still above 90% for both, even as their U.S. shipment values move in opposite directions.</p>

<h2>Mexico supplied half the gains outside the U.S.</h2>
<p><a href="https://budget.canada.ca/2026/report-rapport/overview-apercu-en.html">Finance Canada’s November budget</a> showed a C$6.9 billion annualized U.S. decline across motor vehicles and parts and a C$2.1 billion gain elsewhere, comparing the three-month average through August with the 2024 average. <a href="https://international.canada.ca/en/global-affairs/corporate/reports/chief-economist/quarterly/fall-2026">Global Affairs Canada</a> had identified auto shipments as a source of export growth to Mexico in the second quarter. The December customs figures let us separate finished vehicles from parts and measure how much the newer destination gains covered.</p>

<p>Mexico added C$201 million in Canadian-made passenger cars and light trucks from August through October against 2024. All destinations outside the U.S. and Mexico together added C$209 million. The combined C$410 million covered 29% of the U.S. loss, with 15% covered by destinations beyond the two countries. Mexico’s gains appeared in all three months, with C$119 million in October alone.</p>

<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">WHERE CANADIAN-MADE AUTO EXPORTS CHANGED</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">−C$1.41B</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">U.S. FINISHED VEHICLES · AUG TO OCT 2026 VS 2024</span>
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
var margin = {left:164, right:24, top:18, bottom:46};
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
var groups = [["Passenger cars and light trucks",[-1405289,200999,208764]],["Engines and parts",[785529,12146,5892]]];
var labels = ["United States", "Mexico", "All other markets"];
function xp(v){ return margin.left + (v + 1550) / 2500 * PW; }
var zero = xp(0);
svg.setAttribute("role","img");
svg.appendChild(el("title",{},"Canadian-made finished vehicles and parts went in opposite directions in the U.S."));
[-1500,-1000,-500,0,500,900].forEach(function(v){
  var xx = xp(v);
  L(xx, MT + 20, xx, FLOOR, v === 0 ? "#8b99af" : "#d0d0d0", v === 0 ? 1 : 0.6);
  T(xx, FLOOR + 22, fmt(v), "middle", 14, "#56585b");
});
T(margin.left, FLOOR + 41, "Change in declared export value, C$ millions", "start", 14, "#56585b");
groups.forEach(function(group, i){
  var top = 29 + i * 134;
  T(6, top, group[0], "start", 17, "#4a5568", "700");
  L(6, top + 9, RIGHT, top + 9, "#ececec", 0.6);
  group[1].forEach(function(n, j){
    var yy = top + 34 + j * 30;
    var v = n / 1000;
    var end = xp(v);
    T(7, yy + 5, labels[j], "start", 14, "#56585b");
    Rc(Math.min(end,zero), yy - 8, Math.abs(end - zero), 16, n < 0 ? "#8a3030" : "#397955");
    if (i === 0 && j === 0) {
      pill(end + 60, yy, "−1,405", -1);
    } else {
      T(end + 8, yy + 5, "+" + fmt(v), "start", 15, "#4a5568", "700");
    }
  });
});
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Statistics Canada, Table 12-10-0182-01, December 8 vintage; HDQ calculations &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">August to October 2026 versus the same months in 2024, in current Canadian dollars. Finished vehicles are NAPCS 411. Engines and parts are NAPCS 413. All other markets excludes the U.S. and Mexico.</p>

<p>Germany and the Netherlands added C$17 million and C$15 million, respectively, in finished vehicles. China fell C$35 million. The pooled “Other countries” line rose C$232 million, leaving a net C$23 million decline across the individually reported destinations outside the United States and Mexico. The published grouping prevents country-by-country attribution of that pooled gain.</p>

<h2>The comparison looks stronger against 2025</h2>
<p>Worldwide domestic finished-vehicle exports rose C$210 million in the August–October window versus 2025. Mexico added C$220 million, and markets beyond the U.S. and Mexico added C$119 million. That last figure covered 92% of the C$129 million U.S. shortfall. The denominator was small because a C$158 million U.S. gain in August partly cushioned declines in September and October. October alone was down C$241 million.</p>

<p>Over the first ten months against 2025, U.S. shipments fell C$4.42 billion. Destinations beyond the U.S. and Mexico covered about 5% of that loss, or 8% over the same window against 2024. Add re-exports back in and the August–October global gain versus 2025 rises to C$419 million, roughly half attributable to re-exports.</p>

<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">HOW MUCH OF THE U.S. VEHICLE EXPORT LOSS WAS OFFSET?</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">92% vs. 5%</span>
<span style="font-size:13px;color:#8a3030;"></span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">2025 BASELINE · DIFFERENT WINDOWS</span>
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
var margin = {left:117, right:24, top:18, bottom:46};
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
var rows = [["2024",[8.388720996022958,14.855591981435847]],["2025",[4.8700580369844815,92.2112614984359]]];
function xp(v){ return margin.left + v / 100 * PW; }
svg.setAttribute("role","img");
svg.appendChild(el("title",{},"The share of the U.S. finished-vehicle export loss offset beyond the U.S. and Mexico, by window and baseline"));
[0,25,50,75,100].forEach(function(v){
  var xx = xp(v);
  L(xx, 65, xx, FLOOR, "#d0d0d0", 0.6);
  T(xx, FLOOR + 22, v + "%", "middle", 15, "#56585b");
});
Ci(182, 36, 6, "#4a5568");
T(193, 41, "January to October", "start", 15, "#4a5568");
Ci(393, 36, 6, "#1a3560");
T(404, 41, "August to October", "start", 15, "#4a5568");
rows.forEach(function(row,i){
  var yy = 118 + i * 91;
  var a = row[1][0];
  var b = row[1][1];
  var ax = xp(a);
  var bx = xp(b);
  T(7, yy + 5, "Versus " + row[0], "start", 17, "#4a5568", "700");
  L(ax, yy, bx, yy, "#8b99af", 1.8);
  Ci(ax, yy, 6, "#4a5568");
  Ci(bx, yy, 7, "#1a3560");
  T(ax, yy + 26, Math.round(a) + "%", "middle", 17, "#4a5568", "700");
  if (i === 0) {
    T(bx, yy - 15, Math.round(b) + "%", "middle", 17, "#1a3560", "700");
  } else {
    pill(bx + 22, yy, Math.round(b) + "%", -23);
  }
});
L(margin.left, FLOOR, RIGHT, FLOOR, "#d0d0d0", 1);
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Statistics Canada, Table 12-10-0182-01, December 8 vintage; HDQ calculations &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Net gains outside the U.S. and Mexico divided by the U.S. shortfall for Canadian-made passenger cars and light trucks. Each 2026 window is compared with the same months in the baseline year.</p>

<p>The <a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261208/dq261208a-eng.pdf#page=12">broader October trade release</a> recorded a 2.7% monthly increase and a 2.2% year-over-year decline for exports of motor vehicles and parts, using seasonally adjusted balance-of-payments data. Here HDQ summed unadjusted domestic exports in current Canadian dollars from <a href="https://www150.statcan.gc.ca/t1/tbl1/en/tv.action?pid=1210018201">Statistics Canada’s December 8 customs table</a>, using NAPCS 411 and 413. U.S. shares divide shipments to that market by worldwide domestic exports in the same category and period. The data record the last destination known at export. Shipment values alone leave open the roles of prices, volumes and exchange rates, as well as the ultimate customer and individual company revenue.</p>',
  '<p>When reviewing an auto-sector holding, compare the company’s exposure by product, customer and production location. For a supplier, check its largest customers’ North American production schedules and the vehicles it supplies. For a vehicle producer, look for repeat gains in identifiable destinations alongside shipment volumes. Use the customs figures as a sector benchmark and company disclosures to measure portfolio exposure.</p>',
  '',
  '[{"value": "−C$1.41B", "label": "U.S. passenger car and light truck exports, Aug.–Oct. 2026 vs. 2024"}, {"value": "15%", "label": "U.S. vehicle-export shortfall offset by destinations outside the U.S. and Mexico"}, {"value": "+C$786M", "label": "U.S. engines and parts exports, same period"}, {"value": "91.5%", "label": "U.S. share of worldwide Canadian-made engines and parts exports in Aug.–Oct. 2026"}]',
  'thread-180.jpg',
  'An illustrative port scene shows a finished vehicle and a separately crated transmission housing, two categories with sharply different U.S. export results.',
  5,
  '2026-12-08T16:30:00',
  'theme:canadian-auto-exports,theme:trade-diversification,country:canada,country:us,country:mexico',
  0,
  'Research cutoff December 8, 2026, 2:15:22 p.m. ET. Statistics Canada, Table 12-10-0182-01, December 8, 2026 vintage, NAPCS 411 and 413, domestic exports and re-exports, all reported destinations (https://www150.statcan.gc.ca/t1/tbl1/en/tv.action?pid=1210018201). Statistics Canada, The Daily, Canadian international merchandise trade, October 2026, December 8, page 12, Table 2 (https://www150.statcan.gc.ca/n1/daily-quotidien/261208/dq261208a-eng.pdf). Finance Canada, Budget 2026, economic and fiscal overview, November 5, Chart 15 (https://budget.canada.ca/2026/report-rapport/overview-apercu-en.html). Global Affairs Canada, Quarterly economic and trade report, Fall 2026, November 16, before Figure 6 (https://international.canada.ca/en/global-affairs/corporate/reports/chief-economist/quarterly/fall-2026). Statistics Canada, CIMT concepts, country of last known destination and domestic exports (https://www150.statcan.gc.ca/n1/pub/71-607-x/2021004/concepts-eng.htm).'
);
