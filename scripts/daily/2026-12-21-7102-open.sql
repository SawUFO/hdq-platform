-- hdq-cycle: 1
-- kind: article
-- cycle_id: 2026-12-21-7102
-- slot: open
-- date: 2026-12-21
-- language: en
-- articles: 1

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/21/c7102-a1-tsx-rebalance-xic-friday-holdings',
  'market',
  'article',
  'XIC held Hut 8 and Ovintiv before the TSX rebalance took effect',
  'The two stocks accounted for C$633 per C$100,000 in Friday’s XIC holdings. The six departing positions represented C$88 in Thursday’s disclosure.',
  '<p>Hut 8 and Ovintiv joined the S&amp;P/TSX Composite before Monday’s open. They already accounted for C$633 per C$100,000 of disclosed holdings in BlackRock’s XIC fund on Friday. The six outgoing positions represented C$88 on Thursday. Ovintiv accounted for just over two-thirds of the incoming exposure.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Investors who held the iShares Core S&amp;P/TSX Capped Composite Index ETF (XIC) at the end of last week already had exposure to both companies entering the S&amp;P/TSX Composite. BlackRock’s holdings file dated Friday, Dec. 18, shows C$230.6 million in the two stocks. For every C$100,000 of disclosed holdings value, about C$432 was in Ovintiv and C$201 in Hut 8.</p>
