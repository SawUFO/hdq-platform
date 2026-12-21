-- hdq-cycle: 1
-- kind: article
-- cycle_id: 2026-12-21-7101
-- slot: 0700
-- date: 2026-12-21
-- language: en
-- articles: 3

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/21/c7101-a1-chip-export-bill-asml-service-deadlines',
  'geo',
  'article',
  'The U.S. chip bill gives equipment servicing a different clock',
  'Chip licensing would start at enactment. Rules covering work on installed machines follow a separate timetable, and ASML’s disclosures only show the worldwide scale of the business.',
  '<p>The U.S. Senate’s chip export bill would start licensing certain chip transfers on the day it becomes law. The first U.S. equipment servicing rules and certifications on allied controls are generally due within 150 days. That distinction matters for ASML. Service and upgrades made up 28.2% of its latest quarterly sales worldwide, while its published geographic breakdown covers system sales.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>The U.S. Senate passed S. 6088 on Sunday. In the Senate text, Section 2 starts a licensing requirement for certain chip exports, re-exports and transfers at enactment. That requirement applies to specified integrated circuits going to entities with defined links to countries of concern. The bill’s separate rules for maintaining the machines that make chips have their own deadlines.</p>
<p>Section 3 directs U.S. officials to identify critical manufacturing equipment and assess facilities in countries of concern within 90 days of enactment. By day 150, the Commerce Department would generally have to issue its first set of equipment rules, including a licensing requirement for servicing covered equipment at covered facilities. By that same deadline, U.S. officials would generally have to certify where allied suppliers’ countries stand on aligning their controls.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;background-color:#F9F9F9;border-bottom:1px solid #D0D0D0;padding:10px 14px;display:flex;align-items:baseline;gap:10px 16px;flex-wrap:wrap;"><span style="font-size:13px;font-weight:700;color:#4A5568;">The proposed export-control timetable</span><span style="font-size:20px;font-weight:700;color:#4A5568;">150 days</span><span style="font-size:13px;color:#1A3560;">Initial equipment rules deadline</span><span style="font-size:11px;color:#56585B;margin-left:auto;">Days after enactment</span></div>
<div style="padding:10px 10px 4px;"><script>
(function () {
  const _cs = document.currentScript;
  const svg = document.createElementNS("http://www.w3.org/2000/svg", "svg");
  svg.setAttribute("viewBox", "0 0 680 300");
  svg.setAttribute("width", "100%");
  svg.setAttribute("role", "img");
  svg.setAttribute("aria-label", "Chip licences start at enactment. Equipment and facility review is due by day 90. Initial equipment rules are due by day 150, with a waiver of up to 90 additional days if conditions are met.");
  svg.setAttribute("font-family", "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif");
  const ink = "#4A5568", muted = "#56585B", grid = "#D0D0D0";
  function el(tag, attrs, txt) {
    const node = document.createElementNS("http://www.w3.org/2000/svg", tag);
    for (const [key, value] of Object.entries(attrs)) node.setAttribute(key, value);
    if (txt !== undefined) node.textContent = txt;
    svg.appendChild(node);
  }
  function text(x, y, value, attrs = {}) {
    el("text", {x, y, fill: ink, "font-size": 20, ...attrs}, value);
  }
  function rule(x1, y1, x2, y2, stroke = grid, width = 1, dash = "none") {
    el("line", {x1, y1, x2, y2, stroke, "stroke-width": width, "stroke-dasharray": dash});
  }
  function pill(x, y, value) {
    const width = Math.max(44, value.length * 9 + 14);
    const left = Math.max(6, Math.min(674 - width, x - width / 2));
    el("rect", {x: left, y, width, height: 16, fill: "#E8A825", rx: 3});
    text(left + width / 2, y + 12, value, {"text-anchor":"middle","font-size":13,"font-weight":700,fill:"#111111"});
  }
  el("rect", {x: 0, y: 0, width: 680, height: 300, fill: "#FFFFFF"});
  const points = [[0, "Enactment", "Chip licensing begins"], [90, "Day 90", "Equipment review due"], [150, "Day 150", "Initial equipment rules"], [240, "Day 240", "With full rules waiver"]];
  const navy = "#1A3560";
  const scale = day => 35 + day * 2.54;
  rule(scale(0), 148, scale(150), 148, navy, 1.8);
  rule(scale(150), 148, scale(240), 148, ink, 1.6, "5 5");
  points.forEach(([day, heading, detail], index) => {
    const x = scale(day);
    const anchor = index === 0 ? "start" : index === 3 ? "end" : "middle";
    const above = index % 2 === 0;
    rule(x, 148, x, above ? 108 : 182, grid, 1.2);
    el("circle", {cx: x, cy: 148, r: 5, fill: index === 2 ? "#8A3030" : navy});
    text(x, above ? 66 : 216, heading, {"text-anchor":anchor,"font-weight":700});
    text(x, above ? 93 : 241, detail, {"text-anchor":anchor,"font-size":17,fill:muted});
  });
  pill(scale(150), 164, "150 days");
  text(35, 282, "Days after enactment", {"font-size":17,fill:muted});
  _cs.parentNode.appendChild(svg);
})();
</script></div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source: U.S. Congress, Senate-engrossed S. 6088, sections 2 and 3(a)–(c). | hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:4px;">Deadlines assume enactment in the Senate form. The waiver applies to issuing rules and is subject to conditions.</p>
<h2>Why the Dutch decision is only one part of the timetable</h2><p>The Netherlands already licenses exports of certain advanced manufacturing equipment. It widened its national controls in September 2024 and again in April 2025, when it brought specified measurement and inspection equipment into scope. The Senate bill asks a different question as well: whether servicing specific equipment at a covered facility requires a licence. The bill defines servicing broadly enough to include on-site or remote activities such as calibration, repair and software updates.</p><p>Where U.S. officials certify that an ally has stayed short of alignment and that further delay would harm national security, the text directs the U.S. to extend controls to specified foreign-produced or foreign-supplied equipment by the certification date. The bill also allows a joint, one-time national-security waiver of up to 90 days for the rules deadline, subject to conditions. Section 3(g) also allows limited relief if U.S. officials certify that an ally’s controls cover substantial aspects of the requirements. The relief for servicing in that provision is limited to equipment outside covered facilities. Both clocks start at enactment.</p>
<h2>What ASML’s China figure measures</h2><p>ASML reported €3.289 billion of Installed Base Management sales in the quarter ended Sept. 27. That was 28.2% of €11.662 billion in worldwide net sales. The company includes net service and field options, such as upgrades, in that line. The investor presentation shows China at 23% of third-quarter net system sales, up from 14% in the second quarter, measured by shipping destination. That swing tracks shipments. The service exposure depends on which tools are already installed at covered facilities and the value of the work performed there.</p><p>The quarterly disclosures reviewed give no sales breakdown for servicing the particular tools and facilities a final rule would cover. For an investor following ASML in a semiconductor or global equity fund, the next evidence that can sharpen that estimate is the scope of the U.S. rules or aligned allied controls, paired with any company disclosure on the affected facilities, tools or service work.</p>
<h2>Sources</h2><ul><li><a href="https://www.banking.senate.gov/newsroom/minority/warren-statement-on-passage-of-export-control-bills/" target="_blank" rel="noopener noreferrer">Senate Banking Committee, Dec. 20, summary of Senate-passed package</a></li><li><a href="https://www.govinfo.gov/content/pkg/BILLS-119s6088es/html/BILLS-119s6088es.htm" target="_blank" rel="noopener noreferrer">GovInfo, Dec. 20, engrossed S. 6088, sections 2 and 3(a)–(c), (f) and (g)</a></li><li><a href="https://www.investor.asml.com/news-releases/news-release-details/asml-reports-eu11.7-billion-total-net-sales-and-eu5.0-billion-net-income-q3-2026" target="_blank" rel="noopener noreferrer">ASML, Oct. 14, Q3 results and Installed Base Management definition</a></li><li><a href="https://www.investor.asml.com/static-files/44d4bee1-b2f9-41b7-b3f8-1bf28f993fe6#page=9" target="_blank" rel="noopener noreferrer">ASML Q3 investor presentation, p. 9, net system sales geography</a></li><li><a href="https://www.government.nl/latest/news/2024/09/06/the-netherlands-expands-export-control-measure-for-advanced-semiconductor-manufacturing-equipment" target="_blank" rel="noopener noreferrer">Dutch government, Sept. 6, 2024 export-control announcement</a></li><li><a href="https://www.government.nl/latest/news/2025/01/15/klever-export-controls-on-advanced-semiconductor-manufacturing-equipment-to-be-tightened" target="_blank" rel="noopener noreferrer">Dutch government, Jan. 15, 2025, April extension</a></li></ul>',
  '<p>Check ASML’s weight across semiconductor and global equity funds before treating each position as separate exposure. For the earnings discussion, track which tools and facilities a rule covers and whether ASML quantifies the associated service and upgrade revenue.</p>',
  '',
  '[{"value": "150 days", "label": "Initial U.S. equipment rules deadline after enactment, subject to waiver"}, {"value": "€3.289B", "label": "ASML Q3 worldwide service and field-option sales"}, {"value": "28.2%", "label": "Share of ASML Q3 worldwide net sales"}, {"value": "23%", "label": "China’s share of ASML Q3 net system sales"}]',
  'geo-2026122171011.jpg',
  'An open service panel on a chipmaking machine illustrates the work that keeps installed equipment running.',
  3,
  '2026-12-21T07:54:16',
  'ASML,semiconductors,export controls,Netherlands,equipment servicing',
  1,
  'Senate Banking Committee, Dec. 20, summary of Senate-passed package | https://www.banking.senate.gov/newsroom/minority/warren-statement-on-passage-of-export-control-bills/
