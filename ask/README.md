# Ask HDQ

Backend of the Ask HDQ page (`/fund-intel`, also `/ask`; page code in `src/pages/fund-intel.js`).

- `worker.js` + `engine.js`: the `hdq-ask` Worker. Plans searches with Claude, searches the archive
  index in R2 (`hdq-ask-index`), answers citing only archive records. HDQ's own articles and charts
  are shown as earlier coverage, never as evidence.
- The archive index is built nightly in SawUFO/hdq-delivery (`search/`, `ask-index.yml`) and uploaded
  through `/ingest`, authenticated by GitHub OIDC (no stored key).
- `lane/`: exports our articles and charts to `hdq.json` on every article upload (`ask-hdq.yml`).
- `engine.js` is shared with hdq-delivery's `search/`; tokenizing must match `ask_index.py`.
