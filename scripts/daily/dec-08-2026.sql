INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/08/card-fraud-alert-verification',
  'behaviour',
  'article',
  'A Card Fraud Alert Arrives. Can You Verify the Block Without Replying?',
  'TD and Scotiabank both publish an independent phone route. Scotia’s 30-day app history documents a different class of alerts.',
  '<p>Both TD and Scotiabank tell customers they can call the number on the card to check suspicious activity. Scotiabank also documents a 30-day app history for ordinary account alerts. Its help centre treats those alerts separately from fraud alerts, leaving an open question about whether a fresh login can retrieve and clear a blocked purchase.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>At a checkout, a payment can be declined and a text can arrive almost at once. The timing makes the message look plausible. It still leaves the cardholder with two separate questions. Did the bank really place a block, and can the cardholder settle it through a channel they chose themselves?</p>
<p>HDQ compared the public workflows for personal cards at TD and Scotiabank. Both explain how the issuer reaches the customer. Scotiabank puts the card-back fallback in its alert guide. TD gives the same independent contact route on its separate suspicious-activity page. Both guides leave a gap in what they establish about an independently opened app. Neither documents a persistent inbox that reliably reproduces the specific blocked authorization and lets the customer clear it from a fresh login.</p>
<h2>A push notification answers a different question</h2>
<p>TD describes an SMS decision. When a customer recognizes the transaction and replies affirmatively to a genuine TD alert, TD says it immediately unblocks the card. If the customer does not respond, the bank says it attempts a call. A negative response keeps the card blocked and directs the customer to call for investigation. That is a useful description of what TD does when the alert is genuine. The steps described in the guide start with a message or call the institution sends, and the guide gives no equivalent fresh-login procedure for that same alert.</p>
<p>Scotiabank can start with an app push, text, email or phone. Its guide says the client may retry the transaction after confirming it, and that someone who leaves the alert unanswered can contact the bank using the number on the back of the card. There is an important difference between an app notification that arrives automatically and an alert history a customer can independently open later. The guide describes delivery by push. It does not say whether every such alert remains actionable from a fresh session after the notification is dismissed.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">WHAT WEALTHSIMPLE CLIENTS SAID THEY DID</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">60%</span>
<span style="font-size:13px;color:#8a3030;">Left a message unanswered</span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">SEPTEMBER 2026 CLIENT SURVEY</span>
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
var margin = {left:40, right:24, top:18, bottom:46};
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
var navy="#1A3560", ink="#4A5568", grey="#56585B", line="#D0D0D0";
var green="#397955", red="#8A3030", pale="#F0F6F0", risk="#FCF5F4";
svg.setAttribute("role","img");
svg.appendChild(el("title",{},"WHAT WEALTHSIMPLE CLIENTS SAID THEY DID"));
Rc(0,0,W,H,"#FFFFFF");

var rows=[["Left a bank message unanswered",60],["Avoided a new app, product or investment",46],["Froze or delayed a real transaction",12]];
var x=function(p){return 341+p*2.89;};
[0,25,50,75,100].forEach(function(p){
  L(x(p),40,x(p),258,line,.65,null,.8);
  T(x(p),282,p+"%","middle",15,grey);
});
rows.forEach(function(d,i){
  var y=78+i*73;
  T(18,y+6,d[0],"start",17,ink,i===0?"700":"400");
  L(x(0),y,x(d[1]),y,i===0?navy:ink,1.8);
  Ci(x(d[1]),y,5,i===0?navy:ink);
  if(i!==0) T(x(d[1])+12,y+5,d[1]+"%","start",16,ink,"700");
});
pill(x(rows[0][1]),78,rows[0][1]+"%",-19);
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Wealthsimple, November 16 survey release &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Self-reported behaviours among 1,038 surveyed Wealthsimple clients. The categories can overlap and are not confined to card alerts.</p>

