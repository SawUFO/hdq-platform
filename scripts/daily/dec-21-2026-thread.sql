-- HDQ Daily Thread | 2026-12-21 | Day 191 | en
-- Research cutoff: 2026-12-21T16:54:50-05:00
INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/21/hdq-thread-dec-21-2026',
  'thread',
  'thread',
  'Anthropic fell 4.24% on its Nasdaq-100 debut. Two Canadian ETFs rose.',
  'In a C$100,000 example with 25% in XQQ, the stock accounted for a modeled C$29 drag from Friday’s close, or C$10 from Monday’s open.',
  '<p>Anthropic fell 4.24% on its first day in the Nasdaq-100. A C$100,000 portfolio with 25% in XQQ and 75% in XUS gained about C$277 based on the two ETFs’ closing prices. At the reported 2.78% index-weight estimate, Anthropic alone would have cost about C$29 from Friday’s close or C$10 from Monday’s open through XQQ. The actual fund weight at the start of trading was unverified.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Anthropic slid 4.24% to US$148.50 on Monday, its first session in the Nasdaq-100. Yet the Canadian-listed iShares Nasdaq 100 Index ETF (CAD-Hedged), XQQ, gained 0.33% to C$67.55. XUS, the iShares Core S&amp;P 500 Index ETF, gained 0.26% to C$65.47. A C$100,000 account that began with C$25,000 in XQQ and C$75,000 in XUS would have gained about C$277, using Friday and Monday closing prices and assuming no trades, fees or cash flows. <a href="https://stockanalysis.com/stocks/ant/history/">ANT closes</a> · <a href="https://stockanalysis.com/quote/tsx/XQQ/history/">XQQ closes</a> · <a href="https://stockanalysis.com/quote/tsx/XUS/history/">XUS closes</a></p>
