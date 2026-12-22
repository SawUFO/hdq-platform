// House-voice examples for the Fund Intel writer prompt (ask/rn.js). Both are ordinary HDQ news articles from the
// archive (October 2026), cut down to plain reporting: forecasts and adviser guidance removed, headings and headlines
// in sentence case, links stripped. Each carries the tags the writer must produce: subject, chart data (the page draws
// it), the adviser line (<advantage>, written fresh for the example from the example's own figures) and the list of
// non-independent sources. The CPI example shows the count placeholders ({{down}} of the {{rows}}), which the code
// fills in from the chart. The writer is told never to reuse their facts, and a test (ask/tests/rn.test.mjs) checks
// that they pass the same house-rule gate the writer's own articles must pass.
// To change the voice the writer imitates, change these.
export const SAMPLES = [
  {
    "subject": "market",
    "title": "TSX recovers 72% of Monday loss as banks and pipelines lead, miners slip",
    "dek": "The S&P/TSX Composite rose 0.50% to 36,107.96 as lower Treasury yields and a late oil reversal lifted rate-sensitive names while gold weighed on miners.",
    "brief": [
      "TSX rose 0.50% to 36,107.96. :: It recovered about 72% of the 0.69% loss on Monday.",
      "Banks and pipelines led. :: RBC gained 1%, TD 1.2%, Enbridge 1.1% and TC Energy 1.3%.",
      "Miners lagged. :: Agnico Eagle and Wheaton each fell 1% as gold slipped 0.42% to about $4,143.",
      "Yields and oil eased. :: The US 10-year yield fell 3 basis points to 5.12%, and WTI fell to $98.28.",
      "Rate decisions are next. :: The Fed and Bank of Canada decide October 27 and 28."
    ],
    "body": "The S&P/TSX Composite rose 0.50%, or 179.33 points, to 36,107.96 on Tuesday, recovering about 72% of the 0.69% loss on Monday and finishing 0.19% below its October 16 close of 36,176.55. The index sits 0.63% under its September 22 close of 36,335.61, the highest in the past five weeks of closes.\n\nThe move came with US Treasury yields easing, oil reversing late and gold slipping. The 10-year Treasury yield fell 3 basis points to 5.12%, WTI for December delivery fell 0.26% to $98.28, and gold dropped 0.42% to about $4,143 an ounce, according to Capp Notes.\n\n## Banks and pipelines led, miners gave back\n\nFinancials did most of the lifting. Trading Economics reported RBC up 1%, TD up 1.2%, Scotiabank up 0.9% and CIBC up 0.9%. Pipeline operators followed, with Enbridge up 1.1% and TC Energy up 1.3%. Constellation Software gained 2.6% and Shopify 1%.\n\nGold miners were the drag. Agnico Eagle and Wheaton Precious Metals each fell 1%, tracking the slide in bullion. Cenovus dipped 0.5% while crude held near $98, so the producers did not share in the pipeline gains.\n\nThe rotation fits a rate story more than an oil story. Lower Treasury yields lifted rate-sensitive groups in the United States, and leadership from Canadian banks and pipelines fits the same pattern.\n\n## Why banks trade the oil price right now\n\nTrading Economics noted that bank stocks had been pressured when the oil rally pushed inflation worries higher, and recovered when that rally lost momentum. The link runs through the Bank of Canada: higher oil raises headline inflation, which raises hike odds, which lifts bond yields and weighs on credit-sensitive sectors.\n\nSeptember inflation of 3.1% came in below the 3.2% forecast, but traders still raised bets on a rate increase, according to Trading Economics. Reuters reported on October 19 that money markets expect a hold on October 28 and a 25 basis point increase in December. Governor Tiff Macklem said on October 16 that the longer energy prices stay elevated, the harder the situation becomes.\n\nThe daily closes show how sensitive the index has been to that chain. The TSX rose 1.48% on October 9 after Canada lost 68,000 jobs, because weaker data cut hike odds, and fell 0.69% on October 19 as hike pricing rose.\n\n## The US backdrop was broader than the headline\n\nThe Dow rose 1.02% to 52,495.88, a gain of 529.85 points, and the S&P 500 gained 0.28% to 7,712.57. The Nasdaq Composite slipped 0.02% to 26,424.82 and the Russell 2000 led with a 1.65% gain, according to Capp Notes. The Cboe Volatility Index fell 6.13% to 17.31.\n\nBrent for December delivery closed at $108.79, down 0.69%, after reversing from a $111.99 high. The Canadian dollar closed at 0.7096 US, up 0.13%, per PoundSterlingLive.\n\n## What the next eight sessions test\n\nThree events cluster in the coming week. Results on the nine remaining Alberta referendum questions are due Wednesday, the Federal Open Market Committee meets October 27 and 28, and the Bank of Canada decides on October 28 with the overnight rate at 2.25%.\n\nWith the TSX 0.63% below its window high and the 10-year Treasury yield above 5%, the market is pricing the next move in rates rather than a break in earnings.",
    "advantage": "When a client asks whether Tuesday's rebound means anything, separate the index move from what drove it. Compare how much of the recovery came from banks and pipelines against the miners that gave back ground as gold slipped 0.42%. Check which of the client's holdings sit in the sectors that lagged before the central bank decisions on October 27 and 28.",
    "numbers": [
      {
        "value": "36,107.96",
        "label": "S&P/TSX Composite close"
      },
      {
        "value": "+0.50%",
        "label": "TSX daily change"
      },
      {
        "value": "5.12%",
        "label": "US 10-year Treasury yield"
      },
      {
        "value": "$98.28",
        "label": "WTI December crude"
      }
    ],
    "chart": {
      "type": "bars",
      "title": "Share moves on the TSX, Tuesday",
      "headline": "+0.50%",
      "subtitle": "S&P/TSX Composite",
      "unit": "% change",
      "asof": "Oct. 20, 2026",
      "noun": "stocks",
      "decimals": 1,
      "highlight": "Constellation Software",
      "rows": [
        {
          "label": "Constellation Software",
          "value": 2.6
        },
        {
          "label": "TC Energy",
          "value": 1.3
        },
        {
          "label": "TD",
          "value": 1.2
        },
        {
          "label": "Enbridge",
          "value": 1.1
        },
        {
          "label": "RBC",
          "value": 1
        },
        {
          "label": "Shopify",
          "value": 1
        },
        {
          "label": "Scotiabank",
          "value": 0.9
        },
        {
          "label": "CIBC",
          "value": 0.9
        },
        {
          "label": "Cenovus",
          "value": -0.5
        },
        {
          "label": "Agnico Eagle",
          "value": -1
        },
        {
          "label": "Wheaton",
          "value": -1
        }
      ]
    },
    "non_independent": "",
    "tags": "entity:tsx,entity:wti,entity:gold,theme:boc-rate-path,theme:fed-rate-path"
  },
  {
    "subject": "market",
    "title": "Headline inflation is 3.1%, but the core measures the Bank of Canada prefers sit below 2%",
    "dek": "The gap between headline CPI and CPI-trim has moved from negative 0.5 points in February to 1.3 points in September, and the Oct. 28 decision turns on how it closes.",
    "brief": [
      "Headline CPI was 3.1% in September. :: That compares with 3.2% expected and 3.0% in August.",
      "The preferred core measures are below 2%. :: CPI-trim was 1.8% and CPI-median 1.9%.",
      "Fuel explains the gap. :: Gasoline was up 27.8% while prices excluding gasoline rose 2.2%.",
      "Swaps price a hike at about 78%. :: Surveyed economists expect a hold at 2.25% on Oct. 28.",
      "The next CPI report on Nov. 16 is the test. :: It will show whether the energy shock is broadening."
    ],
    "body": "Canadian consumer prices rose 3.1% in September from a year earlier, a number that arrives nine days before the Bank of Canada decides on Oct. 28 whether to raise a policy rate that stands at 2.25%. Headline inflation is above the 3% ceiling of the Bank target range. The two core measures the Bank prefers, CPI-trim at 1.8% and CPI-median at 1.9%, are both below the 2% target. Both facts are accurate, and the decision depends on which one the Bank believes will persist.\n\n## What the core measures are saying\n\nThe September report, released Oct. 19, came in 0.1 points below the 3.2% forecast in a Reuters poll. August was 3.0%. The monthly change was 0.1%, against 0.2% expected. CPI-trim eased to 1.8% from 1.9%, CPI-median to 1.9% from 2.0%, and CPI-common to 2.4% from 2.6%. {{down}} of the {{rows}} measures eased in September, and only headline CPI rose.\n\nThe gap between headline CPI and CPI-trim shows how far fuel has pulled the two apart. In February, headline inflation ran 0.5 points below CPI-trim. By September it ran 1.3 points above, the widest reading in the series.\n\nEnergy explains most of that gap. Gasoline prices were up 27.8% from a year earlier in September, according to figures drawn from Statistics Canada, and consumer prices excluding gasoline rose 2.2%. The core measures strip out or down-weight the largest price swings, so a fuel shock lifts headline inflation without lifting CPI-trim. WTI for December delivery traded near US$97.92 on Oct. 21, which keeps the fuel effect in the October and November data.\n\n## Why the Governor’s warning still matters\n\nGovernor Tiff Macklem said in Bangkok on Oct. 16 that “the risk that inflation broadens and becomes more persistent has gone up.” That sentence is about the path of core inflation, not its current level. A one-time fuel shock raises the price level once. It becomes a rate problem only if firms and workers begin to treat higher prices as permanent and build them into wages and contracts.\n\nThe September data does not yet show that. CPI-trim and CPI-median have both fallen since February. The labour market points the same way: the Oct. 9 Labour Force Survey recorded 68,300 net job losses and an unemployment rate of 6.5%. Weak hiring reduces the pressure for wage-led inflation.\n\nMarkets are not pricing that reading. Swaps put the odds of a hike near 78% on Oct. 20, up from about 60% earlier, according to Brown Brothers Harriman strategist Elias Haddad. Five Bay Street economists surveyed by Canadian Mortgage Professional expected a hold, and RBC economist Abbey Xu expects 2.25% through 2026. The September report does not show the broadening that the Governor described as the risk.\n\n## How a hike would reach mortgages and the dollar\n\nA hike reaches households in two stages. Variable-rate mortgages and lines of credit reprice at once, because they are priced off the policy rate. Fixed mortgage rates respond to Government of Canada bond yields, which tend to move on hike expectations, so part of a decision is often priced before it arrives.\n\nThe currency adds a second channel. The Federal Reserve raised its target range on Sept. 16 to 3.75% to 4.00%, which puts it 1.50 to 1.75 percentage points above the Bank of Canada rate. The Canadian dollar traded near 71.08 U.S. cents on Oct. 21, and USD/CAD moved to 1.4106 from 1.4075 after the CPI release. A weaker dollar raises the price of imports, which would feed back into the same headline number the Bank is trying to read through. The next CPI report, on Nov. 16, is the first test of whether the energy shock is spreading.",
    "advantage": "When a client hears 3.1% inflation and expects higher rates, set the headline figure beside the core measures the Bank of Canada prefers: CPI-trim at 1.8% and CPI-median at 1.9%. Ask how much of the client's debt is variable-rate or renewing before the October 28 decision, and note that the November 16 CPI report will show whether the energy shock is broadening.",
    "numbers": [
      {
        "value": "3.1%",
        "label": "September CPI year over year"
      },
      {
        "value": "1.8%",
        "label": "CPI-trim year over year"
      },
      {
        "value": "2.25%",
        "label": "Bank of Canada policy rate"
      },
      {
        "value": "78%",
        "label": "Swaps-implied hike odds Oct 20"
      }
    ],
    "chart": {
      "type": "compare",
      "title": "Canada inflation, year over year",
      "headline": "3.1%",
      "subtitle": "Headline against the core measures",
      "unit": "% year over year",
      "asof": "Sept. 2026",
      "noun": "measures",
      "decimals": 1,
      "names": [
        "August",
        "September"
      ],
      "highlight": "Headline CPI",
      "rows": [
        {
          "label": "Headline CPI",
          "a": 3,
          "b": 3.1
        },
        {
          "label": "CPI-trim",
          "a": 1.9,
          "b": 1.8
        },
        {
          "label": "CPI-median",
          "a": 2,
          "b": 1.9
        },
        {
          "label": "CPI-common",
          "a": 2.6,
          "b": 2.4
        }
      ]
    },
    "non_independent": "",
    "tags": "entity:boc,entity:macklem,entity:statcan,theme:inflation-canada,theme:boc-rate-path"
  }
];
