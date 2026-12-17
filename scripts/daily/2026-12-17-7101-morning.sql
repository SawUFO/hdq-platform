-- hdq-cycle: 1
-- kind: article
-- cycle_id: 2026-12-17-7101
-- slot: 0700
-- date: 2026-12-17
-- language: en
-- articles: 3

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/17/c7101-a1-metals-tariffs-aluminum-loader-duty',
  'geo',
  'article',
  'Why U.S. metals duties come to US$50,000 on one US$100,000 entry and US$15,000 on another',
  'Equal customs values can produce very different bills. The next tariff deal could change the rate, the taxable value or the volume eligible for relief.',
  '<p>On illustrative shipments worth US$100,000 each, current U.S. metals rules yield a US$50,000 Section 232 charge on Canadian unwrought aluminum and US$15,000 on a qualifying wheel loader with 40% documented U.S. parts. For Canadian businesses absorbing some of that cost, how a new agreement delivers relief can matter as much as the headline rate.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Canada and the United States are due to resume trade talks after officials discussed possible tariff relief for steel, aluminum and autos. Prime Minister Mark Carney said Wednesday that the two sides had yet to reach an agreement, Reuters reported. For metals businesses, the existing tariff schedule shows how quickly a headline about relief can diverge from what an importer actually pays.</p>
