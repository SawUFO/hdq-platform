'use strict';
// Guard for the PROPOSED guarded seed workflow (design/pilot/seed-pilot.yml). It would be one new file in the platform repository, run on the
// checked-out tree BEFORE any step that holds a secret. Standard library only; syntax and APIs available in Node 20 and later.
//
// It does not seed anything and reads no secret. It refuses, with a named reason for each, unless ALL of these hold:
//   - the inputs are well formed, and no allow_future input exists at all
//   - the event is a manual dispatch, on refs/heads/main
//   - GITHUB_SHA (fixed when the run was created) equals the commit the engine approved
//   - the checked-out HEAD equals that commit, and the tree is clean
//   - the SQL file is a regular, tracked file whose bytes equal the committed blob and whose sha-256 equals the frozen digest
//   - the repository's validator, run in cycle-only mode, exits 0 and prints no warning (warnings BLOCK in the pilot)
// Output: a receipt (always written, success or refusal) and, on success only, step outputs naming the database and the file, derived from a
// fixed table, never from the raw inputs.
//
// r7: the same file also carries two more subcommands, so the whole proposal stays two files in the platform repository:
//   node scripts/pilot-guard.js gate      before any write: reads the rollback backup the workflow just built and refuses unless the rows about to be
//                                         replaced are exactly the rows the backup run recorded (BEFORE_SHA256). It holds no secret.
//   node scripts/pilot-guard.js finalize  after everything, even after a failure: writes the one receipt the engine reads back. It records what
//                                         happened, never what was intended.
const fs = require('node:fs');
const crypto = require('node:crypto');
const { spawnSync } = require('node:child_process');

const path = require('node:path');
const PHASES = ['check', 'backup', 'seed'];
const DB = Object.freeze({ en: 'hdq-articles', fr: 'hdq-articles-fr' });
const DIR = Object.freeze({ en: 'scripts/daily', fr: 'scripts/daily-fr' });
const SHA1 = /^[0-9a-f]{40}$/;
const SHA256 = /^[0-9a-f]{64}$/;
const SQL_FILE = /^[a-z0-9][a-z0-9._-]*\.sql$/;

function run(cmd, args, cwd, env) {
  const r = spawnSync(cmd, args, { cwd, encoding: 'utf8', env, maxBuffer: 64 * 1024 * 1024 });
  return { status: r.status, stdout: r.stdout || '', stderr: r.stderr || '', error: r.error };
}

