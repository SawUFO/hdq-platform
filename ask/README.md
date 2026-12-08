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
