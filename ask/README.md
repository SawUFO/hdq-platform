# Ask HDQ

Backend of the Ask HDQ page (`/fund-intel`, also `/ask`; page code in `src/pages/fund-intel.js`).

- `worker.js` + `engine.js`: the `hdq-ask` Worker. Plans searches with Claude, searches the archive
  index in R2 (`hdq-ask-index`), answers citing only archive records. HDQ's own articles and charts
  are shown as earlier coverage, never as evidence.
- The archive index is built nightly in SawUFO/hdq-delivery (`search/`, `ask-index.yml`) and uploaded
  through `/ingest`, authenticated by GitHub OIDC (no stored key).
- `lane/`: exports our articles and charts to `hdq.json` on every article upload (`ask-hdq.yml`).
- `engine.js` is shared with hdq-delivery's `search/`; tokenizing must match `ask_index.py`.

## Public access limits

- Private editorial sources (`memory`) are never indexed or served.
- Browsers get record references only (source, title, date, locator, link). Record text is read server-side for Claude and never returned, because redistribution rights are not yet classified per source. Claude states facts in its own words, with no quotation over a short phrase.
- Per visitor IP: 40 searches and 8 plan/answer calls a minute (`ratelimits` in wrangler.toml).
- Daily cap: 200 Claude calls (about 100 questions) per UTC day, counted in R2 `usage/<date>.json`. After the cap the page still lists matching records, without a written answer.

## Fund Intel (`rn.js`, site page `src/pages/fund-intel-requests.js`)

A reader names a topic. Claude searches the web, writes one ordinary HDQ news article, and a second pass re-checks it against the same pages. It does not use the archive, the Ask index or the articles database.

- Site: `/fund-intel` (menu label and About card say Fund Intel) and `/fund-intel/<article>`. The earlier Ask HDQ page is still served, unlinked, at `/ask`. To put Ask HDQ back in the menu, point `/fund-intel` at `renderFundIntel` in `src/index.js` and restore the label in `src/shell.js` and the card in `src/pages/home.js`.
- What the reader typed decides the article (writer rule 2 in `rn.js`). A market, sector or theme is written as it is. A named fund, ETF, stock or product gets the market, sector or theme it belongs to, never the product itself. A named firm passes a news test: it is written about only if outlets independent of the firm have reported something in the last 30 days, with the firm's own statements attributed and no boilerplate, superlatives or "about the firm" section. If only the firm's own releases exist, the article becomes the market story the release belongs to, with the firm as one example. If neither exists the reader sees "No news on that today. Try a topic or a market theme." and no article is written. Good and bad news get the same neutral treatment.

- Steps (each its own request, so none outgrows the CPU budget): `POST /rn/start` reserves a slot, `/rn/write` searches and writes, `/rn/verify` re-checks and stores a draft, `/rn/promote` ("Get link") or anyone else opening the draft makes it permanent and listed. `GET /rn/get`, `/rn/list`, `/rn/health` are read-only. The site reaches them through the `RN` service binding in the main `wrangler.toml`.
- Storage: R2 `INDEX` under `rn/` only (`j/` jobs, `d/` drafts, `p/` permanent, `x/` deleted by the owner, `usage/`, `lim/`, `topic/`, `flight/`). Unshared drafts are deleted after 7 days; shared articles never expire unless the owner deletes one (below).
- Caps (per Toronto day; override with Worker variables): `RN_DAILY_ARTICLES` (10), `RN_DAILY_USD` (6, estimated), `RN_PER_VISITOR_DAILY` (3 per IP). `RN_LIMIT` is a burst limiter. A failed article gives its slot back; money already spent still counts.
- Switch off: set the Worker variable `RN_OFF` to `1` (the page then says it is not switched on). Check use and recent errors at `/rn/health`.
- Writer model: `RN_MODEL` variable, else `claude-sonnet-4-6`. Web search uses the same `ANTHROPIC_API_KEY` secret as Ask; it is on by default unless an organization admin has disabled it in the Claude Console.
- Rules the writer and an automatic gate enforce (`check()` in `rn.js`): length window, at least two distinct cited sources, no em dashes, no advice or sales language, no vague attribution, no quotation over 12 words, no angle brackets. House-voice examples are in `rn-style.js`.
- Independent sources (`independence()` in `rn.js`): at least two cited sources must be independent of the firm or issuer. Press-release wires (newswire.ca, prnewswire.com, businesswire.com, globenewswire.com and others), known copy sites, a firm's own website (matched on its name), "newsroom" and "press release" pages on company sites, any site the writer lists in `<non_independent>`, and any page repeating an eight-word run from one of those do not count. Change the lists at the top of that section of `rn.js`.
- Sales wording is a hard failure outside quotation marks ("industry-leading", "cementing", "pleased to", "trusted partner" and similar), as is an unattributed superlative about a firm ("the largest independent asset manager") and any section headed About, firm profile or company overview.
- The chart: every article needs one, supplied as data (`<chart>` JSON: bars, line or compare) and drawn by `rn-chart.js` as script-free SVG in the same card as the Daily charts (white card, grey header strip, slate bars with a gold value pill, light grid, italic source line). The article must state the chart's headline figure and at least half its values and name at least half its rows. If no honest chart can be built the request fails and the slot is given back. Counts and rankings in the text ("3 of the 9 series") are never typed by the writer: it writes placeholders such as `{{zero}}` and `{{rows}}` that `parseFields()` fills from the chart, and a hand-written count of the chart's rows is a hard failure. Articles stored before charts existed simply show none.
- Owner delete, no admin panel: open `https://hdq.ca/fund-intel/owner#<key>` once in the phone's normal browser. The page sends the key (never in the URL the server sees) to `POST /fund-intel/owner`, which checks it with the Ask Worker and stores it in an HttpOnly cookie for 400 days. A paired phone then sees a two-step Delete on every Fund Intel article and list row; nobody else gets any such markup. Delete (`POST /fund-intel/<article>/delete`) calls `POST /rn/delete`, which takes the article off the site at once and keeps a private copy under `rn/x/` for 30 days (restore by copying `record` back to `rn/p/<article>.json`, or `rn/d/` for a draft). The key itself is never stored: only its SHA-256 is, as `OWNER_KEY_SHA256` in `wrangler.toml`. To replace the key (lost phone, link shared by mistake), make a new one with `openssl rand -hex 16`, put `printf '%s' <key> | sha256sum` in `OWNER_KEY_SHA256`, deploy, and pair again; every old phone stops working. `keep_vars = true` in `wrangler.toml` stops a deploy from erasing variables set in the Cloudflare dashboard.
- Shared articles are `noindex` until `INDEX_SHARED` in `fund-intel-requests.js` is set to true.
- Tests: `node --test ask/tests/*.test.mjs` (writer, gate, caps, storage, delete, chart; scripted model, no network) and `node --test tests/fund-intel-requests.site.test.mjs` (pages, routing, escaping, owner pairing and delete; fake database and fake Ask Worker).
