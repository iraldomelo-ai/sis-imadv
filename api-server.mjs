import express from 'express';
import dotenv from 'dotenv';
import crypto from 'node:crypto';
import fs from 'node:fs/promises';
import path from 'node:path';
import {startPjeJob,getPjeJob,resumePjeJob,cancelPjeJob,listPjeJobs} from './pje-worker.mjs';
import {initPjeMonitor,getState as getPjeMonitorState,configureMonitor,addProcess,removeProcess,markAlertRead,markAllRead,runMonitor} from './pje-monitor.mjs';
import {reconcileProcess} from './cnj-reconciler.mjs';
import { chromium } from 'playwright';
import {resolveCNJ,stateTribunals} from './cnj-national.mjs';

dotenv.config();
const app=express();
app.use(express.json({limit:'50mb'}));
app.set('trust proxy',true);

function clientIp(req){return String(req.headers['x-forwarded-for']||req.socket.remoteAddress||'').split(',')[0].trim().replace('::ffff:','')||'desconhecido'}
function datajudHeaders(req){
 const raw=req.headers['x-datajud-api-key']||req.headers['authorization']||process.env.DATAJUD_API_KEY||'';
 const key=String(raw||'').trim().replace(/^APIKey\s+/i,'');
 return {'Content-Type':'application/json','Accept':'application/json', ...(key?{Authorization:`APIKey ${key}`}:{})};
}
app.get('/api/health',(req,res)=>res.json({ok:true,service:'sistema-juridico-api',time:new Date().toISOString()}));
const PJE_CONNECTORS=stateTribunals();
app.get('/api/pje/connectors',(req,res)=>res.json({ok:true,connectors:PJE_CONNECTORS,scope:'public-consultation',source:'CNJ number routing'}));
app.post('/api/pje/automation/start',async(req,res)=>{try{const {cnj,matterId,closeWhenDone=true}=req.body||{};const route=resolveCNJ(cnj);if(route.segmentCode!=='8')return res.status(400).json({error:`O CNJ pertence ao segmento ${route.segment}, não à Justiça Estadual/DFT. Tribunal/segmento identificado: ${route.tribunalName||route.segment}.`});if(!route.pjeUrl)return res.status(400).json({error:`Tribunal identificado: ${route.tribunalName}. Não há conector PJe público automatizado cadastrado para este tribunal. O sistema não irá inventar uma URL.`});const job=startPjeJob({cnj:route.digits,matterId,closeWhenDone});res.json({ok:true,route,job});}catch(e){res.status(500).json({error:e.message})}});
app.get('/api/pje/automation/jobs',(req,res)=>res.json({ok:true,jobs:listPjeJobs()}));
app.get('/api/pje/automation/:id',(req,res)=>{const job=getPjeJob(req.params.id);if(!job)return res.status(404).json({error:'Consulta PJe não encontrada.'});res.json({ok:true,job})});
app.post('/api/pje/automation/:id/resume',(req,res)=>{const job=resumePjeJob(req.params.id);if(!job)return res.status(404).json({error:'Consulta PJe não encontrada.'});res.json({ok:true,job})});
app.post('/api/pje/automation/:id/cancel',(req,res)=>{const job=cancelPjeJob(req.params.id);if(!job)return res.status(404).json({error:'Consulta PJe não encontrada.'});res.json({ok:true,job})});
app.post('/api/cnj/reconcile',async(req,res)=>{try{const data=await reconcileProcess(req.body||{});res.json(data)}catch(e){res.status(400).json({ok:false,error:e.message})}});
app.get('/api/cnj/resolve',(req,res)=>{try{res.json({ok:true,...resolveCNJ(req.query.cnj||'')})}catch(e){res.status(400).json({ok:false,error:e.message})}});
app.get('/api/pje/resolve',(req,res)=>{try{const r=resolveCNJ(req.query.cnj||'');res.json({ok:true,...r,connectors:r.pjeUrl?[{name:`PJe ${r.tribunal}`,url:r.pjeUrl}]:[],preferred:r.pjeUrl||r.publicUrl||''})}catch(e){res.status(400).json({ok:false,error:e.message})}});