<h2>An empty transaction list leaves the block unresolved</h2>
<p>Scotiabank documents a 30-day activity history under InfoAlerts. Its help centre describes a purchase InfoAlert as arriving after a card has been used and distinguishes it from a Scotia Fraud Alert that can stop an unusual transaction. Finding the history in the app therefore establishes where ordinary alerts can be reviewed. It leaves open whether the specific fraud hold appears there and can be cleared. A list of entries that made it into the account ledger answers a different question from whether the authorization system stopped a new attempt. Even if the app exposes other kinds of notifications or offers a card lock control, those features alone do not establish that the issuer''s fraud block can be cleared there.</p>
<p>The card-back route gives the client a way to ask specifically about the attempted authorization and the card''s status. The Canadian Anti-Fraud Centre separately advises people to confirm suspicious communications through a known official number. A client who remembers the merchant, approximate amount and timing can describe the transaction to the issuer they called, without using any contact details in the inbound message. The published workflows do not quantify call times or show how often the first agent can resolve a hold.</p>
<h2>Hesitation has a cost, but the survey cannot price it</h2>
<p>In Wealthsimple''s September survey of 1,038 of its clients, 60% reported leaving an institution''s message unanswered over scam concerns and 12% reported freezing or delaying a legitimate transaction. The answers describe the respondents'' experiences and cover more than card fraud alerts. They cannot establish how often either bank loses a response, how often an app check works or whether the same respondents fell into both groups.</p>
<p>For the client who was taught to ignore suspicious messages, a sound verification habit has to end with a decision. In this comparison, the most important question to settle in advance is where the issuer can confirm a blocked authorization if the client starts the contact and the app does not show it. TD and Scotia document ways to reach the customer promptly. The practical test is whether the customer knows which number to use and what to ask the issuer to confirm.</p>
<h2>Source documents</h2>
<ul>
<li><a href="https://newsroom.wealthsimple.com/the-market-mindset-scams-dont-care-how-old-you-are">Wealthsimple client survey, November 16, 2026</a></li>
<li><a href="https://www.td.com/ca/en/personal-banking/fraud-alerts">TD Fraud Alerts guide</a></li>
<li><a href="https://www.scotiabank.com/ca/en/personal/bank-your-way/digital-banking-guide/banking-basics/scotia-fraud-alerts.html">Scotia Fraud Alerts guide</a></li>
<li><a href="https://antifraudcentre-centreantifraude.ca/features-vedette/2026/07/impersonation-arnaqueurs-eng.htm">Canadian Anti-Fraud Centre, impersonation scams</a></li>
<li><a href="https://www.td.com/ca/en/about-td/privacy-and-security/fraud-protection/report-suspicious-activity">TD guidance on reporting suspicious activity</a></li>
<li><a href="https://help.scotiabank.com/en/article/how-do-i-get-notifications-about-my-accounts">Scotiabank, how to view the 30-day InfoAlert history</a></li>
<li><a href="https://help.scotiabank.com/article/how-are-scotia-fraud-alerts-different-from-scotia-infoalerts">Scotiabank, differences between Fraud Alerts and InfoAlerts</a></li>
</ul>',
  '<p>Put an independent callback route in the client’s fraud plan. After an unexplained decline, use the number printed on the card and ask whether the issuer blocked the attempted authorization, whether the card is still restricted and whether it is safe to retry.</p>',
  '',
  '[{"value": "60%", "label": "Surveyed clients who left an institution message unanswered"}, {"value": "12%", "label": "Surveyed clients who froze or delayed a legitimate transaction"}]',
  'behaviour-180.jpg',
  'A card pauses above a checkout terminal in an illustrative scene about verifying a blocked purchase.',
  3,
  '2026-12-08T06:31:33',
  'entity:td,entity:scotiabank,theme:fraud',
  1,
  'Wealthsimple client survey, November 16, 2026: https://newsroom.wealthsimple.com/the-market-mindset-scams-dont-care-how-old-you-are | TD Fraud Alerts guide: https://www.td.com/ca/en/personal-banking/fraud-alerts | Scotia Fraud Alerts guide: https://www.scotiabank.com/ca/en/personal/bank-your-way/digital-banking-guide/banking-basics/scotia-fraud-alerts.html | Canadian Anti-Fraud Centre, impersonation scams: https://antifraudcentre-centreantifraude.ca/features-vedette/2026/07/impersonation-arnaqueurs-eng.htm | TD guidance on reporting suspicious activity: https://www.td.com/ca/en/about-td/privacy-and-security/fraud-protection/report-suspicious-activity | Scotiabank, how to view the 30-day InfoAlert history: https://help.scotiabank.com/en/article/how-do-i-get-notifications-about-my-accounts | Scotiabank, differences between Fraud Alerts and InfoAlerts: https://help.scotiabank.com/article/how-are-scotia-fraud-alerts-different-from-scotia-infoalerts'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/08/t1135-foreign-property-two-thresholds',
  'tax',
  'article',
  'Two T1135 Thresholds Would Cut Different Work for Foreign-Asset Holders',
  'Above $200,000 would be the proposed filing trigger. Below $500,000 would be the new simplified ceiling. The paperwork savings also depend on who holds the assets.',
  '<p>A taxpayer whose specified foreign property peaked at C$180,000 would fall out of T1135 filing under Bill C-43. At C$350,000, a separate CRA change could substitute a short form for detailed reporting. The budget proposes both for years ending after 2026. Test the peak Canadian-dollar cost for each taxpayer.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>The federal government is proposing two different shortcuts for Canadians with specified foreign property. One would lift the point at which a T1135 information return must be filed. The other would allow more of the people who still file to use the shorter form. A taxpayer with C$180,000 in peak cost and one with C$350,000 could both see less paperwork, but the records they need would change in different ways.</p>
<p>The House sent Bill C-43 to committee after second reading on December 7. Clause 70 would require filing above C$200,000 in total cost, up from above C$100,000, for taxation years and fiscal periods ending after 2026. On the same day, CRA listed its separate initiative to move the simplified reporting ceiling to less than C$500,000. Budget 2026 describes the two measures together. The budget says both changes are intended for years ending after 2026. CRA''s December release restates the proposed ceiling without giving separate implementation instructions for the form. Neither development changes how an individual should classify a calendar-2026 example under the current rules.</p>
<h2>Two thresholds, three household outcomes</h2>
<p>HDQ applied the current tests and the announced thresholds to four hypothetical portfolios of specified foreign property. At C$180,000 of peak Canadian-dollar cost, current rules allow Part A, while the proposed statutory change would take the taxpayer out of T1135 filing. At C$225,000, Part A works on both sets of rules if the current structure is retained. At C$350,000, the taxpayer would move from Part B to Part A if the simplified measure takes effect in the assumed form. A C$520,000 portfolio still needs detailed reporting in both cases. For someone exactly at a boundary, the proposed filing trigger is strictly above C$200,000 and Budget 2026 describes simplified eligibility as strictly below C$500,000.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">WHAT COULD CHANGE ON THE T1135</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">$350,000</span>
<span style="font-size:13px;color:#8a3030;">Detailed to simplified</span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">PEAK COST IN CANADIAN DOLLARS</span>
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
var margin = {left:40, right:24, top:18, bottom:46};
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
var navy="#1A3560", ink="#4A5568", grey="#56585B", line="#D0D0D0";
var green="#397955", red="#8A3030", pale="#F0F6F0", risk="#FCF5F4";
svg.setAttribute("role","img");
svg.appendChild(el("title",{},"WHAT COULD CHANGE ON THE T1135"));
Rc(0,0,W,H,"#FFFFFF");