function evaluate(env, { cwd = process.cwd(), node = process.execPath } = {}) {
  const refusals = [];
  const refuse = (code, detail) => refusals.push(detail ? { code, detail: String(detail).slice(0, 200) } : { code });
  const gitEnv = { PATH: process.env.PATH || '', GIT_CONFIG_NOSYSTEM: '1', GIT_TERMINAL_PROMPT: '0', HOME: process.env.HOME || '' };
  const git = (...args) => run('git', args, cwd, gitEnv);
  const lang = env.LANGUAGE, file = env.SQL_FILE, want = env.SQL_SHA256, expected = env.EXPECTED_SHA, phase = env.PHASE, beforeSha = env.BEFORE_SHA256, nonce = env.NONCE;

  const receipt = { schema: 'hdq-seed-guard-1', ok: false, phase: phase || null, event: env.GITHUB_EVENT_NAME || null, ref: env.GITHUB_REF || null, github_sha: env.GITHUB_SHA || null, expected_sha: expected || null, head: null, language: lang || null, sql_file: file || null, sql_path: null, db_name: null, sql_sha256_expected: want || null, sql_sha256_actual: null, validator: null, node: process.version, refusals };

  // 1. inputs
  if (!SHA1.test(String(expected))) refuse('input-expected-sha');
  if (!SHA256.test(String(want))) refuse('input-sql-sha256');
  if (lang !== 'en' && lang !== 'fr') refuse('input-language');
  if (!PHASES.includes(phase)) refuse('input-phase');
  if (!/^[0-9a-f]{16}$/.test(String(nonce))) refuse('input-nonce');
  if (phase === 'seed' ? !SHA256.test(String(beforeSha)) : beforeSha !== '-') refuse('input-before-sha256');
  if (!SQL_FILE.test(String(file))) refuse('input-sql-file');
  if (env.ALLOW_FUTURE !== undefined && env.ALLOW_FUTURE !== '') refuse('input-allow-future-present');
  // 2 and 3. how the run was started
  if (env.GITHUB_EVENT_NAME !== 'workflow_dispatch') refuse('event-not-dispatch', env.GITHUB_EVENT_NAME);
  if (env.GITHUB_REF !== 'refs/heads/main') refuse('ref-not-main', env.GITHUB_REF);
  // 4. the commit the run was created on
  if (SHA1.test(String(expected)) && env.GITHUB_SHA !== expected) refuse('event-sha-differs', `${String(env.GITHUB_SHA).slice(0, 12)} vs ${String(expected).slice(0, 12)}`);
  const inputsOk = refusals.every((r) => !r.code.startsWith('input-'));
  if (!inputsOk) return finish();

  // 5. what is actually checked out
  const head = git('rev-parse', 'HEAD');
  receipt.head = head.status === 0 ? head.stdout.trim() : null;
  if (receipt.head !== expected) refuse('checkout-differs', receipt.head);
  const status = git('status', '--porcelain');
  if (status.status !== 0 || status.stdout.trim() !== '') refuse('tree-not-clean');

  // 6. the file
  const rel = `${DIR[lang]}/${file}`;
  receipt.sql_path = rel;
  receipt.db_name = DB[lang];
  let st = null;
  try { st = fs.lstatSync(`${cwd}/${rel}`); } catch { /* absent */ }
  if (!st) refuse('file-missing', rel);
  else if (!st.isFile() || st.isSymbolicLink()) refuse('file-not-regular', rel);
  else {
    const bytes = fs.readFileSync(`${cwd}/${rel}`);
    receipt.sql_sha256_actual = crypto.createHash('sha256').update(bytes).digest('hex');
    if (receipt.sql_sha256_actual !== want) refuse('file-digest-differs');
    const committed = git('rev-parse', `HEAD:${rel}`);
    const worktree = git('hash-object', '--', rel);
    if (committed.status !== 0) refuse('file-not-in-commit', rel);
    else if (committed.stdout.trim() !== worktree.stdout.trim()) refuse('file-differs-from-commit', rel);
  }

  // 7. the validator at this commit, cycle files only, warnings blocking
  if (!refusals.length) {
    const v = run(node, ['scripts/validate-seed.js', lang, file, '--require-cycle'], cwd, { PATH: process.env.PATH || '', HOME: process.env.HOME || '' });
    const out = `${v.stdout}\n${v.stderr}`;
    const warnings = out.split('\n').filter((l) => l.includes('::warning')).length;
    receipt.validator = { exit: v.status, warnings, args: ['scripts/validate-seed.js', lang, file, '--require-cycle'] };
    if (v.status !== 0) refuse('validator-refused', out.split('\n').find((l) => l.includes('::error')) || `exit ${v.status}`);
    if (warnings > 0) refuse('validator-warning', `${warnings} warning(s) block the pilot`);
  }
  return finish();

  function finish() {
    receipt.ok = refusals.length === 0;
    return { ok: refusals.length === 0, refusals, receipt, outputs: refusals.length === 0 ? { db_name: DB[lang], sql_path: rel_(lang, file) } : {} };
  }
}
function rel_(lang, file) { return `${DIR[lang]}/${file}`; }

// ---- gate: after the backup is built, before any write -------------------------------------------------------------------------------------------
// The slugs extract-charts.js will look for. It copies this expression; the engine's tests run both against the real file and compare them. If the
// extractor finds NO slug it silently falls back to ALL articles, so a mismatch here must stop the run before anything is written.
const EXTRACTOR_SLUG = /INSERT OR REPLACE INTO articles[^(]*\([^)]*\)\s*VALUES\s*\(\s*'([^']+)'/g;
function extractorSlugs(text) { const out = []; let m; const re = new RegExp(EXTRACTOR_SLUG.source, 'g'); while ((m = re.exec(text)) !== null) out.push(m[1]); return out; }

