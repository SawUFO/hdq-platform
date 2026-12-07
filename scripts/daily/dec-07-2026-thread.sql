INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/07/hdq-thread-dec-07-2026',
  'thread',
  'thread',
  'Thomson Reuters Is Buying Qive. Brazil’s Tax Ledger Will Test the Deal.',
  'Qive can clear a supplier payment faster. A December decree shows why the buyer’s tax credit can still wait, even after the supplier pays its own tax.',
  '<p>Qive can help a buyer resolve a supplier payment hold. Whether that releases a Brazilian federal tax credit depends on how the tax is settled. In HDQ’s example, a one-month delay in clearing the tax on the invoice doubles February’s net CBS payment from R$10,000 to R$20,000, with the same total over two months. That makes the tax authority’s record the test of what Qive adds for Thomson Reuters customers.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>Thomson Reuters already sells software in Brazil that captures a supplier’s electronic invoice, checks it against a purchase order and posts it to the buyer’s accounting system. The Canadian company’s agreement to buy Qive, announced Monday, reaches further into accounts payable. Qive can flag a payment slip issued under a different company tax ID from the invoice and later match the bank receipt to the slip. That gives a buyer a way to catch a questionable payment before it goes out. Whether fixing the mismatch sooner also frees up a tax credit depends on which Brazilian credit rule is in force.</p>

<p>HDQ traced one ordinary goods purchase between businesses under Brazil’s regular tax regime through the two credit rules. Assume the goods have arrived and the supplier’s electronic invoice, known as an NF-e, is valid and states the correct tax. The supplier’s payment slip, or <em>boleto</em>, carries a different issuer ID. There may be a valid explanation. Accounts payable holds the transfer while it checks. The invoice itself needs no correction.</p>

<h2>What Qive adds after the purchase order matches</h2>
<p><a href="https://www.thomsonreuters.com.br/pt/produtos/onesource-dfe.html">ONESOURCE DF-e Governance</a> already describes capturing official invoices, validating them against purchase orders, tracking pending items and posting goods receipts and invoices into SAP. <a href="https://www.thomsonreuters.com.br/pt/produtos/onesource-tax-one.html">Tax One</a> already includes fiscal reconciliation and assessment of the new federal CBS and the separate state and municipal IBS. The overlap matters for a customer that has already configured those tools or built equivalent controls into its own enterprise resource planning system.</p>

<p>Qive’s <a href="https://ajuda.qive.com.br/pt-BR/articles/17312193-gestao-de-pagamentos-o-que-e-e-como-ele-ajuda-o-seu-contas-a-pagar">October payments documentation</a> shows what it adds to the workflow Thomson Reuters describes publicly. Qive can flag different root tax IDs on the invoice and the payment slip, associate bank receipts with payment slips, and use a bank’s returned batch file to update payment status. Its <a href="https://ajuda.qive.com.br/pt-BR/articles/14039712-gestao-de-pagamentos-fluxo-de-aprovacao-de-pagamentos">August approval guide</a> describes an optional approval step with a record of who rejected, approved or resubmitted a payable. Those controls could save a handoff between the receiving team and accounts payable. A customer whose ERP already links the slip, approval and receipt would need to see where the combined product removes duplicate work.</p>

<h2>The same hold can have two different tax results</h2>
<p>Article 48 of <a href="https://www2.camara.leg.br/legin/fed/leicom/2025/leicomplementar-214-16-janeiro-2025-796905-normaatualizada-pl.html">Complementary Law 214</a> waives the tax-debt discharge condition if neither of two mechanisms has been implemented. One is split payment, under which the tax can be collected at settlement. The other allows the buyer to remit the tax in specified circumstances. In the example, with Article 48 in effect and the tax correctly shown on an otherwise eligible February invoice, the hold on the supplier transfer alone leaves the credit in February. If the tax amount on the electronic invoice were wrong, resolving the payment-slip mismatch would leave the fiscal document problem open.</p>

