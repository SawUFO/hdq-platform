/**
 * Ask HDQ — src/pages/fund-intel.js
 * Route: /ask only. It replaced the former Fund Intel page at /fund-intel, and /fund-intel is now Fund Intel
 * again (articles written on request, src/pages/fund-intel-requests.js). This page is no longer linked.
 *
 * An advisor asks a question; the hdq-ask Worker (ask/worker.js) plans archive searches,
 * runs them over HDQ's archive of public records, and writes an answer that cites only
 * those records. HDQ's own articles and charts are shown as earlier coverage, never evidence.
 */

import { lockedNoticeHtml } from '../site-copy.js';
import { pageShell, escHtml, htmlResponse, getIssueNo } from '../shell.js';

const ASK_WORKER = 'https://hdq-ask.jpatherton1.workers.dev';

const SUGGESTED = [
  'Which big Canadian bank has the highest coverage of its impaired loans?',
  'How exposed are retired clients to the OAS recovery tax?',
  'Who has been lobbying the Department of Finance about banking?',
  'What are recent Tax Court decisions saying about capital gains?',
];

const ASK_CSS = `
.ah-header { background: var(--navy-900); padding: 48px 0 40px; border-bottom: 3px solid var(--gold-400); }
.ah-header-inner { max-width: 1200px; margin: 0 auto; padding: 0 32px; display: flex; justify-content: space-between; align-items: flex-end; gap: 24px; flex-wrap: wrap; }
.ah-eyebrow { font-family: 'DM Sans', sans-serif; font-size: 11px; font-weight: 600; color: var(--gold-400); text-transform: uppercase; letter-spacing: 0.1em; margin-bottom: 12px; display: flex; align-items: center; gap: 10px; }
.ah-eyebrow::before { content: ''; width: 24px; height: 2px; background: var(--gold-400); }
.ah-header h1 { font-family: 'Bricolage Grotesque', sans-serif; font-size: clamp(26px,3vw,40px); font-weight: 800; color: #fff; letter-spacing: -0.02em; line-height: 1.1; margin: 0 0 8px; }
.ah-header-meta { font-family: 'DM Sans', sans-serif; font-size: 13px; color: rgba(255,255,255,0.6); margin: 0; max-width: 640px; line-height: 1.5; }
.ah-count { font-family: 'Bricolage Grotesque', sans-serif; font-size: 36px; font-weight: 800; color: var(--gold-400); line-height: 1; text-align: right; }
.ah-count-label { font-family: 'DM Sans', sans-serif; font-size: 11px; color: rgba(255,255,255,0.45); text-transform: uppercase; letter-spacing: 0.08em; margin-top: 4px; text-align: right; }
.ah-body { padding: 36px 0 64px; }
.ah-wrap { max-width: 860px; }
.ah-form { display: flex; gap: 10px; }
.ah-input { flex: 1; font: 16px 'DM Sans', sans-serif; padding: 14px 16px; border: 1.5px solid var(--navy-200, #cfd6e4); border-radius: 6px; background: #fff; color: var(--navy-900); }
.ah-input:focus { outline: none; border-color: var(--gold-400); }
.ah-button { font: 600 15px 'DM Sans', sans-serif; padding: 0 22px; border: 0; border-radius: 6px; background: var(--navy-900); color: #fff; cursor: pointer; }
.ah-button:disabled { opacity: 0.5; cursor: default; }
.ah-chips { display: flex; flex-wrap: wrap; gap: 8px; margin: 14px 0 0; }
.ah-chip { font: 13px 'DM Sans', sans-serif; padding: 7px 12px; border: 1px solid var(--navy-200, #cfd6e4); border-radius: 999px; background: #fff; color: var(--navy-700, #2b3a55); cursor: pointer; text-align: left; }
.ah-chip:hover { border-color: var(--gold-400); }
.ah-status { font: 13px 'DM Sans', sans-serif; color: var(--navy-500, #5a6780); margin: 28px 0 0; display: none; }
.ah-result { display: none; margin-top: 28px; }
.ah-question { font-family: 'Bricolage Grotesque', sans-serif; font-size: 22px; font-weight: 700; color: var(--navy-900); margin: 0 0 6px; }
.ah-badge { display: inline-block; font: 600 11px 'DM Sans', sans-serif; text-transform: uppercase; letter-spacing: 0.06em; padding: 3px 8px; border-radius: 4px; margin-bottom: 14px; }
.ah-badge.strong { background: #e3f3e8; color: #1d6b3a; } .ah-badge.partial { background: #fdf3dc; color: #8a5a00; } .ah-badge.weak, .ah-badge.none { background: #fbe4e4; color: #8f1f1f; }
.ah-answer { font: 16px/1.65 'Source Serif 4', Georgia, serif; color: var(--navy-900); }
.ah-answer p { margin: 0 0 14px; } .ah-answer ul { margin: 0 0 14px 20px; padding: 0; } .ah-answer li { margin-bottom: 6px; }
.ah-cite { font: 600 11px 'DM Sans', sans-serif; color: var(--navy-700, #2b3a55); background: #eef1f7; border-radius: 3px; padding: 1px 5px; text-decoration: none; vertical-align: 1px; }
.ah-cite.h { background: #fbf3df; }
.ah-note { font: 14px 'DM Sans', sans-serif; color: #8a5a00; background: #fdf8ec; border-left: 3px solid var(--gold-400); padding: 10px 14px; margin: 0 0 18px; }
.ah-section { font: 600 11px 'DM Sans', sans-serif; text-transform: uppercase; letter-spacing: 0.1em; color: var(--navy-500, #5a6780); margin: 30px 0 12px; }
.ah-ev { border: 1px solid #e3e7ef; border-radius: 6px; padding: 12px 14px; margin-bottom: 10px; background: #fff; }
.ah-ev-head { display: flex; gap: 10px; align-items: baseline; flex-wrap: wrap; }
.ah-ev-tag { font: 700 12px 'DM Sans', sans-serif; color: var(--navy-900); }
.ah-ev-title { font: 600 14px 'DM Sans', sans-serif; color: var(--navy-900); }
.ah-ev-meta { font: 12px 'DM Sans', sans-serif; color: var(--navy-500, #5a6780); margin-top: 4px; }
.ah-ev-meta a { color: inherit; }
.ah-ev details { margin-top: 6px; } .ah-ev summary { font: 12px 'DM Sans', sans-serif; color: var(--navy-500, #5a6780); cursor: pointer; }
.ah-ev pre { white-space: pre-wrap; word-break: break-word; font: 12px/1.5 ui-monospace, Menlo, monospace; background: #f6f7fa; padding: 8px; border-radius: 4px; margin: 6px 0 0; }
.ah-foot { font: 12px 'DM Sans', sans-serif; color: var(--navy-500, #5a6780); margin-top: 28px; border-top: 1px solid #e3e7ef; padding-top: 12px; }
@media(max-width:640px) { .ah-form { flex-direction: column; } .ah-button { padding: 12px; } }
`;