<p>U.S. Customs and Border Protection generally applies the 50% Section 232 tariff to the full customs value of covered Canadian unwrought aluminum (tariff heading 7601). A qualifying Canadian wheel-type front-end shovel loader (8429.51.10) can instead face 25% on part of its value. Under customs codes 9903.82.20 and 9903.82.21, an importer can exclude documented parts produced in the United States, up to 40% of the loader’s total entered value. The loader must qualify for preferential treatment under the Canada–United States–Mexico Agreement. Buying a part from a U.S. distributor does not establish where it was produced.</p>
<p>On two illustrative entries of US$100,000 each, the aluminum duty is US$50,000. The loader duty is US$15,000 with US$40,000 in documented U.S. parts. With 20% U.S. parts, its bill would reach US$20,000. Even with 50% U.S. parts, its bill stays at US$15,000 because the exclusion is capped. At the same 25% rate, a covered loader with no documented exclusion would face US$25,000 in Section 232 duty. The documentation can make a US$10,000 difference before any new agreement. These examples isolate the Section 232 charge. Other duties may also apply.</p>
<h2>Three ways a deal could cut the bill</h2>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #D0D0D0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">The same relief changes two U.S. customs bills differently</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">US$50,000</span>
<span style="font-size:13px;color:#1A3560;">Current aluminum duty</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Section 232 duty (US$)</span>
</div>
<div style="padding:10px 10px 4px;"><script>
(function () {
const _cs = document.currentScript;
const spec = {"height": 340, "rows": [["Current rules", 50000, 15000], ["10-point rate cut", 40000, 9000], ["US$20k off duty base", 40000, 10000], ["25% of value duty-free", 37500, 11250]], "alt": "Current Section 232 duty is 50,000 US dollars for unwrought aluminum and 15,000 for the qualifying loader. In the hypothetical rate, taxable-value and quota cases the aluminum importer saves 10,000, 10,000 and 12,500, respectively. The loader importer saves 6,000, 5,000 and 3,750."};
const ns = "http://www.w3.org/2000/svg";
const navy = "#1A3560", dark = "#4A5568", grey = "#56585B", grid = "#D0D0D0";
const red = "#8A3030", green = "#397955";
const svg = document.createElementNS(ns,"svg");
svg.setAttribute("viewBox","0 0 680 340");
svg.setAttribute("width","100%");
svg.setAttribute("role","img");
svg.setAttribute("aria-label",spec.alt);
svg.setAttribute("font-family","-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif");
function el(tag, attrs, txt) {
  const node = document.createElementNS(ns,tag);
  for (const [key,value] of Object.entries(attrs)) node.setAttribute(key,value);
  if (txt !== undefined) node.textContent = txt;
  svg.appendChild(node);
}
function label(x,y,content,{size=19,fill=dark,anchor="start",weight=400}={}) {
  el("text",{x,y,"font-size":size,fill,"text-anchor":anchor,"font-weight":weight},content);
}
function rect(x,y,width,height,fill,rx=0) { el("rect",{x,y,width,height,fill,rx}); }
function line(x1,y1,x2,y2,stroke=grid,width=0.8) { el("line",{x1,y1,x2,y2,stroke,"stroke-width":width}); }
function dot(cx,cy,fill,r=5) { el("circle",{cx,cy,fill,r}); }
function pill(x,y,content) {
  const width = Math.max(42,content.length * 8 + 15);
  const left = Math.max(12,Math.min(668-width,x-width/2));
  el("rect", {x:left, y, width, height:16, fill:"#E8A825", rx:3});
  label(left+width/2,y+12,content,{size:13,fill:"#111111",anchor:"middle",weight:700});
}
rect(0,0,680,spec.height,"#FFFFFF");

const x = value => 224 + value/125;
function short(value) { return "$"+value/1000+"k"; }
rect(8,46,650,53,"#FCF5F4",3);
for (const tick of [0,10000,20000,30000,40000,50000]) {
  line(x(tick),45,x(tick),278);
  label(x(tick),310,short(tick),{anchor:"middle",size:17,fill:grey});
}
rect(226,13,14,12,red,1);
label(248,25,"Unwrought aluminum",{size:18});
rect(467,13,14,12,navy,1);
label(489,25,"Qualifying loader",{size:18});
spec.rows.forEach(([title,aluminum,loader],i) => {
  const y = 67 + 59*i;
  label(10,y+12,title,{size:18,weight:i === 0 ? 700 : 400});
  rect(x(0),y-13,x(aluminum)-x(0),12,red,2);
  rect(x(0),y+3,x(loader)-x(0),12,navy,2);
  if (i === 0) {
    pill(x(aluminum)-14,y-30,short(aluminum));
  } else {
    label(x(aluminum)+7,y-2,short(aluminum),{size:16});
  }
  label(x(loader)+7,y+15,short(loader),{size:16,fill:navy});
});

_cs.parentNode.appendChild(svg);
})();
</script></div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source: U.S. CBP, CSMS 68253075 and 68855869. HDQ calculations. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:6px;">Each example starts with US$100,000 in entered value. The loader has 40% documented U.S. parts. The three relief designs are independent scenarios.</p>
<p>A ten-percentage-point rate cut saves US$10,000 on the aluminum entry and US$6,000 on the loader, using each existing duty base. A deal that instead removes another US$20,000 from each taxable base saves US$10,000 and US$5,000 respectively. For the loader, that would require new eligibility beyond the existing exclusion. Duty-free treatment for a quarter of otherwise identical shipment value saves US$12,500 and US$3,750 respectively. That last comparison treats relief as an average across entries, with each product receiving its own allocation. Real quotas can distinguish products, entrants and ordering, and can be exhausted.</p>
<h2>Who gets the savings?</h2>
<p>The importer of record accounts for the duty. The sales and delivery terms govern who bears the cost commercially. If a U.S. customer imports on a fixed pre-duty price and has been absorbing the tariff, the customer gets the immediate border saving. A Canadian seller paying the duty under a delivered-price agreement can see a more direct benefit while the selling price holds. A surcharge that falls with the tariff may instead transmit the savings to the buyer. These are contract scenarios, and the article does not estimate realized savings or the share Canadian exporters retain.</p>
<p>That distinction is worth measuring for a sector with significant U.S. exposure. Statistics Canada estimates that U.S. demand supported about C$5.6 billion in Canadian alumina and aluminum production and processing value added in 2024. The document to watch in any deal is the implementing instrument. Its product codes, proof requirements, quota allocation and entry-date rules tell businesses which shipment can benefit. Their contracts tell them where the dollars go.</p>
<h2>Sources</h2>
<ul><li><a href="https://www.reuters.com/markets/us/carney-says-canada-us-will-have-talks-trade-deal-coming-days-2026-12-16/" target="_blank" rel="noopener noreferrer">Reuters, Dec. 16, 2026</a></li><li><a href="https://content.govdelivery.com/accounts/USDHSCBP/bulletins/4117593" target="_blank" rel="noopener noreferrer">U.S. Customs and Border Protection, April 3, 2026, CSMS 68253075</a></li><li><a href="https://www.govinfo.gov/content/pkg/FR-2026-04-09/pdf/2026-06960.pdf#page=17" target="_blank" rel="noopener noreferrer">Proclamation 11021, Annex I, HTSUS 7601, 91 FR 18217</a></li><li><a href="https://content.govdelivery.com/accounts/USDHSCBP/bulletins/41aa83d" target="_blank" rel="noopener noreferrer">U.S. Customs and Border Protection, June 5, 2026, CSMS 68855869</a></li><li><a href="https://www.whitehouse.gov/presidential-actions/2026/06/further-adjusting-the-tariff-regimes-for-imports-of-aluminum-steel-and-copper-into-the-united-states/" target="_blank" rel="noopener noreferrer">White House, Proclamation 11032, June 1, 2026, clause 2(d) and Annex I-C</a></li><li><a href="https://www.whitehouse.gov/wp-content/uploads/2026/06/Annex-I-C.pdf" target="_blank" rel="noopener noreferrer">White House, Proclamation 11032, Annex I-C, HTSUS 8429.51.10</a></li><li><a href="https://www150.statcan.gc.ca/n1/pub/13-605-x/2026001/article/00001-eng.htm" target="_blank" rel="noopener noreferrer">Statistics Canada, Canadian manufacturing exports and U.S. demand, May 2026</a></li></ul>',
  '<p>For a Canadian exporter with tariff exposure, reconcile one representative customs entry with the invoice and parts records. Check the sales contract for who bears the duty and who keeps a saving. Substantiating the full exclusion is worth up to US$10,000 on the example loader.</p>',
  '',
  '[{"value": "US$50,000", "label": "Unwrought aluminum duty in the example"}, {"value": "US$15,000", "label": "Qualifying wheel loader duty in the example"}, {"value": "40%", "label": "Maximum U.S. content excluded for the loader"}]',
  'geo-2026121771011.jpg',
  'Cast aluminum and a steel equipment component illustrate two product groups that can receive different U.S. customs treatment.',
  4,
  '2026-12-17T08:01:10',
  'Canada,tariffs,aluminum,steel,USMCA,customs',
  1,
  'Reuters, Dec. 16, 2026 | https://www.reuters.com/markets/us/carney-says-canada-us-will-have-talks-trade-deal-coming-days-2026-12-16/
