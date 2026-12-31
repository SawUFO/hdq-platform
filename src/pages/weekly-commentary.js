import { editions, weeklyPath } from '../weekly/editions.js';
import { renderArticle, renderIndex, labels } from '../weekly/render.js';
import { htmlResponse, pageShell } from '../shell.js';
export function weeklyRoute(request,path,items=editions){
 const lang=path.startsWith('/fr/')?'fr':'en',base=weeklyPath(lang);
 if(path!==base&&!path.startsWith(base+'/'))return null;
 if(!['GET','HEAD'].includes(request.method))return new Response('Method not allowed',{status:405,headers:{Allow:'GET, HEAD'}});
 if(!items.length)return new Response('Not found',{status:404});
 const t=labels(lang);
 if(path===base) return htmlResponse(pageShell(renderIndex(items,lang),{lang,title:t.name,activePage:'weekly-commentary',canonical:'https://hdq.ca'+base,toggleHref:weeklyPath(lang==='en'?'fr':'en'),metaDescription:t.desc}));
 const e=items.find(x=>path===base+'/'+x.id);
 return e?htmlResponse(renderArticle(e,lang)):new Response('Not found',{status:404});
}
