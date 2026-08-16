import crypto from 'node:crypto';

const DOCUMENT_EVENTS = new Set([
  'sentença','sentenca','decisão','decisao','despacho','acórdão','acordao',
  'ato ordinatório','ato ordinatorio','mandado','certidão','certidao',
  'petição','peticao','contestação','contestacao','réplica','replica',
  'contrarrazões','contrarrazoes','laudo','termo','ofício','oficio'
]);
const norm = v => String(v ?? '').normalize('NFD').replace(/[\u0300-\u036f]/g,'').toLowerCase().trim();
const sha = v => crypto.createHash('sha256').update(String(v)).digest('hex');
const first = (...xs) => xs.find(v => v !== undefined && v !== null && String(v).trim() !== '') ?? '';

export function classifyPjeDocument(doc = {}) {
  const title = first(doc.title, doc.nome, doc.name, doc.tipo, doc.documentType, doc.eventTitle);
  const n = norm(title);
  const isDocumentEvent = [...DOCUMENT_EVENTS].some(k => n === k || n.includes(k));
  const hasFile = Boolean(first(doc.url, doc.href, doc.downloadUrl, doc.fileUrl, doc.pdfUrl, doc.path, doc.base64, doc.content));
  return {
    ...doc,
    title: title || 'Documento processual',
    isDocumentEvent,
    hasFile,
    importToGed: Boolean(isDocumentEvent && hasFile),
    chronologyOnly: !hasFile || !isDocumentEvent,
    source: doc.source || 'PJe',
    externalId: first(doc.id, doc.documentId, doc.numeroDocumento, doc.externalId) || sha(JSON.stringify(doc)).slice(0,24)
  };
}

export function buildIngestionPlan(documents = []) {
  const seen = new Set();
  const plan = [];
  for (const raw of documents) {
    const d = classifyPjeDocument(raw);
    if (seen.has(d.externalId)) continue;
    seen.add(d.externalId);
    plan.push(d);
  }
  return {
    total: plan.length,
    ged: plan.filter(x => x.importToGed),
    chronologyOnly: plan.filter(x => x.chronologyOnly),
    skipped: plan.filter(x => !x.importToGed && !x.chronologyOnly)
  };
}
