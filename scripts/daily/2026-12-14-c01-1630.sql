-- hdq-cycle: 1
-- kind: thread
-- cycle_id: 2026-12-14-01
-- slot: 1630
-- date: 2026-12-14
-- language: en
-- articles: 1

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/14/c01-a1-hdq-thread-dec-14-2026',
  'thread',
  'thread',
  'Moving One-Fifth to a Financials Fund Put 17.46% in Two Banks',
  'Royal Bank and TD already accounted for 12.54% of the broad-market fund. Monday’s closing prices show what adding a financials fund did to that exposure.',
  '<p>Moving one-fifth of a Canadian equity sleeve from iShares XIC to iShares XFN lifted its combined Royal Bank and TD weight from 12.54% to 17.46%, using Friday’s published holdings. On Monday, the two banks alone would have shaved an extra $91 off a $100,000 sleeve. The useful comparison is the total weight of each bank across both funds.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Royal Bank closed at $257.42 on Monday, down 1.88%, and TD closed at $153.28, down 1.82%. The <a href="https://money.tmx.com/en/canadian-markets">S&amp;P/TSX Composite closed at 34,393.97</a>, down 318.00 points, or 0.92%. Its capped financials index fell 1.68%. The gap made a common portfolio construction decision visible in dollars. How much Royal Bank and TD does a client actually own when a broad Canadian fund and a financials fund sit side by side?</p>
