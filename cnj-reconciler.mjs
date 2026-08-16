import crypto from 'node:crypto';
import { startPjeJob, getPjeJob } from './pje-worker.mjs';
import { buildIngestionPlan } from './document-ingestion.mjs';

const ALIASES={
'01':'tjac','02':'tjal','03':'tjap','04':'tjam','05':'tjba','06':'tjce','07':'tjdft','08':'tjes','09':'tjgo','10':'tjma','11':'tjmt','12':'tjms','13':'tjmg','14':'tjpa','15':'tjpb','16':'tjpr','17':'tjpe','18':'tjpi','19':'tjrj','20':'tjrn','21':'tjrs','22':'tjro','23':'tjrr','24':'tjsc','25':'tjse','26':'tjsp','27':'tjto'};
const norm=v=>String(v||'').replace(/\D/g,'');
const format=d=>d.length===20?`${d.slice(0,7)}-${d.slice(7,9)}.${d.slice(9,13)}.${d.slice(13,14)}.${d.slice(14,16)}.${d.slice(16,20)}`:d;
const dateOf=x=>x?.dateTime||x?.dataHora||x?.date||x?.data||x?.dataDisponibilizacao||x?.dataPublicacao||null;
const titleOf=x=>x?.title||x?.nome||x?.name||x?.tipoComunicacao||x?.tipo||'Movimentação processual';
const hash=v=>crypto.createHash('sha256').update(JSON.stringify(v)).digest('hex').slice(0,20);
async function dataJud(cnj,opts={}){
 const code=cnj.slice(14,16);const alias=opts.alias||`api_publica_${ALIASES[code]||'tjce'}`;const endpoint=(opts.endpoint||'https://api-publica.datajud.cnj.jus.br').replace(/\/$/,'');
 const body={size:50,query:{match:{numeroProcesso:cnj}}};
 const r=await fetch(`${opts.proxy||'http://127.0.0.1:17891'}/api/datajud/search`,{method:'POST',headers:{'Content-Type':'application/json',...(opts.apiKey?{'X-DataJud-Api-Key':opts.apiKey}:{})},body:JSON.stringify({endpoint,alias,body})});
 const data=await r.json().catch(()=>({})); if(!r.ok) throw new Error(`DataJud HTTP ${r.status}`);
 const hits=data?.hits?.hits||[];const raw=hits[0]?._source||hits[0];
 return {available:true,source:'DataJud',count:hits.length,raw,hits,movements:(raw?.movimentos||[]).map(x=>({dateTime:dateOf(x),title:titleOf(x),detail:x?.complement||x?.complementosTabelados?.map(y=>y.nome||y.descricao).join(' · ')||'',externalId:x?.codigo?`${x.codigo}:${dateOf(x)}`:hash(x)}))};
}
async function djen(cnj,opts={}){
 const endpoint=(opts.endpoint||'https://comunicaapi.pje.jus.br/api/v1/comunicacao').replace(/\/$/,'');
 const u=new URL(opts.proxy?`${opts.proxy}/api/djen/search`:endpoint);
 if(opts.proxy){u.searchParams.set('numeroProcesso',cnj);}else{u.searchParams.set('numeroProcesso',cnj);u.searchParams.set('pagina','1');u.searchParams.set('itensPorPagina','50');}
 const r=await fetch(u,{headers:{Accept:'application/json'}});const data=await r.json().catch(()=>({}));if(!r.ok)throw new Error(`DJEN HTTP ${r.status}`);
 const items=Array.isArray(data?.items)?data.items:Array.isArray(data?.content)?data.content:[];
 return {available:true,source:'DJEN',count:items.length,raw:data,movements:items.map(x=>({dateTime:dateOf(x),title:titleOf(x),detail:x?.texto||x?.conteudo||x?.mensagem||'',externalId:x?.hash||x?.id||hash(x)}))};
}
async function pje(cnj,matterId){
 const started=startPjeJob({cnj,matterId,closeWhenDone:true});let job=started;
 for(let i=0;i<900;i++){await new Promise(r=>setTimeout(r,1000));job=getPjeJob(started.id)||job;if(['DONE','ERROR','CANCELLED','WAITING_CAPTCHA'].includes(job.status))break;}
 if(job.status!=='DONE')return {available:false,status:job.status,error:job.error||job.message||'Consulta PJe não concluída.',jobId:job.id,movements:[]};
 return {available:true,source:'PJe/TJCE',status:job.status,jobId:job.id,
   // Preserve the complete PJe movement objects here. The unified canonical list
   // is useful for de-duplication, but it must not be the only representation
   // because the PJe movement may carry the document that belongs to it.
   movements:(job.movements||[]).map(x=>({
    ...x,
    dateTime:dateOf(x),
    title:titleOf(x),
    detail:x?.description||x?.text||x?.raw||'',
    externalId:x?.id||hash(x)
   })),
   documents:job.documents||[],raw:job};
}
function dataJudProcess(raw,cnj){
 const classe=raw?.classe?.nome||raw?.classe?.descricao||raw?.classeProcessual?.nome||'';
 const assunto=Array.isArray(raw?.assuntos)?raw.assuntos.map(x=>x.nome||x.descricao).filter(Boolean).join(' · '):(raw?.assunto?.nome||'');
 const orgao=raw?.orgaoJulgador?.nome||raw?.orgaoJulgador?.descricao||'';
 const data=raw?.dataAjuizamento||raw?.dataDistribuicao||'';
 const value=raw?.valorCausa?.valor||raw?.valorCausa||'';
 return {number:format(cnj),className:classe,subject:assunto,courtUnit:orgao,distributionDate:data?String(data).slice(0,10):'',causeValue:value,system:'DataJud',rawText:''};
}
function mergeProcess(pjeProcess,dataJudResult,cnj){
 const p=pjeProcess||{};const d=dataJudProcess(dataJudResult?.raw,cnj);
 return {...d,...Object.fromEntries(Object.entries(p).filter(([k,v])=>v!==undefined&&v!==null&&String(v)!=='')),parties:p.parties||[],number:p.number||format(cnj)};
}