export async function renderFundIntel(env, authed) {
  const issueNo = await getIssueNo(env);
  const chips = SUGGESTED.map((q, i) => `<button class="ah-chip" type="button" data-q="${i}">${escHtml(q)}</button>`).join('');
  const lockedOverlay = !authed ? `
<div class="hdq-locked-overlay">
  <div class="hdq-locked-card">
    <div class="hdq-locked-logo"><img src="https://assets.hdq.ca/HDQ_LOGO_Gold_no_outline.svg" alt="HDQ" width="28" height="28"></div>
    ${lockedNoticeHtml('en')}
    <div class="hdq-locked-note">Educational use only. Not investment advice.</div>
  </div>
</div>` : '';

  const body = `
${lockedOverlay}
<div class="ah-header">
  <div class="ah-header-inner">
    <div>
      <div class="ah-eyebrow">02 / Intelligence</div>
      <h1>Ask HDQ</h1>
      <p class="ah-header-meta">Ask what you would ask a research desk. HDQ searches its archive of public records &mdash; OSFI, Statistics Canada, CRA and Finance Canada, budgets, lobbying registries, court decisions &mdash; and answers with the records it used.</p>
    </div>
    <div id="ah-count-area" style="display:none;">
      <div class="ah-count" id="ah-count"></div>
      <div class="ah-count-label" id="ah-count-label">Public records searched</div>
    </div>
  </div>
</div>

<div class="ah-body">
<div class="container">
<div class="ah-wrap">
  <form class="ah-form" id="ah-form">
    <input class="ah-input" id="ah-q" maxlength="600" autocomplete="off" placeholder="e.g. Are Canadians falling behind on their mortgages?">
    <button class="ah-button" id="ah-go" type="submit">Ask</button>
  </form>
  <div class="ah-chips">${chips}</div>
  <div class="ah-status" id="ah-status"></div>
  <div class="ah-result" id="ah-result"></div>
</div>
</div>
</div>

<script>
(function () {
  var W = ${JSON.stringify(ASK_WORKER)};
  var SUGGESTED = ${JSON.stringify(SUGGESTED)};
  var $ = function (id) { return document.getElementById(id); };
  var esc = function (s) { return String(s == null ? '' : s).replace(/[&<>"']/g, function (c) { return {'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]; }); };
  var LABEL = { strong: 'Strong match', partial: 'Partial match', weak: 'Weak match', none: 'Nothing found' };

  fetch(W + '/health').then(function (r) { return r.json(); }).then(function (h) {
    if (!h.records) return;
    $('ah-count').textContent = h.records.toLocaleString('en-CA');
    if (h.as_of) $('ah-count-label').textContent = 'Public records · updated ' + h.as_of.slice(0, 10);
    $('ah-count-area').style.display = '';
  }).catch(function () {});

  function status(text) { var s = $('ah-status'); s.style.display = text ? 'block' : 'none'; s.textContent = text || ''; }
  function post(path, body) {
    return fetch(W + path, { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(body) })
      .then(function (r) { return r.json(); });
  }
  function md(text) {
    var html = esc(text)
      .replace(/\\*\\*(.+?)\\*\\*/g, '<strong>$1</strong>')
      .replace(/\\[E(\\d+)\\]/g, '<a class="ah-cite" href="#ah-e$1">E$1</a>')
      .replace(/\\[H(\\d+)\\]/g, '<a class="ah-cite h" href="#ah-h$1">H$1</a>');
    var out = [], list = false;
    html.split(/\\n/).forEach(function (line) {
      var item = line.match(/^\\s*[-*•]\\s+(.*)/);
      if (item) { if (!list) { out.push('<ul>'); list = true; } out.push('<li>' + item[1] + '</li>'); return; }
      if (list) { out.push('</ul>'); list = false; }
      if (line.trim()) out.push('<p>' + line + '</p>');
    });
    if (list) out.push('</ul>');
    return out.join('');
  }
  function evidenceHtml(e, i) {
    var link = e.url ? '<a href="' + esc(e.url) + '" target="_blank" rel="noopener">source</a> · ' : '';
    return '<div class="ah-ev" id="ah-e' + (i + 1) + '"><div class="ah-ev-head"><span class="ah-ev-tag">E' + (i + 1) + '</span>' +
      '<span class="ah-ev-title">' + esc(e.title) + '</span></div>' +
      '<div class="ah-ev-meta">' + esc(e.source) + (e.event ? ' · ' + esc(e.event) : '') + ' · ' + link + esc(e.locator) + '</div>' +
      '</div>';
  }
  function hdqHtml(h, i) {
    return '<div class="ah-ev" id="ah-h' + (i + 1) + '"><div class="ah-ev-head"><span class="ah-ev-tag">H' + (i + 1) + '</span>' +
      '<a class="ah-ev-title" href="' + esc(h.url) + '">' + esc(h.title) + '</a></div>' +
      '<div class="ah-ev-meta">HDQ ' + (h.kind === 'chart' ? 'chart' : 'article') + ' · ' + esc(String(h.published).slice(0, 10)) +
      (h.chart_value ? ' · ' + esc(h.chart_value) : '') + '</div></div>';
  }

  var busy = false;
  function ask(q) {
    q = (q || '').trim();
    if (busy || q.length < 4) return;
    busy = true; $('ah-go').disabled = true; $('ah-result').style.display = 'none';
    status('Planning the searches…');
    post('/plan', { question: q }).then(function (plan) {
      if (plan.error && !plan.searches) throw new Error(plan.error);
      status('Searching the archive (' + plan.searches.length + (plan.searches.length > 1 ? ' searches' : ' search') + ')…');
      return Promise.all(plan.searches.map(function (s) {
        var url = W + '/search?limit=' + (s.sources && s.sources.length ? 10 : 6) + '&q=' + encodeURIComponent(s.query) + (s.sources && s.sources.length ? '&sources=' + encodeURIComponent(s.sources.join(',')) : '');
        return fetch(url).then(function (r) { return r.json(); }).catch(function () { return null; });
      }));
    }).then(function (runs) {
      runs = runs.filter(function (r) { return r && r.results; });
      if (!runs.length) throw new Error('The archive search is not available right now.');
      var seen = {}, docs = [], hdqSeen = {}, hdq = [];
      for (var rank = 0; rank < 10; rank++) runs.forEach(function (r) {
        var x = r.results[rank];
        if (x && !seen[x.doc] && docs.length < 20) { seen[x.doc] = 1; docs.push(x.doc); }
      });
      runs.forEach(function (r) { (r.hdq || []).forEach(function (h) { if (!hdqSeen[h.id] && hdq.length < 5) { hdqSeen[h.id] = 1; hdq.push(h.id); } }); });
      var order = { strong: 3, partial: 2, weak: 1, none: 0 };
      var confidence = runs.map(function (r) { return r.confidence; }).sort(function (a, b) { return order[b] - order[a]; })[0];
      status('Writing the answer…');
      return post('/answer', { question: q, build: runs[0].build, docs: docs, hdq: hdq }).then(function (a) {
        if (a.stale) throw new Error('The archive was just refreshed. Please ask again.');
        if (a.error) throw new Error(a.error);
        render(q, a, confidence, runs[0]);
      });
    }).catch(function (err) {
      status('Something went wrong: ' + err.message);
    }).then(function () { busy = false; $('ah-go').disabled = false; });
  }

  function render(q, a, confidence, run) {
    var html = '<div class="ah-question">' + esc(q) + '</div>' +
      '<span class="ah-badge ' + esc(confidence) + '">' + esc(LABEL[confidence] || confidence) + '</span>';
    if (a.note) html += '<div class="ah-note">' + esc(a.note) + '</div>';
    if (a.answer) html += '<div class="ah-answer">' + md(a.answer) + '</div>';
    if (a.evidence && a.evidence.length) html += '<div class="ah-section">Evidence: records from the archive</div>' + a.evidence.map(evidenceHtml).join('');
    if (a.hdq && a.hdq.length) html += '<div class="ah-section">HDQ has covered this: earlier reporting, not evidence</div>' + a.hdq.map(hdqHtml).join('');
    html += '<div class="ah-foot">Answers use only the public records listed above, as held in HDQ\\'s archive' +
      (run && run.as_of ? ' (updated ' + esc(run.as_of.slice(0, 10)) + ')' : '') + '. Check the source before relying on a figure. Educational use only. Not investment advice.</div>';
    status('');
    $('ah-result').innerHTML = html;
    $('ah-result').style.display = 'block';
  }

  $('ah-form').addEventListener('submit', function (e) { e.preventDefault(); ask($('ah-q').value); });
  Array.prototype.forEach.call(document.querySelectorAll('.ah-chip'), function (b) {
    b.addEventListener('click', function () { var q = SUGGESTED[+b.getAttribute('data-q')]; $('ah-q').value = q; ask(q); });
  });
})();
</script>`;

  return htmlResponse(pageShell(body, {
    title: 'Ask HDQ — Answers from Canadian public records — HDQ',
    canonical: 'https://hdq.ca/fund-intel',
    activePage: 'fund-intel',
    activeDesk: 'all',
    issueNo,
    extraStyle: ASK_CSS,
    bodyClass: authed ? '' : 'overlay-active',
    extraHead: `<meta name="description" content="Ask a question and get an answer built only from public records: OSFI, Statistics Canada, CRA, Finance Canada, budgets, lobbying registries and court decisions.">`,
  }));
}
