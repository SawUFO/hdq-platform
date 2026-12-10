"use strict";
/**
 * Statement allow-list for cycle files.
 *
 * A cycle file is seeded by an automated path, and the backup and the overwrite guard
 * are keyed by the slugs the file defines. Anything else in the file would escape both:
 * an UPDATE or DELETE of another row, a multi-row VALUES, an INSERT into another table, a
 * PRAGMA, or a value that is a sub-select. So a cycle file may contain exactly one kind of
 * statement and nothing else:
 *
 *   INSERT OR REPLACE INTO articles (col, ...) VALUES (literal, ...);
 *
 * where each literal is a quoted string, a number or NULL. Comments and blank lines between
 * statements are allowed. Legacy files are not checked here: they keep their old behaviour.
 *
 * The reader is literal-aware ('' inside strings, -- and block comments outside them), the
 * same way validate-seed's own reader is, but it checks the whole text, not just the INSERTs
 * that parseArticles happens to find.
 */

const PREFIX = /^INSERT OR REPLACE INTO articles\s*\(([^)]*)\)\s*VALUES\s*\(/;
const IDENT = /^[A-Za-z_][A-Za-z0-9_]*$/;

// Splits SQL text into statements at top-level semicolons, dropping comments.
// Returns { statements: [string], error } where error is set for an unterminated string or comment.
function splitStatements(text) {
  const out = [];
  let cur = "";
  let i = 0;
  const n = text.length;
  while (i < n) {
    const c = text[i];
    if (c === "'") {
      let j = i + 1;
      for (;;) {
        if (j >= n) return { statements: out, error: "unterminated string literal" };
        if (text[j] === "'") { if (text[j + 1] === "'") { j += 2; continue; } break; }
        j++;
      }
      cur += text.slice(i, j + 1);
      i = j + 1;
    } else if (c === "-" && text[i + 1] === "-") {
      while (i < n && text[i] !== "\n") i++;
    } else if (c === "/" && text[i + 1] === "*") {
      const e = text.indexOf("*/", i + 2);
      if (e < 0) return { statements: out, error: "unterminated block comment" };
      i = e + 2;
      cur += " ";
    } else if (c === ";") {
      if (cur.trim()) out.push(cur.trim());
      cur = "";
      i++;
    } else {
      cur += c;
      i++;
    }
  }
  if (cur.trim()) out.push(cur.trim());
  return { statements: out, error: null };
}

// Reads "lit, lit, ... )" from `start`, where each lit is a string, a number or NULL.
// Returns { count, values, end } with end just past the closing parenthesis, or { error }.
// values keep their type: { t: "string"|"number"|"null", v }, so a quoted 'NULL' is not NULL.
function readTuple(s, start) {
  let i = start;
  const values = [];
  const ws = () => { while (i < s.length && /\s/.test(s[i])) i++; };
  for (;;) {
    ws();
    if (s[i] === "'") {
      let str = "";
      i++;
      for (;;) {
        if (i >= s.length) return { error: "unterminated string literal" };
        if (s[i] === "'") { if (s[i + 1] === "'") { str += "'"; i += 2; continue; } break; }
        str += s[i++];
      }
      i++;
      values.push({ t: "string", v: str });
    } else {
      const m = /^(?:NULL|-?\d+(?:\.\d+)?)/.exec(s.slice(i));
      if (!m) return { error: `a value that is not a quoted string, a number or NULL near "${s.slice(i, i + 20).replace(/\s+/g, " ")}"` };
      i += m[0].length;
      values.push(m[0] === "NULL" ? { t: "null", v: null } : { t: "number", v: Number(m[0]) });
    }
    ws();
    if (s[i] === ",") { i++; continue; }
    if (s[i] === ")") return { count: values.length, values, end: i + 1 };
    return { error: `unexpected "${s[i] || "end of statement"}" inside VALUES` };
  }
}

// Returns { errors, count } where count is the number of allowed statements found.
function checkCycleStatements(text, filename) {
  const errors = [];
  const { statements, error } = splitStatements(String(text).replace(/^﻿/, ""));
  if (error) errors.push(`${filename}: ${error}.`);
  let count = 0;
  statements.forEach((st, k) => {
    const label = `${filename}: statement ${k + 1} ("${st.replace(/\s+/g, " ").slice(0, 48)}...")`;
    const m = PREFIX.exec(st);
    if (!m) { errors.push(`${label} is not "INSERT OR REPLACE INTO articles (...) VALUES (...)". A cycle file may contain nothing else.`); return; }
    const cols = m[1].split(",").map((c) => c.trim());
    if (cols.some((c) => !IDENT.test(c)) || new Set(cols).size !== cols.length) {
      errors.push(`${label} has a column list that is empty, repeated or not plain column names.`);
      return;
    }
    const t = readTuple(st, m[0].length);
    if (t.error) { errors.push(`${label}: ${t.error}.`); return; }
    if (st.slice(t.end).trim()) { errors.push(`${label} has more after the VALUES list (a second row or another clause). One article per statement.`); return; }
    if (t.count !== cols.length) { errors.push(`${label} lists ${cols.length} column(s) but ${t.count} value(s).`); return; }
    count++;
  });
  return { errors, count };
}

// The rows a cycle file writes, typed, in file order: [{ cols, row: { col: {t,v} } }].
// Call only on a file that passed checkCycleStatements.
function parseInserts(text) {
  const { statements } = splitStatements(String(text).replace(/^\uFEFF/, ""));
  return statements.map((st) => {
    const m = PREFIX.exec(st);
    const cols = m[1].split(",").map((c) => c.trim());
    const t = readTuple(st, m[0].length);
    const row = {};
    cols.forEach((c, k) => { row[c] = t.values[k]; });
    return { cols, row };
  });
}

module.exports = { checkCycleStatements, splitStatements, readTuple, parseInserts };
