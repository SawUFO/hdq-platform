// Published editions only. A complete, verified bilingual pair goes here in one
// commit. Empty by design until the first real edition is ready; nav remains unchanged.
// See docs/weekly-commentary-release.md. No draft or fixture may be committed here.
export const editions = [];
export const weeklyEnabled = editions.length > 0;
export const weeklyPath = lang => lang === 'fr' ? '/fr/commentaire-hebdomadaire' : '/weekly-commentary';
