INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/01/hdq-thread-dec-01-2026',
  'thread',
  'thread',
  'When a Bank Receipt Can Prove You Paid on Time',
  'Canada’s expanded bill-payment rules can preserve the day you paid even when the money arrives later. On a credit card, the date the issuer uses can mean weeks of interest.',
  '<ul>
<li><strong>For Ontario electricity bills, the bank’s recorded date controls.</strong><span> The distribution code uses the customer’s financial institution’s acknowledgment or record.</span></li>
<li><strong>The card’s public agreement applies a different test.</strong><span> PC Financial asks cardholders to get a payment received and applied by the due date. A separate bill-payment agreement can affect the date that actually counts.</span></li>
<li><strong>Banks can trace two dates for a payment routed with a CCIN.</strong><span> Rule H6’s technical specification preserves the customer’s payment date in the remittance when transmission and settlement happen later.</span></li>
<li><strong>One day late can mean 25 days of interest.</strong><span> At 20% a year, the modeled charge on $1,000 is $13.70 if the grace period is lost. The last day alone accounts for $0.55.</span></li>
<li><strong>Ask for the date the issuer used to calculate interest.</strong><span> If the posting date is all you get, ask your bank for a trace, including the route and the original payment date.</span></li>
</ul>',
  '<p>Pay two bills from the same bank account before the cutoff on the day they are due. The bank records both payments that day. The money reaches both billers the next business day. For an Ontario electricity bill, the bank’s recorded date controls. For a credit card, a receipt can start the investigation, but the cardholder agreement and the rules for the payment route can point to different dates. If the later date costs the cardholder the grace period, a delay of one day can trigger interest going back weeks.</p>

<h2>The same bank receipt can produce two outcomes</h2>
<p>Under §2.6.5(b) of the <a href="https://www.oeb.ca/sites/default/files/Distribution_System_Code.pdf#page=40">Ontario Energy Board’s Distribution System Code</a>, a distributor dates an electronic payment by the customer’s financial institution’s acknowledgment or record. <a href="https://www.torontohydro.com/documents/d/guest/conditions-of-service-main-document-as-of-jan-1-2026#page=65">Toronto Hydro’s conditions of service</a> accept bank payments and provide for overdue interest on past-due balances. In this scenario, Toronto Hydro would count the payment on the due date. A confirmation that the bank scheduled a future payment, or a payment that was later rejected, calls for different evidence.</p>
<p>The <a href="https://www.pcfinancial.ca/api/v2/en-CA/assets/pcmc_cha_as_of_feb2018_equpdate.pdf#page=19">PC Financial Mastercard agreement</a> puts the responsibility on the cardholder to get the payment received and applied by the due date. Section 14.2 says the issuer generally applies a payment on the day it receives it during Ontario banking hours, or the next banking day otherwise. On those terms alone, the example card payment would count a day late. The actual result can turn on a separate agreement for the bill-payment route. HDQ could not establish the clearing route or effective date for a specific bank-to-card payment from the public documents.</p>

