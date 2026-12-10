#!/usr/bin/env node
/**
 * Pre-flight check for a daily SQL file, run by seed-d1.yml and seed-d1-fr.yml
 * BEFORE anything is written to D1. A failure stops the workflow with a clear
 * message instead of a wrangler error, or worse, a bad row reaching production.
 *
 * Usage: node scripts/validate-seed.js <en|fr> <filename> [--allow-future]
 *        (filename only, resolved against scripts/daily/ or scripts/daily-fr/)
 *
 * Errors (stop the seed):
 *   - an English run given a French-named file (...-fr.sql)
 *   - file missing from the edition's folder
 *   - slug not of the form YYYY/MM/DD/name, or its date differs from
 *     published_at's date (a Nov 10 story filed under a Nov 11 slug)
 *   - published_at malformed, or in the future (Toronto time). The front page
 *     leads with the newest published_at, so a future stamp displaces every
 *     real article until its time arrives. Pass --allow-future to schedule on
 *     purpose.
 *   - French only: en_slug not defined in any English file
 * Warnings (printed, seed continues):
 *   - the same slug twice in one file (the later statement wins)
 *   - no article statements at all (a fix-up script)
 *   - French only: en_slug missing, or the file is not named like a French file
 *   - the slug is also defined in another file in the same folder, so seeding
 *     this one overwrites that article (INSERT OR REPLACE)
 *
 * No dependencies; the SQL files are parsed with a small literal reader.
 */

const fs = require("fs");
const path = require("path");
const { validateArticleCharts } = require("./validate-chart-framework.js");
const { MARKER, FIRST_DATE, MORNING_DESKS, isAdvisorArticle } = require("../src/advisor-presentation.cjs");
const { parseHeader, validateCycleRows, findCycleIdReuse, findCycleFiles, hasStrayHeader, validatePair } = require("./cycle-header.js");
const { checkCycleStatements } = require("./cycle-sql.js");

const ROOT = __dirname;
const FOLDERS = { en: "daily", fr: "daily-fr" };

function fail(msgs) {
  for (const m of msgs) console.error(`::error::${m}`);
  process.exit(1);
}

// Splits "( 'a', 1, 'it''s' )" style content into top-level values. Strings
// use '' as the escaped quote; everything else is read up to the next comma.
function parseValues(src, start) {
  const out = [];
  let i = start;
  while (i < src.length) {
    while (/\s/.test(src[i])) i++;
    if (src[i] === ")") return { values: out, end: i + 1 };
    if (src[i] === "'") {
      let j = i + 1, s = "";
      for (;;) {
        if (j >= src.length) throw new Error("Unterminated string literal");
        if (src[j] === "'") {
          if (src[j + 1] === "'") { s += "'"; j += 2; continue; }
          break;
        }
        s += src[j++];
      }
      out.push(s);
      i = j + 1;
    } else {
      let j = i;
      while (j < src.length && src[j] !== "," && src[j] !== ")") j++;
      out.push(src.slice(i, j).trim());
      i = j;
    }
    while (/\s/.test(src[i])) i++;
    if (src[i] === ",") i++;
  }
  throw new Error("Unterminated VALUES list");
}

function parseArticles(src) {
  const rows = [];
  const re = /INSERT OR REPLACE INTO articles\s*\(([^)]*)\)\s*VALUES\s*\(/g;
  let m;
  while ((m = re.exec(src))) {
    const cols = m[1].split(",").map((c) => c.trim());
    const { values, end } = parseValues(src, re.lastIndex);
    re.lastIndex = end;
    if (values.length !== cols.length) {
      throw new Error(`Column count (${cols.length}) does not match value count (${values.length}) near slug ${values[0]}`);
    }
    const row = {};
    cols.forEach((c, k) => (row[c] = values[k]));
    rows.push(row);
  }
  return rows;
}

// "now" in Toronto as YYYY-MM-DDTHH:MM:SS, comparable with published_at text.
function torontoNow(date = new Date()) {
  const p = new Intl.DateTimeFormat("en-CA", {
    timeZone: "America/Toronto", hourCycle: "h23",
    year: "numeric", month: "2-digit", day: "2-digit",
    hour: "2-digit", minute: "2-digit", second: "2-digit",
  }).formatToParts(date).reduce((a, x) => ((a[x.type] = x.value), a), {});
  return `${p.year}-${p.month}-${p.day}T${p.hour}:${p.minute}:${p.second}`;
}

