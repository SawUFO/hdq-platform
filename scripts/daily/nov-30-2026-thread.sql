INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/11/30/hdq-thread-nov-30-2026',
  'thread',
  'thread',
  'The GST Top-Up Could Erase Canada’s Saving-Rate Drop',
  'In the $3.04 billion CRA scenario, the saving rate rises by 0.08 percentage points entirely because of the pension adjustment. Income left after spending still falls by $300 million.',
  '<ul>
<li><strong>$2.68 billion would erase the reported drop.</strong><span> Removing that amount from both Q2 disposable income and saving would leave the official saving rate flat in Q3.</span></li>
<li><strong>The CRA benchmark is $3.04 billion.</strong><span> Using the full fiscal amount in Q2 would put the saving rate at 2.90%, against 2.97% in Q3. The public household accounts do not isolate the actual Q2 amount.</span></li>
<li><strong>The pension adjustment explains the entire rebound.</strong><span> It adds 0.14 percentage points to the change in the rate in the CRA scenario. The share of disposable income left after spending falls 0.07 points before that adjustment.</span></li>
<li><strong>Disposable income left after spending falls $300 million.</strong><span> Under the CRA benchmark, it goes from $866 million in Q2 to $566 million in Q3, on a seasonally adjusted quarterly basis.</span></li>
<li><strong>The revision helped the top-up clear the threshold.</strong><span> With the August Q2 estimate and the same November Q3 comparison, the amount needed would have been $3.24 billion, above the CRA benchmark.</span></li>
</ul>',
  '<p>Canada’s household saving rate fell from 3.5% in the second quarter to 3.0% in the third. HDQ calculates that removing $2.68 billion of one-time income from the spring quarter would erase the reported decline. If the full $3.04 billion that the Canada Revenue Agency booked for the June GST/HST credit top-up had entered second-quarter disposable income, the saving rate would have edged up from 2.90% to 2.97%.</p>