GovInfo, Dec. 20, engrossed S. 6088, sections 2 and 3(a)–(c), (f) and (g) | https://www.govinfo.gov/content/pkg/BILLS-119s6088es/html/BILLS-119s6088es.htm
ASML, Oct. 14, Q3 results and Installed Base Management definition | https://www.investor.asml.com/news-releases/news-release-details/asml-reports-eu11.7-billion-total-net-sales-and-eu5.0-billion-net-income-q3-2026
ASML Q3 investor presentation, p. 9, net system sales geography | https://www.investor.asml.com/static-files/44d4bee1-b2f9-41b7-b3f8-1bf28f993fe6#page=9
Dutch government, Sept. 6, 2024 export-control announcement | https://www.government.nl/latest/news/2024/09/06/the-netherlands-expands-export-control-measure-for-advanced-semiconductor-manufacturing-equipment
Dutch government, Jan. 15, 2025, April extension | https://www.government.nl/latest/news/2025/01/15/klever-export-controls-on-advanced-semiconductor-manufacturing-equipment-to-be-tightened'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/21/c7101-a2-ukraine-canada-2027-budget-financing-share',
  'geo',
  'article',
  'Canada’s Ukraine pledge could help cover 6% of Kyiv’s 2027 external financing need',
  'Ottawa’s five-year contribution supports a larger package. How much Kyiv can draw in 2027, and when, remains unresolved.',
  '<p>President Volodymyr Zelenskyy says Canada’s decision could unlock about US$3.15 billion for Ukraine’s 2027 budget. If the full amount were available for that year and incremental to other planned funding, it would cover about 6% of Kyiv’s US$52.6-billion external financing requirement. Ottawa described a C$891.4-million contribution spread over five years and gave no tranche schedule in its announcement.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Ukraine’s finance ministry put the country’s need for international financial support in 2027 at US$52.6 billion when Parliament adopted the budget Dec. 10. On Sunday, Zelenskyy put the budget support that Canada’s decision could unlock at about US$3.15 billion, according to Reuters. Using the two U.S.-dollar figures gives a rough measure of scale without having to choose an exchange rate.</p>