function validateAdvisorEdition(rows, edition, filename, errors, cycle = false) {
  const marked = rows.filter(row => row.body_html?.includes(MARKER));
  if (cycle && marked.length !== rows.length) {
    errors.push(`${filename}: a cycle file requires advisor-v1 on every article.`);
  }
  if (!marked.length) return;

  const date = marked[0].published_at?.slice(0, 10);
  const morning = marked[0].article_type === "article";
  // A cycle file is any number of articles (the header's "articles"), each on a
  // Morning desk, all dated alike. The legacy rule is kept, unchanged, for old files.
  const completeEdition = cycle
    ? rows.every(row => row.published_at?.slice(0, 10) === date)
    : morning
    ? rows.map(row => row.desk).join(",") === MORNING_DESKS.join(",")
      && rows.every(row => row.article_type === "article" && row.published_at?.slice(0, 10) === date)
    : rows.length === 1;
  if (cycle ? !completeEdition : (marked.length !== rows.length || !completeEdition)) {
    errors.push(cycle
      ? `${filename}: the articles of a cycle file must share one publication date.`
      : `${filename}: advisor-v1 requires five ordered Morning desks or one Thread, Weekend or Monthly article.`);
  }
  if (new Set(rows.map(row => row.slug)).size !== rows.length) {
    errors.push(`${filename}: a marked edition requires distinct slugs.`);
  }
  if (edition === "fr" && new Set(rows.map(row => row.en_slug).filter(Boolean)).size !== rows.length) {
    errors.push(`${filename}: a marked French edition requires one distinct English twin per article.`);
  }

  for (const row of marked) {
    const where = `${filename} [${row.slug}]`;
    if (!isAdvisorArticle(row)) errors.push(`${where}: advisor-v1 requires an eligible edition dated ${FIRST_DATE} or later and the marker on its first line.`);
    const lead = row.brief_html?.trim().match(/^<p(?:\s[^>]*)?>([\s\S]+)<\/p>$/i)?.[1];
    if (!lead || /<\/?p\b/i.test(lead) || !lead.replace(/<[^>]*>/g, "").trim()) {
      errors.push(`${where}: advisor-v1 brief_html must contain a single nonempty opening paragraph.`);
    }
    if (row.respond_html?.trim() && !/^null$/i.test(row.respond_html.trim())
        && !row.respond_html.replace(/<[^>]*>/g, "").trim()) {
      errors.push(`${where}: advisor-v1 respond_html must be empty or contain a substantive advisory implication.`);
    }
    if (row.prospect_html?.trim() && !/^null$/i.test(row.prospect_html.trim())) {
      errors.push(`${where}: advisor-v1 leaves prospect_html empty.`);
    }
    let findings;
    try { findings = JSON.parse(row.key_numbers); } catch { /* reported below */ }
    if (!Array.isArray(findings) || findings.some(f => typeof f?.value !== "string" || !f.value.trim() || typeof f.label !== "string" || !f.label.trim())) {
      errors.push(`${where}: advisor-v1 key_numbers must be a JSON array of nonempty value and label pairs.`);
    }
    if (morning && !row.body_html.includes('<div class="hdq-chart">')) {
      errors.push(`${where}: advisor-v1 Morning articles require the existing HDQ chart wrapper in body_html.`);
    }
    if (!row.body_html.slice(row.body_html.indexOf("\n") + 1).trim()) {
      errors.push(`${where}: advisor-v1 requires investigative content in body_html.`);
    }
  }
}

