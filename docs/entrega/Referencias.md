# Referências

**Projeto:** Sistema Web de Feedback e Gestão de Competências · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Versão:** 1.15 · **Issue:** #107 · **Autora:** Isadora Yasmim da Silva · **Revisora:** Ana Luísa Pereira dos Santos

| Item | Descrição |
|---|---|
| Tipo e natureza | Lista consolidada de referências (documento de apoio, não é modelo do sistema) |
| Propósito | Reunir, sem repetição, todas as fontes citadas nos artefatos do projeto, conforme a regra 5 da seção 7 do enunciado |
| Público-alvo | Integrantes do grupo, docente/PO e leitores do documento final |
| Uso no documento final | Entra no PDF depois da última seção e antes dos apêndices (issue #109) |

---

## Sumário

1. [Regras desta lista](#1-regras-desta-lista)
2. [Livros](#2-livros)
3. [Normas técnicas e especificações](#3-normas-técnicas-e-especificações)
4. [Legislação e regulamentos](#4-legislação-e-regulamentos)
5. [Artigos e guias técnicos](#5-artigos-e-guias-técnicos)
6. [Sistema análogo (15Five)](#6-sistema-análogo-15five)
7. [Dados de mercado](#7-dados-de-mercado)
8. [Uso de inteligência artificial](#8-uso-de-inteligência-artificial)
9. [Referências sugeridas ainda não usadas](#9-referências-sugeridas-ainda-não-usadas)
10. [Histórico de revisões](#10-histórico-de-revisões)

---

## 1. Regras desta lista

1. **Só entra o que foi citado.** Cada referência está em pelo menos um artefato do repositório, no item onde foi usada (coluna **Usada em**). Nenhum dado foi completado de memória: autor, ano, edição e URL são os que aparecem nos documentos de origem.
2. **Identificador único.** Cada referência tem um identificador `REF-nn`, que nunca é reaproveitado. Referências novas recebem o próximo número livre da sua seção.
3. **Citação no item.** O artefato que usa uma fonte a cita no próprio texto e na sua seção de referências. Esta lista não substitui essas citações; ela as consolida para o PDF.
4. **Uso de IA.** Cada uso registra organização e ferramenta, URL, data de acesso e o que foi feito. Como os prompts têm mais de um parágrafo, eles ficam no [Apêndice II](apendices/Apendice_II_Prompts_IA.md) e a referência indica "Questão: Apêndice II, Seção II.n" (seção 8 do enunciado).
5. **Atualização automática.** O script [`scripts/verificar_referencias.py`](../../scripts/verificar_referencias.py) compara as seções de referências de todos os documentos em `docs/` com esta lista e aponta o que falta. Qualquer integrante pode rodá-lo com `python3 scripts/verificar_referencias.py`. Quem usa o Claude Code pode ligá-lo a hooks, que pedem ao assistente que complete esta lista e o Apêndice II sempre que uma referência nova aparecer.
6. **Fontes internas.** Entrevistas, questionários, pesquisa documental e demais artefatos do projeto são citados nos próprios documentos, com link, e não se repetem aqui.

---

## 2. Livros

| ID | Referência | Usada em |
|---|---|---|
| REF-01 | LARMAN, C. *Utilizando UML e Padrões: uma introdução à análise e ao projeto orientados a objetos e ao desenvolvimento iterativo*. 3. ed. Porto Alegre: Bookman, 2007. Caps. 6 (casos de uso), 7 (outros requisitos: Documento Visão, especificação suplementar, modelo FURPS+ e glossário), 11 (contratos de operação), 13 (arquitetura lógica em camadas) e 15 (diagramas de interação). <!-- alias: LARMAN Utilizando UML Padrões --> | Cap. 6: [Diagrama de casos de uso](../modelagem/casos-de-uso/Diagrama_Casos_de_Uso.md), [Casos de uso completos](../modelagem/casos-de-uso/Casos_de_Uso_Completos.md) e UC-08, UC-13, UC-14, UC-19, UC-25. Cap. 7: [Documento Visão](../especificacao/Documento_Visao.md), [Especificação suplementar](../especificacao/Especificacao_Suplementar.md), [Dicionário de dados](../especificacao/Dicionario_de_Dados.md). Caps. 6 e 7: [Especificação IEEE 830](../especificacao/Especificacao_Requisitos_IEEE830.md), [README](../../README.md). Cap. 11: [Guia de padrões](../arquitetura/Padroes.md) (#79), modelo de contrato de operação; [Contratos de operação](../arquitetura/5-modelagem/n4-codigo/CTR_Contratos_de_Operacao.md) (#105), CTR-01 a CTR-03. Cap. 13: [Decisões arquiteturais](../arquitetura/Decisoes_Arquiteturais.md) (#80); [Diagramas de pacotes](../arquitetura/5-modelagem/n2-containers/DPac_Pacotes.md) (#90), cap. 13, [DCla do backend](../arquitetura/5-modelagem/n4-codigo/DCla_Backend.md) (#103), cap. 13. Cap. 15: [DSeq entre componentes – parte 1](../arquitetura/5-modelagem/n3-componentes/DSeq_Componentes_Parte_1.md) (#100), [DSeq de operações de classe](../arquitetura/5-modelagem/n4-codigo/DSeq_Operacoes_de_Classe.md) (#104), seção 6 (insumos para os contratos), [DSeq entre componentes – parte 2](../arquitetura/5-modelagem/n3-componentes/DSeq_Componentes_Parte_2.md) (#101), cap. 15 |

---

## 3. Normas técnicas e especificações

| ID | Referência | Usada em |
|---|---|---|
| REF-10 | IEEE. *IEEE Std 830-1998 – Recommended Practice for Software Requirements Specifications*. 1998. <!-- alias: IEEE 830 Práticas recomendadas especificação requisitos software --> | [Especificação IEEE 830](../especificacao/Especificacao_Requisitos_IEEE830.md), [Processo de requisitos](../planejamento/Processo_Requisitos.md), [Revisão final](Revisao_Final.md), [README](../../README.md) |
| REF-11 | ISO/IEC/IEEE 29148:2018 – *Systems and software engineering – Life cycle processes – Requirements engineering*. | [Especificação IEEE 830](../especificacao/Especificacao_Requisitos_IEEE830.md), seção 1.4 |
| REF-12 | ISO/IEC. [ISO/IEC 25010:2023](https://www.iso.org/standard/78176.html) – *Systems and software engineering – Systems and software Quality Requirements and Evaluation (SQuaRE) – Product quality model*. <!-- alias: ISO/IEC 25010 Modelo qualidade produto software --> | [Especificação suplementar](../especificacao/Especificacao_Suplementar.md), [Pesquisa documental](../elicitacao/pesquisa-documental/Pesquisa_Documental.md), [Especificação IEEE 830](../especificacao/Especificacao_Requisitos_IEEE830.md), [Lista geral](../analise/Lista_Geral_Requisitos.md), [README](../../README.md) |
| REF-13 | ARC42. [ISO 25010 update 2023](https://quality.arc42.org/articles/iso-25010-update-2023). Resumo das mudanças da edição de 2023. | [Pesquisa documental](../elicitacao/pesquisa-documental/Pesquisa_Documental.md), seção 9 |
| REF-14 | ABNT. [ABNT NBR 17225:2025](https://www2.camara.leg.br/a-camara/estruturaadm/gestao-na-camara-dos-deputados/responsabilidade-social-e-ambiental/acessibilidade/pdfs/ABNTNBR17225AcessibilidadeDigitalparaWeb.pdf) – Acessibilidade em conteúdo e aplicações web – Requisitos. | [Pesquisa documental](../elicitacao/pesquisa-documental/Pesquisa_Documental.md), [Especificação suplementar](../especificacao/Especificacao_Suplementar.md), [Especificação IEEE 830](../especificacao/Especificacao_Requisitos_IEEE830.md), [Documento Visão](../especificacao/Documento_Visao.md), [Lista geral](../analise/Lista_Geral_Requisitos.md), casos de uso completos |
| REF-15 | ABNT. ABNT NBR 17060:2022 – Acessibilidade em aplicativos de dispositivos móveis – Requisitos. | [Pesquisa documental](../elicitacao/pesquisa-documental/Pesquisa_Documental.md), [Especificação suplementar](../especificacao/Especificacao_Suplementar.md), [Lista geral](../analise/Lista_Geral_Requisitos.md) |
| REF-16 | W3C. [Web Content Accessibility Guidelines (WCAG) 2.2](https://www.w3.org/TR/WCAG22/). 2023. | [Pesquisa documental](../elicitacao/pesquisa-documental/Pesquisa_Documental.md), [Especificação suplementar](../especificacao/Especificacao_Suplementar.md), [Especificação IEEE 830](../especificacao/Especificacao_Requisitos_IEEE830.md), [Documento Visão](../especificacao/Documento_Visao.md), [Protótipo](../prototipacao/Prototipo.md), [Lista geral](../analise/Lista_Geral_Requisitos.md), casos de uso completos |
| REF-17 | BRASIL. [eMAG – Modelo de Acessibilidade em Governo Eletrônico](https://emag.governoeletronico.gov.br/). | [Pesquisa documental](../elicitacao/pesquisa-documental/Pesquisa_Documental.md), seção 9 |
| REF-18 | NIST. [SP 800-63B-4 – Digital Identity Guidelines: Authentication and Authenticator Management](https://pages.nist.gov/800-63-4/sp800-63b.html). 2025. Seção 2 (níveis AAL, reautenticação) e seção 3.2.2 (limitação de tentativas). | [Especificação suplementar](../especificacao/Especificacao_Suplementar.md) (DS-05, DS-06), [Especificação IEEE 830](../especificacao/Especificacao_Requisitos_IEEE830.md), [Decisões arquiteturais](../arquitetura/Decisoes_Arquiteturais.md) (#80); [Seção 4.3 — Sessão e manutenção de estado](../arquitetura/4-ambiente-web/Sessao_Estado.md) (#86) |
| REF-19 | IETF. [RFC 4180](https://www.rfc-editor.org/rfc/rfc4180) – Common Format and MIME Type for Comma-Separated Values (CSV) Files. 2005. | [Especificação suplementar](../especificacao/Especificacao_Suplementar.md), [Especificação IEEE 830](../especificacao/Especificacao_Requisitos_IEEE830.md); [UC-02](../modelagem/casos-de-uso/completos/UC-02_Importar_Cadastro_por_Planilha.md) (#91) |
| REF-20 | IETF. [RFC 8259](https://www.rfc-editor.org/rfc/rfc8259) – The JavaScript Object Notation (JSON) Data Interchange Format. 2017. | [Especificação suplementar](../especificacao/Especificacao_Suplementar.md), [Especificação IEEE 830](../especificacao/Especificacao_Requisitos_IEEE830.md) |
| REF-21 | IETF. [RFC 6238](https://www.rfc-editor.org/rfc/rfc6238) – TOTP: Time-Based One-Time Password Algorithm. 2011. | [Decisões arquiteturais](../arquitetura/Decisoes_Arquiteturais.md) (#80), ADR-08; [Seção 4.3 — Sessão e manutenção de estado](../arquitetura/4-ambiente-web/Sessao_Estado.md) (#86) |
| REF-22 | IETF. [RFC 6265](https://www.rfc-editor.org/rfc/rfc6265) – HTTP State Management Mechanism (cookies). 2011. | [Decisões arquiteturais](../arquitetura/Decisoes_Arquiteturais.md) (#80); [Seção 4.1 — Browser, servidor web e servidor de aplicação](../arquitetura/4-ambiente-web/Browser_Servidor_HTTP.md) (#84); [Seção 4.3 — Sessão e manutenção de estado](../arquitetura/4-ambiente-web/Sessao_Estado.md) (#86) |
| REF-23 | IETF. [RFC 9457](https://www.rfc-editor.org/rfc/rfc9457) – Problem Details for HTTP APIs. 2023. | [Decisões arquiteturais](../arquitetura/Decisoes_Arquiteturais.md) (#80); [Seção 4.1 — Browser, servidor web e servidor de aplicação](../arquitetura/4-ambiente-web/Browser_Servidor_HTTP.md) (#84); [Seção 4.2 — Ciclo completo da requisição](../arquitetura/4-ambiente-web/Ciclo_Requisicao.md) (#85); [DSeq entre componentes – parte 1](../arquitetura/5-modelagem/n3-componentes/DSeq_Componentes_Parte_1.md) (#100), convenções (erros); [Contratos de operação](../arquitetura/5-modelagem/n4-codigo/CTR_Contratos_de_Operacao.md) (#105), exceções |
| REF-24 | OpenAPI Initiative. [OpenAPI Specification](https://spec.openapis.org/oas/latest.html). | [Especificação suplementar](../especificacao/Especificacao_Suplementar.md), [Decisões arquiteturais](../arquitetura/Decisoes_Arquiteturais.md) (#80) |
| REF-25 | ABNT. *NBR 14724: Informação e documentação – Trabalhos acadêmicos – Apresentação*. Rio de Janeiro: ABNT, 2011. | [Guia de padrões](../arquitetura/Padroes.md) (#79), seção 5 (identificação e fonte de figuras e tabelas) |
| REF-26 | OMG. [Unified Modeling Language (UML), versão 2.5.1](https://www.omg.org/spec/UML/2.5.1). 2017. | [Guia de padrões](../arquitetura/Padroes.md) (#79), seção 4 (notação dos diagramas), [Diagramas de pacotes](../arquitetura/5-modelagem/n2-containers/DPac_Pacotes.md) (#90), notação dos diagramas de pacotes, [DCla do backend](../arquitetura/5-modelagem/n4-codigo/DCla_Backend.md) e [DCla do frontend](../arquitetura/5-modelagem/n4-codigo/DCla_Frontend.md) (#103), notação dos diagramas de classes, [DSeq entre componentes – parte 1](../arquitetura/5-modelagem/n3-componentes/DSeq_Componentes_Parte_1.md) (#100), notação dos diagramas de sequência, [DSeq de operações de classe](../arquitetura/5-modelagem/n4-codigo/DSeq_Operacoes_de_Classe.md) (#104), notação dos diagramas de sequência, [DSeq entre componentes – parte 2](../arquitetura/5-modelagem/n3-componentes/DSeq_Componentes_Parte_2.md) (#101), notação dos diagramas de sequência |
| REF-27 | MOCKAPETRIS, P. [RFC 1034 — Domain Names – Concepts and Facilities](https://www.rfc-editor.org/rfc/rfc1034). 1987. Conceitos e facilidades do DNS. | [Seção 4.2 — Ciclo completo da requisição](../arquitetura/4-ambiente-web/Ciclo_Requisicao.md) (#85) |
| REF-28 | MOCKAPETRIS, P. [RFC 1035 — Domain Names – Implementation and Specification](https://www.rfc-editor.org/rfc/rfc1035). 1987. Implementação e especificação do DNS. | [Seção 4.2 — Ciclo completo da requisição](../arquitetura/4-ambiente-web/Ciclo_Requisicao.md) (#85) |
| REF-29 | IETF. [RFC 9293 — Transmission Control Protocol](https://www.rfc-editor.org/rfc/rfc9293). 2022. Estabelecimento e características do TCP. | [Seção 4.2 — Ciclo completo da requisição](../arquitetura/4-ambiente-web/Ciclo_Requisicao.md) (#85) |
| REF-77 | ISO/IEC/IEEE. [ISO/IEC/IEEE 42010:2022](https://www.iso.org/standard/74393.html) – *Software, systems and enterprise – Architecture description*. 2. ed. 2022. Conceitos de parte interessada e preocupação. <!-- alias: 42010 descrição da arquitetura --> | [Seção 2 – Partes interessadas e preocupações](../arquitetura/2-stakeholders/Stakeholders_e_Preocupacoes.md) (#82), seção 2.1 |

---

## 4. Legislação e regulamentos

| ID | Referência | Usada em |
|---|---|---|
| REF-30 | BRASIL. [Lei nº 13.709, de 14 de agosto de 2018](https://www.planalto.gov.br/ccivil_03/_ato2015-2018/2018/lei/l13709.htm) – Lei Geral de Proteção de Dados Pessoais (LGPD). <!-- alias: Lei 13.709/2018 LGPD resoluções ANPD --> | [Pesquisa documental](../elicitacao/pesquisa-documental/Pesquisa_Documental.md), [Especificação suplementar](../especificacao/Especificacao_Suplementar.md), [Especificação IEEE 830](../especificacao/Especificacao_Requisitos_IEEE830.md), [Documento Visão](../especificacao/Documento_Visao.md), [Dicionário de dados](../especificacao/Dicionario_de_Dados.md), [Lista geral](../analise/Lista_Geral_Requisitos.md), [README](../../README.md), [Decisões arquiteturais](../arquitetura/Decisoes_Arquiteturais.md) (#80; arts. 33, 46 e 48), [Seção 2 – Partes interessadas e preocupações](../arquitetura/2-stakeholders/Stakeholders_e_Preocupacoes.md) (#82), [Diagramas de pacotes](../arquitetura/5-modelagem/n2-containers/DPac_Pacotes.md) (#90), arts. 18 e 46 |
| REF-31 | BRASIL. [Lei nº 12.965, de 23 de abril de 2014](https://www.planalto.gov.br/ccivil_03/_ato2011-2014/2014/lei/l12965.htm) – Marco Civil da Internet. | [Pesquisa documental](../elicitacao/pesquisa-documental/Pesquisa_Documental.md), [Especificação suplementar](../especificacao/Especificacao_Suplementar.md), [Decisões arquiteturais](../arquitetura/Decisoes_Arquiteturais.md) (#80; art. 15) |
| REF-32 | BRASIL. [Lei nº 13.146, de 6 de julho de 2015](http://www.planalto.gov.br/ccivil_03/_Ato2015-2018/2015/Lei/L13146.htm) – Lei Brasileira de Inclusão da Pessoa com Deficiência. <!-- alias: Lei 13.146/2015 Lei Brasileira Inclusão ABNT NBR 17225:2025 WCAG 2.2 --> | [Pesquisa documental](../elicitacao/pesquisa-documental/Pesquisa_Documental.md), [Especificação suplementar](../especificacao/Especificacao_Suplementar.md), [Especificação IEEE 830](../especificacao/Especificacao_Requisitos_IEEE830.md) |
| REF-33 | BRASIL. [Constituição da República Federativa do Brasil de 1988](https://www.planalto.gov.br/ccivil_03/constituicao/constituicao.htm). | [Pesquisa documental](../elicitacao/pesquisa-documental/Pesquisa_Documental.md); [UC-03](../modelagem/casos-de-uso/completos/UC-03_Manter_Competencias_dos_Cargos.md) (#91) |
| REF-34 | BRASIL. [Decreto-Lei nº 5.452, de 1º de maio de 1943](https://www.planalto.gov.br/ccivil_03/decreto-lei/del5452.htm) – Consolidação das Leis do Trabalho (CLT). | [Pesquisa documental](../elicitacao/pesquisa-documental/Pesquisa_Documental.md) |
| REF-35 | BRASIL. [Lei nº 9.029, de 13 de abril de 1995](https://www.planalto.gov.br/ccivil_03/leis/l9029.htm) – Proíbe práticas discriminatórias na relação de trabalho. | [Pesquisa documental](../elicitacao/pesquisa-documental/Pesquisa_Documental.md), [Lista geral](../analise/Lista_Geral_Requisitos.md); [UC-03](../modelagem/casos-de-uso/completos/UC-03_Manter_Competencias_dos_Cargos.md) (#91) |
| REF-36 | BRASIL. [Lei nº 14.611, de 3 de julho de 2023](https://www.planalto.gov.br/ccivil_03/_ato2023-2026/2023/lei/l14611.htm) – Igualdade salarial e de critérios remuneratórios entre mulheres e homens. | [Pesquisa documental](../elicitacao/pesquisa-documental/Pesquisa_Documental.md) |
| REF-37 | BRASIL. [Lei nº 14.457, de 21 de setembro de 2022](https://www.planalto.gov.br/ccivil_03/_ato2019-2022/2022/lei/l14457.htm) – Programa Emprega + Mulheres. | [Pesquisa documental](../elicitacao/pesquisa-documental/Pesquisa_Documental.md), [Lista geral](../analise/Lista_Geral_Requisitos.md) |
| REF-38 | MTE. Portaria MTE nº 1.419, de 27 de agosto de 2024 – nova redação do capítulo 1.5 da NR-1; Portaria MTE nº 765, de 15 de maio de 2025 – prorroga a vigência para maio de 2026. | [Pesquisa documental](../elicitacao/pesquisa-documental/Pesquisa_Documental.md) |
| REF-39 | ANPD. [Resolução CD/ANPD nº 2, de 27 de janeiro de 2022](https://www.gov.br/anpd/pt-br/acesso-a-informacao/institucional/atos-normativos/regulamentacoes_anpd/resolucao-cd-anpd-no-2-de-27-de-janeiro-de-2022) – Regulamento de aplicação da LGPD para agentes de tratamento de pequeno porte. | [Pesquisa documental](../elicitacao/pesquisa-documental/Pesquisa_Documental.md) |
| REF-40 | ANPD. [Resolução CD/ANPD nº 15, de 24 de abril de 2024](https://www.in.gov.br/en/web/dou/-/resolucao-cd/anpd-n-15-de-24-de-abril-de-2024-556243024) – Regulamento de Comunicação de Incidente de Segurança. <!-- alias: ANPD Resolução CD/ANPD 15/2024 comunicação incidentes 19/2024 transferência internacional dados --> | [Pesquisa documental](../elicitacao/pesquisa-documental/Pesquisa_Documental.md), [Especificação suplementar](../especificacao/Especificacao_Suplementar.md) |
| REF-41 | ANPD. [Resolução CD/ANPD nº 18, de 16 de julho de 2024](https://www.in.gov.br/en/web/dou/-/resolucao-cd/anpd-n-18-de-16-de-julho-de-2024-572632074) – Regulamento sobre a atuação do encarregado. | [Pesquisa documental](../elicitacao/pesquisa-documental/Pesquisa_Documental.md) |
| REF-42 | ANPD. Resolução CD/ANPD nº 19, de 23 de agosto de 2024 – Regulamento de Transferência Internacional de Dados. | [Pesquisa documental](../elicitacao/pesquisa-documental/Pesquisa_Documental.md), [Especificação suplementar](../especificacao/Especificacao_Suplementar.md) |
| REF-43 | ANPD. Guia Orientativo – Hipóteses legais de tratamento de dados pessoais: legítimo interesse. Fev. 2024. | [Pesquisa documental](../elicitacao/pesquisa-documental/Pesquisa_Documental.md) |
| REF-44 | ANPD. [Minuta do Guia de Anonimização e Pseudonimização para a Proteção de Dados Pessoais – Nota Técnica de abertura da consulta](https://www.gov.br/anpd/pt-br/acesso-a-informacao/participacao-social/outras-acoes/ts-01-2024-nota-tenica-6-de-abertura.pdf/@@display-file/file). 2024. | [Pesquisa documental](../elicitacao/pesquisa-documental/Pesquisa_Documental.md) |
| REF-45 | ANPD. Resolução CD/ANPD nº 31, de 22 de dezembro de 2025 – altera a Agenda Regulatória 2025-2026 ([resumo](https://legismap.com.br/conteudos/artigos-e-noticias/anpd-publica-mapa-de-temas-prioritarios-para-o-bienio-2026-2027-e-atualiza-agenda-regulatoria-2025-2026)). | [Pesquisa documental](../elicitacao/pesquisa-documental/Pesquisa_Documental.md) |

---

## 5. Artigos e guias técnicos

| ID | Referência | Usada em |
|---|---|---|
| REF-50 | NYGARD, M. [Documenting Architecture Decisions](https://cognitect.com/blog/2011/11/15/documenting-architecture-decisions). 2011. | [Decisões arquiteturais](../arquitetura/Decisoes_Arquiteturais.md) (#80): formato dos ADR |
| REF-51 | OWASP. [Session Management Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Session_Management_Cheat_Sheet.html). | [Decisões arquiteturais](../arquitetura/Decisoes_Arquiteturais.md) (#80); [Seção 3 – RNF e mecanismos](../arquitetura/3-rnf-mecanismos/README.md) (#83); [Seção 4.3 — Sessão e manutenção de estado](../arquitetura/4-ambiente-web/Sessao_Estado.md) (#86) |
| REF-52 | OWASP. [Password Storage Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Password_Storage_Cheat_Sheet.html). | [Decisões arquiteturais](../arquitetura/Decisoes_Arquiteturais.md) (#80); [Seção 3 – RNF e mecanismos](../arquitetura/3-rnf-mecanismos/README.md) (#83) |
| REF-53 | RICHARDSON, C. [Pattern: Transactional outbox](https://microservices.io/patterns/data/transactional-outbox.html). | [Decisões arquiteturais](../arquitetura/Decisoes_Arquiteturais.md) (#80) |
| REF-54 | BROWN, S. [The C4 model for visualising software architecture](https://c4model.com/). | [Guia de padrões](../arquitetura/Padroes.md) (#79), seções 1 e 2 (níveis de contexto, containers, componentes e código) |
| REF-55 | PLANTUML. [Guia de referência da linguagem](https://plantuml.com/guide). | [Guia de padrões](../arquitetura/Padroes.md) (#79), seção 4 (ferramenta e estilo dos diagramas), [DCla do backend](../arquitetura/5-modelagem/n4-codigo/DCla_Backend.md) e [DCla do frontend](../arquitetura/5-modelagem/n4-codigo/DCla_Frontend.md) (#103), [DSeq entre componentes – parte 1](../arquitetura/5-modelagem/n3-componentes/DSeq_Componentes_Parte_1.md) (#100), [DSeq de operações de classe](../arquitetura/5-modelagem/n4-codigo/DSeq_Operacoes_de_Classe.md) (#104), [DSeq entre componentes – parte 2](../arquitetura/5-modelagem/n3-componentes/DSeq_Componentes_Parte_2.md) (#101) |
| REF-56 | FIELDING, R. et al. [RFC 9110 — HTTP Semantics](https://www.rfc-editor.org/rfc/rfc9110). 2022. Métodos, cabeçalhos e códigos de status HTTP. | [Seção 4.1 — Browser, servidor web e servidor de aplicação](../arquitetura/4-ambiente-web/Browser_Servidor_HTTP.md) (#84); [Seção 4.2 — Ciclo completo da requisição](../arquitetura/4-ambiente-web/Ciclo_Requisicao.md) (#85); [Seção 4.3 — Sessão e manutenção de estado](../arquitetura/4-ambiente-web/Sessao_Estado.md) (#86) |
| REF-57 | FIELDING, R.; RESCHKE, J. [RFC 9111 — HTTP Caching](https://www.rfc-editor.org/rfc/rfc9111). 2022. Diretivas de cache HTTP. | [Seção 4.1 — Browser, servidor web e servidor de aplicação](../arquitetura/4-ambiente-web/Browser_Servidor_HTTP.md) (#84); [Seção 4.2 — Ciclo completo da requisição](../arquitetura/4-ambiente-web/Ciclo_Requisicao.md) (#85) |
| REF-58 | WHATWG. [Fetch Standard](https://fetch.spec.whatwg.org/). CORS e processamento de requisições feitas pelo browser. | [Seção 4.1 — Browser, servidor web e servidor de aplicação](../arquitetura/4-ambiente-web/Browser_Servidor_HTTP.md) (#84) |
| REF-59 | RESCORLA, E. [RFC 8446 — The Transport Layer Security Protocol Version 1.3](https://www.rfc-editor.org/rfc/rfc8446). 2018. Handshake TLS 1.3. | [Seção 4.2 — Ciclo completo da requisição](../arquitetura/4-ambiente-web/Ciclo_Requisicao.md) (#85) |
| REF-76 | OWASP. [Cross-Site Request Forgery Prevention Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Cross-Site_Request_Forgery_Prevention_Cheat_Sheet.html). Mecanismos de prevenção a CSRF. | [Seção 4.3 — Sessão e manutenção de estado](../arquitetura/4-ambiente-web/Sessao_Estado.md) (#86) |
| REF-78 | POSTGRESQL GLOBAL DEVELOPMENT GROUP. [PostgreSQL 17 Documentation](https://www.postgresql.org/docs/17/). Tipos de dados, restrições, índices, esquemas e privilégios. | [EOBD](../arquitetura/5-modelagem/n4-codigo/EOBD_Esquemas_Operacionais.md) (#102), Referências |

---

## 6. Sistema análogo (15Five)

Todas as páginas foram acessadas em 17 nov. 2026 e são citadas na [descrição do sistema análogo](../elicitacao/sistema-analogo/Sistema_Analogo_15Five.md), seção 11.

| ID | Referência |
|---|---|
| REF-60 | 15FIVE. [Pricing](https://www.15five.com/pricing). Atualizado em fev. 2026. Acesso em: 17 nov. 2026. |
| REF-61 | 15FIVE. [Security](https://www.15five.com/security). Acesso em: 17 nov. 2026. |
| REF-62 | 15FIVE. [Pulse – Feature Overview](https://success.15five.com/hc/en-us/articles/50988838569627). Acesso em: 17 nov. 2026. |
| REF-63 | 15FIVE. [Use a company value hashtag in a high five](https://success.15five.com/hc/en-us/articles/16767917040539). Acesso em: 17 nov. 2026. |
| REF-64 | 15FIVE. [Who can see feedback in 15Five?](https://success.15five.com/hc/en-us/articles/50989064497435). Acesso em: 17 nov. 2026. |
| REF-65 | 15FIVE. [Request feedback from a colleague](https://success.15five.com/hc/en-us/articles/50988819903387). Acesso em: 17 nov. 2026. |
| REF-66 | 15FIVE. [1-on-1 permissions and visibility](https://success.15five.com/hc/en-us/articles/50988120900507). Acesso em: 17 nov. 2026. |
| REF-67 | 15FIVE. [Create a review cycle](https://success.15five.com/hc/en-us/articles/360006582292-Create-a-review-cycle). Acesso em: 17 nov. 2026. |
| REF-68 | 15FIVE. [Configure peer and upward review settings (Admin)](https://success.15five.com/hc/en-us/articles/50988326579227-Configure-peer-and-upward-review-settings-Admin). Acesso em: 17 nov. 2026. |
| REF-69 | 15FIVE. [Competencies and Paths overview](https://success.15five.com/hc/en-us/articles/14449983728283). Acesso em: 17 nov. 2026. |
| REF-70 | 15FIVE. [Create and manage a career goal using growth plans](https://success.15five.com/hc/en-us/articles/29897015755931). Acesso em: 17 nov. 2026. |
| REF-71 | 15FIVE. [How does engagement survey confidentiality work in 15Five?](https://success.15five.com/hc/en-us/articles/50988317173275). Acesso em: 17 nov. 2026. |
| REF-72 | 15FIVE. [Set a confidentiality threshold for engagement campaigns](https://success.15five.com/hc/en-us/articles/50988900102043). Acesso em: 17 nov. 2026. |
| REF-73 | 15FIVE. [Install the 15Five mobile app](https://success.15five.com/hc/en-us/articles/51864481442587-Install-the-15Five-mobile-app). Acesso em: 17 nov. 2026. |
| REF-74 | G2. [15Five Reviews](https://www.g2.com/products/15five/reviews). Acesso em: 17 nov. 2026. |
| REF-75 | CAPTERRA. [15Five Reviews](https://www.capterra.com/p/140437/15Five/reviews/). Acesso em: 17 nov. 2026. |

---

## 7. Dados de mercado

| ID | Referência | Usada em |
|---|---|---|
| REF-80 | STATCOUNTER. [Browser Market Share Brazil](https://gs.statcounter.com/browser-market-share/all/brazil). Consulta em novembro de 2026, dados de setembro de 2026. | [Especificação suplementar](../especificacao/Especificacao_Suplementar.md) |

---

## 8. Uso de inteligência artificial

Os prompts completos, na ordem em que foram enviados, estão no [Apêndice II](apendices/Apendice_II_Prompts_IA.md). Em todos os casos o texto gerado foi revisado pela autora do artefato e passa pela revisão de outro integrante no pull request.

| ID | Referência | Usada em |
|---|---|---|
| REF-90 | ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 17 nov. 2026. Usado para redigir o modelo de domínio e entidade-relacionamento, com os diagramas em Mermaid, a partir da issue #52 e dos artefatos da 1ª etapa. Questão: Apêndice II, Seção II.1. | [Modelo de domínio e ER](../modelagem/modelo-dados/Modelo_Dominio_ER.md), seção 15 |
| REF-91 | ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 19 nov. 2026. Usado para redigir o planejamento da 2ª etapa e a tabela de autoria e revisão a partir da issue #78. Questão: Apêndice II, Seção II.2. | Planejamento da 2ª etapa (#78, PR #114) |
| REF-92 | ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 22 nov. 2026. Usado para redigir a primeira versão das decisões arquiteturais a partir da issue #80 e dos artefatos da 1ª etapa. Questão: Apêndice II, Seção II.3. | [Decisões arquiteturais](../arquitetura/Decisoes_Arquiteturais.md) (#80), seção 7 |
| REF-93 | ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 22 nov. 2026. Usado para consolidar esta lista a partir das seções de referências dos artefatos, redigir o Apêndice II a partir dos registros das sessões e escrever o verificador de referências. Questão: Apêndice II, Seção II.4. | Esta lista, [Apêndice II](apendices/Apendice_II_Prompts_IA.md) e [`scripts/verificar_referencias.py`](../../scripts/verificar_referencias.py) |
| REF-94 | ANTHROPIC. Claude (modelo Claude Opus 5.5). Disponível em: https://claude.ai. Acesso em: 07 dez. 2026. Usado para redigir a primeira versão do guia de padrões da arquitetura, do estilo PlantUML e dos templates a partir da issue #79 e dos artefatos das issues #78 e #80. Questão: Apêndice II, Seção II.5. | [Guia de padrões](../arquitetura/Padroes.md) (#79), seção 10 |
| REF-95 | ANTHROPIC. Claude (modelo Claude Opus 5.5). Disponível em: https://claude.ai. Acesso em: 08 dez. 2026. Usado para redigir a primeira versão do DImp-01 e de sua descrição a partir da issue #87 e das decisões arquiteturais (#80). Questão: Apêndice II, Seção II.6. | [DImp-01](../arquitetura/5-modelagem/n1-contexto/DImp-01_Implantacao.md) (#87), Referências |
| REF-96 | ANTHROPIC. Claude (modelo Claude Opus 5.5). Disponível em: https://claude.ai. Acesso em: 08 dez. 2026. Usado para revisar os diagramas de casos de uso frente às decisões arquiteturais e para redigir a descrição dos DCdu e a adaptação do `.puml` ao guia de padrões, a partir da issue #89. Questão: Apêndice II, Seção II.7. | [DCdu-01 a DCdu-08](../arquitetura/5-modelagem/n1-contexto/DCdu_Casos_de_Uso.md) (#89), Referências |
| REF-97 | ANTHROPIC. Claude (modelo Claude Opus 5.5). Disponível em: https://claude.ai. Acesso em: 08 dez. 2026. Usado para redigir a primeira versão da seção 2 (partes interessadas, preocupações e matriz) a partir da issue #82, do Documento Visão e das decisões arquiteturais. Questão: Apêndice II, Seção II.8. | [Seção 2 – Partes interessadas e preocupações](../arquitetura/2-stakeholders/Stakeholders_e_Preocupacoes.md) (#82), seção 2.6 |
| REF-98 | ANTHROPIC. Claude (modelo Claude Opus 5.5). Disponível em: https://claude.ai. Acesso em: 08 dez. 2026. Usado para redigir a primeira versão dos casos de uso completos UC-15 a UC-18 a partir da issue #93, do modelo de casos de uso completos, da Lista Geral e do modelo ER. Questão: Apêndice II, Seção II.9. | UC-15 a UC-18 completos ([UC-15](../modelagem/casos-de-uso/completos/UC-15_Acompanhar_e_Encerrar_Ciclo.md), [UC-16](../modelagem/casos-de-uso/completos/UC-16_Consolidar_Resultados_do_Ciclo.md), [UC-17](../modelagem/casos-de-uso/completos/UC-17_Moderar_Resposta_Inadequada.md), [UC-18](../modelagem/casos-de-uso/completos/UC-18_Registrar_Check-in.md); #93) |
| REF-99 | ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para redigir a primeira versão dos diagramas de pacotes DPac-01 a DPac-03 e de sua descrição a partir da issue #90, das decisões arquiteturais (#80), do modelo ER (#52) e do protótipo (#50), para atualizar a Tabela 2 do guia de padrões e para alinhar as citações de DCmp das seções 3 e 4. Questão: Apêndice II, Seção II.10. | [Diagramas de pacotes](../arquitetura/5-modelagem/n2-containers/DPac_Pacotes.md) (#90), Referências; [Guia de padrões](../arquitetura/Padroes.md) (#79), seção 10; [Seção 3](../arquitetura/3-rnf-mecanismos/README.md) (#83), seção 7; [Browser, servidor e HTTP](../arquitetura/4-ambiente-web/Browser_Servidor_HTTP.md) (#84) e [Sessão e estado](../arquitetura/4-ambiente-web/Sessao_Estado.md) (#86), seção 9 |
| REF-100 | ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para revisar o PR #130 (DPac-01 a DPac-03) e aplicar as correções da revisão: interface `ConsultaCiclo` (D-07), módulos da API na Tabela 4 do DPac, citações entre arquivos pelo identificador, nota no ADR-01 e ajustes de leiaute dos diagramas. Questão: Apêndice II, Seção II.11. | [Diagramas de pacotes](../arquitetura/5-modelagem/n2-containers/DPac_Pacotes.md) (#90), Referências; [Guia de padrões](../arquitetura/Padroes.md) (#79), seção 10; [Decisões arquiteturais](../arquitetura/Decisoes_Arquiteturais.md) (#80), seção 7; [Seção 3](../arquitetura/3-rnf-mecanismos/README.md) (#83), seção 7; [Browser, servidor e HTTP](../arquitetura/4-ambiente-web/Browser_Servidor_HTTP.md) (#84) e [Sessão e estado](../arquitetura/4-ambiente-web/Sessao_Estado.md) (#86), seção 9 |
| REF-101 | ANTHROPIC. Claude (modelo Claude Opus 5.5). Disponível em: https://claude.ai. Acesso em: 08 dez. 2026. Usado para revisar as telas do protótipo no Figma, apontando o que faltava nelas e os pontos dos casos de uso ainda não desenhados, a partir da issue #96. Questão: Apêndice II, Seção II.12. | [PIhc-01 a PIhc-31](../arquitetura/5-modelagem/n2-containers/PIhc_Prototipos_IHC.md) (#96), seção 12 |
| REF-102 | ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para gerar os diagramas DCD-01 a DCD-08 e o dicionário DDC-01 a DDC-08 a partir da issue #99, do modelo ER (#52), do dicionário de dados (#53) e do DPac (#90). Questão: Apêndice II, Seção II.13. | [DCD – Diagramas conceituais](../arquitetura/5-modelagem/n3-componentes/DCD_Diagramas_Conceituais.md) (#99), Referências; [DDC – Dicionários de classes](../arquitetura/5-modelagem/n3-componentes/DDC_Dicionarios_de_Classes.md) (#99), Referências |
| REF-103 | ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para gerar o EOBD e os scripts SQL a partir da issue #102, do DDC (#99), das decisões arquiteturais (#80) e do DPac (#90). Questão: Apêndice II, Seção II.14. | [EOBD – Esquemas operacionais](../arquitetura/5-modelagem/n4-codigo/EOBD_Esquemas_Operacionais.md) (#102), Referências |
| REF-104 | ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para redigir a primeira versão dos DCmp-11 a DCmp-19 da SPA e da descrição consolidada a partir da issue #98, do DPac-03, do DCmp do back-end, do PIhc e das decisões arquiteturais. Questão: Apêndice II, Seção II.15. | [DCmp-11 a DCmp-19 do frontend](../arquitetura/5-modelagem/n3-componentes/DCmp_Frontend.md) (#98), Referências |
| REF-105 | ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para redigir a primeira versão dos diagramas de classes DCla-01 a DCla-29 e de suas descrições a partir da issue #103, dos DCmp (#97, #98), do ECBD (#99), do EOBD (#102) e das decisões arquiteturais (#80), e para atualizar a Tabela 1 do guia de padrões. Questão: Apêndice II, Seção II.16. | [DCla do backend](../arquitetura/5-modelagem/n4-codigo/DCla_Backend.md) e [DCla do frontend](../arquitetura/5-modelagem/n4-codigo/DCla_Frontend.md) (#103), Referências; [Guia de padrões](../arquitetura/Padroes.md) (#79), seção 10 |
| REF-106 | ANTHROPIC. Claude (modelo Claude Opus 5.5). Disponível em: https://claude.ai. Acesso em: 08 dez. 2026. Usado para redigir a primeira versão dos diagramas de sequência entre componentes DSeq-01 a DSeq-12 e de sua descrição a partir da issue #100, dos DCmp (#97, #98), do ECBD (#99), do EOBD (#102), dos casos de uso e das decisões arquiteturais, e para aplicar os ajustes da revisão do PR #141. Questão: Apêndice II, Seção II.17. | [DSeq entre componentes – parte 1](../arquitetura/5-modelagem/n3-componentes/DSeq_Componentes_Parte_1.md) (#100), seção 18 |
| REF-107 | ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para revisar o PR #140 e corrigir os DCla-05, DCla-06 e DCla-13 (emissor oculto também no modo anônimo, ADR-10, item 1), gerar de novo as imagens dos DCla-05, DCla-06, DCla-10 e DCla-13 e resolver o conflito de mesclagem com a `main`. Questão: Apêndice II, Seção II.18. | [DCla do backend](../arquitetura/5-modelagem/n4-codigo/DCla_Backend.md) (#103), Referências |
| REF-108 | ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para redigir a primeira versão dos diagramas de sequência de operações de classe DSeq-31 a DSeq-33 e de sua descrição a partir da issue #104, dos DCla (#103), dos casos de uso UC-08, UC-14 e UC-16 e do ADR-10, e para acrescentar as assinaturas `medicoesDoCiclo` (DCla-11) e os parâmetros de `ConsolidadorResultados.consolidar` (DCla-08). Questão: Apêndice II, Seção II.19. | [DSeq de operações de classe](../arquitetura/5-modelagem/n4-codigo/DSeq_Operacoes_de_Classe.md) (#104), seção 9; [DCla do backend](../arquitetura/5-modelagem/n4-codigo/DCla_Backend.md) (#103), Referências |
| REF-109 | ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para redigir a primeira versão dos contratos de operação CTR-01 a CTR-03 a partir da issue #105, dos DSeq-31 a DSeq-33 (#104), dos DCla (#103), dos casos de uso UC-08, UC-14 e UC-16 e das decisões arquiteturais, e para revisar os PRs #140, #141 e #143. Questão: Apêndice II, Seção II.20. | [Contratos de operação](../arquitetura/5-modelagem/n4-codigo/CTR_Contratos_de_Operacao.md) (#105), seção 8 |
| REF-110 | ANTHROPIC. Claude Code (modelo Claude Sonnet 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para gerar os DSeq-15 a DSeq-29 e a descrição consolidada a partir da issue #101, dos casos de uso, do DCmp, do DDC, do EOBD e das decisões arquiteturais, e para aplicar os ajustes das revisões. Questão: Apêndice II, Seção II.21. | [DSeq entre componentes – parte 2](../arquitetura/5-modelagem/n3-componentes/DSeq_Componentes_Parte_2.md) (#101), Referências |
| REF-111 | ANTHROPIC. Claude (modelo Claude Opus 5.5). Disponível em: https://claude.ai. Acesso em: 08 dez. 2026. Usado para escrever o script que gera a matriz de rastreabilidade da arquitetura, redigir a sua descrição e conferir os itens a a j do checklist de consistência a partir da issue #106, e para nomear nos DSeq-02 e DSeq-05 as classes do ECBD que faltavam. Questão: Apêndice II, Seção II.22. | [Matriz de rastreabilidade da arquitetura](../arquitetura/2-stakeholders/Matriz_Rastreabilidade_Arquitetura.md) (#106), seção 8; [`scripts/gerar_matriz_arquitetura.py`](../../scripts/gerar_matriz_arquitetura.py); [DSeq entre componentes – parte 1](../arquitetura/5-modelagem/n3-componentes/DSeq_Componentes_Parte_1.md) (#100), versão 1.1 |

---

## 9. Referências sugeridas ainda não usadas

A issue #107 sugere as fontes abaixo. Elas entram nas seções 2 a 5 quando algum artefato da 2ª etapa as citar, com os dados da edição efetivamente consultada.

| Fonte sugerida | Onde deve ser usada | Situação |
|---|---|---|
| ISO/IEC/IEEE 12207 (processos de ciclo de vida de software) | Introdução (#81) | Ainda não citada |
| LARMAN, cap. 11 (contratos de operação) | Contratos CTR-01 a CTR-03 (#105) | Citado no guia de padrões (#79) e nos contratos CTR-01 a CTR-03 (#105), REF-01 |
| RFC 9110 (semântica do HTTP: métodos, cabeçalhos e status) | Seção 4 – ambiente operacional web (#84, #85) | Citada pelas seções 4.1 (#84), 4.2 (#85) e 4.3 (#86), REF-56 |

---

## 10. Histórico de revisões

| Versão | Data | Autor(a) | Alteração |
|---|---|---|---|
| 1.0 | 22/11/2026 | Isadora Yasmim da Silva | Versão inicial: referências consolidadas dos artefatos da 1ª etapa e das decisões arquiteturais (#80), com os usos de IA registrados no Apêndice II (issue #107) |
| 1.1 | 07/12/2026 | Davi Augusto Ferreira de Carvalho | Referências do guia de padrões (#79): REF-25, REF-26, REF-54, REF-55 e REF-94; cap. 11 acrescentado à REF-01 |
| 1.2 | 08/12/2026 | Davi Augusto Ferreira de Carvalho | REF-95: uso de IA no DImp-01 (#87) |
| 1.3 | 08/12/2026 | Davi Augusto Ferreira de Carvalho | REF-96: uso de IA nos DCdu (#89) |
| 1.4 | 08/12/2026 | Davi Augusto Ferreira de Carvalho | REF-77 (ISO/IEC/IEEE 42010) e REF-97 (uso de IA) da seção 2 (#82); seção 2 acrescentada ao uso da REF-30 |
| 1.5 | 08/12/2026 | Davi Augusto Ferreira de Carvalho | REF-98: uso de IA nos casos de uso UC-15 a UC-18 (#93) |
| 1.6 | 08/12/2026 | Isadora Yasmim da Silva | REF-99: uso de IA nos DPac (#90); DPac acrescentado em "Usada em" da REF-01, REF-26 e REF-30; REF-100: uso de IA na revisão do PR #130 |
| 1.7 | 08/12/2026 | Júlia de Souza Nascimento | REF-101: uso de IA na revisão das telas do PIhc (#96) |
| 1.8 | 08/12/2026 | Ana Luísa Pereira dos Santos | REF-102: uso de IA no ECBD (DCD e DDC, #99) |
| 1.9 | 08/12/2026 | Ana Luísa Pereira dos Santos | REF-78: documentação do PostgreSQL 17; REF-103: uso de IA no EOBD (#102) |
| 1.10 | 08/12/2026 | Isadora Yasmim da Silva | REF-105 e REF-107: uso de IA nos DCla e na revisão do PR #140 (#103); DCla acrescentados em "Usada em" da REF-01, REF-26 e REF-55 |
| 1.11 | 08/12/2026 | Davi Augusto Ferreira de Carvalho | REF-106: uso de IA nos DSeq entre componentes, parte 1 (#100); cap. 15 acrescentado à REF-01; DSeq em "Usada em" da REF-01, REF-23, REF-26 e REF-55 |
| 1.12 | 08/12/2026 | Isadora Yasmim da Silva | REF-108: uso de IA nos DSeq de operações de classe (#104); DSeq-31 a DSeq-33 acrescentados em "Usada em" da REF-01, REF-26 e REF-55 |
| 1.13 | 08/12/2026 | Verônica Ribeiro Oliveira Palmeira | REF-109: uso de IA nos contratos de operação (#105); contratos acrescentados em "Usada em" da REF-01 e da REF-23; situação do cap. 11 do Larman atualizada na seção 9; versão do cabeçalho alinhada ao histórico |
| 1.14 | 08/12/2026 | Ana Luísa Pereira dos Santos | REF-110: uso de IA nos DSeq entre componentes, parte 2 (#101); parte 2 acrescentada em "Usada em" da REF-01, REF-26 e REF-55 |
| 1.15 | 08/12/2026 | Davi Augusto Ferreira de Carvalho | REF-111: uso de IA na matriz de rastreabilidade da arquitetura (#106) |
