# BaseCamp — Arquitetura de Banco de Dados

Documentação da modelagem e implementação do banco de dados relacional do BaseCamp, projeto interdisciplinar do curso de Engenharia de Software da PUCPR.

## Identificação

| Campo | Informação |
| --- | --- |
| Projeto | BaseCamp |
| Equipe | Escoteiros do BOB |
| Instituição | Pontifícia Universidade Católica do Paraná — PUCPR |
| Curso | Engenharia de Software |
| Disciplina | Arquitetura de Banco de Dados |

### Integrantes

- Diego Rhian Bochnia
- Guilherme Moczedlo Kadubitzki
- Luigi Ulbrich Pietrobon
- Pedro Chaves Steck
- Vinicius Dias Marcondes da Cruz

## Objetivo

Modelar e implementar o armazenamento dos dados de um grupo escoteiro, contemplando usuários e perfis, seções, integrantes, atividades, inscrições, conquistas, comunicação e movimentações financeiras.

O banco apoia as funcionalidades descritas na [documentação de Engenharia de Requisitos](../engenharia-de-requisitos/README.md). As restrições de acesso da aplicação também dependem da validação realizada pelo servidor.

## Modelos

| Modelo | Arquivo editável | PDF |
| --- | --- | --- |
| Conceitual | [Conceitual-BaseCamp.drawio](modelos/Conceitual-BaseCamp.drawio) | [Conceitual-BaseCamp.drawio.pdf](modelos/Conceitual-BaseCamp.drawio.pdf) |
| Lógico | [Logico-BaseCamp.drawio](modelos/Logico-BaseCamp.drawio) | [Lógico-BaseCamp.drawio.pdf](modelos/Lógico-BaseCamp.drawio.pdf) |

O modelo conceitual possui 13 entidades. O modelo lógico possui 16 tabelas, incluindo tabelas associativas para atribuição de perfis, inscrição em atividades e concessão de conquistas.

## Tabelas

| Área | Tabelas |
| --- | --- |
| Contas e acesso | `usuario`, `login`, `perfil`, `usuario_perfil` |
| Organização | `grupo`, `ramo`, `secao`, `integrante` |
| Atividades e conquistas | `atividade`, `participacao`, `conquista`, `integrante_conquista` |
| Comunicação | `aviso`, `evento`, `pergunta_frequente` |
| Financeiro | `movimentacao_financeira` |

As tabelas associativas são:

- `usuario_perfil`: relaciona usuários e perfis.
- `participacao`: relaciona integrantes e atividades, registrando inscrição, cancelamento e presença.
- `integrante_conquista`: relaciona integrantes e conquistas, registrando data e responsável pela concessão.

## Scripts SQL

| Arquivo | Finalidade |
| --- | --- |
| [Script consolidado](../../database/basecamp_v2.sql) | Criação do banco, estrutura, dados fictícios, relatórios e consultas de validação. |
| [01_estrutura.sql](sql/01_estrutura.sql) | Criação do banco, tabelas, chaves, índices e restrições. |
| [02_dados.sql](sql/02_dados.sql) | Inserção de dados fictícios para demonstração. |
| [03_relatorios.sql](sql/03_relatorios.sql) | Consultas de relatório com `INNER JOIN`. |
| [04_validacao.sql](sql/04_validacao.sql) | Consultas para conferir tabelas, vínculos e dados. |
| [VALIDACAO.txt](sql/VALIDACAO.txt) | Registro dos testes de rejeição. |
| [README dos scripts SQL](sql/README.md) | Instruções de importação e descrição dos arquivos. |

Para instalar o banco, escolha o script consolidado ou siga as instruções para importar os scripts separados. Não execute as duas opções no mesmo banco.

## Relatórios

| Relatório | Informações apresentadas | Resultado inicial |
| --- | --- | --- |
| Usuários e seus perfis | Nome, e-mail, perfil e data de atribuição. Um usuário com mais de um perfil aparece em mais de uma linha. | 11 linhas |
| Participantes das atividades | Grupo, seção da atividade, atividade, integrante, situação da inscrição e presença. | 8 linhas |
| Conquistas obtidas | Integrante, conquista, critérios, data, responsável e observação da concessão. | 6 linhas |

Os relatórios utilizam `INNER JOIN` e apresentam somente registros que possuem os vínculos necessários. As quantidades correspondem à carga fictícia inicial e mudam conforme os dados são alterados.

A seção apresentada no relatório de participantes é a seção da atividade. Isso preserva a interpretação do histórico quando um integrante é transferido.

## Integridade dos dados

O SQL define chaves primárias, 24 chaves estrangeiras, restrições de unicidade e verificações de domínio. Entre as regras aplicadas estão:

- Impedir e-mails e identificadores de login repetidos.
- Impedir duas inscrições para o mesmo integrante na mesma atividade.
- Impedir duas concessões da mesma conquista ao mesmo integrante.
- Impedir referências a registros inexistentes e exclusões que quebrem vínculos históricos.
- Exigir valores financeiros positivos e tipos de movimentação válidos.
- Verificar a ordem das datas de atividades e eventos.
- Verificar a coerência entre cancelamento e data de cancelamento.
- Verificar a coerência entre visibilidade e seção destinatária de avisos e eventos.

O saldo é calculado a partir das entradas e saídas; não é armazenado em uma tabela própria de caixa.

## Atividades práticas de Banco de Dados

Além da modelagem conceitual e lógica e da implementação do banco, foram realizadas consultas para explorar as tabelas e os registros do BaseCamp.

