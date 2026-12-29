-- hdq-cycle: 1
-- kind: article
-- cycle_id: 2026-12-29-7102
-- slot: open
-- date: 2026-12-29
-- language: en
-- articles: 1

INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/29/c7102-a1-tsx-holiday-gap-matched-market-clocks',
  'market',
  'article',
  'Toronto reopened 0.36% lower. Wall Street fell 0.32% over the same holiday window',
  'Canada''s Boxing Day closure made Tuesday''s opening change span a longer interval than Wall Street''s Monday return. Matching the endpoints substantially narrows the apparent difference, without identifying what caused it.',
  '<p>The S&amp;P/TSX Composite reopened at 35,333.32, down 126.93 points from its December 24 close. The S&amp;P 500 fell 0.32% over those same close-to-open endpoints, rather than the 0.16% it lost on Monday alone. On an illustrative C$100,000 holding that tracks the Canadian price index exactly, the Canadian gap represents about C$358; it is not a measured fund loss or evidence of how much Monday''s U.S. trading caused.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Canadian equities returned from their Christmas and Boxing Day closures Tuesday at a lower level. The S&amp;P/TSX Composite opened at 35,333.32, 126.93 points below the December 24 closing level of 35,460.25, a decline of 0.358%. Reuters reported weakness in technology and health care at the opening, but the headline change measures something broader than a new Tuesday-morning shock.</p>
