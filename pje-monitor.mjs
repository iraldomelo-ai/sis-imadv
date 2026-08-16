import fs from 'node:fs/promises';
import path from 'node:path';
import crypto from 'node:crypto';
import { startPjeJob, getPjeJob } from './pje-worker.mjs';

const DIR=path.resolve(process.cwd(),'data','pje-monitor');
const FILE=path.join(DIR,'monitor.json');
let state={enabled:false,intervalMinutes:60,processes:[],alerts:[],lastRunAt:null,running:false};
let timer=null;

async function load(){try{state={...state,...JSON.parse(await fs.readFile(FILE,'utf8'))};}catch{} }
async function save(){await fs.mkdir(DIR,{recursive:true});await fs.writeFile(FILE,JSON.stringify(state,null,2),'utf8');}
function digest(v){return crypto.createHash('sha256').update(String(v||'')).digest('hex').slice(0,24)}
function normCnj(v){return String(v||'').replace(/\D/g,'')}
function formatCnj(d){return d.length===20?`${d.slice(0,7)}-${d.slice(7,9)}.${d.slice(9,13)}.${d.slice(13,14)}.${d.slice(14,16)}.${d.slice(16,20)}`:d}
function clean(v){return String(v||'').replace(/\s+/g,' ').trim()}
export async function initPjeMonitor(){await load();schedule();return getState()}
export function getState(){return {enabled:state.enabled,intervalMinutes:state.intervalMinutes,processes:state.processes,lastRunAt:state.lastRunAt,running:state.running,alerts:state.alerts.filter(a=>!a.read).slice(0,100),unreadCount:state.alerts.filter(a=>!a.read).length}}
export async function configureMonitor(input={}){
 state.enabled=input.enabled!==false;
 state.intervalMinutes=Math.max(15,Math.min(10080,Number(input.intervalMinutes)||60));
 if(Array.isArray(input.processes)) state.processes=input.processes.map(x=>({id:x.id||digest(x.cnj),matterId:x.matterId||'',cnj:formatCnj(normCnj(x.cnj)),label:clean(x.label)||formatCnj(normCnj(x.cnj)),enabled:x.enabled!==false})).filter(x=>normCnj(x.cnj).length===20);
 await save();schedule();return getState();
}
export async function addProcess(input={}){const d=normCnj(input.cnj);if(d.length!==20)throw new Error('CNJ inválido.');const item={id:input.id||digest(d),matterId:input.matterId||'',cnj:formatCnj(d),label:clean(input.label)||formatCnj(d),enabled:true};state.processes=[...state.processes.filter(x=>x.id!==item.id),item];await save();return getState()}
export async function removeProcess(id){state.processes=state.processes.filter(x=>String(x.id)!==String(id));await save();return getState()}
export async function markAlertRead(id){const a=state.alerts.find(x=>String(x.id)===String(id));if(a)a.read=true;await save();return getState()}
export async function markAllRead(){state.alerts=state.alerts.map(x=>({...x,read:true}));await save();return getState()}
function addAlert({process,kind,title,detail,key}){
 const fingerprint=digest(key);if(state.alerts.some(a=>a.fingerprint===fingerprint))return false;
 state.alerts.unshift({id:crypto.randomUUID(),fingerprint,cnj:process.cnj,matterId:process.matterId||'',kind,title,detail,createdAt:new Date().toISOString(),read:false});state.alerts=state.alerts.slice(0,500);return true;
}
async function runOne(process){
 const d=normCnj(process.cnj);if(d.slice(14,16)!=='06')return {status:'SKIPPED',reason:'Motor automático homologado nesta etapa para TJCE/PJe.'};
 const started=startPjeJob({cnj:d,matterId:process.matterId,closeWhenDone:true});
 let job=started;
 for(let i=0;i<900;i++){
  await new Promise(r=>setTimeout(r,1000));job=getPjeJob(started.id)||job;
  if(['DONE','ERROR','CANCELLED','WAITING_CAPTCHA'].includes(job.status))break;
 }
 if(job.status==='WAITING_CAPTCHA'){addAlert({process,kind:'CAPTCHA',title:'Consulta PJe aguardando CAPTCHA',detail:`A consulta automática de ${process.label} aguarda validação humana.`,key:`captcha:${d}:${new Date().toISOString().slice(0,10)}`});return {status:'WAITING_CAPTCHA'};}
 if(job.status!=='DONE')throw new Error(job.error||job.message||'Consulta PJe não concluída.');
 const movements=job.movements||[];const documents=job.documents||[];
 const movementKeys=movements.map(x=>digest(`${x.dateTime||''}|${x.title||''}|${x.description||x.raw||''}|${x.document?.name||''}`));
 const documentKeys=documents.map(x=>digest(`${x.name||x.fileName||''}|${x.sourceUrl||''}|${x.text?.length||0}`));
 const previousMovementKeys=new Set(process.movementKeys||[]);
 const previousDocumentKeys=new Set(process.documentKeys||[]);
 const newMovementIndexes=[];
 movementKeys.forEach((k,i)=>{if(!previousMovementKeys.has(k))newMovementIndexes.push(i)});
 const newDocumentIndexes=[];
 documentKeys.forEach((k,i)=>{if(!previousDocumentKeys.has(k))newDocumentIndexes.push(i)});
 const changed=newMovementIndexes.length>0||newDocumentIndexes.length>0;
 process.movementKeys=Array.from(new Set([...movementKeys,...(process.movementKeys||[])])).slice(-1000);
 process.documentKeys=Array.from(new Set([...documentKeys,...(process.documentKeys||[])])).slice(-1000);
 process.lastSignature=digest(JSON.stringify(movementKeys));
 process.lastDocumentSignature=digest(JSON.stringify(documentKeys));
 process.lastSyncAt=new Date().toISOString();
 for(const i of newMovementIndexes){const mv=movements[i];addAlert({process,kind:'ANDAMENTO',title:`Novo andamento: ${mv.title||'Movimentação processual'}`,detail:mv.description||mv.text||mv.raw||'',key:`movement:${d}:${movementKeys[i]}`});}
 for(const i of newDocumentIndexes){const doc=documents[i];addAlert({process,kind:'DOCUMENTO',title:`Novo documento processual: ${doc.name||doc.fileName||'Documento PJe'}`,detail:doc.text?doc.text.slice(0,1200):`Documento capturado do PJe/TJCE.`,key:`document:${d}:${documentKeys[i]}`});}
 return {status:'DONE',changed,newMovements:newMovementIndexes.length,newDocuments:newDocumentIndexes.length,movements:movements.length,documents:documents.length,jobId:job.id};
}
export async function runMonitor(){
 if(state.running)return {skipped:true,reason:'monitoramento já em execução',...getState()};
 state.running=true;state.lastRunAt=new Date().toISOString();await save();const results=[];
 try{for(const p of state.processes.filter(x=>x.enabled!==false)){try{results.push({cnj:p.cnj,...await runOne(p)})}catch(e){results.push({cnj:p.cnj,status:'ERROR',error:e.message});addAlert({process:p,kind:'ERRO',title:'Falha na consulta automática do PJe',detail:e.message,key:`error:${p.cnj}:${e.message}:${new Date().toISOString().slice(0,13)}`})}}}
 finally{state.running=false;await save()}
 return {results,...getState()};
}
function schedule(){if(timer)clearInterval(timer);if(!state.enabled)return;timer=setInterval(()=>runMonitor().catch(()=>{}),state.intervalMinutes*60000)}