function readStatus(file) {
  let t = '';
  try { t = fs.readFileSync(file, 'utf8'); } catch { return null; }
  const m = /^status=(pending|applied)$/m.exec(t);
  return m ? m[1] : null;
}
function readManifest(work) {
  const dir = path.join(work, 'backup');
  let names = [];
  try { names = fs.readdirSync(dir).filter((n) => n.endsWith('.backup.json')); } catch { /* none */ }
  if (names.length !== 1) return { error: `expected one backup manifest, found ${names.length}` };
  const bytes = fs.readFileSync(path.join(dir, names[0]));
  try { return { manifest: JSON.parse(bytes.toString('utf8')), bytes }; } catch { return { error: 'backup manifest is not JSON' }; }
}

function gate(env) {
  const refusals = [];
  const refuse = (code, detail) => refusals.push(detail ? { code, detail: String(detail).slice(0, 200) } : { code });
  const out = { write: 'no' };
  const phase = env.PHASE;
  if (phase !== 'backup' && phase !== 'seed') { refuse('gate-phase', phase); return { ok: false, refusals, outputs: out }; }
  const status = readStatus(path.join(env.WORK || '', 'preflight.txt'));
  if (!status) refuse('gate-no-status');
  const m = readManifest(env.WORK || '');
  if (m.error) refuse('gate-manifest', m.error);
  else {
    const b = m.manifest;
    if (b.fileSha256 !== env.SQL_SHA256) refuse('gate-backup-file');
    if (b.commit !== env.EXPECTED_SHA) refuse('gate-backup-commit');
    if (b.edition !== env.LANGUAGE || b.filename !== env.SQL_FILE) refuse('gate-backup-identity');
    if (phase === 'seed' && status === 'pending') {
      if (b.beforeSha256 !== env.BEFORE_SHA256) refuse('before-state-changed', 'the rows about to be replaced are not the rows the backup run recorded');
      if (env.LANGUAGE === 'en') {
        let text = '';
        try { text = fs.readFileSync(path.join(env.GITHUB_WORKSPACE || '.', DIR.en, env.SQL_FILE), 'utf8'); } catch { refuse('gate-file-unreadable'); }
        const a = extractorSlugs(text).sort(), c = [...(b.slugs || [])].sort();
        if (!a.length || a.join('\n') !== c.join('\n')) refuse('extractor-slug-mismatch', `${a.length} slug(s) found by the extractor, ${c.length} in the file`);
      }
    }
  }
  const ok = refusals.length === 0;
  if (ok && phase === 'seed' && status === 'pending') out.write = 'yes';
  return { ok, refusals, outputs: out, status };
}

// ---- finalize: the receipt ------------------------------------------------------------------------------------------------------------------------
const sha = (b) => crypto.createHash('sha256').update(b).digest('hex');
function safeJson(file) { try { return JSON.parse(fs.readFileSync(file, 'utf8')); } catch { return null; } }

// The wrangler that is actually installed, not the one the workflow meant to install. Null if it cannot be read or the install step did not succeed.
function installedWrangler(env, run) {
  if ((env.OUT_WRANGLER || 'skipped') !== 'success') return null;
  try {
    const text = String(run('wrangler', ['--version']));
    const m = /\b(\d+\.\d+\.\d+)\b/.exec(text);
    return m ? m[1] : null;
  } catch { return null; }
}

