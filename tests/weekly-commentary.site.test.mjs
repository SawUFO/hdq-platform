import test from 'node:test';
import assert from 'node:assert/strict';
import worker from '../src/index.js';
import {weeklyRoute} from '../src/pages/weekly-commentary.js';
import {validateEditions} from '../src/weekly/validate.js';
import {copyText, renderArticle} from '../src/weekly/render.js';
import {editions,weeklyEnabled} from '../src/weekly/editions.js';
import {pageShell} from '../src/shell.js';
const get = p=>new Request('https://hdq.ca'+p);
const fixture = lang=>({
 title: lang==='fr'?'Un titre fictif assez long pour vérifier la mise en page du commentaire hebdomadaire pour les investisseurs canadiens':'A deliberately long fictional headline for testing the weekly commentary layout with Canadian investors',
 marketSnapshot:[{label:'Test snapshot',value:'Fictitious value',note:'Fictitious note',ref:1}],
 summary: lang==='fr'?'Contenu de test fictif, aucun fait financier.':'Fictional test text, not financial information.',
 sections:[{heading:'Test A',paragraphs:['Example & <script> not executable.'],refs:[1]},{heading:'Test B',paragraphs:['Fictional second section.'],refs:[2]}],
 sources:[{label:'Fictional source A',url:'https://example.com/a',date:'2026-12-20'},{label:'Fictional source B',url:'https://example.com/b',date:'2026-12-21'}],
 chart:{title:'Fictional chart',unit:'Test units',period:'Test period',method:'Fictional numbers',alt:'Illustrative negative, zero, positive values',sourceLabel:'Test source',sourceUrl:'https://example.com/a',asOf:'2026-12-21',rights:'Test only',points:[{label:'Test A',value:-3},{label:'Test B',value:0},{label:'Test C',value:5}]}
});
export function sample(){return {id:'2026-12-21',weekStart:'2026-12-15',weekEnd:'2026-12-21',cutoff:'2026-12-21T17:00:00-05:00',publishedAt:'2026-12-21T18:00:00-05:00',revision:1,reviewed:true,en:fixture('en'),fr:fixture('fr')}}
test('real manifest valid; gated index/nav until first verified pair',async()=>{
 validateEditions(editions);
 if(!weeklyEnabled){for(const p of ['/weekly-commentary','/fr/commentaire-hebdomadaire'])assert.equal((await worker.fetch(get(p),{})).status,404); assert.ok(pageShell('').includes('href="/fund-intel"'))}
 else {for(const p of ['/weekly-commentary','/fr/commentaire-hebdomadaire'])assert.equal((await worker.fetch(get(p),{})).status,200)}
});
test('bilingual pair, source and cutoff validation, free-phase identity',()=>{
 const s=sample();assert.ok(validateEditions([s]));const bad=structuredClone(s);bad.fr.sources[0].date='2027-01-01';assert.throws(()=>validateEditions([bad]));bad.fr=s.fr;bad.en.identity={name:'Fictitious'};assert.throws(()=>validateEditions([bad]));assert.throws(()=>validateEditions([s,s]));
});
test('both article routes, index, no body brand, escaped text, chart/copy/disclosures',async()=>{
 const s=sample();
 for(const [lang,base] of [['en','/weekly-commentary'],['fr','/fr/commentaire-hebdomadaire']]){
  const res=weeklyRoute(get(base+'/'+s.id),base+'/'+s.id,[s]), html=await res.text();assert.equal(res.status,200);
  assert.ok(html.includes(s[lang].title));assert.ok(html.includes('lang="'+(lang==='fr'?'fr-CA':'en-CA')+'"'));assert.ok(!/hdq\.ca|HDQ_LOGO|<script> not executable/i.test(html));
  assert.ok(html.includes('&lt;script&gt;'));assert.ok(html.includes('Fictional chart'));assert.ok(html.includes('Test only'));assert.ok(html.includes('Test snapshot'));assert.ok(copyText(s,lang).includes('Test snapshot'));assert.ok(copyText(s,lang).includes('Test only'));assert.ok(html.includes('source-1'));assert.ok(copyText(s,lang).includes('https://example.com/a'));assert.ok(copyText(s,lang).includes(lang==='fr'?'Renseignements importants':'Important information'));
  assert.ok((await weeklyRoute(get(base),base,[s]).text()).includes(s[lang].title));assert.equal(weeklyRoute(get(base+'/unknown'),base+'/unknown',[s]).status,404);
 }
});
test('old landing redirect activates only with a real complete pair',()=>{
 const req=get('/fund-intel'); assert.equal(weeklyRoute(req,'/fund-intel',[]),null);
 const redirect=weeklyRoute(req,'/fund-intel',[sample()]); assert.equal(redirect.status,302);assert.equal(redirect.headers.get('location'),'https://hdq.ca/weekly-commentary');
 assert.equal(weeklyRoute(get('/fund-intel/owner'),'/fund-intel/owner',[sample()]),null);
});
test('identity supports long names and is not in free article',()=>{
 const s=sample();s.en.identity={name:'Fictitious Name, CFP, CFA',title:'Fictitious senior investment specialist',firm:'Fictitious investment firm with a long name',bio:'Long fictional biography for layout. '.repeat(12),contact:'test@example.com',website:'https://example.com'};
 assert.ok(renderArticle(s,'en').includes('class="identity"'));assert.ok(!renderArticle(sample(),'en').includes('<section class="identity">'));
});
test('ordinary news, archive, about and French routes remain reachable',async()=>{
 const {fakeD1}=await import('./fake-d1.mjs');
 const base=new URL('../scripts/',import.meta.url).pathname;
 const db=()=>{const d=fakeD1([base+'schema.sql',base+'migrate-add-caption.sql',base+'migrate-add-sources.sql']);d.raw.exec('CREATE TABLE charts (chart_html TEXT, chart_title TEXT, chart_value TEXT, chart_change TEXT, desk TEXT, article_slug TEXT, published_at TEXT)'); return d;};
 const env={DB:db(),DB_FR:db()};
 for(const path of ['/news','/archive','/about','/fr','/fr/archives']){
   const result=await worker.fetch(get(path),env);
   assert.equal(result.status,200,path);
   assert.ok((await result.text()).includes('<html'),path);
 }
});
