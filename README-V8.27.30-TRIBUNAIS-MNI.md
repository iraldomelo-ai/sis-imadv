# V8.27.30 — Tribunais + MNI

## Implementado
- Novo módulo lateral **Tribunais**.
- Novo módulo lateral **MNI — Interoperabilidade**.
- Catálogo inicial de tribunais com TJCE como integração prioritária.
- Cadastro editável de tribunal, sistema judicial, endpoint, status, consulta pública e compatibilidade MNI.
- MNI separado da Central de Publicações e Prazos.
- Removida a aba MNI da Central de Publicações e Prazos para evitar duplicidade de navegação.
- MNI usa `/api/mni/status` e `/api/mni/manifestacao` já existentes no servidor.
- Credenciais MNI permanecem no servidor; não são gravadas no frontend.
- O motor PJe não foi alterado.
- A busca/importação continua no módulo Buscador de Processos.
- Preparação para evolução da camada de reconciliação/idempotência sem recriar processos, andamentos ou documentos.

## Regra arquitetural
Tribunal = destino/cadastro.
PJe = captura especializada.
DataJud = descoberta/conferência/metadados públicos.
MNI = interoperabilidade oficial.
Núcleo processual = fonte canônica interna.
