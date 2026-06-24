# 📝 Resumo do Projeto: Sistema de Gestão de Assentamento Agrícola

## 🏛️ 1. Contexto do Negócio e Justificativa
* **O Cenário:** O sistema foi projetado para gerenciar a organização interna, o mapeamento de terras e o ciclo de produção de um **Assentamento de Agricultura Familiar** voltado ao cooperativismo.
* **O Objetivo:** Centralizar as informações geográficas, familiares e produtivas para que a cooperativa do assentamento possa monitorar quem está plantando, onde, e por quanto tempo.
* **Impacto Prático:** Evitar o desperdício de terras ociosas, padronizar o cadastro das pessoas assentadas e manter um histórico confiável de tudo o que já foi colhido para auditorias futuras.
---
## 📐 2. Arquitetura e Modelagem Relacional (Tabelas)
O banco de dados foi estruturado em uma hierarquia lógica para garantir a consistência e a integridade dos dados:
* **Núcleo Geográfico:** * `ASSENTAMENTO`: O território macro.
  * `AGROVILA`: As divisões ou comunidades menores dentro do assentamento.
* **Núcleo Social:**
  * `FAMILIA`: O grupo de moradores que gerencia os lotes em uma agrovila.
  * `PESSOA`: Os indivíduos vinculados às famílias (com controle de quem é produtor ativo).
* **Núcleo de Produção:**
  * `PRODUTO`: O catálogo de culturas permitidas (Alface Crespa, Cenoura, Milho Verde, etc.).
  * `LOTE`: As parcelas de terra onde o plantio acontece de fato, controlando dimensões e o status do ciclo.
* **Núcleo de Relacionamento e Histórico:**
  * `TABELA_RELACIONAL`: Mapeamento físico atual (Muitos para Muitos) entre produtos e lotes.
  * `PRODUCAO_LOTE`: A tabela de histórico/log que guarda o passado do que já foi produzido.
---
## ⚙️ 3. Camada de Regras de Negócio (Procedures)
Representam as ações e comandos operacionais que os usuários executam no dia a dia para movimentar o sistema:
* `criar_produto`
* `excluir_produto`
* `comecar_lote`
* `finalizar_lote`
* `add_pessoa`
---
## 📊 4. Camada de Indicadores e Relatórios (Functions)
Representam a inteligência de busca do banco de dados, transformando linhas de tabelas em números consolidados e métricas para a gestão da cooperativa:
* `qtd_pessoas_familia`
* `qtd_lotes_ativos_familia`
* `qtd_pessoas_agrovila`
* `dias_duracao_lote`
---
## ⚡ 5. Camada de Integridade e Automação (Triggers)
Representam a segurança de segundo plano, agindo de forma oculta antes ou depois das alterações de dados para garantir a padronização e auditoria do banco:
* `formata_cpf`
* `nome_maiusculo`
* `registra_historico_lote`
* `status_produtor`
---
## 🧪 6. Metodologia de Validação (Casos de Teste)
* **Simulação Real:** O projeto conta com um roteiro completo de testes sequenciais utilizando a tabela de apoio do sistema (`DUAL`) e blocos anônimos em PL/SQL.
* **Garantia de Transações:** Uso estratégico de comandos de transação (`COMMIT` para consolidar operações bem-sucedidas e `ROLLBACK` para desfazer ações em cenários de erro), garantindo que o banco de dados nunca armazene dados parciais ou corrompidos.
