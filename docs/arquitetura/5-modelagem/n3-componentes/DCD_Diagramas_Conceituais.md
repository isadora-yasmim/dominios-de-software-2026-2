# DCD – Diagramas conceituais de dados por módulo

**Projeto:** Sistema Web de Feedback e Gestão de Competências (Trilha) · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Versão:** 1.0 · **Data:** 08/12/2026 · **Issue:** #99 · **Autor(a):** Ana Luísa Pereira dos Santos · **Revisor(a):** Isadora Yasmim da Silva

| Item | Descrição |
|---|---|
| Tipo e natureza | Diagramas UML de classes de dados (esquema conceitual), sem operações, um por módulo com dados persistentes, e descrição |
| Propósito | Mostrar as classes de dados de cada módulo, seus atributos e as associações entre elas, e responder em que módulo fica cada uma das 56 entidades do modelo ER |
| Público-alvo | Equipe de desenvolvimento, autores dos DCmp (#97, #98), do EOBD (#102) e dos DCla (#103), e Docente/PO |
| Uso no documento final | Seção 5 – N3 (Componentes) |
| Identificadores | `DCD-01`, `DCD-02`, `DCD-03`, `DCD-04`, `DCD-05`, `DCD-07` e `DCD-08` (o número é o do módulo; os módulos `analise` (06) e `compartilhado` (09) não têm dados próprios) |

---

## Sumário

1. [Como ler](#como-ler)
2. [DCD-01 – Organização, usuários e acesso](#dcd-01--organização-usuários-e-acesso)
3. [DCD-02 – Competências e questionários](#dcd-02--competências-e-questionários)
4. [DCD-03 – Fatos, feedbacks e sessões](#dcd-03--fatos-feedbacks-e-sessões)
5. [DCD-04 – Ciclos de avaliação, respostas e anonimato](#dcd-04--ciclos-de-avaliação-respostas-e-anonimato)
6. [DCD-05 – Metas, indicadores, check-ins e planos de ação](#dcd-05--metas-indicadores-check-ins-e-planos-de-ação)
7. [DCD-07 – LGPD, auditoria e vínculo confidencial](#dcd-07--lgpd-auditoria-e-vínculo-confidencial)
8. [DCD-08 – Notificações e lembretes](#dcd-08--notificações-e-lembretes)
9. [Tratamento do anonimato nos diagramas](#tratamento-do-anonimato-nos-diagramas)
10. [Decisões e observações](#decisões-e-observações)
11. [Referências](#referências)
12. [Histórico de revisões](#histórico-de-revisões)

---

## Como ler

O ECBD (esquema conceitual de banco de dados) de cada módulo tem dois itens: o **DCD-mm**, neste arquivo, que mostra as classes e as associações, e o **DDC-mm**, no [dicionário de classes](DDC_Dicionarios_de_Classes.md), que descreve cada classe e cada atributo. O número `mm` é o do módulo no [DPac-02](../n2-containers/DPac_Pacotes.md) e no [guia de padrões](../../Padroes.md). As classes vêm do [modelo ER](../../../modelagem/modelo-dados/Modelo_Dominio_ER.md) (#52, versão 1.2) e os atributos, do [dicionário de dados](../../../especificacao/Dicionario_de_Dados.md) (#53).

**Tabela 1 – Convenções dos diagramas.** Mostra como ler os elementos dos DCD.

| Elemento | Como ler |
|---|---|
| Classe | Uma entidade do modelo ER, com o mesmo nome (`PascalCase`, sem acento). Só atributos: o DCD não tem operações |
| `nome : tipo` | Atributo e tipo do ER: `uuid`, `string`, `text`, `int`, `decimal`, `bool`, `date`, `datetime` ou o nome da enumeração. `enum` sem nome é uma enumeração local, com os valores no DDC |
| `«PK»`, `«FK»`, `«UK»` | Chave primária, chave estrangeira e valor único |
| `1`, `0..1`, `0..*`, `1..*` | Multiplicidade, lida junto à classe a que se refere. O rótulo da linha é o verbo do ER |
| Estereótipo `«confidencial»` | Classe que guarda ou trata dado confidencial ou anônimo (ADR-10), com o fundo da paleta do guia de padrões (seção 4.3) |
| Associação com outro módulo | Não é desenhada. Entre módulos a referência é feita pelo identificador (`uuid`), sem associação de objeto (regra 3 do [DPac](../n2-containers/DPac_Pacotes.md)). Cada item lista essas referências numa tabela |

---

## DCD-01 – Organização, usuários e acesso

| Campo | Valor |
|---|---|
| Identificador | `DCD-01` |
| Título | Organização, usuários e acesso |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar as 6 classes de dados do módulo `organizacao` e as associações entre elas |
| Público-alvo | Equipe de desenvolvimento e autores dos DCmp-01, DDC-01, EOBD-01 e DCla |
| Autor(a) | Ana Luísa Pereira dos Santos |
| Revisor(a) | Isadora Yasmim da Silva |
| Referências | UC-01, UC-02; RF-001, RF-002, RF-003, RF-048, RF-053, RF-064, RF-065, RNF-001, RNF-006, RN-005, RN-010, RN-011, RN-013, RN-016; ADR-01, ADR-05; DPac-02; DDC-01; modelo ER, seção 4 |
| Fonte | [`DCD_Diagramas_Conceituais.puml`](DCD_Diagramas_Conceituais.puml), diagrama `DCD-01_Organizacao` |
| Versão | 1.0 (08/12/2026) |

**Figura 1 – Organização, usuários e acesso (DCD-01).**

![DCD-01 – Organização, usuários e acesso](img/DCD-01_Organizacao.png)

Fonte: elaborado pelo grupo (2026), com base no modelo ER (#52) e no dicionário de dados (#53).

### Descrição

O módulo `organizacao` tem 6 classes: `Colaborador`, `PerfilColaborador`, `Cargo`, `Equipe`, `ImportacaoCadastro`, `ConfiguracaoOrganizacao`.

**Tabela 2 – Classes do DCD-01.** Resume cada classe e os requisitos que ela atende, conforme a seção 12 do modelo ER. A descrição completa de cada atributo está no DDC-01.

| Classe | O que representa | Requisitos |
|---|---|---|
| `Colaborador` | Pessoa da organização cadastrada no sistema (RF-001). | RF-001, RF-048, RNF-001, RN-013, RN-016, RNF-006 |
| `PerfilColaborador` | Perfis de acesso de cada colaborador. | RF-003, RNF-001, RNF-006 |
| `Cargo` | Função formal ocupada pelo colaborador (RF-001). | RF-001, RF-048, RNF-001, RN-013, RN-016 |
| `Equipe` | Grupo de colaboradores sob um gestor. | RF-001, RF-048, RNF-001, RN-013, RN-016 |
| `ImportacaoCadastro` | Registro de cada importação de cadastro por planilha (RF-002). | RF-002 |
| `ConfiguracaoOrganizacao` | Configurações gerais. | RN-005, RN-010, RN-011, RF-053, RF-064, RF-065 |

**Tabela 3 – Referências do DCD-01 a classes de outros módulos.** Ligações do modelo ER que saem do módulo. No código, cada uma é um `uuid`, sem associação de objeto (regra 3 do DPac).

| Classe do módulo | Multiplicidade | Associação | Multiplicidade | Classe de outro módulo | DCD |
|---|---|---|---|---|---|
| `Colaborador` | 1 | responsável por | 0..* | `AcaoPlano` | DCD-05 |
| `Colaborador` | 1 | avaliado em | 0..* | `AvaliadoCiclo` | DCD-04 |
| `Colaborador` | 1 | sujeito a | 0..* | `BloqueioLegal` | DCD-07 |
| `Colaborador` | 1 | recebe | 0..* | `CompetenciaAtribuida` | DCD-02 |
| `Colaborador` | 1 | participa de | 0..* | `ConfiguracaoCheckIn` | DCD-05 |
| `Colaborador` | 1 | concede | 0..* | `Consentimento` | DCD-07 |
| `Colaborador` | 1 | convidado a avaliar | 0..* | `ConviteAvaliacao` | DCD-04 |
| `Colaborador` | 1 | vê por ampliação | 0..* | `DestinatarioVisibilidade` | DCD-03 |
| `Colaborador` | 1 | informa | 0..* | `DisponibilidadeAgenda` | DCD-03 |
| `Colaborador` | 0..1 | relata | 0..* | `Fato` | DCD-03 |
| `Colaborador` | 1 | registra | 0..* | `Fato` | DCD-03 |
| `Colaborador` | 0..1 | é observado em | 0..* | `Fato` | DCD-03 |
| `Colaborador` | 0..1 | emite | 0..* | `Feedback` | DCD-03 |
| `Colaborador` | 0..1 | recebe | 0..* | `Feedback` | DCD-03 |
| `Colaborador` | 1 | recebe em grupo | 0..* | `MembroFeedbackEquipe` | DCD-03 |
| `Colaborador` | 0..1 | persegue | 0..* | `Meta` | DCD-05 |
| `Colaborador` | 1 | recebe | 0..* | `Notificacao` | DCD-08 |
| `Colaborador` | 1 | participa | 0..* | `ParticipanteSessao` | DCD-03 |
| `Colaborador` | 0..1 | alvo de | 0..* | `Pergunta` | DCD-02 |
| `Colaborador` | 1 | configura | 0..* | `PreferenciaNotificacao` | DCD-08 |
| `Colaborador` | 0..1 | ator de | 0..* | `RegistroAuditoria` | DCD-07 |
| `Colaborador` | 1 | solicita | 0..* | `SolicitacaoFeedback` | DCD-03 |
| `Colaborador` | 1 | abre | 0..* | `SolicitacaoTitular` | DCD-07 |
| `Colaborador` | 0..1 | responde | 0..* | `SolicitacaoTitular` | DCD-07 |
| `Colaborador` | 1 | cadastra | 0..* | `TermoOfensivo` | DCD-03 |
| `Colaborador` | 1 | afetado por | 0..* | `TitularAfetado` | DCD-07 |
| `Colaborador` | 1 | emissor de | 0..* | `VinculoConfidencial` | DCD-07 |
| `Cargo` | 1 | exige | 0..* | `CargoCompetencia` | DCD-02 |
| `Cargo` | 0..1 | restringe | 0..* | `Pergunta` | DCD-02 |
| `Equipe` | 0..1 | é observada em | 0..* | `Fato` | DCD-03 |
| `Equipe` | 0..1 | recebe | 0..* | `Feedback` | DCD-03 |
| `Equipe` | 0..1 | persegue | 0..* | `Meta` | DCD-05 |

---

## DCD-02 – Competências e questionários

| Campo | Valor |
|---|---|
| Identificador | `DCD-02` |
| Título | Competências e questionários |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar as 5 classes de dados do módulo `competencias` e as associações entre elas |
| Público-alvo | Equipe de desenvolvimento e autores dos DCmp-02, DDC-02, EOBD-02 e DCla |
| Autor(a) | Ana Luísa Pereira dos Santos |
| Revisor(a) | Isadora Yasmim da Silva |
| Referências | UC-03 a UC-05; RF-005, RF-006, RF-007, RF-008, RF-009, RF-010, RNF-026, RN-001, RN-014; ADR-01, ADR-05; DPac-02; DDC-02; modelo ER, seção 5 |
| Fonte | [`DCD_Diagramas_Conceituais.puml`](DCD_Diagramas_Conceituais.puml), diagrama `DCD-02_Competencias` |
| Versão | 1.0 (08/12/2026) |

**Figura 2 – Competências e questionários (DCD-02).**

![DCD-02 – Competências e questionários](img/DCD-02_Competencias.png)

Fonte: elaborado pelo grupo (2026), com base no modelo ER (#52) e no dicionário de dados (#53).

### Descrição

O módulo `competencias` tem 5 classes: `Competencia`, `CargoCompetencia`, `CompetenciaAtribuida`, `Questionario`, `Pergunta`.

**Tabela 4 – Classes do DCD-02.** Resume cada classe e os requisitos que ela atende, conforme a seção 12 do modelo ER. A descrição completa de cada atributo está no DDC-02.

| Classe | O que representa | Requisitos |
|---|---|---|
| `Competencia` | Comportamentos observáveis esperados pela organização (RF-005). | RF-005, RF-006, RN-014 |
| `CargoCompetencia` | Competências fixas de cada cargo (RF-005). | RF-005, RF-006, RN-014 |
| `CompetenciaAtribuida` | Competência específica atribuída pelo gestor a um colaborador, além das fixas do cargo (RF-006). | RF-005, RF-006, RN-014 |
| `Questionario` | Conjunto de perguntas reutilizável (RF-007, RF-008). | RF-007, RF-008, RF-009, RF-010, RNF-026, RN-001 |
| `Pergunta` | Item de um questionário (RF-007 a RF-009). | RF-007, RF-008, RF-009, RF-010, RNF-026, RN-001 |

**Tabela 5 – Referências do DCD-02 a classes de outros módulos.** Ligações do modelo ER que saem do módulo. No código, cada uma é um `uuid`, sem associação de objeto (regra 3 do DPac).

| Classe do módulo | Multiplicidade | Associação | Multiplicidade | Classe de outro módulo | DCD |
|---|---|---|---|---|---|
| `Competencia` | 1 | avaliada em | 0..* | `CicloCompetencia` | DCD-04 |
| `Competencia` | 1 | tratada em | 0..* | `FeedbackCompetencia` | DCD-03 |
| `Competencia` | 0..1 | desenvolve | 0..* | `Meta` | DCD-05 |
| `CargoCompetencia` | 0..* | exige | 1 | `Cargo` | DCD-01 |
| `CompetenciaAtribuida` | 0..* | recebe | 1 | `Colaborador` | DCD-01 |
| `Questionario` | 0..1 | usado em | 0..* | `ConfiguracaoCheckIn` | DCD-05 |
| `Questionario` | 1 | aplicado em | 0..* | `ModalidadeCiclo` | DCD-04 |
| `Pergunta` | 0..* | restringe | 0..1 | `Cargo` | DCD-01 |
| `Pergunta` | 0..* | alvo de | 0..1 | `Colaborador` | DCD-01 |
| `Pergunta` | 1 | respondida em | 0..* | `ItemResposta` | DCD-04 |

---

## DCD-03 – Fatos, feedbacks e sessões

| Campo | Valor |
|---|---|
| Identificador | `DCD-03` |
| Título | Fatos, feedbacks e sessões |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar as 14 classes de dados do módulo `feedback` e as associações entre elas |
| Público-alvo | Equipe de desenvolvimento e autores dos DCmp-03, DDC-03, EOBD-03 e DCla |
| Autor(a) | Ana Luísa Pereira dos Santos |
| Revisor(a) | Isadora Yasmim da Silva |
| Referências | UC-06 a UC-12; RF-010, RF-011, RF-012, RF-013, RF-014, RF-015, RF-016, RF-020, RF-021, RF-031, RF-034, RF-037, RF-038, RF-039, RF-048, RNF-002, RNF-024, RN-001, RN-002, RN-003, RN-004; ADR-01, ADR-05; DPac-02; DDC-03; modelo ER, seção 6 |
| Fonte | [`DCD_Diagramas_Conceituais.puml`](DCD_Diagramas_Conceituais.puml), diagrama `DCD-03_Feedback` |
| Versão | 1.0 (08/12/2026) |

**Figura 3 – Fatos, feedbacks e sessões (DCD-03).**

![DCD-03 – Fatos, feedbacks e sessões](img/DCD-03_Feedback.png)

Fonte: elaborado pelo grupo (2026), com base no modelo ER (#52) e no dicionário de dados (#53).

### Descrição

O módulo `feedback` tem 14 classes: `Fato`, `Feedback`, `VersaoFeedback`, `FeedbackFato`, `FeedbackCompetencia`, `MembroFeedbackEquipe`, `DestinatarioVisibilidade`, `DisponibilidadeAgenda`, `TermoOfensivo`, `Replica`, `SolicitacaoFeedback`, `DestinatarioSolicitacao`, `SessaoFeedback`, `ParticipanteSessao`.

As classes `Fato`, `Feedback`, `VersaoFeedback` têm o estereótipo `«confidencial»` (ver "Tratamento do anonimato nos diagramas").

**Tabela 6 – Classes do DCD-03.** Resume cada classe e os requisitos que ela atende, conforme a seção 12 do modelo ER. A descrição completa de cada atributo está no DDC-03.

| Classe | O que representa | Requisitos |
|---|---|---|
| `Fato` | Comportamento ou resultado observado, que fundamenta um feedback (RF-011, RF-012). | RF-011, RF-012, RN-001 |
| `Feedback` | Cabeçalho do feedback. | RF-010, RF-013, RF-014, RF-015, RF-021, RF-034, RN-002, RN-004, RNF-002 |
| `VersaoFeedback` | Conteúdo do feedback. | RF-016, RN-003 |
| `FeedbackFato` | Fatos que embasam cada feedback (RN-002). | RF-013, RF-014, RF-015, RF-021, RF-034, RN-002, RN-004, RNF-002 |
| `FeedbackCompetencia` | Competências tratadas em cada feedback (RF-021). | RF-013, RF-014, RF-015, RF-021, RF-034, RN-002, RN-004, RNF-002 |
| `MembroFeedbackEquipe` | Membros da equipe na data de um feedback em grupo (decisão M-09). | RF-013, RF-048 |
| `DestinatarioVisibilidade` | Pessoas a quem o emissor ampliou a visibilidade de um feedback (RNF-002). | RNF-002 |
| `DisponibilidadeAgenda` | Horários livres informados pelo colaborador, usados para sugerir o horário da sessão (RF-038). | RF-038 |
| `TermoOfensivo` | Lista de termos que o sistema sinaliza ao emissor antes do envio (RNF-024, decisão DS-13). | RNF-024 |
| `Replica` | Manifestação do receptor sobre um feedback (RF-020). | RF-020 |
| `SolicitacaoFeedback` | Pedido de feedback fora do ciclo formal (RF-031). | RF-031 |
| `DestinatarioSolicitacao` | Colegas a quem a solicitação foi enviada. | RF-031 |
| `SessaoFeedback` | Sessão de feedback agendada (RF-037 a RF-039). | RF-037, RF-038, RF-039 |
| `ParticipanteSessao` | Participantes de cada sessão e suas anotações privadas (RF-039). | RF-037, RF-038, RF-039 |

**Tabela 7 – Referências do DCD-03 a classes de outros módulos.** Ligações do modelo ER que saem do módulo. No código, cada uma é um `uuid`, sem associação de objeto (regra 3 do DPac).

| Classe do módulo | Multiplicidade | Associação | Multiplicidade | Classe de outro módulo | DCD |
|---|---|---|---|---|---|
| `Fato` | 0..* | é observado em | 0..1 | `Colaborador` | DCD-01 |
| `Fato` | 0..* | registra | 1 | `Colaborador` | DCD-01 |
| `Fato` | 0..* | relata | 0..1 | `Colaborador` | DCD-01 |
| `Fato` | 0..* | é observada em | 0..1 | `Equipe` | DCD-01 |
| `Feedback` | 0..* | contém | 0..1 | `CicloAvaliacao` | DCD-04 |
| `Feedback` | 0..* | recebe | 0..1 | `Colaborador` | DCD-01 |
| `Feedback` | 0..* | emite | 0..1 | `Colaborador` | DCD-01 |
| `Feedback` | 0..* | recebe | 0..1 | `Equipe` | DCD-01 |
| `Feedback` | 1 | origina | 0..1 | `PlanoAcao` | DCD-05 |
| `FeedbackCompetencia` | 0..* | tratada em | 1 | `Competencia` | DCD-02 |
| `MembroFeedbackEquipe` | 0..* | recebe em grupo | 1 | `Colaborador` | DCD-01 |
| `DestinatarioVisibilidade` | 0..* | vê por ampliação | 1 | `Colaborador` | DCD-01 |
| `DisponibilidadeAgenda` | 0..* | informa | 1 | `Colaborador` | DCD-01 |
| `TermoOfensivo` | 0..* | cadastra | 1 | `Colaborador` | DCD-01 |
| `SolicitacaoFeedback` | 0..* | solicita | 1 | `Colaborador` | DCD-01 |
| `ParticipanteSessao` | 0..* | participa | 1 | `Colaborador` | DCD-01 |

---

## DCD-04 – Ciclos de avaliação, respostas e anonimato

| Campo | Valor |
|---|---|
| Identificador | `DCD-04` |
| Título | Ciclos de avaliação, respostas e anonimato |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar as 9 classes de dados do módulo `avaliacao` e as associações entre elas |
| Público-alvo | Equipe de desenvolvimento e autores dos DCmp-04, DDC-04, EOBD-04 e DCla |
| Autor(a) | Ana Luísa Pereira dos Santos |
| Revisor(a) | Isadora Yasmim da Silva |
| Referências | UC-13 a UC-17; RF-022, RF-024, RF-025, RF-026, RF-027, RF-028, RF-029, RF-030, RF-032, RF-033, RF-035, RF-049, RF-050, RF-052, RNF-007, RNF-012, RN-004, RN-005, RN-008; ADR-01, ADR-05; DPac-02; DDC-04; modelo ER, seção 7 |
| Fonte | [`DCD_Diagramas_Conceituais.puml`](DCD_Diagramas_Conceituais.puml), diagrama `DCD-04_Avaliacao` |
| Versão | 1.0 (08/12/2026) |

**Figura 4 – Ciclos de avaliação, respostas e anonimato (DCD-04).**

![DCD-04 – Ciclos de avaliação, respostas e anonimato](img/DCD-04_Avaliacao.png)

Fonte: elaborado pelo grupo (2026), com base no modelo ER (#52) e no dicionário de dados (#53).

### Descrição

O módulo `avaliacao` tem 9 classes: `CicloAvaliacao`, `AvaliadoCiclo`, `CicloCompetencia`, `ObjetivoCiclo`, `ModalidadeCiclo`, `ConviteAvaliacao`, `RespostaAvaliacao`, `ItemResposta`, `ResultadoConsolidado`.

As classes `ConviteAvaliacao`, `RespostaAvaliacao`, `ItemResposta` têm o estereótipo `«confidencial»` (ver "Tratamento do anonimato nos diagramas").

**Tabela 8 – Classes do DCD-04.** Resume cada classe e os requisitos que ela atende, conforme a seção 12 do modelo ER. A descrição completa de cada atributo está no DDC-04.

| Classe | O que representa | Requisitos |
|---|---|---|
| `CicloAvaliacao` | Período planejado de feedback formal (RF-022). | RF-022, RF-026 |
| `AvaliadoCiclo` | Quem é avaliado em cada ciclo (RF-022, RF-026). | RF-022, RF-026 |
| `CicloCompetencia` | Competências avaliadas no ciclo (RF-022). | RF-022, RF-026 |
| `ObjetivoCiclo` | Comportamento ou resultado esperado do avaliado no ciclo (RF-022, RF-023). | RF-022, RF-026 |
| `ModalidadeCiclo` | Cada modalidade combinada no ciclo, com questionário e modo de identificação (RF-024, RF-030). | RF-024, RF-025, RF-030, RN-004 |
| `ConviteAvaliacao` | Quem foi convidado a avaliar quem, e se respondeu. | RF-025, RF-027, RF-029, RNF-012 |
| `RespostaAvaliacao` | Conteúdo de uma avaliação respondida (RF-027). | RF-027, RF-028, RF-035 |
| `ItemResposta` | Resposta a cada pergunta (RF-009, RF-027). | RF-027, RF-028, RF-035 |
| `ResultadoConsolidado` | Resultado calculado ao encerrar o ciclo e guardado (RF-032, decisão M-08). | RF-032, RF-033, RF-049, RF-050, RF-052, RN-005, RN-008, RNF-007 |

**Tabela 9 – Referências do DCD-04 a classes de outros módulos.** Ligações do modelo ER que saem do módulo. No código, cada uma é um `uuid`, sem associação de objeto (regra 3 do DPac).

| Classe do módulo | Multiplicidade | Associação | Multiplicidade | Classe de outro módulo | DCD |
|---|---|---|---|---|---|
| `CicloAvaliacao` | 0..1 | agenda | 0..* | `CheckIn` | DCD-05 |
| `CicloAvaliacao` | 0..1 | contém | 0..* | `Feedback` | DCD-03 |
| `AvaliadoCiclo` | 0..* | avaliado em | 1 | `Colaborador` | DCD-01 |
| `CicloCompetencia` | 0..* | avaliada em | 1 | `Competencia` | DCD-02 |
| `ObjetivoCiclo` | 0..1 | medido por | 0..* | `Indicador` | DCD-05 |
| `ObjetivoCiclo` | 1 | medido por | 0..* | `Indicador` | DCD-05 |
| `ModalidadeCiclo` | 0..* | aplicado em | 1 | `Questionario` | DCD-02 |
| `ConviteAvaliacao` | 0..* | convidado a avaliar | 1 | `Colaborador` | DCD-01 |
| `RespostaAvaliacao` | 1 | emissor guardado à parte | 0..1 | `VinculoConfidencial` | DCD-07 |
| `ItemResposta` | 0..* | respondida em | 1 | `Pergunta` | DCD-02 |

---

## DCD-05 – Metas, indicadores, check-ins e planos de ação

| Campo | Valor |
|---|---|
| Identificador | `DCD-05` |
| Título | Metas, indicadores, check-ins e planos de ação |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar as 10 classes de dados do módulo `desenvolvimento` e as associações entre elas |
| Público-alvo | Equipe de desenvolvimento e autores dos DCmp-05, DDC-05, EOBD-05 e DCla |
| Autor(a) | Ana Luísa Pereira dos Santos |
| Revisor(a) | Isadora Yasmim da Silva |
| Referências | UC-18 a UC-21; RF-023, RF-036, RF-041, RF-042, RF-043, RF-044, RF-045, RF-046, RF-047, RF-049, RN-006; ADR-01, ADR-05; DPac-02; DDC-05; modelo ER, seção 8 |
| Fonte | [`DCD_Diagramas_Conceituais.puml`](DCD_Diagramas_Conceituais.puml), diagrama `DCD-05_Desenvolvimento` |
| Versão | 1.0 (08/12/2026) |

**Figura 5 – Metas, indicadores, check-ins e planos de ação (DCD-05).**

![DCD-05 – Metas, indicadores, check-ins e planos de ação](img/DCD-05_Desenvolvimento.png)

Fonte: elaborado pelo grupo (2026), com base no modelo ER (#52) e no dicionário de dados (#53).

### Descrição

O módulo `desenvolvimento` tem 10 classes: `Meta`, `Indicador`, `MedicaoIndicador`, `ConfiguracaoCheckIn`, `CheckIn`, `CheckInMeta`, `CheckInPlano`, `PlanoAcao`, `AcaoPlano`, `PontoMonitoramento`.

As classes `PlanoAcao` têm o estereótipo `«confidencial»` (ver "Tratamento do anonimato nos diagramas").

**Tabela 10 – Classes do DCD-05.** Resume cada classe e os requisitos que ela atende, conforme a seção 12 do modelo ER. A descrição completa de cada atributo está no DDC-05.

| Classe | O que representa | Requisitos |
|---|---|---|
| `Meta` | Meta de desenvolvimento individual ou de equipe (RF-046, RF-047). | RF-046, RF-047 |
| `Indicador` | Medida de um objetivo de ciclo ou de uma meta (RF-023, decisão M-05). | RF-023, RF-046, RF-049 |
| `MedicaoIndicador` | Valor observado de um indicador em uma data (RF-023, RF-049). | RF-023, RF-046, RF-049 |
| `ConfiguracaoCheckIn` | Regra de check-ins periódicos definida pelo gestor (RF-041, RF-036). | RF-036, RF-041 |
| `CheckIn` | Check-in realizado ou previsto (RF-023, RF-041). | RF-036, RF-041 |
| `CheckInMeta` | Metas em andamento acompanhadas em um check-in periódico (RF-041). | RF-036, RF-041 |
| `CheckInPlano` | Planos de ação em andamento acompanhados em um check-in periódico (RF-041). | RF-036, RF-041 |
| `PlanoAcao` | Plano criado a partir de um feedback construtivo (RF-042, RF-043). | RF-042, RF-043, RF-044, RF-045, RN-006 |
| `AcaoPlano` | Ações de um plano (RF-042). | RF-042, RF-043, RF-044, RF-045, RN-006 |
| `PontoMonitoramento` | Ponto de verificação do plano (RF-042, RF-043). | RF-042, RF-043, RF-044, RF-045, RN-006 |

**Tabela 11 – Referências do DCD-05 a classes de outros módulos.** Ligações do modelo ER que saem do módulo. No código, cada uma é um `uuid`, sem associação de objeto (regra 3 do DPac).

| Classe do módulo | Multiplicidade | Associação | Multiplicidade | Classe de outro módulo | DCD |
|---|---|---|---|---|---|
| `Meta` | 0..* | persegue | 0..1 | `Colaborador` | DCD-01 |
| `Meta` | 0..* | desenvolve | 0..1 | `Competencia` | DCD-02 |
| `Meta` | 0..* | persegue | 0..1 | `Equipe` | DCD-01 |
| `Indicador` | 0..* | medido por | 0..1 | `ObjetivoCiclo` | DCD-04 |
| `Indicador` | 0..* | medido por | 1 | `ObjetivoCiclo` | DCD-04 |
| `ConfiguracaoCheckIn` | 0..* | participa de | 1 | `Colaborador` | DCD-01 |
| `ConfiguracaoCheckIn` | 0..* | usado em | 0..1 | `Questionario` | DCD-02 |
| `CheckIn` | 0..* | agenda | 0..1 | `CicloAvaliacao` | DCD-04 |
| `PlanoAcao` | 0..1 | origina | 1 | `Feedback` | DCD-03 |
| `AcaoPlano` | 0..* | responsável por | 1 | `Colaborador` | DCD-01 |

---

## DCD-07 – LGPD, auditoria e vínculo confidencial

| Campo | Valor |
|---|---|
| Identificador | `DCD-07` |
| Título | LGPD, auditoria e vínculo confidencial |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar as 10 classes de dados do módulo `privacidade` e as associações entre elas |
| Público-alvo | Equipe de desenvolvimento e autores dos DCmp-07, DDC-07, EOBD-07 e DCla |
| Autor(a) | Ana Luísa Pereira dos Santos |
| Revisor(a) | Isadora Yasmim da Silva |
| Referências | UC-25 a UC-30; RF-035, RF-054, RF-055, RF-056, RF-057, RF-058, RF-059, RF-060, RF-061, RF-062, RF-063, RNF-003, RNF-005, RNF-032, RN-004, RN-012, RN-016; ADR-01, ADR-05; DPac-02; DDC-07; modelo ER, seção 9 e 7 |
| Fonte | [`DCD_Diagramas_Conceituais.puml`](DCD_Diagramas_Conceituais.puml), diagrama `DCD-07_Privacidade` |
| Versão | 1.0 (08/12/2026) |

**Figura 6 – LGPD, auditoria e vínculo confidencial (DCD-07).**

![DCD-07 – LGPD, auditoria e vínculo confidencial](img/DCD-07_Privacidade.png)

Fonte: elaborado pelo grupo (2026), com base no modelo ER (#52) e no dicionário de dados (#53).

### Descrição

O módulo `privacidade` tem 10 classes: `CategoriaDado`, `CompartilhamentoDados`, `BloqueioLegal`, `TermoConsentimento`, `Consentimento`, `SolicitacaoTitular`, `IncidenteSeguranca`, `TitularAfetado`, `RegistroAuditoria`, `VinculoConfidencial`.

As classes `VinculoConfidencial` têm o estereótipo `«confidencial»` (ver "Tratamento do anonimato nos diagramas").

**Tabela 12 – Classes do DCD-07.** Resume cada classe e os requisitos que ela atende, conforme a seção 12 do modelo ER. A descrição completa de cada atributo está no DDC-07.

| Classe | O que representa | Requisitos |
|---|---|---|
| `CategoriaDado` | Inventário das categorias de dados e da política de retenção (RF-054, RF-062). | RF-054, RF-060, RF-062, RNF-032 |
| `CompartilhamentoDados` | Entidades com quem os dados são compartilhados (RF-060). | RF-054, RF-060, RF-062, RNF-032, RN-016 |
| `BloqueioLegal` | Suspensão da eliminação por processo judicial (RF-062). | RF-062 |
| `TermoConsentimento` | Versão de um termo de consentimento para função opcional (RF-055). | RF-055, RN-012 |
| `Consentimento` | Registro de quem consentiu, quando e em qual versão (RF-055). | RF-055, RN-012 |
| `SolicitacaoTitular` | Pedido do titular para exercer um direito da LGPD (RF-056 a RF-061). | RF-056, RF-057, RF-058, RF-059, RF-061 |
| `IncidenteSeguranca` | Registro de incidente de segurança com dados pessoais (RF-063). | RF-063 |
| `TitularAfetado` | Titulares atingidos por um incidente (RF-063). | RF-063 |
| `RegistroAuditoria` | Trilha de auditoria. | RNF-005, RF-035, RF-058, RF-062 |
| `VinculoConfidencial` | Identidade do emissor no modo confidencial, guardada em esquema separado, com chave de criptografia própria (RNF-003, decisão M-04). | RNF-003, RN-004 |

**Tabela 13 – Referências do DCD-07 a classes de outros módulos.** Ligações do modelo ER que saem do módulo. No código, cada uma é um `uuid`, sem associação de objeto (regra 3 do DPac).

| Classe do módulo | Multiplicidade | Associação | Multiplicidade | Classe de outro módulo | DCD |
|---|---|---|---|---|---|
| `BloqueioLegal` | 0..* | sujeito a | 1 | `Colaborador` | DCD-01 |
| `Consentimento` | 0..* | concede | 1 | `Colaborador` | DCD-01 |
| `SolicitacaoTitular` | 0..* | responde | 0..1 | `Colaborador` | DCD-01 |
| `SolicitacaoTitular` | 0..* | abre | 1 | `Colaborador` | DCD-01 |
| `TitularAfetado` | 0..* | afetado por | 1 | `Colaborador` | DCD-01 |
| `RegistroAuditoria` | 0..* | ator de | 0..1 | `Colaborador` | DCD-01 |
| `VinculoConfidencial` | 0..* | emissor de | 1 | `Colaborador` | DCD-01 |
| `VinculoConfidencial` | 0..1 | emissor guardado à parte | 1 | `RespostaAvaliacao` | DCD-04 |

---

## DCD-08 – Notificações e lembretes

| Campo | Valor |
|---|---|
| Identificador | `DCD-08` |
| Título | Notificações e lembretes |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar as 2 classes de dados do módulo `notificacao` e as associações entre elas |
| Público-alvo | Equipe de desenvolvimento e autores dos DCmp-08, DDC-08, EOBD-08 e DCla |
| Autor(a) | Ana Luísa Pereira dos Santos |
| Revisor(a) | Isadora Yasmim da Silva |
| Referências | UC-31; RF-026, RF-037, RF-040; ADR-01, ADR-05; DPac-02; DDC-08; modelo ER, seção 9 |
| Fonte | [`DCD_Diagramas_Conceituais.puml`](DCD_Diagramas_Conceituais.puml), diagrama `DCD-08_Notificacao` |
| Versão | 1.0 (08/12/2026) |

**Figura 7 – Notificações e lembretes (DCD-08).**

![DCD-08 – Notificações e lembretes](img/DCD-08_Notificacao.png)

Fonte: elaborado pelo grupo (2026), com base no modelo ER (#52) e no dicionário de dados (#53).

### Descrição

O módulo `notificacao` tem 2 classes: `Notificacao`, `PreferenciaNotificacao`.

**Tabela 14 – Classes do DCD-08.** Resume cada classe e os requisitos que ela atende, conforme a seção 12 do modelo ER. A descrição completa de cada atributo está no DDC-08.

| Classe | O que representa | Requisitos |
|---|---|---|
| `Notificacao` | Notificações e lembretes enviados ou agendados (RF-026, RF-037, RF-040). | RF-026, RF-037, RF-040 |
| `PreferenciaNotificacao` | Lembretes que cada usuário mantém ativos (RF-040). | RF-026, RF-037, RF-040 |

**Tabela 15 – Referências do DCD-08 a classes de outros módulos.** Ligações do modelo ER que saem do módulo. No código, cada uma é um `uuid`, sem associação de objeto (regra 3 do DPac).

| Classe do módulo | Multiplicidade | Associação | Multiplicidade | Classe de outro módulo | DCD |
|---|---|---|---|---|---|
| `Notificacao` | 0..* | recebe | 1 | `Colaborador` | DCD-01 |
| `PreferenciaNotificacao` | 0..* | configura | 1 | `Colaborador` | DCD-01 |

---

## Tratamento do anonimato nos diagramas

O tratamento do anonimato da [seção 10 do modelo ER](../../../modelagem/modelo-dados/Modelo_Dominio_ER.md#10-tratamento-do-anonimato-no-modelo) foi mantido sem alteração. Nos diagramas, ele aparece assim:

**Tabela 16 – Anonimato e confidencialidade nas classes.** Liga cada mecanismo da seção 10 do ER a uma classe e a um diagrama.

| Mecanismo (ER, seção 10) | Classes e atributos | Diagrama |
|---|---|---|
| Identidade do emissor confidencial guardada à parte, em esquema separado e com chave própria (RNF-003, ADR-10) | `VinculoConfidencial` (`emissor_id`); em `Feedback.emissor_id`, `VersaoFeedback.criada_por` e `PlanoAcao.emissor_id` o valor fica nulo quando o feedback é confidencial | DCD-07, DCD-03, DCD-05 |
| Convite e resposta sem chave em comum | `ConviteAvaliacao` e `RespostaAvaliacao` não têm chave estrangeira entre si (decisão M-04) | DCD-04 |
| Sem marca de tempo que permita correlacionar | `RespostaAvaliacao.data_envio` é só data; `ConviteAvaliacao` não guarda o momento do envio | DCD-04 |
| Rascunho preso ao convite | `ConviteAvaliacao.rascunho_cifrado` | DCD-04 |
| Exibição só agregada, com mínimo de respondentes (RN-005) | `ResultadoConsolidado` (guardado ao encerrar o ciclo, M-08) e `ConfiguracaoOrganizacao.min_respondentes` | DCD-04, DCD-01 |
| Identidade de quem relatou um fato | `Fato.relator_id`, de acesso restrito ao autor (RF-012) | DCD-03 |
| Consulta à identidade registrada na auditoria | `RegistroAuditoria` com a ação `CONSULTA_IDENTIDADE` | DCD-07 |

Estão marcadas com `«confidencial»` as classes `VinculoConfidencial`, `Fato`, `Feedback`, `VersaoFeedback`, `PlanoAcao`, `ConviteAvaliacao`, `RespostaAvaliacao` e `ItemResposta` (decisão D-04).

---

## Decisões e observações

- **D-01 – Fonte.** Os diagramas seguem o modelo ER na versão 1.2 e o dicionário de dados na versão 1.2, sem acrescentar nem retirar classe ou atributo. As 56 entidades do ER estão distribuídas em exatamente um módulo, como na Tabela 2 do [DPac](../n2-containers/DPac_Pacotes.md).
- **D-02 – Módulos sem DCD.** `analise` (06) só lê os dados dos outros módulos e `compartilhado` (09) não tem entidade de domínio (DPac, Tabela 5). Por isso o número 06 e o 09 não têm DCD nem DDC.
- **D-03 – Associações entre módulos.** Não são desenhadas, porque o DPac (regra 3) manda referenciar entidades de outros módulos só pelo `uuid`. As ligações aparecem na tabela de cada item.
- **D-04 – Estereótipo `«confidencial»`.** Marca a classe que guarda a identidade de emissor ou de quem relatou, ou que guarda conteúdo desvinculado do avaliador, segundo a seção 10 do ER: `VinculoConfidencial` e `Fato` (atributos classificados como "Pessoal (C)" no dicionário), `Feedback`, `VersaoFeedback` e `PlanoAcao` (atributo nulo quando o feedback é confidencial) e `ConviteAvaliacao`, `RespostaAvaliacao` e `ItemResposta` (convite, resposta e itens desvinculados no modo anônimo ou confidencial). É um critério deste artefato, e não vem do ER.
- **D-05 – `VinculoConfidencial` no módulo `privacidade`.** O ER trata o vínculo na seção 7 (ciclos). No DPac ele fica em `privacidade` (esquema `confidencial`, ADR-05 e ADR-10), e o DCD-07 segue o DPac.
- **D-06 – Enumerações.** Não são desenhadas como classes. O tipo do atributo mostra o nome da enumeração, e os valores estão na tabela de enumerações de cada DDC.
- **D-07 – Caixa de saída de e-mails.** A tabela de saída do ADR-06 não está no modelo ER (DPac, Tabela 2). Ela é uma tabela técnica do módulo `notificacao` e entra no EOBD-08 (#102), e não como classe de domínio no DCD-08.
- **D-08 – Imagens do modelo ER.** A issue pedia gerar de novo as imagens de [`img/`](../../../modelagem/modelo-dados/img/) da 1ª etapa, que estariam na versão 1.0. Elas já foram geradas na versão 1.2 do modelo (commit de 18/11/2026, #55), e os 7 diagramas Mermaid do ER são idênticos aos daquele commit. Por isso as imagens não foram alteradas.

---

## Referências

- OMG. [Unified Modeling Language (UML), versão 2.5.1](https://www.omg.org/spec/UML/2.5.1). 2017. Notação dos diagramas de classes.
- LARMAN, C. *Utilizando UML e Padrões: uma introdução à análise e ao projeto orientados a objetos e ao desenvolvimento iterativo*. 3. ed. Porto Alegre: Bookman, 2007. Cap. 9 (modelo de domínio) e cap. 13 (arquitetura lógica em camadas).
- BRASIL. [Lei nº 13.709, de 14 de agosto de 2018](https://www.planalto.gov.br/ccivil_03/_ato2015-2018/2018/lei/l13709.htm) – Lei Geral de Proteção de Dados Pessoais (LGPD). Arts. 5º, 6º e 16 (dados pessoais, finalidade e conservação).

**Fontes internas do projeto**

- [Modelo de domínio e ER](../../../modelagem/modelo-dados/Modelo_Dominio_ER.md) (#52), versão 1.2: classes, relacionamentos, enumerações e anonimato (seção 10).
- [Dicionário de dados](../../../especificacao/Dicionario_de_Dados.md) (#53), versão 1.2: atributos.
- [Diagramas de pacotes](../n2-containers/DPac_Pacotes.md) (#90): módulos, número de cada pacote e regra de referência entre módulos.
- [Decisões arquiteturais](../../Decisoes_Arquiteturais.md) (#80): ADR-01, ADR-05, ADR-06, ADR-10.
- [Guia de padrões](../../Padroes.md) (#79): identificadores, estilo e paleta.
- [Lista Geral de Requisitos](../../../analise/Lista_Geral_Requisitos.md) (#45).

**Uso de inteligência artificial**

- ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para gerar os diagramas DCD-01 a DCD-08 e o dicionário DDC-01 a DDC-08 a partir da issue #99, do modelo ER (#52), do dicionário de dados (#53) e do DPac (#90). Questão: Apêndice II, Seção II.12 ([Apêndice II](../../../entrega/apendices/Apendice_II_Prompts_IA.md)).

A lista consolidada do projeto está em [Referências](../../../entrega/Referencias.md).

---

## Histórico de revisões

| Versão | Data | Autor(a) | Alteração |
|---|---|---|---|
| 1.0 | 08/12/2026 | Ana Luísa Pereira dos Santos | Versão inicial: DCD-01 a DCD-05, DCD-07 e DCD-08 (issue #99) |
