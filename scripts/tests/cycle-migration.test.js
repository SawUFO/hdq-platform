"use strict";
// Run:  node --test scripts/tests/
// No network, no D1, no production data. Fixtures are built in a temp folder from
// the real Dec 9 morning files; the rollback test uses a throwaway in-memory SQLite.

const test = require("node:test");
const assert = require("node:assert/strict");
const fs = require("fs");
const os = require("os");
const path = require("path");

const SCRIPTS = path.join(__dirname, "..");
const { validate } = require(path.join(SCRIPTS, "validate-seed.js"));
const { parseHeader } = require(path.join(SCRIPTS, "cycle-header.js"));
const preflight = require(path.join(SCRIPTS, "preflight-slugs.js"));
const rollback = require(path.join(SCRIPTS, "rollback.js"));
const { parseInserts, checkCycleStatements } = require(path.join(SCRIPTS, "cycle-sql.js"));
const { validatePair } = require(path.join(SCRIPTS, "cycle-header.js"));
const { parseArticles } = require(path.join(SCRIPTS, "validate-seed.js"));
const { spawnSync } = require("child_process");

const NOW = "2026-12-10T00:00:00";
const read = (rel) => fs.readFileSync(path.join(SCRIPTS, rel), "utf8");

function statements(sql) {
  const idx = [...sql.matchAll(/INSERT OR REPLACE INTO articles/g)].map((m) => m.index);
  return idx.map((s, i) => sql.slice(s, idx[i + 1] ?? sql.length));
}
const firstSlug = (stmt) => /VALUES \(\s*'([^']*)'/.exec(stmt)[1];

function headerFor(lang, o) {
  return [
    "-- hdq-cycle: 1", "-- kind: article", `-- cycle_id: ${o.cycle}`, "-- slot: 0700",
    "-- date: 2026-12-09", `-- language: ${lang}`, `-- articles: ${o.n}`,
    ...(o.corrections || []).map((s) => `-- correction_of: ${s}`), "", "",
  ].join("\n");
}

// The first n articles of the real Dec 9 files, renamed to carry cycle and article number.
function cycleFixture({ n = 3, cycle = "2026-12-09-01", seq = "01", corrections } = {}) {
  const en = statements(read("daily/dec-09-2026.sql")).slice(0, n);
  const fr = statements(read("daily-fr/dec-09-2026-fr.sql")).slice(0, n);
  const map = new Map();
  [en, fr].forEach((list) => list.forEach((s, i) => {
    const old = firstSlug(s);
    map.set(old, old.replace(/^(\d{4}\/\d{2}\/\d{2}\/)/, `$1c${seq}-a${i + 1}-`));
  }));
  const rename = (s) => { for (const [o, nw] of map) s = s.split(`'${o}'`).join(`'${nw}'`); return s; };
  const o = { n, cycle, corrections };
  return {
    enStmts: en.map(rename), frStmts: fr.map(rename),
    enSlugs: en.map((s) => map.get(firstSlug(s))), frSlugs: fr.map((s) => map.get(firstSlug(s))),
    enText: headerFor("en", o) + en.map(rename).join(""),
    frText: headerFor("fr", { ...o }) + fr.map(rename).join(""),
    header: headerFor,
    o,
  };
}

function mkroot(files) {
  const root = fs.mkdtempSync(path.join(os.tmpdir(), "hdq-cycle-"));
  for (const d of ["daily", "daily-fr"]) fs.mkdirSync(path.join(root, d));
  for (const [rel, text] of Object.entries(files)) fs.writeFileSync(path.join(root, rel), text);
  return root;
}
const run = (root, ed, file) => validate(ed, file, { root, now: NOW });
const has = (list, frag) => list.some((m) => m.includes(frag));

// ---------- legacy behaviour is unchanged ----------

test("legacy files with no header validate exactly as before", () => {
  assert.deepEqual(validate("en", "dec-09-2026.sql", { now: NOW }).errors, []);
  assert.deepEqual(validate("fr", "dec-09-2026-fr.sql", { now: NOW }).errors, []);
});

test("three Morning articles with no header still fail the legacy five-desk rule", () => {
  const f = cycleFixture();
  const root = mkroot({ "daily/three.sql": f.enStmts.join("") });
  const r = run(root, "en", "three.sql");
  assert.ok(has(r.errors, "five ordered Morning desks"), r.errors.join("\n"));
});

// ---------- header parsing ----------