var rows=[[180,"Part A","No return"],[225,"Part A","Part A"],[350,"Part B","Part A"],[520,"Part B","Part B"]];
T(25,56,"PEAK COST","start",15,grey,"700");
T(283,56,"CURRENT","middle",15,grey,"700");
T(526,56,"IF BOTH CHANGES APPLY","middle",15,grey,"700");
rows.forEach(function(d,i){
  var y=94+i*45;
  if(i===2) Rc(14,y-19,650,38,pale);
  L(20,y+21,660,y+21,line,.65);
  T(25,y+5,"$"+d[0]+",000","start",20,ink,"700");
  T(283,y+5,d[1],"middle",18,ink,i===2?"700":"400");
  T(526,y+5,d[2],"middle",18,i===2?green:navy,i===2?"700":"400");
});
pill(650,184,"PART A",0);
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">CRA Form T1135, Bill C-43 clause 70, and Finance Canada Budget 2026 &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Scenarios use maximum combined cost during the year. Proposed results assume both announced thresholds apply and current Part A structure is retained.</p>

<p>These cases use the highest <em>combined</em> cost actually held at one point during the tax year. Add positions whose holding periods overlap. Adding each account''s individual maximum can overstate the taxpayer''s peak if holdings moved or were sold and replaced at different times. Taking one year-end snapshot can understate it if earlier sales brought the balance below the threshold. A portfolio that reached C$350,000 before finishing December at C$190,000 is still a C$350,000 case for this test. A December 31 market-value statement answers neither issue. The legal test applies to each specified Canadian entity. For example, two spouses who individually own C$180,000 of specified foreign property each use C$180,000, while one taxpayer who owns both sets at the same time uses C$360,000. Under the proposed thresholds and the present form structure, that is the difference between no return for either taxpayer and one simplified return.</p>
<h2>The savings depend on custody</h2>
<p>Take two clients with the same U.S. shares in taxable accounts. For qualifying property at a Canadian registered securities dealer or Canadian trust company, current Part B permits country-level aggregation by dealer or trust company in category 7. The preparer can use the dealer''s reporting to the extent it covers the required fields. With the same shares at an offshore broker or held directly, that Canadian dealer option is unavailable. Detailed reporting generally requires the appropriate property-level fields. A U.S. company''s shares held through a U.K. broker still use the United States as the country code for those shares under CRA''s example.</p>
<p>If CRA retains present Part A mechanics, the offshore or direct holder moving up from Part B may lose more form-entry work than the domestic dealer client. Part A currently asks for property types, up to three countries chosen by the highest month-end cost amounts, and totals for income and gains or losses from disposition. Moving to Part A could reduce what gets transcribed, while leaving a need for dated cost records, country allocation and income and disposition data. The eventual form is the place to verify exactly which fields will carry over.</p>
<p>A taxpayer who falls out of filing under the higher proposed statutory trigger would still need enough records to substantiate why it fell below it. Canadian income-tax reporting of foreign income and dispositions continues separately. The immediate distinction during 2026 record collection is therefore between a ledger that supports the tax return and the extra fields needed to prepare the information return. The first revised CRA form and its applicability instructions will determine how much of the second job goes away.</p>
<h2>Source documents</h2>
<ul>
<li><a href="https://www.canada.ca/en/revenue-agency/news/2026/12/cra-announces-one-agency-perspective-to-improve-service-including-a-suite-of-initiatives-to-make-life-easier-for-small-businesses.html">CRA announcement, December 7, 2026</a></li>
<li><a href="https://www.parl.ca/DocumentViewer/en/45-1/bill/C-43/first-reading">Bill C-43, first reading, clause 70</a></li>
<li><a href="https://www.canada.ca/en/revenue-agency/services/tax/international-non-residents/information-been-moved/foreign-reporting/questions-answers-about-form-t1135.html">CRA questions and answers about Form T1135</a></li>
<li><a href="https://www.parl.ca/legisinfo/en/bill/45-1/c-43">Parliament of Canada, Bill C-43 legislative history</a></li>
<li><a href="https://budget.canada.ca/2026/report-rapport/tm-mf-en.html">Budget 2026, foreign reporting</a></li>
<li><a href="https://www.canada.ca/en/revenue-agency/services/forms-publications/forms/t1135.html">CRA Form T1135, Parts A and B</a></li>
<li><a href="https://www.parl.ca/Content/Bills/451/Government/C-43/C-43_1/C-43_1.PDF">Bill C-43 as introduced, official bilingual PDF</a></li>
</ul>',
  '<p>Reconstruct peak Canadian-dollar cost by taxpayer, with dates and overlapping holdings. Flag clients near either threshold and ask the tax preparer what the dealer can report and what records a direct or offshore holder will have to supply.</p>',
  '',
  '[{"value": ">$200,000", "label": "Proposed statutory filing trigger"}, {"value": "<$500,000", "label": "Proposed simplified-method limit"}, {"value": "2026", "label": "Calendar-year filers use existing rules"}]',
  'tax-180.jpg',
  'Three sets of filing sleeves illustrate how foreign-property records can sit with different custodians.',
  4,
  '2026-12-08T06:33:33',
  'entity:cra,theme:t1135,theme:foreign-property',
  1,
  'CRA announcement, December 7, 2026: https://www.canada.ca/en/revenue-agency/news/2026/12/cra-announces-one-agency-perspective-to-improve-service-including-a-suite-of-initiatives-to-make-life-easier-for-small-businesses.html | Bill C-43, first reading, clause 70: https://www.parl.ca/DocumentViewer/en/45-1/bill/C-43/first-reading | CRA questions and answers about Form T1135: https://www.canada.ca/en/revenue-agency/services/tax/international-non-residents/information-been-moved/foreign-reporting/questions-answers-about-form-t1135.html | Parliament of Canada, Bill C-43 legislative history: https://www.parl.ca/legisinfo/en/bill/45-1/c-43 | Budget 2026, foreign reporting: https://budget.canada.ca/2026/report-rapport/tm-mf-en.html | CRA Form T1135, Parts A and B: https://www.canada.ca/en/revenue-agency/services/forms-publications/forms/t1135.html | Bill C-43 as introduced, official bilingual PDF: https://www.parl.ca/Content/Bills/451/Government/C-43/C-43_1/C-43_1.PDF'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/08/november-employment-hours-finance-construction',
  'economy',
  'article',
  'Finance Led November Jobs Gains. Construction Added More Than Twice the Hours.',
  'Actual hours per employed person rose in construction and fell in finance. Wholesale and retail trade supplied the largest increase in hours among individual industries.',
  '<p>Construction added about 918,000 actual hours in the November survey week, more than twice finance’s 436,000 despite a smaller employment gain. Holding October hours per employed person constant would have put the two gains much closer together. Trade and transportation together added more hours than the national net increase.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Finance and construction led Canada''s employment gains in November. Workers in the construction group also put in more hours relative to the number employed, while the finance group moved the other way. And wholesale and retail trade, which did not lead the headcount gains, added the most actual hours among the individual industries in Statistics Canada''s release.</p>
