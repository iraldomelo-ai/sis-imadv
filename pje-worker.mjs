import fs from 'node:fs';
import path from 'node:path';
import crypto from 'node:crypto';
import os from 'node:os';
import {promises as fsp} from 'node:fs';
import {execFile as execFileCb} from 'node:child_process';
import {promisify} from 'node:util';
import {resolveCNJ} from './cnj-national.mjs';
const execFile=promisify(execFileCb);

let playwright;
try { playwright = await import('playwright'); } catch { playwright = null; }

const jobs = new Map();
let activeJob = null;

const TJCE = {
  pje1g: 'https://pje-consulta.tjce.jus.br/pje1grau/ConsultaPublica/listView.seam',
  scpu: 'https://consultaprocesso.tjce.jus.br/scpu-web/pages/administracao/consultaProcessual.jsf'
};

function id(){return crypto.randomUUID?.() || `pje_${Date.now()}_${Math.random().toString(36).slice(2)}`}
function digits(v){return String(v||'').replace(/\D/g,'')}
function formatCNJ(v){const d=digits(v);return d.length===20?`${d.slice(0,7)}-${d.slice(7,9)}.${d.slice(9,13)}.${d.slice(13,14)}.${d.slice(14,16)}.${d.slice(16,20)}`:String(v||'')}
function cleanText(v){return String(v||'').replace(/\s+/g,' ').trim()}
function visibleTextFromRows(rows){return (rows||[]).map(r=>cleanText(r)).filter(Boolean)}
function makeJob(cnj,matterId,opts={}){
  const route=resolveCNJ(cnj);
  return {id:id(),cnj:formatCNJ(cnj),digits:digits(cnj),matterId:matterId||'',tribunal:route.tribunal||route.tribunalName||'NACIONAL',tribunalName:route.tribunalName||'',uf:route.uf||'',segment:route.segment,system:'PJe',route, status:'QUEUED',message:'Consulta PJe aguardando execução.',createdAt:new Date().toISOString(),updatedAt:new Date().toISOString(),progress:0,events:[],documents:[],movements:[],process:{},error:'',captcha:false,resumeRequested:false,closeWhenDone:opts.closeWhenDone!==false};
}
function update(job,patch){Object.assign(job,patch,{updatedAt:new Date().toISOString()});return job}
function snapshot(job){const {page,context,browser,...safe}=job;return structuredClone(safe)}
async function isCaptchaVisible(page){
  const frames=await page.locator('iframe').evaluateAll(fr=>fr.some(x=>{const s=(x.getAttribute('src')||'').toLowerCase();return s.includes('captcha')||s.includes('recaptcha')||s.includes('hcaptcha')})).catch(()=>false);
  if(frames)return true;
  return page.getByText(/Digite os caracteres da imagem|captcha|recaptcha/i).first().isVisible().catch(()=>false);
}
async function waitForResume(job){
  if(job.resumeRequested){job.resumeRequested=false;return true}
  return new Promise(resolve=>{job._resume=resolve})
}
function resumeJob(job){job.resumeRequested=true;if(job._resume){const r=job._resume;job._resume=null;r(true)}}
function cancelJob(job){job.cancelled=true;if(job._resume){const r=job._resume;job._resume=null;r(false)}}
function chromePath(){
  const candidates=[
    '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome',
    '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome Canary',
    process.env.PLAYWRIGHT_BROWSER_PATH
  ].filter(Boolean);
  return candidates.find(p=>{try{return fs.existsSync(p)}catch{return false}})||null;
}
async function launch(headless=true){
  if(!playwright)throw new Error('Playwright não está instalado. Execute npm install novamente na versão atual.');
  const {chromium}=playwright;
  const args=['--disable-blink-features=AutomationControlled'];
  // Preferimos o Chromium gerenciado pelo Playwright. Se ele não estiver instalado
  // (situação exibida como "chromium_headless_shell ... Executable doesn't exist"),
  // usamos o Google Chrome já instalado no macOS. Isso mantém o robô headless sem
  // exigir um download manual do navegador.
  try{
    const bundled=chromium.executablePath();
    if(bundled && fs.existsSync(bundled))return chromium.launch({headless,executablePath:bundled,args});
  }catch{}
  const systemChrome=chromePath();
  if(systemChrome)return chromium.launch({headless,executablePath:systemChrome,args});
  throw new Error("Nenhum navegador Chromium compatível foi encontrado. Execute 'npx playwright install chromium' ou instale o Google Chrome.");
}