test("header: valid block parses; format, keys and values are strict", () => {
  const ok = parseHeader(headerFor("en", { n: 2, cycle: "2026-12-09-07" }));
  assert.equal(ok.present, true);
  assert.deepEqual(ok.errors, []);
  assert.equal(ok.seq, "07");
  assert.equal(parseHeader("INSERT OR REPLACE INTO articles").present, false);
  const bad = (txt, frag) => assert.ok(has(parseHeader(txt).errors, frag), `${frag} in ${parseHeader(txt).errors}`);
  bad("-- hdq-cycle: 2\n", "not supported");
  bad("-- hdq-cycle: 1\n-- kind: article\n", 'missing "cycle_id"');
  bad(headerFor("en", { n: 1, cycle: "2026-12-9-1" }), "YYYY-MM-DD-NN");
  bad(headerFor("en", { n: 1, cycle: "2026-12-09-01" }).replace("-- slot: 0700", "-- slot: 0700\n-- colour: red"), 'unknown header key "colour"');
  bad(headerFor("en", { n: 1, cycle: "2026-12-09-01" }).replace("-- articles: 1", "-- articles: 0"), "1 to 20");
  bad(headerFor("en", { n: 1, cycle: "2026-12-09-01" }).replace("-- kind: article", "-- kind: lead"), "must be one of");
});

// ---------- cycle files ----------

test("cycle: 3-article and 1-article files pass with no five-desk rule, EN and FR", () => {
  for (const n of [3, 1]) {
    const f = cycleFixture({ n });
    const root = mkroot({ "daily/c.sql": f.enText, "daily-fr/c-fr.sql": f.frText });
    assert.deepEqual(run(root, "en", "c.sql").errors, [], `EN n=${n}`);
    const fr = run(root, "fr", "c-fr.sql");
    assert.deepEqual(fr.errors, [], `FR n=${n}: ${fr.errors.join("\n")}`);
    assert.equal(fr.count, n);
  }
});

test("cycle: count, language, date and numbering rules", () => {
  const f = cycleFixture();
  const root = (en) => mkroot({ "daily/c.sql": en });
  assert.ok(has(run(root(f.enText.replace("-- articles: 3", "-- articles: 4")), "en", "c.sql").errors, "declares 4 article(s) but the file defines 3"));
  assert.ok(has(run(root(f.enText.replace("-- language: en", "-- language: fr")), "en", "c.sql").errors, "does not match the en edition"));
  assert.ok(has(run(root(f.enText.replace("-- cycle_id: 2026-12-09-01", "-- cycle_id: 2026-12-10-01")), "en", "c.sql").errors, "cycle_id date 2026-12-10 does not match header date"));
  // slug pattern: missing prefix, wrong cycle number, duplicate article number
  const noPrefix = f.enText.split(f.enSlugs[0]).join(f.enSlugs[0].replace("c01-a1-", ""));
  assert.ok(has(run(root(noPrefix), "en", "c.sql").errors, "slug must look like YYYY/MM/DD/c01-aN-some-name"));
  const wrongSeq = f.enText.split(f.enSlugs[1]).join(f.enSlugs[1].replace("c01-", "c02-"));
  assert.ok(has(run(root(wrongSeq), "en", "c.sql").errors, "slug cycle number c02 does not match cycle_id"));
  const dupNum = f.enText.split(f.enSlugs[1]).join(f.enSlugs[1].replace("-a2-", "-a1-"));
  assert.ok(has(run(root(dupNum), "en", "c.sql").errors, "article number a1 is used twice"));
});

test("cycle: every article must carry advisor-v1", () => {
  const f = cycleFixture();
  const stripped = f.enText.replace("<!-- hdq-presentation:advisor-v1 -->\n", "");
  const r = run(mkroot({ "daily/c.sql": stripped }), "en", "c.sql");
  assert.ok(has(r.errors, "requires advisor-v1 on every article"), r.errors.join("\n"));
});

test("cycle: a slug already defined elsewhere is refused unless declared a correction", () => {
  const f = cycleFixture();
  const old = f.enStmts.join(""); // same slugs, no header: a legacy file already in the folder
  const refused = run(mkroot({ "daily/c.sql": f.enText, "daily/old.sql": old }), "en", "c.sql");
  assert.ok(has(refused.errors, "already defined in old.sql. A cycle file does not overwrite"), refused.errors.join("\n"));

  const g = cycleFixture({ corrections: [f.enSlugs[1]] });
  const allowed = run(mkroot({ "daily/c.sql": g.enText, "daily/old.sql": old }), "en", "c.sql");
  assert.ok(has(allowed.errors, f.enSlugs[0]), "other slugs are still refused");
  assert.ok(!has(allowed.errors, f.enSlugs[1]), "the declared correction is not refused");
  assert.ok(has(allowed.warnings, `[${f.enSlugs[1]}]: also defined in old.sql; seeding replaces`));

  const phantom = cycleFixture({ corrections: ["2026/12/09/c01-a9-not-in-this-file"] });
  assert.ok(has(run(mkroot({ "daily/c.sql": phantom.enText }), "en", "c.sql").errors, "does not define it"));
});