<p>Under Article 47’s general rule, the same buyer needs a valid fiscal document and discharge of the corresponding tax debt. The payment date can matter when the tax is collected at settlement. The law also allows other forms of discharge, including the supplier using its own tax credits or paying the authority. A Qive status showing that a boleto was paid records a step in the buyer’s workflow. The <a href="https://www2.camara.leg.br/legin/fed/decret/2026/decreto-12955-29-abril-2026-799019-normaatualizada-pe.html">CBS regulation</a> bases the federal assisted assessment on fiscal documents, information about tax-debt discharge and other relevant information. The critical check is whether the authority recognizes the linked discharge and records the corresponding credit.</p>

<p>Suppose the otherwise eligible invoice carries R$10,000 of CBS, and the buyer has R$20,000 of CBS debits before credits in each assessment period. Assume no other credits and enough debits to use the full credit in either month. If Article 47 governs and the mismatch pushes full linked tax discharge from February into March, net CBS for February rises from R$10,000 to R$20,000. March falls from R$20,000 to R$10,000. Two-month net CBS stays at R$30,000. Where Article 48 applies, holding the payment into March leaves the February credit in place on the stated facts. Paying the supplier sooner to trigger discharge can also pull forward the supplier cash outflow. A buyer measuring the benefit needs to track both cash movements. The amounts illustrate timing using a stipulated invoice tax amount. They do not estimate a rollout date, a company’s tax rate or the value of the deal.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:system-ui,sans-serif;">
<div style="display:flex;align-items:baseline;gap:10px;flex-wrap:wrap;padding:11px 14px;color:#4A5568;border-bottom:1px solid #ECECEC;"><span style="font-size:12px;font-weight:750">WHEN THE BUYER CAN USE THE CREDIT</span><span style="font-size:19px;font-weight:750">R$10,000</span><span style="font-size:11px;font-weight:650;color:#1A3560">FEDERAL CBS</span><span style="font-size:10px;color:#56585B;margin-left:auto">ILLUSTRATIVE PURCHASE</span></div>
<div><script>(function(){
const script = document.currentScript;
const ns = ''http://www.w3.org/2000/svg'';
const svg = document.createElementNS(ns, ''svg'');
const attr = (node, values) => Object.entries(values).forEach(([name, value]) => node.setAttribute(name, value));
attr(svg, {viewBox:''0 0 680 300'',width:''100%'',role:''img'',''aria-label'':''Hypothetical purchase. By the February assessment the buyer has ten thousand Brazilian reais of usable credit under Article 48, or under Article 47 if the tax debt is discharged in February. An Article 47 March discharge leaves zero usable credit in February and ten thousand by the March assessment.''});
svg.style.display = ''block'';
svg.style.fontFamily = ''system-ui, sans-serif'';
function mark(tag, attrs, content) {
  const node = document.createElementNS(ns,tag);
  attr(node, attrs);
  if (content !== undefined) node.textContent = content;
  svg.appendChild(node);
}
function label(x,y,txt,extra={}) {
  mark(''text'',{x,y,fill:''#4A5568'',''font-size'':17,...extra},txt);
}
function line(x1,y1,x2,y2,extra={}) {
  mark(''line'',{x1,y1,x2,y2,stroke:''#D0D0D0'',''stroke-width'':1,...extra});
}
const values = [[10000, 10000], [10000, 10000], [0, 10000]];
const early = values[0];
const late = values[2];
const x = [220,483];
const y = amount => 181 - Math.round(amount * 0.0116);
mark(''rect'',{width:680,height:300,fill:''#FFFFFF''});
label(22,28,''Cumulative usable credit (R$)'',{''font-size'':19,''font-weight'':700});
[0,5000,10000].forEach(amount => {
  line(109,y(amount),635,y(amount));
  label(96,y(amount)+6,amount.toLocaleString(''en-CA''),{''text-anchor'':''end'',fill:''#56585B''});
});
mark(''rect'',{x:x[0],y:y(10000),width:x[1]-x[0],height:y(0)-y(10000),fill:''#FCF5F4'',opacity:.68});
[0,5000,10000].forEach(amount => line(109,y(amount),635,y(amount),{opacity:.6}));
x.forEach(position => line(position,y(10000),position,y(0),{''stroke-dasharray'':''3 5''}));
const linePath = points => ''M '' + x[0] + '' '' + y(points[0]) + '' H '' + x[1] + '' V '' + y(points[1]);
mark(''path'',{d:linePath(early),fill:''none'',stroke:''#1A3560'',''stroke-width'':1.8});
mark(''path'',{d:linePath(late),fill:''none'',stroke:''#8A3030'',''stroke-width'':1.8,''stroke-dasharray'':''6 4''});
mark(''circle'',{cx:x[0],cy:y(early[0]),r:4,fill:''#1A3560''});
mark(''circle'',{cx:x[0],cy:y(late[0]),r:4,fill:''#8A3030''});
mark(''circle'',{cx:x[1],cy:y(late[1]),r:4,fill:''#4A5568''});
const pillText = ''R$'' + early[0].toLocaleString(''en-CA'');
const pillWidth = Math.max(60,pillText.length * 7.5 + 15);
const pillLeft = Math.min(657-pillWidth,Math.max(20,x[0]-pillWidth/2));
mark(''rect'',{x:pillLeft,y:y(early[0])-23,width:pillWidth,height:16,rx:5,fill:''#E8A825''});
label(pillLeft+pillWidth/2,y(early[0])-11,pillText,{''text-anchor'':''middle'',''font-size'':12,''font-weight'':750,fill:''#202124''});
label(350,119,''One assessment period'',{''text-anchor'':''middle'',''font-size'':18,''font-weight'':700});
label(x[0],210,''February close'',{''text-anchor'':''middle''});
label(x[1],210,''March close'',{''text-anchor'':''middle''});
line(86,241,119,241,{stroke:''#1A3560'',''stroke-width'':1.8});
label(132,247,''Art. 48 applies, or Art. 47 with February discharge'');
line(86,269,119,269,{stroke:''#8A3030'',''stroke-width'':1.8,''stroke-dasharray'':''6 4''});
label(132,275,''Art. 47 with March discharge'');
script.parentNode.appendChild(svg);
})();</script></div>
<div style="padding:4px 14px 10px;color:#56585B;font-size:11px;font-style:italic">Source: HDQ scenario based on Brazil’s Complementary Law 214, arts. 43–48. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>


<h2>A supplier can pay its tax while the buyer’s credit waits</h2>
<p>The <a href="https://www2.camara.leg.br/legin/fed/decret/2026/decreto-12955-29-abril-2026-799019-normaatualizada-pe.html">December 2 amendment to the CBS decree</a> makes a distinction a payment dashboard can miss. When a supplier offsets CBS against its own credits or pays its own CBS, Article 26 allocates the amount to outstanding liabilities within the assessment period. Earlier due dates come first. For liabilities due on the same date, the authority uses the order in which its system received the fiscal documents, on Brasília time. Split payment and qualifying remittance by the buyer are tied to the specific transaction.</p>
<p>Consider two eligible invoices from the same supplier, each carrying R$10,000 of CBS and due on the same tax date. The authority receives the other customer’s invoice first. If the supplier has only R$10,000 to apply through a general CBS payment, that amount clears the first invoice in this example. Our buyer could have paid its supplier and still have R$10,000 of CBS awaiting discharge on its invoice. If instead R$10,000 is collected through split payment on our buyer’s transaction, that collection is tied to our buyer’s invoice. This comparison assumes Article 47 governs, the invoices are the only liabilities in the allocation, and no other discharge occurs.</p>
<p>There is a way to test the difference. In November, <a href="https://www.gov.br/receitafederal/pt-br/assuntos/noticias/2026/novembro/receita-federal-libera-acesso-as-novas-apis-de-apuracao-da-cbs">Receita Federal described</a> how taxpayers and authorized representatives could query the same federal data used in the assisted assessment in test and beta environments. The <a href="https://docs.receitafederal.gov.br/apuracao-cbs/credito.html">credit specification</a> identifies the fiscal document and separates credit already released from credit still pending. A buyer evaluating Qive can ask for a demonstration tied to one invoice key, with three timestamps or dated records: settlement with the supplier, recognition of the corresponding tax discharge where required, and the period in which the credit became usable. A successful beta demonstration establishes that the records can be reconciled. Live cash savings require the same result under the rules in force.</p>

<h2>What buyers can ask to see</h2>
<p>The Brazilian tax authority described its October split-payment integration phase as a <a href="https://www.gov.br/receitafederal/pt-br/assuntos/noticias/2026/setembro/comunicado-5/">controlled payment-provider test</a> without definitive processing of real transactions. The <a href="https://dfe-portal.svrs.rs.gov.br/Nfe/Busca?palavraschave=split+payment">December 2 NF-e technical revision</a> scheduled the invoice-to-payment linking changes for December 14, according to the <a href="https://www.nfe.fazenda.gov.br/portal/informe.aspx?AspxAutoDetectCookieSupport=1&amp;Informe=mFp7mF5AR24%3D&amp;ehCTG=false">NF-e portal’s production schedule</a>. That milestone concerns technical fields and an event used to link the payment to the invoice. It supplies no live collection date by itself. HDQ found no dated notice establishing live split payment or buyer remittance for the ordinary purchase modelled here by its December 7 cutoff. <a href="https://www.gov.br/sped/pt-br/assuntos/documentos-fiscais/dere/atos-conjuntos/ato%20conjunto%207/@@display-file/file">Joint Act No. 7</a> sets March 1 electronic-document start dates for specified services, including some supplied or intermediated through digital platforms. Those dates concern a different transaction from the goods purchase in this example.</p>

<p><a href="https://www.thomsonreuters.com/en/press-releases/2026/december/thomson-reuters-signs-agreement-to-acquire-brazilian-e-invoicing-platform-qive">Thomson Reuters</a> expects the deal to close in the first quarter of 2027, subject to customary regulatory approvals. It says Qive connects more than 220,000 companies and processes more than two billion documents a year. The announcement leaves the purchase price, paying-customer count and combined product release date undisclosed. For customers whose ERP already links the slip, approval and receipt, the test is whether Qive and ONESOURCE can close a payment exception faster and then reconcile that invoice to the authority’s record. For investors, those are two distinct milestones. The first demonstrates workflow integration. The second is where a treasury benefit could show up.</p>',
  '<p>When assessing Thomson Reuters’ acquisition, ask for evidence that the combined product links three dated records for the same invoice: settlement with the supplier, clearance of the corresponding tax where required, and the period when the credit became usable. A beta demonstration can show reconciliation. Evidence of a working-capital benefit requires the same result under live rules, taking account of any supplier cash paid earlier.</p>',
  '',
  '[{"value": "A cleared payment can leave a credit pending.", "label": "Under Article 47, a general supplier tax payment can clear another invoice first. Split payment and qualifying buyer remittance are tied to the buyer’s own invoice."}, {"value": "A one-month delay can double February’s net CBS.", "label": "In HDQ’s example, February rises to R$20,000 from R$10,000 and the two-month total stays at R$30,000. Where Article 48 applies, the valid invoice can support the February credit while the supplier payment is on hold."}, {"value": "The tax ledger gives buyers a test.", "label": "Brazil’s federal tax authority distinguishes usable credits from pending amounts in its test and beta data. Buyers can check whether a combined product reconciles those entries to their own invoice."}]',
  'thread-179.jpg',
  'Illustrative photograph of a payment receipt being checked against a supplier slip, a step that Qive can link to an electronic invoice.',
  6,
  '2026-12-07T17:55:57',
  'entity:thomson-reuters,entity:qive,theme:brazil-tax-reform,theme:accounts-payable,theme:working-capital',
  0,
  'Research cutoff Dec. 7, 2026, 5:43:57 p.m. Toronto. | Thomson Reuters deal release (2026-12-07), Opening terms and About Qive. https://www.thomsonreuters.com/en/press-releases/2026/december/thomson-reuters-signs-agreement-to-acquire-brazilian-e-invoicing-platform-qive | Il Sole 24 Ore Radiocor (2026-12-07), 19:19 Milan dispatch corroborates announcement availability. https://www.borsaitaliana.it/borsa/notizie/radiocor/finance/dettaglio/thomson-reuters-buys-brazilian-einvoice-platform-qive-nRC_07122026_1919_535331281.html?lang=en | Thomson Reuters ONESOURCE DF-e (Pre-cutoff product page), Inbound Governance and Governance Plus, SAP purchase-order validation and posting. https://www.thomsonreuters.com.br/pt/produtos/onesource-dfe.html | Thomson Reuters ONESOURCE Tax One (Pre-cutoff product page), Tax Reform module, reconciliation and DF-e integration. https://www.thomsonreuters.com.br/pt/produtos/onesource-tax-one.html | Qive payment management (2026-10-22), Payment slips, issuer-ID alert, bank receipt capture and CNAB return. https://ajuda.qive.com.br/pt-BR/articles/17312193-gestao-de-pagamentos-o-que-e-e-como-ele-ajuda-o-seu-contas-a-pagar | Qive payment approval (2026-08-11), Optional approval stages and audit history. https://ajuda.qive.com.br/pt-BR/articles/14039712-gestao-de-pagamentos-fluxo-de-aprovacao-de-pagamentos | Brazil Complementary Law 214 (2025-01-16, consolidated provisions reviewed through cutoff), Articles 27, 31–36, 43–48, 345–348. https://www2.camara.leg.br/legin/fed/leicom/2025/leicomplementar-214-16-janeiro-2025-796905-normaatualizada-pl.html | Brazil CBS Decree 12.955 (2026-04-29, consolidated including 13.194 of 2026-12-02), Articles 26, 36, 43–47. https://www2.camara.leg.br/legin/fed/decret/2026/decreto-12955-29-abril-2026-799019-normaatualizada-pe.html | Receita Federal split-payment notice (2026-09-30), 15 October test scope. https://www.gov.br/receitafederal/pt-br/assuntos/noticias/2026/setembro/comunicado-5/ | Electronic Invoice Portal (2026-12-02), NT 2026.006 v1.02 listing and technical purpose. https://dfe-portal.svrs.rs.gov.br/Nfe/Busca?palavraschave=split+payment | Electronic Invoice Portal (2026-11-13), Production schedule for NT 2026.006. https://www.nfe.fazenda.gov.br/portal/informe.aspx?AspxAutoDetectCookieSupport=1&Informe=mFp7mF5AR24%3D&ehCTG=false | RFB/CGIBS Joint Act 7 (2026-11-11, published November 13), Art. 1, amendments to Joint Act 4 Art. 1 III(a)–(c). https://www.gov.br/sped/pt-br/assuntos/documentos-fiscais/dere/atos-conjuntos/ato%20conjunto%207/@@display-file/file | KPMG TaxNewsFlash (2026-11-13), Independent coverage of Joint Act 7 and distinction from principal tax accrual. https://kpmg.com/us/en/taxnewsflash/news/2026/11/brazil-e-invoice-df-e-start-dates-ibs-cbs-tax-accrual.html | Brazil Decree 12,955, Article 26 and assisted assessment provisions, as amended by Decree 13,194 on Dec. 2, 2026. https://www2.camara.leg.br/legin/fed/decret/2026/decreto-12955-29-abril-2026-799019-normaatualizada-pe.html | Receita Federal, CBS APIs release (Nov. 9, 2026, updated Nov. 10). https://www.gov.br/receitafederal/pt-br/assuntos/noticias/2026/novembro/receita-federal-libera-acesso-as-novas-apis-de-apuracao-da-cbs | Receita Federal, CBS credit query specification, version 1.3 (Nov. 13, 2026). https://docs.receitafederal.gov.br/apuracao-cbs/credito.html'
);
