# BaseCamp — Sistema de Gestão Escoteira

![Status](https://img.shields.io/badge/status-conclu%C3%ADdo%20no%20escopo%20acad%C3%AAmico-green)

Projeto interdisciplinar desenvolvido pela equipe **Escoteiros do BOB** no curso de Engenharia de Software da **PUCPR**. A aplicação apoia o gerenciamento de atividades, avisos, conquistas, integrantes e seções de um grupo escoteiro.

## Status do projeto

As entregas acadêmicas previstas para a equipe foram concluídas e apresentadas nas disciplinas de Engenharia de Requisitos, Arquitetura de Banco de Dados e Desenvolvimento Web. Este repositório registra os artefatos dessas disciplinas e a versão web com cinco CRUDs integrados a PHP e MySQL.

O escopo web implementado neste repositório compreende os CRUDs de Avisos, Atividades, Conquistas, Integrantes e Seções. Login, autenticação, autorização por perfil e as demais páginas previstas nos requisitos não estão implementados nesta entrega. Os requisitos e modelos descrevem o sistema planejado e não devem ser interpretados como funcionalidades já disponíveis.

Uma versão expandida para portfólio, com páginas completas, segurança e perfis de usuário, é um trabalho individual futuro e ficará em repositório separado. Ela não faz parte do escopo concluído por esta equipe.

## Evolução das entregas

1. **Primeira entrega de Desenvolvimento Web:** cinco CRUDs independentes com JavaScript e LocalStorage, executados localmente. O registro dessa etapa está em [Desenvolvimento Web](docs/desenvolvimento-web/README.md), com referência a um commit específico.
2. **Entrega integrada:** os cinco CRUDs passaram a usar endpoints PHP, `fetch` e banco MySQL/MariaDB. A execução local depende de Apache e MySQL/MariaDB no XAMPP.
3. **Engenharia de Requisitos:** quatro sprints entregues e apresentadas. Os documentos e o escopo de cada sprint estão descritos em [Engenharia de Requisitos](docs/engenharia-de-requisitos/README.md).
4. **Arquitetura de Banco de Dados:** modelos conceitual e lógico, scripts SQL para estrutura, dados, relatórios e validações estão em [Arquitetura de Banco de Dados](docs/arquitetura-de-banco-de-dados/README.md).

## Tecnologias

- **Interface:** HTML, CSS e JavaScript; Tailwind CSS é carregado por CDN.
- **Comunicação:** chamadas `fetch` para endpoints PHP que retornam JSON.
- **Servidor:** PHP com MySQLi.
- **Banco:** MySQL ou MariaDB.
- **Ambiente local:** XAMPP, Apache e phpMyAdmin.
- **Documentação e modelagem:** Git, GitHub, draw.io e Astah.

## Executar a versão integrada no XAMPP

1. Copie a pasta do projeto para `C:\xampp\htdocs\base-camp`. A página inicial deve ficar em `C:\xampp\htdocs\base-camp\src\index.html`.
2. Inicie Apache e MySQL no XAMPP.
3. No phpMyAdmin, importe o script completo [`database/basecamp_v2.sql`](database/basecamp_v2.sql). Ele cria o banco `basecamp_v2` e inclui a estrutura, dados de demonstração, relatórios e consultas de validação. Alternativamente, use os scripts separados em [`docs/arquitetura-de-banco-de-dados/sql/`](docs/arquitetura-de-banco-de-dados/sql/), seguindo as instruções do [README de SQL](docs/arquitetura-de-banco-de-dados/sql/README.md).
4. Confira as credenciais em [`src/assets/php/conexao.php`](src/assets/php/conexao.php). O arquivo do projeto usa `localhost`, usuário `root`, senha vazia e banco `basecamp_v2`; ajuste conforme a instalação local.
5. Acesse `http://localhost/base-camp/src/` e abra um dos cinco módulos.

Use uma instalação de banco nova para importar o script: ele não é uma migração do banco de uma entrega anterior. O SQL e os READMEs de Banco de Dados informam as versões de MariaDB/MySQL consideradas. Tailwind via CDN requer acesso à internet.

## Módulos da entrega integrada

| Módulo | Responsável | Tabela principal |
| --- | --- | --- |
| Avisos | Diego Rhian Bochnia | `aviso` |
| Atividades | Pedro Chaves Steck | `atividade` |
| Conquistas | Vinicius Dias Marcondes da Cruz | `conquista` |
| Integrantes | Guilherme Moczedlo Kadubitzki | `integrante` e `usuario` |
| Seções | Luigi Ulbrich Pietrobon | `secao` |

Os endpoints PHP usam instruções preparadas nas operações que recebem valores e retornam JSON. A tela de login é um protótipo: não há autenticação ou controle de acesso implementados nesta entrega.

## Como os dados circulam

O JavaScript envia as requisições com `fetch` aos endpoints PHP. O PHP acessa o banco com MySQLi e usa instruções preparadas nas operações que recebem valores do usuário. Os endpoints retornam JSON com os campos `status`, `mensagem` e `data`, e o JavaScript atualiza a interface com a resposta.

## Estrutura principal do projeto

```text
base-camp/
├── README.md
├── docs/
│   ├── arquitetura-de-banco-de-dados/
│   │   ├── modelos/
│   │   └── sql/
│   │       └── basecamp_v2.sql
│   ├── desenvolvimento-web/
│   └── engenharia-de-requisitos/
└── src/
    ├── index.html
    ├── assets/
    │   ├── css/
    │   ├── img/
    │   ├── js/
    │   │   ├── atividades.js
    │   │   ├── avisos.js
    │   │   ├── cabecalho.js
    │   │   ├── conquistas.js
    │   │   ├── integrantes.js
    │   │   └── secoes.js
    │   └── php/
    │       ├── conexao.php
    │       ├── atividades/
    │       ├── avisos/
    │       ├── conquistas/
    │       ├── integrantes/
    │       └── secoes/
    └── pages/
        ├── atividades.html
        ├── avisos.html
        ├── conquistas.html
        ├── integrantes.html
        ├── login.html
        └── secoes.html
```

## Documentação

- [Engenharia de Requisitos](docs/engenharia-de-requisitos/README.md) — quatro sprints e documentos de requisitos.
- [Arquitetura de Banco de Dados](docs/arquitetura-de-banco-de-dados/README.md) — modelos, SQL, carga e validações documentadas.
- [Scripts SQL](docs/arquitetura-de-banco-de-dados/sql/README.md) — opções de importação e conteúdo dos arquivos.
- [Desenvolvimento Web](docs/desenvolvimento-web/README.md) — registro da primeira etapa LocalStorage e da etapa integrada PHP/MySQL.

## Contribuições da equipe

| Área | Responsável |
| --- | --- |
| Organização e documentação das entregas do projeto | Diego Rhian Bochnia |