test("cycle: a cycle id is used once per language", () => {
  const f = cycleFixture();
  const r = run(mkroot({ "daily/c.sql": f.enText, "daily/dup.sql": f.enText }), "en", "c.sql");
  assert.ok(has(r.errors, "cycle_id 2026-12-09-01 is already used by dup.sql"), r.errors.join("\n"));
  const fr = run(mkroot({ "daily/c.sql": f.enText, "daily-fr/c-fr.sql": f.frText }), "fr", "c-fr.sql");
  assert.deepEqual(fr.errors, [], "EN and FR share the id without conflict");
});

test("cycle: French twin is found by cycle id and paired one to one", () => {
  const f = cycleFixture();
  const files = (fr) => mkroot({ "daily/c.sql": f.enText, "daily-fr/c-fr.sql": fr });
  // different cycle id in the French header: no English file carries it
  let r = run(files(f.frText.replace("-- cycle_id: 2026-12-09-01", "-- cycle_id: 2026-12-09-02").split("c01-").join("c02-")), "fr", "c-fr.sql");
  assert.ok(has(r.errors, "expected exactly one English cycle file with cycle_id 2026-12-09-02"), r.errors.join("\n"));
  // the English twin is a legacy file (no header): nothing in scripts/daily carries the cycle id
  r = run(mkroot({ "daily/c.sql": f.enStmts.join(""), "daily-fr/c-fr.sql": f.frText }), "fr", "c-fr.sql");
  assert.ok(has(r.errors, "expected exactly one English cycle file with cycle_id 2026-12-09-01 in scripts/daily/, found 0"), r.errors.join("\n"));
  // two English files claim the cycle id: refused, whatever order a scan would meet them in
  r = run(mkroot({ "daily/a.sql": f.enText, "daily/b.sql": f.enText, "daily-fr/c-fr.sql": f.frText }), "fr", "c-fr.sql");
  assert.ok(has(r.errors, "found 2 (a.sql, b.sql)"), r.errors.join("\n"));
  // en_slug pointed at another article: per-row number check plus the pair check
  const first = f.frStmts[0];
  const at = first.lastIndexOf(f.enSlugs[0]);
  const swapped = first.slice(0, at) + f.enSlugs[1] + first.slice(at + f.enSlugs[0].length);
  const mixed = f.header("fr", f.o) + [swapped, ...f.frStmts.slice(1)].join("");
  r = run(files(mixed), "fr", "c-fr.sql");
  assert.ok(has(r.errors, "must carry the same cycle and article number (c01-a1)"), r.errors.join("\n"));
  assert.ok(has(r.errors, "is already the twin of"), r.errors.join("\n"));
  assert.ok(has(r.errors, "names it as en_slug"), r.errors.join("\n"));
});

test("pair: a bijection, correction twins included", () => {
  const f = cycleFixture();
  const en = { filename: "c.sql", header: parseHeader(f.enText), rows: parseArticles(f.enText) };
  const frWith = (txt) => ({ filename: "c-fr.sql", header: parseHeader(txt), rows: parseArticles(txt) });
  assert.deepEqual(validatePair(en, frWith(f.frText)), []);

  // different article counts, different slot
  const two = cycleFixture({ n: 2 });
  assert.ok(has(validatePair(en, frWith(two.frText)), "header articles differs"));
  assert.ok(has(validatePair(en, frWith(f.frText.replace("-- slot: 0700", "-- slot: 1100"))), "header slot differs"));

  // a correction declared on one side only
  const enC = cycleFixture({ corrections: [f.enSlugs[1]] });
  const enSide = { filename: "c.sql", header: parseHeader(enC.enText), rows: parseArticles(enC.enText) };
  assert.ok(has(validatePair(enSide, frWith(f.frText)), "correction twins must be declared on both sides"));

  // declared on both sides: the French correction is matched by en_slug, not by slug pattern
  const frC = f.header("fr", { ...f.o, corrections: [f.frSlugs[1]] }) + f.frStmts.join("");
  assert.deepEqual(validatePair(enSide, frWith(frC)), []);
  // ...and the wrong French row declared instead is caught
  const frWrong = f.header("fr", { ...f.o, corrections: [f.frSlugs[2]] }) + f.frStmts.join("");
  assert.ok(has(validatePair(enSide, frWith(frWrong)), "correction twins must be declared on both sides"));
});

// ---------- D1 overwrite guard ----------

