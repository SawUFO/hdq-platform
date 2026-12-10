#!/usr/bin/env node
"use strict";
/**
 * Rollback that restores what was there, not just what was added.
 *
 * A seed is INSERT OR REPLACE by slug, so undoing it by deleting the new rows would
 * destroy any row it replaced. This builds a full-row backup of every row the seed
 * can touch, and a restore file that puts them back exactly (same id, same columns),
 * and removes rows that did not exist before.
 *
 * Tables covered: articles (key slug) and charts (key article_slug), because the chart
 * extractor rewrites charts for the seeded slugs after the seed. charts.article_slug is a
 * FOREIGN KEY to articles.slug, so children are deleted before parents and inserted after.
 *
 * Binding. The backup is bound to the cycle, the commit and the hashes of the exact SQL
 * file, so a backup made for one file can never be applied for another. Both languages must
 * have a verified backup BEFORE either seed runs (verify-pair), and a restore is refused when
 * the live rows are no longer what the seed produced (guard), so an intervening write by
 * anyone is never overwritten by an old backup.
 *
 *   rollback.js query <en|fr> <file>
 *       prints one SELECT * per table. Run BEFORE the seed:
 *         wrangler d1 execute <db> --remote --json --file=<that sql> > before.json
 *   rollback.js build <en|fr> <file> <before.json> <outdir> [--commit <sha>]
 *       writes <outdir>/<name>.backup.json and <name>.restore.sql. A cycle file needs a commit
 *       (--commit, or GITHUB_SHA in the environment).
 *   rollback.js verify <en|fr> <file> <outdir> [--commit <sha>]
 *   rollback.js verify-pair <en-file> <fr-file> <outdir> [--commit <sha>]
 *       exit 1 unless the backup(s) exist and match the file, cycle, commit and hashes.
 *   rollback.js snapshot <en|fr> <file> <after.json> <outdir>
 *       AFTER the seed and the chart extraction: records what the seed left in the database.
 *   rollback.js guard <en|fr> <file> <current.json> <outdir> [--commit <sha>]
 *       before a restore: exit 1 unless the backup verifies and the live rows still equal the snapshot.
 *   (to roll back, only after guard passes)
 *       wrangler d1 execute <db> --remote --file=<outdir>/<name>.restore.sql
 *
 * Nothing here talks to a database. The workflow wiring is a separate, agreed step.
 */

const fs = require("fs");
const path = require("path");
const crypto = require("crypto");
const { sqlString, wranglerBlocks, load } = require("./preflight-slugs.js");

// Parent first: charts.article_slug REFERENCES articles(slug).
const TABLES = [
  { name: "articles", key: "slug" },
  { name: "charts", key: "article_slug" },
];
// Columns a row must carry to be restorable. Read from the live schemas on 2026-12-09.
const REQUIRED_COLS = {
  articles: ["id", "slug", "desk", "article_type", "title", "body_html", "published_at"],
  charts: ["id", "article_slug", "desk", "article_type", "published_at", "chart_html", "extracted_at"],
};
const IDENT = /^[A-Za-z_][A-Za-z0-9_]*$/;
const FORMAT = 1;

const sha = (x) => crypto.createHash("sha256").update(x).digest("hex");

// Deterministic JSON: object keys sorted at every level.
function canon(v) {
  if (Array.isArray(v)) return "[" + v.map(canon).join(",") + "]";
  if (v && typeof v === "object") return "{" + Object.keys(v).sort().map((k) => JSON.stringify(k) + ":" + canon(v[k])).join(",") + "}";
  return JSON.stringify(v === undefined ? null : v);
}
function canonicalRows(rows) {
  const out = {};
  for (const t of TABLES) out[t.name] = [...(rows[t.name] || [])].sort((a, b) => a.id - b.id);
  return canon(out);
}

function backupQueries(slugs) {
  const list = slugs.map(sqlString).join(", ");
  return TABLES.map((t) => `SELECT * FROM ${t.name} WHERE ${t.key} IN (${list});`).join("\n") + "\n";
}

function sqlValue(v) {
  if (v === null || v === undefined) return "NULL";
  if (typeof v === "number") return Number.isFinite(v) ? String(v) : "NULL";
  if (typeof v === "boolean") return v ? "1" : "0";
  return sqlString(v);
}

