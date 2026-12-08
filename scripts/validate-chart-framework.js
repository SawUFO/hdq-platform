// Production subset of the toolkit's structural checks. Compile article JS
// for syntax only. The publishing runner must not execute article scripts.
const { Script } = require("node:vm");
const { extractCharts } = require("./extract-charts.js");

const FIRST_CHART_DATE = "2026-12-08";
const FONT = "-apple-system,BlinkMacSystemFont,Roboto,Helvetica,Arial,sans-serif";
const SVG_PALETTE = new Set([
  "#397955", "#8a3030", "#f0f6f0", "#fcf5f4", "#e8a825",
  "#4a5568", "#56585b", "#8b99af", "#1a3560", "#ffffff", "#f9f9f9",
  "#d0d0d0", "#ececec", "#111111",
]);
const WRAPPER = '<div class="hdq-chart">';
const INLINE_SCRIPT = /<script>([\s\S]*?)<\/script>/gi;
const hasText = html => Boolean(html.replace(/<[^>]*>|&nbsp;|&#160;/gi, "").trim());

function checkChart(chart, index, where) {
  const errors = [];
  const fail = detail => errors.push(`${where} chart ${index}: ${detail}`);
  const html = chart.chart_html;
  const markup = html.replace(INLINE_SCRIPT, "");
  const scripts = [...html.matchAll(INLINE_SCRIPT)];
  const header = /<div style="background:#f5f5f5[^"]*">([\s\S]*?)<\/div>/.exec(markup)?.[1];
  const expectedSizes = [13, 20, 13, 11];
  const spans = [...(header || "").matchAll(/<span style="([^"]*)">([\s\S]*?)<\/span>/gi)];
  if (!markup.startsWith(WRAPPER)
      || !markup.includes(`width:100%;font-family:${FONT};`)
      || spans.length !== 4
      || spans.some((span, i) => !span[1].includes(`font-size:${expectedSizes[i]}px;`))
      || !hasText(spans[0][2]) || !hasText(spans[1][2])) {
    fail("use the toolkit wrapper, font stack and four-span header with title and value");
  }
  if (!hasText(chart.source_attribution) || (markup.match(/\bhdq\.ca\b/gi) || []).length !== 1
      || !hasText(chart.chart_caption)) {
    fail("include the toolkit source attribution, one hdq.ca watermark and a chart caption");
  }
  if (scripts.length !== 1 || (html.match(/<script\b/gi) || []).length !== 1) {
    fail("include one plain inline SVG renderer inside the chart wrapper");
    return errors;
  }

  const source = scripts[0][1];
  try {
    new Script(source);
  } catch (error) {
    fail(`invalid chart JavaScript (${error.message})`);
    return errors;
  }

  if (!/^\s*\(function\s*\(\)\s*\{\s*(?:var|const|let)\s+_cs\s*=\s*document\.currentScript\s*;/.test(source)
      || !/function\s+el\s*\(\s*tag\s*,\s*attrs\s*,\s*txt\s*\)/.test(source)
      || !/_cs\.parentNode\.appendChild\(svg\);?\s*\}\)\(\);?\s*$/.test(source)) {
    fail("use the toolkit's local element helper and currentScript SVG mount");
  }
  if (!/svg\.setAttribute\(\s*["']viewBox["']\s*,\s*["']0 0 680 (?:300|340|360)["']\s*\)/.test(source)
      || !/svg\.setAttribute\(\s*["']width["']\s*,\s*["']100%["']\s*\)/.test(source)
      || !source.includes(FONT)) {
    fail("use the toolkit typography, 680-unit viewBox and responsive SVG width");
  }
  const offPalette = [...new Set([...source.matchAll(/["'](#[\da-f]{3,8})["']/gi)]
    .map(match => match[1].toLowerCase()).filter(colour => !SVG_PALETTE.has(colour)))];
  if (offPalette.length) fail(`SVG colours outside the HDQ palette: ${offPalette.join(", ")}`);
  const standardPillHeight = /\bpillH\s*=\s*1[56](?=\s*[,;])/.test(source);
  const pillRect = [...source.matchAll(/el\(\s*["']rect["']\s*,\s*\{([^}]+)\}/gi)]
    .some(([, attrs]) => /\bfill\s*:\s*["']#e8a825["']/i.test(attrs)
      && /\brx\s*:\s*(?:["']3["']|3)(?=\s*[,}])/.test(attrs + ",")
      && (/\bheight\s*:\s*1[56]\b/.test(attrs)
        || (standardPillHeight && /\bheight\s*:\s*pillH\b/.test(attrs))));
  const pillCalls = [...source.matchAll(/\bpill\s*\(/g)];
  const pillHelper = /\bfunction\s+pill\s*\(/.test(source);
  if (!pillRect || (source.match(/["']#e8a825["']/gi) || []).length !== 1
      || (pillHelper && pillCalls.length !== 2)) {
    fail("include one in-plot HDQ gold value pill with the toolkit geometry");
  }
  return errors;
}

function validateArticleCharts(article, where) {
  if (article.published_at.slice(0, 10) < FIRST_CHART_DATE) return [];

  const body = article.body_html || "";
  const charts = extractCharts(body, article.slug, article.desk, article.article_type, article.published_at, article.tags);
  const wrapperCount = (body.match(/class\s*=\s*["'][^"']*\bhdq-chart\b(?!-)[^"']*["']/gi) || []).length;
  const svgScriptCount = [...body.matchAll(/<script\b[^>]*>([\s\S]*?)<\/script>/gi)]
    .filter(match => /createElementNS|<svg\b|\.setAttribute\(\s*["']viewBox/i.test(match[1])).length;
  const errors = [];
  if (wrapperCount !== charts.length || svgScriptCount !== charts.length
      || /<canvas\b|<svg\b[^>]*\bviewBox\s*=/i.test(body)) {
    errors.push(`${where}: each SVG chart must use one extractable toolkit wrapper and inline renderer`);
  }
  for (const [index, chart] of charts.entries()) errors.push(...checkChart(chart, index + 1, where));
  return errors;
}

module.exports = { validateArticleCharts };