<p>The December 4 Labour Force Survey put the net gain at 23,900 employed people and the increase in actual hours at 0.3%. Desjardins pointed to a private-sector rebound, including finance and construction. Joining the two release-day tables shows which industries supplied the extra labour input and how much the hours picture depended on offsets elsewhere.</p>
<h2>Construction gained hours faster than workers</h2>
<p>Construction added 17,200 employed people and roughly 918,000 hours in the survey reference week on a seasonally adjusted basis. In finance, insurance, real estate, rental and leasing, employment rose by 23,700 while hours grew by roughly 436,000. Construction supplied more than twice the additional hours on a smaller employment gain. Relative to their October levels, construction hours rose 1.5% and employment 1.0%. Finance hours grew 0.9% while employment rose 1.6%.</p>
<p>Dividing aggregate actual hours by aggregate employment gives a descriptive weekly ratio. It increased from 36.52 to 36.69 in construction, a rise of 0.47%, and fell from 33.96 to 33.71 in the finance group, a drop of 0.73%. Utilities, where employment climbed from a much smaller base, also saw the ratio fall. Across all industries the corresponding ratio moved from 32.30 to 32.35. The aggregate ratio is sensitive to shifts in hours and in who is counted as employed. HDQ held each industry’s October ratio constant and applied it to the November headcount. That implies about 628,000 extra hours in construction and 805,000 in finance from the higher headcount alone. The difference between that benchmark and actual hours was about +289,000 for construction and −369,000 for finance. This is an arithmetic decomposition using published estimates, with no inference about what caused individual schedules to change.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">CONSTRUCTION ADDED HOURS PER WORKER</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">−0.73%</span>
<span style="font-size:13px;color:#8a3030;">Finance group, month over month</span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">CANADA | SEASONALLY ADJUSTED</span>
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
var margin = {left:40, right:24, top:18, bottom:46};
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
var navy="#1A3560", ink="#4A5568", grey="#56585B", line="#D0D0D0";
var green="#397955", red="#8A3030", pale="#F0F6F0", risk="#FCF5F4";
svg.setAttribute("role","img");
svg.appendChild(el("title",{},"CONSTRUCTION ADDED HOURS PER WORKER"));
Rc(0,0,W,H,"#FFFFFF");

var rows=[["Construction",0.47],["Finance group",-0.73],["Utilities",-1.11],["All industries",0.14]];
var x=function(v){return 423+v*157;};
[-1.5,-1,-.5,0,.5,1,1.5].forEach(function(v){
  L(x(v),38,x(v),264,v===0?ink:line,v===0?1.45:.65,null,.85);
  T(x(v),287,(v>0?"+":"")+v+"%","middle",14,grey);
});
rows.forEach(function(d,i){
  var y=65+i*54, end=x(d[1]), base=x(0), color=d[1]>0?green:red;
  T(12,y+6,d[0],"start",18,ink,i<2?"700":"400");
  Rc(Math.min(base,end),y-9,Math.abs(end-base),18,color,.91);
  if(i!==1) T(end+(d[1]>0?9:-9),y+5,(d[1]>0?"+":"")+d[1].toFixed(2)+"%",d[1]>0?"start":"end",15,color,"700");
});
pill(x(rows[1][1])+72,119,"−0.73%",-20);
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Statistics Canada 14-10-0355-02 and 14-10-0289-02. HDQ calculations. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">November versus October 2026. The ratio uses actual main-job hours and employed persons as published; it does not track hours for individual workers.</p>

