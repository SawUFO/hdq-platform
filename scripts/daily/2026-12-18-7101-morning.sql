-- hdq-cycle: 1
-- kind: article
-- cycle_id: 2026-12-18-7101
-- slot: 0700
-- date: 2026-12-18
-- language: en
-- articles: 3

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/18/c7101-a1-hormuz-trans-mountain-spot-capacity',
  'geo',
  'article',
  'After the Hormuz oil rally, Trans Mountain’s monthly set-aside is about to fall to 10%',
  'The pipeline has added capacity, but from Jan. 1 only about one tenth of its nominal space is set aside for shippers without long-term contracts.',
  '<p>Brent rose about 4% on Thursday after tanker attacks in the Middle East. Access to a higher Pacific price is about to get harder for Alberta shippers without long-term Trans Mountain contracts. On Jan. 1, the share of nominal pipeline capacity set aside for monthly bookings falls from about 20% to 10%, even as the expanded system can move more oil than it did earlier this year.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>UK Maritime Trade Operations reported that a tanker master reported a strike in the Strait of Hormuz on Dec. 17. Brent futures settled Thursday at US$89.66 a barrel, up US$3.48, while U.S. West Texas Intermediate rose US$3.17 to US$81.51, Reuters reported. For Canadian heavy-oil shippers, the rally puts a premium on being able to reach a buyer willing to pay more. A higher benchmark price can lift sales at Hardisty, Alberta, even for shippers with no access to the Pacific. The question is whether going west would pay more after shipping costs.</p>
