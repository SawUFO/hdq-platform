const str = v => typeof v === 'string' && v.trim().length > 0;
const date = v => /^\d{4}-\d{2}-\d{2}$/.test(v) && Number.isFinite(Date.parse(v)) && new Date(v).toISOString().slice(0,10) === v;
const stamp = v => typeof v === 'string' && /^\d{4}-\d\d-\d\dT\d\d:\d\d:\d\d(?:Z|[+-]\d\d:\d\d)$/.test(v) && Number.isFinite(Date.parse(v));
export const https = v => { try { const u = new URL(v); return u.protocol === 'https:' && !u.username && !u.password; } catch { return false; } };
const forbidden = /\bhdq(?:\.ca)?\b/i;
export function validateEditions(editions, opts={}) {
  const errors = [], seen = new Set();
  const need = (ok, label) => { if(!ok) errors.push(label); };
  for (const e of editions) {
    const k=e?.id;
    need(date(k) && !seen.has(k), 'Unique edition id in YYYY-MM-DD format'); seen.add(k);
    need(Number.isInteger(e.revision) && e.revision>0, k+': revision');
    need(date(e.weekStart)&&date(e.weekEnd)&&e.weekStart<=e.weekEnd, k+': date range');
    need(stamp(e.cutoff)&&stamp(e.publishedAt)&&Date.parse(e.cutoff)<=Date.parse(e.publishedAt),k+': cutoff and publication timestamp');
    need(opts.allowFuture || Date.parse(e.publishedAt)<=Date.now(),k+': future publication');
    need(e.weekEnd<=e.cutoff?.slice(0,10),k+': cutoff precedes week end');
    need(e.reviewed === true,k+': editorial review');
    need(e.revision===1 || ['en','fr'].every(l=>str(e[l]?.correction)),k+': bilingual correction note');
    for(const lang of ['en','fr']){
      const p=e[lang]||{}, loc=k+'/'+lang;
      need(str(p.title)&&str(p.summary),loc+': title/summary');
      need(Array.isArray(p.sections)&&p.sections.length>=2&&p.sections.every(s=>str(s.heading)&&Array.isArray(s.paragraphs)&&s.paragraphs.length&&s.paragraphs.every(str)&&Array.isArray(s.refs)&&s.refs.length&&s.refs.every(n=>Number.isInteger(n)&&n>=1&&n<=p.sources?.length)), loc+': sections and numbered references');
      need(Array.isArray(p.sources)&&p.sources.length>=2&&p.sources.every(s=>str(s.label)&&https(s.url)&&date(s.date)&&s.date<=e.cutoff?.slice(0,10)),loc+': dated sources');
      need(!forbidden.test(JSON.stringify(p)),loc+': transferable content must be neutral; use primary sources instead of house links');
      if(p.marketSnapshot!==undefined) need(Array.isArray(p.marketSnapshot)&&p.marketSnapshot.length>0&&p.marketSnapshot.every(x=>str(x.label)&&str(x.value)&&str(x.note)&&Array.isArray(x.refs||[x.ref])&&(x.refs||[x.ref]).length&&(x.refs||[x.ref]).every(n=>Number.isInteger(n)&&n>=1&&n<=p.sources?.length)),loc+': market snapshot references');
      if(p.chart){
        const c=p.chart;
        need([c.title,c.unit,c.period,c.method,c.alt,c.rights].every(str)&&https(c.sourceUrl)&&str(c.sourceLabel)&&date(c.asOf)&&c.asOf<=e.cutoff?.slice(0,10),loc+': chart metadata/rights');
        need(Array.isArray(c.points)&&c.points.length>=2&&c.points.length<=12&&c.points.every(x=>str(x.label)&&Number.isFinite(x.value)),loc+': original chart data');
      } else need(str(p.chartOmission),loc+': no chart justification');
      if(p.supplemental) need(Array.isArray(p.supplemental)&&p.supplemental.every(str),loc+': supplementary disclosures');
      need(opts.allowIdentity || !p.identity,loc+': no branded identity in free phase');
    }
  }
  if(errors.length) throw new Error(errors.join('\n'));
  return true;
}