<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">THE DATE THAT COUNTS</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">+1 day</span>
<span style="font-size:13px;color:#1A3560;">SAME BANK ACKNOWLEDGMENT</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">ILLUSTRATIVE CASE</span>
</div>
<div style="padding:10px 10px 4px;"><script>(function(){

const script = document.currentScript;
const ns = "http://www.w3.org/2000/svg";
function el(tag, attrs, value) {
  const node = document.createElementNS(ns, tag);
  for (const key of Object.keys(attrs)) node.setAttribute(key, attrs[key]);
  if (value !== undefined) node.textContent = value;
  return node;
}
const svg = el("svg", {viewBox:"0 0 680 300",width:"100%",role:"img","aria-label":"The bank acknowledges both payments on the due date. The electricity code uses that date. The card’s public terms point to the next business day, subject to the agreement for the payment route."});
const font = "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif";
function add(tag, attrs, value) { svg.appendChild(el(tag,attrs,value)); }
function line(x1,y1,x2,y2,stroke,width=1,dash) {
  const attrs = {x1,y1,x2,y2,stroke,"stroke-width":width};
  if (dash) attrs["stroke-dasharray"] = dash;
  add("line",attrs);
}
function label(x,y,value,opts={}) {
  add("text",{x,y,fill:"#4A5568","font-family":font,"font-size":15,...opts},value);
}
function dot(x,y,fill,r=5) { add("circle",{cx:x,cy:y,r,fill}); }
function pill(x,y,value) {
  const w = Math.max(31, Math.ceil(value.length * 6.8 + 13));
  const px = Math.min(670-w, Math.max(8,x));
  add("rect",{x:px,y,width:w,height:16,rx:3,fill:"#E8A825"});
  label(px+w/2,y+11.8,value,{"text-anchor":"middle","font-size":11,"font-weight":700,fill:"#161616"});
}

const data = [{"scenario": "hypothetical", "bill": "Toronto Hydro", "acknowledged_day": "0", "received_applied_day": "1", "due_day": "0", "controlling_day_under_cited_text": "0"}, {"scenario": "hypothetical", "bill": "PC Financial Mastercard", "acknowledged_day": "0", "received_applied_day": "1", "due_day": "0", "controlling_day_under_cited_text": "1"}];
const x = day => 315 + 240 * day;
const y = index => 110 + 105 * index;
add("rect",{x:0,y:0,width:680,height:300,fill:"#FFFFFF"});
add("rect",{x:x(0)-10,y:48,width:20,height:202,fill:"#F0F6F0"});
line(x(0),48,x(0),250,"#397955",1,"4 5");
line(x(1),48,x(1),250,"#D0D0D0",1,"4 5");
label(x(0),31,"Due date",{"text-anchor":"middle","font-weight":700});
label(x(1),31,"Next business day",{"text-anchor":"middle","font-weight":700});
data.forEach((row,index) => {
  const pos = y(index);
  const at = x(Number(row.controlling_day_under_cited_text));
  const color = index ? "#8A3030" : "#397955";
  label(16,pos-5,row.bill,{"font-weight":700});
  label(16,pos+17,index ? "Public cardholder terms" : "Ontario distribution code",{fill:"#56585B","font-size":13});
  line(x(0),pos,x(1),pos,"#D0D0D0");
  if (index) line(x(0),pos,x(1),pos,color,1.75);
  dot(x(0),pos,index ? "#4A5568" : color,5);
  dot(x(1),pos,index ? color : "#D0D0D0",index ? 6 : 4);
  pill(at+12,pos-23,index ? "Day +1" : "Day 0");
});
label(x(0),275,"Bank acknowledges",{"text-anchor":"middle",fill:"#56585B","font-size":13});
label(x(1),275,"Biller receives / applies",{"text-anchor":"middle",fill:"#56585B","font-size":13});

script.parentNode.appendChild(svg);
})();</script></div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;">Source: Ontario Energy Board §2.6.5(b); PC Financial agreement §14.2. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">A correctly addressed payment acknowledged before the bank’s cutoff arrives and is applied the next business day in both examples. The comparison uses the public texts. A separate agreement for the payment route could give the card payment the earlier date.</p>

<h2>The bank can trace two different dates</h2>
<p>The revised <a href="https://www.payments.ca/sites/default/files/h6eng.pdf?edition=20261201">Payments Canada Rule H6</a> took effect December 1. It brings electronic bill payments without a corporate creditor identification number (CCIN) into the framework. The bank taking the payment must disclose its processing cutoff and accept the amount presented regardless of the bill’s amount or due date. A confirmation establishes a step in the process. Its significance depends on which date the biller must use.</p>
<p>For a payment exchanged with a CCIN, §6(b)(iv) carries forward the <a href="https://www.payments.ca/sites/default/files/ProposedRevisedFrameworkforBillPayments_Consultation%20Paper_EN.pdf#page=13">requirement to credit the customer as of the rule’s Payment Date</a>. That generally means the day the customer paid through the financial institution, subject to the rule’s extended-hours and bank-machine exceptions. Banks can exchange the payment by the following business day under §26.</p>
<p>HDQ traced that distinction into the <a href="https://www.payments.ca/sites/default/files/h6eng.pdf?edition=20261201#page=36">rule’s technical specification</a>. When a customer pays on one day and the banks send and settle the payment later, the electronic record carries the customer’s earlier date in the individual remittance detail (qualifier 109). The posting date appears separately. The specification also assigns a trace number to the individual payment. That gives a bank investigating a covered payment a way to distinguish the customer’s payment date from the posting date, even if the app displays only one.</p>
<p>For a payment exchanged without a CCIN, Part C of H6 uses a credit through automated funds transfer and a separately delivered remittance. Absent another arrangement, §37 allows the remittance to reach the biller by the next business day after exchange. The <a href="https://www.payments.ca/implementation-changes-payments-canadas-bill-payment-framework">implementation notice</a> describes a guideline encouraging banks to put a comparable payment-date provision in their non-CCIN biller agreements. The requirement in §6(b)(iv) applies to CCIN billers. A non-CCIN biller may still honour the earlier date under its own agreement. The payee name in online banking cannot settle which rule applied to the transaction.</p>