test("preflight: query, wrangler parsing and the refusal rules", () => {
  assert.equal(preflight.existingQuery(["a/b", "c'd"]), "SELECT * FROM articles WHERE slug IN ('a/b', 'c''d');\n");
  assert.throws(() => preflight.existingQuery([]));
  const rows = preflight.rowsFromWranglerJson(JSON.stringify([{ results: [{ slug: "s1" }, { slug: "s2" }], success: true }]));
  assert.deepEqual(rows.map((r) => r.slug), ["s1", "s2"]);
  assert.throws(() => preflight.rowsFromWranglerJson(JSON.stringify([{ success: false }])), /failed/);
  assert.throws(() => preflight.rowsFromWranglerJson("not json"), /not JSON/);
  // fail closed: an empty or malformed result is never read as "nothing exists"
  for (const bad of ["{}", "[]", "[{}]", '[{"success":true}]', '{"results":[],"success":true}', "null", '[{"results":[],"success":true},{"results":[],"success":true}]', '[{"results":"x","success":true}]']) {
    assert.throws(() => preflight.rowsFromWranglerJson(bad), /wrangler|expected|result/, `should refuse ${bad}`);
  }
  assert.deepEqual(preflight.rowsFromWranglerJson('[{"results":[],"success":true}]'), [], "a successful empty result is fine");
  assert.throws(() => preflight.checkArticleRows([{ slug: "other" }], ["s1"]), /not asked for/);
  assert.throws(() => preflight.checkArticleRows([{ slug: "s1" }, { slug: "s1" }], ["s1"]), /twice/);
  assert.throws(() => preflight.checkArticleRows([{ title: "x" }], ["s1"]), /no text slug/);

  const slugs = ["s1", "s2", "s3"];
  const legacy = preflight.checkExisting({ slugs, existing: ["s2"], cycle: false });
  assert.deepEqual(legacy.errors, []);
  assert.equal(legacy.warnings.length, 1);
  const refused = preflight.checkExisting({ slugs, existing: ["s2"], cycle: true });
  assert.ok(has(refused.errors, "[s2] is already in D1 and the file does not declare it"));
  const declared = preflight.checkExisting({ slugs, existing: ["s2"], cycle: true, corrections: ["s2"] });
  assert.deepEqual(declared.errors, []);
  const nothing = preflight.checkExisting({ slugs, existing: [], cycle: true, corrections: ["s2"] });
  assert.ok(has(nothing.errors, "nothing to correct"));
  assert.deepEqual(preflight.checkExisting({ slugs, existing: [], cycle: true }).errors, []);
});

// ---------- rollback restores what was there ----------

let sqlite = null;
try { sqlite = require("node:sqlite"); } catch { /* older Node: the rollback test is skipped */ }

