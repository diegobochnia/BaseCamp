# BaseCamp — Scripts SQL

Scripts relacionados à criação, carga, consulta e validação do banco de dados relacional `basecamp_v2`.

## Arquivos

| Arquivo | Finalidade |
| --- | --- |
| [Script consolidado](../../../database/basecamp_v2.sql) | Criação do banco, estrutura, dados fictícios, relatórios e consultas de validação em um único arquivo. |
| [01_estrutura.sql](01_estrutura.sql) | Criação do banco, tabelas, chaves, índices e restrições. |
| [02_dados.sql](02_dados.sql) | Inserção dos dados fictícios para demonstração. |
| [03_relatorios.sql](03_relatorios.sql) | Consultas de relatório com `INNER JOIN`. |
| [04_validacao.sql](04_validacao.sql) | Consultas para conferir tabelas, relacionamentos e dados. |
| [05_seguranca_transacoes_concorrencia.sql](05_seguranca_transacoes_concorrencia.sql) | Atividades práticas de consulta, permissões, transações e concorrência no banco. |
| [VALIDACAO.txt](VALIDACAO.txt) | Registro dos testes de rejeição realizados na estrutura do banco. |

## Importação pelo XAMPP e phpMyAdmin

1. Inicie Apache e MySQL pelo painel do XAMPP.
2. Abra o phpMyAdmin.
3. Escolha uma forma de instalação:
   - Importe o [script consolidado](../../../database/basecamp_v2.sql); ou
   - Importe `01_estrutura.sql` e depois `02_dados.sql`.
4. Para consultar relatórios, execute `03_relatorios.sql`.
5. Para conferir estrutura e dados, execute `04_validacao.sql`.

O script consolidado e os scripts de estrutura e carga são opções alternativas. Não execute as duas opções no mesmo banco. A instalação deve ser feita em um banco novo; os scripts não apagam nem migram automaticamente dados de outra versão.

## Estrutura do banco

- **Contas e perfis:** `usuario`, `login`, `perfil`, `usuario_perfil`.
- **Organização:** `grupo`, `ramo`, `secao`, `integrante`.
- **Atividades e conquistas:** `atividade`, `participacao`, `conquista`, `integrante_conquista`.
- **Comunicação:** `aviso`, `evento`, `pergunta_frequente`.
- **Financeiro:** `movimentacao_financeira`.

O banco possui 16 tabelas, com chaves primárias e estrangeiras, restrições de unicidade e verificações de domínio.

## Relatórios

Os arquivos SQL incluem consultas sobre:

1. Usuários e perfis atribuídos.
2. Participantes, atividades, inscrições e presença.
3. Conquistas concedidas, integrantes e responsáveis.

Os resultados iniciais correspondem à carga fictícia e podem mudar conforme os registros do banco são alterados.

## Atividades práticas

Além da modelagem e implementação do banco, foram realizadas consultas para explorar sua estrutura e seus registros.

As atividades também envolveram permissões SQL com `CREATE USER`, `GRANT` e `REVOKE`; operações relacionadas com `START TRANSACTION`, `COMMIT` e `ROLLBACK`; e concorrência entre conexões usando `SELECT ... FOR UPDATE`.

O arquivo [`05_seguranca_transacoes_concorrencia.sql`](05_seguranca_transacoes_concorrencia.sql) reúne esse material. Ele é uma demonstração prática separada dos scripts de instalação e inclui operações que podem criar usuários ou alterar dados do banco.

## Compatibilidade

A documentação considera MariaDB 10.4 ou superior e MySQL 8.0.16 ou superior para aplicação das restrições `CHECK` utilizadas. Os arquivos SQL devem ser importados com codificação UTF-8.

## Validação

A estrutura, a carga e os relatórios foram conferidos em MariaDB 10.11.14 e no phpMyAdmin do XAMPP. A validação documentada inclui conferência das 16 tabelas, 95 registros fictícios, restrições, relatórios e totais financeiros.

Os testes de rejeição registrados em `VALIDACAO.txt` foram realizados no ambiente MariaDB de preparação. As conferências locais verificam a estrutura e os dados existentes; não comprovam, por si só, a implementação de autenticação ou autorização na aplicação web.

Mais informações e evidências estão no [README de Arquitetura de Banco de Dados](../README.md) e na pasta [evidências](../evidências/).