<h2>The sale removes some bank exposure, too</h2>
<p>On December 11, BlackRock reported weights of 7.35% for Royal Bank and 5.19% for TD in its <a href="https://www.blackrock.com/ca/investors/en/products/239837/ishares-sptsx-capped-composite-index-etf">iShares Core S&amp;P/TSX Capped Composite Index ETF (XIC)</a>. The same two stocks made up 21.76% and 15.36%, respectively, of its <a href="https://www.blackrock.com/ca/investors/en/products/239840/ishares-sptsx-capped-financials-index-etf">iShares S&amp;P/TSX Capped Financials Index ETF (XFN)</a>. In a $100,000 Canadian equity sleeve, moving $20,000 from XIC to XFN removes $2,508 of combined Royal Bank and TD exposure through the sale and adds $7,424 through the purchase. The net increase is $4,916. Royal Bank rises to 10.23% of the sleeve and TD to 7.22%, for 17.46% combined using the unrounded blend.</p>
<div class="hdq-chart">
<div style="width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;background:#fff;border:1px solid #ececec;box-sizing:border-box;">
<div style="background:#f5f5f5;padding:12px 14px;line-height:1.4;">
<span style="font-size:13px;font-weight:700;color:#111111;">Two bank positions after a change in fund weights</span><br>
<span style="font-size:20px;font-weight:700;color:#1a3560;">17.46%</span>
<span style="font-size:13px;color:#4a5568;">+4.92 percentage points</span><br>
<span style="font-size:11px;color:#56585b;">Share of the Canadian equity sleeve</span>
</div>
<div>
<script>
(function() {
  const _cs = document.currentScript;
  const NS = "http://www.w3.org/2000/svg";
  const svg = document.createElementNS(NS, "svg");
  svg.setAttribute("viewBox", "0 0 680 300");
  svg.setAttribute("width", "100%");
  svg.setAttribute("role", "img");
  svg.setAttribute("aria-label", "Two bank positions after a change in fund weights");
  svg.setAttribute("font-family", "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif");
  svg.style.display = "block";

  function el(tag, attrs, txt) {
    const node = document.createElementNS(NS, tag);
    Object.entries(attrs).forEach(([key, value]) => node.setAttribute(key, value));
    if (txt !== undefined) node.textContent = txt;
    svg.appendChild(node);
    return node;
  }

  const rows = [["XIC only", 7.35, 5.19], ["80% XIC / 20% XFN", 10.232, 7.224]];
  const x = n => 55 + n * 28;
  const colors = ["#1a3560", "#8b99af"];
  for (const tick of [0, 5, 10, 15, 20]) {
    el("line", {x1:x(tick), y1:55, x2:x(tick), y2:231, stroke:"#ececec", "stroke-width":1});
    el("text", {x:x(tick), y:256, "text-anchor":"middle", "font-size":22, fill:"#56585b"}, tick + "%");
  }
  rows.forEach(([name, ry, td], i) => {
    const y = 80 + i * 84;
    el("text", {x:x(0), y:y-11, "font-size":24, "font-weight":600, fill:"#111111"}, name);
    el("rect", {x:x(0), y, width:ry*28, height:25, fill:colors[0]});
    el("rect", {x:x(ry), y, width:td*28, height:25, fill:colors[1]});
    if (i === 0) {
      el("text", {x:x(ry+td)+10, y:y+19, "font-size":22, fill:"#1a3560"}, "12.54%");
    } else {
      const end = x(ry+td);
      const pillH = 16;
      el("rect", {x:end+8, y:y+4, width:66, height:pillH, rx:3, fill:"#e8a825"});
      el("text", {x:end+41, y:y+16, "text-anchor":"middle", "font-size":15, "font-weight":700, fill:"#111111"}, "17.46%");
    }
  });
  colors.forEach((fill, i) => {
    const x0 = 55 + i * 105;
    el("rect", {x:x0, y:276, width:16, height:13, fill});
    el("text", {x:x0+22, y:289, "font-size":21, fill:"#4a5568"}, ["RY", "TD"][i]);
  });
  _cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">BlackRock holdings, December 11, 2026; HDQ calculations &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;margin-top:6px;">Look-through weights for Royal Bank (RY) and TD. Totals use the unrounded blend of the reported fund weights.</p>
<h2>What the two bank positions cost at the close</h2>
<p>HDQ applied the change from Friday’s closing prices of $262.36 for Royal Bank and $156.12 for TD to the exposure in each portfolio. The two holdings lowered the value of the all-XIC example by about $233. With the 80/20 blend, they lowered it by about $324. The $91 difference is the incremental price effect of these two stocks alone. It is calculated from the published portfolio weights and the unrounded price changes.</p>
<p>All other holdings can change the relative result. The <a href="https://money.tmx.com/en/canadian-markets">same TMX market summary</a> showed the capped energy index rising 0.54%, even as the Composite fell. Selling one-fifth of the broad fund also cuts exposure to holdings outside financials. A smaller 10% switch would put the two names at 15.00% and add about $46 to their Monday price drag. Monday’s calculation isolates the two stocks and excludes other holdings, distributions, fees, transaction costs and tax. It uses Canadian-dollar stock price changes and does not calculate either ETF’s return or establish which portfolio performed better.</p>',
  '<p>Calculate issuer weights across broad-market funds, sector funds and direct positions before changing the Canadian equity allocation. Compare each issuer’s combined weight with the client’s investment policy and record how the trade will be funded. For a portfolio with a 10% single-issuer review threshold, Royal Bank moves from below it to above it in this example.</p>',
  '',
  '[{"value": "12.54%", "label": "Royal Bank and TD in XIC"}, {"value": "17.46%", "label": "Combined weight after a 20% switch to XFN"}, {"value": "−$91", "label": "Additional one-day price effect from the two stocks per $100,000"}, {"value": "−0.92%", "label": "S&P/TSX Composite price change at the close"}]',
  'thread-185.jpg',
  'Two overlapping sheets illustrate how a sector fund can add to bank positions already held through a broad-market fund.',
  3,
  '2026-12-14T16:39:57',
  'country:canada,theme:portfolio-concentration,theme:canadian-banks',
  0,
  'Research cutoff December 14, 2026, 4:34:28 p.m. Toronto time. BlackRock, XIC and XFN holdings as of December 11, 2026, Royal Bank and TD rows (https://www.blackrock.com/ca/investors/en/products/239837/ishares-sptsx-capped-composite-index-etf; https://www.blackrock.com/ca/investors/en/products/239840/ishares-sptsx-capped-financials-index-etf). TMX Money, December 14 Canadian Markets snapshot updated 4:24 p.m. ET, Canadian equity closing figures and previous closes (https://money.tmx.com/en/canadian-markets). Montréal Exchange, market snapshot updated 4:05 p.m. ET, S&P/TSX Composite (https://www.m-x.ca/en).'
);