test("rollback: seed then restore returns articles and charts to the exact prior state", { skip: !sqlite && "node:sqlite not available" }, () => {
  const db = new sqlite.DatabaseSync(":memory:");
  db.exec(read("schema.sql"));
  for (const c of ["hero_caption TEXT", "sources_text TEXT", "en_slug TEXT"]) db.exec(`ALTER TABLE articles ADD COLUMN ${c}`);
  // the live charts table, foreign key included (read from D1 on 2026-12-09)
  db.exec(`CREATE TABLE charts (id INTEGER PRIMARY KEY AUTOINCREMENT, article_slug TEXT NOT NULL, desk TEXT NOT NULL,
    article_type TEXT NOT NULL, published_at TEXT NOT NULL, position_in_article INTEGER NOT NULL DEFAULT 1,
    chart_html TEXT NOT NULL, chart_caption TEXT, chart_title TEXT, chart_value TEXT, chart_change TEXT,
    chart_metadata TEXT, source_attribution TEXT, inherited_tags TEXT, extracted_at TEXT NOT NULL,
    FOREIGN KEY (article_slug) REFERENCES articles(slug))`);

  const f = cycleFixture({ n: 3 });
  const corrected = f.enSlugs[1];
  const tricky = "O'Brien's \"quote\"\nline two, é — ✓ ; DROP TABLE x;";
  const ins = db.prepare("INSERT INTO articles (slug, desk, article_type, title, dek, body_html, published_at, tags, toolkit_gated, hero_caption) VALUES (?,?,?,?,?,?,?,?,?,?)");
  ins.run("2026/12/08/untouched", "tax", "article", "Untouched", null, "<p>x</p>", "2026-12-08T07:00:00", "a,b", 1, null);
  ins.run(corrected, "tax", "article", "Original title", "Original dek", tricky, "2026-12-09T07:00:00", null, 0, "cap 'one'");
  const cins = { run: (slug, html, title, desk, at) => db.prepare(
    "INSERT INTO charts (article_slug, desk, article_type, published_at, chart_html, chart_title, extracted_at) VALUES (?,?,?,?,?,?,?)")
    .run(slug, desk, "article", at, html, title, "2026-12-09T12:00:00Z") };
  cins.run("2026/12/08/untouched", "<svg>1</svg>", "T1", "tax", "2026-12-08T07:00:00");
  cins.run(corrected, "<svg>old</svg>", "old chart", "tax", "2026-12-09T07:00:00");

  const snap = () => JSON.stringify({
    articles: db.prepare("SELECT * FROM articles ORDER BY id").all(),
    charts: db.prepare("SELECT * FROM charts ORDER BY id").all(),
  });
  const original = snap();

  // 1. before the seed: the backup queries, answered the way wrangler --json answers
  const blocks = rollback.backupQueries(f.enSlugs).trim().split("\n")
    .map((q) => ({ results: db.prepare(q).all(), success: true }));
  const before = rollback.splitBefore(JSON.stringify(blocks), f.enSlugs);
  assert.equal(before.articles.length, 1);
  assert.equal(before.charts.length, 1);
  const { sql, summary } = rollback.buildRestore({ slugs: f.enSlugs, before, label: "test" });
  assert.deepEqual(summary, { articles: 1, charts: 1 });

  // 2. the seed replaces one row and adds two; the extractor then rewrites charts
  const g = cycleFixture({ n: 3, corrections: [corrected] });
  db.exec(g.enText);
  db.exec(`DELETE FROM charts WHERE article_slug = '${corrected}'`); // the extractor rewrites a re-seeded article's charts
  for (const s of f.enSlugs) cins.run(s, "<svg>new</svg>", "new chart", "tax", "2026-12-09T07:00:00");
  assert.notEqual(snap(), original, "the seed must change the database for this test to mean anything");
  assert.equal(db.prepare("SELECT COUNT(*) AS n FROM articles").get().n, 4);

  // 3. the snapshot of the seeded state lets a restore prove nothing else has written since
  const seeded = rollback.splitBefore(JSON.stringify(blocks.map((_, i) => ({
    results: db.prepare(rollback.backupQueries(f.enSlugs).trim().split("\n")[i]).all(), success: true }))), f.enSlugs);
  const manifest = { edition: "en", cycle_id: "2026-12-09-01", commit: "c0ffee" };
  const afterDoc = rollback.makeAfter({ manifest, after: seeded });
  assert.deepEqual(rollback.guardRestore({ manifest: { ...manifest, format: 1 }, afterDoc, current: seeded }), []);
  const poked = JSON.parse(JSON.stringify(seeded));
  poked.articles[0].title = "edited by someone after the seed";
  assert.ok(has(rollback.guardRestore({ manifest: { ...manifest, format: 1 }, afterDoc, current: poked }), "something wrote to them since"));

  // 4. with the guard satisfied, the restore file puts everything back, byte for byte
  db.exec(sql);
  assert.equal(snap(), original);
});

test("rollback: fails closed on unsafe columns, short or malformed results, unexpected schemas", () => {
  assert.throws(() => rollback.buildRestore({ slugs: ["s"], before: { articles: [{ "a;b": 1 }], charts: [] }, label: "x" }), /unsafe column/);
  const ok = { results: [], success: true };
  const art = (o = {}) => ({ id: 1, slug: "s", desk: "d", article_type: "article", title: "t", body_html: "b", published_at: "2026-12-09T07:00:00", ...o });
  const split = (blocks) => rollback.splitBefore(JSON.stringify(blocks), ["s"]);
  assert.throws(() => split([ok]), /expected 2 wrangler result block/);
  assert.throws(() => split([ok, ok, ok]), /expected 2 wrangler result block/);
  assert.throws(() => split({}), /not a list/);
  assert.throws(() => split([{}, ok]), /does not report success/);
  assert.throws(() => split([ok, { results: [], success: false }]), /failed query/);
  assert.throws(() => split([{ results: [art({ title: undefined, body_html: undefined })], success: true }, ok]), /missing column/);
  assert.throws(() => split([{ results: [art({ slug: "elsewhere" })], success: true }, ok]), /does not define/);
  assert.throws(() => split([{ results: [art(), art({ id: 2 })], success: true }, ok]), /twice/);
  assert.throws(() => split([{ results: [art(), { ...art({ id: 2 }), extra: 1 }], success: true }, ok]), /same columns|twice/);
  assert.deepEqual(split([{ results: [art()], success: true }, ok]).articles.length, 1);
});

// ---------- review round 2: the automated path ----------