<p>S&amp;P Dow Jones Indices announced the changes on Dec. 4 and made them effective before trading on Monday, Dec. 21. XIC follows the capped version of the Composite, which uses the same constituents and applies a 10% limit when setting capped weights.</p>
<p>Early Monday, the Composite was down 0.04% at 34,765.94 points as of 10:26 a.m. ET, according to Reuters. The index level measures the market’s early price move. The holdings files show which stocks XIC investors had exposure to as trading opened.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #D0D0D0;padding:10px 14px;display:flex;align-items:baseline;gap:10px 16px;flex-wrap:wrap;"><span style="font-size:13px;font-weight:700;color:#4A5568;">What the two baskets represented in XIC</span><span style="font-size:20px;font-weight:700;color:#4A5568;">C$633</span><span style="font-size:13px;color:#1A3560;">Two additions in Friday’s file</span><span style="font-size:11px;color:#56585B;margin-left:auto;">Per C$100,000 of disclosed holdings value</span></div>
<div style="padding:10px 10px 4px;"><script>
(function () {
  const _cs = document.currentScript;
  const ns = "http://www.w3.org/2000/svg";
  const svg = document.createElementNS(ns, "svg");
  svg.setAttribute("viewBox", "0 0 680 300");
  svg.setAttribute("width", "100%");
  svg.setAttribute("role", "img");
  svg.setAttribute("aria-label", "XIC: six deletions were worth 88 Canadian dollars per 100,000 on December 17. The two additions were worth 633 on December 18: 432 for Ovintiv and 201 for Hut 8.");
  svg.setAttribute("font-family", "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif");

  const ink = "#4A5568";
  const muted = "#56585B";
  const navy = "#1A3560";
  const green = "#397955";
  const red = "#8A3030";
  const x = value => 40 + (value / 700) * 587;

  function el(tag, attrs, txt) {
    const element = document.createElementNS(ns, tag);
    for (const [key, value] of Object.entries(attrs)) element.setAttribute(key, value);
    if (txt !== undefined) element.textContent = txt;
    svg.appendChild(element);
  }

  function text(x, y, label, attrs = {}) {
    el("text", {x, y, fill: ink, "font-size": 22, ...attrs}, label);
  }

  function line(x1, y1, x2, y2, stroke, width) {
    el("line", {x1, y1, x2, y2, stroke, "stroke-width": width});
  }

  function pill(value, y, label) {
    const width = Math.max(48, label.length * 8 + 14);
    const left = Math.max(7, Math.min(673 - width, x(value) - width / 2));
    el("rect", {x: left, y, width, height: 16, rx: 3, fill: "#e8a825"});
    text(left + width / 2, y + 12, label, {"font-size": 13, "font-weight": 700, "text-anchor": "middle", fill: "#111111"});
  }

  el("rect", {x: 0, y: 0, width: 680, height: 300, fill: "#FFFFFF"});
  el("rect", {x: x(0), y: 76, width: x(87.97) - x(0), height: 21, fill: "#FCF5F4"});
  el("rect", {x: x(0), y: 190, width: x(632.80) - x(0), height: 21, fill: "#F0F6F0"});
  for (const tick of [0, 200, 400, 600]) {
    line(x(tick), 65, x(tick), 232, "#D0D0D0", tick === 0 ? 1 : 0.65);
    text(x(tick), 262, "C$" + tick, {"text-anchor": tick === 0 ? "start" : "middle", "font-size": 18, fill: muted});
  }
  text(x(0), 48, "Dec. 17   Six departing holdings", {"font-weight": 700});
  text(x(0), 162, "Dec. 18   Two incoming holdings", {"font-weight": 700});
  line(x(0), 88, x(87.97), 88, red, 1.8);
  el("circle", {cx: x(87.97), cy: 88, r: 5, fill: red});
  text(x(87.97) + 14, 95, "C$88", {fill: red, "font-weight": 700});
  line(x(0), 202, x(431.54), 202, navy, 1.8);
  line(x(431.54), 202, x(632.80), 202, green, 1.8);
  for (const [value, fill] of [[431.54, navy], [632.80, green]]) {
    el("circle", {cx: x(value), cy: 202, r: 5, fill});
  }
  text((x(0) + x(431.54))/2, 226, "Ovintiv  C$432", {"text-anchor": "middle", "font-size": 19, fill: navy});
  text((x(431.54) + x(632.80))/2, 226, "Hut 8  C$201", {"text-anchor": "middle", "font-size": 19, fill: green});
  pill(632.80, 177, "C$633");
  _cs.parentNode.appendChild(svg);
})();
</script></div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source: HDQ calculations from BlackRock’s Dec. 17 and 18 XIC holdings files. | hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:4px;">Each group is valued on the date shown. The amounts measure the named holdings as a share of the fund’s disclosed holdings value.</p>
<h2>Six positions out, two in</h2>
<p>The Dec. 16 and 17 files both list the six departing companies and have no position in either addition. The Dec. 18 file shows 1.96 million Ovintiv shares and about 797,000 Hut 8 shares, with no line for any of the deletions. Changes in share prices alone could never produce that switch in reported share counts. The files establish the holdings dates and leave the timing and execution prices of individual trades unknown.</p>
<p>The six departing positions totalled C$31.8 million on Thursday. Three materials stocks, Avino Silver &amp; Gold Mines, Americas Gold and Silver, and Lithium Americas, represented roughly C$46 of the C$88 per C$100,000. Allied Properties REIT, Superior Plus and Tributary Exploration made up the rest.</p>
<h2>How much of the energy shift came from the two changed names?</h2>
<p>Ovintiv added about C$432 of energy exposure per C$100,000, while outgoing Tributary Exploration had accounted for about C$5. The difference was C$426 using unrounded weights. Across all disclosed holdings, energy rose from 15.94% on Thursday to 16.53% on Friday, about C$588 per C$100,000. The two companies explain roughly 72% of that difference by weight. The remaining C$162 reflects the net change in the weights of the other energy holdings, which can move with prices and the value of the overall portfolio.</p>
<p>The two incoming companies together represented C$545 more per C$100,000 than the six outgoing positions. The comparison measures direct exposure to those eight securities across two dates. Estimating total fund turnover or trading costs would require transaction records.</p>
<p>HDQ divided each position’s reported Canadian-dollar market value by the sum of market values in that day’s file. Dollar amounts are rounded after calculation. Friday, Dec. 18, was the latest dated BlackRock holdings file available at the Monday 11:56 a.m. ET research cutoff.</p>
<h2>Sources</h2><ul><li><a href="https://www.newswire.ca/news-releases/s-amp-p-dow-jones-indices-announces-changes-to-the-s-amp-p-tsx-composite-index-826643460.html" target="_blank" rel="noopener noreferrer">S&amp;P Dow Jones Indices, Dec. 4 Composite review and effective date</a></li><li><a href="https://www.spglobal.com/spdji/en/indices/equity/sp-tsx-capped-composite/" target="_blank" rel="noopener noreferrer">S&amp;P Dow Jones Indices, S&amp;P/TSX Capped Composite description</a></li><li><a href="https://www.spglobal.com/spdji/en/documents/methodologies/methodology-sp-tsx-canadian-indices.pdf" target="_blank" rel="noopener noreferrer">S&amp;P Dow Jones Indices, Canadian Indices Methodology, Index Maintenance</a></li><li><a href="https://www.blackrock.com/ca/investors/en/literature/etf-summary/xic-facts-en-ca.pdf" target="_blank" rel="noopener noreferrer">BlackRock, XIC ETF Facts, June 19, 2026</a></li><li><a href="https://www.blackrock.com/ca/investors/en/products/239837/ishares-sptsx-capped-composite-index-etf/1464253357814.ajax?dataType=fund&amp;fileName=XIC_holdings&amp;fileType=csv&amp;asOfDate=20261216" target="_blank" rel="noopener noreferrer">BlackRock, XIC complete holdings as of Dec. 16, 2026</a></li><li><a href="https://www.blackrock.com/ca/investors/en/products/239837/ishares-sptsx-capped-composite-index-etf/1464253357814.ajax?dataType=fund&amp;fileName=XIC_holdings&amp;fileType=csv&amp;asOfDate=20261217" target="_blank" rel="noopener noreferrer">BlackRock, XIC complete holdings as of Dec. 17, 2026</a></li><li><a href="https://www.blackrock.com/ca/investors/en/products/239837/ishares-sptsx-capped-composite-index-etf/1464253357814.ajax?dataType=fund&amp;fileName=XIC_holdings&amp;fileType=csv&amp;asOfDate=20261218" target="_blank" rel="noopener noreferrer">BlackRock, XIC complete holdings as of Dec. 18, 2026</a></li><li><a href="https://www.reuters.com/markets/europe/tsx-futures-inch-up-strength-base-metals-2026-12-21/" target="_blank" rel="noopener noreferrer">Reuters, Dec. 21, index snapshot at 10:26 a.m. ET</a></li></ul>',
  '<h3>Your Advisory Advantage</h3><p>For a client with C$25,000 in XIC, Friday’s disclosed weights imply about C$158 of direct exposure to Ovintiv and Hut 8 combined. Check those names in any individual positions and other funds before estimating total overlap. Different Canadian equity funds can follow different indexes.</p>',
  '',
  '[{"value": "C$633", "label": "Two new names per C$100,000 in XIC’s Friday holdings"}, {"value": "C$432", "label": "Friday Ovintiv exposure per C$100,000"}, {"value": "C$201", "label": "Friday Hut 8 exposure per C$100,000"}, {"value": "C$88", "label": "Six departing names per C$100,000 in Thursday’s holdings"}]',
  'market-2026122171021.jpg',
  'A revolving entrance illustrates how the holdings inside a Canadian index fund can change while investors keep the same fund units.',
  3,
  '2026-12-21T11:56:17',
  'TSX,ETFs,index rebalance,XIC,Ovintiv,Hut 8',
  1,
  'S&P Dow Jones Indices, Dec. 4 Composite review and effective date | https://www.newswire.ca/news-releases/s-amp-p-dow-jones-indices-announces-changes-to-the-s-amp-p-tsx-composite-index-826643460.html