<p>The Canada Energy Regulator’s September settlement allows Trans Mountain to raise the contracted share of nominal system capacity from 80% to 90% on Jan. 1. The regulator says the operator signed contracts up to the new level. Long-term contracts reserve transport that shippers pay for even if they use less than their contracted space. The rest is available to shippers who request space month by month. That set-aside drops from roughly one barrel in five to one in ten for every 100 barrels of nominal system capacity.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #D0D0D0;padding:10px 14px;display:flex;align-items:baseline;gap:10px 16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">The January change in Trans Mountain’s capacity split</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">10%</span>
<span style="font-size:13px;color:#1A3560;">Reserved for monthly bookings from Jan. 1</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Share of nominal system capacity</span>
</div>
<div style="padding:10px 10px 4px;"><script>
(function () {
const _cs = document.currentScript;
const spec = {"title": "The January change in Trans Mountain’s capacity split", "value": "10%", "label": "Reserved for monthly bookings from Jan. 1", "unit": "Share of nominal system capacity", "kind": "stacked", "rows": [["Through Dec. 31", 80, 20], ["From Jan. 1", 90, 10]], "axis": [0, 25, 50, 75, 100], "legends": ["Firm contracts", "Monthly bookings"], "suffix": "%", "highlight": [1, 1], "alt": "The nominal capacity share reserved for firm contracts rises from 80 to 90 percent, leaving 10 percent for monthly bookings, down from 20 percent.", "source": "Canada Energy Regulator, Canada’s Pipeline System 2026, The Trans Mountain System and footnotes 46 and 65.", "note": "These are nominal system shares. Actual January bookings and space at Westridge can differ."};
const ns = "http://www.w3.org/2000/svg";
const navy = "#1A3560";
const slate = "#56585B";
const grey = "#4A5568";
const grid = "#D0D0D0";
const svg = document.createElementNS(ns, "svg");
const paired = spec.kind === "paired";
const stacked = spec.kind === "stacked";
const height = 300;
const top = 52;
const bottom = height - 50;
svg.setAttribute("viewBox", "0 0 680 300");
svg.setAttribute("width", "100%");
svg.setAttribute("role", "img");
svg.setAttribute("aria-label", spec.alt);
svg.setAttribute("font-family", "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif");
function el(tag, attrs, txt) {
  const node = document.createElementNS(ns, tag);
  for (const [key, value] of Object.entries(attrs)) node.setAttribute(key, value);
  if (txt !== undefined) node.textContent = txt;
  svg.appendChild(node);
}
function text(x, y, content, style = {}) {
  el("text", {x, y, fill: grey, "font-size": 19, ...style}, content);
}
function rectangle(x, y, width, height, fill, rx=0) {
  el("rect", {x, y, width, height, fill, rx});
}
function pill(x, y, content) {
  const width = Math.max(44, content.length * 8 + 13);
  const start = Math.min(672 - width, x - width / 2);
  el("rect", {x: start, y, width, height: 16, rx: 3, fill: "#e8a825"});
  text(start + width / 2, y + 12, content, {
    "text-anchor": "middle", "font-size": 13, "font-weight": 700, fill: "#111111",
  });
}
const left = 210;
const scale = value => left + (value / spec.axis.at(-1)) * 385;
const format = value => value.toFixed(spec.decimals || 0) + spec.suffix;
rectangle(0, 0, 680, height, "#FFFFFF");
spec.axis.forEach(value => {
  const x = scale(value);
  el("line", {x1: x, x2: x, y1: top, y2: bottom, stroke: grid, "stroke-width": value ? 0.7 : 1.2});
  text(x, bottom + 25, value + spec.suffix, {"text-anchor": "middle", "font-size": 17});
});
spec.legends.forEach((label, i) => {
  const x = i === 0 ? left : 412;
  rectangle(x, 12, 15, 13, i === 0 ? navy : slate, 2);
  text(x + 22, 24, label, {"font-size": 18});
});
spec.rows.forEach(([label, ...values], row) => {
  const y = (paired ? 93 : 97) + row * (paired ? 99 : 90);
  text(12, y + (paired ? 2 : 7), label, {"font-size": 19, "font-weight": 600});
  let start = 0;
  values.forEach((value, i) => {
    const end = start + value;
    const barY = paired ? y - 15 + 22 * i : y - 10;
    const fill = i === 0 ? navy : slate;
    rectangle(scale(start), barY, scale(end) - scale(start), paired ? 13 : 24, fill, 2);
    const marked = spec.highlight[0] === row && spec.highlight[1] === i;
    const x = stacked ? (scale(start) + scale(end)) / 2 : scale(end);
    if (marked) {
      pill(x, stacked ? barY - 20 : barY - 18, format(value));
    } else if (!stacked) {
      text(x + 8, barY + (paired ? 11 : 17), format(value), {"font-size": 16});
    }
    if (stacked) {
      text(x, barY + 17, format(value), {fill: "#FFFFFF", "font-size": 16, "text-anchor": "middle"});
      start = end;
    }
  });
});
_cs.parentNode.appendChild(svg);

})();
</script></div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source: Canada Energy Regulator, Canada’s Pipeline System 2026, The Trans Mountain System and footnotes 46 and 65. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:4px;">These are nominal system shares. Actual January bookings and space at Westridge can differ.</p>
<h2>More room in the pipe, less reserved for monthly bookings</h2><p>An operating upgrade can raise total system capacity to about 980,000 barrels per day from the regulator’s earlier 890,000-barrel benchmark. Applying the old 20% share to the 890,000-barrel benchmark gives 178,000 barrels per day. Applying the new 10% share to 980,000 gives 98,000 barrels per day, about 45% less. Those figures illustrate the scale of the change using two published capacity benchmarks. They do not measure space actually available in January. Actual space can still change with operating conditions, unused contracted space, shipper requests and terminal access. Argus reported a 2% cut to November nominations, an example of how requests can exceed available space. The calendar shows December 15 was the general deadline for January nominations, with Westridge marine requests due November 12. A verified January allocation by shipper and destination was unavailable at the research cutoff.</p>
<h2>What would make shipping west pay?</h2><p>Compare what a shipper can earn after costs for the same grade and delivery window. A hypothetical US$6-a-barrel premium over the Hardisty sale shrinks to US$2 if the extra costs to reach the buyer are US$4. If those costs are US$7, selling at Hardisty leaves the shipper US$1 better off. That comparison puts both offers in the same currency and includes incremental transport, terminal and ocean freight costs as applicable. An overseas delivered quote includes a different set of costs from a price paid at the Westridge dock. HDQ could not verify matched Pacific and Hardisty quotations and transport costs for this move, so the example measures the break-even condition. The settlement changes who has assured room on the line. Each cargo’s economics still depend on the route cost and the price a buyer will pay.</p>
<h2>Sources</h2><ul><li><a href="https://www.ukmto.org/-/media/ukmto/products/20261217-ukmto_warning_254_26.pdf#page=1" target="_blank" rel="noopener noreferrer">UK Maritime Trade Operations, Warning 254-26, Dec. 17, 2026, p. 1</a></li><li><a href="https://ca.investing.com/news/commodities-news/oil-prices-rise-as-middle-east-tanker-attacks-revive-supply-concerns-5017858" target="_blank" rel="noopener noreferrer">Reuters via Investing.com, Dec. 17, 2026, Brent and WTI settlement report</a></li><li><a href="https://cer-rec.gc.ca/en/data-analysis/facilities-we-regulate/canadas-pipeline-system/2026/crude-oil/index.html" target="_blank" rel="noopener noreferrer">Canada Energy Regulator, Canada’s Pipeline System 2026, Trans Mountain section and footnotes 46 and 65</a></li><li><a href="https://www.canada.ca/en/canada-energy-regulator/news/2026/09/cer-approves-trans-mountain-settlement-establishing-a-new-framework-for-tolls.html" target="_blank" rel="noopener noreferrer">Canada Energy Regulator, Sept. 28 settlement announcement, filing C41001</a></li><li><a href="https://www.transmountain.com/nomination-dates" target="_blank" rel="noopener noreferrer">Trans Mountain, Nomination dates, January 2027 row</a></li><li><a href="https://vancouver.citynews.ca/2026/11/27/project-to-increase-trans-mountain-pipeline-flows-starts-up-ahead-of-schedule/" target="_blank" rel="noopener noreferrer">The Canadian Press via CityNews, Nov. 27, 2026, drag-reducing agent upgrade and operating capacity</a></li><li><a href="https://view.argusmedia.com/rs/584-BUW-606/images/Argus%20Tanker%20Freight%20%282026-11-02%29.pdf#page=30" target="_blank" rel="noopener noreferrer">Argus Tanker Freight, Nov. 2, 2026, November Trans Mountain apportionment, p. 30</a></li></ul>',
  '<p>When reviewing Canadian oil producers, identify which ones control committed space and which depend on monthly bookings. For producers claiming a Pacific pricing advantage, compare the proceeds after tolls and freight with a Hardisty sale of the same grade for the same delivery window.</p>',
  '',
  '[{"value": "20% to 10%", "label": "Share set aside for monthly bookings"}, {"value": "Jan. 1", "label": "New capacity split takes effect"}, {"value": "US$89.66", "label": "Brent futures settlement on Dec. 17"}, {"value": "Up to 980,000", "label": "Barrels a day after the operating upgrade"}]',
  'geo-2026121871011.jpg',
  'A mooring line connects a tanker to an oil terminal in an illustrative view of Pacific export access.',
  3,
  '2026-12-18T08:58:19',
  'Trans Mountain,Hormuz,Western Canadian Select,crude oil,export capacity',
  1,
  'UK Maritime Trade Operations, Warning 254-26, Dec. 17, 2026, p. 1 | https://www.ukmto.org/-/media/ukmto/products/20261217-ukmto_warning_254_26.pdf#page=1