// before: { articles: [rows], charts: [rows] } as read from D1 before the seed.
function buildRestore({ slugs, before, label }) {
  const lines = [`-- Restore for ${label}: puts back every row the seed could replace, removes rows it added.`];
  const summary = {};
  const list = slugs.map(sqlString).join(", ");
  for (const t of [...TABLES].reverse()) lines.push(`DELETE FROM ${t.name} WHERE ${t.key} IN (${list});`);
  for (const t of TABLES) {
    const rows = before[t.name] || [];
    for (const row of rows) {
      const cols = Object.keys(row);
      for (const c of cols) if (!IDENT.test(c)) throw new Error(`unsafe column name "${c}" in ${t.name}`);
      lines.push(`INSERT INTO ${t.name} (${cols.join(", ")}) VALUES (${cols.map((c) => sqlValue(row[c])).join(", ")});`);
    }
    summary[t.name] = rows.length;
  }
  return { sql: lines.join("\n") + "\n", summary };
}

// Rows of one table, checked: objects, the columns a restore needs, the same columns on every
// row, an integer id, a key that was asked for, and no article slug twice.
function checkTableRows(table, rows, slugs) {
  const asked = new Set(slugs), ids = new Set(), keys = new Set();
  let colSet = null;
  for (const r of rows) {
    if (!r || typeof r !== "object" || Array.isArray(r)) throw new Error(`a ${table.name} result row is not an object`);
    const cols = Object.keys(r).sort().join(",");
    if (colSet === null) colSet = cols;
    else if (cols !== colSet) throw new Error(`${table.name} rows do not all have the same columns`);
    for (const c of REQUIRED_COLS[table.name]) if (!(c in r)) throw new Error(`${table.name} row is missing column "${c}"; refusing to build a backup from an unexpected schema`);
    if (!Number.isInteger(r.id)) throw new Error(`${table.name} row has no integer id`);
    if (ids.has(r.id)) throw new Error(`${table.name} id ${r.id} appears twice`);
    ids.add(r.id);
    const key = r[table.key];
    if (typeof key !== "string" || !asked.has(key)) throw new Error(`${table.name} returned a row for "${key}", which this file does not define`);
    if (table.name === "articles") {
      if (keys.has(key)) throw new Error(`articles returned slug "${key}" twice`);
      keys.add(key);
    }
  }
  return rows;
}

// wrangler prints one result block per statement, in order. Fails closed on any other shape.
function splitBefore(text, slugs) {
  const blocks = wranglerBlocks(text, TABLES.length);
  const before = {};
  TABLES.forEach((t, i) => { before[t.name] = checkTableRows(t, blocks[i].results, slugs); });
  return before;
}

// The record that ties a backup to one cycle, one commit and one exact file.
function makeManifest({ edition, filename, header, fileText, slugs, before, restoreSql, commit }) {
  return {
    format: FORMAT, edition, filename,
    cycle_id: header.present ? header.fields.cycle_id : null,
    commit: commit || null,
    fileSha256: sha(fileText),
    slugs,
    beforeSha256: sha(canonicalRows(before)),
    restoreSha256: sha(restoreSql),
    before,
  };
}

// Returns a list of problems; empty means the backup is bound to this file, cycle and commit.
function verifyBackup({ edition, filename, header, fileText, slugs, manifest, restoreSql, commit }) {
  const e = [];
  if (!manifest || manifest.format !== FORMAT) return ["backup manifest is missing or has an unknown format"];
  if (manifest.edition !== edition) e.push(`backup is for the ${manifest.edition} edition, not ${edition}`);
  if (manifest.filename !== filename) e.push(`backup was made for ${manifest.filename}, not ${filename}`);
  if (!header.present) e.push("not a cycle file");
  else if (manifest.cycle_id !== header.fields.cycle_id) e.push(`backup is for cycle ${manifest.cycle_id}, the file is cycle ${header.fields.cycle_id}`);
  if (manifest.fileSha256 !== sha(fileText)) e.push("the SQL file has changed since the backup was made (hash differs)");
  if (canon(manifest.slugs) !== canon(slugs)) e.push("the file's slugs differ from the slugs the backup covers");
  if (manifest.beforeSha256 !== sha(canonicalRows(manifest.before || {}))) e.push("the backed-up rows do not match their recorded hash");
  if (restoreSql === null || restoreSql === undefined) e.push("the restore file is missing");
  else {
    if (manifest.restoreSha256 !== sha(restoreSql)) e.push("the restore file does not match its recorded hash");
    try {
      const rebuilt = buildRestore({ slugs: manifest.slugs, before: manifest.before, label: `${manifest.cycle_id}.${manifest.edition}` }).sql;
      if (rebuilt !== restoreSql) e.push("the restore file is not what the backed-up rows produce");
    } catch (err) { e.push(`the backed-up rows cannot be turned into a restore: ${err.message}`); }
  }
  if (commit) {
    if (!manifest.commit) e.push("the backup is not bound to a commit");
    else if (manifest.commit !== commit) e.push(`backup is bound to commit ${manifest.commit}, not ${commit}`);
  } else if (manifest.commit) {
    e.push(`the backup is bound to commit ${manifest.commit}; pass --commit to confirm it`);
  }
  return e;
}