<h2>One day late can mean 25 days of interest</h2>
<p>In the PC Financial agreement, §§12.1–12.2 tie the purchase grace period to paying the full statement balance by the due date. Where the grace period is lost, the calculation can reach back into the preceding statement period for purchases first billed on that statement. Take one $1,000 purchase made 24 days before an ordinary business-day due date, a 20% annual rate and full payment applied the following day. The modeled interest is $13.70 for 25 days. Of that, about $13.15 comes from the first 24 days and $0.55 from the final day. With the grace period intact, the purchase interest in this example is zero. The <a href="https://laws-lois.justice.gc.ca/eng/acts/B-1.01/section-627.34.html">Bank Act</a> also protects timely full payment for purchase interest on covered cards and provides next-business-day treatment for minimum payments when the due date is on a non-business day.</p>

<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4A5568;">IF THE CARD GRACE PERIOD IS LOST</span>
<span style="font-size:20px;font-weight:700;color:#4A5568;">$13.70</span>
<span style="font-size:13px;color:#1A3560;">ILLUSTRATIVE PURCHASE INTEREST</span>
<span style="font-size:11px;color:#56585B;margin-left:auto;">CAD</span>
</div>
<div style="padding:10px 10px 4px;"><script>(function(){

const script = document.currentScript;
const ns = "http://www.w3.org/2000/svg";
function el(tag, attrs, value) {
  const node = document.createElementNS(ns, tag);
  for (const key of Object.keys(attrs)) node.setAttribute(key, attrs[key]);
  if (value !== undefined) node.textContent = value;
  return node;
}
const svg = el("svg", {viewBox:"0 0 680 300",width:"100%",role:"img","aria-label":"Illustrative interest: zero with the grace period, 55 cents for one day of accrual, 13 dollars and 70 cents for 25 days."});
const font = "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif";
function add(tag, attrs, value) { svg.appendChild(el(tag,attrs,value)); }
function line(x1,y1,x2,y2,stroke,width=1,dash) {
  const attrs = {x1,y1,x2,y2,stroke,"stroke-width":width};
  if (dash) attrs["stroke-dasharray"] = dash;
  add("line",attrs);
}
function label(x,y,value,opts={}) {
  add("text",{x,y,fill:"#4A5568","font-family":font,"font-size":15,...opts},value);
}
function dot(x,y,fill,r=5) { add("circle",{cx:x,cy:y,r,fill}); }
function pill(x,y,value) {
  const w = Math.max(31, Math.ceil(value.length * 6.8 + 13));
  const px = Math.min(670-w, Math.max(8,x));
  add("rect",{x:px,y,width:w,height:16,rx:3,fill:"#E8A825"});
  label(px+w/2,y+11.8,value,{"text-anchor":"middle","font-size":11,"font-weight":700,fill:"#161616"});
}

const data = [["Grace period retained", 0, 0.0], ["Final day alone", 1, 0.55], ["Grace period lost", 25, 13.7]];
const x = amount => 246 + 382 * amount / 15;
add("rect",{x:0,y:0,width:680,height:300,fill:"#FFFFFF"});
[0,5,10,15].forEach(value => {
  line(x(value),42,x(value),250,"#D0D0D0",value === 0 ? 1.3 : 0.7);
  label(x(value),273,"$"+value,{"text-anchor":"middle",fill:"#56585B","font-size":13});
});
data.forEach(([name,days,value],index) => {
  const y = 65 + 79 * index;
  const color = ["#397955","#4A5568","#8A3030"][index];
  label(14,y-5,name,{"font-weight":700});
  label(14,y+17,days + (days === 1 ? " day" : " days"),{fill:"#56585B","font-size":13});
  line(x(0),y,x(value),y,color,index === 2 ? 2 : 1.75);
  dot(x(value),y,color,index === 2 ? 6 : 4.5);
  if (index === 2) pill(x(value)-53,y-24,"$"+value.toFixed(2));
  else label(x(value)+13,y+5,"$"+value.toFixed(2),{"font-weight":600,"font-size":13});
});

script.parentNode.appendChild(svg);
})();</script></div>
<div style="font-size:10px;color:#56585B;padding:4px 14px 10px;">Source: HDQ calculation based on §§12.1–12.2 of the PC Financial agreement. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;margin-top:6px;">Assumes one $1,000 purchase at 20% APR over a 365-day year, with no carry-in balance, other transactions or account adjustments. About $13.15 accrues over the first 24 days and $0.55 over the final day. Actual charges depend on the account.</p>