S&P Dow Jones Indices, S&P/TSX Capped Composite description | https://www.spglobal.com/spdji/en/indices/equity/sp-tsx-capped-composite/
S&P Dow Jones Indices, Canadian Indices Methodology, Index Maintenance | https://www.spglobal.com/spdji/en/documents/methodologies/methodology-sp-tsx-canadian-indices.pdf
BlackRock, XIC ETF Facts, June 19, 2026 | https://www.blackrock.com/ca/investors/en/literature/etf-summary/xic-facts-en-ca.pdf
BlackRock, XIC complete holdings as of Dec. 16, 2026 | https://www.blackrock.com/ca/investors/en/products/239837/ishares-sptsx-capped-composite-index-etf/1464253357814.ajax?dataType=fund&fileName=XIC_holdings&fileType=csv&asOfDate=20261216
BlackRock, XIC complete holdings as of Dec. 17, 2026 | https://www.blackrock.com/ca/investors/en/products/239837/ishares-sptsx-capped-composite-index-etf/1464253357814.ajax?dataType=fund&fileName=XIC_holdings&fileType=csv&asOfDate=20261217
BlackRock, XIC complete holdings as of Dec. 18, 2026 | https://www.blackrock.com/ca/investors/en/products/239837/ishares-sptsx-capped-composite-index-etf/1464253357814.ajax?dataType=fund&fileName=XIC_holdings&fileType=csv&asOfDate=20261218
Reuters, Dec. 21, index snapshot at 10:26 a.m. ET | https://www.reuters.com/markets/europe/tsx-futures-inch-up-strength-base-metals-2026-12-21/'
);