// Both languages, before either seed: each verifies, and they belong to the same cycle and commit.
function verifyPair(en, fr) {
  const e = [];
  const ve = verifyBackup(en), vf = verifyBackup(fr);
  e.push(...ve.map((m) => `en: ${m}`), ...vf.map((m) => `fr: ${m}`));
  if (en.manifest && fr.manifest) {
    if (en.manifest.cycle_id !== fr.manifest.cycle_id) e.push(`English backup is cycle ${en.manifest.cycle_id} but French is ${fr.manifest.cycle_id}`);
    if (en.manifest.commit !== fr.manifest.commit) e.push("the two backups are bound to different commits");
  }
  return e;
}

// What the seed (and the chart extractor) left behind. A restore is only safe while this is still true.
function makeAfter({ manifest, after }) {
  return { format: FORMAT, edition: manifest.edition, cycle_id: manifest.cycle_id, commit: manifest.commit, afterSha256: sha(canonicalRows(after)), after };
}
function guardRestore({ manifest, afterDoc, current }) {
  const e = [];
  if (!afterDoc || afterDoc.format !== FORMAT) return ["there is no snapshot of the seeded state, so a restore cannot be shown to be safe"];
  if (afterDoc.cycle_id !== manifest.cycle_id || afterDoc.edition !== manifest.edition || afterDoc.commit !== manifest.commit) {
    e.push("the snapshot belongs to a different cycle, edition or commit than the backup");
  }
  if (afterDoc.afterSha256 !== sha(canonicalRows(afterDoc.after || {}))) e.push("the snapshot does not match its recorded hash");
  if (sha(canonicalRows(current)) !== afterDoc.afterSha256) {
    e.push("the live rows are no longer what this cycle's seed produced: something wrote to them since. Restore refused so that later work is not overwritten; a person must decide.");
  }
  return e;
}

module.exports = {
  backupQueries, buildRestore, splitBefore, sqlValue, TABLES,
  makeManifest, verifyBackup, verifyPair, makeAfter, guardRestore, canonicalRows, sha,
};

// ---------- command line ----------

function parseArgs(argv) {
  const pos = [], flags = {};
  for (let i = 0; i < argv.length; i++) {
    if (argv[i] === "--commit") flags.commit = argv[++i];
    else if (argv[i] === "--root") flags.root = path.resolve(argv[++i]); // for tests
    else pos.push(argv[i]);
  }
  return { pos, flags };
}
const readJson = (f) => JSON.parse(fs.readFileSync(f, "utf8"));
const readOptional = (f) => (fs.existsSync(f) ? fs.readFileSync(f, "utf8") : null);

function context(edition, filename, outdir, commit, root) {
  const { header, slugs, text } = load(edition, filename, root);
  const name = `${header.present ? header.fields.cycle_id : path.basename(filename, ".sql")}.${edition}`;
  const base = path.join(outdir || ".", name);
  const manifestFile = base + ".backup.json";
  return { header, slugs, text, name, base, manifestFile, commit };
}