Reuters via Investing.com, Dec. 17, 2026, Brent and WTI settlement report | https://ca.investing.com/news/commodities-news/oil-prices-rise-as-middle-east-tanker-attacks-revive-supply-concerns-5017858
Canada Energy Regulator, Canada’s Pipeline System 2026, Trans Mountain section and footnotes 46 and 65 | https://cer-rec.gc.ca/en/data-analysis/facilities-we-regulate/canadas-pipeline-system/2026/crude-oil/index.html
Canada Energy Regulator, Sept. 28 settlement announcement, filing C41001 | https://www.canada.ca/en/canada-energy-regulator/news/2026/09/cer-approves-trans-mountain-settlement-establishing-a-new-framework-for-tolls.html
Trans Mountain, Nomination dates, January 2027 row | https://www.transmountain.com/nomination-dates
The Canadian Press via CityNews, Nov. 27, 2026, drag-reducing agent upgrade and operating capacity | https://vancouver.citynews.ca/2026/11/27/project-to-increase-trans-mountain-pipeline-flows-starts-up-ahead-of-schedule/
Argus Tanker Freight, Nov. 2, 2026, November Trans Mountain apportionment, p. 30 | https://view.argusmedia.com/rs/584-BUW-606/images/Argus%20Tanker%20Freight%20%282026-11-02%29.pdf#page=30'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/18/c7101-a2-micron-backlog-deposits-letters-of-credit',
  'market',
  'article',
  'Micron expects a quarter of its US$172-billion backlog to become revenue within a year',
  'Contract liabilities, mainly customer deposits, more than doubled to US$26.69 billion, while the maximum available under bank letters of credit fell.',
  '<p>Micron expects about US$43 billion of its US$172 billion in disclosed remaining customer obligations to turn into revenue over the next 12 months. The filing also reveals two different forms of protection. Customers can get their deposits back by meeting purchase minimums, and banks can pay on letters of credit only in specified cases of default or breach.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Micron announced record quarterly sales of US$63.61 billion Thursday and forecast around US$68 billion for its next fiscal quarter. Its new quarterly filing offers a different view of demand. At Dec. 3, the memory-chip maker reported US$172 billion of remaining performance obligations, an accounting measure of the contracted sales it has yet to recognize. Micron expects roughly one quarter to become revenue over the following 12 months and the rest within seven years of the reporting date.</p>
