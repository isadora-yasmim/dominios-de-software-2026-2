# DCla – Diagramas de classes dos componentes do frontend

**Projeto:** Sistema Web de Feedback e Gestão de Competências (Trilha) · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Versão:** 1.0 · **Data:** 08/12/2026 · **Issue:** #103 · **Autora:** Isadora Yasmim da Silva · **Revisora:** Ana Luísa Pereira dos Santos

| Item | Descrição |
|---|---|
| Tipo e natureza | Diagramas UML 2.5 de classes de projeto da SPA (React + TypeScript), descritivos, um por pacote dos DCmp-11 a DCmp-19 |
| Propósito | Mostrar os componentes de tela, os *hooks* de acesso à API, os tipos trocados com a API e as propriedades e operações de cada componente do frontend |
| Público-alvo | Equipe de desenvolvimento (frontend), autores dos DSeq (#100, #101) e da matriz da arquitetura (#106) |
| Uso no documento final | Seção 5 – N4 (Código) |
| Identificadores | `DCla-21` a `DCla-29` (o backend usa `DCla-01` a `DCla-20`, em [DCla_Backend.md](DCla_Backend.md)) |

---

## Sumário

1. [Como ler](#como-ler)
2. [DCla-21 – `nucleo`](#dcla-21--núcleo)
3. [DCla-22 – `componentes`](#dcla-22--componentes-visuais)
4. [DCla-23 – `acesso`](#dcla-23--acesso)
5. [DCla-24 – `administracao`](#dcla-24--administração)
6. [DCla-25 – `feedback`](#dcla-25--feedback)
7. [DCla-26 – `avaliacao`](#dcla-26--avaliação)
8. [DCla-27 – `desenvolvimento`](#dcla-27--desenvolvimento)
9. [DCla-28 – `paineis`](#dcla-28--painéis)
10. [DCla-29 – `privacidade`](#dcla-29--privacidade)
11. [Verificação de consistência](#verificação-de-consistência)
12. [Decisões e observações](#decisões-e-observações)
13. [Referências](#referências)
14. [Histórico de revisões](#histórico-de-revisões)

---

## Como ler

A SPA é escrita em TypeScript com componentes funcionais do React (ADR-02). Como TypeScript não tem classes em todos esses elementos, os diagramas usam a notação de classes da UML com estereótipos que dizem o que cada elemento é no código.

**Tabela 1 – Convenções dos DCla do frontend.**

| Elemento | Como ler |
|---|---|
| `«componente»` | Componente React. Atributos públicos (`+`) são as propriedades (*props*); privados (`-`), o estado interno; operações são os tratadores de eventos |
| `«hook»` | Função `use...` que encapsula as chamadas de uma API do backend pelo `ClienteApi`. As telas não chamam o `ClienteApi` diretamente quando há *hook* da área |
| `«tipo»` | Tipo TypeScript. Os tipos de resposta (`...Response`) são gerados do contrato OpenAPI 3 da API (ADR-01) e têm os mesmos nomes dos DTOs dos DCla-01 a DCla-18; os de formulário (`...Form`) são locais |
| `«módulo»` | Arquivo que exporta as rotas da área (`Rotas<Area>`); o atributo sublinhado é estático |
| `«serviço»`, `«store»` | Objeto único do `nucleo` (cliente HTTP, roteador) e estado em memória da sessão |
| `«confidencial»` | Trata conteúdo de resposta anônima ou confidencial (ADR-10), com a cor da Tabela 3 do guia de padrões |
| Dependência tracejada | Uso; o rótulo para `ClienteApi` diz qual API do backend (componente "API de ..." do DCmp) é chamada |
| Elementos de outros pacotes | Aparecem com o ID do DCla de origem, só como contexto |

As regras do DCmp do frontend valem aqui: só o `nucleo` chama a API, uma área não usa outra (a navegação passa pelo `Roteador`), nenhum dado de feedback ou de avaliação fica no armazenamento do navegador e a tela não decide acesso (ADR-02, ADR-08, ADR-09).

---

## DCla-21 – Núcleo

| Campo | Valor |
|---|---|
| Identificador | `DCla-21` |
| Título | Núcleo |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar as classes do cliente HTTP, da sessão em memória, do roteamento com guarda por perfil, do leiaute e da central de notificações |
| Público-alvo | Equipe de desenvolvimento (frontend) e autores dos DSeq |
| Autora | Isadora Yasmim da Silva |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | DCmp-11; RF-003, RF-040; RNF-006, RNF-012, RNF-021; UC-31; T-47; ADR-01, ADR-02, ADR-08, ADR-09; DCla-01, DCla-18, DCla-20 |
| Fonte | [`DCla_Frontend.puml`](DCla_Frontend.puml), diagrama `DCla-21_Nucleo` |
| Versão | 1.0 (08/12/2026) |

**Figura 1 – Núcleo (DCla-21).**

![DCla-21 – Núcleo](img/DCla-21_Nucleo.png)

Fonte: elaborado pelo grupo (2026), com base no DCmp-11 e nos ADR-02 e ADR-08.

**Tabela 2 – Classes do DCla-21.**

| Classe | Estereótipo | Componente do DCmp-11 | Responsabilidade |
|---|---|---|---|
| `ClienteApi` | serviço | `ClienteApi` | Chamadas HTTPS a `/api/v1` com o cookie de sessão e o cabeçalho `X-XSRF-TOKEN`; converte *Problem Details* em `ErroApi`; avisa a sessão ao receber 401 |
| `ErroApi` | tipo | `ClienteApi` | Erro mostrado na tela, com mensagens por campo (RNF-021) |
| `SessaoUsuario`, `UsuarioSessao` | store, tipo | `SessaoUsuario` | Usuário, perfis acumulados e segundo fator, só em memória; guarda a rota de volta quando a sessão expira (RNF-006) |
| `Roteador`, `DefinicaoRota` | serviço, tipo | `Roteador` | Registro das rotas das áreas, carga sob demanda e guarda por perfil, só por usabilidade (ADR-09) |
| `LeiauteAplicacao` | componente | `LeiauteAplicacao` | Cabeçalho, menu por perfil e links fixos (T-04, T-45) |
| `CentralNotificacoes` | componente | `CentralNotificacoes` | Lista e marca notificações (T-47) pela API de notificação (DCla-18) |

---

## DCla-22 – Componentes visuais

| Campo | Valor |
|---|---|
| Identificador | `DCla-22` |
| Título | Componentes visuais |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar as propriedades tipadas dos componentes visuais reutilizados pelas telas |
| Público-alvo | Equipe de desenvolvimento (frontend) |
| Autora | Isadora Yasmim da Silva |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | DCmp-12; RNF-012, RNF-015, RNF-016, RNF-018 a RNF-022, RNF-024, RNF-027; ADR-02 |
| Fonte | [`DCla_Frontend.puml`](DCla_Frontend.puml), diagrama `DCla-22_Componentes` |
| Versão | 1.0 (08/12/2026) |

**Figura 2 – Componentes visuais (DCla-22).**

![DCla-22 – Componentes visuais](img/DCla-22_Componentes.png)

Fonte: elaborado pelo grupo (2026), com base no DCmp-12.

Os oito grupos do DCmp-12, com as propriedades que garantem os requisitos de acessibilidade: rótulo visível e erro ligado ao campo em `CampoFormulario` (RNF-021, RNF-022), cor com ícone e texto em `MensagensEStatus` (RNF-019), resumo textual e tabela em `GraficoComTabela` (RNF-020), confirmação em `DialogoConfirmacao` (RNF-015) e situação do rascunho em `IndicadorSalvamento` (RNF-012). `TipoMensagem` é a única enumeração própria do pacote.

---

## DCla-23 – Acesso

| Campo | Valor |
|---|---|
| Identificador | `DCla-23` |
| Título | Acesso |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar as classes do login, do segundo fator e da declaração de acessibilidade |
| Público-alvo | Equipe de desenvolvimento (frontend) e autores dos DSeq (#101) |
| Autora | Isadora Yasmim da Silva |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | DCmp-13; RF-064, RF-065; RNF-006; RN-009; T-01, T-02, T-03, T-45; ADR-07; DCla-01 |
| Fonte | [`DCla_Frontend.puml`](DCla_Frontend.puml), diagrama `DCla-23_Acesso` |
| Versão | 1.0 (08/12/2026) |

**Figura 3 – Acesso (DCla-23).**

![DCla-23 – Acesso](img/DCla-23_Acesso.png)

Fonte: elaborado pelo grupo (2026), com base no DCmp-13.

`useAutenticacao` chama os endpoints do `AuthController` (DCla-01) e, depois do login, faz a `SessaoUsuario` carregar a sessão. Se `ResultadoLogin.exigeSegundoFator`, a tela leva à `VerificacaoDuasEtapas`, que aceita também código de recuperação (ADR-07).

---

## DCla-24 – Administração

| Campo | Valor |
|---|---|
| Identificador | `DCla-24` |
| Título | Administração |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar as classes de pessoas e estrutura, importação, competências e questionários |
| Público-alvo | Equipe de desenvolvimento (frontend) |
| Autora | Isadora Yasmim da Silva |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | DCmp-14; UC-01 a UC-05; PIhc-01 a PIhc-05; T-37, T-44, T-52, T-53, T-63; DCla-01, DCla-03 |
| Fonte | [`DCla_Frontend.puml`](DCla_Frontend.puml), diagrama `DCla-24_Administracao` |
| Versão | 1.0 (08/12/2026) |

**Figura 4 – Administração (DCla-24).**

![DCla-24 – Administração](img/DCla-24_Administracao.png)

Fonte: elaborado pelo grupo (2026), com base no DCmp-14.

Dois *hooks*, um por API: `useOrganizacaoApi` (DCla-01) e `useCompetenciasApi` (DCla-03). `RelatorioImportacao` espelha o `ImportacaoResponse`, com as linhas rejeitadas da planilha (UC-02).

---

## DCla-25 – Feedback

| Campo | Valor |
|---|---|
| Identificador | `DCla-25` |
| Título | Feedback |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar as classes de fatos, formulário de feedback, pedidos, recebidos e enviados e sessões |
| Público-alvo | Equipe de desenvolvimento (frontend) e autores dos DSeq (#100, #104) |
| Autora | Isadora Yasmim da Silva |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | DCmp-15; UC-06 a UC-12; PIhc-06 a PIhc-12; RF-019; RNF-012, RNF-013, RNF-024; ADR-02, ADR-10; DCla-05 |
| Fonte | [`DCla_Frontend.puml`](DCla_Frontend.puml), diagrama `DCla-25_Feedback` |
| Versão | 1.0 (08/12/2026) |

**Figura 5 – Feedback (DCla-25).**

![DCla-25 – Feedback](img/DCla-25_Feedback.png)

Fonte: elaborado pelo grupo (2026), com base no DCmp-15.

`FormularioFeedback` mantém o `FeedbackForm` em memória e, a cada campo alterado, chama `useRascunhoFeedback.salvarCampo` (rascunho no servidor, RNF-012). O envio chama `registrarFeedback` do DCla-05. Depois do envio (T-13), `criarPlanoDeAcao` navega pelo `Roteador` até a T-20, passando o `feedbackId`, sem usar a área `desenvolvimento` diretamente.

---

## DCla-26 – Avaliação

| Campo | Valor |
|---|---|
| Identificador | `DCla-26` |
| Título | Avaliação |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar as classes de planejamento, acompanhamento, resposta, moderação e resultado do ciclo |
| Público-alvo | Equipe de desenvolvimento (frontend) e autores dos DSeq (#100, #104) |
| Autora | Isadora Yasmim da Silva |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | DCmp-16; UC-13 a UC-17; PIhc-13 a PIhc-17; RN-005; RNF-012; ADR-10; DCla-08 |
| Fonte | [`DCla_Frontend.puml`](DCla_Frontend.puml), diagrama `DCla-26_Avaliacao` |
| Versão | 1.0 (08/12/2026) |

**Figura 6 – Avaliação (DCla-26).**

![DCla-26 – Avaliação](img/DCla-26_Avaliacao.png)

Fonte: elaborado pelo grupo (2026), com base no DCmp-16 e no ADR-10.

`RespostaDeAvaliacao` e `useRascunhoResposta` são `«confidencial»`: o rascunho vai ao servidor preso ao convite e o envio chama `responderAvaliacao` (DCla-08). Nenhum dos dois guarda a resposta no navegador nem registra no console o identificador do convite com o conteúdo (ADR-10, item 3). `ResultadoDoCiclo` só exibe o `ResultadoResponse` consolidado.

---

## DCla-27 – Desenvolvimento

| Campo | Valor |
|---|---|
| Identificador | `DCla-27` |
| Título | Desenvolvimento |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar as classes de planos de ação, metas e check-ins |
| Público-alvo | Equipe de desenvolvimento (frontend) |
| Autora | Isadora Yasmim da Silva |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | DCmp-17; UC-18 a UC-21; PIhc-18 a PIhc-21; RN-006; DCla-11 |
| Fonte | [`DCla_Frontend.puml`](DCla_Frontend.puml), diagrama `DCla-27_Desenvolvimento` |
| Versão | 1.0 (08/12/2026) |

**Figura 7 – Desenvolvimento (DCla-27).**

![DCla-27 – Desenvolvimento](img/DCla-27_Desenvolvimento.png)

Fonte: elaborado pelo grupo (2026), com base no DCmp-17.

`PlanoAcaoForm` leva só o `feedbackId` de origem; quem participa do plano é decidido pela API (RN-006, DCla-13), e a tela não pede nem mostra o emissor quando o feedback é confidencial.

---

## DCla-28 – Painéis

| Campo | Valor |
|---|---|
| Identificador | `DCla-28` |
| Título | Painéis |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar as classes dos painéis, do histórico e da exportação |
| Público-alvo | Equipe de desenvolvimento (frontend) |
| Autora | Isadora Yasmim da Silva |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | DCmp-18; UC-22 a UC-24; PIhc-22 a PIhc-24; RN-005; RNF-020; DCla-14, DCla-22 |
| Fonte | [`DCla_Frontend.puml`](DCla_Frontend.puml), diagrama `DCla-28_Paineis` |
| Versão | 1.0 (08/12/2026) |

**Figura 8 – Painéis (DCla-28).**

![DCla-28 – Painéis](img/DCla-28_Paineis.png)

Fonte: elaborado pelo grupo (2026), com base no DCmp-18.

Os painéis usam `GraficoComTabela` (DCla-22) com o tipo `SerieTendencia`, gerado do DTO de mesmo nome do DCla-14. O mínimo de respondentes é aplicado no backend; a tela só exibe o que recebe.

---

## DCla-29 – Privacidade

| Campo | Valor |
|---|---|
| Identificador | `DCla-29` |
| Título | Privacidade |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar as classes de aviso, direitos do titular, solicitações, incidentes e retenção |
| Público-alvo | Equipe de desenvolvimento (frontend) e Encarregado (DPO) |
| Autora | Isadora Yasmim da Silva |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | DCmp-19; UC-25 a UC-30; PIhc-25 a PIhc-30; RF-053 a RF-063; DCla-15 |
| Fonte | [`DCla_Frontend.puml`](DCla_Frontend.puml), diagrama `DCla-29_Privacidade` |
| Versão | 1.0 (08/12/2026) |

**Figura 9 – Privacidade (DCla-29).**

![DCla-29 – Privacidade](img/DCla-29_Privacidade.png)

Fonte: elaborado pelo grupo (2026), com base no DCmp-19.

Um *hook*, `usePrivacidadeApi`, chama os endpoints do `PrivacidadeController` (DCla-15). `MeusDados` envia o `SolicitacaoTitularForm`, que chega a `solicitarDireitoTitular`.

---

## Verificação de consistência

**Tabela 3 – Componentes do DCmp do frontend e classes dos DCla.**

| DCmp | Componentes | DCla |
|---|---|---|
| DCmp-11 | `ClienteApi`, `SessaoUsuario`, `Roteador`, `LeiauteAplicacao`, `CentralNotificacoes` | DCla-21 |
| DCmp-12 | Os oito grupos de componentes visuais | DCla-22 |
| DCmp-13 a DCmp-19 | `Rotas<Area>` e todos os componentes de tela de cada área, com os mesmos nomes | DCla-23 a DCla-29 |

Todo componente dos DCmp-11 a DCmp-19 tem classe com o mesmo nome (item j do checklist do Apêndice 2). As áreas chamam a API só por *hooks* que usam o `ClienteApi`, e as APIs indicadas nos rótulos são as da tabela "Interfaces consumidas da API do back-end" do DCmp do frontend.

---

## Decisões e observações

- **D-01 – Notação de classes para React.** Componentes funcionais e *hooks* não são classes em TypeScript. Foram modelados como classes UML com estereótipo, para que o nível N4 mostre propriedades, estado e operações de cada componente com a mesma notação do backend.
- **D-02 – *Hooks* por área.** O DCmp liga cada tela diretamente ao `ClienteApi`. O DCla põe entre eles um *hook* por API (`use...Api`), que concentra os caminhos e os tipos gerados do OpenAPI. A regra "só o `nucleo` chama a rede" continua valendo, porque o *hook* usa o `ClienteApi`.
- **D-03 – Tipos.** Os tipos `...Response` são gerados do OpenAPI e não são desenhados de novo quando já aparecem nos DCla do backend; só os formulários locais e os tipos usados na própria área estão nos diagramas.

---

## Referências

- OMG. [Unified Modeling Language (UML), versão 2.5.1](https://www.omg.org/spec/UML/2.5.1). 2017. Notação dos diagramas de classes.
- PLANTUML. [Guia de referência da linguagem](https://plantuml.com/guide).

**Fontes internas do projeto**

- [Guia de padrões da arquitetura](../../Padroes.md) (#79).
- [Decisões arquiteturais](../../Decisoes_Arquiteturais.md) (#80): ADR-01, ADR-02, ADR-08, ADR-09, ADR-10.
- [DCmp do frontend](../n3-componentes/DCmp_Frontend.md) (#98).
- [Protótipos de IHC](../n2-containers/PIhc_Prototipos_IHC.md) (#96).
- [DCla do backend](DCla_Backend.md) (#103).

**Uso de inteligência artificial**

- ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para redigir a primeira versão dos diagramas de classes DCla-01 a DCla-29 e de suas descrições a partir da issue #103, dos DCmp (#97, #98), do ECBD (#99), do EOBD (#102) e das decisões arquiteturais (#80). Questão: Apêndice II, Seção II.16 ([Apêndice II](../../../entrega/apendices/Apendice_II_Prompts_IA.md)).

A lista consolidada do projeto está em [Referências](../../../entrega/Referencias.md).

---

## Histórico de revisões

| Versão | Data | Autora | Alteração |
|---|---|---|---|
| 1.0 | 08/12/2026 | Isadora Yasmim da Silva | Versão inicial: DCla-21 a DCla-29 (issue #103) |