U.S. Customs and Border Protection, April 3, 2026, CSMS 68253075 | https://content.govdelivery.com/accounts/USDHSCBP/bulletins/4117593
Proclamation 11021, Annex I, HTSUS 7601, 91 FR 18217 | https://www.govinfo.gov/content/pkg/FR-2026-04-09/pdf/2026-06960.pdf#page=17
U.S. Customs and Border Protection, June 5, 2026, CSMS 68855869 | https://content.govdelivery.com/accounts/USDHSCBP/bulletins/41aa83d
White House, Proclamation 11032, June 1, 2026, clause 2(d) and Annex I-C | https://www.whitehouse.gov/presidential-actions/2026/06/further-adjusting-the-tariff-regimes-for-imports-of-aluminum-steel-and-copper-into-the-united-states/
White House, Proclamation 11032, Annex I-C, HTSUS 8429.51.10 | https://www.whitehouse.gov/wp-content/uploads/2026/06/Annex-I-C.pdf
Statistics Canada, Canadian manufacturing exports and U.S. demand, May 2026 | https://www150.statcan.gc.ca/n1/pub/13-605-x/2026001/article/00001-eng.htm'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/17/c7101-a2-calgary-rental-vacancy-new-builds-population',
  'economy',
  'article',
  'Calgary vacancy hit 10.2% in rentals built in the past five years',
  'The citywide rate was 6.6%. The gap matters for tenants and landlords assessing nearby competition after a record year of apartment construction.',
  '<p>Canada’s temporary-resident population fell by 67,183 in the third quarter, after 138,877 inflows partly offset 206,060 outflows. Calgary’s rental market shows why the national figure is a poor vacancy assumption. Its purpose-built vacancy rate was 6.6%, but buildings completed in the last five years reached 10.2% after a record expansion of rental stock.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Statistics Canada counted a record 206,060 outflows from the non-permanent resident population between July and October. It also counted 138,877 inflows, leaving a net decline of 67,183. The same preliminary release recorded 127,889 new permanent residents and an overall population increase of 61,529. A renter who becomes a permanent resident can change statistical categories while staying in the same apartment. The national outflow number measures a change in population status as well as departures and cannot be read as a count of vacated rentals.</p>
