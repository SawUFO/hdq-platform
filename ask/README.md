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
- If a topic names a specific fund, ETF, stock or product, the article covers the market, sector or theme it belongs to, never the product itself (writer rule 2 in `rn.js`).

- Steps (each its own request, so none outgrows the CPU budget): `POST /rn/start` reserves a slot, `/rn/write` searches and writes, `/rn/verify` re-checks and stores a draft, `/rn/promote` ("Get link") or anyone else opening the draft makes it permanent and listed. `GET /rn/get`, `/rn/list`, `/rn/health` are read-only. The site reaches them through the `RN` service binding in the main `wrangler.toml`.
- Storage: R2 `INDEX` under `rn/` only (`j/` jobs, `d/` drafts, `p/` permanent, `usage/`, `lim/`, `topic/`, `flight/`). Unshared drafts are deleted after 7 days; shared articles never expire; corrections are made in place, never by deleting.
- Caps (per Toronto day; override with Worker variables): `RN_DAILY_ARTICLES` (10), `RN_DAILY_USD` (6, estimated), `RN_PER_VISITOR_DAILY` (3 per IP). `RN_LIMIT` is a burst limiter. A failed article gives its slot back; money already spent still counts.
- Switch off: set the Worker variable `RN_OFF` to `1` (the page then says it is not switched on). Check use and recent errors at `/rn/health`.
- Writer model: `RN_MODEL` variable, else `claude-sonnet-4-6`. Web search uses the same `ANTHROPIC_API_KEY` secret as Ask; it is on by default unless an organization admin has disabled it in the Claude Console.
- Rules the writer and an automatic gate enforce (`check()` in `rn.js`): length window, at least two distinct cited sources, no em dashes, no advice or sales language, no vague attribution, no quotation over 12 words, no angle brackets. House-voice examples are in `rn-style.js`.
- Shared articles are `noindex` until `INDEX_SHARED` in `fund-intel-requests.js` is set to true.
- Tests: `node --test ask/tests/rn.test.mjs` (writer, caps, storage; scripted model, no network) and `node --test tests/fund-intel-requests.site.test.mjs` (pages, routing, escaping; fake database and fake Ask Worker).