<h2>Trade and transport mattered more than the jobs ranking suggests</h2>
<p>Wholesale and retail trade accounted for about 1.073 million additional hours and transportation and warehousing for about 741,000. Together that is 1.814 million hours, against a 1.742 million national net increase. The comparison can exceed 100% because an increase in one industry can be offset by a decrease elsewhere. Manufacturing lost about 1.075 million hours and education lost 876,000. Broadly, services contributed about 1.874 million hours, while the goods-producing aggregate fell by about 132,000 despite construction''s gain.</p>
<p>A single month can exaggerate the distinction. Compared with November 2025, construction hours were up 1.8% while employment was up 3.6%, reversing the ordering seen month to month. Finance-group hours were down 0.3% and employment was roughly flat. The longer comparison does not support describing either November ratio as a durable shift.</p>
<h2>What the November reading can support</h2>
<p>Weekly hours refer to November 8 to 14, are measured at the main job and include paid and unpaid hours. Overtime, vacations, illness and weather can change the numerator. The employment table gives month-to-month standard errors of 11,100 for the finance group and 13,100 for construction. The hours table puts the standard error of the monthly change at about 615,000 hours for finance, 727,000 for construction and 2.156 million nationally. These are large relative to the reported moves and limit what can be inferred from the ranking. Those uncertainty figures cannot be applied directly to the ratio without information on how the two survey estimates move together. The ratios should be read as comparisons of published point estimates, not measured changes for the same workers.</p>
<p>Ahead of the December 9 Bank of Canada decision, the release shows a modest national rise in labour input alongside concentrated changes across industries. Construction''s stronger hours are visible in both headcount and work time. For a read on the broader November economy, trade and transportation deserve the same attention as the industries that led the employment headline.</p>
<h2>Source documents</h2>
<ul>
<li><a href="https://www150.statcan.gc.ca/t1/tbl1/en/tv.action?pid=1410035502&amp;request_locale=en">Statistics Canada, employment by industry, Table 14-10-0355-02</a></li>
<li><a href="https://www150.statcan.gc.ca/t1/tbl1/en/tv.action?pid=1410028902&amp;request_locale=en">Statistics Canada, hours worked by industry, Table 14-10-0289-02</a></li>
<li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261204/dq261204a-eng.htm">Statistics Canada, Labour Force Survey, December 4, 2026</a></li>
<li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261204/t002a-eng.htm">Statistics Canada, release Table 2</a></li>
<li><a href="https://www.desjardins.com/en/savings-investment/economic-studies/canada-employment-december-4-2026.html">Desjardins, December 4 labour force analysis</a></li>
<li><a href="https://www.bankofcanada.ca/2025/08/bank-canada-publishes-2026-schedule-policy-interest-rate-announcements-other-major-publications/">Bank of Canada, 2026 policy rate announcement dates</a></li>
</ul>',
  '<p>Compare hours and employment together when briefing clients on the next rate decision. Check whether the construction and finance divergence persists in subsequent surveys before drawing a conclusion about underlying demand.</p>',
  '',
  '[{"value": "+0.47%", "label": "Construction hours per employed person"}, {"value": "−0.73%", "label": "Finance-group hours per employed person"}, {"value": "+1.073M", "label": "Wholesale and retail trade hours"}]',
  'economy-180.jpg',
  'Workers on an interior staircase illustrate the construction industry''s contribution to actual hours worked.',
  4,
  '2026-12-08T06:35:33',
  'entity:statistics-canada,theme:labour-force,theme:construction',
  1,
  'Statistics Canada, employment by industry, Table 14-10-0355-02: https://www150.statcan.gc.ca/t1/tbl1/en/tv.action?pid=1410035502&request_locale=en | Statistics Canada, hours worked by industry, Table 14-10-0289-02: https://www150.statcan.gc.ca/t1/tbl1/en/tv.action?pid=1410028902&request_locale=en | Statistics Canada, Labour Force Survey, December 4, 2026: https://www150.statcan.gc.ca/n1/daily-quotidien/261204/dq261204a-eng.htm | Statistics Canada, release Table 2: https://www150.statcan.gc.ca/n1/daily-quotidien/261204/t002a-eng.htm | Desjardins, December 4 labour force analysis: https://www.desjardins.com/en/savings-investment/economic-studies/canada-employment-december-4-2026.html | Bank of Canada, 2026 policy rate announcement dates: https://www.bankofcanada.ca/2025/08/bank-canada-publishes-2026-schedule-policy-interest-rate-announcements-other-major-publications/'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/08/india-yellow-peas-import-window-customs-duty',
  'geo',
  'article',
  'India’s Yellow-Pea Shipping Window Leaves Two Customs Charges in Place',
  'A shipment can meet India''s March 31, 2027 export window and still owe two separate customs charges. The distinction shows what a trade agreement could change.',
  '<p>India&#x27;s yellow-pea rules let a registered cargo qualify under a shipped-on-board deadline of March 31, 2027. A separate customs instrument specifies a 10% standard rate and 20% agriculture cess for qualifying bills of lading. A longer window and cheaper access would change different parts of a Canadian export contract.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>A Canadian yellow-pea exporter can have a registered shipment eligible to enter India and face two import charges on that same shipment. India''s trade-policy notice sets a March 31, 2027 shipped-on-board deadline. A separate customs notice sets a 10% standard rate and a 20% Agriculture Infrastructure and Development Cess for qualifying bills of lading issued from November 1, 2025. The notices address separate decisions about the same tariff line.</p>