if (require.main === module) {
  const { pos, flags } = parseArgs(process.argv.slice(2));
  const [cmd] = pos;
  const commit = flags.commit || process.env.GITHUB_SHA || null;
  try {
    if (cmd === "query") {
      const { slugs } = load(pos[1], pos[2], flags.root);
      process.stdout.write(backupQueries(slugs));
    } else if (cmd === "build") {
      const [, edition, filename, beforeFile, outdir] = pos;
      const c = context(edition, filename, outdir, commit, flags.root);
      if (c.header.present && !commit) throw new Error("a cycle backup is bound to a commit: pass --commit <sha> (or set GITHUB_SHA)");
      const before = splitBefore(fs.readFileSync(beforeFile, "utf8"), c.slugs);
      const { sql, summary } = buildRestore({ slugs: c.slugs, before, label: c.name });
      const manifest = makeManifest({ edition, filename, header: c.header, fileText: c.text, slugs: c.slugs, before, restoreSql: sql, commit });
      fs.mkdirSync(outdir, { recursive: true });
      fs.writeFileSync(c.manifestFile, JSON.stringify(manifest, null, 2));
      fs.writeFileSync(c.base + ".restore.sql", sql);
      console.log(`OK: backup of ${summary.articles} article row(s) and ${summary.charts} chart row(s) written to ${c.base}.*`);
    } else if (cmd === "verify" || cmd === "guard") {
      const [, edition, filename, f3, f4] = pos;
      const outdir = cmd === "verify" ? f3 : f4;
      const c = context(edition, filename, outdir, commit, flags.root);
      const manifest = fs.existsSync(c.manifestFile) ? readJson(c.manifestFile) : null;
      if (!manifest) throw new Error(`no backup found at ${c.manifestFile}`);
      const errs = verifyBackup({ edition, filename, header: c.header, fileText: c.text, slugs: c.slugs, manifest, restoreSql: readOptional(c.base + ".restore.sql"), commit });
      if (cmd === "guard") {
        const afterFile = c.base + ".after.json";
        errs.push(...guardRestore({ manifest, afterDoc: fs.existsSync(afterFile) ? readJson(afterFile) : null, current: splitBefore(fs.readFileSync(f3, "utf8"), c.slugs) }));
      }
      if (errs.length) { for (const m of errs) console.error(`::error::${filename} ${m}`); process.exit(1); }
      console.log(cmd === "verify" ? `OK: backup for ${c.name} verifies against ${filename}.` : `OK: ${c.name} live rows match the seeded state; the restore may run.`);
    } else if (cmd === "verify-pair") {
      const [, enFile, frFile, outdir] = pos;
      const one = (edition, filename) => {
        const c = context(edition, filename, outdir, commit, flags.root);
        const manifest = fs.existsSync(c.manifestFile) ? readJson(c.manifestFile) : null;
        return { edition, filename, header: c.header, fileText: c.text, slugs: c.slugs, manifest, restoreSql: readOptional(c.base + ".restore.sql"), commit };
      };
      const en = one("en", enFile), fr = one("fr", frFile);
      const errs = [];
      if (!en.manifest) errs.push(`no English backup found for ${enFile}`);
      if (!fr.manifest) errs.push(`no French backup found for ${frFile}`);
      if (!errs.length) errs.push(...verifyPair(en, fr));
      if (errs.length) { for (const m of errs) console.error(`::error::${m}`); process.exit(1); }
      console.log(`OK: English and French backups for ${en.manifest.cycle_id} verify; the seed may run.`);
    } else if (cmd === "snapshot") {
      const [, edition, filename, afterFile, outdir] = pos;
      const c = context(edition, filename, outdir, commit, flags.root);
      if (!fs.existsSync(c.manifestFile)) throw new Error(`no backup found at ${c.manifestFile}`);
      const manifest = readJson(c.manifestFile);
      const after = splitBefore(fs.readFileSync(afterFile, "utf8"), c.slugs);
      fs.writeFileSync(c.base + ".after.json", JSON.stringify(makeAfter({ manifest, after }), null, 2));
      console.log(`OK: snapshot of ${after.articles.length} article row(s) and ${after.charts.length} chart row(s) written to ${c.base}.after.json`);
    } else {
      console.error("usage: rollback.js query|build|verify|verify-pair|snapshot|guard ... (see the header of this file)");
      process.exit(2);
    }
  } catch (e) {
    console.error(`::error::${e.message}`);
    process.exit(1);
  }
}
