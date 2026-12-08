# DCdu – Diagramas de casos de uso

**Projeto:** Sistema Web de Feedback e Gestão de Competências (Trilha) · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Versão:** 2.1 · **Data:** 08/12/2026 · **Issue:** #89 · **Autor:** Davi Augusto Ferreira de Carvalho · **Revisora:** Júlia de Souza Nascimento

| Item | Descrição |
|---|---|
| Tipo e natureza | Diagramas UML de casos de uso, descritivos, com os atores e os objetivos de usuário do sistema |
| Propósito | Apresentar no documento da arquitetura os diagramas de casos de uso da 1ª etapa (#47), revisados frente às decisões arquiteturais (#80), com os identificadores e o estilo do guia de padrões (#79) |
| Público-alvo | Docente/PO, equipe de desenvolvimento e autores dos casos de uso completos (#91 a #95) e dos DSeq (#100, #101) |
| Uso no documento final | Seção 5 – N1 (Contexto) |
| Identificadores | `DCdu-01` a `DCdu-08` |

---

## Sumário

1. [Como ler](#1-como-ler)
2. [DCdu-01 a DCdu-08](#dcdu-01--visão-geral-dos-casos-de-uso)
3. [Revisão frente às decisões arquiteturais](#3-revisão-frente-às-decisões-arquiteturais)
4. [Consistência com o DImp-01](#4-consistência-com-o-dimp-01)
5. [Decisões e observações](#5-decisões-e-observações)
6. [Referências](#6-referências)
7. [Histórico de revisões](#7-histórico-de-revisões)

---

## 1. Como ler

Os oito diagramas são os da 1ª etapa (#47, corrigidos em #55), agora identificados como DCdu-01 a DCdu-08. A descrição de cada ator, de cada caso de uso e das relações `include` e `extend`, a cobertura dos requisitos funcionais e o que ficou fora dos diagramas continuam no [diagrama de casos de uso da 1ª etapa](../../../modelagem/casos-de-uso/Diagrama_Casos_de_Uso.md), que agora mostra estas mesmas imagens. Este documento não repete essas tabelas: ele registra os identificadores e a revisão feita na 2ª etapa.

- O retângulo é a fronteira do sistema e os pacotes do DCdu-01 são as sete áreas de negócio. Elas não coincidem exatamente com os módulos do back-end: o DPac-02 (#90) separa as notificações em `notificacao` e coloca o UC-18 (check-in) em `desenvolvimento`.
- A seta vazada de Gestor para Colaborador é generalização: o Gestor pode fazer tudo o que o Colaborador faz.
- `<<include>>` é obrigatório (todo encerramento de ciclo consolida os resultados); `<<extend>>` é opcional (por exemplo, a moderação só acontece quando há resposta inadequada).
- O estereótipo `<<tempo>>` marca o Relógio do sistema, que dispara casos de uso sem uma pessoa como iniciadora.

---

## DCdu-01 – Visão geral dos casos de uso

| Campo | Valor |
|---|---|
| Identificador | `DCdu-01` |
| Título | Visão geral dos casos de uso |
| Nível C4 · seção do PDF | N1 – Contexto · seção 5 |
| Propósito | Todos os 7 atores e os 31 casos de uso, agrupados nas sete áreas do sistema |
| Público-alvo | Equipe de desenvolvimento, Docente/PO e autores dos casos de uso completos (#91 a #95) |
| Autor | Davi Augusto Ferreira de Carvalho |
| Revisora | Júlia de Souza Nascimento |
| Referências | UC-01 a UC-31; requisitos de cada caso de uso na [seção 4 do diagrama de casos de uso](../../../modelagem/casos-de-uso/Diagrama_Casos_de_Uso.md) |
| Fonte | [`DCdu_Casos_de_Uso.puml`](DCdu_Casos_de_Uso.puml), diagrama `DCdu-01_Visao_Geral` |
| Versão | 2.0 (08/12/2026) |

**Figura 1 – Visão geral dos casos de uso (DCdu-01).**

![DCdu-01 – Visão geral dos casos de uso](img/DCdu-01_Visao_Geral.png)

Fonte: elaborado pelo grupo (2026), a partir da Lista Geral de Requisitos (#45).

Mostra o sistema inteiro em um único diagrama: a fronteira, as sete áreas como pacotes, os atores e as relações `include` e `extend`. Serve de mapa para os outros sete diagramas.

---

## DCdu-02 – Organização e parâmetros

| Campo | Valor |
|---|---|
| Identificador | `DCdu-02` |
| Título | Organização e parâmetros |
| Nível C4 · seção do PDF | N1 – Contexto · seção 5 |
| Propósito | Cadastros, competências e questionários que o sistema precisa antes do primeiro feedback |
| Público-alvo | Equipe de desenvolvimento e Docente/PO |
| Autor | Davi Augusto Ferreira de Carvalho |
| Revisora | Júlia de Souza Nascimento |
| Referências | UC-01 a UC-05; requisitos de cada caso de uso na [seção 4 do diagrama de casos de uso](../../../modelagem/casos-de-uso/Diagrama_Casos_de_Uso.md) |
| Fonte | [`DCdu_Casos_de_Uso.puml`](DCdu_Casos_de_Uso.puml), diagrama `DCdu-02_Organizacao_e_Parametros` |
| Versão | 2.0 (08/12/2026) |

**Figura 2 – Organização e parâmetros (DCdu-02).**

![DCdu-02 – Organização e parâmetros](img/DCdu-02_Organizacao_e_Parametros.png)

Fonte: elaborado pelo grupo (2026), a partir da Lista Geral de Requisitos (#45).

RH e Administrador mantêm colaboradores, estrutura e competências dos cargos. O Gestor atribui competências específicas à sua equipe e, com o RH, mantém os questionários. A importação por planilha estende o cadastro manual.

---

## DCdu-03 – Feedback do dia a dia

| Campo | Valor |
|---|---|
| Identificador | `DCdu-03` |
| Título | Feedback do dia a dia |
| Nível C4 · seção do PDF | N1 – Contexto · seção 5 |
| Propósito | Registro de fatos e de feedbacks, pedido de feedback, réplica, sessão e avaliação da sessão |
| Público-alvo | Equipe de desenvolvimento e Docente/PO |
| Autor | Davi Augusto Ferreira de Carvalho |
| Revisora | Júlia de Souza Nascimento |
| Referências | UC-06 a UC-12; DPN-01; requisitos de cada caso de uso na [seção 4 do diagrama de casos de uso](../../../modelagem/casos-de-uso/Diagrama_Casos_de_Uso.md) |
| Fonte | [`DCdu_Casos_de_Uso.puml`](DCdu_Casos_de_Uso.puml), diagrama `DCdu-03_Feedback_do_Dia_a_Dia` |
| Versão | 2.0 (08/12/2026) |

**Figura 3 – Feedback do dia a dia (DCdu-03).**

![DCdu-03 – Feedback do dia a dia](img/DCdu-03_Feedback_do_Dia_a_Dia.png)

Fonte: elaborado pelo grupo (2026), a partir da Lista Geral de Requisitos (#45).

Todos os casos de uso são do Colaborador, e o Gestor os herda. O relato de colega, que só o Gestor registra, estende o registro de fato observado. O processo correspondente com o sistema é o DPN-01.

---

## DCdu-04 – Ciclo de avaliação formal

| Campo | Valor |
|---|---|
| Identificador | `DCdu-04` |
| Título | Ciclo de avaliação formal |
| Nível C4 · seção do PDF | N1 – Contexto · seção 5 |
| Propósito | Planejamento, respostas, acompanhamento, encerramento, consolidação e moderação do ciclo de avaliação |
| Público-alvo | Equipe de desenvolvimento e Docente/PO |
| Autor | Davi Augusto Ferreira de Carvalho |
| Revisora | Júlia de Souza Nascimento |
| Referências | UC-13 a UC-18; DPN-02; ADR-06, ADR-10; requisitos de cada caso de uso na [seção 4 do diagrama de casos de uso](../../../modelagem/casos-de-uso/Diagrama_Casos_de_Uso.md) |
| Fonte | [`DCdu_Casos_de_Uso.puml`](DCdu_Casos_de_Uso.puml), diagrama `DCdu-04_Ciclo_de_Avaliacao_Formal` |
| Versão | 2.0 (08/12/2026) |

**Figura 4 – Ciclo de avaliação formal (DCdu-04).**

![DCdu-04 – Ciclo de avaliação formal](img/DCdu-04_Ciclo_de_Avaliacao_Formal.png)

Fonte: elaborado pelo grupo (2026), a partir da Lista Geral de Requisitos (#45).

Gestor e RH planejam, acompanham e encerram o ciclo. O encerramento inclui a consolidação dos resultados, e a moderação do RH o estende. O Avaliador convidado responde à avaliação. O processo correspondente é o DPN-02.

---

## DCdu-05 – Plano de ação e metas

| Campo | Valor |
|---|---|
| Identificador | `DCdu-05` |
| Título | Plano de ação e metas |
| Nível C4 · seção do PDF | N1 – Contexto · seção 5 |
| Propósito | Plano de ação a partir de um feedback construtivo, acompanhamento do plano e metas de desenvolvimento |
| Público-alvo | Equipe de desenvolvimento e Docente/PO |
| Autor | Davi Augusto Ferreira de Carvalho |
| Revisora | Júlia de Souza Nascimento |
| Referências | UC-19 a UC-21, UC-08; DPN-03; requisitos de cada caso de uso na [seção 4 do diagrama de casos de uso](../../../modelagem/casos-de-uso/Diagrama_Casos_de_Uso.md) |
| Fonte | [`DCdu_Casos_de_Uso.puml`](DCdu_Casos_de_Uso.puml), diagrama `DCdu-05_Plano_de_Acao_e_Metas` |
| Versão | 2.0 (08/12/2026) |

**Figura 5 – Plano de ação e metas (DCdu-05).**

![DCdu-05 – Plano de ação e metas](img/DCdu-05_Plano_de_Acao_e_Metas.png)

Fonte: elaborado pelo grupo (2026), a partir da Lista Geral de Requisitos (#45).

O plano de ação estende o registro de feedback quando ele é construtivo. O UC-08 aparece em destaque só para mostrar esse ponto de extensão (ver a legenda). O processo correspondente é o DPN-03.

---

## DCdu-06 – Histórico e análise

| Campo | Valor |
|---|---|
| Identificador | `DCdu-06` |
| Título | Histórico e análise |
| Nível C4 · seção do PDF | N1 – Contexto · seção 5 |
| Propósito | Painel individual, painéis da equipe e da organização e exportação do histórico |
| Público-alvo | Equipe de desenvolvimento e Docente/PO |
| Autor | Davi Augusto Ferreira de Carvalho |
| Revisora | Júlia de Souza Nascimento |
| Referências | UC-22 a UC-24; requisitos de cada caso de uso na [seção 4 do diagrama de casos de uso](../../../modelagem/casos-de-uso/Diagrama_Casos_de_Uso.md) |
| Fonte | [`DCdu_Casos_de_Uso.puml`](DCdu_Casos_de_Uso.puml), diagrama `DCdu-06_Historico_e_Analise` |
| Versão | 2.0 (08/12/2026) |

**Figura 6 – Histórico e análise (DCdu-06).**

![DCdu-06 – Histórico e análise](img/DCdu-06_Historico_e_Analise.png)

Fonte: elaborado pelo grupo (2026), a partir da Lista Geral de Requisitos (#45).

O Colaborador consulta o próprio painel, Gestor e RH consultam os painéis da equipe e da organização e o RH exporta o histórico de um colaborador.

---

## DCdu-07 – Privacidade (LGPD)

| Campo | Valor |
|---|---|
| Identificador | `DCdu-07` |
| Título | Privacidade (LGPD) |
| Nível C4 · seção do PDF | N1 – Contexto · seção 5 |
| Propósito | Direitos do titular, consentimentos, configuração de privacidade e retenção e incidentes de segurança |
| Público-alvo | Equipe de desenvolvimento e Docente/PO |
| Autor | Davi Augusto Ferreira de Carvalho |
| Revisora | Júlia de Souza Nascimento |
| Referências | UC-25 a UC-29; DPN-04; requisitos de cada caso de uso na [seção 4 do diagrama de casos de uso](../../../modelagem/casos-de-uso/Diagrama_Casos_de_Uso.md) |
| Fonte | [`DCdu_Casos_de_Uso.puml`](DCdu_Casos_de_Uso.puml), diagrama `DCdu-07_Privacidade_LGPD` |
| Versão | 2.0 (08/12/2026) |

**Figura 7 – Privacidade (LGPD) (DCdu-07).**

![DCdu-07 – Privacidade (LGPD)](img/DCdu-07_Privacidade_LGPD.png)

Fonte: elaborado pelo grupo (2026), a partir da Lista Geral de Requisitos (#45).

O Colaborador exerce seus direitos de titular e gerencia consentimentos. O Encarregado de dados (DPO) e o RH tratam as solicitações, o Administrador configura privacidade e retenção e o DPO registra incidentes. O processo dos direitos do titular é o DPN-04.

---

## DCdu-08 – Rotinas automáticas

| Campo | Valor |
|---|---|
| Identificador | `DCdu-08` |
| Título | Rotinas automáticas |
| Nível C4 · seção do PDF | N1 – Contexto · seção 5 |
| Propósito | Casos de uso disparados pelo tempo, sem uma pessoa como iniciadora |
| Público-alvo | Equipe de desenvolvimento e Docente/PO |
| Autor | Davi Augusto Ferreira de Carvalho |
| Revisora | Júlia de Souza Nascimento |
| Referências | UC-30, UC-31; ADR-06; requisitos de cada caso de uso na [seção 4 do diagrama de casos de uso](../../../modelagem/casos-de-uso/Diagrama_Casos_de_Uso.md) |
| Fonte | [`DCdu_Casos_de_Uso.puml`](DCdu_Casos_de_Uso.puml), diagrama `DCdu-08_Rotinas_Automaticas` |
| Versão | 2.0 (08/12/2026) |

**Figura 8 – Rotinas automáticas (DCdu-08).**

![DCdu-08 – Rotinas automáticas](img/DCdu-08_Rotinas_Automaticas.png)

Fonte: elaborado pelo grupo (2026), a partir da Lista Geral de Requisitos (#45).

O Relógio do sistema aplica a política de retenção e envia lembretes e notificações. As duas rotinas rodam no agendador do servidor de aplicação (ADR-06, DImp-01).

---

## 3. Revisão frente às decisões arquiteturais

**Tabela 1 – Efeito de cada decisão arquitetural (#80) nos casos de uso.** Resultado do item "revisar se algum caso de uso mudou com as decisões de #80".

| Decisão | Efeito nos casos de uso |
|---|---|
| ADR-01 a ADR-05 (estilo, SPA, Nginx, Spring Boot, PostgreSQL) | Nenhum. São decisões técnicas. As sete áreas dos diagramas partem dos módulos propostos no ADR-01; a lista definitiva de módulos é a do DPac-02 (#90) |
| ADR-06 (notificações e rotinas automáticas) | **Divergência de texto, sem mudança nos diagramas.** O ADR-06 diz que as rotinas automáticas "abrem e encerram ciclos e consolidam resultados". Nos casos de uso, o encerramento é feito pelo Gestor ou pelo RH (UC-15) e inclui a consolidação (UC-16); só a abertura na data planejada é automática (extensão do UC-13 completo). O DPN-02 também mostra o encerramento feito por uma pessoa. Os diagramas foram mantidos, e o texto do ADR-06 deve ser ajustado (seção 5) |
| ADR-07 e ADR-08 (autenticação com TOTP e sessão) | Nenhum. Login, segundo fator, códigos de recuperação e redefinição de senha são passos para chegar aos objetivos, e não objetivos: continuam fora dos diagramas, como pré-condição de todos os casos de uso (seção 8 do diagrama da 1ª etapa) |
| ADR-09 (autorização por perfil e escopo) | Nenhum. Os perfis do ADR-09 são os atores dos diagramas |
| ADR-10 (confidencialidade e anonimato) | **Ponto em aberto.** O ADR-10 cria um serviço próprio para o RH consultar a identidade do emissor de um feedback confidencial (RN-004, RNF-003), e o ADR-12 prevê um DSeq para essa consulta. Nenhum dos 31 casos de uso tem essa consulta como objetivo (seção 5) |
| ADR-11 (criptografia) | Nenhum |
| ADR-12 (trilha de auditoria) | Nenhum caso de uso novo. A verificação diária da cadeia de *hash* é um mecanismo técnico (RNF-005); o alerta ao administrador sai como notificação (UC-31) |
| ADR-13 (sistemas externos) | Nenhum. O canal de denúncias continua fora da fronteira, só como atalho da interface (RF-064, RN-009). O serviço de e-mail é um meio de entrega do UC-31 e aparece no DImp-01 |
| ADR-14 (hospedagem) | Nenhum |

---

## 4. Consistência com o DImp-01

**Tabela 2 – Atores do DCdu e do DImp-01** (item h do checklist de consistência do Apêndice 2 do enunciado: toda persona do DImp aparece em algum DCdu e vice-versa).

| Ator | DCdu | DImp-01 |
|---|---|---|
| Colaborador | DCdu-01, 02, 03, 04, 05, 06, 07 | Usa o navegador |
| Gestor | DCdu-01, 02, 03, 04, 05, 06 | Usa o navegador |
| Avaliador convidado | DCdu-01, 04 | Usa o navegador |
| RH | DCdu-01, 02, 04, 06, 07 | Usa o navegador |
| Administrador | DCdu-01, 02, 07 | Usa o navegador |
| Encarregado de dados (DPO) | DCdu-01, 07 | Usa o navegador |
| Relógio do sistema | DCdu-01, 08 | Dispara as rotinas no servidor de aplicação |

Os sete atores aparecem nos dois artefatos, com os mesmos nomes. A diretoria não é ator em nenhum dos dois (decisão da seção 2 do diagrama da 1ª etapa).

---

## 5. Decisões e observações

- **Fonte única.** O `.puml` da 1ª etapa foi movido para esta pasta (`DCdu_Casos_de_Uso.puml`), e as imagens antigas foram apagadas. O [diagrama de casos de uso da 1ª etapa](../../../modelagem/casos-de-uso/Diagrama_Casos_de_Uso.md) continua no mesmo lugar, porque 17 documentos apontam para ele, e agora mostra as imagens desta pasta.
- **Gestor e UC-19.** A issue citava figuras com a associação antiga Gestor → UC-19. Ela já tinha sido corrigida na revisão da 1ª etapa (#55): o UC-19 é ligado ao Colaborador, e o Gestor o herda.
- **Estilo.** Os diagramas usam o estilo comum (`templates/estilo.puml`), sem `title` e com o identificador no rodapé. A cor do UC-08 no DCdu-05 foi acrescentada à Tabela 3 do guia de padrões.
- **ADR-06.** Fica para a autora do ADR-06 ajustar o texto para "abrem os ciclos na data planejada e enviam lembretes e notificações; o encerramento é feito no UC-15, que inclui a consolidação".
- **Consulta da identidade confidencial (ADR-10).** Fica registrado como ponto em aberto para o grupo decidir: criar um caso de uso próprio do RH (o próximo número livre é UC-32) ou tratar a consulta como passo de um caso de uso existente. A decisão afeta os casos de uso completos (#91 a #95) e o DSeq dessa consulta.

---

## 6. Referências

**Fontes internas do projeto**

- [Diagrama de casos de uso da 1ª etapa](../../../modelagem/casos-de-uso/Diagrama_Casos_de_Uso.md) (#47, #55): atores, casos de uso, relações e cobertura dos requisitos.
- [Decisões arquiteturais](../../Decisoes_Arquiteturais.md) (#80) e [guia de padrões](../../Padroes.md) (#79).
- [DImp-01](DImp-01_Implantacao.md) (#87) e [DPN-01 a DPN-04](DPN_Processos_TO_BE.md) (#88).
- [Lista Geral de Requisitos](../../../analise/Lista_Geral_Requisitos.md) (#45).

**Uso de inteligência artificial**

- ANTHROPIC. Claude (modelo Claude Opus 5.5). Disponível em: https://claude.ai. Acesso em: 08 dez. 2026. Usado para revisar os diagramas de casos de uso frente às decisões arquiteturais e para redigir este documento e a adaptação do `.puml` ao guia de padrões, a partir da issue #89. Questão: Apêndice II, Seção II.7 ([Apêndice II](../../../entrega/apendices/Apendice_II_Prompts_IA.md)).

A lista consolidada do projeto está em [Referências](../../../entrega/Referencias.md).

---

## 7. Histórico de revisões

| Versão | Data | Autor(a) | Alteração |
|---|---|---|---|
| 1.0 | 17/11/2026 | Davi Augusto Ferreira de Carvalho | Diagramas de casos de uso da 1ª etapa (#47), corrigidos em #55 |
| 2.0 | 08/12/2026 | Davi Augusto Ferreira de Carvalho | Identificadores DCdu-01 a DCdu-08, estilo do guia de padrões, revisão frente às decisões arquiteturais e consistência com o DImp-01 (issue #89) |
| 2.1 | 08/12/2026 | Davi Augusto Ferreira de Carvalho | Áreas do DCdu × módulos do DPac-02 (revisão do PR #130) |
