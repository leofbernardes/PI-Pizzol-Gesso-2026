# Pizzol Gesso - Modelagem de Dados e Business Intelligence
Aluno: Leonardo Ferreira Bernardes de Souza
RA:26000904


Projeto Integrado do curso de **Análise e Desenvolvimento de Sistemas da UNIFEOB**, desenvolvido por **Leonardo Ferreira Bernardes de Souza**, em novembro de 2026.

O projeto aplica modelagem relacional e Business Intelligence ao processo de orçamentos da **Pizzol Decoração em Gesso**. A solução organiza clientes, serviços, propostas, itens e pagamentos em PostgreSQL 18 e apresenta indicadores gerenciais no Power BI Desktop.

**A base demonstrativa utiliza dados fictícios. Os valores apresentados não representam resultados financeiros reais da empresa.**

## Entregáveis

| Pasta | Conteúdo |
| --- | --- |
| [relatorio/](relatorio/) | Relatório técnico em PDF, em versão preparada para publicação pública. |
| [diagramas/](diagramas/) | Modelos conceitual, lógico e físico extraídos das figuras do relatório técnico atualizado. |
| [sql/](sql/) | Criação e revisão das cinco tabelas, relacionamentos, VIEW de consolidação e consultas de conferência. |
| [powerbi/](powerbi/) | Dashboard gerencial em formato `.pbix`. |

## Objetivo

Estruturar os dados do processo de orçamentação e demonstrar sua transformação em informações para acompanhar valores orçados, recebimentos, saldos e situação das propostas.

## Tecnologias

- **PostgreSQL 18:** banco de dados relacional `pizzol_gesso`.
- **pgAdmin 4:** administração do banco e execução dos scripts SQL.
- **SQL:** tabelas, chaves, restrições de integridade, agregações e VIEW.
- **Microsoft Power BI Desktop:** importação dos dados, medidas DAX e visualizações interativas.
- **GitHub:** organização e disponibilização dos artefatos acadêmicos.

A interface web desenvolvida anteriormente utiliza HTML, CSS e JavaScript. Sua integração ao PostgreSQL por uma API permanece como evolução futura e não é requisito deste módulo. Este repositório reúne os entregáveis de Modelagem de Dados e BI.

## Modelo de dados

| Tabela | Chave primária | Relações e finalidade | Registros na demonstração |
| --- | --- | --- | ---: |
| `clientes` | `id_cliente` | Cadastro dos clientes e identificação das propostas. | 7 |
| `servicos` | `id_servico` | Catálogo de serviços, unidade, tipo e preço-base. | 4 |
| `orcamentos` | `id_orcamento` | Proposta, cliente, datas, status, descontos, adicionais e total. FK: `id_cliente`. | 13 |
| `itens_orcamento` | `id_item` | Serviços e quantidades da proposta, com preço histórico. FKs: `id_orcamento` e `id_servico`. | 22 |
| `pagamentos` | `id_pagamento` | Recebimentos parciais ou integrais e forma de pagamento. FK: `id_orcamento`. | 14 |

Um cliente pode ter vários orçamentos. Cada orçamento pode conter vários itens e receber vários pagamentos. Um serviço pode estar presente em vários itens. A tabela `itens_orcamento` resolve a relação entre orçamentos e serviços.

O modelo utiliza identificadores inteiros, UUIDs adicionais, chaves estrangeiras, restrições `CHECK`, índices e valores monetários `NUMERIC`. O subtotal dos itens é calculado a partir da quantidade multiplicada pelo valor unitário. Dados históricos são preservados para manter o contexto original das propostas.

### Diagramas

**Conceitual**

![Modelo conceitual](diagramas/01_modelo_conceitual.jpg)

**Lógico**

![Modelo lógico](diagramas/02_modelo_logico.jpg)

**Físico**

![Modelo físico](diagramas/03_modelo_fisico.jpg)

## Dashboard gerencial

Abra [Dashboard_Pizzol_Gesso.pbix](powerbi/Dashboard_Pizzol_Gesso.pbix) no Power BI Desktop. O relatório possui o título **Pizzol Gesso — Dashboard Gerencial**.