test("validate: a header-bearing file with no articles is refused, and only plain article inserts are allowed", () => {
  const f = cycleFixture();
  const head = f.header("en", f.o);
  const r0 = run(mkroot({ "daily/c.sql": head + "-- nothing here\n" }), "en", "c.sql");
  assert.ok(has(r0.errors, "defines at least one article"), r0.errors.join("\n"));
  // a legacy fix-up script with no inserts is still only a warning
  const legacy = run(mkroot({ "daily/fix.sql": "UPDATE articles SET title = 'x' WHERE slug = 'a';\n" }), "en", "fix.sql");
  assert.deepEqual(legacy.errors, []);

  const refuse = (extra, frag) => {
    const r = run(mkroot({ "daily/c.sql": f.enText + extra }), "en", "c.sql");
    assert.ok(has(r.errors, frag), `${extra.trim().slice(0, 40)} -> ${r.errors.join(" | ")}`);
  };
  refuse("\nUPDATE articles SET title = 'x' WHERE slug = 'other';\n", "A cycle file may contain nothing else");
  refuse("\nDELETE FROM charts;\n", "A cycle file may contain nothing else");
  refuse("\nINSERT OR REPLACE INTO charts (article_slug) VALUES ('x');\n", "A cycle file may contain nothing else");
  refuse("\nPRAGMA foreign_keys = OFF;\n", "A cycle file may contain nothing else");
  refuse("\nINSERT OR REPLACE INTO articles (slug, title) VALUES ('2026/12/09/c01-a9-x', 'a'), ('2026/12/09/c01-a8-y', 'b');\n", "One article per statement");
  refuse("\nINSERT OR REPLACE INTO articles (slug, title) VALUES ('2026/12/09/c01-a9-x', (SELECT 1));\n", "not a quoted string, a number or NULL");
  refuse("\ninsert or replace into articles (slug) values ('x');\n", "A cycle file may contain nothing else");
  // a semicolon or comment marker inside a string is data, not a second statement
  const ok = checkCycleStatements("INSERT OR REPLACE INTO articles (slug, title) VALUES ('s', 'a; DELETE FROM articles; -- b');\n", "t.sql");
  assert.deepEqual(ok.errors, []);
  assert.equal(ok.count, 1);
});

test("header: one spelling per number, and only real calendar dates", () => {
  const h = (mutate) => parseHeader(mutate(headerFor("en", { n: 3, cycle: "2026-12-09-01" })));
  const err = (txt, frag) => assert.ok(has(parseHeader(txt).errors, frag), `${frag} in ${parseHeader(txt).errors}`);
  err(headerFor("en", { n: 3, cycle: "2026-12-09-001" }), "YYYY-MM-DD-NN");
  err(headerFor("en", { n: 3, cycle: "2026-12-09-1" }), "YYYY-MM-DD-NN");
  err(headerFor("en", { n: 3, cycle: "2026-12-09-00" }), "YYYY-MM-DD-NN");
  err(headerFor("en", { n: 3, cycle: "2026-02-30-01" }), "not a real calendar date");
  err(headerFor("en", { n: 3, cycle: "2026-13-09-01" }), "not a real calendar date");
  assert.ok(has(h((t) => t.replace("-- date: 2026-12-09", "-- date: 2026-02-30")).errors, "real calendar date"));
  assert.ok(has(h((t) => t.replace("-- articles: 3", "-- articles: 03")).errors, "no leading zero"));
  assert.ok(has(h((t) => t.replace("-- articles: 3", "-- articles: 21")).errors, "1 to 20"));
  assert.ok(has(h((t) => t.replace(/\n\n$/, "\n-- correction_of: 2026/12/09/x\n-- correction_of: 2026/12/09/x\n\n")).errors, "twice"));
  assert.ok(has(h((t) => t.replace(/\n\n$/, "\n-- correction_of: 2026/02/30/x\n\n")).errors, "real calendar date"));
  for (const good of ["2026-12-09-01", "2026-12-09-09", "2026-12-09-10", "2026-12-09-99", "2026-12-09-100", "2026-12-09-123"]) {
    assert.deepEqual(parseHeader(headerFor("en", { n: 3, cycle: good })).errors, [], good);
  }
  // alternate spellings of the same article or cycle number in a slug are refused
  const f = cycleFixture();
  const root = (txt) => mkroot({ "daily/c.sql": txt });
  assert.ok(has(run(root(f.enText.split(f.enSlugs[0]).join(f.enSlugs[0].replace("-a1-", "-a01-"))), "en", "c.sql").errors, "slug must look like"));
  assert.ok(has(run(root(f.enText.split(f.enSlugs[0]).join(f.enSlugs[0].replace("c01-", "c1-"))), "en", "c.sql").errors, "slug must look like"));
  assert.ok(has(run(root(f.enText.split(f.enSlugs[0]).join(f.enSlugs[0].replace("c01-", "c001-"))), "en", "c.sql").errors, "slug must look like"));
});