function finalize(env, run = (cmd, args) => require('node:child_process').execFileSync(cmd, args, { encoding: 'utf8', timeout: 30000, env: { PATH: process.env.PATH, HOME: process.env.HOME } })) {
  const work = env.WORK || '';
  const phase = env.PHASE, lang = env.LANGUAGE;
  const o = (k) => env[`OUT_${k}`] || 'skipped';
  const guard = safeJson(path.join(work, 'guard-receipt.json'));
  const steps = { guard: o('GUARD'), wrangler: o('WRANGLER'), before: o('BEFORE'), backup: o('BACKUP'), gate: o('GATE'), write: o('WRITE'), charts: o('CHARTS'), after: o('AFTER') };
  let before = null, after = null;
  const status = readStatus(path.join(work, 'preflight.txt'));
  const m = readManifest(work);
  if (!m.error && status) {
    const b = m.manifest;
    before = { status, cycle_id: b.cycle_id || null, commit: b.commit || null, fileSha256: b.fileSha256 || null, beforeSha256: b.beforeSha256 || null, restoreSha256: b.restoreSha256 || null, slugs: Array.isArray(b.slugs) ? b.slugs.length : 0, backup_json_sha256: sha(m.bytes) };
  }
  // A write is reported only if the step that performs it says it succeeded. Everything else is "already applied" or "not attempted".
  let write = 'not-attempted';
  if (phase === 'seed' && steps.write === 'success') write = 'applied-now';
  else if (phase === 'seed' && (steps.write === 'failure' || steps.write === 'cancelled')) write = 'failed';
  else if (phase === 'seed' && steps.gate === 'success' && status === 'applied') write = 'already-applied';
  let charts = 'not-attempted';
  if (steps.charts === 'success') charts = 'extracted';
  else if (phase === 'seed' && lang === 'fr' && write === 'applied-now') charts = 'not-applicable';
  const afterDoc = safeJson(path.join(work, 'backup', `${before && before.cycle_id}.${lang}.after.json`));
  const afterStatus = readStatus(path.join(work, 'after-preflight.txt'));
  if (steps.after === 'success' && afterDoc && afterStatus && /^[0-9a-f]{64}$/.test(String(afterDoc.afterSha256))) after = { status: afterStatus, afterSha256: afterDoc.afterSha256 };
  return {
    schema: 'hdq-seed-receipt-1',
    identity: { phase, language: lang, sql_file: env.SQL_FILE, expected_sha: env.EXPECTED_SHA, sql_sha256: env.SQL_SHA256, before_sha256: env.BEFORE_SHA256, nonce: env.NONCE },
    guard,
    runtime: { node: process.version, wrangler: installedWrangler(env, run), runner_os: env.RUNNER_OS || null },
    steps, before, write, charts, after,
  };
}

function writeOutputs(outputs) {
  if (process.env.GITHUB_OUTPUT) fs.appendFileSync(process.env.GITHUB_OUTPUT, Object.entries(outputs).map(([k, v]) => `${k}=${v}\n`).join(''));
}
function fail(name, refusals) {
  console.error(`${name}: REFUSED: ${refusals.map((r) => r.code).join(', ')}`);
  for (const r of refusals) console.error(`::error::${name} ${r.code}${r.detail ? ': ' + r.detail : ''}`);
  process.exit(1);
}

function main() {
  const cmd = process.argv[2] || 'guard';
  if (cmd === 'guard') {
    const result = evaluate(process.env);
    if (process.env.GUARD_RECEIPT) { fs.mkdirSync(path.dirname(process.env.GUARD_RECEIPT), { recursive: true }); fs.writeFileSync(process.env.GUARD_RECEIPT, JSON.stringify(result.receipt, null, 2) + '\n'); }
    if (result.ok) {
      writeOutputs(result.outputs);
      console.log(`guard: ok. phase ${result.receipt.phase}, commit ${result.receipt.head}, ${result.receipt.sql_path}, sha256 ${result.receipt.sql_sha256_actual}, node ${process.version}`);
      process.exit(0);
    }
    fail('guard', result.refusals);
  } else if (cmd === 'gate') {
    const r = gate(process.env);
    if (!r.ok) fail('gate', r.refusals);
    writeOutputs(r.outputs);
    console.log(`gate: ok. rows are ${r.status}; write=${r.outputs.write}`);
  } else if (cmd === 'finalize') {
    const receipt = finalize(process.env);
    const dir = path.join(process.env.WORK || '.', 'out');
    fs.mkdirSync(dir, { recursive: true });
    fs.writeFileSync(path.join(dir, 'receipt.json'), JSON.stringify(receipt, null, 2) + '\n');
    console.log(`receipt: phase ${receipt.identity.phase}, write ${receipt.write}, charts ${receipt.charts}`);
  } else {
    console.error('usage: pilot-guard.js [guard|gate|finalize]');
    process.exit(2);
  }
}

if (require.main === module) main();
module.exports = { evaluate, gate, finalize, extractorSlugs, DB, DIR };
