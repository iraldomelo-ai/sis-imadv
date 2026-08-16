# V8.27.31 — Correção: rota ausente /api/pdf/certidao

## Problema identificado
O frontend (`src/LegalCoreV8.jsx`), na tela de Casos e Processos, ao registrar um
andamento do tipo "Certidão", chama `POST /api/pdf/certidao` para gerar o PDF da
certidão no servidor e anexá-la automaticamente ao GED. Essa rota nunca foi
implementada em `api-server.mjs`, embora já fosse exigida pelo próprio
`smoke-test.mjs` do projeto (verificado e confirmado localmente: o smoke test
falhava com "Rota não encontrada: /api/pdf/certidao").

Isso significava que, ao usar essa função específica na ficha do processo, o
usuário receberia um erro de rede ao tentar gerar a certidão.

## Correção aplicada
- Implementada a rota `POST /api/pdf/certidao` em `api-server.mjs`, usando
  `pdf-lib` (já presente nas dependências do projeto) para gerar o PDF no
  servidor a partir de `{title, content, clientExplanation, dateTime,
  matterNumber, clientName}`.
- A resposta retorna `{ok, data, size}`, com `data` no formato `data:` esperado
  por `LegalCoreV8.jsx` para em seguida anexar o arquivo via `/api/ged/files`.
- `smoke-test.mjs` volta a passar integralmente.
- Sintaxe de todos os arquivos `.mjs` do backend verificada com `node --check`.

## Auditoria completa do projeto (mesma sessão)
Depois da correção acima, foi feita uma varredura de todo o projeto em busca de
problemas da mesma família (chamadas de API sem rota correspondente, imports
quebrados, símbolos importados que não existem no arquivo de origem, sintaxe
inválida). Foram encontrados e corrigidos mais dois bugs reais:

1. **Pré-visualização de DOCX sempre falhava.** `extractDocx()`, usada pelo
   visualizador de documentos do GED, checava `window.mammoth` — mas o
   `mammoth` só existia como import de módulo ES (`import mammoth from
   "mammoth"`), nunca era colocado em `window`. Corrigido para usar
   diretamente o `mammoth` importado.
2. **Pré-visualização de PPTX sempre falhava.** `extractPptxText()` checava
   `window.JSZip` — mas `jszip` está no `package.json` como dependência e
   nunca era importado como módulo nem carregado via CDN no `index.html`.
   Adicionado `import JSZip from "jszip"` em `src/main.jsx` e a função passou
   a usar esse import.
3. Corrigida também uma chave duplicada `courtSystem` num objeto literal em
   `src/EnterpriseV8.jsx` (importação automática do DataJud) — inofensiva na
   prática (o segundo valor era idêntico ao primeiro), mas removida por
   limpeza.

Verificações feitas (sem precisar de rede):
- `node --check` em todos os arquivos `.mjs` do backend — OK.
- Todos os `.jsx` do frontend compilados individualmente com `esbuild`
  (sintaxe JSX/JS válida) — OK, sem nenhum erro.
- Conferência cruzada: toda chamada `fetch('/api/...')` ou uso do helper
  `api()` no frontend tem uma rota correspondente registrada em
  `api-server.mjs` — OK, nenhuma rota ausente além da já corrigida.
- Conferência cruzada: todo `import { X } from './Arquivo.jsx'` entre os
  arquivos do frontend tem um `export` correspondente no arquivo de destino —
  OK, nenhum import quebrado.
- Todos os exports usados de `pje-worker.mjs`, `pje-monitor.mjs`,
  `cnj-reconciler.mjs` e `cnj-national.mjs` batem com o que `api-server.mjs`
  importa — OK.

## Observação sobre o ambiente desta correção
Este ambiente de trabalho não tem acesso à internet, então não foi possível
rodar `npm install` / `vite build` / o servidor de desenvolvimento aqui para um
teste end-to-end completo. A correção foi validada por checagem estática
(sintaxe + smoke test), mas o teste funcional real (abrir a tela, gerar a
certidão, confirmar o PDF) precisa ser feito no seu ambiente local, com
`npm install` e `npm run dev` / `npm run api`.