<h2>What to request when interest appears</h2>
<p>Keep the bank’s payment confirmation and the transaction entry showing the date, amount, payee and reference. For the electricity bill, ask which date the distributor used under the code. For the card, ask which date the issuer used to assess interest and whether it recognizes the originating bank’s date on that payment route. If the answer is just a posting date, ask the originating bank to trace the payment, identify the route and check what customer payment date it transmitted or recorded, and whether the funds were returned.</p>
<p>The issuer’s own <a href="https://dis-prod.assetful.loblaw.ca/content/dam/loblaw-companies-limited/creative-assets/pc-financial/documents/preauth_payment_registrationform_en081423.pdf#page=2">pre-authorized debit form</a> provides a useful cross-check. It says an enrolled debit is processed on the due date, while the available credit can take up to seven business days after that date to reflect it. An app’s available-credit display alone therefore cannot establish which date the issuer used for interest.</p>',
  '',
  '',
  '[{"value": "Dec. 1", "label": "Expanded Rule H6 takes effect"}, {"value": "109", "label": "Remittance code for the original payment date in the scenario"}, {"value": "$0.55", "label": "Final day of illustrative interest"}, {"value": "$13.70", "label": "Illustrative interest over 25 days"}]',
  'thread-174.jpg',
  'A phone shows a payment confirmation beside a lit lamp and a bank card.',
  5,
  '2026-12-01T16:28:40',
  'entity:payments-canada,entity:ontario-energy-board,entity:toronto-hydro,entity:pc-financial,theme:bill-payments,theme:consumer-credit',
  0,
  'Payments Canada, implementation notice (Aug. 5, 2025): https://www.payments.ca/implementation-changes-payments-canadas-bill-payment-framework | Payments Canada, Rule H6 (Dec. 1, 2026), §§4(m), 6, 14, 26, 36–37 and Part II §§1.2.6 and 1.3.5: https://www.payments.ca/sites/default/files/h6eng.pdf?edition=20261201 | Payments Canada, consultation paper (2024), existing CCIN value-dating requirements: https://www.payments.ca/sites/default/files/ProposedRevisedFrameworkforBillPayments_Consultation%20Paper_EN.pdf#page=13 | Payments Canada, July 2026 notice on additional CCIN database notices taking effect Dec. 1: https://www.payments.ca/acss-rule-changes-enhance-payment-system-processes | Ontario Energy Board, Distribution System Code, §2.6.5(b): https://www.oeb.ca/sites/default/files/Distribution_System_Code.pdf#page=40 | Toronto Hydro, Conditions of Service (Jan. 1, 2026), §2.4.5: https://www.torontohydro.com/documents/d/guest/conditions-of-service-main-document-as-of-jan-1-2026#page=65 | PC Financial Mastercard Cardholder Agreement, §§12.1–12.2 and 14.2: https://www.pcfinancial.ca/api/v2/en-CA/assets/pcmc_cha_as_of_feb2018_equpdate.pdf | PC Financial, pre-authorized debit authorization, §3: https://dis-prod.assetful.loblaw.ca/content/dam/loblaw-companies-limited/creative-assets/pc-financial/documents/preauth_payment_registrationform_en081423.pdf#page=2 | Bank Act, §627.34(2)–(4): https://laws-lois.justice.gc.ca/eng/acts/B-1.01/section-627.34.html | Research cutoff: 2026-12-01T16:18:08-05:00.'
);