<p>TMX''s holiday timetable closed Toronto at 1 p.m. ET on December 24 and kept it closed on December 25 and 28. U.S. equities also finished a shortened session on Christmas Eve, but traded on Monday. Toronto''s published December 24 closing value therefore remained its last official cash index close while U.S. markets had an additional session to absorb information. The absence of a Canadian cash-index print does not imply that the economic value of the companies in that index stayed fixed.</p>
<h2>Match the endpoints before comparing markets</h2>
<p>The S&amp;P 500 closed at 7,430.93 on December 24, then at 7,418.97 on Monday, a decline of 0.161%. On Tuesday it opened at 7,406.85, down a further 0.163% from Monday''s close. Comparing that opening level with the December 24 close, the cumulative local-currency price decline was 0.324%.</p>
<p>Against Monday alone, the Canadian opening decline appears roughly 0.20 percentage points larger than the U.S. decline. Against the matched holiday window, the difference is only about 0.034 percentage points, or 3.4 basis points. A basis point is one-hundredth of a percentage point. The difference is a comparison of benchmarks, not a measure of Canadian underperformance attributable to any particular event.</p><div class="hdq-chart"><div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;"><div style="background:#f5f5f5;border-bottom:1px solid #D0D0D0;padding:10px 14px;display:flex;align-items:baseline;gap:10px 16px;flex-wrap:wrap;"><span style="font-size:13px;font-weight:700;color:#4A5568;">Holiday returns on comparable clocks</span><span style="font-size:20px;font-weight:700;color:#4A5568;">−0.36%</span><span style="font-size:13px;color:#1A3560;">TSX reopening</span><span style="font-size:11px;color:#56585B;margin-left:auto;">Local-currency price returns</span></div><div style="padding:10px 10px 4px;"><script>
(function(){
 const _cs=document.currentScript; const ns="http://www.w3.org/2000/svg",svg=document.createElementNS(ns,"svg");
 const ink="#4A5568",red="#8A3030",grey="#56585B";
 svg.setAttribute("viewBox","0 0 680 300"); svg.setAttribute("width","100%"); for(const [k,v] of Object.entries({role:"img","aria-label":"Matched Dec. 24 close to Dec. 29 open: TSX minus 0.36%, S&P 500 minus 0.32%; S&P 500 Monday only minus 0.16%. Local-currency price returns.","font-family":"-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif"}))svg.setAttribute(k,v);
 function el(tag,attrs,txt){const e=document.createElementNS(ns,tag);Object.entries(attrs).forEach(([k,v])=>e.setAttribute(k,v));if(txt!==undefined)e.textContent=txt;svg.appendChild(e)}
 function label(x,y,t,a={}){el("text",{x,y,fill:ink,"font-size":17,...a},t)}
 const x=v=>620+v*850;
 const rows=[["S&P/TSX Composite",-0.3579500990545714,80],["S&P 500",-0.32405095997405375,128],["S&P 500",-0.16094889872465545,218]];
 el("rect",{x:0,y:0,width:680,height:300,fill:"#FFFFFF"});
 el("rect",{x:x(-0.4),y:53,width:340,height:100,fill:"#FCF5F4"});
 for(const v of [-0.4,-0.3,-0.2,-0.1,0]){el("line",{x1:x(v),x2:x(v),y1:53,y2:247,stroke:v===0?ink:"#D0D0D0","stroke-width":v===0?1.3:0.7});label(x(v),272,(v===0?"0":v.toFixed(1))+"%",{"text-anchor":"middle","font-size":15,fill:grey})}
 label(12,31,"MATCHED HOLIDAY WINDOW",{"font-size":14,"font-weight":700,fill:"#1A3560"});
 label(12,181,"SHORTER WINDOW: MONDAY ONLY",{"font-size":14,"font-weight":700,fill:"#1A3560"});
 el("line",{x1:12,x2:663,y1:164,y2:164,stroke:"#ECECEC","stroke-width":1});
 rows.forEach(([name,v,y],i)=>{
 label(12,y+6,name,{"font-weight":i===0?700:500});
 el("rect",{x:x(v),y:y-9,width:620-x(v),height:18,fill:red,opacity:i===2?.63:1});
 const value="−"+Math.abs(v).toFixed(2)+"%";
 if(i===0){const w=65,left=x(v)+7;el("rect",{x:left,y:y-26,width:w,height:16,rx:3,fill:"#e8a825"});label(left+w/2,y-14,value,{"font-size":13,"text-anchor":"middle","font-weight":700,fill:"#111111"})}
 else label(x(v)-8,y+5,value,{"text-anchor":"end","font-weight":700,"font-size":15,fill:red});
 });
 _cs.parentNode.appendChild(svg);
})();
</script></div><div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Sources: TMX, Reuters, AP, Investing.com; HDQ calculations. | hdq.ca</div></div></div><p style="font-size:11px;color:#56585B;margin-top:4px;">Matched window: Dec. 24 shortened-session close to Dec. 29 open. Monday-only U.S. return: Dec. 24 close to Dec. 28 close. Index compositions and currencies differ; the comparison is not attribution.</p><h2>What the gap does and does not measure</h2>
<p>The opening prices establish that both broad equity indexes lost value in their own local currencies across the same endpoints. They cannot establish that Monday''s U.S. fall caused a particular fraction of Tuesday''s Canadian move. The two indexes do not own the same companies in the same proportions; Canada has different sector exposures. Company announcements, commodity prices, overnight developments and Canadian trading at the Tuesday open could offset or amplify earlier information.</p>
<p>To isolate those effects would require timestamped constituent-level opening prices and relevant weights, including prices for shares traded in both countries and the corresponding exchange rates. A share listed in Canada and the United States can continue to trade on the U.S. venue when Toronto is closed; its Canadian quotation may then reflect accumulated news at reopening. A U.S.-dollar price also has to be translated into Canadian dollars before making a Canadian-dollar comparison. The ranking is especially fragile: a decline of just 0.034% in the Canadian-dollar value of one U.S. dollar between the endpoints would make the unhedged S&amp;P 500 price return equal to the TSX return in Canadian dollars. This is a calculated break-even, not an observed exchange-rate move. It follows from dividing the TSX growth factor (35,333.32 ÷ 35,460.25) by the U.S. growth factor (7,406.85 ÷ 7,430.93) and subtracting one. The opening index levels by themselves cannot separate those effects, and no verified pre-cutoff sector contribution calculation was available.</p>
<h2>The dollar exposure is conditional</h2>
<p>A hypothetical C$100,000 position that tracked the Canadian price index exactly from the December 24 close to Tuesday''s open would be worth about C$99,642, a decline of C$358. That is a price-index calculation before any fund expenses, distributions, tracking differences or trading costs. A diversified household portfolio that had only 30% of its value in that exact exposure would have a modeled contribution of about C$107 to its change, with the other holdings unspecified. Neither figure is a verified investor statement or a forecast.</p>
<p>The Canadian Securities Administrators distinguish an ETF''s exchange-traded market price from its net asset value (NAV), which is calculated after each trading day''s close. An actual ETF may trade above or below the value of its underlying assets; the bid-ask spread also affects executable prices. A Tuesday opening mark for a Toronto-listed U.S. equity ETF can reflect the underlying U.S. session and currency moves that occurred on Monday, even though the Canadian units did not trade that day. A TSX Composite index point change cannot be substituted for that ETF''s market price or NAV.</p>
<p>That is the limit of the morning comparison. The Canadian opening print is real; the amount of catch-up versus new price discovery remains unmeasured. Today''s analysis uses the opening fields only, not subsequent intraday quotes or volume.</p><h2>Sources</h2><ul><li><a href="https://www.tsx.com/en/news?id=1201&amp;year=2026" target="_blank" rel="noopener noreferrer">TMX Group, December 2, 2026 — Holiday Operating Schedule</a></li><li><a href="https://money.tmx.com/quote/%5ETSX" target="_blank" rel="noopener noreferrer">TMX Money — S&amp;P/TSX Composite, fixed December 29 opening and December 24 previous close</a></li><li><a href="https://www.reuters.com/markets/europe/tsx-futures-slip-investors-weigh-cuba-tensions-2026-12-29/" target="_blank" rel="noopener noreferrer">Reuters, December 29, 2026 — Canadian opening snapshot at 9:30 a.m. ET</a></li><li><a href="https://ca.investing.com/news/stock-market-news/canada-stock-futures-edge-higher-on-christmas-eve-on-bullion-rally-trade-truce-5028972" target="_blank" rel="noopener noreferrer">Investing.com, December 24, 2026 — Toronto close at 1 p.m. ET</a></li><li><a href="https://apnews.com/article/dcbd87ad2f33878336d558458af1d023" target="_blank" rel="noopener noreferrer">Associated Press, December 24, 2026 — U.S. closing index levels</a></li><li><a href="https://apnews.com/article/1ddfc7c05f6a6ae4723282764044f2be" target="_blank" rel="noopener noreferrer">Associated Press, December 28, 2026 — U.S. closing index levels</a></li><li><a href="https://www.reuters.com/business/us-stock-futures-slip-ai-trade-cuba-jitters-persist-yields-jump-2026-12-29/" target="_blank" rel="noopener noreferrer">Reuters, December 29, 2026 — U.S. opening snapshot</a></li><li><a href="https://www.securities-administrators.ca/investor-tools/understanding-your-investments/etf-facts/" target="_blank" rel="noopener noreferrer">Canadian Securities Administrators — ETF Facts, market prices and net asset values</a></li><li><a href="https://www.asc.ca/-/media/ASC-Documents-part-1/Regulatory-Instruments/2025/04/6213998-41-101-CP-Consolidation-Eff-March-3-2025.pdf#page=94" target="_blank" rel="noopener noreferrer">Alberta Securities Commission — 41-101, ETF Facts, 2025</a></li></ul>',
  '<p>For a client asking about a Tuesday opening loss, establish the last common valuation time, the actual equity exposure and whether foreign currency is hedged. Compare the fund’s traded price and subsequent NAV with the appropriate benchmark in the client’s reporting currency. The 3.4-basis-point local-currency gap is too small to establish which market performed better for an unhedged Canadian investor without matching FX quotes.</p>',
  '',
  '[{"value": "−0.36%", "label": "TSX: Dec. 24 close to Dec. 29 open"}, {"value": "−0.32%", "label": "S&P 500: same endpoints, USD"}, {"value": "−0.16%", "label": "S&P 500: Monday only"}, {"value": "−C$358", "label": "Modeled change per C$100,000 of exact TSX exposure"}]',
  'market-2026122971021.jpg',
  'Illustrative trading room with dormant and active workstations, representing the different Canadian and U.S. holiday trading calendars.',
  4,
  '2026-12-29T09:45:47',
  'TSX,S&P 500,market open,Boxing Day,ETF,Canadian dollar',
  1,
  'TMX Group, December 2, 2026 — Holiday Operating Schedule | https://www.tsx.com/en/news?id=1201&year=2026
