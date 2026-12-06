const MARKER = '<!-- hdq-presentation:advisor-v1 -->';
const FIRST_DATE = '2026-12-07';
const MORNING_DESKS = ['behaviour', 'tax', 'economy', 'geo', 'market'];

function isAdvisorArticle(article) {
  return article.article_type === 'article'
    && MORNING_DESKS.includes(article.desk)
    && article.published_at >= FIRST_DATE
    && typeof article.body_html === 'string'
    && (article.body_html.startsWith(MARKER + '\n') || article.body_html.startsWith(MARKER + '\r\n'));
}

module.exports = { MARKER, FIRST_DATE, MORNING_DESKS, isAdvisorArticle };
