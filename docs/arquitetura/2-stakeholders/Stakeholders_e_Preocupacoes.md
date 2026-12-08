# Seção 2 – Partes interessadas e preocupações

**Projeto:** Sistema Web de Feedback e Gestão de Competências (Trilha) · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Versão:** 1.1 · **Data:** 08/12/2026 · **Issue:** #82 · **Autor:** Davi Augusto Ferreira de Carvalho · **Revisora:** Ana Luísa Pereira dos Santos

| Item | Descrição |
|---|---|
| Tipo e natureza | Texto descritivo com tabelas: partes interessadas, preocupações e matriz parte interessada × preocupação × requisito × modelo |
| Propósito | Identificar quem tem interesse na arquitetura, o que cada um precisa que ela garanta e em quais requisitos e modelos cada preocupação é tratada |
| Público-alvo | Docente/PO, equipe de desenvolvimento e quem lê os modelos da seção 5 a partir de uma preocupação |
| Uso no documento final | Seção 2 |
| Identificadores | Partes interessadas `PI-01` a `PI-15`; preocupações `PC-01` a `PC-20` (o prefixo `P-` já é usado pelos pontos decididos pelo grupo na Lista Geral) |

---

## Sumário

1. [Base e método](#21-base-e-método)
2. [Partes interessadas](#22-partes-interessadas)
3. [Preocupações](#23-preocupações)
4. [Matriz parte interessada × preocupação × requisito × modelo](#24-matriz-parte-interessada--preocupação--requisito--modelo)
5. [Decisões e observações](#25-decisões-e-observações)
6. [Referências](#26-referências)
7. [Histórico de revisões](#27-histórico-de-revisões)

---

## 2.1 Base e método

A ISO/IEC/IEEE 42010:2022 trata a descrição da arquitetura a partir das **partes interessadas** (pessoas, equipes ou organizações com interesse no sistema) e das suas **preocupações** (os interesses que elas têm em relação a ele, como segurança ou desempenho). Cada modelo da arquitetura existe para responder a uma ou mais preocupações. Esta seção faz essa ligação para o sistema.

As partes interessadas partem do [Documento Visão](../../especificacao/Documento_Visao.md), seções 3.2 e 3.3, e dos atores do [DCdu](../5-modelagem/n1-contexto/DCdu_Casos_de_Uso.md) (#89). Foram acrescentadas as categorias que a Visão não tinha (operadores e fornecedores) e a ANPD, a quem o encarregado responde. As preocupações partem dos interesses da Visão (seção 3.2), das necessidades N1 a N11 (seção 4.2), das dores D1 a D6 do [processo AS-IS](../../elicitacao/bpmn/Processo_AS-IS_e_Dores.md) e das [decisões arquiteturais](../Decisoes_Arquiteturais.md) (#80).

Os modelos citados seguem os identificadores do [guia de padrões](../Padroes.md) (#79). Os já feitos têm link; os demais (DPac, DCmp, DSeq, DCla, EOBD, CTR) estão planejados nas issues #90 a #105 e serão conferidos na matriz de rastreabilidade da arquitetura (#106).

---

## 2.2 Partes interessadas

**Tabela 1 – Partes interessadas.** Agrupadas pelas categorias pedidas na issue. A coluna "No DCdu" indica o ator correspondente, quando há.

| ID | Parte interessada | Categoria | Quem é | No DCdu |
|---|---|---|---|---|
| PI-01 | Colaborador (titular dos dados) | Usuário | Qualquer pessoa da organização: recebe e dá feedback, responde avaliações, acompanha metas e exerce direitos da LGPD | Colaborador |
| PI-02 | Avaliador convidado | Usuário | Papel de quem é convidado para responder a uma avaliação de ciclo (par, equipe, liderado ou o próprio avaliado) | Avaliador convidado |
| PI-03 | Gestor | Usuário | Colaborador com equipe: planeja ciclos, dá feedback, conduz sessões e acompanha planos | Gestor |
| PI-04 | RH | Usuário | Configura o processo, modera respostas, consulta históricos e, sozinho, a identidade de emissor confidencial | RH |
| PI-05 | Diretoria | Usuário | Cúpula da organização; vê só indicadores agregados | — (ver seção 2.5) |
| PI-06 | Encarregado de dados (DPO) | Usuário | Atende titulares e a ANPD, registra incidentes | Encarregado de dados (DPO) |
| PI-07 | Administrador | Operador | Cadastra estrutura e perfis, parametriza o sistema, configura privacidade e retenção | Administrador |
| PI-08 | Equipe de operação | Operador | Quem implanta, monitora, faz backup e restaura o sistema no provedor de nuvem (ADR-14) | — (mecanismo técnico) |
| PI-09 | Organização contratante | Adquirente e proprietária dos dados | Empresa ou órgão que adota o sistema; controladora dos dados pessoais (LGPD) | — |
| PI-10 | Product Owner (Profa. Adriana Silveira de Souza) | Representante do adquirente | Define o processo desejado e valida as decisões | — |
| PI-11 | Provedor de nuvem | Fornecedor | Hospeda contêineres, banco gerenciado, cofre e backups na região Brasil (ADR-14) | — (nó do DImp-01) |
| PI-12 | Provedor de e-mail | Fornecedor | Entrega as notificações por SMTP (ADR-06, ADR-13) | — (nó externo do DImp-01) |
| PI-13 | Equipe de desenvolvimento | Desenvolvedor | Ana Luísa, Davi, Isadora, Júlia e Verônica: projetam, constroem e mantêm o sistema | — |
| PI-14 | ANPD | Regulador | Autoridade Nacional de Proteção de Dados; fiscaliza o cumprimento da LGPD | — |
| PI-15 | Docente da disciplina | Avaliadora do trabalho | Avalia a descrição da arquitetura conforme o enunciado | — |

O ator **Relógio do sistema** do DCdu não é parte interessada: ele representa o tempo, que dispara as rotinas (UC-30 e UC-31), e não tem preocupações próprias.

---

## 2.3 Preocupações

**Tabela 2 – Preocupações (concerns).** Cada preocupação é o que uma ou mais partes interessadas precisam que a arquitetura garanta. A origem aponta de onde ela veio.

| ID | Preocupação | Quem tem | Origem |
|---|---|---|---|
| PC-01 | Registrar fatos e feedbacks de forma rápida e simples, sem perder informação | PI-01, PI-03 | N1, N2; dor D1 |
| PC-02 | Proteger a identidade de quem avalia (confidencial e anônimo) | PI-01, PI-02, PI-04 | N7; dor D5 |
| PC-03 | Cada pessoa vê só o que lhe cabe pelo perfil e pela hierarquia | PI-01, PI-03, PI-04, PI-05 | Visão 3.2; ADR-09 |
| PC-04 | Feedback justo, baseado em fatos, com direito de réplica e sem decisões automáticas | PI-01, PI-03 | N3; dor D3 |
| PC-05 | Ciclos de avaliação com critérios objetivos e participação acompanhada | PI-03, PI-04 | N5, N6; dor D6 |
| PC-06 | Saber se a pessoa melhorou: plano de ação com acompanhamento e resultado | PI-03, PI-04 | N4; dor D4 |
| PC-07 | Histórico confiável, sem exclusão e com versões das alterações, para decisões sobre pessoas | PI-04, PI-09 | N8 |
| PC-08 | Visão agregada da organização, sem acesso a resultados individuais | PI-05 | Visão 3.2 |
| PC-09 | Cumprir a LGPD: base legal, direitos do titular, retenção e incidentes | PI-01, PI-06, PI-09, PI-14 | N10 |
| PC-10 | Comprovar o cumprimento: trilha de auditoria e registros de acesso | PI-06, PI-09, PI-14 | ADR-12 |
| PC-11 | Dados criptografados e chaves protegidas | PI-01, PI-09, PI-11 | ADR-11 |
| PC-12 | Autenticação forte para perfis com acesso amplo | PI-04, PI-07 | ADR-07 |
| PC-13 | Interface acessível, responsiva e em português | PI-01, PI-02, PI-03, PI-15 | N10; ADR-02 |
| PC-14 | Desempenho e escala no pico de um ciclo formal | PI-01, PI-02, PI-08, PI-09 | ADR-14 |
| PC-15 | Disponibilidade, backup e restauração | PI-08, PI-09 | ADR-14 |
| PC-16 | Parametrizar o sistema sem mudar o código e funcionar sem RH próprio | PI-07, PI-09 | N11 |
| PC-17 | Notificações e lembretes que chegam sem expor conteúdo de feedback | PI-01, PI-03, PI-12 | ADR-06 |
| PC-18 | Dados hospedados no Brasil, com fornecedores sob contrato | PI-09, PI-11, PI-12, PI-14 | ADR-13, ADR-14 |
| PC-19 | Manter e evoluir o sistema: módulos separados e API independente da interface | PI-13 | ADR-01 |
| PC-20 | Documentação da arquitetura consistente e rastreável até o código | PI-10, PI-13, PI-15 | Enunciado; ADR-01 |

---

## 2.4 Matriz parte interessada × preocupação × requisito × modelo

**Tabela 3 – Matriz.** Para cada preocupação: as partes interessadas, os requisitos que a expressam e os modelos da arquitetura que a tratam. Os modelos sem link ainda serão feitos (issues indicadas no guia de padrões).

| Preocupação | Partes interessadas | Requisitos | Modelos que tratam |
|---|---|---|---|
| PC-01 Registro simples | PI-01, PI-03 | RF-011, RF-013, RF-014, RNF-012, RNF-013; RN-002 | [DPN-01](../5-modelagem/n1-contexto/DPN_Processos_TO_BE.md), [DCdu-03](../5-modelagem/n1-contexto/DCdu_Casos_de_Uso.md), PIhc-08, DSeq (UC-08) |
| PC-02 Identidade de quem avalia | PI-01, PI-02, PI-04 | RF-019, RF-030; RNF-003; RN-004, RN-005 | [DImp-01](../5-modelagem/n1-contexto/DImp-01_Implantacao.md) (esquema `confidencial`), DPN-02, DPN-03, DCmp (vínculo confidencial), DSeq (UC-14), EOBD-07 |
| PC-03 Acesso por perfil e hierarquia | PI-01, PI-03, PI-04, PI-05 | RF-003; RNF-001, RNF-002 | [DCdu-01](../5-modelagem/n1-contexto/DCdu_Casos_de_Uso.md), DCmp (autorização), DSeq (acesso por perfil), CTR (exceções 403/404) |
| PC-04 Feedback justo | PI-01, PI-03 | RF-018, RF-020, RF-034; RNF-024; RN-001, RN-007, RN-008 | DPN-01, DCdu-03, PIhc-08 |
| PC-05 Ciclos objetivos e participação | PI-03, PI-04 | RF-022 a RF-029, RF-032, RF-035; RN-005 | DPN-02, DCdu-04, DSeq (UC-13 a UC-16) |
| PC-06 Melhora acompanhada | PI-03, PI-04 | RF-042, RF-043, RF-045, RF-046; RN-006 | DPN-03, DCdu-05, DCla (desenvolvimento) |
| PC-07 Histórico confiável | PI-04, PI-09 | RF-048, RF-051; RNF-005; RN-003 | DCdu-06, DCD/EOBD-03 (versões do feedback), DSeq de auditoria |
| PC-08 Visão agregada | PI-05 | RF-050; RNF-001, RNF-007; RN-005 | DCdu-06, DCmp (análise) |
| PC-09 LGPD | PI-01, PI-06, PI-09, PI-14 | RF-053 a RF-063; RNF-031; RN-011 a RN-013, RN-016 | DPN-04, DCdu-07, DCdu-08, EOBD-07 |
| PC-10 Comprovação | PI-06, PI-09, PI-14 | RNF-005, RNF-032, RNF-034 | DImp-01 (esquema `auditoria`), DCmp (auditoria), DSeq (consulta da identidade) |
| PC-11 Criptografia e chaves | PI-01, PI-09, PI-11 | RNF-004 | DImp-01 (TLS, cofre de segredos) |
| PC-12 Autenticação forte | PI-04, PI-07 | RF-003; RNF-006, RNF-022 | DCmp (autenticação e sessão), DSeq (login e segundo fator) |
| PC-13 Acessibilidade e idioma | PI-01, PI-02, PI-03, PI-15 | RF-065; RNF-016 a RNF-023, RNF-027 | PIhc, DCmp (front-end) |
| PC-14 Desempenho e escala | PI-01, PI-02, PI-08, PI-09 | RNF-008, RNF-009, RNF-029 | DImp-01 (2..n instâncias atrás do Nginx) |
| PC-15 Disponibilidade e backup | PI-08, PI-09 | RNF-010, RNF-011 | DImp-01 (instâncias, backup em outra zona, monitoramento) |
| PC-16 Parametrização e organização pequena | PI-07, PI-09 | RF-001, RF-002, RF-005, RF-008; RNF-026; RN-010 | DCdu-02, DPac-01, EOBD-01, EOBD-02 |
| PC-17 Notificações seguras | PI-01, PI-03, PI-12 | RF-026, RF-037, RF-040 | DImp-01 (SMTP), DCdu-08, DCmp (caixa de saída e agendador) |
| PC-18 Dados no Brasil e fornecedores | PI-09, PI-11, PI-12, PI-14 | RNF-033, RNF-034 | DImp-01 (região Brasil, sistemas externos) |
| PC-19 Manutenção e evolução | PI-13 | RNF-025, RNF-028, RNF-029, RNF-035 | DPac-01, DCmp, DCla |
| PC-20 Documentação rastreável | PI-10, PI-13, PI-15 | — (enunciado) | Todos; [guia de padrões](../Padroes.md) e matriz de rastreabilidade da arquitetura (#106) |

**Tabela 4 – Preocupações de cada parte interessada.** A mesma matriz lida pela parte interessada.

| Parte interessada | Preocupações |
|---|---|
| PI-01 Colaborador | PC-01, PC-02, PC-03, PC-04, PC-09, PC-11, PC-13, PC-14, PC-17 |
| PI-02 Avaliador convidado | PC-02, PC-13, PC-14 |
| PI-03 Gestor | PC-01, PC-03, PC-04, PC-05, PC-06, PC-13, PC-17 |
| PI-04 RH | PC-02, PC-03, PC-05, PC-06, PC-07, PC-12 |
| PI-05 Diretoria | PC-03, PC-08 |
| PI-06 Encarregado (DPO) | PC-09, PC-10 |
| PI-07 Administrador | PC-12, PC-16 |
| PI-08 Equipe de operação | PC-14, PC-15 |
| PI-09 Organização contratante | PC-07, PC-09, PC-10, PC-11, PC-14, PC-15, PC-16, PC-18 |
| PI-10 Product Owner | PC-20 |
| PI-11 Provedor de nuvem | PC-11, PC-18 |
| PI-12 Provedor de e-mail | PC-17, PC-18 |
| PI-13 Equipe de desenvolvimento | PC-19, PC-20 |
| PI-14 ANPD | PC-09, PC-10, PC-18 |
| PI-15 Docente | PC-13, PC-20 |

---

## 2.5 Decisões e observações

- **Diretoria sem ator no DCdu.** A issue pede a diretoria como parte interessada, e ela é: tem a preocupação PC-08. Mas, como decidido na 1ª etapa, ela não tem objetivo próprio no sistema além de consultar indicadores agregados, e por isso não é ator do DCdu (seção 2 do [diagrama de casos de uso](../../modelagem/casos-de-uso/Diagrama_Casos_de_Uso.md)). O acesso dela é tratado como perfil (RF-003) e restrição de visibilidade (RNF-001, RN-005).
- **Operadores e fornecedores.** O Documento Visão não tinha essas categorias. Elas vêm das decisões arquiteturais: a equipe de operação, o provedor de nuvem (ADR-14) e o provedor de e-mail (ADR-06, ADR-13).
- **ANPD.** Não usa o sistema, mas é a quem o encarregado responde e quem pode fiscalizar o tratamento dos dados. Por isso as preocupações PC-09, PC-10 e PC-18 a incluem.
- **Mesma pessoa em dois papéis.** A Product Owner (PI-10) e a docente da disciplina (PI-15) são a mesma pessoa, a Profa. Adriana Silveira de Souza. Ficam separadas porque as preocupações são diferentes: como PO, que o sistema reflita o processo que ela descreveu; como docente, que a descrição da arquitetura siga o enunciado.
- **Separação com a #106.** Esta seção liga as preocupações aos requisitos e modelos. A rastreabilidade de cada requisito até o código (caso de uso, componente, classe, tabela e contrato) fica na matriz de rastreabilidade da arquitetura, da issue #106.
- **Ponto em aberto.** A consulta da identidade do emissor confidencial pelo RH (PC-02, ADR-10) ainda não tem caso de uso próprio; a pendência está registrada na seção 5 do [DCdu](../5-modelagem/n1-contexto/DCdu_Casos_de_Uso.md).

---

## 2.6 Referências

- ISO/IEC/IEEE. *ISO/IEC/IEEE 42010:2022 – Software, systems and enterprise – Architecture description*. 2. ed. 2022. Conceitos de parte interessada e preocupação.
- BRASIL. Lei nº 13.709, de 14 de agosto de 2018 – Lei Geral de Proteção de Dados Pessoais (LGPD). Papéis de controlador, encarregado e ANPD.

**Fontes internas do projeto**

- [Documento Visão](../../especificacao/Documento_Visao.md) (#46): partes interessadas, usuários e necessidades N1 a N11.
- [Lista Geral de Requisitos](../../analise/Lista_Geral_Requisitos.md) (#45).
- [Processo AS-IS e dores](../../elicitacao/bpmn/Processo_AS-IS_e_Dores.md) (#44).
- [Decisões arquiteturais](../Decisoes_Arquiteturais.md) (#80), [guia de padrões](../Padroes.md) (#79), [RNF e mecanismos](../3-rnf-mecanismos/README.md) (#83).
- [DImp-01](../5-modelagem/n1-contexto/DImp-01_Implantacao.md) (#87), [DPN-01 a DPN-04](../5-modelagem/n1-contexto/DPN_Processos_TO_BE.md) (#88) e [DCdu-01 a DCdu-08](../5-modelagem/n1-contexto/DCdu_Casos_de_Uso.md) (#89).

**Uso de inteligência artificial**

- ANTHROPIC. Claude (modelo Claude Opus 5.5). Disponível em: https://claude.ai. Acesso em: 08 dez. 2026. Usado para redigir a primeira versão desta seção a partir da issue #82, do Documento Visão e das decisões arquiteturais. Questão: Apêndice II, Seção II.8 ([Apêndice II](../../entrega/apendices/Apendice_II_Prompts_IA.md)).

A lista consolidada do projeto está em [Referências](../../entrega/Referencias.md).

---

## 2.7 Histórico de revisões

| Versão | Data | Autor(a) | Alteração |
|---|---|---|---|
| 1.0 | 08/12/2026 | Davi Augusto Ferreira de Carvalho | Versão inicial (issue #82) |
| 1.1 | 08/12/2026 | Davi Augusto Ferreira de Carvalho | Ajustes da revisão do PR #128: PC-07 alinhada à RN-003 e observação sobre PI-10 e PI-15 |