<h2>1. The U.S. House passed the chip-export bill after markets closed</h2>
<p>The U.S. House passed the Export Controls Modernization Act at 4:34 p.m. ET, following Senate passage on Sunday. Presidential signature remained unconfirmed at the cutoff. The next milestone for the chip licensing provisions HDQ covered this morning is enactment. Rules for servicing installed chipmaking equipment follow a separate timetable in the bill. Both markets had already closed when the House voted. <a href="https://clerk.house.gov/Votes/2026382">House Clerk, roll 382</a> · <a href="https://www.govinfo.gov/app/details/BILLS-119s6088es">Senate bill text</a> · <a href="https://apnews.com/article/chips-china-nvidia-export-controls-c9e2cf6aa5d50855eb8328f43faa74f7">Associated Press</a> · <a href="https://hdq.ca/2026/12/21/c7101-a1-chip-export-bill-asml-service-deadlines">HDQ Morning Edition</a></p>
<h2>2. Anthropic’s price swing shrank at the account level</h2>
<p>Nasdaq added Anthropic before Monday’s open under its Fast Entry rule. Index membership gives funds that track the benchmark a reason to hold the stock. The size of that position depends on the weight the index assigns. Under Nasdaq’s low-float methodology, the market value used for weighting can be capped at three times the value of publicly tradable shares, with other index weighting rules still applying. That matters for a newly listed company whose total market value can dwarf the value of shares available to trade. <a href="https://www.nasdaq.com/press-release/nasdaq-announces-annual-reconstitution-nasdaq-100-indexr-2026-12-12">Nasdaq announcement</a> · <a href="https://beta.indexes.nasdaq.com/docs/methodology_NDX.pdf">Nasdaq methodology</a></p>
<p>Reuters cited a 2.78% initial index-weight estimate from J.P. Morgan. At that assumed weight, a C$25,000 XQQ allocation represents C$695 in Anthropic exposure through the fund, or about 0.70% of the account. Applying the move from Friday’s US$155.07 close to Monday’s US$148.50 close gives a modeled C$29 drag. At the stock’s US$136.66 session low, the same calculation gives about C$83. For the same C$695 exposure measured instead from Monday’s US$150.56 opening price, the stock fell 1.37% to the close, implying a drag of about C$10. At a hypothetical 1% fund weight, the Friday-to-Monday drag would be about C$11. Both the timestamp and the weight matter when estimating what the stock contributed. <a href="https://www.reuters.com/business/anthropic-poised-fall-first-day-nasdaq-100-index-driven-support-put-test-2026-12-21/">Reuters estimate</a> · <a href="https://stockanalysis.com/stocks/ant/history/">ANT price history</a></p>
<div class="hdq-chart">
<div style="background:#ffffff;border:1px solid #d0d0d0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;letter-spacing:0.02em;">ANTHROPIC’S ESTIMATED DRAG</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">−C$29</span>
<span style="font-size:13px;color:#8a3030;">FRIDAY TO MONDAY CLOSE · 25% IN XQQ</span>
<span style="font-size:11px;color:#8b99af;margin-left:auto;">PER C$100,000 · DEC. 21, 2026</span>
</div>
<div style="padding:12px 14px 8px;">
<script>
(function () {
  const _cs = document.currentScript;
  const ns = "http://www.w3.org/2000/svg";
  const font = "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif";
  const colors = {red:"#8A3030", pale:"#FCF5F4", dark:"#4A5568", grey:"#56585B", grid:"#D0D0D0", white:"#FFFFFF"};
  function el(tag, attrs, txt) {
    const node = document.createElementNS(ns, tag);
    for (const [name, value] of Object.entries(attrs)) node.setAttribute(name, value);
    if (txt !== undefined) node.textContent = txt;
    return node;
  }
  const svg = el("svg", {role:"img", "aria-label":"Estimated Anthropic drag per C$100,000. Measured from Friday’s close. With 25% in XQQ, C$83 at the stock’s low and C$29 at the close. With 100% in XQQ, C$330 at the low and C$118 at the close."});
  svg.setAttribute("viewBox","0 0 680 300");
  svg.setAttribute("width","100%");
  const add = (tag, attrs, label) => svg.appendChild(el(tag, attrs, label));
  const label = (x, y, text, attrs = {}) => add("text", {x, y, fill:colors.grey, "font-family":font, "font-size":16, ...attrs}, text);
  const x = (value) => 143 + ((value + 350) / 350) * 487;
  const money = value => value ? "−" + Math.abs(Math.round(value)) : "0";
  add("rect", {x:0,y:0,width:680,height:300,fill:colors.white});
  add("rect", {x:143,y:59,width:487,height:152,fill:colors.pale,opacity:0.70});
  [-350,-250,-150,-50,0].forEach(value => {
    const px = x(value);
    add("line", {x1:px,x2:px,y1:58,y2:211,stroke:value === 0 ? colors.dark : colors.grid,"stroke-width":value === 0 ? 1.25 : 0.75});
    label(px,238,money(value), {"text-anchor":"middle"});
  });
  const comparison = [
    {name:"25% in XQQ", low:-82.5108, close:-29.4457, y:98, primary:true},
    {name:"100% in XQQ",low:-330.0432,close:-117.7829,y:172,primary:false}
  ];
  comparison.forEach(row => {
    const low = x(row.low);
    const close = x(row.close);
    label(132,row.y+5,row.name,{"text-anchor":"end","font-weight":700,fill:colors.dark});
    add("line",{x1:low,x2:close,y1:row.y,y2:row.y,stroke:colors.red,"stroke-width":1.8});
    add("circle",{cx:low,cy:row.y,r:5,fill:colors.white,stroke:colors.red,"stroke-width":1.6});
    add("circle",{cx:close,cy:row.y,r:5,fill:colors.red});
    label(low,row.y-12,money(row.low),{"text-anchor":"middle",fill:colors.red});
    if (row.primary) {
      const clamped = Math.min(622,Math.max(171,close));
      svg.appendChild(el("rect", {x:clamped-24,y:row.y-27,width:48,height:16,rx:3,fill:"#e8a825"}));
      label(clamped,row.y-15,money(row.close),{"text-anchor":"middle","font-size":13,"font-weight":700,fill:"#111111"});
    } else {
      label(close,row.y-12,money(row.close),{"text-anchor":"middle","font-weight":700,fill:colors.red});
    }
  });
  add("circle",{cx:154,cy:272,r:4.5,fill:colors.white,stroke:colors.red,"stroke-width":1.5});
  label(167,278,"At ANT’s session low");
  add("circle",{cx:362,cy:272,r:4.5,fill:colors.red});
  label(375,278,"At ANT’s close");
  label(630,278,"C$",{"text-anchor":"end",fill:colors.dark,"font-weight":700});
  _cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;font-size:10px;color:#56585b;padding:4px 14px 10px;font-style:italic;">Sources: Stock Analysis regular-session ANT prices; J.P. Morgan estimate via Reuters; HDQ calculations. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585b;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Both scenarios use an assumed 2.78% ANT weight in XQQ and measure ANT’s price changes from Friday’s close. The low is the stock’s Monday session low. The dots show modeled contributions from the stock alone.</p>
<p>XQQ tracks a CAD-hedged version of the Nasdaq-100. XUS tracks the S&amp;P 500. The estimated contribution isolates XQQ’s exposure to the stock under the stated weight assumption; the C$277 example uses the quoted prices of both ETFs and includes everything those prices reflect. Complete dated positions for both funds and any underlying holdings were unavailable at the cutoff. That leaves the actual opening weight, the timing of any purchases, and any additional exposure through the second fund unverified. A currency hedge targets exchange-rate swings. The stock’s own price movement still matters. <a href="https://www.blackrock.com/ca/investors/en/products/239698/ishares-nasdaq-100-index-etf-cadhedged-fund">XQQ benchmark</a> · <a href="https://www.blackrock.com/ca/investors/en/products/251422/ishares-sp-500-index-etf">XUS benchmark</a></p>
<h2>3. The TSX gained as energy and industrial shares led</h2>
<p>The S&amp;P/TSX Composite closed at 34,956.56, up 177.25 points or 0.51%. In the U.S., the S&amp;P 500 rose 0.66% to 7,349.16, the Nasdaq Composite rose 0.52% to 25,017.28 and the Dow rose 0.45% to 49,799.83. The expiring January WTI contract settled at US$81.94 a barrel, while the more active February contract settled at US$81.64. February Brent settled at US$90.61. Those are contract prices. The price a Canadian producer receives also depends on the grade, location and its individual sales arrangements. <a href="https://www.reuters.com/markets/europe/tsx-futures-inch-up-strength-base-metals-2026-12-21/">Reuters TSX close</a> · <a href="https://apnews.com/article/716b4025c51d5d07e58a6dbe9dd2dd18">AP U.S. closes</a> · <a href="https://www.reuters.com/business/energy/oil-prices-rise-supply-worries-stoked-by-middle-east-attacks-2026-12-21/">Reuters oil settlements</a></p>
<h2>4. The Canadian dollar firmed ahead of Wednesday’s U.S. inflation release</h2>
<p>The Bank of Canada’s indicative daily average moved to C$1.4394 per US$1 from C$1.4426 on Friday. The release provides a daily average; it is a different measure from a 4 p.m. spot quote. The U.S. Bureau of Economic Analysis scheduled its November Personal Income and Outlays release, which includes its PCE inflation measures, and its third estimate of third-quarter GDP for Wednesday at 8:30 a.m. ET. <a href="https://www.bankofcanada.ca/rates/daily-digest/">Bank of Canada rates</a> · <a href="https://www.bea.gov/news/schedule?full=1">BEA calendar</a></p>',
  '<p>When a client asks how much Anthropic they own, multiply the dated weight of ANT in each fund by the fund’s share of the account. Use the underlying fund’s holdings if a Canadian ETF holds a U.S. ETF, and add any direct shares separately. Use weights and prices from matching dates when explaining a day’s gain or loss.</p>',
  '',
  '[{"value":"−4.24%","label":"Anthropic at the close"},{"value":"−C$29","label":"Estimated ANT drag per C$100,000 with 25% in XQQ"},{"value":"+C$277","label":"Price gain in the 25% XQQ / 75% XUS example"},{"value":"+0.51%","label":"S&P/TSX Composite close"}]',
  'thread-191.jpg',
  'An illustrative calibration weight on a precision balance represents how a single stock’s weight determines its effect on a portfolio.',
  4,
  '2026-12-21T16:54:50',
  'Anthropic,Nasdaq-100,XQQ,XUS,ETFs,TSX,oil,semiconductors',
  0,
  'Reporting cutoff: December 21, 2026, 4:54:50 p.m. ET. Nasdaq, Dec. 11 reconstitution announcement. House Clerk, Dec. 21 floor actions, 16:34:24 ET, roll 382; GovInfo, S. 6088, Dec. 20 engrossed Senate text; AP, Dec. 21 chip export bill. BlackRock Canada, XQQ and XUS fund objectives and benchmarks; Nasdaq, Nasdaq-100 index methodology. Reuters, Dec. 21 J.P. Morgan weight estimate; Stock Analysis, Dec. 18 and 21 ANT, XQQ and XUS regular session price history. Reuters, Dec. 21 TSX close and crude settlement dispatches; AP, Dec. 21 U.S. closing index levels. Bank of Canada, Dec. 18 and Dec. 21 indicative daily exchange rates; BEA, 2026 release calendar. HDQ calculations.'
);
