# BaseCamp — Desenvolvimento Web

Registro das duas etapas de Desenvolvimento Web do projeto BaseCamp, desenvolvido pela equipe **Escoteiros do BOB** no curso de Engenharia de Software da PUCPR.

## Escopo acadêmico

A entrega da equipe compreende cinco CRUDs: Avisos, Atividades, Conquistas, Integrantes e Seções. O projeto passou por duas etapas de implementação: primeiro, CRUDs independentes com LocalStorage; depois, integração dos mesmos módulos com endpoints PHP e banco MySQL/MariaDB.

As páginas completas previstas nos requisitos, autenticação, autorização por perfil e recursos de segurança não fazem parte do que está implementado neste repositório. A tela de login é um protótipo e não comprova autenticação funcional.

## Etapa 1 — CRUDs com LocalStorage

O registro de código indicado para a primeira entrega é o [commit `0c63d97`](https://github.com/diegobochnia/BaseCamp/tree/0c63d978128d7e1c3f8e37a46319e0b08475bd09) (`0c63d978128d7e1c3f8e37a46319e0b08475bd09`), com a mensagem “Atualização do README BaseCamp”. Confirme que esse commit corresponde à versão entregue antes de usá-lo como evidência oficial.

Nesta etapa, cada módulo mantinha sua lista de objetos no LocalStorage do navegador. Os dados não eram compartilhados entre navegadores ou perfis de navegador, e essa versão não utilizava o banco MySQL.

## Etapa 2 — CRUDs com PHP e MySQL

A versão atual do repositório usa JavaScript com `fetch` para chamar endpoints PHP. Os endpoints utilizam MySQLi para consultar e alterar as tabelas do banco e retornam respostas JSON. O script SQL e as instruções de execução estão documentados em [Arquitetura de Banco de Dados](../arquitetura-de-banco-de-dados/README.md).

| CRUD | Página | Operações disponíveis no código | Tabela principal |
| --- | --- | --- | --- |
| Avisos | `src/pages/avisos.html` | Cadastrar, listar, alterar e excluir | `aviso` |
| Atividades | `src/pages/atividades.html` | Cadastrar, listar, alterar e excluir | `atividade` |
| Conquistas | `src/pages/conquistas.html` | Cadastrar, listar, alterar e excluir | `conquista` |
| Integrantes | `src/pages/integrantes.html` | Cadastrar, listar, alterar e excluir | `integrante` e `usuario` |
| Seções | `src/pages/secoes.html` | Cadastrar, listar, alterar e excluir | `secao` |

O código PHP usa instruções preparadas nas operações que recebem valores. A existência de validações de entrada e de consultas preparadas não equivale a um sistema de autenticação ou autorização; esses controles não estão implementados nesta entrega.

## Integrantes e responsabilidades

| Integrante | Módulo |
| --- | --- |
| Diego Rhian Bochnia | Avisos |
| Pedro Chaves Steck | Atividades |
| Vinicius Dias Marcondes da Cruz | Conquistas |
| Guilherme Moczedlo Kadubitzki | Integrantes |
| Luigi Ulbrich Pietrobon | Seções |

## Tecnologias

- HTML, CSS e JavaScript.
- Tailwind CSS via CDN.
- PHP com MySQLi.
- MySQL ou MariaDB.
- `fetch` e JSON para comunicação entre interface e endpoints.
- XAMPP para execução local.

Na primeira etapa, os dados eram armazenados pelo LocalStorage. Na etapa integrada, os registros são lidos e persistidos no banco. O uso do Tailwind via CDN depende de acesso à internet.

## Executar a etapa integrada

1. Copie a pasta do projeto para `C:\xampp\htdocs\base-camp`.
2. Inicie Apache e MySQL no XAMPP.
3. Importe [`database/basecamp_v2.sql`](../../database/basecamp_v2.sql) pelo phpMyAdmin ou siga as opções descritas no [README dos scripts SQL](../arquitetura-de-banco-de-dados/sql/README.md). Importe em banco novo e não repita a carga em um banco já preenchido.
4. Confira as credenciais em `src/assets/php/conexao.php` e ajuste-as ao ambiente local.
5. Acesse `http://localhost/base-camp/src/`.

## Organização do código atual

```text
src/
├── index.html
├── pages/
│   ├── atividades.html
│   ├── avisos.html
│   ├── conquistas.html
│   ├── integrantes.html
│   ├── login.html
│   └── secoes.html
└── assets/
    ├── js/
    └── php/
        ├── atividades/
        ├── avisos/
        ├── conquistas/
        ├── integrantes/
        └── secoes/
```

## Relação com as outrasdisciplinas

- [Engenharia de Requisitos](../engenharia-de-requisitos/README.md) registra as quatro sprints e os comportamentos especificados.
- [Arquitetura de Banco de Dados](../arquitetura-de-banco-de-dados/README.md) contém os modelos e os scripts do banco.
