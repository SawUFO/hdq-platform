#!/usr/bin/env node
"use strict";
/**
 * D1 overwrite guard. Seeds are INSERT OR REPLACE by unique slug, so a slug that
 * already exists is silently overwritten. validate-seed.js catches this against
 * other files in the repo; this guard catches it against what is actually in D1.
 *
 * Two steps, so the decision logic is testable with no database:
 *
 *   node scripts/preflight-slugs.js query <en|fr> <file>
 *       prints one SELECT for the slugs the file defines. The workflow runs it with
 *         wrangler d1 execute <db> --remote --json --file=<that sql>
 *
 *   node scripts/preflight-slugs.js check <en|fr> <file> <wrangler-output.json>
 *       reads that output and prints a status line, status=pending or status=applied
 *       (exit 0), or refuses (exit 1) when
 *         - the output is missing, malformed, not successful, or has the wrong shape
 *           (it fails closed: an empty "{}" or "[]" is never read as "nothing exists"),
 *         - a cycle file defines a slug that is already in D1 and does not declare
 *           it in "-- correction_of:", or
 *         - a cycle file declares a correction of a slug that is not in D1, or
 *         - only some of a cycle's articles are live (a partial earlier run).
 *       status=applied means every article in the file is already live with exactly the
 *       file's values: a replay of a cycle that already succeeded. It is never treated as
 *       a new correction and must not be seeded again.
 *       A legacy file (no cycle header) is never refused here for overwriting: it is
 *       reported as a warning, exactly as it behaves today.
 */

const fs = require("fs");
const path = require("path");
const { parseArticles } = require("./validate-seed.js");
const { parseHeader } = require("./cycle-header.js");
const { parseInserts, checkCycleStatements } = require("./cycle-sql.js");

const FOLDERS = { en: "daily", fr: "daily-fr" };