<p>Provincial figures add another check. Ontario’s non-permanent resident population fell 3.4%, British Columbia’s 3.0% and Alberta’s 2.5%. B.C. gained a net 6,025 residents from other provinces, and Alberta gained 4,442. Those are provincial estimates, whereas the rental survey covers individual metropolitan markets. The figures cannot identify who signed or ended a local lease.</p>
<h2>Where there was more room to negotiate</h2>
<p>CMHC reported purpose-built vacancy of 3.6% in both Toronto and Vancouver and 6.6% in Calgary. Its estimates of a balanced market place Toronto within its normal range, Vancouver above its upper bound, and Calgary above its own higher upper bound. Toronto and Vancouver also saw additional condominium apartments enter the rental pool. The two cities’ matching purpose-built vacancy rates therefore describe markets with different starting points and competing supply.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #D0D0D0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">Vacancy rose most in Calgary rentals built from 2015</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">8.9%</span>
<span style="font-size:13px;color:#1A3560;">Built 2015 or later</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Purpose-built apartments</span>
</div>
<div style="padding:10px 10px 4px;"><script>
(function () {
const _cs = document.currentScript;
const spec = {"height": 340, "rows": [["Before 1960", 3.6, 4.3], ["1960\u20131974", 4.8, 3.8], ["1975\u20131989", 3.6, 5.0], ["1990\u20132004", 2.3, 3.5], ["2005\u20132014", 3.9, 3.1], ["2015 or later", 6.0, 8.9]], "alt": "Calgary purpose-built vacancy in 2025 and 2026, by year of construction: before 1960, 3.6 to 4.3%; 1960\u20131974, 4.8 to 3.8%; 1975\u20131989, 3.6 to 5.0%; 1990\u20132004, 2.3 to 3.5%; 2005\u20132014, 3.9 to 3.1%; 2015 or later, 6.0 to 8.9%."};
const ns = "http://www.w3.org/2000/svg";
const navy = "#1A3560", dark = "#4A5568", grey = "#56585B", grid = "#D0D0D0";
const red = "#8A3030", green = "#397955";
const svg = document.createElementNS(ns,"svg");
svg.setAttribute("viewBox","0 0 680 340");
svg.setAttribute("width","100%");
svg.setAttribute("role","img");
svg.setAttribute("aria-label",spec.alt);
svg.setAttribute("font-family","-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif");
function el(tag, attrs, txt) {
  const node = document.createElementNS(ns,tag);
  for (const [key,value] of Object.entries(attrs)) node.setAttribute(key,value);
  if (txt !== undefined) node.textContent = txt;
  svg.appendChild(node);
}
function label(x,y,content,{size=19,fill=dark,anchor="start",weight=400}={}) {
  el("text",{x,y,"font-size":size,fill,"text-anchor":anchor,"font-weight":weight},content);
}
function rect(x,y,width,height,fill,rx=0) { el("rect",{x,y,width,height,fill,rx}); }
function line(x1,y1,x2,y2,stroke=grid,width=0.8) { el("line",{x1,y1,x2,y2,stroke,"stroke-width":width}); }
function dot(cx,cy,fill,r=5) { el("circle",{cx,cy,fill,r}); }
function pill(x,y,content) {
  const width = Math.max(42,content.length * 8 + 15);
  const left = Math.max(12,Math.min(668-width,x-width/2));
  el("rect", {x:left, y, width, height:16, fill:"#E8A825", rx:3});
  label(left+width/2,y+12,content,{size:13,fill:"#111111",anchor:"middle",weight:700});
}
rect(0,0,680,spec.height,"#FFFFFF");

const x = value => 189 + value*47;
const y = i => 72+38*i;
rect(8,y(5)-20,653,37,"#FCF5F4",3);
for (const tick of [0,2,4,6,8,10]) {
  line(x(tick),49,x(tick),294);
  label(x(tick),324,tick+"%",{anchor:"middle",size:17,fill:grey});
}
dot(195,21,navy);
label(209,26,"2025",{size:18});
dot(303,21,red);
label(317,26,"2026 · higher vacancy",{size:18});
dot(535,21,green);
label(549,26,"Lower",{size:18});
spec.rows.forEach(([title,earlier,later],i) => {
  const cy = y(i);
  const colour = later > earlier ? red : green;
  label(10,cy+6,title,{size:19,weight:i===5?700:400});
  line(x(earlier),cy,x(later),cy,colour,1.8);
  dot(x(earlier),cy,navy,5);
  dot(x(later),cy,colour,6);
  if (i===5) pill(x(later),cy-22,later.toFixed(1)+"%");
});

_cs.parentNode.appendChild(svg);
})();
</script></div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source: CMHC 2026 Rental Market Report, Calgary Figure 1. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:6px;">The newer category covers buildings completed in 2015 or later. In the narrower group completed in the past five years, 2026 vacancy reached 10.2%.</p>
<p>Calgary offers a way to test the population explanation within one market. Purpose-built stock grew by 8,012 apartments, or 12.8%, in CMHC’s annual comparison. Vacancy rose from 6.0% to 8.9% among units in buildings completed from 2015 onward and reached 10.2% in the narrower group completed in the last five years. For buildings completed from 2005 to 2014, vacancy fell from 3.9% to 3.1%. The newest group was 3.6 percentage points above the metro rate. Geography complicates the picture: CMHC reported falling downtown vacancy despite additional supply, higher vacancy in newer Northwest buildings and faster leasing for newer units in North Hill and Chinook. The vacancy split points to the importance of competing buildings and the time it takes for new units to fill.</p>
<h2>Start with the unit that will turn over</h2>
<p>In the CMHC survey, Toronto’s average two-bedroom rent on turnover fell C$101 to C$2,446. Vancouver’s moved C$9 lower to C$2,687. Calgary’s turnover average rose C$50 to C$1,886 even as CMHC reported a 1.6% decline for two-bedroom rents in its matched-sample comparison. The measures describe different sets of units. The survey also cautions that incentives may reduce effective rents beyond what reported rents capture.</p>
<p>One month free on a C$2,000 monthly lease lowers first-year rent by C$2,000, or about 8.3%, before any period of vacancy or other cost. For a new building facing nearby openings, that scenario is more informative when tested against lease terms and competing offers at the same price point. The December population release updates the background. The CMHC survey provides a separate picture of actual vacancies and cannot isolate the impact of third-quarter migration on any building.</p>
<h2>Sources</h2>
<ul><li><a href="https://www150.statcan.gc.ca/n1/daily-quotidien/261216/dq261216a-eng.htm" target="_blank" rel="noopener noreferrer">Statistics Canada, preliminary third-quarter population estimates, Dec. 16, 2026</a></li><li><a href="https://www150.statcan.gc.ca/t1/tbl1/en/tv.action?pid=1710004001" target="_blank" rel="noopener noreferrer">Statistics Canada, Table 17-10-0040-01, non-permanent-resident outflow definition</a></li><li><a href="https://www.cmhc-schl.gc.ca/professionals/housing-markets-data-and-research/market-reports/rental-market-reports-major-centres?ap=a1-p1" target="_blank" rel="noopener noreferrer">CMHC, 2026 Rental Market Report, Dec. 8, 2026, national Figures 1 and 2 and Calgary Figure 1</a></li></ul>',
  '<p>For a Calgary rental renewal or purchase, compare effective rents for similar units in the same neighbourhood, including incentives. One month free on a C$2,000 lease works out to roughly C$1,833 a month in year one. In cash-flow projections, account separately for the time the unit may sit empty.</p>',
  '',
  '[{"value": "−67,183", "label": "Net change in Canada’s temporary-resident stock"}, {"value": "+4,442", "label": "Alberta’s net gain from other provinces"}, {"value": "+8,012", "label": "Calgary purpose-built units added in CMHC’s annual comparison"}, {"value": "10.2%", "label": "Vacancy in Calgary buildings completed in the last five years"}]',
  'economy-2026121771012.jpg',
  'An empty apartment illustrates why newly completed rentals can take time to fill.',
  4,
  '2026-12-17T07:59:10',
  'Canada,housing,rentals,population,Calgary',
  1,
  'Statistics Canada, preliminary third-quarter population estimates, Dec. 16, 2026 | https://www150.statcan.gc.ca/n1/daily-quotidien/261216/dq261216a-eng.htm
