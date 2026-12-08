# Seção 1 – Introdução

**Projeto:** Sistema Web de Feedback e Gestão de Competências (Trilha) · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Versão:** 1.0 · **Data:** 08/12/2026 · **Issue:** #81 · **Autora:** Ana Luísa Pereira dos Santos · **Revisora:** Júlia de Souza Nascimento

| Item | Descrição |
|---|---|
| Tipo e natureza | Texto da seção 1 do documento único de arquitetura, não é modelo do sistema |
| Propósito | Apresentar o documento, o sistema que ele descreve e o caminho para ler cada parte, com a lista de siglas usadas |
| Público-alvo | Docente/PO, integrantes do grupo e leitores do documento final |
| Uso no documento final | Seção 1 do PDF (issue #109) |
| Identificadores | Não define identificadores; explica os prefixos definidos no [guia de padrões](../Padroes.md) |

---

## Sumário

1. [Visão geral do documento](#11-visão-geral-do-documento)
2. [Objetivo do sistema](#12-objetivo-do-sistema)
3. [Estrutura do documento](#13-estrutura-do-documento)
4. [Siglas e acrônimos](#14-siglas-e-acrônimos)
5. [Referências](#15-referências)
6. [Histórico de revisões](#16-histórico-de-revisões)

---

## 1.1 Visão geral do documento

Este documento descreve a arquitetura e o desenho detalhado do Sistema Web de Feedback e Gestão de Competências, chamado de Trilha no protótipo. Ele é a 2ª etapa do trabalho da disciplina Domínios de Software (INF0296, 2026/2) e parte dos requisitos, dos casos de uso, do modelo de domínio e dos protótipos de tela produzidos na 1ª etapa.

A descrição é feita em quatro níveis, no modelo C4 adaptado: contexto (N1), containers (N2), componentes (N3) e código (N4). Cada nível usa os diagramas e esquemas pedidos no enunciado, e cada item recebe um identificador único, como `DImp-01` ou `DCmp-03`, para que qualquer parte do documento possa citar outra sem depender de número de figura.

O documento é feito pelo grupo em um repositório no GitHub, com uma branch e um pull request por item. Cada item tem uma autora ou um autor e uma pessoa revisora diferente, e a tabela **artefato, autor e revisor** fica no fim do documento ([Autoria e Revisão](../Autoria_e_Revisao.md)).

**Como ler.** Quem quer entender o sistema lê a seção 1.2 e depois a seção 5, do nível N1 ao N4. Quem quer saber por que a tecnologia foi escolhida lê a seção 3 e as [decisões arquiteturais](../Decisoes_Arquiteturais.md). Quem quer conferir se um requisito foi atendido parte da matriz de rastreabilidade da arquitetura, que entra no documento na issue #106.

## 1.2 Objetivo do sistema

O sistema cobre o ciclo completo do feedback dentro de uma organização. Ele permite registrar fatos e feedbacks (formais e informais, positivos e construtivos), coletar avaliações de gestor, pares, equipe e autoavaliação (inclusive 360°), proteger a identidade de quem avalia, acompanhar planos de ação e metas de desenvolvimento, guardar o histórico de cada pessoa e analisar os resultados com gráficos e tendências ([Documento Visão](../../especificacao/Documento_Visao.md), seção 1.2).

**O problema.** Nas organizações ouvidas no levantamento, o feedback e a avaliação de desempenho são feitos de forma manual ou informal, com papel, planilha, mensagem de aplicativo ou conversa. Isso gera informação perdida, falta de controle sobre se a pessoa melhorou e nenhuma proteção a quem avalia, que depende da discrição do gestor (Documento Visão, seção 2.2).

**O que o sistema entrega.** Os objetivos do produto, resumidos do Documento Visão (seção 4.1), são:

- fazer o feedback acontecer e ficar registrado, sem depender da memória do gestor;
- basear todo feedback em fatos e comportamentos observados (RN-001);
- permitir saber se a pessoa melhorou, por meio de plano de ação com prazo e acompanhamento;
- proteger quem avalia, com os modos identificado, confidencial e anônimo e um número mínimo de respondentes (RN-004, RN-005);
- mostrar a evolução por competência para o colaborador, o gestor e o RH;
- apoiar o desenvolvimento das pessoas, e não a punição (RN-007, RN-008);
- cumprir a LGPD e as normas de acessibilidade desde a primeira versão.

**Limites.** O sistema não é canal de denúncia (RN-009) e não decide promoção, salário ou desligamento (RN-007). Nesta versão, não há aplicativo móvel nativo nem integração com sistemas externos. Há uma instalação por organização (RN-010).

**Base de requisitos.** A [Lista Geral de Requisitos](../../analise/Lista_Geral_Requisitos.md) reúne 117 requisitos: 65 funcionais (RF), 36 não funcionais (RNF) e 16 regras de negócio (RN). A arquitetura deste documento é a resposta a essa lista, e a decisão de cada mecanismo está registrada nas decisões arquiteturais (ADR-01 a ADR-14).

**Estilo arquitetural.** O sistema é uma aplicação web composta por uma interface de página única (SPA) e uma API REST, com back-end monolítico modular em camadas ([ADR-01](../Decisoes_Arquiteturais.md)). A justificativa e a stack completa estão na seção 3.

## 1.3 Estrutura do documento

**Tabela 1 – Estrutura do documento.** Lista cada seção, o que ela contém e onde está o arquivo-fonte. As pastas ainda sem arquivo recebem os artefatos conforme as issues forem concluídas.

| Seção do PDF | Conteúdo | Arquivo-fonte | Issue |
|---|---|---|---|
| 1 | Introdução (este arquivo): visão geral, objetivo do sistema, estrutura e siglas | [Introducao.md](Introducao.md) | #81 |
| 2 | Partes interessadas (stakeholders), suas preocupações e a matriz de rastreabilidade | [2-stakeholders](../2-stakeholders/) | #82, #106 |
| 3 | Requisitos não funcionais pela ISO/IEC 25010 e mecanismos arquiteturais | [3-rnf-mecanismos](../3-rnf-mecanismos/README.md) e [Decisões arquiteturais](../Decisoes_Arquiteturais.md) | #83, #80 |
| 4.1 | Browser, servidor web, servidor de aplicação e HTTP | [Browser_Servidor_HTTP.md](../4-ambiente-web/Browser_Servidor_HTTP.md) | #84 |
| 4.2 | Ciclo completo de uma requisição e formas de invocação | [Ciclo_Requisicao.md](../4-ambiente-web/Ciclo_Requisicao.md) | #85 |
| 4.3 | Sessão e manutenção de estado | [4-ambiente-web](../4-ambiente-web/) | #86 |
| 5, N1 | Contexto: diagrama de implantação, processos de negócio TO-BE e casos de uso | [n1-contexto](../5-modelagem/n1-contexto/) | #87, #88, #89 |
| 5, N2 | Containers: diagrama de pacotes, casos de uso completos e protótipos de IHC | [n2-containers](../5-modelagem/n2-containers/), [Casos de uso completos](../../modelagem/casos-de-uso/Casos_de_Uso_Completos.md) e [telas](../../prototipacao/telas/) | #90 a #96 |
| 5, N3 | Componentes: diagramas de componentes, ECBD e diagramas de sequência entre componentes | [n3-componentes](../5-modelagem/n3-componentes/) | #97 a #101 |
| 5, N4 | Código: EOBD, diagramas de classes, sequência de operações e contratos de operação | [n4-codigo](../5-modelagem/n4-codigo/) | #102 a #105 |
| Referências | Lista consolidada de referências, antes dos apêndices | [Referencias.md](../../entrega/Referencias.md) | #107 |
| Apêndice II | Prompts de inteligência artificial | [Apendice_II_Prompts_IA.md](../../entrega/apendices/Apendice_II_Prompts_IA.md) | #107 |
| Apêndice III | Reuniões, comunicações e acompanhamento da equipe | [Apendice_III_Reunioes_e_Comunicacoes.md](../../entrega/apendices/Apendice_III_Reunioes_e_Comunicacoes.md) | #108 |
| Final | Tabela artefato, autor e revisor | [Autoria_e_Revisao.md](../Autoria_e_Revisao.md) | #78 |

O [guia de padrões](../Padroes.md) (#79) define a estrutura de pastas, os identificadores, o cabeçalho de cada arquivo, o estilo dos diagramas e o fluxo de trabalho. Ele orienta a escrita do documento e não entra no PDF.

**Tabela 2 – Identificadores dos itens da seção 5.** Cada prefixo corresponde a um tipo de item, e o número identifica o item de forma permanente.

| Prefixo | Item | Nível C4 |
|---|---|---|
| `DImp` | Diagrama de implantação com atores | N1 |
| `DPN` | Diagrama de processo de negócio TO-BE | N1 |
| `DCdu` | Diagrama de casos de uso | N1 |
| `DPac` | Diagrama de pacotes | N2 |
| `UC` | Caso de uso completo (UC-01 a UC-31, mantidos da 1ª etapa) | N2 |
| `PIhc` | Protótipo de IHC por caso de uso | N2 |
| `DCmp` | Diagrama de componentes | N3 |
| `DCD` e `DDC` | Diagrama conceitual e dicionário de dados do ECBD, por pacote | N3 |
| `DSeq` | Diagrama de sequência | N3 e N4 |
| `EOBD` | Esquema operacional de banco de dados | N4 |
| `DCla` | Diagrama de classes de um componente | N4 |
| `CTR` | Contrato de operação | N4 |

Os identificadores já usados na 1ª etapa continuam valendo: `RF`, `RNF`, `RN`, `UC`, `T` (telas), `DS`, `M` e, nesta etapa, `ADR`. A faixa de numeração de cada prefixo está na Tabela 1 do [guia de padrões](../Padroes.md#2-identificadores).

## 1.4 Siglas e acrônimos

**Tabela 3 – Siglas e acrônimos usados no documento.** Lista, em ordem alfabética, o significado de cada sigla.

| Sigla | Significado |
|---|---|
| ADR | *Architecture Decision Record*: registro de decisão arquitetural (ADR-01 a ADR-14) |
| ANPD | Autoridade Nacional de Proteção de Dados |
| API | *Application Programming Interface*: interface de programação da aplicação |
| BPMN | *Business Process Model and Notation*: notação de processos de negócio |
| C4 | Modelo de descrição de arquitetura em quatro níveis: contexto, containers, componentes e código |
| CTR | Contrato de operação |
| DCD | Diagrama conceitual do ECBD (diagrama de classes conceitual ou MER) |
| DCdu | Diagrama de casos de uso |
| DCla | Diagrama de classes |
| DCmp | Diagrama de componentes |
| DDC | Dicionário de dados do ECBD |
| DImp | Diagrama de implantação |
| DPac | Diagrama de pacotes |
| DPN | Diagrama de processo de negócio |
| DSeq | Diagrama de sequência |
| ECBD | Esquema conceitual de banco de dados |
| EOBD | Esquema operacional de banco de dados |
| ER / MER | Entidade-relacionamento / Modelo entidade-relacionamento |
| HTTP | *Hypertext Transfer Protocol* |
| HTTPS | HTTP sobre TLS |
| IHC | Interação humano-computador |
| ISO/IEC 25010 | Norma de modelo de qualidade de produto de software |
| LGPD | Lei Geral de Proteção de Dados Pessoais (Lei nº 13.709/2018) |
| N1 a N4 | Níveis do C4 adaptado: contexto, containers, componentes e código |
| PIhc | Protótipo de IHC |
| PO | *Product Owner* (a professora Adriana Silveira Souza) |
| REST | *Representational State Transfer*: estilo de API sobre HTTP |
| RF | Requisito funcional |
| RH | Recursos humanos |
| RN | Regra de negócio |
| RNF | Requisito não funcional |
| SGBD | Sistema gerenciador de banco de dados |
| SPA | *Single-Page Application*: aplicação web de página única |
| T-xx | Identificador de tela do protótipo no Figma |
| TLS | *Transport Layer Security* |
| UC | Caso de uso (*Use Case*) |
| UML | *Unified Modeling Language* |
| WCAG | *Web Content Accessibility Guidelines* |

## 1.5 Referências

- LARMAN, C. *Utilizando UML e Padrões: uma introdução à análise e ao projeto orientados a objetos e ao desenvolvimento iterativo*. 3. ed. Porto Alegre: Bookman, 2007. Cap. 7 (Documento Visão) e cap. 11 (contratos de operação).
- BROWN, S. [The C4 model for visualising software architecture](https://c4model.com/). Níveis de contexto, containers, componentes e código.

**Fontes internas do projeto**

- [Documento Visão](../../especificacao/Documento_Visao.md) (#46): objetivo, escopo e limites do sistema.
- [Lista Geral de Requisitos](../../analise/Lista_Geral_Requisitos.md) (#45): base dos 117 requisitos.
- [Decisões arquiteturais](../Decisoes_Arquiteturais.md) (#80) e [guia de padrões](../Padroes.md) (#79).
- [Planejamento e tabela de autoria e revisão](../Autoria_e_Revisao.md) (#78).

A lista consolidada do projeto está em [Referências](../../entrega/Referencias.md).

## 1.6 Histórico de revisões

| Versão | Data | Autor(a) | Alteração |
|---|---|---|---|
| 1.0 | 08/12/2026 | Ana Luísa Pereira dos Santos | Versão inicial: visão geral, objetivo do sistema, estrutura do documento com links e siglas (issue #81) |