<p>The resulting 6% is a conditional share of the full requirement. The Dec. 10 budget release already names Canada among expected sources, alongside the EU, the G7, the IMF and the World Bank. The ministry said talks with Canada were still underway at that point. The amount by which the announcement closes any remaining gap depends on whether the money is already in that financing plan and when Ukraine can draw it.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;background-color:#F9F9F9;border-bottom:1px solid #D0D0D0;padding:10px 14px;display:flex;align-items:baseline;gap:10px 16px;flex-wrap:wrap;"><span style="font-size:13px;font-weight:700;color:#4A5568;">How much of Kyiv’s 2027 requirement could the pledge cover?</span><span style="font-size:20px;font-weight:700;color:#4A5568;">6.0%</span><span style="font-size:13px;color:#1A3560;">Conditional share of 2027 requirement</span><span style="font-size:11px;color:#56585B;margin-left:auto;">U.S. dollars</span></div>
<div style="padding:10px 10px 4px;"><script>
(function () {
  const _cs = document.currentScript;
  const svg = document.createElementNS("http://www.w3.org/2000/svg", "svg");
  svg.setAttribute("viewBox", "0 0 680 300");
  svg.setAttribute("width", "100%");
  svg.setAttribute("role", "img");
  svg.setAttribute("aria-label", "Potential support of 3.15 billion U.S. dollars is about 6 percent of Ukraine’s 52.6 billion U.S. dollar international financial support requirement, if the support is fully available in 2027 and incremental.");
  svg.setAttribute("font-family", "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif");
  const ink = "#4A5568", muted = "#56585B", grid = "#D0D0D0";
  function el(tag, attrs, txt) {
    const node = document.createElementNS("http://www.w3.org/2000/svg", tag);
    for (const [key, value] of Object.entries(attrs)) node.setAttribute(key, value);
    if (txt !== undefined) node.textContent = txt;
    svg.appendChild(node);
  }
  function text(x, y, value, attrs = {}) {
    el("text", {x, y, fill: ink, "font-size": 20, ...attrs}, value);
  }
  function rule(x1, y1, x2, y2, stroke = grid, width = 1, dash = "none") {
    el("line", {x1, y1, x2, y2, stroke, "stroke-width": width, "stroke-dasharray": dash});
  }
  function pill(x, y, value) {
    const width = Math.max(44, value.length * 9 + 14);
    const left = Math.max(6, Math.min(674 - width, x - width / 2));
    el("rect", {x: left, y, width, height: 16, fill: "#E8A825", rx: 3});
    text(left + width / 2, y + 12, value, {"text-anchor":"middle","font-size":13,"font-weight":700,fill:"#111111"});
  }
  el("rect", {x: 0, y: 0, width: 680, height: 300, fill: "#FFFFFF"});
  const left = 46, width = 590, right = left + width;
  const split = left + width * (3.15 / 52.6);
  text(left, 62, "Full 2027 external support requirement", {"font-size":24,"font-weight":700});
  text(right, 100, "US$52.6B", {"text-anchor":"end","font-size":24,"font-weight":700});
  el("rect", {x:left, y:123, width, height:30, fill:"#1A3560", rx:2});
  el("rect", {x:left, y:123, width:split-left, height:30, fill:"#8B99AF", rx:2});
  rule(split, 116, split, 189, ink, 1);
  pill(split, 191, "6.0%");
  text(left, 245, "US$3.15B in potential support", {"font-size":23,"font-weight":700});
  text(left, 273, "If fully available in 2027 and additional to planned funding", {"font-size":19,fill:muted});
  _cs.parentNode.appendChild(svg);
})();
</script></div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source: Ukraine Ministry of Finance, Dec. 10 budget notice. Reuters, Dec. 20, citing President Zelenskyy. | hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:4px;">The rest of the bar is the balance of the full requirement. Its funding status varies by programme.</p>
<h2>A five-year commitment supports a one-year need</h2><p>Finance Canada’s Dec. 18 readout describes Ottawa devoting C$891.4 million over five years to unlock C$4.4 billion in total new support for Ukraine’s 2027 needs. The Canadian contribution and the support it helps unlock describe different parts of the same announcement. The readout gives the Canadian commitment’s total and duration, but omits the payment dates, an instrument-by-instrument breakdown and terms specifying who ultimately bears the financing risk.</p>
<h2>Keep the October loan on its own line</h2><p>On Oct. 30 Ottawa separately said it intended to participate in the EU’s €90-billion Ukraine Support Loan. The backgrounder linked that participation to Ukraine’s ability to procure Canadian defence equipment using EU funds. The EU’s regulation makes its loan available through the end of 2027, subject to conditions, and allows tranche disbursements through the end of 2028. Those dates govern the EU facility. The December readout supplies no terms that establish how the new announcement relates to Canada’s October participation.</p><p>The cash test is whether an agreement identifies an additional 2027 tranche, names who will fund it and states the conditions for release. Until those terms are public, 6% describes the package’s potential size against the 2027 budget requirement.</p>
<h2>Sources</h2><ul><li><a href="https://www.canada.ca/en/department-finance/news/2026/12/g7-finance-ministers-final-meeting-of-the-year-takes-aim-at-global-imbalances-economic-impacts-of-middle-east-conflict-and-reaffirms-unwavering-sup.html" target="_blank" rel="noopener noreferrer">Finance Canada, Dec. 18, G7 finance ministers readout</a></li><li><a href="https://www.mof.gov.ua/en/news/parlament_ukhvaliv_derzhavnii_biudzhet_ukraini_na_2027_rik-6067" target="_blank" rel="noopener noreferrer">Ukraine Ministry of Finance, Dec. 10, adopted 2027 budget</a></li><li><a href="https://www.pm.gc.ca/en/news/backgrounders/2026/10/30/canada-and-european-union-announce-new-alliance-future-create-greater" target="_blank" rel="noopener noreferrer">Prime Minister of Canada, Oct. 30, Canada–EU backgrounder, Sovereignty</a></li><li><a href="https://www.reuters.com/world/americas/ukraine-secures-315-billion-from-canada-2027-budget-zelenskiy-says-2026-12-20/" target="_blank" rel="noopener noreferrer">Reuters, Dec. 20, Zelenskyy’s estimate</a></li><li><a href="https://eur-lex.europa.eu/eli/reg/2026/467/oj/eng" target="_blank" rel="noopener noreferrer">Regulation (EU) 2026/467, Article 4, facility ceiling and timing</a></li></ul>',
  '<p>For portfolios with Ukrainian sovereign debt, compare confirmed disbursement dates and conditions with the fund manager’s financing assumptions. Track Ottawa’s five-year commitment and Kyiv’s access to 2027 financing as separate figures.</p>',
  '',
  '[{"value": "US$52.6B", "label": "Ukraine’s 2027 international support requirement"}, {"value": "US$3.15B", "label": "Support Zelenskyy said Canada’s decision could unlock"}, {"value": "About 6%", "label": "Share of requirement if fully available and incremental"}, {"value": "C$891.4M", "label": "Ottawa’s stated commitment over five years"}]',
  'geo-2026122171012.jpg',
  'An illustrative view of a Ukrainian rail platform at dawn evokes the public services supported by external financing.',
  3,
  '2026-12-21T07:52:16',
  'Ukraine,Canada,G7,sovereign financing,European Union',
  1,
  'Finance Canada, Dec. 18, G7 finance ministers readout | https://www.canada.ca/en/department-finance/news/2026/12/g7-finance-ministers-final-meeting-of-the-year-takes-aim-at-global-imbalances-economic-impacts-of-middle-east-conflict-and-reaffirms-unwavering-sup.html