function canonical(sources){
 const all=[];for(const s of sources){for(const m of s.movements||[])all.push({...m,source:s.source,sourceRank:s.source==='PJe/TJCE'?3:s.source==='DataJud'?2:1});}
 const groups=new Map();for(const x of all){const k=`${x.dateTime||''}|${String(x.title||'').toLowerCase().replace(/\s+/g,' ').trim()}`;const old=groups.get(k);if(!old||x.sourceRank>old.sourceRank)groups.set(k,x);}
 const movements=[...groups.values()].sort((a,b)=>String(b.dateTime||'').localeCompare(String(a.dateTime||'')));
 const latest=movements[0]||null;
 return {latest,movements,total:movements.length,signature:hash(movements.map(x=>({dateTime:x.dateTime,title:x.title,source:x.source}))),conflicts:all.length-movements.length};
}
export async function reconcileProcess({cnj,matterId='',apiKey='',endpoint='',djenEndpoint='',proxy='http://127.0.0.1:17891'}={}){
 const digits=norm(cnj);if(digits.length!==20)throw new Error('CNJ inválido.');
 const results=[];
 const p=await pje(digits,matterId);results.push(p);
 try{results.push(await dataJud(digits,{apiKey,endpoint,proxy}))}catch(e){results.push({source:'DataJud',available:false,error:e.message,movements:[]});}
 try{results.push(await djen(digits,{endpoint:djenEndpoint,proxy}))}catch(e){results.push({source:'DJEN',available:false,error:e.message,movements:[]});}
 const c=canonical(results);
 const pjeResult=results.find(s=>s.source==='PJe/TJCE')||{};const dataJudResult=results.find(s=>s.source==='DataJud')||{};const process=mergeProcess(pjeResult.process,dataJudResult,digits);
 return {ok:true,cnj:format(digits),matterId,tribunal:digits.slice(14,16)==='06'?'TJCE':digits.slice(14,16)==='19'?'TJRJ':'Outro',consultedAt:new Date().toISOString(),sources:results.map(s=>({source:s.source,status:s.status||null,available:s.available,count:s.count||s.movements?.length||0,error:s.error||null})),canonical:c,
  // Explicit PJe payload used by the importer. Keep this separate from canonical.
  // This prevents reconciliation/deduplication from hiding PJe movements or their
  // document relationship.
  pjeMovements:p.movements||[],documents:p.documents||[],pjeJobId:p.jobId,process};
}
