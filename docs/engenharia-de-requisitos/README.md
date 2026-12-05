# BaseCamp — Engenharia de Requisitos

Documentação da disciplina de Engenharia de Requisitos do projeto interdisciplinar BaseCamp, desenvolvido no curso de Engenharia de Software da PUCPR.

## Identificação

| Campo | Informação |
| --- | --- |
| Projeto | BaseCamp |
| Equipe | Escoteiros do BOB |
| Instituição | Pontifícia Universidade Católica do Paraná — PUCPR |
| Curso | Engenharia de Software |
| Disciplina | Engenharia de Requisitos |

## Integrantes

- Diego Rhian Bochnia
- Guilherme Moczedlo Kadubitzki
- Luigi Ulbrich Pietrobon
- Pedro Chaves Steck
- Vinicius Dias Marcondes da Cruz

## Objetivo e escopo

O projeto especifica uma aplicação web para apoiar a organização de um grupo escoteiro, reunindo atividades, participação, conquistas, avisos e movimentações financeiras, com informações públicas e funcionalidades internas previstas por perfil.

Os documentos de requisitos descrevem o comportamento planejado para o sistema completo. No repositório da equipe, a entrega web implementada está limitada a cinco CRUDs; autenticação, autorização por perfil e outras páginas previstas não devem ser consideradas implementadas apenas por constarem nos requisitos.

## Documentação de apoio

| Documento | Conteúdo |
| --- | --- |
| [Requisitos](requisitos.md) | Requisitos funcionais e não funcionais. |
| [Usuários e permissões](usuarios-e-permissoes.md) | Perfis, responsabilidades e matriz de permissões planejadas. |
| [Páginas previstas](paginas-previstas.md) | Páginas e funcionalidades especificadas. |
| [Regras de negócio](regras-de-negocio.md) | Restrições e condições do domínio. |
| [Elicitação](elicitacao.md) | Fontes e técnicas descritas no cenário acadêmico. |

## Entregas por sprint

| Sprint | Conteúdo documentado | Arquivos |
| --- | --- | --- |
| 1 | Objetivo, equipe, requisitos funcionais e não funcionais, fontes e técnicas de elicitação. | [Documento da Sprint 1 (PDF)](entregas/sprint-01/BaseCamp_Sprint_1.pdf) |
| 2 | Revisão dos requisitos e diagrama de casos de uso. | [Documento da Sprint 2 (PDF)](entregas/sprint-02/BaseCamp_Sprint_2.pdf) · [Diagrama (PDF)](entregas/sprint-02/UCdiagrama-BaseCamp.pdf) · [Arquivo Astah](entregas/sprint-02/BaseCamp.asta) |
| 3 | Documento consolidado das etapas anteriores e especificações de casos de uso. | [Documento da Sprint 3 (DOCX)](entregas/sprint-03/BaseCamp_Sprint_3.docx) |
| 4 | Especificações de casos de teste para casos de uso selecionados e requisitos não funcionais. | [Documento da Sprint 4 (PDF)](entregas/sprint-04/BaseCamp_Sprint_4.pdf) |

As quatro sprints foram entregues e apresentadas pela equipe, conforme informado pelo grupo. Os arquivos desta pasta preservam os documentos incluídos no repositório.

### Casos de uso e testes especificados

O material da Sprint 3 especifica, entre outros, os casos de uso de gerenciar inscrições, registrar presença, conceder conquistas, acessar funções protegidas e consultar atividades em diferentes telas. A Sprint 4 detalha passos e resultados esperados para cenários desses casos de uso, incluindo sucesso, negação de acesso, prazo, dados inválidos e falha de gravação. Também especifica verificações de responsividade e segurança.

Esses arquivos registram requisitos e procedimentos de teste. Por si só, eles não comprovam que cada cenário foi executado nem que a aplicação completa atende aos resultados esperados. A entrega web deste repositório não implementa todas as funções descritas nos casos de uso.

## Elicitação

A elicitação está descrita como cenário acadêmico simulado. Os papéis de stakeholder são representados pela equipe; o documento não afirma que foram realizadas entrevistas ou questionários com um grupo escoteiro real.

## Organização dos arquivos

```text
engenharia-de-requisitos/
├── README.md
├── requisitos.md
├── usuarios-e-permissoes.md
├── paginas-previstas.md
├── regras-de-negocio.md
├── elicitacao.md
└── entregas/
    ├── sprint-01/
    │   └── BaseCamp_Sprint_1.pdf
    ├── sprint-02/
    │   ├── BaseCamp_Sprint_2.pdf
    │   ├── UCdiagrama-BaseCamp.pdf
    │   └── BaseCamp.asta
    ├── sprint-03/
    │   └── BaseCamp_Sprint_3.docx
    └── sprint-04/
        └── BaseCamp_Sprint_4.pdf
```
```