app.get('/api/pje/monitor',(req,res)=>res.json({ok:true,...getPjeMonitorState()}));
app.post('/api/pje/monitor/config',async(req,res)=>{try{res.json({ok:true,...await configureMonitor(req.body||{})})}catch(e){res.status(400).json({error:e.message})}});
app.post('/api/pje/monitor/processes',async(req,res)=>{try{res.json({ok:true,...await addProcess(req.body||{})})}catch(e){res.status(400).json({error:e.message})}});
app.delete('/api/pje/monitor/processes/:id',async(req,res)=>res.json({ok:true,...await removeProcess(req.params.id)}));
app.post('/api/pje/monitor/run',async(req,res)=>{try{res.json({ok:true,...await runMonitor()})}catch(e){res.status(500).json({error:e.message})}});
app.get('/api/pje/alerts',(req,res)=>res.json({ok:true,...getPjeMonitorState()}));
app.post('/api/pje/alerts/:id/read',async(req,res)=>res.json({ok:true,...await markAlertRead(req.params.id)}));
app.post('/api/pje/alerts/read-all',async(req,res)=>res.json({ok:true,...await markAllRead()}));

const GED_STORAGE=path.resolve(process.cwd(),'data','ged-files');
async function ensureGedStorage(){await fs.mkdir(GED_STORAGE,{recursive:true});}
function safeGedKey(key){return String(key||'').replace(/[^a-zA-Z0-9._-]/g,'_').slice(0,180);}
app.post('/api/ged/files',async(req,res)=>{try{const {key,data,mimeType='application/octet-stream'}=req.body||{};if(!key||!data||!String(data).startsWith('data:'))return res.status(400).json({error:'Arquivo GED inválido.'});await ensureGedStorage();const safe=safeGedKey(key);await fs.writeFile(path.join(GED_STORAGE,safe+'.json'),JSON.stringify({key:safe,data,mimeType,updatedAt:new Date().toISOString()}));res.json({ok:true,key:safe});}catch(e){res.status(500).json({error:'Falha ao armazenar arquivo GED.'})}});
app.get('/api/ged/files/:key',async(req,res)=>{try{const safe=safeGedKey(req.params.key);const raw=await fs.readFile(path.join(GED_STORAGE,safe+'.json'),'utf8');res.json(JSON.parse(raw));}catch(e){res.status(404).json({error:'Arquivo GED não encontrado.'})}});
app.get('/api/client-info',(req,res)=>res.json({ip:clientIp(req),requestId:crypto.randomUUID()}));
app.post('/api/pdf/certidao',async(req,res)=>{
  try{
    const {title='',content='',clientExplanation='',dateTime='',matterNumber='',clientName=''}=req.body||{};
    const {PDFDocument,StandardFonts,rgb}=await import('pdf-lib');
    const pdf=await PDFDocument.create();
    let page=pdf.addPage([595,842]);
    const font=await pdf.embedFont(StandardFonts.Helvetica);
    const bold=await pdf.embedFont(StandardFonts.HelveticaBold);
    const wine=rgb(0.25,0.12,0.12);
    page.drawText('IRALDO MELO ADVOCACIA',{x:50,y:790,size:14,font:bold,color:wine});
    page.drawText('CERTIDÃO INTERNA',{x:50,y:765,size:12,font:bold,color:wine});
    if(title)page.drawText(String(title).toUpperCase().slice(0,90),{x:50,y:746,size:10,font:bold});
    let y=724;
    const meta=[
      matterNumber?`Processo/Pasta: ${matterNumber}`:'',
      clientName?`Cliente: ${clientName}`:'',
      dateTime?`Data/hora do andamento: ${new Date(dateTime).toLocaleString('pt-BR')}`:''
    ].filter(Boolean);
    for(const line of meta){page.drawText(line,{x:50,y,size:9,font});y-=14;}
    y-=10;
    const drawParagraphs=(text,label)=>{
      if(!text)return;
      page.drawText(label,{x:50,y,size:10,font:bold});y-=16;
      const clean=String(text).replace(/<[^>]+>/g,' ').replace(/\s+/g,' ').trim();
      for(const para of clean.split(/\n+/)){
        let line='';
        for(const word of para.split(' ')){
          const test=line?`${line} ${word}`:word;
          if(font.widthOfTextAtSize(test,10)>495){
            page.drawText(line,{x:50,y,size:10,font});y-=16;line=word;
            if(y<60){page=pdf.addPage([595,842]);y=790;}
          }else line=test;
        }
        if(line){page.drawText(line,{x:50,y,size:10,font});y-=18;}
        y-=4;
        if(y<60){page=pdf.addPage([595,842]);y=790;}
      }
      y-=10;
    };
    drawParagraphs(content,'TEOR:');
    drawParagraphs(clientExplanation,'EXPLICAÇÃO AO CLIENTE:');
    page.drawText(`Certidão gerada automaticamente em ${new Date().toLocaleString('pt-BR')}.`,{x:50,y:40,size:8,font});
    const bytes=await pdf.save();
    const b64=Buffer.from(bytes).toString('base64');
    res.json({ok:true,data:`data:application/pdf;base64,${b64}`,size:bytes.length});
  }catch(e){res.status(500).json({error:'Não foi possível gerar a certidão em PDF: '+e.message})}
});
const DATAJUD_PUBLIC_KEY_FALLBACK='cDZHYzlZa0JadVREZDJCendQbXY6SkJlTzNjLV9TRENyQk1RdnFKZGRQdw==';
async function getDataJudPublicKey(){
 try{
  const r=await fetch('https://datajud-wiki.cnj.jus.br/api-publica/acesso/',{headers:{Accept:'text/html,application/xhtml+xml'},redirect:'follow'});
  const html=await r.text();
  const patterns=[
   /Authorization:\s*APIKey\s+([^\s<\"']+)/i,
   /APIKey\s+([A-Za-z0-9+\/=._-]{20,})/i,
   /APIKey\s*[:：]\s*([A-Za-z0-9+\/=._-]{20,})/i
  ];
  for(const re of patterns){const m=html.match(re);if(m?.[1])return {apiKey:m[1],source:'Datajud-Wiki'};}
 }catch{}
 return {apiKey:DATAJUD_PUBLIC_KEY_FALLBACK,source:'CNJ-Wiki fallback',fallback:true};
}
app.get('/api/datajud/public-key',async(req,res)=>{
 try{
  const data=await getDataJudPublicKey();
  return res.json(data);
 }catch(e){return res.status(502).json({error:`Falha ao obter a chave pública do DataJud: ${e.message}`})}
});
app.post('/api/datajud/search',async(req,res)=>{
 try{
  const {endpoint='https://api-publica.datajud.cnj.jus.br',alias='api_publica_tjce',body}=req.body||{};
  if(!body) return res.status(400).json({error:'Corpo de pesquisa não informado.'});
  const url=`${String(endpoint).replace(/\/$/,'')}/${encodeURIComponent(alias)}/_search`;
  let r=await fetch(url,{method:'POST',headers:datajudHeaders(req),body:JSON.stringify(body)});
  if(r.status===401){
   const k=await getDataJudPublicKey();
   if(k?.apiKey){r=await fetch(url,{method:'POST',headers:{'Content-Type':'application/json','Accept':'application/json',Authorization:`APIKey ${k.apiKey}`},body:JSON.stringify(body)});}
  }
  const text=await r.text();
  let data;try{data=JSON.parse(text)}catch{data={raw:text}}
  res.status(r.status).json(data);
 }catch(e){res.status(502).json({error:`Falha no proxy DataJud: ${e.message}`})}
});



// CNJ / PJe MNI Client — camada oficial de interoperabilidade.
// O endpoint efetivo de manifestação deve ser informado por MNI_MANIFESTACAO_URL,
// pois a documentação do MNI Client expõe a rota como /api/*/manifestacao e
// o sistema destino é parametrizado pelo próprio serviço.
const MNI_DEFAULT_BASE='https://mni-client.prd.cnj.cloud';
function mniConfig(){
 const base=String(process.env.MNI_CLIENT_URL||MNI_DEFAULT_BASE).replace(/\/$/,'');
 return {
  base,
  manifestacaoUrl:String(process.env.MNI_MANIFESTACAO_URL||'').trim(),
  accessToken:String(process.env.MNI_ACCESS_TOKEN||'').trim(),
  version:String(process.env.MNI_VERSION||'3.0.0').trim(),
  configured:!!(process.env.MNI_MANIFESTACAO_URL&&process.env.MNI_ACCESS_TOKEN)
 };
}
app.get('/api/mni/status',(req,res)=>{
 const c=mniConfig();
 res.json({ok:true,service:'MNI Client',base:c.base,manifestacaoUrlConfigured:!!c.manifestacaoUrl,tokenConfigured:!!c.accessToken,configured:c.configured,version:c.version,supportedVersions:['2.2.2','2.2.3','3.0.0'],capabilities:['ENTREGA_MANIFESTACAO_PROCESSUAL','PETICIONAMENTO','ENTREGA_AVULSA']});
});
app.get('/api/mni/config',(req,res)=>{
 const c=mniConfig();
 res.json({ok:true,base:c.base,version:c.version,manifestacaoUrlConfigured:!!c.manifestacaoUrl,tokenConfigured:!!c.accessToken,configured:c.configured});
});
app.post('/api/mni/manifestacao',async(req,res)=>{
 try{
  const c=mniConfig();
  const suppliedToken=String(req.headers.authorization||'').replace(/^Bearer\s+/i,'').trim();
  const token=suppliedToken||c.accessToken;
  const url=String(req.body?.url||c.manifestacaoUrl||'').trim();
  const payload=req.body?.manifestacao??req.body?.payload??req.body?.body;
  if(!url) return res.status(503).json({ok:false,error:'MNI não configurado: informe MNI_MANIFESTACAO_URL no .env.'});
  if(!token) return res.status(401).json({ok:false,error:'MNI não autenticado: informe MNI_ACCESS_TOKEN no .env ou envie Authorization: Bearer <token>.'});
  if(!payload) return res.status(400).json({ok:false,error:'Manifestação MNI não informada.'});
  const r=await fetch(url,{method:'POST',headers:{'Content-Type':'application/json','Accept':'application/json',Authorization:`Bearer ${token}`},body:JSON.stringify(payload)});
  const text=await r.text(); let data; try{data=JSON.parse(text)}catch{data={raw:text}};
  res.status(r.status).json({ok:r.ok,status:r.status,data});
 }catch(e){res.status(502).json({ok:false,error:`Falha ao comunicar com o MNI Client: ${e.message}`})}
});

app.get('/api/djen/search',async(req,res)=>{
 try{
  const endpoint=process.env.DJEN_API_URL||'https://comunicaapi.pje.jus.br/api/v1/comunicacao';
  const url=new URL(endpoint);
  for(const [k,v] of Object.entries(req.query||{})) if(v!==undefined&&v!=='') url.searchParams.set(k,v);
  const r=await fetch(url,{headers:{Accept:'application/json'}});
  const text=await r.text(); let data;try{data=JSON.parse(text)}catch{data={raw:text}}
  res.status(r.status).json(data);
 }catch(e){res.status(502).json({error:`Falha no proxy DJEN: ${e.message}`})}
});


// Google Workspace — integração opcional do Gerador Documental Profissional (Bloco 5)
const googleSessions=new Map();
const googleStates=new Map();
const GOOGLE_SCOPES=[
 'https://www.googleapis.com/auth/drive.file',
 'https://www.googleapis.com/auth/documents'
];
function googleConfig(){return {clientId:process.env.GOOGLE_CLIENT_ID||'',clientSecret:process.env.GOOGLE_CLIENT_SECRET||'',redirectUri:process.env.GOOGLE_REDIRECT_URI||`http://127.0.0.1:${port}/api/google/oauth/callback`}}
function googleRedirect(req){return googleConfig().redirectUri}
app.get('/api/google/status',(req,res)=>{const session=googleSessions.get(String(req.headers['x-google-session']||'default'));res.json({configured:!!(googleConfig().clientId&&googleConfig().clientSecret),connected:!!session?.access_token,account:session?.email||null})});
app.get('/api/google/auth-url',(req,res)=>{
 const c=googleConfig(); if(!c.clientId||!c.clientSecret)return res.status(503).json({error:'Google OAuth não configurado. Defina GOOGLE_CLIENT_ID, GOOGLE_CLIENT_SECRET e GOOGLE_REDIRECT_URI no .env.'});
 const state=crypto.randomUUID(); googleStates.set(state,{createdAt:Date.now(),session:String(req.query.session||'default')});
 const u=new URL('https://accounts.google.com/o/oauth2/v2/auth');
 u.searchParams.set('client_id',c.clientId);u.searchParams.set('redirect_uri',c.redirectUri);u.searchParams.set('response_type','code');u.searchParams.set('access_type','offline');u.searchParams.set('prompt','consent');u.searchParams.set('scope',GOOGLE_SCOPES.join(' '));u.searchParams.set('state',state);
 res.json({url:u.toString()});
});
app.get('/api/google/oauth/callback',async(req,res)=>{
 try{
  const st=googleStates.get(String(req.query.state||'')); if(!st)return res.status(400).send('Estado OAuth inválido ou expirado.'); googleStates.delete(String(req.query.state));
  const c=googleConfig(); const body=new URLSearchParams({code:String(req.query.code||''),client_id:c.clientId,client_secret:c.clientSecret,redirect_uri:c.redirectUri,grant_type:'authorization_code'});
  const r=await fetch('https://oauth2.googleapis.com/token',{method:'POST',headers:{'Content-Type':'application/x-www-form-urlencoded'},body}); const tok=await r.json(); if(!r.ok)throw new Error(tok.error_description||tok.error||'Falha no token Google');
  let email=null; try{const ur=await fetch('https://openidconnect.googleapis.com/v1/userinfo',{headers:{Authorization:`Bearer ${tok.access_token}`}});const ui=await ur.json();email=ui.email||null}catch{}
  googleSessions.set(st.session,{...tok,email,createdAt:Date.now()});
  res.send(`<script>window.opener&&window.opener.postMessage({type:'GOOGLE_CONNECTED',email:${JSON.stringify(email)}},'*');window.close();</script><p>Google conectado. Você pode fechar esta janela.</p>`);
 }catch(e){res.status(500).send(`Falha na conexão Google: ${String(e.message).replace(/[<>]/g,'')}`)}
});
async function googleDriveEnsureFolder(token,name,parentId=null){
 const q=[`name='${String(name).replace(/'/g,"\\'")}'`,`mimeType='application/vnd.google-apps.folder'`,`trashed=false`,parentId?`'${parentId}' in parents`:null].filter(Boolean).join(' and ');
 const sr=await fetch(`https://www.googleapis.com/drive/v3/files?q=${encodeURIComponent(q)}&fields=files(id,name)`,{headers:{Authorization:`Bearer ${token}`}});const sd=await sr.json();if(sr.ok&&sd.files?.[0])return sd.files[0].id;
 const cr=await fetch('https://www.googleapis.com/drive/v3/files?fields=id,name',{method:'POST',headers:{Authorization:`Bearer ${token}`,'Content-Type':'application/json'},body:JSON.stringify({name,mimeType:'application/vnd.google-apps.folder',...(parentId?{parents:[parentId]}:{})})});const cd=await cr.json();if(!cr.ok)throw new Error(cd.error?.message||'Falha ao criar pasta no Google Drive.');return cd.id;
}
app.get('/api/google/drive/status',async(req,res)=>{try{const token=await googleAccess(String(req.headers['x-google-session']||'default'));const root=await googleDriveEnsureFolder(token,'SISTEMA JURÍDICO');res.json({ok:true,rootFolderId:root,rootUrl:`https://drive.google.com/drive/folders/${root}`})}catch(e){res.status(400).json({error:e.message})}});
async function googleAccess(session='default'){
 const s=googleSessions.get(String(session)); if(!s?.access_token)throw new Error('Google não conectado.');
 if(s.expires_at&&Date.now()>s.expires_at-60000&&s.refresh_token){const c=googleConfig();const body=new URLSearchParams({client_id:c.clientId,client_secret:c.clientSecret,refresh_token:s.refresh_token,grant_type:'refresh_token'});const r=await fetch('https://oauth2.googleapis.com/token',{method:'POST',headers:{'Content-Type':'application/x-www-form-urlencoded'},body});const t=await r.json();if(r.ok){s.access_token=t.access_token;s.expires_in=t.expires_in;s.expires_at=Date.now()+Number(t.expires_in||3600)*1000;}}
 return s.access_token;
}
app.post('/api/google/docs/create',async(req,res)=>{
 try{const {session='default',title='Documento jurídico',html='',header='',footer=''}=req.body||{};const token=await googleAccess(session);const plain=textOfHtmlForGoogle(html);const cr=await fetch('https://docs.googleapis.com/v1/documents',{method:'POST',headers:{Authorization:`Bearer ${token}`,'Content-Type':'application/json'},body:JSON.stringify({title})});const doc=await cr.json();if(!cr.ok)throw new Error(doc.error?.message||'Não foi possível criar o Google Docs.');
  const requests=[]; if(plain){requests.push({insertText:{location:{index:1},text:plain}})}
  if(requests.length){const br=await fetch(`https://docs.googleapis.com/v1/documents/${doc.documentId}:batchUpdate`,{method:'POST',headers:{Authorization:`Bearer ${token}`,'Content-Type':'application/json'},body:JSON.stringify({requests})});const bd=await br.json();if(!br.ok)throw new Error(bd.error?.message||'Falha ao preencher o Google Docs.');}
  const rootFolderId=await googleDriveEnsureFolder(token,'SISTEMA JURÍDICO'); const mr=await fetch(`https://www.googleapis.com/drive/v3/files/${doc.documentId}?addParents=${encodeURIComponent(rootFolderId)}&fields=id,parents`,{method:'PATCH',headers:{Authorization:`Bearer ${token}`}}); if(!mr.ok){const md=await mr.json().catch(()=>({})); throw new Error(md.error?.message||'Documento criado, mas não foi possível vinculá-lo à pasta do Drive.');} res.json({ok:true,documentId:doc.documentId,driveFolderId:rootFolderId,url:`https://docs.google.com/document/d/${doc.documentId}/edit`,driveUrl:`https://drive.google.com/drive/folders/${rootFolderId}`});
 }catch(e){res.status(400).json({error:e.message})}
});
function textOfHtmlForGoogle(html=''){return String(html).replace(/<br\s*\/?>/gi,'\n').replace(/<\/p>|<\/div>|<\/h[1-6]>/gi,'\n').replace(/<li>/gi,'• ').replace(/<[^>]+>/g,'').replace(/&nbsp;/g,' ').replace(/&amp;/g,'&').replace(/&lt;/g,'<').replace(/&gt;/g,'>').trim()+"\n"}
app.get('/api/google/docs/:id',(req,res)=>res.status(501).json({error:'Leitura de conteúdo Google Docs será habilitada no próximo ciclo; o vínculo e a abertura já estão disponíveis.'}));
const port=Number(process.env.API_PORT||17891);
app.listen(port,'127.0.0.1',async()=>{await initPjeMonitor();console.log(`API local do Sistema Jurídico em http://127.0.0.1:${port}`)});
