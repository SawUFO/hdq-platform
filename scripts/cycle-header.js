"use strict";
/**
 * Cycle header for daily SQL files (hdq-cycle format 1).
 *
 * A file that opens with this header block is a cycle file and is checked
 * against the cycle rules below. A file without it is a legacy file and is
 * checked exactly as before (five ordered Morning desks, or one Lead, Thread,
 * Weekend or Monthly article). Nothing already published is reinterpreted.
 *
 * The header is a run of SQL comments at the very top of the file, so the SQL
 * itself still runs unchanged under wrangler:
 *
 *   -- hdq-cycle: 1
 *   -- kind: article
 *   -- cycle_id: 2026-12-10-01
 *   -- slot: 0700
 *   -- date: 2026-12-10
 *   -- language: en
 *   -- articles: 3
 *   -- correction_of: 2026/12/10/c01-a2-some-name      (optional, repeatable)
 *
 *   kind        the article_type of every row (article, thread, weekend, month)
 *   cycle_id    date plus a collision-safe sequence number, assigned once, never reused
 *   slot        an attribute only (0700, 1100, 1645, extra, weekend ...); no rule reads it,
 *               so the daily cap can change without touching the data model
 *   date        the publication date; every slug and published_at must agree with it
 *   language    en or fr; must match the workflow and folder the file is submitted to
 *   articles    how many articles the file defines (1 to 20)
 *   correction_of  a slug this file deliberately replaces. Without it, a slug that
 *               already exists is refused, never silently overwritten.
 *
 * Slugs in a cycle file carry the cycle number and the article number:
 *   YYYY/MM/DD/c<NN>-a<K>-<name>      e.g. 2026/12/10/c01-a2-cpi-surprise
 * where <NN> is the sequence part of cycle_id and <K> runs 1..articles. An English
 * article and its French twin carry the same c<NN>-a<K>. Rows named in
 * correction_of keep their original slug and are exempt from the slug pattern.
 */

const fs = require("fs");

const KINDS = ["article", "thread", "weekend", "month"];
const LANGS = ["en", "fr"];
const REQUIRED = ["kind", "cycle_id", "slot", "date", "language", "articles"];
const REPEATABLE = new Set(["correction_of"]);
const SLUG_RE = /^(\d{4})\/(\d{2})\/(\d{2})\/[a-z0-9][a-z0-9-]*$/;
// One spelling per number, so two spellings can never name the same cycle or article:
// a sequence is 01..99 or 100 and up, never 00, 001 or 1; an article number is 1..20 with no zero padding.
const SEQ = "(?:0[1-9]|[1-9]\\d|[1-9]\\d{2,})";
const CYCLE_SLUG_RE = new RegExp(`^(\\d{4})/(\\d{2})/(\\d{2})/c(${SEQ})-a([1-9]\\d?)-[a-z0-9][a-z0-9-]*$`);
const CYCLE_ID_RE = new RegExp(`^(\\d{4}-\\d{2}-\\d{2})-(${SEQ})$`);
const ARTICLES_RE = /^(?:[1-9]|1\d|20)$/;

// A calendar date that exists: 2026-02-30 and 2026-13-01 are not dates.
function isRealDate(y, m, d) {
  const dt = new Date(Date.UTC(+y, +m - 1, +d));
  return dt.getUTCFullYear() === +y && dt.getUTCMonth() === +m - 1 && dt.getUTCDate() === +d;
}
const isRealIso = (s) => { const m = /^(\d{4})-(\d{2})-(\d{2})$/.exec(s || ""); return !!m && isRealDate(m[1], m[2], m[3]); };