<p>The timing matters because the US$43 billion derived from that quarter of the total covers only the obligations falling within the accounting disclosure. Micron counts expected purchases at committed volumes and minimum pricing. It excludes agreements without a fixed price or price bands and contracts originally lasting a year or less. Actual sales can include short-term orders, higher volumes or better prices. That explains why the disclosed amount expected within a year can be smaller than the company’s guidance for all sales in a single quarter.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #D0D0D0;padding:10px 14px;display:flex;align-items:baseline;gap:10px 16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">About one quarter falls in the next 12 months</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">~US$43B</span>
<span style="font-size:13px;color:#1A3560;">Expected to be recognized in the next year</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">US$ billions</span>
</div>
<div style="padding:10px 10px 4px;"><script>
(function () {
const _cs = document.currentScript;
const spec = {"title": "About one quarter falls in the next 12 months", "value": "~US$43B", "label": "Expected to be recognized in the next year", "unit": "US$ billions", "kind": "bar", "rows": [["Next 12 months", 43], ["Later, within 7 years", 129]], "axis": [0, 40, 80, 120, 160], "legends": [], "suffix": "", "highlight": [0, 0], "alt": "Approximately 43 billion US dollars of the 172 billion in disclosed remaining performance obligations is expected to become revenue in the next 12 months. Approximately 129 billion is expected later, within seven years of December 3, 2026.", "source": "Micron Form 10-Q, Note 13, as of Dec. 3, 2026. HDQ calculations.", "note": "Calculated from Micron’s approximate one-quarter split. The chart covers obligations in the filing, a subset of total future sales."};
const ns = "http://www.w3.org/2000/svg";
const navy = "#1A3560";
const slate = "#56585B";
const grey = "#4A5568";
const grid = "#D0D0D0";
const svg = document.createElementNS(ns, "svg");
const paired = spec.kind === "paired";
const stacked = spec.kind === "stacked";
const height = 300;
const top = 52;
const bottom = height - 50;
svg.setAttribute("viewBox", "0 0 680 300");
svg.setAttribute("width", "100%");
svg.setAttribute("role", "img");
svg.setAttribute("aria-label", spec.alt);
svg.setAttribute("font-family", "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif");
function el(tag, attrs, txt) {
  const node = document.createElementNS(ns, tag);
  for (const [key, value] of Object.entries(attrs)) node.setAttribute(key, value);
  if (txt !== undefined) node.textContent = txt;
  svg.appendChild(node);
}
function text(x, y, content, style = {}) {
  el("text", {x, y, fill: grey, "font-size": 19, ...style}, content);
}
function rectangle(x, y, width, height, fill, rx=0) {
  el("rect", {x, y, width, height, fill, rx});
}
function pill(x, y, content) {
  const width = Math.max(44, content.length * 8 + 13);
  const start = Math.min(672 - width, x - width / 2);
  el("rect", {x: start, y, width, height: 16, rx: 3, fill: "#e8a825"});
  text(start + width / 2, y + 12, content, {
    "text-anchor": "middle", "font-size": 13, "font-weight": 700, fill: "#111111",
  });
}
const left = 210;
const scale = value => left + (value / spec.axis.at(-1)) * 385;
const format = value => value.toFixed(spec.decimals || 0) + spec.suffix;
rectangle(0, 0, 680, height, "#FFFFFF");
spec.axis.forEach(value => {
  const x = scale(value);
  el("line", {x1: x, x2: x, y1: top, y2: bottom, stroke: grid, "stroke-width": value ? 0.7 : 1.2});
  text(x, bottom + 25, value + spec.suffix, {"text-anchor": "middle", "font-size": 17});
});
spec.legends.forEach((label, i) => {
  const x = i === 0 ? left : 412;
  rectangle(x, 12, 15, 13, i === 0 ? navy : slate, 2);
  text(x + 22, 24, label, {"font-size": 18});
});
spec.rows.forEach(([label, ...values], row) => {
  const y = (paired ? 93 : 97) + row * (paired ? 99 : 90);
  text(12, y + (paired ? 2 : 7), label, {"font-size": 19, "font-weight": 600});
  let start = 0;
  values.forEach((value, i) => {
    const end = start + value;
    const barY = paired ? y - 15 + 22 * i : y - 10;
    const fill = i === 0 ? navy : slate;
    rectangle(scale(start), barY, scale(end) - scale(start), paired ? 13 : 24, fill, 2);
    const marked = spec.highlight[0] === row && spec.highlight[1] === i;
    const x = stacked ? (scale(start) + scale(end)) / 2 : scale(end);
    if (marked) {
      pill(x, stacked ? barY - 20 : barY - 18, format(value));
    } else if (!stacked) {
      text(x + 8, barY + (paired ? 11 : 17), format(value), {"font-size": 16});
    }
    if (stacked) {
      text(x, barY + 17, format(value), {fill: "#FFFFFF", "font-size": 16, "text-anchor": "middle"});
      start = end;
    }
  });
});
_cs.parentNode.appendChild(svg);

})();
</script></div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source: Micron Form 10-Q, Note 13, as of Dec. 3, 2026. HDQ calculations. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:4px;">Calculated from Micron’s approximate one-quarter split. The chart covers obligations in the filing, a subset of total future sales.</p>
<h2>The cash can come in before the sale and go back later</h2><p>Micron says it collected US$13.78 billion of customer contract-liability deposits during the quarter. Its contract liabilities, which consist mainly of advance customer deposits, rose from US$12.91 billion to US$26.69 billion. If customers buy the required minimum, Micron returns their deposits. Nearly all are scheduled for repayment between 2028 and 2033. Micron may keep some or all of a deposit and recognize the retained amount as revenue if the customer falls short of the minimum. Until then, the cash on hand comes with an obligation.</p>
<h2>The bank protection moved in the other direction</h2><p>Third-party banks had issued or committed to issue US$6.65 billion in letters of credit at Dec. 3, down US$350 million from Sept. 3. The amount is the maximum potential proceeds under the letters. Micron can draw only when the customer defaults or breaches the agreement in a specified way. Its filing says recovery rights can include bank proceeds, drawing down deposits and other remedies. It does not say how those protections overlap contract by contract or how much a bank would pay in a particular default.</p>
<h2>What the US$41 billion represents</h2><p>On the earnings call, Micron cited US$41 billion of cumulative financial commitments across its strategic and other sales agreements, mostly cash deposits. That measure spans agreements and describes commitments, while the US$26.69 billion is the recorded liability at the quarter-end date. Micron did not reconcile the two figures or identify what share of the US$172 billion is covered by either kind of security. The quarter-end liabilities rose about 107%, while the maximum proceeds from bank letters fell 5%. A rising deposit liability can strengthen cash on hand today and still leave cash to return later. The filings provide no basis for adding the two balances into a single measure of protected sales.</p>
<h2>Sources</h2><ul><li><a href="https://www.sec.gov/Archives/edgar/data/723125/000072312526000044/R19.htm" target="_blank" rel="noopener noreferrer">Micron Technology / SEC, Fiscal Q1 2027 Form 10-Q, Note 13, Dec. 3 quarter-end, filing dated Dec. 18, 2026</a></li><li><a href="https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/R22.htm" target="_blank" rel="noopener noreferrer">Micron Technology / SEC, FY2026 Form 10-K, Revenue and Customer Contract Liabilities, Sept. 3 balances</a></li><li><a href="https://s25.q4cdn.com/621799436/files/doc_financials/2027/q1/Q1FY27-Prepared-Remarks.pdf#page=7" target="_blank" rel="noopener noreferrer">Micron Technology, Fiscal Q1 2027 prepared earnings remarks, Dec. 17, 2026, p. 7</a></li><li><a href="https://investors.micron.com/news/press-release/2026/Micron-Technology-Inc--Reports-Record-Results-for-the-First-Quarter-of-Fiscal-2027/" target="_blank" rel="noopener noreferrer">Micron Technology, Dec. 17, 2026 earnings release and fiscal Q2 guidance</a></li><li><a href="https://www.sec.gov/Archives/edgar/data/723125/000072312526000044/0000723125-26-000044-index.htm" target="_blank" rel="noopener noreferrer">SEC EDGAR, Filing acceptance and filing date, accession 0000723125-26-000044</a></li></ul>',
  '<p>When assessing a valuation built on Micron’s contracts, track how much converts to reported sales and when customer deposits fall due for repayment. Model any draw on bank letters separately, under the conditions Micron discloses.</p>',
  '',
  '[{"value": "US$172B", "label": "Remaining performance obligations"}, {"value": "~US$43B", "label": "Expected to turn into revenue within 12 months"}, {"value": "US$26.69B", "label": "Contract liabilities, mainly deposits"}, {"value": "US$6.65B", "label": "Maximum contingent proceeds under bank letters"}]',
  'market-2026121871012.jpg',
  'A memory chip sits in a precision test socket in an illustrative view of semiconductor production.',
  3,
  '2026-12-18T08:56:19',
  'Micron,semiconductors,AI,customer deposits,letters of credit',
  1,
  'Micron Technology / SEC, Fiscal Q1 2027 Form 10-Q, Note 13, Dec. 3 quarter-end, filing dated Dec. 18, 2026 | https://www.sec.gov/Archives/edgar/data/723125/000072312526000044/R19.htm