| Indicador | Cálculo | Valor conferido, sem filtro |
| --- | --- | ---: |
| Total dos orçamentos | Soma de `valor_total`. | R$ 22.677,00 |
| Valores recebidos | Soma de `total_pago`. | R$ 10.590,00 |
| Saldo pendente | Soma de `saldo_pendente`. | R$ 12.087,00 |

O gráfico de barras apresenta a quantidade de orçamentos por status: **Finalizado: 5; Em andamento: 3; Pendente: 3; Recusado: 2**. A contagem é realizada por `COUNTROWS`, sem somar os identificadores.

A segmentação por status filtra os três cartões e o gráfico. No teste com **Finalizado**, os cartões apresentaram R$ 6.990,00 orçados, R$ 6.990,00 recebidos e R$ 0,00 de saldo, para 5 propostas. O arquivo é disponibilizado com o filtro limpo.

Conferência geral: **R$ 10.590,00 + R$ 12.087,00 = R$ 22.677,00**.

O total inclui propostas de todos os status, inclusive recusadas. Portanto, o saldo exibido é a diferença aritmética entre valores orçados e recebidos e não deve ser tratado automaticamente como faturamento ou contas a receber efetivas.

### Fonte dos dados

O Power BI utiliza o conector PostgreSQL em **modo de importação**, a partir de `public.vw_resumo_orcamentos`, com os campos:

`id_orcamento`, `orcamento`, `cliente`, `status`, `valor_total`, `total_pago` e `saldo_pendente`.

A VIEW agrega os pagamentos por orçamento antes de relacioná-los às propostas, evitando duplicação de valores em junções com múltiplos itens ou pagamentos.

O `.pbix` contém a importação usada na demonstração. Para atualizar os dados em outro computador, é necessário configurar uma instância PostgreSQL compatível e informar as credenciais localmente em **Transformar dados > Configurações da fonte de dados**. As credenciais não são fornecidas neste repositório.

## Organização e uso dos scripts SQL

Os scripts `01` e `02` foram organizados a partir do pacote SQL revisado do projeto. O script `00` documenta a tabela inicial de clientes conforme o modelo físico; o script `03` descreve a VIEW usada no painel e o `04` reúne consultas de conferência. Este conjunto não é um backup completo nem um dump exportado do servidor.

Para estudar a estrutura em uma instalação separada:

1. Crie um banco vazio chamado `pizzol_gesso` no PostgreSQL 18.
2. No Query Tool desse banco, execute `00_criar_clientes.sql`.
3. Execute `01_ajustar_clientes.sql` e `02_criar_outras_tabelas.sql`, nessa ordem.
4. Execute `03_view_resumo_orcamentos.sql`.
5. Use `04_consultas_conferencia.sql` para consultar contagens e indicadores.

Não foram incluídos dumps de cadastros nem scripts de carga com informações de pessoas. A execução apenas da estrutura gera tabelas vazias; os totais documentados correspondem à base demonstrativa já importada no arquivo Power BI. A publicação destes arquivos não executa comandos no banco original.

## Documentação e privacidade

O [relatório técnico público](relatorio/Relatorio_Tecnico_PI_Pizzol_Gesso.pdf) descreve a metodologia, os modelos, as regras de negócio, a implementação e os resultados. Sua capa foi adaptada para omitir identificação fiscal pessoal; as demais páginas técnicas foram preservadas.

Termos de consentimento assinados, comprovantes cadastrais, documentos pessoais, credenciais e arquivos de configuração privados não integram o repositório. Os documentos exigidos pela atividade extensionista devem ser enviados separadamente no ambiente acadêmico indicado pela instituição.

## Limitações

- A demonstração não comprova implantação operacional nem resultados econômicos reais da empresa.
- A interface web anterior ainda não se comunica com o banco PostgreSQL.
- Regras como impedir pagamentos superiores ao saldo e exigir ao menos um item por orçamento podem requerer validações adicionais na futura aplicação.
- O projeto prioriza o escopo básico de modelagem e BI do módulo.
