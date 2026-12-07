const MARKER = '<!-- hdq-presentation:advisor-v1 -->';
const FIRST_DATE = '2026-12-07';
const MORNING_DESKS = ['behaviour', 'tax', 'economy', 'geo', 'market'];

function isAdvisorArticle(article) {
  const { article_type: type, desk, published_at: published } = article;
  const eligibleEdition = type === 'article' ? MORNING_DESKS.includes(desk)
    : type === desk && ['thread', 'weekend', 'month'].includes(type);
  return eligibleEdition
    && published >= FIRST_DATE
    && typeof article.body_html === 'string'
    && (article.body_html.startsWith(MARKER + '\n') || article.body_html.startsWith(MARKER + '\r\n'));
}

module.exports = { MARKER, FIRST_DATE, MORNING_DESKS, isAdvisorArticle };
