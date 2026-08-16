# Sistema Jurídico V8.27.25 — Correção da Central de Publicações

## Correções
- Reativada a navegação das abas da Central CNJ/Publicações.
- "Importar processos" deixou de manter um segundo importador DataJud e passa a abrir o Buscador de Processos central.
- "Processos monitorados" passa a listar processos judiciais cadastrados, indicar monitoramento e permitir abrir a ficha.
- "Prazos e publicações" permanece como central de publicações e prazos.
- Preservado o motor PJe e o fluxo centralizado de busca/importação.

## Arquitetura
Buscador de Processos = pesquisa e importação.
Central de Publicações = DJEN, publicações, monitoramento e prazos.
Ficha do Processo = gestão do processo já cadastrado.
