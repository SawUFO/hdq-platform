// A stand-in for Cloudflare D1 built on Node's own SQLite, so the site's pages can be rendered in tests.
import { DatabaseSync } from 'node:sqlite';
import { readFileSync } from 'node:fs';

export function fakeD1(sqlFiles = []) {
  const db = new DatabaseSync(':memory:');
  for (const f of sqlFiles) db.exec(readFileSync(f, 'utf8'));
  return {
    raw: db,
    prepare(sql) {
      const st = db.prepare(sql);
      let args = [];
      const q = {
        bind: (...a) => { args = a; return q; },
        all: async () => ({ results: st.all(...args), success: true }),
        first: async col => { const r = st.get(...args); return r ? (col ? r[col] : r) : null; },
        run: async () => { const r = st.run(...args); return { success: true, meta: { changes: Number(r.changes) } }; },
        raw: async () => st.all(...args).map(r => Object.values(r)),
      };
      return q;
    },
    async batch(stmts) { return Promise.all(stmts.map(s => s.run())); },
  };
}