function validate(edition, filename, opts = {}) {
  const errors = [], warnings = [];
  const folder = FOLDERS[edition];
  if (!folder) return { errors: [`Edition must be "en" or "fr", got "${edition}".`], warnings };

  if (!filename || /[\\/]/.test(filename) || filename.includes("..")) {
    return { errors: [`sql_file must be a bare filename inside scripts/${folder}/, got "${filename}".`], warnings };
  }
  // French files are named ...-fr.sql (older ones ..._fr.sql or ...-fr-final.sql).
  const isFr = /(^|[-_])fr([-_][a-z0-9]+)*\.sql$/i.test(filename);
  if (edition === "en" && isFr) {
    errors.push(`"${filename}" is a French file. Run "Seed D1 Articles (French)" for it, not the English workflow.`);
  }
  if (edition === "fr" && !isFr) {
    // Only a warning: the file must still exist in scripts/daily-fr/, which is
    // what actually stops an English file being seeded into the French DB.
    warnings.push(`"${filename}" is not named like a French file (...-fr.sql); check it belongs in scripts/daily-fr/.`);
  }
  const root = opts.root || ROOT;
  const file = path.join(root, folder, filename);
  if (!fs.existsSync(file)) {
    const other = path.join(root, FOLDERS[edition === "en" ? "fr" : "en"], filename);
    errors.push(`scripts/${folder}/${filename} does not exist on this branch.` +
      (fs.existsSync(other) ? ` It exists in scripts/${FOLDERS[edition === "en" ? "fr" : "en"]}/ — wrong workflow?` : ""));
    return { errors, warnings };
  }
  if (errors.length) return { errors, warnings };

  let rows;
  const text = fs.readFileSync(file, "utf8");
  const header = parseHeader(text);
  const cycle = header.present;
  if (cycle && header.errors.length) {
    return { errors: header.errors.map((m) => `${filename}: ${m}`), warnings };
  }
  if (!cycle && hasStrayHeader(text)) {
    return { errors: [`${filename}: contains an "-- hdq-cycle:" line that is not the first line of the file, so it would be read as a legacy file. Put the header block at the very top or remove the line.`], warnings };
  }
  if (opts.requireCycle && opts.allowFuture) {
    return { errors: [`${filename}: the automated cycle path never allows a future publication date; scheduling ahead is a manual run.`], warnings };
  }
  if (!cycle && opts.requireCycle) {
    return { errors: [`${filename}: this path seeds cycle files only, and the file has no valid "-- hdq-cycle: 1" header at the top. Legacy files are seeded by the manual workflows.`], warnings };
  }
  try { rows = parseArticles(text); }
  catch (e) { return { errors: [`${filename}: ${e.message}`], warnings }; }
  if (cycle) {
    // The automated path may seed only plain article inserts: a stray UPDATE, DELETE, second row
    // or extra table would escape the slug-keyed backup and overwrite guard.
    const sql = checkCycleStatements(text, filename);
    errors.push(...sql.errors);
    if (!sql.errors.length && sql.count !== rows.length) {
      errors.push(`${filename}: ${sql.count} statement(s) but ${rows.length} article row(s) were read; the file must be one INSERT OR REPLACE per article and nothing else.`);
    }
  }
  if (!rows.length && cycle) {
    return { errors: [...errors, `${filename}: a cycle file defines at least one article, and this one defines none.`], warnings, count: 0 };
  }
  if (!rows.length) {
    // A fix-up script (UPDATE/DELETE only) is legitimate; the edition and
    // file-location checks above still applied.
    warnings.push(`${filename}: no "INSERT OR REPLACE INTO articles" statements, so no article checks were made.`);
    return { errors, warnings, count: 0 };
  }

  const now = opts.now || torontoNow();
  const seen = new Set();
  for (const r of rows) {
    const where = `${filename} [${r.slug}]`;
    const sm = /^(\d{4})\/(\d{2})\/(\d{2})\/[a-z0-9][a-z0-9-]*$/.exec(r.slug || "");
    if (!sm) errors.push(`${where}: slug must look like YYYY/MM/DD/some-name.`);
    if (seen.has(r.slug)) warnings.push(`${where}: slug appears twice in this file; the later statement wins.`);
    seen.add(r.slug);

    // Date-only stamps exist in early May files; read them as midnight.
    if (/^\d{4}-\d{2}-\d{2}$/.test(r.published_at || "")) r.published_at += "T00:00:00";
    const pm = /^(\d{4})-(\d{2})-(\d{2})T(\d{2}):(\d{2}):(\d{2})$/.exec(r.published_at || "");
    if (!pm) {
      errors.push(`${where}: published_at "${r.published_at}" must be YYYY-MM-DDTHH:MM:SS.`);
    } else {
      if (sm && `${sm[1]}-${sm[2]}-${sm[3]}` !== r.published_at.slice(0, 10)) {
        errors.push(`${where}: slug date ${sm[1]}-${sm[2]}-${sm[3]} does not match published_at ${r.published_at}.`);
      }
      if (!opts.allowFuture && r.published_at > now) {
        errors.push(`${where}: published_at ${r.published_at} is in the future (Toronto time is ${now}). ` +
          `It would take over the front page. Fix the timestamp, or re-run with allow_future ticked.`);
      }
    }
    if (pm) errors.push(...validateArticleCharts(r, where));
    if (edition === "fr") {
      if (!r.en_slug) warnings.push(`${where}: en_slug is missing, so this article has no English twin link.`);
    }
  }

  validateAdvisorEdition(rows, edition, filename, errors, cycle);
  if (cycle) errors.push(...validateCycleRows(header, rows, { edition, filename }));

  // Cross-file checks.
  const dir = path.join(root, folder);
  const others = fs.readdirSync(dir).filter((f) => f.endsWith(".sql") && f !== filename).sort();
  const bySlug = new Map();
  const enSlugs = new Map();
  const scan = (d, files, into) => {
    for (const f of files) {
      try {
        for (const r of parseArticles(fs.readFileSync(path.join(d, f), "utf8"))) into(r.slug, f, r);
      } catch { /* a legacy file we cannot parse is not this file's problem */ }
    }
  };
  scan(dir, others, (slug, f) => { if (!bySlug.has(slug)) bySlug.set(slug, f); });
  // A French cycle file is checked against the one English file that carries its cycle_id,
  // as a pair. Its twins are looked up in that file only, never by which file a scan met first.
  let pairedEn = null;
  if (edition === "fr" && cycle) {
    const enDir = path.join(root, FOLDERS.en);
    const twins = findCycleFiles(enDir, header.fields.cycle_id, "en");
    if (twins.length !== 1) {
      errors.push(`${filename}: expected exactly one English cycle file with cycle_id ${header.fields.cycle_id} in scripts/daily/, found ${twins.length}${twins.length ? ` (${twins.join(", ")})` : ""}.`);
    } else {
      const enText = fs.readFileSync(path.join(enDir, twins[0]), "utf8");
      const enHeader = parseHeader(enText);
      let enRows = null;
      try { enRows = parseArticles(enText); } catch (e) { errors.push(`${twins[0]}: ${e.message}`); }
      if (enHeader.errors.length) errors.push(...enHeader.errors.map((m) => `${twins[0]}: ${m}`));
      else if (enRows) {
        errors.push(...validatePair({ filename: twins[0], header: enHeader, rows: enRows }, { filename, header, rows }));
        pairedEn = enRows;
      }
    }
  }
  if (edition === "fr" && cycle) {
    for (const row of pairedEn || []) enSlugs.set(row.slug, row);
  } else if (edition === "fr") {
    const enDir = path.join(root, FOLDERS.en);
    scan(enDir, fs.readdirSync(enDir).filter((f) => f.endsWith(".sql")).sort(), (slug, file, row) => {
      if (!enSlugs.has(slug) || isAdvisorArticle(row)) enSlugs.set(slug, row);
    });
  }
  const corrections = new Set(cycle ? header.fields.correction_of : []);
  if (cycle) {
    const reuse = findCycleIdReuse(dir, filename, header);
    if (reuse) errors.push(`${filename}: cycle_id ${header.fields.cycle_id} is already used by ${reuse}. A cycle id is used once, never reused; a correction takes a new cycle id and names the slug in correction_of.`);
  }
  for (const r of rows) {
    if (bySlug.has(r.slug)) {
      if (cycle && !corrections.has(r.slug)) {
        errors.push(`${filename} [${r.slug}]: already defined in ${bySlug.get(r.slug)}. A cycle file does not overwrite; to replace it on purpose add "-- correction_of: ${r.slug}" to the header.`);
      } else {
        warnings.push(`${filename} [${r.slug}]: also defined in ${bySlug.get(r.slug)}; seeding replaces that article.`);
      }
    }
    if (edition === "fr" && r.en_slug && !enSlugs.has(r.en_slug) && !(cycle && !pairedEn)) {
      errors.push(`${filename} [${r.slug}]: en_slug "${r.en_slug}" is not defined in any scripts/daily/ file.`);
    }
    if (edition === "fr" && r.en_slug && enSlugs.has(r.en_slug)) {
      const en = enSlugs.get(r.en_slug);
      if ((isAdvisorArticle(en) || isAdvisorArticle(r))
          && (!isAdvisorArticle(en) || !isAdvisorArticle(r) || en.desk !== r.desk
              || en.article_type !== r.article_type || en.published_at !== r.published_at || en.hero_image !== r.hero_image)) {
        errors.push(`${filename} [${r.slug}]: advisor-v1 English and French twins must share the presentation, desk, publication timestamp and photograph.`);
      }
    }
  }
  return { errors, warnings, count: rows.length };
}

module.exports = { validate, parseArticles, parseValues, torontoNow };

if (require.main === module) {
  const [edition, filename, ...flags] = process.argv.slice(2);
  const allowFuture = flags.includes("--allow-future");
  // --require-cycle is for the automated trigger path: it refuses a legacy file or any malformed header.
  const requireCycle = flags.includes("--require-cycle");
  const { errors, warnings, count } = validate(edition, filename, { allowFuture, requireCycle });
  for (const w of warnings) console.warn(`::warning::${w}`);
  if (errors.length) fail(errors);
  console.log(`OK: ${filename} (${edition}) — ${count} article(s) passed pre-flight checks.`);
}
