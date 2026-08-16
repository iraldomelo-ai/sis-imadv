# Sistema Jurídico V8.27.29 — Hotfix definitivo da Central de Publicações

## Correção
- Reestruturada a renderização das abas da Central CNJ.
- As seis abas passam a usar uma única seleção explícita e mutuamente exclusiva.
- O conteúdo é remontado com `key={tab}` a cada troca de aba, evitando reaproveitamento indevido do DOM/árvore React.
- `Tabs` normaliza o valor recebido para string.
- Mantidos os motores DJEN, DataJud, importação centralizada, monitoramento, prazos/publicações e MNI.
- Motor PJe não foi alterado.

## Abas
1. DJEN — Diário Nacional
2. DataJud — Processos
3. Importar processos
4. Processos monitorados
5. Prazos e publicações
6. MNI — Interoperabilidade

## Objetivo
Eliminar o estado em que a aba fica visualmente ativa, mas o conteúdo anterior permanece vazio/ausente.