Micron Technology / SEC, FY2026 Form 10-K, Revenue and Customer Contract Liabilities, Sept. 3 balances | https://www.sec.gov/Archives/edgar/data/723125/000072312526000023/R22.htm
Micron Technology, Fiscal Q1 2027 prepared earnings remarks, Dec. 17, 2026, p. 7 | https://s25.q4cdn.com/621799436/files/doc_financials/2027/q1/Q1FY27-Prepared-Remarks.pdf#page=7
Micron Technology, Dec. 17, 2026 earnings release and fiscal Q2 guidance | https://investors.micron.com/news/press-release/2026/Micron-Technology-Inc--Reports-Record-Results-for-the-First-Quarter-of-Fiscal-2027/
SEC EDGAR, Filing acceptance and filing date, accession 0000723125-26-000044 | https://www.sec.gov/Archives/edgar/data/723125/000072312526000044/0000723125-26-000044-index.htm'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/18/c7101-a3-boj-yen-canadian-dollar-japan-etf-hedge',
  'market',
  'article',
  'Japan raised rates. A 1.18% yen drop would erase the Nikkei’s gain in Canadian dollars.',
  'The local index rose 1.20%. BMO’s two Japan ETF unit classes show how far the returns can diverge when one hedges the currency.',
  '<p>The Bank of Japan raised its overnight rate target to 1.5% and the Nikkei gained 1.20% in yen. For an unhedged Canadian investor tracking that move, a yen drop of about 1.18% against the Canadian dollar would erase the gain. BMO’s two Japan ETF unit classes show what the currency decision can mean over a longer period. In 2025 their returns differed by 7.10 percentage points.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>The Bank of Japan voted 7–2 to raise its overnight call-rate target by a quarter of a percentage point to about 1.5%, effective Dec. 21. The Nikkei 225 closed Friday at 60,482.35, up from 59,765.96. The yen pared earlier gains against the U.S. dollar after Governor Kazuo Ueda spoke, Reuters reported. That quote shows how the yen moved against the U.S. dollar. A Canadian holder needs the yen’s move against the Canadian dollar to translate the Japanese equity return.</p>