O trabalho também incluiu o controle de permissões com `CREATE USER`, `GRANT` e `REVOKE`; o uso de transações com `START TRANSACTION`, `COMMIT` e `ROLLBACK`; e uma demonstração de concorrência com duas conexões e bloqueio de registros usando `SELECT ... FOR UPDATE`.

Essas atividades abordaram o controle de acesso aos dados, a confirmação ou o cancelamento de alterações relacionadas e a coordenação de operações simultâneas no banco.

## Dados fictícios

A carga contém 95 registros com nomes e contatos de demonstração. Há um grupo, três perfis e quatro ramos. Os endereços de e-mail de demonstração utilizam o domínio `.example`.

Os totais financeiros iniciais são entradas de **950,00**, saídas de **250,00** e saldo de **700,00**.

Campos opcionais podem apresentar `NULL`, como telefone, foto, observação e chefe de uma seção sem coordenador. Isso não representa erro de importação.

## Perfis e regras da aplicação

O modelo contempla os perfis de escoteiro, chefe e administrador, e permite que uma pessoa tenha mais de um perfil.

O chefe gerencia as seções sob sua responsabilidade. O administrador possui acesso geral ao grupo, incluindo contas, integrantes, seções, perguntas frequentes e financeiro.

As chaves estrangeiras confirmam a existência dos registros, mas não verificam sozinhas as permissões do usuário. A aplicação precisa validar sessão, usuário ativo, perfis, seções autorizadas, prazos de inscrição, registro de presença e operações em atividades canceladas.

O banco não instala contas de servidor para representar os perfis da aplicação. A tela de login e a autenticação também não estão implementadas nesta entrega web.

## Execução no XAMPP

### Requisitos

- XAMPP com Apache e MySQL iniciados.
- Acesso ao phpMyAdmin.
- MariaDB 10.4 ou superior ou MySQL 8.0.16 ou superior para aplicação das restrições utilizadas.
- Arquivos SQL em UTF-8.

### Importação dos scripts separados

1. Abra o phpMyAdmin e selecione a aba **Importar**.
2. Importe `01_estrutura.sql`, usando o formato SQL e a codificação UTF-8.
3. O script cria e seleciona o banco `basecamp_v2`.
4. Importe `02_dados.sql` para carregar os dados fictícios.
5. Execute `03_relatorios.sql` para consultar os relatórios.
6. Execute `04_validacao.sql` para conferir a estrutura e os dados.

Como alternativa, importe apenas o [script consolidado](../../database/basecamp_v2.sql). Não execute o script consolidado e os scripts de criação e carga novamente no mesmo banco.

Os scripts de criação e carga devem ser importados em um banco novo. Eles não apagam nem migram os dados de outra versão. Se `basecamp_v2` já contiver tabelas ou dados, utilize um banco separado para a instalação.

## Validação

A estrutura, a carga e os relatórios foram executados em MariaDB 10.11.14 no ambiente de preparação. Foram conferidas as contagens das 16 tabelas, os resultados dos relatórios e o saldo financeiro.

Também foram executados 12 testes de rejeição com os códigos de erro esperados, cobrindo duplicações, referências inexistentes, exclusões com histórico, valores e datas inválidos e outras restrições.

Em 20/10/2026, a equipe confirmou a importação e as consultas de conferência no phpMyAdmin do XAMPP:

| Verificação local | Resultado |
| --- | --- |
| Tabelas | 16 |
| Registros na carga | 95 |
| Chaves primárias | 16 |
| Chaves estrangeiras | 24 |
| Restrições UNIQUE | 8 |
| Restrições CHECK cadastradas | 20 |
| Relatório de usuários e perfis | 11 linhas |
| Relatório de participantes | 8 linhas |
| Relatório de conquistas | 6 linhas |
| Entradas financeiras | 950,00 |
| Saídas financeiras | 250,00 |
| Saldo financeiro | 700,00 |
| Verificações de inconsistência | 7 verificações sem problemas |

Os 12 testes de rejeição foram executados no ambiente MariaDB de preparação e não foram repetidos no XAMPP durante essa conferência. As consultas locais verificam a estrutura e os dados existentes, mas não comprovam por si só a implementação de todas as permissões da aplicação.

### Evidências

| Arquivo | Conteúdo |
| --- | --- |
| [1.png](evidências/1.png) | Relatório de usuários e perfis. |
| [2.png](evidências/2.png) | Relatório de participantes. |
| [3.png](evidências/3.png) | Relatório de conquistas. |
| [tabelas.png](evidências/tabelas.png) | Estrutura com 16 tabelas e 95 registros. |
| [restricoes.png](evidências/restricoes.png) | Contagem de tabelas, PK, FK, UNIQUE e CHECK. |
| [contagem-registros.png](evidências/contagem-registros.png) | Quantidade de registros por tabela. |
| [resumo-financeiro.png](evidências/resumo-financeiro.png) | Entradas, saídas e saldo. |
| [validacao-inconsistencias.png](evidências/validacao-inconsistencias.png) | Sete verificações sem inconsistências. |

## Evolução da modelagem

A entrega anterior utilizava 14 tabelas. A versão revisada passou a contemplar `evento` e `pergunta_frequente` e atualizou campos e relacionamentos para acompanhar os requisitos do projeto.

A versão revisada é instalada separadamente no banco `basecamp_v2`; não há migração automática entre as versões.

## Apresentação

A apresentação de Banco de Dados foi entregue ao professor. A documentação, os modelos, os scripts SQL e as evidências relacionados ao trabalho estão organizados neste repositório.