// Reads the header block at the top of a file's text. Returns
// { present:false, errors:[] } for a legacy file, otherwise
// { present:true, errors, fields, seq, cycleDate }.
function parseHeader(src) {
  const lines = String(src).replace(/^﻿/, "").split(/\r?\n/);
  let i = 0;
  while (i < lines.length && lines[i].trim() === "") i++;
  const first = /^--\s*hdq-cycle:\s*(\S+)\s*$/.exec(lines[i] || "");
  if (!first) return { present: false, errors: [] };

  const errors = [];
  const fields = { correction_of: [] };
  const seen = new Set();
  if (first[1] !== "1") errors.push(`header format "${first[1]}" is not supported (expected "-- hdq-cycle: 1").`);

  for (i += 1; i < lines.length && lines[i].startsWith("--"); i++) {
    const m = /^--\s*([a-z_]+):\s*(.*?)\s*$/.exec(lines[i]);
    if (!m) { errors.push(`header line ${i + 1} is not "-- key: value": ${lines[i]}`); continue; }
    const key = m[1], value = m[2];
    if (!REQUIRED.includes(key) && !REPEATABLE.has(key)) { errors.push(`unknown header key "${key}".`); continue; }
    if (REPEATABLE.has(key)) { fields[key].push(value); continue; }
    if (seen.has(key)) { errors.push(`header key "${key}" appears twice.`); continue; }
    seen.add(key);
    fields[key] = value;
  }

  for (const k of REQUIRED) if (!(k in fields)) errors.push(`header is missing "${k}".`);
  if (fields.kind && !KINDS.includes(fields.kind)) errors.push(`header kind "${fields.kind}" must be one of ${KINDS.join(", ")}.`);
  if (fields.language && !LANGS.includes(fields.language)) errors.push(`header language "${fields.language}" must be en or fr.`);
  if (fields.date && !isRealIso(fields.date)) errors.push(`header date "${fields.date}" must be a real calendar date written YYYY-MM-DD.`);
  if (fields.slot && !/^[a-z0-9][a-z0-9-]{0,23}$/.test(fields.slot)) errors.push(`header slot "${fields.slot}" must be lowercase letters, digits and dashes (24 characters at most).`);
  const cm = fields.cycle_id ? CYCLE_ID_RE.exec(fields.cycle_id) : null;
  if (fields.cycle_id && !cm) errors.push(`header cycle_id "${fields.cycle_id}" must look like YYYY-MM-DD-NN (NN is 01 to 99, then 100 and up, no other spelling).`);
  if (cm && !isRealIso(cm[1])) errors.push(`header cycle_id date "${cm[1]}" is not a real calendar date.`);
  if (fields.articles !== undefined) {
    if (!ARTICLES_RE.test(fields.articles)) {
      errors.push(`header articles "${fields.articles}" must be a whole number from 1 to 20 with no leading zero.`);
    } else {
      fields.articles = Number(fields.articles);
    }
  }
  for (const s of fields.correction_of) {
    const sm = SLUG_RE.exec(s);
    if (!sm) errors.push(`header correction_of "${s}" is not a slug (YYYY/MM/DD/name).`);
    else if (!isRealDate(sm[1], sm[2], sm[3])) errors.push(`header correction_of "${s}" has a date that is not a real calendar date.`);
  }
  if (new Set(fields.correction_of).size !== fields.correction_of.length) errors.push("header correction_of names the same slug twice.");

  return { present: true, errors, fields, seq: cm ? cm[2] : null, cycleDate: cm ? cm[1] : null };
}

// Row-level cycle rules. `rows` come from parseArticles; ctx = { edition, filename }.
function validateCycleRows(header, rows, ctx) {
  const errors = [];
  const f = header.fields;
  const corrections = new Set(f.correction_of);
  const where = (r) => `${ctx.filename} [${r.slug}]`;

  if (f.language !== ctx.edition) {
    errors.push(`${ctx.filename}: header language "${f.language}" does not match the ${ctx.edition} edition it was submitted to.`);
  }
  if (rows.length !== f.articles) {
    errors.push(`${ctx.filename}: header declares ${f.articles} article(s) but the file defines ${rows.length}.`);
  }
  for (const slug of corrections) {
    if (!rows.some((r) => r.slug === slug)) {
      errors.push(`${ctx.filename}: header declares a correction of ${slug} but the file does not define it.`);
    }
  }
  const allCorrections = rows.length > 0 && rows.every((r) => corrections.has(r.slug));
  if (header.cycleDate && f.date && header.cycleDate !== f.date && !allCorrections) {
    errors.push(`${ctx.filename}: cycle_id date ${header.cycleDate} does not match header date ${f.date}.`);
  }

  const numbers = new Set();
  for (const r of rows) {
    if (r.article_type !== f.kind) {
      errors.push(`${where(r)}: article_type "${r.article_type}" differs from header kind "${f.kind}".`);
    }
    if (corrections.has(r.slug)) continue; // a correction keeps its original slug

    const m = CYCLE_SLUG_RE.exec(r.slug || "");
    if (!m) {
      errors.push(`${where(r)}: in a cycle file the slug must look like YYYY/MM/DD/c${header.seq || "NN"}-aN-some-name.`);
      continue;
    }
    if (`${m[1]}-${m[2]}-${m[3]}` !== f.date) {
      errors.push(`${where(r)}: slug date ${m[1]}-${m[2]}-${m[3]} does not match header date ${f.date}.`);
    }
    if (m[4] !== header.seq) {
      errors.push(`${where(r)}: slug cycle number c${m[4]} does not match cycle_id ${f.cycle_id}.`);
    }
    const n = Number(m[5]);
    if (n < 1 || n > f.articles) errors.push(`${where(r)}: article number a${n} is outside 1..${f.articles}.`);
    if (numbers.has(n)) errors.push(`${where(r)}: article number a${n} is used twice in this file.`);
    numbers.add(n);

    if (ctx.edition === "fr") {
      if (!r.en_slug) {
        errors.push(`${where(r)}: a French cycle article needs en_slug, its English twin.`);
      } else {
        const e = CYCLE_SLUG_RE.exec(r.en_slug);
        if (!e || e[4] !== m[4] || e[5] !== m[5] || `${e[1]}-${e[2]}-${e[3]}` !== f.date) {
          errors.push(`${where(r)}: twin en_slug "${r.en_slug}" must carry the same cycle and article number (c${m[4]}-a${m[5]}).`);
        }
      }
    }
  }
  return errors;
}