<p>The calculation multiplies the local equity move by the exchange-rate move. For C$10,000 of hypothetical unhedged exposure that exactly matches the Nikkei price index, a flat yen against the loonie leaves the position at about C$10,120. A yen down 1% in Canadian-dollar terms would leave about C$10,019. A yen down 2% would leave about C$9,917. The break-even move is a yen decline of about 1.18%. The illustration excludes fees and dividends. A currency move must also be measured over the same interval as the index move to estimate what a Canadian investor earned. It uses the Nikkei session as an example. BMO’s ETF tracks a different Japanese equity index, and December 18 Canadian fund NAVs were still unavailable before the Toronto session.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #D0D0D0;padding:10px 14px;display:flex;align-items:baseline;gap:10px 16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">Two currency choices in the same Japan equity fund</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">7.10 points</span>
<span style="font-size:13px;color:#1A3560;">Difference between BMO unit classes</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">2025 CAD total return (%)</span>
</div>
<div style="padding:10px 10px 4px;"><script>
(function () {
const _cs = document.currentScript;
const spec = {"title": "Two currency choices in the same Japan equity fund", "value": "7.10 points", "label": "Difference between BMO unit classes", "unit": "2025 CAD total return (%)", "kind": "paired", "rows": [["BMO ETF units", 20.12, 27.22], ["Solactive benchmarks", 19.0, 26.82]], "axis": [0, 10, 20, 30], "legends": ["Unhedged", "Hedged"], "suffix": "%", "highlight": [0, 1], "decimals": 2, "alt": "BMO’s unhedged Japan ETF units returned 20.12 percent in 2025 and its hedged units returned 27.22 percent. The respective Solactive benchmarks returned 19.00 and 26.82 percent.", "source": "BMO Japan Index ETF 2025 Annual Management Report of Fund Performance, Results of Operations and Past Performance.", "note": "Full financial year ended Dec. 31, 2025. The benchmark comparison uses the index corresponding to each unit class."};
const ns = "http://www.w3.org/2000/svg";
const navy = "#1A3560";
const slate = "#56585B";
const grey = "#4A5568";
const grid = "#D0D0D0";
const svg = document.createElementNS(ns, "svg");
const paired = spec.kind === "paired";
const stacked = spec.kind === "stacked";
const height = 300;
const top = 52;
const bottom = height - 50;
svg.setAttribute("viewBox", "0 0 680 300");
svg.setAttribute("width", "100%");
svg.setAttribute("role", "img");
svg.setAttribute("aria-label", spec.alt);
svg.setAttribute("font-family", "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif");
function el(tag, attrs, txt) {
  const node = document.createElementNS(ns, tag);
  for (const [key, value] of Object.entries(attrs)) node.setAttribute(key, value);
  if (txt !== undefined) node.textContent = txt;
  svg.appendChild(node);
}
function text(x, y, content, style = {}) {
  el("text", {x, y, fill: grey, "font-size": 19, ...style}, content);
}
function rectangle(x, y, width, height, fill, rx=0) {
  el("rect", {x, y, width, height, fill, rx});
}
function pill(x, y, content) {
  const width = Math.max(44, content.length * 8 + 13);
  const start = Math.min(672 - width, x - width / 2);
  el("rect", {x: start, y, width, height: 16, rx: 3, fill: "#e8a825"});
  text(start + width / 2, y + 12, content, {
    "text-anchor": "middle", "font-size": 13, "font-weight": 700, fill: "#111111",
  });
}
const left = 210;
const scale = value => left + (value / spec.axis.at(-1)) * 385;
const format = value => value.toFixed(spec.decimals || 0) + spec.suffix;
rectangle(0, 0, 680, height, "#FFFFFF");
spec.axis.forEach(value => {
  const x = scale(value);
  el("line", {x1: x, x2: x, y1: top, y2: bottom, stroke: grid, "stroke-width": value ? 0.7 : 1.2});
  text(x, bottom + 25, value + spec.suffix, {"text-anchor": "middle", "font-size": 17});
});
spec.legends.forEach((label, i) => {
  const x = i === 0 ? left : 412;
  rectangle(x, 12, 15, 13, i === 0 ? navy : slate, 2);
  text(x + 22, 24, label, {"font-size": 18});
});
spec.rows.forEach(([label, ...values], row) => {
  const y = (paired ? 93 : 97) + row * (paired ? 99 : 90);
  text(12, y + (paired ? 2 : 7), label, {"font-size": 19, "font-weight": 600});
  let start = 0;
  values.forEach((value, i) => {
    const end = start + value;
    const barY = paired ? y - 15 + 22 * i : y - 10;
    const fill = i === 0 ? navy : slate;
    rectangle(scale(start), barY, scale(end) - scale(start), paired ? 13 : 24, fill, 2);
    const marked = spec.highlight[0] === row && spec.highlight[1] === i;
    const x = stacked ? (scale(start) + scale(end)) / 2 : scale(end);
    if (marked) {
      pill(x, stacked ? barY - 20 : barY - 18, format(value));
    } else if (!stacked) {
      text(x + 8, barY + (paired ? 11 : 17), format(value), {"font-size": 16});
    }
    if (stacked) {
      text(x, barY + 17, format(value), {fill: "#FFFFFF", "font-size": 16, "text-anchor": "middle"});
      start = end;
    }
  });
});
_cs.parentNode.appendChild(svg);

})();
</script></div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source: BMO Japan Index ETF 2025 Annual Management Report of Fund Performance, Results of Operations and Past Performance. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:4px;">Full financial year ended Dec. 31, 2025. The benchmark comparison uses the index corresponding to each unit class.</p>
<h2>What the two BMO units show</h2><p>Both BMO Japan Index ETF units trade in Canadian dollars. ZJPN holds the currency exposure and ZJPN.F uses derivatives to seek to hedge it. The manager’s 2025 report shows that ZJPN returned 20.12% and ZJPN.F returned 27.22%. For equal C$10,000 starting investments, that was a C$710 difference. The corresponding Solactive benchmarks differed by 7.82 percentage points. The fund’s unhedged units beat their benchmark by 1.12 points and the hedged units beat theirs by 0.40, shrinking the fund-level gap by 0.72 points. BMO attributed each class’s tracking result to expenses and portfolio sampling.</p>
<h2>How to read the gap</h2><p>A hedge can cushion yen weakness against the loonie and forgo the gain when the yen strengthens. Using forward contracts to exchange yen for Canadian dollars also brings in the price of those contracts, which reflects the interest-rate gap between the currencies and other market factors. As holdings move in value, the hedge and the equity exposure can drift apart between resets. A gap between the two units’ returns therefore includes more than a change in spot exchange rates. Friday’s rate decision can move bonds, the yen and Japanese shares in different directions. To measure what the hedge actually did for a Canadian holder on the day, compare the two classes’ total returns using NAVs for the same valuation date and account for distributions.</p>
<h2>Sources</h2><ul><li><a href="https://www.boj.or.jp/en/mopo/mpmdeci/mpr_2026/k261218a.pdf#page=1" target="_blank" rel="noopener noreferrer">Bank of Japan, Dec. 18, 2026, new operating guideline, vote and effective date</a></li><li><a href="https://indexes.nikkei.co.jp/en/nkave/archives/data" target="_blank" rel="noopener noreferrer">Nikkei Indexes, Nikkei 225 official historical price index, Dec. 17–18, 2026, Tokyo closes</a></li><li><a href="https://bmo.bynder.com/m/10bc709bf5e62db6/original/A_MRFP_ZJPN_E.pdf" target="_blank" rel="noopener noreferrer">BMO Asset Management, BMO Japan Index ETF 2025 management report, Results of Operations and Past Performance</a></li><li><a href="https://fundfacts.bmo.com/EtfEnglish/BMO_Japan_Index_ETF-EN-Hedged_Units.pdf" target="_blank" rel="noopener noreferrer">BMO Asset Management, Jan. 23, 2026, ETF Facts for ZJPN.F, investment objective</a></li><li><a href="https://www.marketscreener.com/news/japan-yields-retreat-from-highs-yen-pares-gains-on-boj-s-measured-tone-ce7850ddd18cf327" target="_blank" rel="noopener noreferrer">Reuters via MarketScreener, Dec. 18, 2026, Tokyo close, yen and Governor Ueda’s press conference</a></li></ul>',
  '<p>Check the ticker as well as the trading currency when reviewing a client’s Japan allocation. Both units trade in Canadian dollars. Compare same-date total returns for ZJPN and ZJPN.F, including distributions, to show the client what the hedge contributed.</p>',
  '',
  '[{"value": "1.5%", "label": "New Bank of Japan overnight target"}, {"value": "+1.20%", "label": "Dec. 18 Nikkei 225 gain in yen"}, {"value": "−1.18%", "label": "Yen move versus CAD to erase that gain"}, {"value": "7.10 pts", "label": "2025 return gap between BMO unit classes"}]',
  'market-2026121871013.jpg',
  'A reflected storefront offers an illustrative comparison for how currency changes the view of the same Japanese equity exposure.',
  3,
  '2026-12-18T08:54:19',
  'Bank of Japan,Japan equities,Japanese yen,Canadian dollar,BMO ETFs,currency hedging',
  1,
  'Bank of Japan, Dec. 18, 2026, new operating guideline, vote and effective date | https://www.boj.or.jp/en/mopo/mpmdeci/mpr_2026/k261218a.pdf#page=1
Nikkei Indexes, Nikkei 225 official historical price index, Dec. 17–18, 2026, Tokyo closes | https://indexes.nikkei.co.jp/en/nkave/archives/data
BMO Asset Management, BMO Japan Index ETF 2025 management report, Results of Operations and Past Performance | https://bmo.bynder.com/m/10bc709bf5e62db6/original/A_MRFP_ZJPN_E.pdf
BMO Asset Management, Jan. 23, 2026, ETF Facts for ZJPN.F, investment objective | https://fundfacts.bmo.com/EtfEnglish/BMO_Japan_Index_ETF-EN-Hedged_Units.pdf
Reuters via MarketScreener, Dec. 18, 2026, Tokyo close, yen and Governor Ueda’s press conference | https://www.marketscreener.com/news/japan-yields-retreat-from-highs-yen-pares-gains-on-boj-s-measured-tone-ce7850ddd18cf327'
);