Ukraine Ministry of Finance, Dec. 10, adopted 2027 budget | https://www.mof.gov.ua/en/news/parlament_ukhvaliv_derzhavnii_biudzhet_ukraini_na_2027_rik-6067
Prime Minister of Canada, Oct. 30, Canada–EU backgrounder, Sovereignty | https://www.pm.gc.ca/en/news/backgrounders/2026/10/30/canada-and-european-union-announce-new-alliance-future-create-greater
Reuters, Dec. 20, Zelenskyy’s estimate | https://www.reuters.com/world/americas/ukraine-secures-315-billion-from-canada-2027-budget-zelenskiy-says-2026-12-20/
Regulation (EU) 2026/467, Article 4, facility ceiling and timing | https://eur-lex.europa.eu/eli/reg/2026/467/oj/eng'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/21/c7101-a3-october-retail-volumes-core-decline',
  'economy',
  'article',
  'Volumes fell across all seven core retail groups in October',
  'Sales outside vehicles and fuel fell 0.9% at constant prices. Four groups accounted for about 84% of the decline.',
  '<p>Canadian retail sales fell in all seven core subsectors in October after adjusting for prices. Four groups accounted for about 84% of the $354-million drop at 2017 prices. Core volumes remained 3.4% above October 2025. November’s early estimate covers all retail in current dollars, leaving the direction of core volumes open.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Motor vehicle and parts dealers led Canada’s October retail decline, but weakness extended well beyond car lots. Statistics Canada’s Dec. 18 release puts sales excluding vehicles and fuel at $39.777 billion at 2017 prices, down from $40.131 billion in September. The seasonally adjusted 0.9% decline measures what retailers sold after accounting for price changes.</p>