async function switchToCaptchaWindow(browser,context,page){
  // O robô trabalha em modo headless por padrão. Somente quando o PJe exige
  // intervenção humana (CAPTCHA) abrimos uma janela visível.
  const url=page.url();
  const storage=await context.storageState().catch(()=>null);
  await browser.close().catch(()=>{});
  const visibleBrowser=await launch(false);
  const visibleContext=await visibleBrowser.newContext({
    locale:'pt-BR',
    viewport:{width:1440,height:900},
    ...(storage?{storageState:storage}:{})
  });
  const visiblePage=await visibleContext.newPage();
  await visiblePage.goto(url,{waitUntil:'domcontentloaded',timeout:45000}).catch(()=>{});
  await visiblePage.waitForTimeout(800);
  return {browser:visibleBrowser,context:visibleContext,page:visiblePage};
}
async function findProcessInput(page){
  const inputs=page.locator('input:visible');
  const count=await inputs.count();
  const candidates=[];
  for(let i=0;i<count;i++){
    const el=inputs.nth(i);
    const meta=await el.evaluate(e=>({id:e.id,name:e.name,placeholder:e.placeholder,aria:e.getAttribute('aria-label'),type:e.type,parent:(e.parentElement?.innerText||'').slice(0,250),grand:(e.parentElement?.parentElement?.innerText||'').slice(0,350)})).catch(()=>null);
    if(meta)candidates.push({i,meta});
  }
  const score=x=>{
    const s=JSON.stringify(x.meta).toLowerCase();let n=0;
    // O TJCE pode apresentar simultaneamente campos como "Numeração Única" e "Processo".
    // Nunca utilizar Numeração Única como campo de pesquisa do processo.
    if(/numera[cç][aã]o\s*[úu]nica/.test(s))return -10000;
    if(/\bprocesso\b/.test(s))n+=100;
    if(/n[uú]mero\s*(do\s*)?processo/.test(s))n+=80;
    if(/numeroProcesso|numProcesso|nrProcesso/.test(s))n+=70;
    if(/\bcnj\b/.test(s))n+=60;
    if(/processo/.test(s))n+=30;
    if(/numero/.test(s))n+=10;
    if(x.meta.type==='text')n+=2;
    return n;
  };
  candidates.sort((a,b)=>score(b)-score(a));
  if(!candidates[0] || score(candidates[0])<0)throw new Error('Campo PROCESSO do PJe/TJCE não localizado. O robô recusou campos como Numeração Única para evitar pesquisa incorreta.');
  if(!candidates[0])throw new Error('Campo de número do processo não localizado no PJe.');
  return inputs.nth(candidates[0].i);
}
async function clickSearch(page){
  const buttons=page.getByRole('button',{name:/pesquisar|consultar|buscar/i});
  if(await buttons.count())return buttons.first().click();
  const inputs=page.locator('input[type="submit"],input[type="button"]');
  const count=await inputs.count();
  for(let i=0;i<count;i++){const v=(await inputs.nth(i).getAttribute('value').catch(()=>''))||'';if(/pesquisar|consultar|buscar/i.test(v))return inputs.nth(i).click()}
  throw new Error('Botão de pesquisa do PJe não localizado.');
}
async function extractSearchResult(page,cnj){
  const formatted=formatCNJ(cnj), body=await page.locator('body').innerText();
  const links=await page.locator('a').evaluateAll(as=>as.map((a,i)=>{
    a.setAttribute('data-pje-result-index',String(i));
    return {text:String(a.innerText||a.textContent||'').replace(/\s+/g,' ').trim(),href:a.href||a.getAttribute('href')||'',selector:`a[data-pje-result-index=\"${i}\"]`};
  }).filter(x=>x.href||x.text));
  const exact=links.find(x=>digits(x.text)===digits(cnj))||links.find(x=>x.text.includes(formatted))||links.find(x=>/DetalheProcessoConsultaPublica/i.test(x.href));
  return {body,links,detailUrl:exact?.href||null,resultSelector:exact?.selector||null,resultText:exact?.text||''};
}
function parseDateLine(s){
  const m=String(s).match(/(\d{2}\/\d{2}\/\d{4})(?:\s+(\d{2}:\d{2}(?::\d{2})?))?/);
  if(!m)return null;
  const [d,mo,y]=m[1].split('/');
  const time=m[2]||'00:00';
  const safeTime=/^\d{2}:\d{2}:\d{2}$/.test(time)?time:`${time}:00`;
  return `${y}-${mo}-${d}T${safeTime}`;
}
function extractDistributionDate(body){
  const text=String(body||'').replace(/\u00a0/g,' ').replace(/\s+/g,' ').trim();
  const m=text.match(/Data\s+da\s+Distribui[cç][aã]o\s*[:\-]?\s*(\d{2}\/\d{2}\/\d{4})/i);
  if(!m)return null;
  const [d,mo,y]=m[1].split('/');
  return `${y}-${mo}-${d}`;
}
function normalizeLoose(v){return String(v||'').normalize('NFD').replace(/[\u0300-\u036f]/g,'').toLowerCase().replace(/\s+/g,' ').trim()}
function labelValue(body,labels=[]){
  const lines=String(body||'').replace(/\r/g,'').split('\n').map(x=>cleanText(x)).filter(Boolean);
  const wanted=labels.map(normalizeLoose);
  for(let i=0;i<lines.length;i++){
    const n=normalizeLoose(lines[i]);
    for(const label of wanted){
      if(n===label){return lines[i+1]||'';}
      if(n.startsWith(label+':')||n.startsWith(label+' -')||n.startsWith(label+' —')){
        const raw=lines[i].slice(label.length).replace(/^\s*[:\-—]\s*/,'').trim();
        return raw||lines[i+1]||'';
      }
    }
  }
  const flat=String(body||'').replace(/\u00a0/g,' ').replace(/\s+/g,' ');
  for(const label of labels){
    const re=new RegExp(String(label).replace(/[.*+?^${}()|[\]\\]/g,'\\$&')+'\\s*[:\\-]?\\s*([^|\\n]{2,240})','i');
    const m=flat.match(re);if(m)return cleanText(m[1]);
  }
  return '';
}
function parseMoney(v){
  const raw=cleanText(v);if(!raw)return '';
  const m=raw.match(/R\$\s*([0-9.]+(?:,[0-9]{2})?)/i);return m?m[1]:raw;
}
function likelyPartyName(line){
  const s=cleanText(line);if(!s||s.length<3||s.length>220)return false;
  const n=normalizeLoose(s);
  if(/^(advogado|advogada|procurador|procuradora|representante|cpf|cnpj|oab|documento|tipo|qualificacao|qualificação|parte|polo|usuario|usuário|movimentacoes|movimentações|documentos juntados ao processo|movimentacoes do processo|documentos do processo|assunto|classe judicial|jurisdicao|jurisdição|orgao julgador|órgão julgador|data da distribuicao|data da distribuição|valor da causa|segredo de justica|segredo de justiça|prioridade|competencia|competência|magistrado|juiz|juiza|julgador|resultado|situacao|situação)$/.test(n))return false;
  if(/\d{2}\/\d{2}\/\d{4}/.test(s))return false;
  if(/^\d+$/.test(s.replace(/[.\-\/]/g,'')))return false;
  return /[A-Za-zÀ-ÿ]{3,}/.test(s);
}
function extractParties(body){
  const lines=String(body||'').replace(/\r/g,'').split('\n').map(x=>cleanText(x)).filter(Boolean);
  const sections=[];
  for(let i=0;i<lines.length;i++){
    const n=normalizeLoose(lines[i]);
    if(/^polo ativo\b/.test(n)||/^polo passivo\b/.test(n)||/^polo\s+(ativo|passivo)\s*[:\-]/.test(n)){
      const pole=/polo passivo/.test(n)?'PASSIVE':'ACTIVE';
      const start=i+1;let end=lines.length;
      for(let j=start;j<lines.length;j++){
        const x=normalizeLoose(lines[j]);
        if(j>start&&(/^polo ativo\b/.test(x)||/^polo passivo\b/.test(x)||/^movimentacoes?\b/.test(x)||/^documentos? juntados/.test(x)||/^audiencias?\b/.test(x)||/^documentos?\b/.test(x))) {end=j;break;}
      }
      sections.push({pole,start,end});i=end-1;
    }
  }
  const out=[];
  const seen=new Set();
  for(const sec of sections){
    let pendingDoc='';
    for(let i=sec.start;i<sec.end;i++){
      let line=lines[i];
      const docMatch=line.match(/\b(?:CPF|CNPJ)\s*[:\-]?\s*([0-9./-]{8,20})/i);
      if(docMatch)pendingDoc=docMatch[1];
      if(/\b(?:CPF|CNPJ)\b/i.test(line))line=line.replace(/\b(?:CPF|CNPJ)\s*[:\-]?\s*[0-9./-]{8,20}/ig,'').trim();
      const colon=line.match(/^(?:nome|parte|pessoa|razao social|razão social)\s*[:\-]\s*(.+)$/i);if(colon)line=colon[1].trim();
      if(!likelyPartyName(line))continue;
      if(/^(autor|réu|reu|exequente|executado|requerente|requerido|interessado|terceiro|assistente|advogado|procurador)\b/i.test(line))continue;
      const key=`${sec.pole}|${normalizeLoose(line)}|${pendingDoc.replace(/\D/g,'')}`;
      if(seen.has(key))continue;seen.add(key);
      out.push({name:line,document:pendingDoc||'',pole:sec.pole,source:'PJe/TJCE'});
      pendingDoc='';
    }
  }
  return out.slice(0,100);
}
function extractProcessMetadata(body,cnj,pageUrl,parties){
  const className=labelValue(body,['Classe Judicial','Classe Processual','Classe']);
  const subject=labelValue(body,['Assunto Principal','Assunto']);
  const jurisdiction=labelValue(body,['Jurisdição','Jurisdicao','Comarca']);
  const courtUnit=labelValue(body,['Órgão Julgador','Orgao Julgador','Unidade Judicial','Unidade Judiciária','Unidade Judiciaria']);
  const judge=labelValue(body,['Magistrado','Juiz','Juíza','Juiza','Relator']);
  const chamber=labelValue(body,['Câmara','Camara','Turma']);
  const relator=labelValue(body,['Relator','Desembargador Relator']);
  const causeValue=parseMoney(labelValue(body,['Valor da Causa','Valor da causa']));
  const status=labelValue(body,['Situação','Situacao','Status do Processo','Status']);
  const priority=labelValue(body,['Prioridade']);
  const secrecy=labelValue(body,['Segredo de Justiça','Segredo de justica','Sigilo']);
  const competence=labelValue(body,['Competência','Competencia']);
  const address=labelValue(body,['Endereço da Unidade','Endereco da Unidade','Endereço','Endereco']);
  const distributionDate=extractDistributionDate(body)||'';
  return {number:formatCNJ(cnj),distributionDate,className,subject,jurisdiction,courtUnit,judge,chamber,relator,causeValue,status,priority,secrecy,competence,address,processLink:pageUrl||'',parties:parties||[],system:'PJe',rawText:String(body||'').slice(0,120000)};
}