<p>Global Affairs Canada says Canada and India have completed seven negotiating rounds toward a Comprehensive Economic Partnership Agreement. Its December 6 readout says the talks advanced, with no yellow-pea concession published in that readout. The two Indian notices make it possible to ask what a concession would actually buy an exporter.</p>
<h2>What can be priced before a deal</h2>
<p>India''s Directorate General of Foreign Trade places yellow peas, tariff item 07131010, in the Free import-policy category for shipments meeting the registration and bill-of-lading requirements in Notification 70/2025-26. Its extension waives a minimum import price and port restriction under that policy. The relevant date is the shipped-on-board bill of lading, rather than when the buyer contacts the Canadian shipper or when the cargo arrives. For a forward contract close to the limit, the shipment date is therefore a term with its own commercial value.</p>
<p>The Finance Ministry''s Notification 46/2025-Customs sets out the separate standard rate and cess. Reuters reported in October that India was considering changes and cited the 30% yellow-pea rate. The published import-policy extension alone is no basis to deduct that charge from a winter price. The comparison below isolates the two tariff components in the instrument. It excludes any other levy, tax, freight or compliance cost and does not compute an all-in landed quote.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">INDIA’S TWO YELLOW-PEA IMPORT RULES</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">10% + 20%</span>
<span style="font-size:13px;color:#8a3030;">Two customs components</span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">TARIFF ITEM 07131010</span>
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
var margin = {left:40, right:24, top:18, bottom:46};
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
var navy="#1A3560", ink="#4A5568", grey="#56585B", line="#D0D0D0";
var green="#397955", red="#8A3030", pale="#F0F6F0", risk="#FCF5F4";
svg.setAttribute("role","img");
svg.appendChild(el("title",{},"INDIA\u2019S TWO YELLOW-PEA IMPORT RULES"));
Rc(0,0,W,H,"#FFFFFF");

var rates=[10,20];
T(39,44,"SHIPMENT ELIGIBILITY","start",17,navy,"700");
L(45,82,627,82,navy,1.8);
Ci(606,82,5,navy);
T(43,114,"Register the shipment under the import monitoring system","start",16,ink);
T(628,67,"MAR 31, 2027","end",17,navy,"700");
T(628,141,"Shipped-on-board bill of lading cutoff","end",15,grey);
L(40,159,635,159,line,.7);
T(39,194,"TWO CHARGES IN THE CUSTOMS NOTICE","start",17,navy,"700");
var x=42, unit=16;
Rc(x,213,rates[0]*unit,22,navy);
Rc(x+rates[0]*unit,213,rates[1]*unit,22,ink);
T(x+rates[0]*unit/2,260,"10% standard","middle",16,ink,"700");
T(x+(rates[0]+rates[1]/2)*unit,260,"20% agriculture cess","middle",16,ink,"700");
pill(x+(rates[0]+rates[1])*unit+64,224,"30% SUM",0);
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">India DGFT Notification 70/2025-26 and Finance Ministry Notification 46/2025-Customs &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">The customs rates apply to qualifying bills of lading from November 1, 2025. The sum describes the two notified components and excludes any other charges.</p>

