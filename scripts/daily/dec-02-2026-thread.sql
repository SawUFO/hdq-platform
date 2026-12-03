INSERT OR REPLACE INTO articles
  (slug, desk, article_type, title, dek, brief_html, body_html, respond_html, prospect_html, key_numbers, hero_image, hero_caption, read_time, published_at, tags, toolkit_gated, sources_text)
VALUES (
  '2026/12/02/hdq-thread-dec-02-2026',
  'thread',
  'thread',
  'Two TD Deposit Codes Can Share One Insurance Limit',
  'Changing TD savings series can leave the CDIC limit unchanged. The legal issuer and the dealer’s beneficiary records determine which balances count together.',
  '<ul>
<li><strong>The trade-name rule took effect December 2.</strong><span> Members must identify the institutions behind their trade names and explain how eligible balances count together at specified digital locations.</span></li>
<li><strong>TDB8155 and TDB8156 have the same issuer.</strong><span> Both series come from TD Mortgage Corporation. TDB8150 comes from The Toronto-Dominion Bank.</span></li>
<li><strong>The TD dealer account opens in the dealer’s name.</strong><span> Separate trust coverage depends on how the deposit is held and the beneficiary information reported to the member.</span></li>
<li><strong>Two $65,000 deposits can leave $30,000 above the limit.</strong><span> That can happen when the same nominee holds both non-registered deposits at one member for the same beneficiary.</span></li>
<li><strong>Oaken makes the issuer a choice on the application.</strong><span> Home Bank and Home Trust Company are separate CDIC members.</span></li>
</ul>',
  '<p>An advisor who splits $130,000 between two TD dealer savings codes can still leave $30,000 above the deposit insurance limit. TDB8155 and TDB8156 are separate series from TD Mortgage Corporation. If the same nominee broker holds both eligible, non-registered deposits at that member for the same beneficiary, they can share one $100,000 limit. A GIC the client holds directly in their own name at that very same institution can qualify under a separate limit.</p>
<p>The distinction matters because a <a href="https://gazette.gc.ca/rp-pr/p2/2026/2026-12-02/html/sor-dors252-eng.html">new CDIC trade-name disclosure rule</a> took effect December 2. Where a member uses a trade name at the specified locations on its digital platforms, it must identify the member or members behind the name and explain that eligible deposits count alongside eligible deposits at the underlying member, up to the applicable limit. That disclosure helps identify the institution. To work out which balances share a limit, an advisor still needs to know who holds each deposit and, for a trust deposit, for whose benefit.</p>
<h2>Where the issuer becomes visible</h2>
<p>TD’s standard <a href="https://www.td.com/content/dam/tdct/document/pdf/accounts/802228-non-registered-without-coversheet.pdf">non-registered GIC terms</a> say the issuer will be indicated on the confirmation and list four possible TD entities. Some products are more specific upfront. TD’s <a href="https://www.td.com/content/dam/tdct/document/pdf/personal-banking/marketgrowthgic-en.pdf">Market Growth GIC disclosure</a> identifies TD Mortgage Corporation as issuer and points to the confirmation. An advisor checking an existing position has a document to ask for. For a prospective purchase, the product disclosure can establish the issuer for the version it covers.</p>
<p>On the dealer side, <a href="https://www.td.com/ca/en/asset-management/additional-solutions">TD Asset Management’s public code table</a> gives the advisor a way to look up a contemplated purchase before placing it. TDB8150 and TDB8151 are the standard and F series from The Toronto-Dominion Bank. TDB8155 and TDB8156 are series from TD Mortgage Corporation. CDIC lists those as separate members. Switching between the first two codes changes the series. Switching from TDB8150 to TDB8155 changes the legal issuer. The table also lists paired Canadian-dollar codes for TD Pacific Mortgage Corporation and The Canada Trust Company.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;"><span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">TD DEALER DEPOSIT CODES</span><span style="font-size:20px;font-weight:700;color:#4A5568;">4 issuers</span><span style="font-size:13px;color:#56585B;">Eight CAD codes across two series</span><span style="font-size:11px;color:#56585B;margin-left:auto;">PUBLIC PRODUCT TABLE</span></div>
<div style="padding:10px 12px 6px;"><script>
(function() {
const mount = document.currentScript.parentNode;
const ns = "http://www.w3.org/2000/svg";
const svg = document.createElementNS(ns, "svg");
const palette = {"navy": "#1A3560", "ink": "#4A5568", "muted": "#56585B", "grid": "#D0D0D0", "line": "#ECECEC", "gold": "#E8A825", "red": "#8A3030", "redzone": "#FCF5F4", "green": "#397955", "greenzone": "#F0F6F0"};
const data = [{"issuer": "The Toronto-Dominion Bank", "standard": "TDB8150", "f_series": "TDB8151"}, {"issuer": "TD Mortgage Corporation", "standard": "TDB8155", "f_series": "TDB8156"}, {"issuer": "TD Pacific Mortgage Corporation", "standard": "TDB8157", "f_series": "TDB8158"}, {"issuer": "The Canada Trust Company", "standard": "TDB8159", "f_series": "TDB8160"}];
function draw(tag, attrs, value) {
  const item = document.createElementNS(ns, tag);
  for (const [key, val] of Object.entries(attrs)) item.setAttribute(key, val);
  if (value !== undefined) item.textContent = value;
  svg.appendChild(item);
  return item;
}
function text(x, y, value, style = {}) {
  return draw("text", {x, y, "font-size": 15, fill: palette.ink, ...style}, value);
}
function pill(x, y, label) {
  const width = Math.ceil(label.length * 7.4) + 15;
  const left = Math.min(673 - width, Math.max(7, x));
  draw("rect", {x: left, y: y - 12, width, height: 16, rx: 8, fill: palette.gold});
  text(left + width / 2, y, label, {"font-size": 11, "font-weight": 700, "text-anchor": "middle", fill: "#25221C"});
}
svg.setAttribute("viewBox", "0 0 680 300");
svg.setAttribute("width", "100%");
svg.setAttribute("font-family", "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif");
svg.setAttribute("role", "img");
svg.setAttribute("aria-label", "Four CDIC members, each with one standard and one F series code. The codes in each row share a legal issuer.");

text(22, 28, "LEGAL DEPOSIT ISSUER", {"font-size": 13, "font-weight": 700});
text(440, 28, "STANDARD", {"font-size": 13, "font-weight": 700, "text-anchor": "middle"});
text(589, 28, "F SERIES", {"font-size": 13, "font-weight": 700, "text-anchor": "middle"});
data.forEach((member, i) => {
  const y = 65 + i * 52;
  draw("line", {x1: 22, y1: y + 20, x2: 655, y2: y + 20, stroke: palette.line});
  text(22, y, member.issuer, {"font-size": 17, "font-weight": 650});
  draw("line", {x1: 387, y1: y - 5, x2: 644, y2: y - 5, stroke: palette.navy, "stroke-width": 1.7, opacity: .35});
  [[440, member.standard], [589, member.f_series]].forEach(([x, code]) => {
    draw("rect", {x: x - 47, y: y - 19, width: 94, height: 27, rx: 3, fill: "#FFFFFF", stroke: palette.navy});
    text(x, y, code, {"text-anchor": "middle", "font-weight": 700, fill: palette.navy});
  });
});
pill(22, 269, "1 issuer per row");
text(229, 269, "Changing series can leave the issuer unchanged.", {"font-size": 13, fill: palette.muted});

mount.appendChild(svg);
})();
</script></div>
<div style="font-size:11px;color:#56585B;border-top:1px solid #ECECEC;padding:8px 14px;">TD Asset Management, Account Rates and Codes; CDIC member list. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p>Oaken Financial offers a useful test of what a shared trade name can tell an advisor. Its <a href="https://www.oaken.com/content/dam/oaken/pdfs/legal/en/home-bank-and-home-trust-company-non-registered-gic-and-savings-account-oak.pdf?question=Q01">non-registered account terms</a> define the issuer as the institution specified on the application. The application gives the customer a choice of Home Bank or Home Trust Company, which CDIC lists separately. Two Oaken deposits therefore require a check of the chosen issuer on each application. The brand can stay the same while the member changes.</p>
<h2>What the dealer’s product code leaves out</h2>
<p>In section 2 of the <a href="https://www.td.com/content/dam/tdcom/canada/tdam/en/investor/pdf/td-isa-terms-and-conditions-en.pdf">TD Investment Savings Account terms</a>, the bank opens the account in the dealer’s name as nominee. The terms also provide for an agency arrangement where applicable law does not recognize a valid trust. <a href="https://www.cdic.ca/financial-professionals/brokers/">CDIC’s broker guidance</a> describes two different treatments. A deposit placed in the client’s name is treated as if the client placed it directly with the member. A qualifying non-registered deposit placed in nominee name is covered under the trust category, subject to beneficiary disclosure and record requirements. The agency clause by itself leaves the applicable coverage of a particular holding unresolved.</p>
<p>Sections 6 and 7 of the <a href="https://laws-lois.justice.gc.ca/eng/acts/C-3/section-sched84922.html">schedule to the CDIC Act</a> show why the dealer’s records matter. At placement and whenever the deposit changes, the nominee broker must provide the member with the beneficiary’s alphanumeric code and the amount or percentage of their interest, among other information. Under <a href="https://laws-lois.justice.gc.ca/eng/regulations/SOR-2019-312/FullText.html">paragraph 6(1)(c) of the trust disclosure by-law</a>, the same broker must use the same code for that beneficiary’s non-registered deposits at the same member. TD’s product code identifies the series and issuer. The beneficiary code links the holdings that use the same trust limit.</p>
<p>HDQ applied those rules to the same two eligible balances of $65,000 each, including accrued interest. If both sit in the client’s own name at one member, $100,000 is insured and $30,000 is above the limit. If one sits in the client’s own name and the other in a qualifying nominee trust for that client at the same member, both can be fully covered. Holding the two own-name deposits at separate members also covers both in this example. Two qualifying nominee deposits placed at the same member by the same broker for the same beneficiary produce a different result: $100,000 insured and $30,000 above the limit, even across two product codes. The comparison assumes no other balances using the applicable limits and excludes registered accounts.</p>
<div class="hdq-chart">
<div style="background:#FFFFFF;border:1px solid #D0D0D0;width:100%;font-family:-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif;">
<div style="background:#F9F9F9;border-bottom:1px solid #ECECEC;padding:10px 14px;display:flex;align-items:baseline;gap:16px;flex-wrap:wrap;"><span style="font-size:13px;font-weight:700;color:#4A5568;letter-spacing:0.02em;">DEPOSIT INSURANCE ON TWO ELIGIBLE BALANCES</span><span style="font-size:20px;font-weight:700;color:#4A5568;">$30,000</span><span style="font-size:13px;color:#56585B;">Above the limit in the first two cases</span><span style="font-size:11px;color:#56585B;margin-left:auto;">ILLUSTRATIVE CAD</span></div>
<div style="padding:10px 12px 6px;"><script>
(function() {
const mount = document.currentScript.parentNode;
const ns = "http://www.w3.org/2000/svg";
const svg = document.createElementNS(ns, "svg");
const palette = {"navy": "#1A3560", "ink": "#4A5568", "muted": "#56585B", "grid": "#D0D0D0", "line": "#ECECEC", "gold": "#E8A825", "red": "#8A3030", "redzone": "#FCF5F4", "green": "#397955", "greenzone": "#F0F6F0"};
const data = [[100000, 30000], [100000, 30000], [130000, 0], [130000, 0]];
function draw(tag, attrs, value) {
  const item = document.createElementNS(ns, tag);
  for (const [key, val] of Object.entries(attrs)) item.setAttribute(key, val);
  if (value !== undefined) item.textContent = value;
  svg.appendChild(item);
  return item;
}
function text(x, y, value, style = {}) {
  return draw("text", {x, y, "font-size": 15, fill: palette.ink, ...style}, value);
}
function pill(x, y, label) {
  const width = Math.ceil(label.length * 7.4) + 15;
  const left = Math.min(673 - width, Math.max(7, x));
  draw("rect", {x: left, y: y - 12, width, height: 16, rx: 8, fill: palette.gold});
  text(left + width / 2, y, label, {"font-size": 11, "font-weight": 700, "text-anchor": "middle", fill: "#25221C"});
}
svg.setAttribute("viewBox", "0 0 680 368");
svg.setAttribute("width", "100%");
svg.setAttribute("font-family", "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif");
svg.setAttribute("role", "img");
svg.setAttribute("aria-label", "Same member: 100,000 dollars insured and 30,000 above the limit for two own-name deposits or two deposits through the same nominee for one beneficiary. An own-name deposit plus a qualifying trust, or own-name deposits at two members: 130,000 dollars insured.");

const x = 278, right = 623;
const pos = value => x + value * (right - x) / 130000;
const abbreviate = value => value ? "$" + value / 1000 + "k" : "$0";
for (const n of [0, 50000, 100000, 130000]) {
  const gx = pos(n);
  draw("line", {x1: gx, y1: 43, x2: gx, y2: 324, stroke: palette.grid, "stroke-width": .7});
  text(gx, 348, abbreviate(n), {"text-anchor": "middle", fill: palette.muted, "font-size": 13});
}
draw("rect", {x: 248, y: 13, width: 10, height: 10, rx: 2, fill: palette.green});
text(265, 23, "Insured", {"font-size": 13});
draw("rect", {x: 337, y: 13, width: 10, height: 10, rx: 2, fill: palette.red});
text(354, 23, "Above applicable limit", {"font-size": 13});
const labels = [
  ["Same member", "Both in the client’s name"],
  ["Same member", "Same nominee and beneficiary"],
  ["Same member", "Own name + qualifying trust"],
  ["Different members", "Both in the client’s name"]
];
data.forEach(([insured, excess], i) => {
  const y = 74 + i * 70;
  text(20, y + 7, labels[i][0], {"font-size": 17, "font-weight": 700});
  text(20, y + 26, labels[i][1], {"font-size": 14, fill: palette.muted});
  draw("rect", {x, y, width: pos(insured)-x, height: 20, fill: palette.green});
  if (excess) {
    draw("rect", {x: pos(insured), y, width: pos(insured + excess)-pos(insured), height: 20, fill: palette.red});
    pill(pos(insured) + 14, y - 7, abbreviate(excess));
  }
  text(pos(insured) - 8, y + 15, abbreviate(insured), {"text-anchor": "end", fill: "#FFFFFF", "font-size": 13, "font-weight": 700});
});

mount.appendChild(svg);
})();
</script></div>
<div style="font-size:11px;color:#56585B;border-top:1px solid #ECECEC;padding:8px 14px;">HDQ calculation using CDIC rules. Each balance is $65,000 including interest. No other balances are assumed. &nbsp;|&nbsp; hdq.ca</div>
</div>
</div>
<p>The public documents establish the mapping and the published holding terms. HDQ did not inspect a live order screen, an individual client’s issuer confirmation or the dealer’s beneficiary records. The result is a pre-trade check an advisor can document. Match the direct confirmation or product-specific disclosure to the legal issuer behind the dealer’s code. Ask how the dealer holds the deposit and, for a nominee trust, whether the beneficiary code and share are reported to the member. Then total other balances using the same limit, including accrued interest.</p>
',
  '',
  '',
  '[{"value":"$100,000","label":"Limit in each illustrated coverage category at a member"},{"value":"$30,000","label":"Above the limit when both $65,000 deposits share it"},{"value":"4","label":"Issuers for TD’s Canadian-dollar dealer savings account"},{"value":"8","label":"Canadian-dollar codes across the two TD series"}]',
  'thread-175.jpg',
  'Two separate transaction trays share a teller counter in an illustrative scene. Two eligible deposits at one institution can occupy different CDIC insurance categories.',
  4,
  '2026-12-02T19:18:10',
  'entity:cdic,entity:td-bank,entity:oaken-financial,theme:deposit-insurance,theme:brokered-deposits',
  0,
  'Research through 7:03:28 p.m. ET, December 2, 2026. Canada Gazette, Part II, December 2, 2026, SOR/2026-252, ss. 9–11. TD Asset Management, Account Rates and Codes, and TD Investment Savings Account Terms and Conditions, form 532320 (09/26), §§1–3 and 10. TD Non-Registered GIC/Term Deposit Terms and Market Growth GIC Disclosure Statement for sales after January 1, 2024. CDIC member directory, broker guidance, one-name deposits and GIC coverage examples. Oaken Financial non-registered application and Terms and Conditions, form ONRNML_WF30286_081926. HDQ illustrative coverage calculation. Canada Deposit Insurance Corporation Act, Schedule, ss. 6–7. Canada Deposit Insurance Corporation Co-owned and Trust Deposit Disclosure By-law, s. 6(1)(c), SOR/2019-312.'
);