test("trigger path: --require-cycle refuses legacy files, future dates and a header that is not at the top", () => {
  const f = cycleFixture();
  const root = mkroot({ "daily/c.sql": f.enText });
  const legacyRoot = mkroot({ "daily/legacy.sql": f.enStmts.join("") });
  const strict = (file, o = {}) => validate("en", file, { root, now: NOW, requireCycle: true, ...o });
  assert.deepEqual(strict("c.sql").errors, []);
  assert.ok(has(validate("en", "legacy.sql", { root: legacyRoot, now: NOW, requireCycle: true }).errors, "seeds cycle files only"));
  assert.ok(has(strict("c.sql", { allowFuture: true }).errors, "never allows a future publication date"));
  // manual behaviour of a legacy file does not change without the flag
  assert.ok(!has(validate("en", "legacy.sql", { root: legacyRoot, now: NOW }).errors, "seeds cycle files only"));
  // a header line anywhere but the top is ambiguous in every mode
  const buried = mkroot({ "daily/b.sql": "-- a note\n" + f.enText });
  for (const o of [{}, { requireCycle: true }]) {
    assert.ok(has(validate("en", "b.sql", { root: buried, now: NOW, ...o }).errors, "is not the first line of the file"));
  }
  // a wrong format number or missing key is a malformed header, refused as such
  for (const [from, to] of [["-- hdq-cycle: 1", "-- hdq-cycle: 2"], ["-- slot: 0700\n", ""]]) {
    const bad = mkroot({ "daily/c.sql": f.enText.replace(from, to) });
    assert.ok(strictOf(bad).errors.length > 0);
  }
  function strictOf(r) { return validate("en", "c.sql", { root: r, now: NOW, requireCycle: true }); }
});

// ---------- review round 2: replay and partial runs, backup binding ----------

const liveRowOf = (insert, id) => {
  const row = { id };
  for (const c of insert.cols) row[c] = insert.row[c].v;
  return row;
};

test("preflight: a replay is recognised by exact live values; partial and changed states fail closed", () => {
  const f = cycleFixture();
  const inserts = parseInserts(f.enText);
  const live = inserts.map((x, i) => liveRowOf(x, i + 1));
  const decide = (rows, corrections = []) => preflight.decideCycle({ states: preflight.liveStatus(inserts, rows), corrections });

  assert.equal(decide([]).status, "pending");
  assert.deepEqual(decide([]).errors, []);
  const replay = decide(live);
  assert.equal(replay.status, "applied", "every article live with the file's exact values: already applied");
  assert.deepEqual(replay.errors, []);
  // a replayed correction cycle is applied too, not a new correction and not a refusal
  assert.equal(decide(live, [f.enSlugs[1]]).status, "applied");

  // partial earlier run: some live and identical, some absent
  assert.ok(has(decide(live.slice(0, 1)).errors, "only part of this cycle is live"));
  assert.ok(has(decide(live.slice(0, 2)).errors, "only part of this cycle is live"));

  // same slug, different bytes: refused unless declared
  const changed = live.map((r, i) => (i === 1 ? { ...r, title: r.title + " (edited)" } : r));
  assert.ok(has(decide(changed).errors, "different content and the file does not declare it"));
  const declared = decide(changed, [f.enSlugs[1]]);
  assert.equal(declared.status, "pending");
  assert.ok(has(declared.warnings, "replaced in place as a declared correction"));
  // a declared correction of something that is not live
  assert.ok(has(decide([], [f.enSlugs[1]]).errors, "nothing to correct"));

  // type-aware: a quoted 'NULL' is the text NULL, not a null
  const t = parseInserts("INSERT OR REPLACE INTO articles (slug, dek, hero_caption) VALUES ('s', 'NULL', NULL);");
  assert.equal(preflight.liveStatus(t, [{ slug: "s", dek: "NULL", hero_caption: null }])[0].status, "identical");
  assert.equal(preflight.liveStatus(t, [{ slug: "s", dek: null, hero_caption: null }])[0].status, "different");
  assert.equal(preflight.liveStatus(t, [{ slug: "s", dek: "NULL", hero_caption: "x" }])[0].status, "different");
});