function parseRows(rows){
  const out=[];
  for(const row of rows){
    const date=parseDateLine(row.text||row);
    if(!date)continue;
    const text=cleanText(row.text||row).replace(/^\d{2}\/\d{2}\/\d{4}(?:\s+\d{2}:\d{2}(?::\d{2})?)?\s*/,'');
    if(!text)continue;
    out.push({dateTime:date,title:text.slice(0,180),description:text,raw:row.text||row,documentLink:row.documentLink||null});
  }
  return out.slice(0,300);
}
function guessMime(name='',contentType=''){
  const ct=String(contentType||'').split(';')[0].trim().toLowerCase();
  if(ct && ct!=='application/octet-stream')return ct;
  const ext=String(name||'').toLowerCase().split('?')[0].split('.').pop()||'';
  return ({pdf:'application/pdf',docx:'application/vnd.openxmlformats-officedocument.wordprocessingml.document',doc:'application/msword',txt:'text/plain',html:'text/html',htm:'text/html',rtf:'application/rtf'}[ext]||'application/octet-stream');
}
function isDocumentLike(mime='',url='',name=''){
  const m=String(mime||'').toLowerCase(),u=String(url||'').toLowerCase(),n=String(name||'').toLowerCase();
  return m.includes('pdf')||m.includes('word')||m.includes('rtf')||m.startsWith('text/')||/\.(pdf|docx?|rtf|txt)(?:$|[?#])/i.test(u)||/\.(pdf|docx?|rtf|txt)(?:$|[?#])/i.test(n)||/documento|processodocumento|download|bin/.test(u+' '+n);
}
function validDocumentBytes(buf,mime=''){
  if(!buf||!buf.length)return false;
  const m=String(mime||'').toLowerCase();
  if(m.includes('pdf'))return Buffer.from(buf).subarray(0,5).toString()==='%PDF-';
  if(m.includes('word')||m.includes('officedocument'))return Buffer.from(buf).subarray(0,2).toString()==='PK';
  if(m.startsWith('text/')||m.includes('rtf'))return true;
  return true;
}
function dataUrlFromBuffer(buf,mime){return `data:${mime||'application/octet-stream'};base64,${Buffer.from(buf).toString('base64')}`;}
async function extractPdfTextServer(buffer){
  let tmp='';
  try{
    tmp=path.join(os.tmpdir(),`pje_${crypto.randomUUID()}.pdf`);
    await fsp.writeFile(tmp,buffer);
    const {stdout}=await execFile('pdftotext',[tmp,'-'],{maxBuffer:25*1024*1024,timeout:30000});
    return String(stdout||'').replace(/\r/g,'').replace(/[ \t]+\n/g,'\n').replace(/\n{3,}/g,'\n\n').trim();
  }catch{return ''}
  finally{if(tmp)await fsp.rm(tmp,{force:true}).catch(()=>{});}
}

async function extractOfficeTextServer(buffer,mime='',name=''){
  const m=String(mime||'').toLowerCase();
  if(!(m.includes('wordprocessingml')||m.includes('msword')||/\.docx?$/i.test(name)))return '';
  try{
    const mammoth=await import('mammoth');
    const result=await mammoth.extractRawText({buffer:Buffer.from(buffer)});
    return String(result?.value||'').replace(/\r/g,'').replace(/[ \t]+\n/g,'\n').replace(/\n{3,}/g,'\n\n').trim();
  }catch{return ''}
}
function documentFileName(name,mime=''){
  const raw=cleanText(name)||'Documento PJe';
  if(/\.[a-z0-9]{2,5}$/i.test(raw))return raw;
  const m=String(mime||'').toLowerCase();
  const ext=m.includes('pdf')?'pdf':m.includes('wordprocessingml')?'docx':m.includes('msword')?'doc':'pdf';
  return `${raw}.${ext}`;
}
function contentDispositionFileName(value=''){
  const s=String(value||'');
  const m=s.match(/filename\*?=(?:UTF-8''|\")?([^;\"]+)/i);
  return m?decodeURIComponent(m[1].trim().replace(/^\"|\"$/g,'')):'';
}
async function artifactFromResponse(response,label,href){
  if(!response||!response.ok())return null;
  const headers=response.headers();
  const ct=headers['content-type']||'';
  const cd=headers['content-disposition']||'';
  const name=contentDispositionFileName(cd)||label||'Documento PJe';
  const url=response.url()||href||'';
  const buf=await response.body().catch(()=>null);
  if(!buf?.length)return null;
  const looksPdf=Buffer.from(buf).subarray(0,5).toString()==='%PDF-' || /\.pdf(?:$|[?#])/i.test(url) || /pdf/i.test(ct);
  if(!looksPdf)return null;
  const mime='application/pdf';
  const finalName=/\.pdf$/i.test(name)?name:(/\.pdf(?:$|[?#])/i.test(url)?`${name}.pdf`:name.includes('.')?name:`${name}.pdf`);
  // Nunca tratar a página HTML do visualizador como se fosse o arquivo.
  if(Buffer.from(buf).subarray(0,5).toString()!=='%PDF-')return null;
  return {body:buf,mime,name:finalName,url};
}
async function artifactFromBrowserSource(page,src,label){
  if(!src)return null;
  try{
    const payload=await page.evaluate(async ({src,label})=>{
      try{
        const r=await fetch(src,{credentials:'include'});
        if(!r.ok)return null;
        const ct=r.headers.get('content-type')||'application/pdf';
        const cd=r.headers.get('content-disposition')||'';
        const b=await r.arrayBuffer();
        const bytes=new Uint8Array(b);
        let binary='';
        const chunk=0x8000;
        for(let i=0;i<bytes.length;i+=chunk)binary+=String.fromCharCode(...bytes.subarray(i,i+chunk));
        return {base64:btoa(binary),mime:ct,contentDisposition:cd,url:r.url||src,label};
      }catch{return null}
    },{src,label});
    if(!payload?.base64)return null;
    const buf=Buffer.from(payload.base64,'base64');
    const mime=guessMime(payload.label,payload.mime);
    if(!validDocumentBytes(buf,mime) && buf.subarray(0,5).toString()!=='%PDF-')return null;
    const name=contentDispositionFileName(payload.contentDisposition)||payload.label||'Documento PJe';
    return {body:buf,mime,name,url:payload.url||src};
  }catch{return null}
}

async function scanViewerForPdf(context,page,label){
  const candidates=await page.locator('iframe,embed,object,source,a').evaluateAll(els=>els.map((e,i)=>({
    tag:e.tagName.toLowerCase(),src:e.getAttribute('src')||e.getAttribute('data')||e.getAttribute('href')||'',type:e.getAttribute('type')||'',title:e.getAttribute('title')||'',text:String(e.innerText||e.textContent||'').replace(/\s+/g,' ').trim()
  })).filter(x=>x.src));
  for(const c of candidates){
    if(!/pdf|document|download|bin|blob:/i.test(`${c.src} ${c.type} ${c.title} ${c.text}`))continue;
    let url=c.src;
    try{url=new URL(url,page.url()).href}catch{}
    if(/^blob:/i.test(url)){
      const a=await artifactFromBrowserSource(page,url,label);
      if(a)return a;
      continue;
    }
    if(!/^https?:/i.test(url))continue;
    try{
      const r=await context.request.get(url,{timeout:45000,maxRedirects:10});
      const a=await artifactFromResponse(r,label,url);
      if(a)return a;
      const browserArtifact=await artifactFromBrowserSource(page,url,label);
      if(browserArtifact)return browserArtifact;
    }catch{
      const browserArtifact=await artifactFromBrowserSource(page,url,label);
      if(browserArtifact)return browserArtifact;
    }
  }
  return null;
}
async function fetchDocumentArtifact(context,page,link){
  if(!link)return null;
  const href=String(link.href||'');
  const label=cleanText(link.text||'Documento PJe')||'Documento PJe';
  const buildArtifact=(body,mime,url,forcedName=label)=>{
    const buf=Buffer.from(body||[]);if(!buf.length)return null;
    const realMime=guessMime(forcedName,mime);
    if(!validDocumentBytes(buf,realMime))return null;
    const fileName=documentFileName(forcedName,realMime);
    return {name:fileName,fileName,mimeType:realMime,size:buf.length,data:dataUrlFromBuffer(buf,realMime),text:'',sourceUrl:url||href};
  };
  if(/^https?:/i.test(href)){
    try{
      const response=await context.request.get(href,{timeout:45000,maxRedirects:10});
      const a=await artifactFromResponse(response,label,href);
      if(a){
        const artifact=buildArtifact(a.body,a.mime,a.url,a.name);
        if(artifact){artifact.text=await extractPdfTextServer(a.body);return artifact;}
      }
    }catch{}
  }
  let captured=null;
  const onResponse=async response=>{
    try{
      if(captured)return;
      const a=await artifactFromResponse(response,label,href);
      if(a){const artifact=buildArtifact(a.body,a.mime,a.url,a.name);if(artifact)captured={...artifact,body:a.body};}
    }catch{}
  };
  context.on('response',onResponse);
  const current=page.url();
  let popup=null,download=null;
  try{
    const locator=link.selector?page.locator(link.selector).first():page.locator('a').filter({hasText:label.slice(0,80)}).first();
    if(await locator.count().catch(()=>0)===0)return null;
    const popupPromise=page.waitForEvent('popup',{timeout:5000}).catch(()=>null);
    const downloadPromise=page.waitForEvent('download',{timeout:5000}).catch(()=>null);
    await locator.click({timeout:15000,force:true});
    [popup,download]=await Promise.all([popupPromise,downloadPromise]);
    if(!captured&&!popup&&!download)await page.waitForTimeout(1200).catch(()=>{});
    if(download){
      try{const pth=await download.path();if(pth){const buf=await fsp.readFile(pth);const mime=guessMime(download.suggestedFilename()||label,'');const artifact=buildArtifact(buf,mime,href||current,download.suggestedFilename()||label);if(artifact)captured={...artifact,body:buf};}}catch{}
    }
    if(popup){
      await popup.waitForLoadState('domcontentloaded',{timeout:30000}).catch(()=>{});
      await popup.waitForTimeout(1200).catch(()=>{});
      if(!captured){
        const a=await scanViewerForPdf(context,popup,label).catch(()=>null);
        if(a){const artifact=buildArtifact(a.body,a.mime,a.url,a.name);if(artifact)captured={...artifact,body:a.body};}
      }
      if(!captured){
        const a=await artifactFromBrowserSource(popup,popup.url(),label).catch(()=>null);
        if(a){const artifact=buildArtifact(a.body,a.mime,a.url,a.name);if(artifact)captured={...artifact,body:a.body};}
      }
      if(!captured){
        try{const r=await context.request.get(popup.url(),{timeout:45000,maxRedirects:10});const a=await artifactFromResponse(r,label,popup.url());if(a){const artifact=buildArtifact(a.body,a.mime,a.url,a.name);if(artifact)captured={...artifact,body:a.body};}}catch{}
      }
    }
    if(!captured){
      const a=await scanViewerForPdf(context,page,label).catch(()=>null);
      if(a){const artifact=buildArtifact(a.body,a.mime,a.url,a.name);if(artifact)captured={...artifact,body:a.body};}
    }
    if(!captured){
      const a=await artifactFromBrowserSource(page,page.url(),label).catch(()=>null);
      if(a){const artifact=buildArtifact(a.body,a.mime,a.url,a.name);if(artifact)captured={...artifact,body:a.body};}
    }
    if(!captured&&page.url()!==current){
      try{const r=await context.request.get(page.url(),{timeout:45000,maxRedirects:10});const a=await artifactFromResponse(r,label,page.url());if(a){const artifact=buildArtifact(a.body,a.mime,a.url,a.name);if(artifact)captured={...artifact,body:a.body};}}catch{}
    }
  }finally{
    if(popup)await popup.close().catch(()=>{});
    if(!captured&&page.url()!==current)await page.goBack({waitUntil:'domcontentloaded',timeout:30000}).catch(()=>{});
    context.off('response',onResponse);
  }
  if(!captured)return null;
  const artifact={...captured};delete artifact.body;
  artifact.text=artifact.mimeType.includes('pdf')?await extractPdfTextServer(captured.body):await extractOfficeTextServer(captured.body,captured.mimeType,captured.fileName);
  return artifact;
}

async function extractDetail(page,cnj,context){
  await page.waitForLoadState('domcontentloaded').catch(()=>{});
  await page.waitForTimeout(800);
  const body=await page.locator('body').innerText();
  const rows=await page.locator('tr').evaluateAll(rs=>rs.map(r=>{
    const links=[...r.querySelectorAll('a')].map((a,i)=>({text:String(a.innerText||a.textContent||'').replace(/\s+/g,' ').trim(),href:a.href||a.getAttribute('href')||'',onclick:a.getAttribute('onclick')||'',selector:null})).filter(x=>x.text||x.href||x.onclick);
    return {text:r.innerText,links};
  })).catch(()=>[]);
  const allAnchors=await page.locator('a').evaluateAll(as=>as.map((a,i)=>{a.setAttribute('data-pje-doc-index',String(i));return {i,text:String(a.innerText||a.textContent||'').replace(/\s+/g,' ').trim(),href:a.href||a.getAttribute('href')||'',onclick:a.getAttribute('onclick')||'',selector:`a[data-pje-doc-index=\"${i}\"]`};}));
  const docPattern=/documento|processodocumento|download|despacho|senten[cç]a|ac[oó]rd[aã]o|decis[aã]o|\bbin\b/i;
  const rowObjects=rows.map(r=>{
    const link=r.links.find(x=>docPattern.test(x.text+' '+x.href+' '+x.onclick));
    if(!link)return {...r,documentLink:null};
    const ai=allAnchors.find(a=>a.text===link.text&&a.href===link.href&&a.onclick===link.onclick);
    return {...r,documentLink:ai?{...ai,selector:ai.selector}:link};
  });
  const movementRows=parseRows(rowObjects);
  const parties=extractParties(body);
  const process=extractProcessMetadata(body,cnj,page.url(),parties);
  const documents=[];
  for(const mv of movementRows){
    if(!mv.documentLink)continue;
    const artifact=await fetchDocumentArtifact(context,page,mv.documentLink).catch(()=>null);
    if(!artifact)continue;
    artifact.movementTitle=mv.title;artifact.movementDateTime=mv.dateTime;artifact.movementRaw=mv.raw;documents.push(artifact);
    mv.document={name:artifact.name,fileName:artifact.fileName,mimeType:artifact.mimeType,size:artifact.size,text:artifact.text,sourceUrl:artifact.sourceUrl};
    if(artifact.text)mv.description=artifact.text;
  }
  // IMPORTANTE: somente documentos efetivamente vinculados a uma linha da tabela de movimentos.
  // Nunca varrer todos os links da página: isso pode transformar a própria página/links auxiliares
  // do PJe em documentos do GED. A relação movimento -> documento é a única fonte documental.
  const movementDocs=new Map(documents.map(d=>[`${d.movementDateTime}|${d.movementTitle}`,d]));
  for(const mv of movementRows){const d=movementDocs.get(`${mv.dateTime}|${mv.title}`);if(d)mv.document=d;}
  return {process,movements:movementRows,documents:documents.slice(0,200),rawText:body.slice(0,100000)};
}
async function run(job){
  if(activeJob){throw new Error('Outro robô PJe já está em execução. A consulta foi colocada em fila.');}
  activeJob=job.id;update(job,{status:'RUNNING',progress:5,message:`Iniciando navegador automatizado para o PJe/${job.tribunal||job.uf||'nacional'}.`});
  let browser=null,page=null;
  try{
    const route=job.route||resolveCNJ(job.cnj);
    if(route.segmentCode!=='8') throw new Error(`O roteador nacional identificou ${route.segment}, mas a automação PJe desta etapa está habilitada para a Justiça Estadual/DFT. Consulte o conector correspondente antes da captura.`);
    if(!route.pjeUrl) throw new Error(`Tribunal identificado: ${route.tribunalName||route.tribunalCode}. Não há endereço PJe público automatizado cadastrado para este tribunal. O sistema identificou corretamente o tribunal, mas não irá pesquisar em um endereço inventado.`);
    browser=await launch(true);job.browser=browser;
    const context=await browser.newContext({locale:'pt-BR',viewport:{width:1440,height:900}});job.context=context;
    page=await context.newPage();job.page=page;
    update(job,{progress:15,message:`Acessando a consulta pública do PJe/${route.tribunal||route.uf}.`});
    await page.goto(route.pjeUrl,{waitUntil:'domcontentloaded',timeout:45000});
    await page.waitForTimeout(700);
    update(job,{progress:25,message:'Preenchendo automaticamente o número CNJ '+job.cnj+'.'});
    const input=await findProcessInput(page);await input.fill(job.cnj);
    await clickSearch(page);
    await page.waitForTimeout(1800);
    if(await isCaptchaVisible(page)){
      ({browser,context,page}=await switchToCaptchaWindow(browser,context,page));
      job.browser=browser;job.context=context;job.page=page;
      update(job,{status:'WAITING_CAPTCHA',captcha:true,progress:45,message:'CAPTCHA detectado. O robô abriu uma janela visível apenas para a validação. Resolva o CAPTCHA e clique em CONTINUAR CONSULTA no Sistema Jurídico.'});
      const resumed=await waitForResume(job);if(!resumed)throw new Error('Consulta cancelada pelo usuário.');
      update(job,{status:'RUNNING',captcha:false,message:'CAPTCHA resolvido. Retomando a consulta.',progress:50});
      await page.waitForTimeout(1000);
    }
    if(/nenhum resultado|não retornará qualquer resultado|acesso negado/i.test(await page.locator('body').innerText())){
      const maybe=await extractSearchResult(page,job.cnj);if(!maybe.detailUrl)throw new Error('O PJe não retornou um processo público para este CNJ. Pode haver segredo de justiça, erro de consulta ou necessidade de nova pesquisa.');
    }
    update(job,{progress:60,message:'Lendo o resultado público do processo.'});
    const result=await extractSearchResult(page,job.cnj);
    if(!result.resultSelector)throw new Error('O resultado público do processo foi localizado, mas o link de abertura do detalhe não foi encontrado.');
    // O resultado do PJe é um link. A consulta deve clicar nesse link, pois a página
    // de detalhe depende da navegação/eventos da própria aplicação do tribunal.
    const resultLocator=page.locator(result.resultSelector).first();
    if(await resultLocator.count().catch(()=>0)===0)throw new Error('Link do processo localizado no PJe, mas não foi possível acioná-lo.');
    const popupPromise=page.waitForEvent('popup',{timeout:15000}).catch(()=>null);
    const beforeUrl=page.url();
    await resultLocator.click({timeout:20000});
    const detailPopup=await popupPromise;
    if(detailPopup){
      await detailPopup.waitForLoadState('domcontentloaded',{timeout:45000}).catch(()=>{});
      page=detailPopup;job.page=page;
    }else{
      await page.waitForLoadState('domcontentloaded',{timeout:45000}).catch(()=>{});
      await page.waitForTimeout(800);
      if(page.url()===beforeUrl && result.detailUrl)await page.goto(result.detailUrl,{waitUntil:'domcontentloaded',timeout:45000});
    }
    if(await isCaptchaVisible(page)){
      if(browser){({browser,context,page}=await switchToCaptchaWindow(browser,context,page));job.browser=browser;job.context=context;job.page=page;}
      update(job,{status:'WAITING_CAPTCHA',captcha:true,progress:65,message:'O PJe solicitou nova validação. Resolva o CAPTCHA na janela visível e clique em CONTINUAR CONSULTA.'});
      const resumed=await waitForResume(job);if(!resumed)throw new Error('Consulta cancelada pelo usuário.');
      update(job,{status:'RUNNING',captcha:false,message:'Validação concluída. Continuando a leitura.',progress:68});
      await page.waitForTimeout(800);
    }
    const data=await extractDetail(page,job.cnj,context);
    job.process=data.process;job.movements=data.movements;job.documents=data.documents;job.rawText=data.rawText;job.events=data.movements.map(x=>({date:x.dateTime,title:x.title}));
    update(job,{status:'DONE',progress:100,message:`Consulta concluída: ${data.movements.length} movimentação(ões) e ${data.documents.length} documento(s) capturado(s).`,finishedAt:new Date().toISOString()});
  }catch(e){update(job,{status:'ERROR',progress:100,error:String(e?.message||e),message:'Falha na automação PJe.'});}
  finally{
    if(browser && job.status!=='WAITING_CAPTCHA')await browser.close().catch(()=>{});
    delete job.browser;delete job.context;delete job.page;activeJob=null;
  }
}

export function startPjeJob({cnj,matterId,closeWhenDone=true}){
  const job=makeJob(cnj,matterId,{closeWhenDone});jobs.set(job.id,job);
  run(job).catch(e=>update(job,{status:'ERROR',error:String(e?.message||e),message:'Falha inesperada no robô PJe.'}));
  return snapshot(job);
}
export function getPjeJob(id){const j=jobs.get(String(id));return j?snapshot(j):null}
export function resumePjeJob(id){const j=jobs.get(String(id));if(!j)return null;resumeJob(j);return snapshot(j)}
export function cancelPjeJob(id){const j=jobs.get(String(id));if(!j)return null;cancelJob(j);if(j.status==='WAITING_CAPTCHA')update(j,{status:'CANCELLED',message:'Consulta cancelada.'});return snapshot(j)}
export function listPjeJobs(){return [...jobs.values()].map(snapshot).sort((a,b)=>String(b.createdAt).localeCompare(String(a.createdAt))).slice(0,50)}
