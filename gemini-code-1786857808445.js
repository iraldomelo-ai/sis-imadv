// Exemplo de integração segura
async function syncProcessWithDataJud(numeroCnj) {
    const response = await fetch(`https://api-publica.cnj.jus.br/datajud/v1/processo/${numeroCnj}`, {
        headers: { 'Authorization': `Bearer ${process.env.SECRET_TOKEN}` }
    });
    
    const data = await response.json();
    // Normalização canônica
    const canonicalProcess = normalize(data);
    
    // Persistência com idempotência
    await db.upsert('processes', canonicalProcess, { onConflict: 'numero_cnj' });
    emit_event('PROCESSO_ATUALIZADO', canonicalProcess.id, canonicalProcess);
}