Statistics Canada, Table 17-10-0040-01, non-permanent-resident outflow definition | https://www150.statcan.gc.ca/t1/tbl1/en/tv.action?pid=1710004001
CMHC, 2026 Rental Market Report, Dec. 8, 2026, national Figures 1 and 2 and Calgary Figure 1 | https://www.cmhc-schl.gc.ca/professionals/housing-markets-data-and-research/market-reports/rental-market-reports-major-centres?ap=a1-p1'
);

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/17/c7101-a3-bank-of-england-february-pay-pricing-test',
  'market',
  'article',
  'The Bank of England’s 5–4 hold puts February pay settlements in focus',
  'Governor Andrew Bailey saw limited evidence that higher energy costs were feeding into other prices and wages. The next vote could turn on whether that changes.',
  '<p>The Bank of England held at 4% by one vote. Direct energy costs explain nearly one percentage point of November’s 1.6-point inflation overshoot, while services inflation held at 3.7%. February’s pay settlements and evidence on how widely firms are raising prices will help determine whether another rate increase is warranted.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>The Bank of England held Bank Rate at 4% Thursday in a five-to-four vote, a month after an eight-to-one decision to raise it by a quarter-point. Governor Andrew Bailey voted to hold. Four colleagues wanted another increase to 4.25%. In the February run-up, the test the minutes point to is whether higher costs are spreading across companies’ pricing decisions and wage settlements.</p>