<p>That apparent rebound comes entirely from the national accounts’ adjustment for pension entitlements. Before that adjustment, households had $300 million less disposable income left after spending in the third quarter, even under the full CRA benchmark. Statistics Canada and RBC Economics identified the transfer’s base effect. The pension adjustment shows why a reversal in the headline rate would still leave less income after spending.</p>
<h2>How much of the June payment would erase the drop?</h2>
<p>Statistics Canada’s November 30 release puts Q2 disposable income at $468.17 billion and net saving at $16.53 billion, after dividing the seasonally adjusted annual rates by four. The Q3 figures are $469.71 billion and $13.97 billion. HDQ removes the assumed transfer from both Q2 income and Q2 saving and holds recorded consumption and the pension adjustment fixed. The transfer would need to account for $2.679 billion of Q2 income to bring the adjusted rate down to Q3’s 2.9746%.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:10px 16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">Canada’s household saving rate</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">$2.68B</span>
<span style="font-size:13px;color:#56585B;">Q2 adjustment for a flat rate</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Q2–Q3 2026</span>
</div>
<div style="padding:8px 10px 2px;">
<script>
(function(){
var _cs = document.currentScript;
var NS = "http://www.w3.org/2000/svg";
function el(tag, attrs, txt) {
  var element = document.createElementNS(NS, tag);
  Object.keys(attrs).forEach(function(key){ element.setAttribute(key, attrs[key]); });
  if (txt !== undefined) element.textContent = txt;
  return element;
}
var svg = el("svg", {viewBox:"0 0 680 300", width:"100%", role:"img", "aria-label":"The published saving rate fell 0.56 percentage points on unrounded figures. At a 2.68 billion dollar Q2 adjustment the change is zero. The CRA fiscal benchmark scenario shows a 0.08 percentage point rise."});
var font = "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif";
function text(x,y,value,opts) {
  svg.appendChild(el("text",Object.assign({x:x,y:y,fill:"#4A5568", "font-size":15, "font-family":font},opts||{}),value));
}
function line(x1,y1,x2,y2,color,width) {
  svg.appendChild(el("line",{x1:x1,y1:y1,x2:x2,y2:y2,stroke:color,"stroke-width":width}));
}
function rect(x,y,width,height,fill,rx) {
  svg.appendChild(el("rect",{x:x,y:y,width:width,height:height,fill:fill,rx:rx||0}));
}
function dot(x,y,color) {
  svg.appendChild(el("circle",{cx:x,cy:y,r:5,fill:color}));
}
function pill(x,y,value) {
  var width=Math.ceil(value.length*7.5)+12;
  var left=Math.max(3,Math.min(677-width,x+9));
  rect(left,y-10,width,16,"#e8a825",3);
  text(left+width/2,y+2,value,{"text-anchor":"middle","font-size":12,"font-weight":700,fill:"#222222"});
}

var rows = [["Published comparison",-0.555282838589],["Break-even adjustment",0],["CRA benchmark scenario",0.075013058198]];
var left=219, right=610, top=48, bottom=218, min=-0.64, max=0.19;
function xp(v){return left+(v-min)/(max-min)*(right-left);}
rect(left,top,xp(0)-left,bottom-top,"#FCF5F4");
rect(xp(0),top,right-xp(0),bottom-top,"#F0F6F0");
[-0.6,-0.4,-0.2,0,0.15].forEach(function(v){
  var x=xp(v);
  line(x,top,x,bottom,v===0?"#4A5568":"#D0D0D0",v===0?1.45:0.6);
  var value=v===0?"0":(v<0?"−":"+")+Math.abs(v).toFixed(v===0.15?2:1);
  text(x,241,value,{"text-anchor":"middle","font-size":13,fill:"#56585B"});
});
rows.forEach(function(row,i){
  var y=79+53*i, v=row[1], zero=xp(0), x=xp(v);
  text(14,y+5,row[0],{"font-weight":i===2?700:500});
  if(v!==0) rect(Math.min(zero,x),y-7,Math.abs(zero-x),14,v<0?"#8A3030":"#397955",1);
  else dot(zero,y,"#4A5568");
  if(i===2) pill(x,y,"+0.08 pp");
  else if(i===0) text(x+8,y-14,"−0.56 pp",{"font-size":13,fill:"#8A3030","font-weight":700});
});
text((left+right)/2,272,"Q3 minus Q2 saving rate (percentage points)",{"text-anchor":"middle","font-size":13,fill:"#56585B"});
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Statistics Canada, 36-10-0112-01, Nov. 30 vintage. CRA financial statements, Note 10. HDQ calculations. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p>Finance Canada put the top-up at $3.1 billion in June. The CRA booked $3.039 billion in the fiscal year ended in March, even though payments began June 5. Statistics Canada identifies the top-up in its account of spring income, but the household tables do not publish it as a separate seasonally adjusted line. About 88% of the CRA benchmark would have to appear in Q2 disposable income to erase the published drop.</p>
<p>The CRA’s pooled credit payments rose by $2.99 billion from January–March to April–June, but the totals include regular payments and provincial components. Federal transfers to households fell by $2.44 billion from Q2 to Q3 in the national accounts, net of other changes, including the start of the recurring Canada Groceries and Essentials Benefit at a 25% higher rate. The two comparisons measure different flows and cannot isolate the amount booked in Q2 household income.</p>
<h2>Pensions explain the whole rebound</h2>
<p>Apply the full $3.039 billion benchmark and Q3 disposable income grows 0.98%, compared with 0.33% as published. Nominal spending still grows faster, at 1.05%. It would take a $3.34 billion Q2 adjustment for income to keep pace with spending, more than either the CRA fiscal amount or the Finance Canada announcement.</p>
<p>The quarterly gap between disposable income and consumption shrinks from $866 million to $566 million under that same benchmark. Its share of disposable income falls by 0.066 percentage points. Meanwhile the adjustment for pension entitlements grows by $785 million, adding 0.141 points to the change in the saving rate. Together the two moves lift the official measure by 0.075 points in the scenario. The pre-pension gap is an accounting residual, not a measure of cash in bank accounts. The national accounts include non-cash items such as imputed rent.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:10px 16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">What moved the saving rate</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">+0.14 pp</span>
<span style="font-size:13px;color:#56585B;">Contribution from pension adjustment</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">Q2–Q3 2026 | CRA scenario</span>
</div>
<div style="padding:8px 10px 2px;">
<script>
(function(){
var _cs = document.currentScript;
var NS = "http://www.w3.org/2000/svg";
function el(tag, attrs, txt) {
  var element = document.createElementNS(NS, tag);
  Object.keys(attrs).forEach(function(key){ element.setAttribute(key, attrs[key]); });
  if (txt !== undefined) element.textContent = txt;
  return element;
}
var svg = el("svg", {viewBox:"0 0 680 300", width:"100%", role:"img", "aria-label":"The pre-pension share falls 0.066 points. The pension adjustment adds 0.141 points. The official rate rises 0.075 points."});
var font = "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif";
function text(x,y,value,opts) {
  svg.appendChild(el("text",Object.assign({x:x,y:y,fill:"#4A5568", "font-size":15, "font-family":font},opts||{}),value));
}
function line(x1,y1,x2,y2,color,width) {
  svg.appendChild(el("line",{x1:x1,y1:y1,x2:x2,y2:y2,stroke:color,"stroke-width":width}));
}
function rect(x,y,width,height,fill,rx) {
  svg.appendChild(el("rect",{x:x,y:y,width:width,height:height,fill:fill,rx:rx||0}));
}
function dot(x,y,color) {
  svg.appendChild(el("circle",{cx:x,cy:y,r:5,fill:color}));
}
function pill(x,y,value) {
  var width=Math.ceil(value.length*7.5)+12;
  var left=Math.max(3,Math.min(677-width,x+9));
  rect(left,y-10,width,16,"#e8a825",3);
  text(left+width/2,y+2,value,{"text-anchor":"middle","font-size":12,"font-weight":700,fill:"#222222"});
}


var items = [["Pre-pension residual", -0.06568262324765309], ["Pension adjustment", 0.14069568144539524], ["Total rate change", 0.07501305819774215]];
var left=207, right=600, top=48, bottom=218;
function xp(value) {return left+(value+0.10)/0.28*(right-left);}
function format(value, digits, positiveSign) {
  return (value<0?"−":value>0&&positiveSign?"+":"")+Math.abs(value).toFixed(digits).replace(".", ".");
}
[-0.10,-0.05,0,0.05,0.10,0.15].forEach(function(value){
  var x=xp(value);
  line(x,top,x,bottom,value===0?"#4A5568":"#D0D0D0",value===0?1.45:0.6);
  text(x,241,value===0?"0":format(value,2,false),{"font-size":13,"text-anchor":"middle",fill:"#56585B"});
});
items.forEach(function(item,index){
  var y=79+53*index, value=item[1], x=xp(value), zero=xp(0);
  var color=index===1?"#1A3560":index===2?"#397955":"#8A3030";
  text(14,y+5,item[0],{"font-weight":index===1?700:500});
  rect(Math.min(x,zero),y-7,Math.abs(x-zero),14,color,1);
  var label=format(value,3,true)+" pp";
  if(index===1) pill(x,y,label);
  else if(index===0) text(x+5,y-13,label,{"font-size":13,fill:color});
  else text(x+9,y+4,label,{"font-size":13,fill:color});
});
text((left+right)/2,272,"Contribution to Q3 change (percentage points)",{"text-anchor":"middle","font-size":13,fill:"#56585B"});
_cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;font-style:italic;">Statistics Canada, table 36-10-0112-01, November 30 release. HDQ calculations. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p>Subsequent revisions to the spring quarter also matter. Hold November’s Q3 figures fixed and substitute the Q2 income and saving figures that Statistics Canada published in August. The transfer needed to erase the decline rises to $3.24 billion, versus $2.68 billion on the revised figures. That comparison isolates the effect of revising the spring baseline. It does not reconstruct a Q3 estimate that existed in August.</p>
<p>Q3 also had a one-off. Statistics Canada cited retroactive Canada Post pay in explaining the rise in transportation and storage wages. In the CRA scenario, removing $363 million from both Q3 disposable income and saving would erase the rate increase. Canada Post’s Q3 report does not isolate a comparable after-tax household amount, so $363 million is a sensitivity threshold.</p>
<p>For advisors, the release gives weaker evidence of a new deterioration than the headline drop suggests. It also gives little basis for assuming that clients had more room to absorb a spending shock. The exercise holds observed spending fixed and cannot tell us what recipients did with the transfer. The distribution of savings and cash buffers still matters more to any particular borrower than the direction of the aggregate rate.</p>',
  '',
  '',
  '[{"value":"$2.68B","label":"Q2 transfer needed to erase the saving-rate decline"},{"value":"$3.04B","label":"Top-up booked in the CRA fiscal accounts"},{"value":"−$300M","label":"Change in income left after spending in the CRA scenario"},{"value":"+0.14 pp","label":"Pension adjustment’s contribution to the change in the rate"}]',
  'thread-173.jpg',
  'Reusable bags of groceries sit in a hatchback’s cargo area.',
  5,
  '2026-11-30T16:31:39',
  'entity:statcan,entity:cra,theme:household-saving,theme:disposable-income,theme:gst-hst-credit,theme:consumer-spending',
  0,
  'Research cutoff: November 30, 2026, 4:26:18 p.m. Toronto time.
Statistics Canada, third-quarter GDP release and Table 5, November 30, 2026. https://www150.statcan.gc.ca/n1/daily-quotidien/261130/dq261130a-eng.htm
Statistics Canada, current and capital accounts for households and for general governments, tables 36-10-0112-01 and 36-10-0118-01, November 30 vintage. https://doi.org/10.25318/3610011201-eng https://doi.org/10.25318/3610011801-eng
Statistics Canada, second-quarter GDP Table 5, August 28, 2026. https://www150.statcan.gc.ca/n1/daily-quotidien/260828/t005a-eng.htm
Statistics Canada, saving concordance and mapping, definition of household net saving and pension entitlements. https://www150.statcan.gc.ca/n1/pub/13-607-x/2016001/1269-eng.htm
Finance Canada, June 5 announcement. https://www.canada.ca/en/department-finance/news/2026/06/canadians-to-begin-receiving-enhanced-canada-groceries-and-essentials-benefit-starting-today.html
Canada Revenue Agency, 2025–26 financial statements, administered activities, Note 10, and GST/HST credit payment statistics for January–March and April–June 2026. https://www.canada.ca/en/revenue-agency/corporate/about-canada-revenue-agency-cra/departmental-performance-reports/2025-26-departmental-results-report/2025-2026-financial-statements/cra-fs-administered-activities.html https://www.canada.ca/en/revenue-agency/services/child-family-benefits/benefits-statistics/goods-services-tax-harmonized-sales-tax-credit-statistics-july-2025-june-2026.html
Canada Post, 2026 third-quarter financial report, p. 9. https://www.canadapost-postescanada.ca/cpc/doc/en/news-and-media/2026_Q3_report_en.pdf
RBC Economics, November 30 GDP release analysis. https://www.rbc.com/en/economics/canadian-analysis/data-flashes/canadian-gdp-growth-slows-in-q3-but-underlying-demand-remains-resilient/'
);