TMX Money — S&P/TSX Composite, fixed December 29 opening and December 24 previous close | https://money.tmx.com/quote/%5ETSX
Reuters, December 29, 2026 — Canadian opening snapshot at 9:30 a.m. ET | https://www.reuters.com/markets/europe/tsx-futures-slip-investors-weigh-cuba-tensions-2026-12-29/
Investing.com, December 24, 2026 — Toronto close at 1 p.m. ET | https://ca.investing.com/news/stock-market-news/canada-stock-futures-edge-higher-on-christmas-eve-on-bullion-rally-trade-truce-5028972
Associated Press, December 24, 2026 — U.S. closing index levels | https://apnews.com/article/dcbd87ad2f33878336d558458af1d023
Associated Press, December 28, 2026 — U.S. closing index levels | https://apnews.com/article/1ddfc7c05f6a6ae4723282764044f2be
Reuters, December 29, 2026 — U.S. opening snapshot | https://www.reuters.com/business/us-stock-futures-slip-ai-trade-cuba-jitters-persist-yields-jump-2026-12-29/
Canadian Securities Administrators — ETF Facts, market prices and net asset values | https://www.securities-administrators.ca/investor-tools/understanding-your-investments/etf-facts/
Alberta Securities Commission, NI 41-101 companion policy, 2025 consolidated ETF Facts guidance | https://www.asc.ca/-/media/ASC-Documents-part-1/Regulatory-Instruments/2025/04/6213998-41-101-CP-Consolidation-Eff-March-3-2025.pdf#page=94'
);