<h2>Three changes with different financial effects</h2>
<p>An extension of the shipping window would keep orders eligible beyond the current date on the stated terms. Its main value lies in the additional ship dates. A rate reduction during the existing window changes the cost of shipments already eligible today. A durable commitment covering the rate and access terms would change how far ahead an exporter can price contracts with less risk that the rules change before shipment. A published concession would have to specify which charge it addresses, whether a separate cess remains and how eligibility is proved. A cut in the standard rate from 10% to zero would leave the separately notified 20% cess in the published schedule if its terms were unchanged. Conversely, extending only the shipping window would leave both published rates in place. The two scenarios have different consequences for contracts that are already eligible.</p>
<p>Canadian sales data show the importance of preserving more than one outlet, but they cannot quantify how quickly a yellow-pea cargo could be switched. Agriculture and Agri-Food Canada''s November outlook ranks China and India as the leading markets for Canadian dry peas over August and September. The report combines pea types for that destination comparison. It separately reports an approximately C$200-per-tonne crop-year-to-date premium for green over yellow dry peas, versus C$86 in the prior crop year. Aggregate destination rankings therefore cannot tell a market participant the price at which a specifically yellow cargo could be redirected.</p>
<p>The next document worth testing is a dated Indian tariff or trade-policy instrument, or actual treaty text where available. A fresh negotiating statement can advance the diplomatic timetable. A shipment becomes cheaper or easier to schedule only if its applicable charge, deadline or qualification changes on terms an exporter and importer can apply to the bill of lading.</p>
<h2>Source documents</h2>
<ul>
<li><a href="https://www.canada.ca/en/global-affairs/news/2026/12/minister-sidhu-strengthens-canada-india-economic-ties-during-visit-to-mumbai-and-new-delhi.html">Global Affairs Canada, December 6 trade visit readout</a></li>
<li><a href="https://egazette.gov.in/WriteReadData/2026/271571.pdf#page=2">India DGFT Notification 70/2025-26</a></li>
<li><a href="https://egazette.gov.in/WriteReadData/2025/267254.pdf#page=2">India Finance Ministry Notification 46/2025-Customs</a></li>
<li><a href="https://agriculture.canada.ca/en/sector/crops/reports-statistics/canada-outlook-principal-field-crops-2026-11-19">Agriculture and Agri-Food Canada, November 19 crop outlook</a></li>
<li><a href="https://www.reuters.com/world/americas/india-considers-cutting-import-duties-pulses-cool-prices-sources-say-2026-10-01/">Reuters, October 1 pulse-duty reporting</a></li>
<li><a href="https://www.caalley.com/cus25/cst-46-2025.pdf#page=1">Finance Ministry Notification 46/2025-Customs, alternate copy</a></li>
</ul>',
  '<p>Ask which party bears the standard duty, the cess and a missed shipping deadline when discussing a pulse exporter’s margins. Monitor the published Indian instruments for the specific term that would change those exposures.</p>',
  '',
  '[{"value": "Mar. 31, 2027", "label": "On-board bill of lading deadline"}, {"value": "10%", "label": "Standard customs rate in notice"}, {"value": "20%", "label": "Agriculture infrastructure and development cess"}]',
  'geo-180.jpg',
  'Dry peas spill from a sampling scoop in an illustrative scene about the crop covered by India''s import rules.',
  3,
  '2026-12-08T06:37:33',
  'entity:india,theme:trade-policy,theme:yellow-peas',
  1,
  'Global Affairs Canada, December 6 trade visit readout: https://www.canada.ca/en/global-affairs/news/2026/12/minister-sidhu-strengthens-canada-india-economic-ties-during-visit-to-mumbai-and-new-delhi.html | India DGFT Notification 70/2025-26: https://egazette.gov.in/WriteReadData/2026/271571.pdf#page=2 | India Finance Ministry Notification 46/2025-Customs: https://egazette.gov.in/WriteReadData/2025/267254.pdf#page=2 | Agriculture and Agri-Food Canada, November 19 crop outlook: https://agriculture.canada.ca/en/sector/crops/reports-statistics/canada-outlook-principal-field-crops-2026-11-19 | Reuters, October 1 pulse-duty reporting: https://www.reuters.com/world/americas/india-considers-cutting-import-duties-pulses-cool-prices-sources-say-2026-10-01/ | Finance Ministry Notification 46/2025-Customs, alternate copy: https://www.caalley.com/cus25/cst-46-2025.pdf#page=1'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/08/ovintiv-albright-outage-vendor-liability',
  'market',
  'article',
  'Ovintiv Is Buying Albright After Its Restart. What Does the Contract Cover?',
  'The US$1.2 billion CSV agreement restricts vendor liability for Albright performance matters. Ovintiv’s expected cash-flow uplift gives no plant-level breakdown.',
  '<p>Ovintiv announced the CSV Midstream deal eight days after Albright restarted. The contract limits seller liability for plant performance and separately gives the buyer the benefit of qualifying business-interruption insurance proceeds if the deal closes. The filings disclose neither a recovery amount nor actual post-restart throughput.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Ovintiv announced its US$1.2 billion purchase of CSV Midstream eight days after its Albright gas plant returned to service. The company expects roughly US$170 million of annual non-GAAP operating cash-flow uplift across the acquired system. The sale agreement separately limits seller liability for Albright''s performance, including the outage that ended November 29. That combination makes two questions important to the deal case. How quickly does the plant recover throughput, and what protection can the buyer use if it falls short?</p>
<p>The agreement dates the outage from around July 21. On December 7 Ovintiv said Albright was back in service and gradually increasing throughput. The announcement gives no post-restart plant throughput series. An operating facility, full processing volume and a disclosed buyer remedy are three distinct milestones. The release verifies the first and describes progress toward the second. The signed agreement defines the reach of the third.</p>
<h2>The clause covers more than the past shutdown</h2>
<p>Section 11.3 broadly limits vendor liability under the agreement for an Albright performance matter. The definition in Section 1.1 includes the existing outage and extends to historical, current or future matters involving performance, condition, repairs or throughput. A qualified exception concerns inaccurate or breached Article 4 representations as they relate to operation, maintenance, repair, performance or condition on or after signing. A shortfall on its own does not demonstrate that such a statement was inaccurate or breached.</p>
<p>Section 11.3 expressly preserves Section 11.1. That section generally ends the sellers'' representations and warranties at closing and limits associated seller liability, with a fraud exception. It also preserves potential recovery through the representations and warranties insurer according to the policy terms. The public terms do not establish how much, if anything, the policy would pay for an Albright event. A separate provision, Section 7.3(b), allocates business-interruption or lost-revenue insurance proceeds received by the acquired entities for the buyer’s benefit if closing occurs. It expressly includes proceeds attributable to periods before signing. That allocation gives the buyer a potential source of cash distinct from a claim against the sellers. The filed contract states neither an Albright payout nor an amount to put into the cash-flow model. The agreement also lists separate Albright disclosures qualifying the vendor representations. It does not publish the complete detail needed here to put an insured amount against a future interruption.</p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">WHAT OVINTIV PUT IN ITS CSV CASH-FLOW ESTIMATE</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">US$170M</span>
<span style="font-size:13px;color:#8a3030;">Company estimate</span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">ANNUAL NON-GAAP UPLIFT | US$ MILLIONS</span>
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
var margin = {left:40, right:24, top:18, bottom:46};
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
var navy="#1A3560", ink="#4A5568", grey="#56585B", line="#D0D0D0";
var green="#397955", red="#8A3030", pale="#F0F6F0", risk="#FCF5F4";
svg.setAttribute("role","img");
svg.appendChild(el("title",{},"WHAT OVINTIV PUT IN ITS CSV CASH-FLOW ESTIMATE"));
Rc(0,0,W,H,"#FFFFFF");

