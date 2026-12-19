INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/19/hdq-weekend-dec-19-2026',
  'weekend',
  'weekend',
  'The Rate a $500,000 Mortgage Needs to Fit a $3,200 Monthly Budget',
  'With 20 years left on the mortgage, adding $3,000 in transfer fees lowers the five-year fixed rate that fits the budget from about 4.681% to 4.609%.',
  '<p>In HDQ’s $500,000 renewal example, a switch at 4.65% saves about $9,050 over five years if the borrower finances the fees, but the payment exceeds a $3,200 monthly budget by $11. Paying at least $1,718 of the fees separately brings the payment within budget, provided the new lender’s appraisal supports the remaining balance.</p>',
  '<!-- hdq-presentation:advisor-v1 -->
<p>A lower mortgage rate can save thousands over a term and still leave a household short each month. Take a Greater Toronto homeowner renewing an uninsured mortgage with $500,000 outstanding, 20 years left to repay it and $3,200 a month available for principal and interest. At an illustrative five-year fixed rate of 4.65%, switching lenders would cost $3,192 a month if the borrower paid $3,000 in transfer fees at closing. Adding those fees to the loan would take the payment to $3,211.</p>
<p>That is the household-level test behind Thursday’s <a href="https://www.osfi-bsif.gc.ca/en/guidance/guidance-library/osfi-maintains-level-domestic-stability-buffer-30-letter-december-2026">decision to keep the capital buffer of Canada’s six largest banks at 3% of risk-weighted assets</a>. The Office of the Superintendent of Financial Institutions (OSFI) <a href="https://www.osfi-bsif.gc.ca/en/supervision/financial-institutions/banks/domestic-stability-buffer/domestic-stability-buffer-decision-summary-note-december-2026">found no evidence that capital requirements were constraining lending</a>. Renewal outcomes can still vary widely. In <a href="https://www.bmo.com/ir/qtrinfo/1/2026-q4/Q426_AnalystPresentation-en.pdf#page=36">BMO’s December presentation</a>, $38.7 billion in Canadian residential mortgages mature in fiscal 2027. The bank illustrated a $150 average monthly increase for that group, with 42% renewing at a lower payment.</p>
<h2>What rate fits the budget?</h2>
<p>At the current lender’s assumed 5.19%, the payment would be $3,337. HDQ calculated that a $3,200 budget caps the rate at about 4.681% on the original $500,000 balance and 4.609% after adding $3,000 in fees. If rates are quoted to two decimal places, 4.68% and 4.60%, respectively, are the highest quotes that fit. A $100 drop in the monthly budget lowers the ceiling to about 4.302% even with the fees off the loan.</p>
<p><a href="https://www.canadianmortgagetrends.com/newsdesk/2026/12/18/rbc-and-scotia-raise-fixed-mortgage-rates-td-trims-5-year-offer/">Canadian Mortgage Trends reported on December 18</a> that RBC, Scotia eHome and TD advertised conventional five-year fixed rates of 5.19%, 5.08% and 5.24%, respectively. The 4.65% switch rate illustrates how to test a written quote. Actual offers depend on the lender and borrower.</p>
<div class="hdq-chart">
<div style="background:#fff;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#f5f5f5;border-bottom:1px solid #d0d0d0;padding:10px 14px;display:flex;align-items:baseline;gap:6px 12px;flex-wrap:wrap;">
<span style="font-size:13px;font-weight:700;color:#4a5568;">Financing the fee lowers the rate ceiling</span>
<span style="font-size:20px;font-weight:700;color:#4a5568;">4.609%</span>
<span style="font-size:13px;color:#56585b;">with fees financed</span>
<span style="font-size:11px;color:#56585b;margin-left:auto;">$500,000 at renewal · 20 years remaining</span>
</div>
<div style="padding:4px;">
<script>
(function () {
  const _cs = document.currentScript;
  const fr = false;
  const ns = "http://www.w3.org/2000/svg";
  const palette = { navy: "#1A3560", slate: "#4A5568", muted: "#56585B", grid: "#D0D0D0" };
  const rows = [[3100, 4.302411895, 4.231785507], [3200, 4.680742773, 4.609002768], [3300, 5.053191623, 4.980333149]];
  function el(tag, attrs, txt) {
    const node = document.createElementNS(ns, tag);
    for (const [name, value] of Object.entries(attrs)) node.setAttribute(name, value);
    if (txt !== undefined) node.textContent = txt;
    return node;
  }
  const svg = el("svg", {
    role: "img",
    "aria-label": fr ? "Taux maximal pour trois budgets mensuels, avec et sans financement des frais" : "Maximum rate for three monthly budgets, with and without financing the fees",
    style: "display:block;max-width:100%;height:auto"
  });
  svg.setAttribute("viewBox", "0 0 680 340");
  svg.setAttribute("width", "100%");
  function add(tag, attributes, label) {
    svg.appendChild(el(tag, attributes, label));
  }
  function text(x, y, label, attributes = {}) {
    add("text", { x, y, fill: palette.slate, "font-family": "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif", "font-size": 23, ...attributes }, label);
  }
  function dot(x, y, fill) {
    add("circle", { cx: x, cy: y, r: 6, fill, stroke: "#ffffff", "stroke-width": 1 });
  }
  function rate(value, digits = 3) {
    const fixed = value.toFixed(digits);
    return fr ? fixed.replace(".", ",") + "\u00a0%" : fixed + "%";
  }
  function budget(value) {
    const digits = String(value);
    return fr ? digits[0] + "\u00a0" + digits.slice(1) + "\u00a0$" : "$" + digits[0] + "," + digits.slice(1);
  }
  const left = 115;
  const right = 626;
  const xAt = value => left + (value - 4.05) * (right - left) / 1.15;
  dot(118, 23, palette.slate);
  text(133, 31, fr ? "Frais financés" : "Fees financed");
  dot(363, 23, palette.navy);
  text(378, 31, fr ? "Frais payés séparément" : "Fees paid separately");
  text(12, 69, fr ? "Budget mensuel" : "Monthly budget", { "font-size": 20, fill: palette.muted });
  for (const tick of [4.2, 4.4, 4.6, 4.8, 5.0]) {
    const x = xAt(tick);
    add("line", { x1: x, x2: x, y1: 87, y2: 262, stroke: palette.grid, "stroke-width": 0.7 });
    text(x, 291, rate(tick, 1), { "text-anchor": "middle", fill: palette.muted, "font-size": 20 });
  }
  rows.forEach(([monthlyBudget, separate, financed], index) => {
    const y = 113 + index * 63;
    const start = xAt(financed);
    const end = xAt(separate);
    const halo = { stroke: "#ffffff", "stroke-width": 3, "paint-order": "stroke" };
    add("line", { x1: left, x2: right, y1: y, y2: y, stroke: "#ECECEC" });
    text(103, y + 8, budget(monthlyBudget), { "text-anchor": "end", "font-weight": "700" });
    add("line", { x1: start, x2: end, y1: y, y2: y, stroke: palette.navy, "stroke-width": 2 });
    dot(start, y, palette.slate);
    dot(end, y, palette.navy);
    if (monthlyBudget === 3200) {
      svg.appendChild(el("rect", { x: start - 105, y: y - 8, width: 94, height: 16, rx: 3, fill: "#e8a825" }));
      text(start - 58, y + 5.5, rate(financed), { "text-anchor": "middle", fill: "#111111", "font-size": 16, "font-weight": "700" });
    } else {
      text(start - 11, y + 8, rate(financed), { ...halo, "text-anchor": "end" });
    }
    text(end + 11, y + 8, rate(separate), { ...halo, fill: palette.navy });
  });
  text((left + right) / 2, 326, fr ? "Taux fixe maximal sur cinq ans" : "Maximum five-year fixed rate", { "text-anchor": "middle", fill: palette.muted });
  _cs.parentNode.appendChild(svg);
})();
</script>
</div>
<div style="font-size:10px;color:#56585B;padding:3px 12px 9px;">Source: HDQ scenario calculations. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p style="font-size:11px;color:#56585B;">The three budgets are separate examples. The gold label marks the ceiling for a $3,200 budget if the borrower finances $3,000 in fees. Rates are rounded to three decimals.</p>
<h2>How much cash would the borrower need to switch?</h2>
<p>In 2024, <a href="https://www.osfi-bsif.gc.ca/en/guidance/guidance-library/osfi-exempts-uninsured-mortgage-straight-switches-prescribed-mqr-implements-portfolio-lti-limits">OSFI lifted its prescribed qualifying rate</a> for eligible stand-alone uninsured mortgages transferred at renewal between federally regulated lenders. The remaining contractual amortization cannot increase. The borrower can finance up to $3,000 in eligible transaction costs and cannot take equity out. The receiving lender still assesses debts, income and the property. A stand-alone loan can have a collateral charge, but it must sit outside a combined loan plan and must have no feature that lets the borrower reborrow principal as it is repaid. <a href="https://www.canada.ca/en/financial-consumer-agency/services/mortgages/renew-mortgage.html">The Financial Consumer Agency of Canada</a> says any other borrowing secured by the same collateral charge may have to be repaid or transferred to discharge it.</p>
<p>At 4.65%, the $3,200 payment budget supports a maximum balance of about $501,282. Assume the new lender also caps the loan at 80% of the appraised value. At a $627,500 appraisal, that cap allows $502,000, so the payment budget is tighter and about $1,718 of the $3,000 in fees must be paid in cash or covered by a lender credit. At a $625,000 appraisal, the collateral cap leaves room for none of the fees. At $620,000, the borrower needs $7,000 without a credit: $4,000 to reduce the loan balance and $3,000 for fees. The two limits cross at an appraisal of roughly $626,600. The 80% cap here is a scenario assumption for the uninsured transfer. A separate <a href="https://www.canada.ca/en/department-finance/news/2024/12/straight-switches-and-portfolio-insurance.html">federal portfolio-insurance provision</a> explicitly requires a loan-to-value ratio of 80% or less.</p>
<p>In a <a href="https://www.bankofcanada.ca/wp-content/uploads/2026/11/sap2026-58.pdf">November study</a>, Bank of Canada and OSFI researchers modeled 2027 renewals using flat house prices and a September 29 market rate path. Even with amortization extended to 25 years in the model, they estimated that about 10% of renewing Toronto mortgages, versus about 5% nationally, would have both balances above 80% of property value and debt-service ratios above the thresholds for insured loans when calculated at qualifying rates. With home prices 10% lower, the shares rose to about 13.5% in Toronto and 7% nationally. The estimates identify potential constraints when borrowers try to change terms or lenders. Borrowers in good standing can generally renew unchanged with their current lender, and uninsured underwriting allows lender judgment.</p>
<h2>What changes if the borrower stretches repayment?</h2>
<p>Even with the fee financed, switching at 4.65% would save about $9,050 over five years versus renewing at 5.19%. Paying the fee separately would save about $9,685. Extending the incumbent loan to 25 years at the same 5.19%, if approved without a fee, would cut the monthly payment to $2,962. It would also leave $25,575 more principal outstanding after five years and cost about $3,090 more in interest than keeping 20 years.</p>
<p>For an existing borrower at risk of default, <a href="https://www.canada.ca/en/financial-consumer-agency/services/industry/commissioner-guidance/mortgage-loans-exceptional-circumstances.html">federal consumer guidance</a> calls for tailored relief. Where the lender offers an amortization extension under that guidance, it is expected to use the shortest workable extension and plan for a return to the earlier schedule.</p>
<p><small>HDQ uses nominal fixed rates compounded semi-annually and monthly payments made at the end of each period. Five-year financing cost equals 60 payments, plus the balance after five years and any up-front fees, less the original $500,000. Figures are in Canadian dollars and exclude the time value of money, taxes, optional products and prepayments.</small></p>',
  '<h2>Your Advisory Advantage</h2><p>For a client close to their payment limit, request the proposed balance and the lender’s itemized transfer costs with the quote. Compare the cash due at closing, monthly principal and interest, and balance at the next renewal. Ask the lender to confirm how the appraisal and any existing collateral charge affect which costs can go into the loan.</p>',
  '',
  '[{"value":"4.681%","label":"Rate ceiling with fees paid separately"},{"value":"4.609%","label":"Rate ceiling with $3,000 financed"},{"value":"$1,718","label":"Minimum cash for fees at 4.65%, if the appraisal supports the loan"},{"value":"+$25,575","label":"Balance after five years if amortization rises to 25 years at 5.19%"}]',
  'weekend-190.jpg',
  'Two flights share a landing in an illustrative residential stairwell, reflecting how different renewal terms can change the payment on the same home.',
  5,
  '2026-12-19T07:00:00',
  'entity:osfi,entity:boc,entity:bmo,theme:mortgage-renewal,theme:household-debt,theme:mortgage-switching',
  0,
  'Bank of Canada staff paper 2026-58, 2026-11-25, https://www.bankofcanada.ca/wp-content/uploads/2026/11/sap2026-58.pdf; OSFI capital buffer letter, 2026-12-17, https://www.osfi-bsif.gc.ca/en/guidance/guidance-library/osfi-maintains-level-domestic-stability-buffer-30-letter-december-2026; OSFI decision summary, 2026-12-17, https://www.osfi-bsif.gc.ca/en/supervision/financial-institutions/banks/domestic-stability-buffer/domestic-stability-buffer-decision-summary-note-december-2026; OSFI straight-switch letter, 2024-11-21, https://www.osfi-bsif.gc.ca/en/guidance/guidance-library/osfi-exempts-uninsured-mortgage-straight-switches-prescribed-mqr-implements-portfolio-lti-limits; Finance Canada portfolio insurance backgrounder, 2024-12, https://www.canada.ca/en/department-finance/news/2024/12/straight-switches-and-portfolio-insurance.html; BMO Q4 analyst presentation, 2026-12, https://www.bmo.com/ir/qtrinfo/1/2026-q4/Q426_AnalystPresentation-en.pdf#page=36; Canadian Mortgage Trends, 2026-12-18T15:06:00-05:00, https://www.canadianmortgagetrends.com/newsdesk/2026/12/18/rbc-and-scotia-raise-fixed-mortgage-rates-td-trims-5-year-offer/; FCAC renewing your mortgage, Pre-cutoff guidance, https://www.canada.ca/en/financial-consumer-agency/services/mortgages/renew-mortgage.html; FCAC hardship guideline, Pre-cutoff guidance, https://www.canada.ca/en/financial-consumer-agency/services/industry/commissioner-guidance/mortgage-loans-exceptional-circumstances.html; Scotiabank credit agreement companion booklet, Pre-cutoff agreement, https://www.scotiabank.com/ca/common/pdf/personal_banking/personal_credit_agreement_companion_booklet_lc.pdf#page=17'
);