<p>The December meeting gave both camps evidence to work with. November inflation of 3.6% was 0.3 percentage points below the Bank’s November forecast, with lower energy prices explaining roughly half of the forecast miss. Direct energy costs still accounted for nearly one point of inflation’s 1.6-point overshoot relative to target. Services inflation held at 3.7%, up from 3.4% in August. Bailey cited sticky services prices and stronger activity, alongside less evidence that the energy shock had spread into wages or other prices.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #D0D0D0;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">Energy accounted for most of November’s UK inflation overshoot</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">~1 pp</span>
<span style="font-size:13px;color:#1A3560;">Direct energy contribution</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Year-over-year inflation</span>
</div>
<div style="padding:10px 10px 4px;"><script>
(function () {
const _cs = document.currentScript;
const spec = {"height": 300, "alt": "November UK CPI of 3.6 percent against a 2 percent target. Of the 1.6 percentage points above target, nearly one point reflected the direct contribution of energy and roughly 0.6 points reflected the remainder. Services inflation was 3.7 percent."};
const ns = "http://www.w3.org/2000/svg";
const navy = "#1A3560", dark = "#4A5568", grey = "#56585B", grid = "#D0D0D0";
const red = "#8A3030", green = "#397955";
const svg = document.createElementNS(ns,"svg");
svg.setAttribute("viewBox","0 0 680 300");
svg.setAttribute("width","100%");
svg.setAttribute("role","img");
svg.setAttribute("aria-label",spec.alt);
svg.setAttribute("font-family","-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif");
function el(tag, attrs, txt) {
  const node = document.createElementNS(ns,tag);
  for (const [key,value] of Object.entries(attrs)) node.setAttribute(key,value);
  if (txt !== undefined) node.textContent = txt;
  svg.appendChild(node);
}
function label(x,y,content,{size=19,fill=dark,anchor="start",weight=400}={}) {
  el("text",{x,y,"font-size":size,fill,"text-anchor":anchor,"font-weight":weight},content);
}
function rect(x,y,width,height,fill,rx=0) { el("rect",{x,y,width,height,fill,rx}); }
function line(x1,y1,x2,y2,stroke=grid,width=0.8) { el("line",{x1,y1,x2,y2,stroke,"stroke-width":width}); }
function dot(cx,cy,fill,r=5) { el("circle",{cx,cy,fill,r}); }
function pill(x,y,content) {
  const width = Math.max(42,content.length * 8 + 15);
  const left = Math.max(12,Math.min(668-width,x-width/2));
  el("rect", {x:left, y, width, height:16, fill:"#E8A825", rx:3});
  label(left+width/2,y+12,content,{size:13,fill:"#111111",anchor:"middle",weight:700});
}
rect(0,0,680,spec.height,"#FFFFFF");

const x = value => 91 + value*134;
const highlight = "#FCF5F4";
rect(8,44,652,143,highlight,3);
for (const tick of [0,1,2,3,4]) {
  line(x(tick),76,x(tick),251);
  label(x(tick),283,tick+"%",{anchor:"middle",size:17,fill:grey});
}
label(10,35,"November CPI against the 2% target",{size:19,weight:700});
rect(x(0),94,x(2)-x(0),35,navy,2);
rect(x(2),94,x(2.6)-x(2),35,dark);
rect(x(2.6),94,x(3.6)-x(2.6),35,red,2);
pill(x(3.6),72,"3.6%");
label((x(0)+x(2))/2,117,"2.0% target",{anchor:"middle",fill:"#FFFFFF",size:19});
label((x(2)+x(2.6))/2,117,"~0.6",{anchor:"middle",fill:"#FFFFFF",size:18});
label((x(2.6)+x(3.6))/2,117,"~1.0",{anchor:"middle",fill:"#FFFFFF",size:18});
rect(95,149,12,12,dark,1);
label(115,161,"Other overshoot",{size:18});
rect(360,149,12,12,red,1);
label(380,161,"Direct energy contribution",{size:18});
label(10,207,"Services CPI",{size:19,weight:700});
line(x(0),229,x(3.7),229,navy,1.8);
dot(x(3.7),229,navy,6);
label(x(3.7)+13,235,"3.7%",{size:20,fill:navy,weight:700});

_cs.parentNode.appendChild(svg);
})();
</script></div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Source: Bank of England December 2026 MPC minutes, paragraph 10. ONS November CPI. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;margin-top:6px;">Components are rounded. Services inflation is a separate year-over-year rate for the services basket, shown for comparison.</p>
<h2>What would change the next vote</h2>
<p>The Bank’s business contacts put preliminary average 2027 pay settlements in a 3.2% to 3.6% range, compared with 3.6% for 2026. A firmer reading near the upper end, together with broader price increases outside a few energy-sensitive sectors, would give the committee more evidence of persistence. A weaker reading or increases confined to energy-intensive businesses would leave a thinner case. The range is preliminary and the committee has given no numerical trigger. Megan Greene, who voted to raise rates, flagged the omission of some of the largest firms from the early survey. She pointed to that segment’s large employment share and exposure to the statutory minimum wage. The composition of the final responses could matter as much as where the average lands.</p>
<p>The Bank’s own staff estimated underlying pay growth around 3.5%, while the official private-sector regular earnings series showed 3.0% in the three months to October. The statistics office identified a data construction issue that the Bank said likely understated earnings during 2026. The fuller survey offers a separate check on the official series. It will also matter whether the economy has enough spare capacity to absorb stronger demand without raising prices. Clare Lombardelli, who voted to hike, saw additional risk in that combination of sticky services inflation and stronger activity.</p>
<h2>A small move in gilts leaves the path open</h2>
<p>Reuters reported that the two-year gilt yield moved from 4.67% to 4.64% shortly after the decision. That is a three-basis-point drop at one point on the curve. The Bank’s market survey, which closed Dec. 4, already showed many respondents expected a hike at one of the December or February meetings and less conviction about which. The early gilt quote cannot tell how much of the change came from February expectations or whether longer-dated yields moved for the same reason.</p>
<p>For a Canadian holding UK government bonds through a global fund, a lower gilt yield generally supports the bond price in sterling. An unhedged holding also gains or loses when sterling moves against the Canadian dollar. A currency hedge reduces that second exposure, subject to its terms, while leaving the bond’s sensitivity to UK yields. Canada raised its policy rate to 2.75% on Dec. 9. This morning’s UK vote gives a reason to examine those exposures separately when assessing a fund’s Canadian-dollar return.</p>
<h2>Sources</h2>
<ul><li><a href="https://www.bankofengland.co.uk/monetary-policy-summary-and-minutes/2026/december-2026" target="_blank" rel="noopener noreferrer">Bank of England, December MPC minutes, Dec. 17, 2026, paragraphs 8–18 and members’ views</a></li><li><a href="https://www.bankofengland.co.uk/monetary-policy-summary-and-minutes/2026/november-2026" target="_blank" rel="noopener noreferrer">Bank of England, November MPC minutes, Nov. 5, 2026</a></li><li><a href="https://www.ons.gov.uk/economy/inflationandpriceindices/bulletins/consumerpriceinflation/november2026" target="_blank" rel="noopener noreferrer">Office for National Statistics, November consumer price inflation, Dec. 16, 2026</a></li><li><a href="https://www.reuters.com/world/uk/view-bank-england-surprises-with-decision-leave-rates-hold-2026-12-17/" target="_blank" rel="noopener noreferrer">Reuters, initial UK market reaction, Dec. 17, 2026, 7:22 a.m. ET</a></li><li><a href="https://www.bankofcanada.ca/2026/12/opening-statement-2026-12-09/" target="_blank" rel="noopener noreferrer">Bank of Canada, monetary policy opening statement, Dec. 9, 2026</a></li></ul>',
  '<p>Separate UK interest-rate exposure from sterling exposure when explaining a global bond fund’s Canadian-dollar return. Compare its UK bond duration and hedge ratio, then watch whether the February report shows broader pay and price increases.</p>',
  '',
  '[{"value": "5–4", "label": "December vote to hold Bank Rate at 4%"}, {"value": "3.7%", "label": "November services inflation, unchanged from October"}, {"value": "3.2–3.6%", "label": "Preliminary range for average 2027 pay settlements"}, {"value": "−3 bp", "label": "Initial change in two-year gilt yield reported by Reuters"}]',
  'market-2026121771013.jpg',
  'A residential gas meter illustrates the direct household energy costs in Britain’s inflation debate.',
  4,
  '2026-12-17T07:57:10',
  'Bank of England,United Kingdom,inflation,bonds,sterling',
  1,
  'Bank of England, December MPC minutes, Dec. 17, 2026, paragraphs 8–18 and members’ views | https://www.bankofengland.co.uk/monetary-policy-summary-and-minutes/2026/december-2026
Bank of England, November MPC minutes, Nov. 5, 2026 | https://www.bankofengland.co.uk/monetary-policy-summary-and-minutes/2026/november-2026
Office for National Statistics, November consumer price inflation, Dec. 16, 2026 | https://www.ons.gov.uk/economy/inflationandpriceindices/bulletins/consumerpriceinflation/november2026
Reuters, initial UK market reaction, Dec. 17, 2026, 7:22 a.m. ET | https://www.reuters.com/world/uk/view-bank-england-surprises-with-decision-leave-rates-hold-2026-12-17/
Bank of Canada, monetary policy opening statement, Dec. 9, 2026 | https://www.bankofcanada.ca/2026/12/opening-statement-2026-12-09/'
);