var parts=[["Capital fee savings",80],["Third-party fixed fees",40],["Synergies",50]];
var total=parts.reduce(function(s,d){return s+d[1];},0);
var x=function(v){return 205+v*2.43;};
var sum=0;
[0,40,80,120,160].forEach(function(v){
  L(x(v),32,x(v),270,line,.7,null,.85);
  T(x(v),288,String(v),"middle",14,grey);
});
parts.forEach(function(d,i){
  var y=58+i*54, prior=sum;
  sum+=d[1];
  T(12,y+5,d[0],"start",17,ink,"700");
  Rc(x(prior),y-10,x(sum)-x(prior),20,i===2?green:navy);
  T((x(prior)+x(sum))/2,y+5,String(d[1]),"middle",15,"#FFFFFF","700");
  L(x(sum),y+10,x(sum),y+44,ink,.7,"3 3",.75);
});
T(12,225,"Estimated total","start",17,ink,"700");
L(x(0),220,x(total),220,navy,1.8);
Ci(x(total),220,5,navy);
pill(x(total),220,"US$"+total+"M",-17);
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Ovintiv SEC 8-K Exhibit 99.1, December 7, 2026 &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">System-wide management estimate. The synergy group includes runtimes, system optimisation and overhead. It gives no separate Albright allocation.</p>

<h2>Only one part of the company bridge explicitly mentions runtimes</h2>
<p>The company assigns about US$80 million a year to capital fee savings, US$40 million to third-party fixed-rate fee revenue and US$50 million to a group of synergies that includes improved runtimes, system optimisation and lower overhead. The synergy group is about 29% of the stated uplift, but it is not a cap on plant exposure. Lower volumes could affect more than one category depending on routing, fee and service terms. Conversely, the full US$50 million cannot be assumed to disappear if one plant ramps slowly. It contains several system-level savings and the issuer does not isolate Albright''s share.</p>
<p>Ovintiv''s operating argument deserves weight. The company says ownership lets it coordinate downtime and improve redundancy across facilities. If volumes can be processed elsewhere at comparable cost or third-party revenues are well protected under contract, the consequences of an Albright delay could be limited. The press release does not give enough facility-level terms and volumes to assign either benefit to a specific shortfall. A stress test that deducted the entire US$170 million would obscure exactly what remains unknown.</p>
<p>The contract sets an adjustable base price of C$1.7 billion, corresponding to Ovintiv’s approximately US$1.2 billion announcement. Ovintiv anticipates closing in the first quarter of 2027, subject to Canadian competition approval and other conditions. It expects roughly 4% non-GAAP free-cash-flow-per-share accretion in 2027 and about US$4.5 billion in net debt at quarter end after this transaction and the Logan acquisition at then-current strip pricing. Those estimates make the timing of the expected gains material. Before crediting the whole bridge, the most informative operating disclosures would be actual monthly throughput, cost and evidence of spare processing capacity. Financial recourse is a separate question to test against the terms that apply if volumes disappoint.</p>
<h2>Source documents</h2>
<ul>
<li><a href="https://www.sec.gov/Archives/edgar/data/1792580/000095014226003215/eh260864030_ex0201.htm">Ovintiv purchase agreement, sections 1.1, 1.5, 2.2, 7.3, 11.1 and 11.3</a></li>
<li><a href="https://www.sec.gov/Archives/edgar/data/1792580/000095014226003215/eh260864030_ex9901.htm">Ovintiv acquisition announcement, December 7, 2026</a></li>
</ul>',
  '<p>Test the acquisition on throughput, spare capacity and fee terms before assigning credit for management’s cash-flow estimate. Track any confirmed insurance proceeds separately from recurring cash flow and seller remedies.</p>',
  '',
  '[{"value": "US$1.2B", "label": "Announced CSV acquisition price"}, {"value": "US$170M", "label": "Expected annual system-wide uplift"}, {"value": "Nov. 29", "label": "Albright returned to service"}]',
  'market-180.jpg',
  'A compressor housing illustrates the type of equipment at issue in gas-processing reliability.',
  4,
  '2026-12-08T06:39:33',
  'entity:ovintiv,theme:midstream,theme:acquisitions',
  1,
  'Ovintiv purchase agreement, sections 1.1, 1.5, 2.2, 7.3, 11.1 and 11.3: https://www.sec.gov/Archives/edgar/data/1792580/000095014226003215/eh260864030_ex0201.htm | Ovintiv acquisition announcement, December 7, 2026: https://www.sec.gov/Archives/edgar/data/1792580/000095014226003215/eh260864030_ex9901.htm'
);