test("rollback: a backup is bound to its cycle, commit and exact file; both languages must verify first", () => {
  const f = cycleFixture();
  const make = (edition, text, slugs, commit = "abc123") => {
    const header = parseHeader(text);
    const before = { articles: [], charts: [] };
    const filename = edition === "en" ? "c.sql" : "c-fr.sql";
    const { sql } = rollback.buildRestore({ slugs, before, label: `${header.fields.cycle_id}.${edition}` });
    const manifest = rollback.makeManifest({ edition, filename, header, fileText: text, slugs, before, restoreSql: sql, commit });
    return { edition, filename, header, fileText: text, slugs, manifest, restoreSql: sql, commit };
  };
  const en = make("en", f.enText, f.enSlugs), fr = make("fr", f.frText, f.frSlugs);
  assert.deepEqual(rollback.verifyBackup(en), []);
  assert.deepEqual(rollback.verifyPair(en, fr), []);

  const bad = (o, frag, fn = rollback.verifyBackup) => assert.ok(has(fn(o), frag), `${frag} in ${fn(o).join(" | ")}`);
  bad({ ...en, fileText: en.fileText + "\n-- edited\n" }, "SQL file has changed");
  bad({ ...en, commit: "def456" }, "bound to commit abc123, not def456");
  bad({ ...en, commit: null }, "pass --commit");
  bad({ ...en, manifest: { ...en.manifest, commit: null } }, "not bound to a commit");
  bad({ ...en, manifest: { ...en.manifest, cycle_id: "2026-12-09-02" } }, "backup is for cycle 2026-12-09-02");
  bad({ ...en, edition: "fr" }, "backup is for the en edition");
  bad({ ...en, restoreSql: en.restoreSql + "DELETE FROM articles;\n" }, "restore file does not match");
  bad({ ...en, restoreSql: null }, "restore file is missing");
  const tampered = { ...en.manifest, before: { articles: [{ id: 1, slug: en.slugs[0] }], charts: [] } };
  bad({ ...en, manifest: tampered }, "do not match their recorded hash");
  bad({ ...en, slugs: en.slugs.slice(1) }, "slugs differ");

  // the pair: a missing or different second language fails the whole gate
  const otherCycle = make("fr", f.frText.replace("2026-12-09-01", "2026-12-09-02"), f.frSlugs);
  assert.ok(has(rollback.verifyPair(en, otherCycle), "English backup is cycle 2026-12-09-01 but French is 2026-12-09-02"));
  assert.ok(has(rollback.verifyPair(en, { ...fr, commit: "abc123", manifest: { ...fr.manifest, commit: "zzz" } }), "different commits"));
  assert.ok(has(rollback.verifyPair(en, { ...fr, fileText: fr.fileText + " " }), "fr: the SQL file has changed"));
});

test("rollback: command line gates the seed on both backups and the restore on an untouched state", () => {
  const f = cycleFixture();
  const root = mkroot({ "daily/c.sql": f.enText, "daily-fr/c-fr.sql": f.frText });
  const out = path.join(root, "out");
  const cli = (...args) => spawnSync(process.execPath, [path.join(SCRIPTS, "rollback.js"), ...args, "--root", root], { encoding: "utf8" });
  const empty = path.join(root, "empty.json");
  fs.writeFileSync(empty, JSON.stringify([{ results: [], success: true }, { results: [], success: true }]));
  const C = ["--commit", "abc123"];

  assert.match(cli("query", "en", "c.sql").stdout, /SELECT \* FROM articles WHERE slug IN/);
  assert.notEqual(cli("build", "en", "c.sql", empty, out).status, 0, "a cycle backup needs a commit");
  assert.equal(cli("build", "en", "c.sql", empty, out, ...C).status, 0);

  // the French backup does not exist yet: the pair gate refuses, so no seed may start
  let r = cli("verify-pair", "c.sql", "c-fr.sql", out, ...C);
  assert.notEqual(r.status, 0);
  assert.match(r.stderr, /no French backup found/);
  assert.equal(cli("build", "fr", "c-fr.sql", empty, out, ...C).status, 0);
  assert.equal(cli("verify-pair", "c.sql", "c-fr.sql", out, ...C).status, 0);
  assert.notEqual(cli("verify-pair", "c.sql", "c-fr.sql", out, "--commit", "other").status, 0, "wrong commit");
  assert.notEqual(cli("verify", "en", "c.sql", out).status, 0, "a commit-bound backup needs the commit confirmed");

  // the SQL file changes after the backup: refused
  fs.appendFileSync(path.join(root, "daily", "c.sql"), "\n-- changed\n");
  r = cli("verify", "en", "c.sql", out, ...C);
  assert.notEqual(r.status, 0);
  assert.match(r.stderr, /SQL file has changed/);
  fs.writeFileSync(path.join(root, "daily", "c.sql"), f.enText);

  // snapshot after the seed, then guard: unchanged passes, an intervening write is refused
  const art = { id: 7, slug: f.enSlugs[0], desk: "tax", article_type: "article", title: "t", body_html: "b", published_at: "2026-12-09T07:00:00" };
  const seeded = path.join(root, "seeded.json");
  fs.writeFileSync(seeded, JSON.stringify([{ results: [art], success: true }, { results: [], success: true }]));
  assert.equal(cli("snapshot", "en", "c.sql", seeded, out, ...C).status, 0);
  assert.equal(cli("guard", "en", "c.sql", seeded, out, ...C).status, 0);
  const later = path.join(root, "later.json");
  fs.writeFileSync(later, JSON.stringify([{ results: [{ ...art, title: "edited later" }], success: true }, { results: [], success: true }]));
  r = cli("guard", "en", "c.sql", later, out, ...C);
  assert.notEqual(r.status, 0);
  assert.match(r.stderr, /something wrote to them since/);
  assert.notEqual(cli("guard", "en", "c.sql", empty, out, ...C).status, 0, "rows gone is also a change");
});