<p>The makeup of that $354-million decline is more concentrated than the count of declining categories suggests. Food and beverage retailers contributed $81 million, the broader clothing and accessories group $76 million, general merchandise retailers $75 million and the furniture, home furnishings, electronics and appliance group $67 million. Together they account for $299 million, or about 84% of the drop. The seven top-level changes total $353 million because the table rounds the published figures.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;background-color:#F9F9F9;border-bottom:1px solid #D0D0D0;padding:10px 14px;display:flex;align-items:baseline;gap:10px 16px;flex-wrap:wrap;"><span style="font-size:13px;font-weight:700;color:#4A5568;">Where October’s core retail volumes fell</span><span style="font-size:20px;font-weight:700;color:#4A5568;">C$354M</span><span style="font-size:13px;color:#1A3560;">Total decline at constant prices</span><span style="font-size:11px;color:#56585B;margin-left:auto;">September to October, seasonally adjusted</span></div>
<div style="padding:10px 10px 4px;"><script>
(function () {
  const _cs = document.currentScript;
  const svg = document.createElementNS("http://www.w3.org/2000/svg", "svg");
  svg.setAttribute("viewBox", "0 0 680 340");
  svg.setAttribute("width", "100%");
  svg.setAttribute("role", "img");
  svg.setAttribute("aria-label", "All seven core groups fell. Food and beverage, clothing and accessories, general merchandise, and furniture and electronics together accounted for 299 million dollars, or 84 percent, of the 354 million dollar decline at 2017 prices.");
  svg.setAttribute("font-family", "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif");
  const ink = "#4A5568", muted = "#56585B", grid = "#D0D0D0";
  function el(tag, attrs, txt) {
    const node = document.createElementNS("http://www.w3.org/2000/svg", tag);
    for (const [key, value] of Object.entries(attrs)) node.setAttribute(key, value);
    if (txt !== undefined) node.textContent = txt;
    svg.appendChild(node);
  }
  function text(x, y, value, attrs = {}) {
    el("text", {x, y, fill: ink, "font-size": 20, ...attrs}, value);
  }
  function rule(x1, y1, x2, y2, stroke = grid, width = 1, dash = "none") {
    el("line", {x1, y1, x2, y2, stroke, "stroke-width": width, "stroke-dasharray": dash});
  }
  function pill(x, y, value) {
    const width = Math.max(44, value.length * 9 + 14);
    const left = Math.max(6, Math.min(674 - width, x - width / 2));
    el("rect", {x: left, y, width, height: 16, fill: "#E8A825", rx: 3});
    text(left + width / 2, y + 12, value, {"text-anchor":"middle","font-size":13,"font-weight":700,fill:"#111111"});
  }
  el("rect", {x: 0, y: 0, width: 680, height: 340, fill: "#FFFFFF"});
  const rows = [["Food and beverage", -81], ["Clothing and accessories", -76], ["General merchandise", -75], ["Furniture and electronics", -67], ["Sporting and misc.", -32], ["Building and garden", -15], ["Health and personal care", -7]];
  const zero = 607;
  const scale = value => zero + value * 3.28;
  for (const number of [-80, -60, -40, -20, 0]) {
    const x = scale(number);
    rule(x, 48, x, 290, number === 0 ? ink : grid, number === 0 ? 1.2 : 0.7);
    text(x, 318, number.toString().replace("-", "−"), {"text-anchor":"middle","font-size":17});
  }
  rows.forEach(([category, value], index) => {
    const y = 56 + index * 33;
    if (index === 4) rule(22, y - 6, 632, y - 6, grid, 0.8, "4 4");
    text(22, y + 15, category, {"font-size":20,"font-weight":index < 4 ? 700 : 400});
    el("rect", {x:scale(value), y, width:zero-scale(value), height:17, fill:"#8A3030", rx:2, opacity:index < 4 ? 1 : 0.54});
    text(zero + 10, y + 15, "−" + Math.abs(value), {"font-size":18});
  });
  pill(456, 20, "84%");
  text(490, 32, "from four groups", {"font-size":16,fill:muted});
  text(22, 333, "Change, C$ millions at 2017 prices", {"font-size":16,fill:muted});
  _cs.parentNode.appendChild(svg);
})();
</script></div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source: Statistics Canada, October 2026 retail trade, Dec. 18 release, Table 3. | hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:4px;">Groups abbreviated. Furniture and electronics includes appliances and home furnishings. Clothing and accessories includes footwear, jewellery, luggage and leather goods. Group changes sum to C$353 million due to rounding.</p>
<h2>The monthly drop had different starting points</h2><p>General merchandise was down 0.8% from September and still up 8.2% from a year earlier. Electronics and appliances, part of the furniture and home goods group, were down 2.9% for the month and 7.4% over the year. Supermarkets and other grocery retailers were down 0.6% monthly and 2.6% annually. So the same October reading included a setback from a higher base in general merchandise and a further deterioration in categories already below their year-earlier levels.</p><p>Statistics Canada’s release reports a 1.3% decline in its headline volume narrative. Its Table 3 gives a 1.4% decline for aggregate sales at 2017 constant prices and identifies the Laspeyres method in the table note. The comparisons here use Table 3 throughout, including the core total and all seven subsectors.</p>
<h2>What would put November back at September’s level?</h2><p>Core volumes would have to rise about 0.89% from October to regain September’s level in this vintage. Statistics Canada’s early November estimate instead shows a 0.2% decline for all retail in current dollars, based on responses from 54.2% of surveyed companies. Its average final response rate over the prior 12 months was 86.4%. Changes in prices or in car and fuel sales can move that early number independently of core volumes. Desjardins expects a rebound in total retail volumes, pointing to a 1.0% November decline in seasonally adjusted consumer goods prices. The core mix excludes vehicles and fuel, so the forecast leaves the narrower rebound open. The November retail release, due Jan. 22, will show whether core volumes regained September’s level.</p>
<h2>Sources</h2><ul><li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261218/dq261218a-eng.htm" target="_blank" rel="noopener noreferrer">Statistics Canada, Dec. 18, October retail trade and advance indicator</a></li><li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261218/dq261218a-eng.pdf#page=6" target="_blank" rel="noopener noreferrer">Statistics Canada, Dec. 18, Table 3, seasonally adjusted retail sales at 2017 prices</a></li><li><a href="https://economics.td.com/ca-retail-sales?linkId=122139666" target="_blank" rel="noopener noreferrer">TD Economics, Dec. 18, October retail sales commentary</a></li><li><a href="https://www.desjardins.com/en/savings-investment/economic-studies/canada-retail-sales-december-18-2026.html" target="_blank" rel="noopener noreferrer">Desjardins, Dec. 18, October retail sales and November volume outlook</a></li></ul>',
  '<p>For clients exposed to Canadian retail, compare a company’s unit volumes and product mix with the relevant subsector. In January, watch whether core volumes recover the 0.89% needed to regain September’s level and whether the weakest categories participate.</p>',
  '',
  '[{"value": "−0.9%", "label": "Core real retail, September to October"}, {"value": "84%", "label": "Share of the core drop from the four largest contributors"}, {"value": "+3.4%", "label": "Core real retail versus October 2025"}, {"value": "+0.89%", "label": "Core volume gain needed to regain September’s level"}]',
  'economy-2026122171013.jpg',
  'Low retail display tables with knitwear and housewares illustrate the different categories behind October’s sales decline.',
  3,
  '2026-12-21T07:50:16',
  'Statistics Canada,retail sales,consumer spending,retail volumes,Canadian economy',
  1,
  'Statistics Canada, Dec. 18, October retail trade and advance indicator | https://www150.statcan.gc.ca/n1/daily-quotidien/261218/dq261218a-eng.htm
Statistics Canada, Dec. 18, Table 3, seasonally adjusted retail sales at 2017 prices | https://www150.statcan.gc.ca/n1/daily-quotidien/261218/dq261218a-eng.pdf#page=6
TD Economics, Dec. 18, October retail sales commentary | https://economics.td.com/ca-retail-sales?linkId=122139666
Desjardins, Dec. 18, October retail sales and November volume outlook | https://www.desjardins.com/en/savings-investment/economic-studies/canada-retail-sales-december-18-2026.html'
);
