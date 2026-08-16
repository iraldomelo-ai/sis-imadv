# V8.27.26 — MNI Client CNJ

## Implementação
- Camada backend `/api/mni/status` e `/api/mni/config`.
- Proxy seguro `/api/mni/manifestacao` para Entrega de Manifestação Processual.
- Configuração por `.env`: `MNI_CLIENT_URL`, `MNI_MANIFESTACAO_URL`, `MNI_ACCESS_TOKEN`, `MNI_VERSION`.
- Nova aba `MNI — Interoperabilidade` na Central CNJ/Publicações.
- O motor PJe existente não foi alterado.

## Segurança
O token MNI não é armazenado no banco da aplicação nem exposto na interface. Deve permanecer no `.env`/ambiente do servidor. O endpoint de manifestação só é usado quando configurado.

## Fonte oficial
Documentação PJe: https://docs.pje.jus.br/servicos-auxiliares/servico-mni-client/

## Observação
A documentação oficial informa suporte atual às versões 2.2.2, 2.2.3 e 3.0.0 e que o serviço usa SSO/Keycloak para validar `access_token`. O MNI Client é voltado à operação Entrega de Manifestação Processual, incluindo peticionamento e entrega avulsa.