// Reads only the top of a file, enough for the header block.
function readHeaderOf(file) {
  const fd = fs.openSync(file, "r");
  try {
    const buf = Buffer.alloc(4096);
    const n = fs.readSync(fd, buf, 0, buf.length, 0);
    return parseHeader(buf.toString("utf8", 0, n));
  } finally {
    fs.closeSync(fd);
  }
}

// A cycle id is used once per language. Returns the other file that already
// carries this cycle_id in the same folder, or null.
function findCycleIdReuse(dir, filename, header) {
  const path = require("path");
  for (const f of fs.readdirSync(dir)) {
    if (!f.endsWith(".sql") || f === filename) continue;
    let h;
    try { h = readHeaderOf(path.join(dir, f)); } catch { continue; }
    if (h.present && h.fields.cycle_id === header.fields.cycle_id && h.fields.language === header.fields.language) return f;
  }
  return null;
}

// Every file in a folder that carries this cycle_id in this language, sorted. The French
// check finds its English twin by cycle id with this, never by which file a slug scan met first.
function findCycleFiles(dir, cycleId, language) {
  const path = require("path");
  const out = [];
  for (const f of fs.readdirSync(dir).sort()) {
    if (!f.endsWith(".sql")) continue;
    let h;
    try { h = readHeaderOf(path.join(dir, f)); } catch { continue; }
    if (h.present && h.fields.cycle_id === cycleId && h.fields.language === language) out.push(f);
  }
  return out;
}

// A header-looking line anywhere but the top of a file is ambiguous: the file would be read as a
// legacy file while looking like a cycle file. Callers refuse it.
function hasStrayHeader(src) {
  const text = String(src).replace(/^\uFEFF/, "");
  if (parseHeader(text).present) return false;
  return /^\s*--\s*hdq-cycle\s*:/m.test(text);
}

// The English and French files of one cycle must be a bijection: same cycle, same articles,
// every French article pointing at exactly one English article and every English article
// pointed at once. Corrections are included: a correction row is matched by en_slug like any other.
// en and fr are { filename, header, rows }; headers are already valid.
function validatePair(en, fr) {
  const errors = [];
  const E = en.header.fields, F = fr.header.fields;
  const tag = `${fr.filename} / ${en.filename}`;
  for (const k of ["cycle_id", "kind", "date", "slot", "articles"]) {
    if (E[k] !== F[k]) errors.push(`${tag}: header ${k} differs between the English file ("${E[k]}") and the French file ("${F[k]}").`);
  }
  if (en.rows.length !== fr.rows.length) {
    errors.push(`${tag}: the English file defines ${en.rows.length} article(s) and the French file ${fr.rows.length}; a cycle is one French article for each English article.`);
  }
  const enBySlug = new Map(en.rows.map((r) => [r.slug, r]));
  const used = new Map();
  const enCorr = new Set(E.correction_of), frCorr = new Set(F.correction_of);
  for (const r of fr.rows) {
    const where = `${fr.filename} [${r.slug}]`;
    if (!r.en_slug) { errors.push(`${where}: no en_slug, so it has no English twin in this cycle.`); continue; }
    if (!enBySlug.has(r.en_slug)) { errors.push(`${where}: en_slug "${r.en_slug}" is not defined in ${en.filename}.`); continue; }
    if (used.has(r.en_slug)) errors.push(`${where}: en_slug "${r.en_slug}" is already the twin of [${used.get(r.en_slug)}]; each English article has exactly one French twin.`);
    used.set(r.en_slug, r.slug);
    const enIsCorr = enCorr.has(r.en_slug), frIsCorr = frCorr.has(r.slug);
    if (enIsCorr !== frIsCorr) {
      errors.push(`${where}: its English twin ${enIsCorr ? "is" : "is not"} a declared correction but this French article ${frIsCorr ? "is" : "is not"}; correction twins must be declared on both sides.`);
    }
  }
  for (const r of en.rows) {
    if (!used.has(r.slug)) errors.push(`${en.filename} [${r.slug}]: no French article in ${fr.filename} names it as en_slug.`);
  }
  return errors;
}

module.exports = {
  parseHeader, validateCycleRows, readHeaderOf, findCycleIdReuse, findCycleFiles, hasStrayHeader, validatePair,
  isRealDate, isRealIso, KINDS, SLUG_RE, CYCLE_SLUG_RE,
};