function sqlString(v) {
  return "'" + String(v).replace(/'/g, "''") + "'";
}

// Whole rows, so a replay can be recognised by its exact values, not just by the slug.
function existingQuery(slugs) {
  if (!slugs.length) throw new Error("no slugs to look up");
  return `SELECT * FROM articles WHERE slug IN (${slugs.map(sqlString).join(", ")});\n`;
}

// wrangler d1 execute --json prints [ { results: [...], success: true, meta }, ... ], one block per
// statement. Fails closed: anything that is not exactly that shape is an error, never "no rows".
function wranglerBlocks(text, expected = 1) {
  let data;
  try { data = JSON.parse(text); } catch { throw new Error("wrangler output is not JSON"); }
  if (!Array.isArray(data)) throw new Error("wrangler output is not a list of result blocks");
  if (data.length !== expected) throw new Error(`expected ${expected} wrangler result block(s), got ${data.length}`);
  data.forEach((b, i) => {
    if (!b || typeof b !== "object" || Array.isArray(b)) throw new Error(`wrangler result block ${i + 1} is not an object`);
    if (b.success === false) throw new Error("wrangler reported a failed query");
    if (b.success !== true) throw new Error(`wrangler result block ${i + 1} does not report success`);
    if (!Array.isArray(b.results)) throw new Error(`wrangler result block ${i + 1} has no results list`);
  });
  return data;
}

function rowsFromWranglerJson(text, expected = 1) {
  return wranglerBlocks(text, expected).flatMap((b) => b.results);
}

// Rows read back for a set of requested slugs: plain objects with a string slug that was
// asked for, each slug at most once.
function checkArticleRows(rows, slugs) {
  const asked = new Set(slugs), seen = new Set();
  for (const r of rows) {
    if (!r || typeof r !== "object" || typeof r.slug !== "string") throw new Error("a result row has no text slug column");
    if (!asked.has(r.slug)) throw new Error(`the query returned [${r.slug}], which was not asked for`);
    if (seen.has(r.slug)) throw new Error(`the query returned [${r.slug}] twice`);
    seen.add(r.slug);
  }
  return rows;
}

// Does a live value equal the value the file writes? Strings by exact text, numbers by value, NULL by null.
function sameValue(fileVal, live) {
  if (fileVal.t === "null") return live === null || live === undefined;
  if (fileVal.t === "number") return typeof live === "number" && live === fileVal.v;
  return typeof live === "string" && live === fileVal.v;
}

// For each article the file writes: "absent", "identical" (every column the file sets matches
// the live row exactly) or "different". fileRows come from cycle-sql.parseInserts.
function liveStatus(fileRows, liveRows) {
  const bySlug = new Map(liveRows.map((r) => [r.slug, r]));
  return fileRows.map(({ cols, row }) => {
    const slug = row.slug.v;
    const live = bySlug.get(slug);
    if (!live) return { slug, status: "absent" };
    const diff = cols.filter((c) => !sameValue(row[c], live[c]));
    return { slug, status: diff.length ? "different" : "identical", columns: diff };
  });
}

// Decides a cycle file from the live state. states is liveStatus() output.
// Returns { errors, warnings, status } with status "pending" or "applied".
function decideCycle({ states, corrections = [] }) {
  const errors = [], warnings = [];
  const declared = new Set(corrections);
  const abs = states.filter((x) => x.status === "absent");
  const same = states.filter((x) => x.status === "identical");
  const diff = states.filter((x) => x.status === "different");
  if (same.length === states.length) return { errors, warnings, status: "applied" };
  if (same.length && (abs.length || diff.length)) {
    errors.push(`only part of this cycle is live: ${same.length} of ${states.length} article(s) already match the file exactly. That is a partial earlier run; a person decides, nothing is seeded automatically.`);
  }
  for (const x of diff) {
    if (!declared.has(x.slug)) errors.push(`[${x.slug}] is already in D1 with different content and the file does not declare it as a correction. Refusing to overwrite. Add "-- correction_of: ${x.slug}" to the header if this is intended.`);
    else warnings.push(`[${x.slug}] is already in D1; replaced in place as a declared correction.`);
  }
  for (const slug of declared) {
    const x = states.find((y) => y.slug === slug);
    if (!x) errors.push(`[${slug}] is declared a correction but the file does not define it.`);
    else if (x.status === "absent") errors.push(`[${slug}] is declared a correction but is not in D1; there is nothing to correct.`);
  }
  return { errors, warnings, status: "pending" };
}

function checkExisting({ slugs, corrections = [], existing, cycle }) {
  const errors = [], warnings = [];
  const have = new Set(existing);
  const declared = new Set(corrections);
  for (const slug of slugs) {
    if (have.has(slug)) {
      if (!cycle) warnings.push(`[${slug}] is already in D1; seeding replaces it.`);
      else if (declared.has(slug)) warnings.push(`[${slug}] is already in D1; replaced in place as a declared correction.`);
      else errors.push(`[${slug}] is already in D1 and the file does not declare it as a correction. Refusing to overwrite. Add "-- correction_of: ${slug}" to the header if this is intended.`);
    }
  }
  for (const slug of declared) {
    if (!have.has(slug)) errors.push(`[${slug}] is declared a correction but is not in D1; there is nothing to correct.`);
  }
  return { errors, warnings };
}

function load(edition, filename, root = __dirname) {
  const folder = FOLDERS[edition];
  if (!folder) throw new Error(`edition must be en or fr, got "${edition}"`);
  if (!filename || /[\\/]/.test(filename) || filename.includes("..")) throw new Error("file must be a bare filename");
  const text = fs.readFileSync(path.join(root, folder, filename), "utf8");
  const header = parseHeader(text);
  if (header.present && header.errors.length) throw new Error(`cycle header invalid: ${header.errors.join(" ")}`);
  if (header.present) {
    // The backup and this guard are keyed by slug, so a cycle file may hold nothing but plain article inserts.
    const sql = checkCycleStatements(text, filename);
    if (sql.errors.length) throw new Error(sql.errors.join(" "));
  }
  const rows = parseArticles(text);
  if (header.present && !rows.length) throw new Error(`${filename}: a cycle file defines at least one article.`);
  return { header, slugs: rows.map((r) => r.slug), text };
}

module.exports = {
  existingQuery, wranglerBlocks, rowsFromWranglerJson, checkArticleRows, liveStatus, decideCycle,
  checkExisting, load, sqlString,
};

if (require.main === module) {
  const argv = process.argv.slice(2);
  const ri = argv.indexOf("--root");
  const root = ri >= 0 ? path.resolve(argv.splice(ri, 2)[1]) : __dirname; // --root is for tests
  const [cmd, edition, filename, jsonFile] = argv;
  try {
    const { header, slugs } = load(edition, filename, root);
    if (cmd === "query") {
      process.stdout.write(existingQuery(slugs));
    } else if (cmd === "check") {
      if (!jsonFile) throw new Error("check needs the wrangler output file");
      const live = checkArticleRows(rowsFromWranglerJson(fs.readFileSync(jsonFile, "utf8")), slugs);
      let result;
      if (header.present) {
        const text = fs.readFileSync(path.join(root, FOLDERS[edition], filename), "utf8");
        result = decideCycle({ states: liveStatus(parseInserts(text), live), corrections: header.fields.correction_of });
      } else {
        result = { ...checkExisting({ slugs, existing: live.map((r) => r.slug), cycle: false }), status: "pending" };
      }
      for (const w of result.warnings) console.warn(`::warning::${filename} ${w}`);
      if (result.errors.length) { for (const e of result.errors) console.error(`::error::${filename} ${e}`); process.exit(1); }
      console.log(`status=${result.status}`);
      console.log(`OK: ${filename} (${edition}) — ${result.status === "applied" ? "already applied, do not seed again" : "no unintended overwrite in D1"} (${slugs.length} slug(s) checked).`);
    } else {
      console.error("usage: preflight-slugs.js query|check <en|fr> <file> [wrangler.json]");
      process.exit(2);
    }
  } catch (e) {
    console.error(`::error::${e.message}`);
    process.exit(1);
  }
}
