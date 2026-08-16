# Sistema Jurídico V8.27.27 — Correção da Central de Publicações

## Correções
- Abas da Central CNJ/Publicações explicitamente interativas e com camada de clique protegida.
- Importar processos abre o módulo central `import-processos`, sem segundo importador.
- Processos monitorados exibem processos judiciais cadastrados e acesso à ficha.
- Prazos e publicações agora exibem prazos reais da coleção `tasks` (`taskKind=PRAZO`) e publicações.
- MNI carrega automaticamente o status ao abrir a aba e mantém verificação oficial separada do motor PJe.
- Motor PJe não foi alterado.

## MNI
A documentação oficial do PJe informa que o MNI Client disponibiliza API REST para o MNI e suporta 2.2.2, 2.2.3 e 3.0.0; a Entrega de Manifestação Processual depende de configuração/autorização do serviço.
