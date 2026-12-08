# Diagramas de componentes do backend

**Projeto:** Sistema Web de Feedback e Gestão de Competências (Trilha) · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Versão:** 1.0 · **Data:** 08/12/2026 · **Issue:** #97 · **Autora:** Isadora Yasmim da Silva · **Revisora:** Júlia de Souza Nascimento

| Item | Descrição |
|---|---|
| Tipo e natureza | Diagramas UML 2.5 de componentes do backend modular |
| Propósito | Detalhar componentes, interfaces fornecidas e requeridas, dependências de persistência e sistemas externos por pacote |
| Público-alvo | Equipe de desenvolvimento, revisora e autores dos ECBD (#99), DSeq (#100, #101) e DCla (#103) |
| Uso no documento final | Seção 5 – N3 (Componentes) |
| Identificadores | `DCmp-01` a `DCmp-09` |

## Sumário

- [DCmp-01 – Organização](#dcmp-01--organização)
- [DCmp-02 – Competências](#dcmp-02--competências)
- [DCmp-03 – Feedback](#dcmp-03--feedback)
- [DCmp-04 – Avaliação](#dcmp-04--avaliação)
- [DCmp-05 – Desenvolvimento](#dcmp-05--desenvolvimento)
- [DCmp-06 – Análise](#dcmp-06--análise)
- [DCmp-07 – Privacidade](#dcmp-07--privacidade)
- [DCmp-08 – Notificação](#dcmp-08--notificação)
- [DCmp-09 – Compartilhado](#dcmp-09--compartilhado)

## Convenções e escopo

Cada figura detalha um pacote do DPac-02 e está implantada no único artefato `API REST e rotinas (JAR Spring Boot 3)` do DImp-01. As dependências entre módulos atravessam somente interfaces de serviços da camada `aplicacao`; persistência não atravessa fronteiras. As setas para banco indicam os componentes que dependem do esquema, não propriedade física do servidor. `analise` é somente leitura e não possui esquema próprio.

No PlantUML, interfaces fornecidas são conectadas ao componente que as implementa; conexões tracejadas indicam dependência requerida. Interfaces transversais `Auditoria`, `Notificador`, `DadosDoTitular` e `ConsultaCiclo` são declaradas por `compartilhado` e implementadas pelos módulos indicados no DPac-02. Sistemas externos dentro desta versão: serviço de e-mail via SMTP com TLS (DCmp-08) e canal de denúncias como URL HTTPS configurada em `organizacao`, aberta pelo navegador sem troca de dados com o backend (DCmp-01), conforme ADR-13. A agenda corporativa está fora do escopo.

## DCmp – Diagramas por pacote

### DCmp-01 – Organização

| Campo | Valor |
|---|---|
| Identificador | `DCmp-01` |
| Título | Componentes do pacote `trilha.organizacao` |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar os componentes, seus contratos, dependências e persistência de `organizacao` |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Isadora Yasmim da Silva |
| Revisora | Júlia de Souza Nascimento |
| Referências | ADR-07, ADR-09; RF-001 a RF-005, RF-002, UC-01, UC-02; DPac-02, DImp-01, ADR-13 |
| Fonte | [`DCmp-01_Organizacao.puml`](DCmp-01_Organizacao.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 1 – Componentes do pacote `organizacao` (DCmp-01).**

![DCmp-01 – Componentes do pacote organizacao](img/DCmp-01_Organizacao.png)

Fonte: elaborado pelo grupo (2026), com base no DPac-02 e nos ADR citados.

#### Descrição

Autenticação, usuários, hierarquia e importação CSV. O pacote é parte do monólito modular implantado como JAR Spring Boot 3 no servidor de aplicação do DImp-01. Componentes de API recebem e devolvem DTOs; regras ficam na aplicação e domínio; acesso a dados fica restrito ao repositório do pacote.

#### Elementos

| Componente ou interface | Tipo | Responsabilidade ou contrato | Persistência |
|---|---|---|---|
| `AuthService` | Componente de aplicação | Implementa serviços públicos do pacote conforme a responsabilidade descrita | `trilha` |
| `OrganizacaoService` | Componente de aplicação | Implementa serviços públicos do pacote conforme a responsabilidade descrita | `trilha` |
| Repositórios e domínio | Componentes internos | Persistem e aplicam regras às entidades: Colaborador, PerfilColaborador, Cargo, Equipe, ImportacaoCadastro, ConfiguracaoOrganizacao | `trilha` |

#### Decisões e observações

- Dependências de pacote seguem a Tabela 3 do DPac-02; os componentes não acessam repositórios nem tabelas de outro módulo.
- Esquema usado: `trilha`. Acesso por JDBC/TLS com o papel `app`.
- O canal de denúncias aparece em DCmp-01 como destino configurado, mas o link HTTPS é aberto pelo navegador, sem chamada nem troca de dados com o backend. O serviço de e-mail aparece em DCmp-08, ligado por SMTP com TLS.
- Dados ou operações de avaliação/feedback que preservam identidade são isolados conforme ADR-10; nenhum registro técnico associa usuário ao conteúdo de resposta.

#### Rastreabilidade

| Requisito ou decisão | Elemento do diagrama |
|---|---|
| ADR-07, ADR-09 | Componentes, fronteiras e interfaces do pacote |
| RF-001 a RF-005, RF-002, UC-01, UC-02 | Serviços públicos e repositórios do módulo |
| ADR-05 | Componentes que acessam persistência ligados ao esquema e papel correspondente |
| ADR-13 | Serviço de e-mail por SMTP com TLS (DCmp-08); canal de denúncias por link HTTPS aberto pelo navegador (DCmp-01) |

### DCmp-02 – Competências

| Campo | Valor |
|---|---|
| Identificador | `DCmp-02` |
| Título | Componentes do pacote `trilha.competencias` |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar os componentes, seus contratos, dependências e persistência de `competencias` |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Isadora Yasmim da Silva |
| Revisora | Júlia de Souza Nascimento |
| Referências | ADR-01, ADR-09; UC-03 a UC-05; DPac-02, DImp-01, ADR-13 |
| Fonte | [`DCmp-02_Competencias.puml`](DCmp-02_Competencias.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 2 – Componentes do pacote `competencias` (DCmp-02).**

![DCmp-02 – Componentes do pacote competencias](img/DCmp-02_Competencias.png)

Fonte: elaborado pelo grupo (2026), com base no DPac-02 e nos ADR citados.

#### Descrição

Catálogo de competências, níveis e questionários. O pacote é parte do monólito modular implantado como JAR Spring Boot 3 no servidor de aplicação do DImp-01. Componentes de API recebem e devolvem DTOs; regras ficam na aplicação e domínio; acesso a dados fica restrito ao repositório do pacote.

#### Elementos

| Componente ou interface | Tipo | Responsabilidade ou contrato | Persistência |
|---|---|---|---|
| `CompetenciaService` | Componente de aplicação | Implementa serviços públicos do pacote conforme a responsabilidade descrita | `trilha` |
| Repositórios e domínio | Componentes internos | Persistem e aplicam regras às entidades: Competencia, CargoCompetencia, CompetenciaAtribuida, Questionario, Pergunta | `trilha` |

#### Decisões e observações

- Dependências de pacote seguem a Tabela 3 do DPac-02; os componentes não acessam repositórios nem tabelas de outro módulo.
- Esquema usado: `trilha`. Acesso por JDBC/TLS com o papel `app`.
- O canal de denúncias aparece em DCmp-01 como destino configurado, mas o link HTTPS é aberto pelo navegador, sem chamada nem troca de dados com o backend. O serviço de e-mail aparece em DCmp-08, ligado por SMTP com TLS.
- Dados ou operações de avaliação/feedback que preservam identidade são isolados conforme ADR-10; nenhum registro técnico associa usuário ao conteúdo de resposta.

#### Rastreabilidade

| Requisito ou decisão | Elemento do diagrama |
|---|---|
| ADR-01, ADR-09 | Componentes, fronteiras e interfaces do pacote |
| UC-03 a UC-05 | Serviços públicos e repositórios do módulo |
| ADR-05 | Componentes que acessam persistência ligados ao esquema e papel correspondente |
| ADR-13 | Serviço de e-mail por SMTP com TLS (DCmp-08); canal de denúncias por link HTTPS aberto pelo navegador (DCmp-01) |

### DCmp-03 – Feedback

| Campo | Valor |
|---|---|
| Identificador | `DCmp-03` |
| Título | Componentes do pacote `trilha.feedback` |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar os componentes, seus contratos, dependências e persistência de `feedback` |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Isadora Yasmim da Silva |
| Revisora | Júlia de Souza Nascimento |
| Referências | ADR-01, ADR-06, ADR-09, ADR-10; UC-06 a UC-12; DPac-02, DImp-01, ADR-13 |
| Fonte | [`DCmp-03_Feedback.puml`](DCmp-03_Feedback.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 3 – Componentes do pacote `feedback` (DCmp-03).**

![DCmp-03 – Componentes do pacote feedback](img/DCmp-03_Feedback.png)

Fonte: elaborado pelo grupo (2026), com base no DPac-02 e nos ADR citados.

#### Descrição

Fatos, feedbacks, solicitações, sessões e histórico. O pacote é parte do monólito modular implantado como JAR Spring Boot 3 no servidor de aplicação do DImp-01. Componentes de API recebem e devolvem DTOs; regras ficam na aplicação e domínio; acesso a dados fica restrito ao repositório do pacote.

#### Elementos

| Componente ou interface | Tipo | Responsabilidade ou contrato | Persistência |
|---|---|---|---|
| `FeedbackService` | Componente de aplicação | Implementa serviços públicos do pacote conforme a responsabilidade descrita | `trilha` |
| Repositórios e domínio | Componentes internos | Persistem e aplicam regras às entidades: Fato, Feedback, VersaoFeedback, FeedbackFato, FeedbackCompetencia, MembroFeedbackEquipe, DestinatarioVisibilidade, DisponibilidadeAgenda, TermoOfensivo, Replica, SolicitacaoFeedback, DestinatarioSolicitacao, SessaoFeedback, ParticipanteSessao | `trilha` |

#### Decisões e observações

- Dependências de pacote seguem a Tabela 3 do DPac-02; os componentes não acessam repositórios nem tabelas de outro módulo.
- Esquema usado: `trilha`. Acesso por JDBC/TLS com o papel `app`.
- O canal de denúncias aparece em DCmp-01 como destino configurado, mas o link HTTPS é aberto pelo navegador, sem chamada nem troca de dados com o backend. O serviço de e-mail aparece em DCmp-08, ligado por SMTP com TLS.
- Dados ou operações de avaliação/feedback que preservam identidade são isolados conforme ADR-10; nenhum registro técnico associa usuário ao conteúdo de resposta.

#### Rastreabilidade

| Requisito ou decisão | Elemento do diagrama |
|---|---|
| ADR-01, ADR-06, ADR-09, ADR-10 | Componentes, fronteiras e interfaces do pacote |
| UC-06 a UC-12 | Serviços públicos e repositórios do módulo |
| ADR-05 | Componentes que acessam persistência ligados ao esquema e papel correspondente |
| ADR-13 | Serviço de e-mail por SMTP com TLS (DCmp-08); canal de denúncias por link HTTPS aberto pelo navegador (DCmp-01) |

### DCmp-04 – Avaliação

| Campo | Valor |
|---|---|
| Identificador | `DCmp-04` |
| Título | Componentes do pacote `trilha.avaliacao` |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar os componentes, seus contratos, dependências e persistência de `avaliacao` |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Isadora Yasmim da Silva |
| Revisora | Júlia de Souza Nascimento |
| Referências | ADR-01, ADR-09, ADR-10; UC-13 a UC-17; DPac-02, DImp-01, ADR-13 |
| Fonte | [`DCmp-04_Avaliacao.puml`](DCmp-04_Avaliacao.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 4 – Componentes do pacote `avaliacao` (DCmp-04).**

![DCmp-04 – Componentes do pacote avaliacao](img/DCmp-04_Avaliacao.png)

Fonte: elaborado pelo grupo (2026), com base no DPac-02 e nos ADR citados.

#### Descrição

Ciclos, convites, respostas, consolidação e moderação. O pacote é parte do monólito modular implantado como JAR Spring Boot 3 no servidor de aplicação do DImp-01. Componentes de API recebem e devolvem DTOs; regras ficam na aplicação e domínio; acesso a dados fica restrito ao repositório do pacote.

#### Elementos

| Componente ou interface | Tipo | Responsabilidade ou contrato | Persistência |
|---|---|---|---|
| `AvaliacaoService` | Componente de aplicação | Implementa serviços públicos do pacote conforme a responsabilidade descrita | `trilha` |
| `ConsultaCiclo` | Componente de aplicação | Implementa serviços públicos do pacote conforme a responsabilidade descrita | `trilha` |
| Repositórios e domínio | Componentes internos | Persistem e aplicam regras às entidades: CicloAvaliacao, AvaliadoCiclo, CicloCompetencia, ObjetivoCiclo, ModalidadeCiclo, ConviteAvaliacao, RespostaAvaliacao, ItemResposta, ResultadoConsolidado | `trilha` |

#### Decisões e observações

- Dependências de pacote seguem a Tabela 3 do DPac-02; os componentes não acessam repositórios nem tabelas de outro módulo.
- Esquema usado: `trilha`. Acesso por JDBC/TLS com o papel `app`.
- O canal de denúncias aparece em DCmp-01 como destino configurado, mas o link HTTPS é aberto pelo navegador, sem chamada nem troca de dados com o backend. O serviço de e-mail aparece em DCmp-08, ligado por SMTP com TLS.
- Dados ou operações de avaliação/feedback que preservam identidade são isolados conforme ADR-10; nenhum registro técnico associa usuário ao conteúdo de resposta.

#### Rastreabilidade

| Requisito ou decisão | Elemento do diagrama |
|---|---|
| ADR-01, ADR-09, ADR-10 | Componentes, fronteiras e interfaces do pacote |
| UC-13 a UC-17 | Serviços públicos e repositórios do módulo |
| ADR-05 | Componentes que acessam persistência ligados ao esquema e papel correspondente |
| ADR-13 | Serviço de e-mail por SMTP com TLS (DCmp-08); canal de denúncias por link HTTPS aberto pelo navegador (DCmp-01) |

### DCmp-05 – Desenvolvimento

| Campo | Valor |
|---|---|
| Identificador | `DCmp-05` |
| Título | Componentes do pacote `trilha.desenvolvimento` |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar os componentes, seus contratos, dependências e persistência de `desenvolvimento` |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Isadora Yasmim da Silva |
| Revisora | Júlia de Souza Nascimento |
| Referências | ADR-01, ADR-06, ADR-09; UC-18 a UC-21; DPac-02, DImp-01, ADR-13 |
| Fonte | [`DCmp-05_Desenvolvimento.puml`](DCmp-05_Desenvolvimento.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 5 – Componentes do pacote `desenvolvimento` (DCmp-05).**

![DCmp-05 – Componentes do pacote desenvolvimento](img/DCmp-05_Desenvolvimento.png)

Fonte: elaborado pelo grupo (2026), com base no DPac-02 e nos ADR citados.

#### Descrição

Planos de ação, metas, check-ins, indicadores e prazos. O pacote é parte do monólito modular implantado como JAR Spring Boot 3 no servidor de aplicação do DImp-01. Componentes de API recebem e devolvem DTOs; regras ficam na aplicação e domínio; acesso a dados fica restrito ao repositório do pacote.

#### Elementos

| Componente ou interface | Tipo | Responsabilidade ou contrato | Persistência |
|---|---|---|---|
| `DesenvolvimentoService` | Componente de aplicação | Implementa serviços públicos do pacote conforme a responsabilidade descrita | `trilha` |
| Repositórios e domínio | Componentes internos | Persistem e aplicam regras às entidades: Meta, Indicador, MedicaoIndicador, ConfiguracaoCheckIn, CheckIn, CheckInMeta, CheckInPlano, PlanoAcao, AcaoPlano, PontoMonitoramento | `trilha` |

#### Decisões e observações

- Dependências de pacote seguem a Tabela 3 do DPac-02; os componentes não acessam repositórios nem tabelas de outro módulo.
- Esquema usado: `trilha`. Acesso por JDBC/TLS com o papel `app`.
- O canal de denúncias aparece em DCmp-01 como destino configurado, mas o link HTTPS é aberto pelo navegador, sem chamada nem troca de dados com o backend. O serviço de e-mail aparece em DCmp-08, ligado por SMTP com TLS.
- Dados ou operações de avaliação/feedback que preservam identidade são isolados conforme ADR-10; nenhum registro técnico associa usuário ao conteúdo de resposta.

#### Rastreabilidade

| Requisito ou decisão | Elemento do diagrama |
|---|---|
| ADR-01, ADR-06, ADR-09 | Componentes, fronteiras e interfaces do pacote |
| UC-18 a UC-21 | Serviços públicos e repositórios do módulo |
| ADR-05 | Componentes que acessam persistência ligados ao esquema e papel correspondente |
| ADR-13 | Serviço de e-mail por SMTP com TLS (DCmp-08); canal de denúncias por link HTTPS aberto pelo navegador (DCmp-01) |

### DCmp-06 – Análise

| Campo | Valor |
|---|---|
| Identificador | `DCmp-06` |
| Título | Componentes do pacote `trilha.analise` |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar os componentes, seus contratos, dependências e persistência de `analise` |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Isadora Yasmim da Silva |
| Revisora | Júlia de Souza Nascimento |
| Referências | ADR-01, ADR-09, RNF-020; UC-22 a UC-24; DPac-02, DImp-01, ADR-13 |
| Fonte | [`DCmp-06_Analise.puml`](DCmp-06_Analise.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 6 – Componentes do pacote `analise` (DCmp-06).**

![DCmp-06 – Componentes do pacote analise](img/DCmp-06_Analise.png)

Fonte: elaborado pelo grupo (2026), com base no DPac-02 e nos ADR citados.

#### Descrição

Consultas agregadas para painéis e histórico, sem escrita própria. O pacote é parte do monólito modular implantado como JAR Spring Boot 3 no servidor de aplicação do DImp-01. Componentes de API recebem e devolvem DTOs; regras ficam na aplicação e domínio; acesso a dados fica restrito ao repositório do pacote.

#### Elementos

| Componente ou interface | Tipo | Responsabilidade ou contrato | Persistência |
|---|---|---|---|
| `AnaliseService` | Componente de aplicação | Implementa serviços públicos do pacote conforme a responsabilidade descrita | `—` |
| Repositórios e domínio | Componentes internos | Persistem e aplicam regras às entidades: Nenhuma; leitura dos módulos de origem | `—` |

#### Decisões e observações

- Dependências de pacote seguem a Tabela 3 do DPac-02; os componentes não acessam repositórios nem tabelas de outro módulo.
- Esquema usado: `—`. Nenhum esquema próprio; as leituras são feitas pelas interfaces de consulta dos módulos de origem.
- O canal de denúncias aparece em DCmp-01 como destino configurado, mas o link HTTPS é aberto pelo navegador, sem chamada nem troca de dados com o backend. O serviço de e-mail aparece em DCmp-08, ligado por SMTP com TLS.
- Dados ou operações de avaliação/feedback que preservam identidade são isolados conforme ADR-10; nenhum registro técnico associa usuário ao conteúdo de resposta.

#### Rastreabilidade

| Requisito ou decisão | Elemento do diagrama |
|---|---|
| ADR-01, ADR-09, RNF-020 | Componentes, fronteiras e interfaces do pacote |
| UC-22 a UC-24 | Serviços públicos e repositórios do módulo |
| ADR-05 | Componentes que acessam persistência ligados ao esquema e papel correspondente |
| ADR-13 | Serviço de e-mail por SMTP com TLS (DCmp-08); canal de denúncias por link HTTPS aberto pelo navegador (DCmp-01) |

### DCmp-07 – Privacidade

| Campo | Valor |
|---|---|
| Identificador | `DCmp-07` |
| Título | Componentes do pacote `trilha.privacidade` |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar os componentes, seus contratos, dependências e persistência de `privacidade` |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Isadora Yasmim da Silva |
| Revisora | Júlia de Souza Nascimento |
| Referências | ADR-05, ADR-10, ADR-11, ADR-12; UC-25 a UC-30; DPac-02, DImp-01, ADR-13 |
| Fonte | [`DCmp-07_Privacidade.puml`](DCmp-07_Privacidade.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 7 – Componentes do pacote `privacidade` (DCmp-07).**

![DCmp-07 – Componentes do pacote privacidade](img/DCmp-07_Privacidade.png)

Fonte: elaborado pelo grupo (2026), com base no DPac-02 e nos ADR citados.

#### Descrição

Consentimentos, direitos do titular, retenção, auditoria e vínculo confidencial. O pacote é parte do monólito modular implantado como JAR Spring Boot 3 no servidor de aplicação do DImp-01. Componentes de API recebem e devolvem DTOs; regras ficam na aplicação e domínio; acesso a dados fica restrito ao repositório do pacote.

#### Elementos

| Componente ou interface | Tipo | Responsabilidade ou contrato | Persistência |
|---|---|---|---|
| `PrivacidadeService` | Componente de aplicação | Implementa serviços públicos do pacote conforme a responsabilidade descrita | `trilha, auditoria, confidencial` |
| `Auditoria` | Componente de aplicação | Implementa serviços públicos do pacote conforme a responsabilidade descrita | `trilha, auditoria, confidencial` |
| `DadosDoTitular` | Componente de aplicação | Implementa serviços públicos do pacote conforme a responsabilidade descrita | `trilha, auditoria, confidencial` |
| Repositórios e domínio | Componentes internos | Persistem e aplicam regras às entidades: SolicitacaoTitular, Consentimento, RegistroAuditoria, VinculoConfidencial | `trilha, auditoria, confidencial` |
| `VinculoConfidencial` | Componente confidencial | Único componente que obtém `K_vinculo` e usa `app_confidencial`; registra auditoria antes de revelar identidade | `confidencial` |

#### Decisões e observações

- Dependências de pacote seguem a Tabela 3 do DPac-02; os componentes não acessam repositórios nem tabelas de outro módulo.
- Esquema usado: `trilha, auditoria, confidencial`. Acesso por JDBC/TLS com o papel `app`.
- O canal de denúncias aparece em DCmp-01 como destino configurado, mas o link HTTPS é aberto pelo navegador, sem chamada nem troca de dados com o backend. O serviço de e-mail aparece em DCmp-08, ligado por SMTP com TLS.
- Dados ou operações de avaliação/feedback que preservam identidade são isolados conforme ADR-10; nenhum registro técnico associa usuário ao conteúdo de resposta.

#### Rastreabilidade

| Requisito ou decisão | Elemento do diagrama |
|---|---|
| ADR-05, ADR-10, ADR-11, ADR-12 | Componentes, fronteiras e interfaces do pacote |
| UC-25 a UC-30 | Serviços públicos e repositórios do módulo |
| ADR-05 | Componentes que acessam persistência ligados ao esquema e papel correspondente |
| ADR-13 | Serviço de e-mail por SMTP com TLS (DCmp-08); canal de denúncias por link HTTPS aberto pelo navegador (DCmp-01) |

### DCmp-08 – Notificação

| Campo | Valor |
|---|---|
| Identificador | `DCmp-08` |
| Título | Componentes do pacote `trilha.notificacao` |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar os componentes, seus contratos, dependências e persistência de `notificacao` |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Isadora Yasmim da Silva |
| Revisora | Júlia de Souza Nascimento |
| Referências | ADR-06, ADR-13; UC-31; DPac-02, DImp-01, ADR-13 |
| Fonte | [`DCmp-08_Notificacao.puml`](DCmp-08_Notificacao.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 8 – Componentes do pacote `notificacao` (DCmp-08).**

![DCmp-08 – Componentes do pacote notificacao](img/DCmp-08_Notificacao.png)

Fonte: elaborado pelo grupo (2026), com base no DPac-02 e nos ADR citados.

#### Descrição

Notificações internas, preferências, caixa de saída e envio SMTP. O pacote é parte do monólito modular implantado como JAR Spring Boot 3 no servidor de aplicação do DImp-01. Componentes de API recebem e devolvem DTOs; regras ficam na aplicação e domínio; acesso a dados fica restrito ao repositório do pacote.

#### Elementos

| Componente ou interface | Tipo | Responsabilidade ou contrato | Persistência |
|---|---|---|---|
| `Notificador` | Componente de aplicação | Implementa serviços públicos do pacote conforme a responsabilidade descrita | `trilha` |
| Repositórios e domínio | Componentes internos | Persistem e aplicam regras às entidades: Notificacao, PreferenciaNotificacao, SaidaEmail | `trilha` |
| `AdaptadorSMTP` | Adaptador externo | Envia itens da caixa de saída por SMTP com TLS; e-mails não contêm conteúdo de feedback nem identidade do emissor | `trilha` |

#### Decisões e observações

- Dependências de pacote seguem a Tabela 3 do DPac-02; os componentes não acessam repositórios nem tabelas de outro módulo.
- Esquema usado: `trilha`. Acesso por JDBC/TLS com o papel `app`.
- O canal de denúncias aparece em DCmp-01 como destino configurado, mas o link HTTPS é aberto pelo navegador, sem chamada nem troca de dados com o backend. O serviço de e-mail aparece em DCmp-08, ligado por SMTP com TLS.
- Dados ou operações de avaliação/feedback que preservam identidade são isolados conforme ADR-10; nenhum registro técnico associa usuário ao conteúdo de resposta.

#### Rastreabilidade

| Requisito ou decisão | Elemento do diagrama |
|---|---|
| ADR-06, ADR-13 | Componentes, fronteiras e interfaces do pacote |
| UC-31 | Serviços públicos e repositórios do módulo |
| ADR-05 | Componentes que acessam persistência ligados ao esquema e papel correspondente |
| ADR-13 | Serviço de e-mail por SMTP com TLS (DCmp-08); canal de denúncias por link HTTPS aberto pelo navegador (DCmp-01) |

### DCmp-09 – Compartilhado

| Campo | Valor |
|---|---|
| Identificador | `DCmp-09` |
| Título | Componentes do pacote `trilha.compartilhado` |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar os componentes, seus contratos, dependências e persistência de `compartilhado` |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Isadora Yasmim da Silva |
| Revisora | Júlia de Souza Nascimento |
| Referências | ADR-04, ADR-06, ADR-08, ADR-11; ADR-04, ADR-06, ADR-08, ADR-11; DPac-02, DImp-01, ADR-13 |
| Fonte | [`DCmp-09_Compartilhado.puml`](DCmp-09_Compartilhado.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 9 – Componentes do pacote `compartilhado` (DCmp-09).**

![DCmp-09 – Componentes do pacote compartilhado](img/DCmp-09_Compartilhado.png)

Fonte: elaborado pelo grupo (2026), com base no DPac-02 e nos ADR citados.

#### Descrição

Segurança, sessão, CSRF, erros, criptografia K_dados e agendamento com trava. O pacote é parte do monólito modular implantado como JAR Spring Boot 3 no servidor de aplicação do DImp-01. Componentes de API recebem e devolvem DTOs; regras ficam na aplicação e domínio; acesso a dados fica restrito ao repositório do pacote.

#### Elementos

| Componente ou interface | Tipo | Responsabilidade ou contrato | Persistência |
|---|---|---|---|
| `Auditoria` | Componente de aplicação | Implementa serviços públicos do pacote conforme a responsabilidade descrita | `trilha` |
| `Notificador` | Componente de aplicação | Implementa serviços públicos do pacote conforme a responsabilidade descrita | `trilha` |
| `DadosDoTitular` | Componente de aplicação | Implementa serviços públicos do pacote conforme a responsabilidade descrita | `trilha` |
| `ConsultaCiclo (contratos)` | Componente de aplicação | Implementa serviços públicos do pacote conforme a responsabilidade descrita | `trilha` |
| Repositórios e domínio | Componentes internos | Persistem e aplicam regras às entidades: Sessao HTTP e trava de agendador (tabelas técnicas) | `trilha` |
| `AgendadorComTrava` | Componente interno | Executa rotinas Spring com trava no banco para apenas uma instância por rotina | `trilha` (tabelas técnicas) |
| Interfaces transversais | Contratos | `Auditoria`, `Notificador`, `DadosDoTitular` e `ConsultaCiclo`; compartilhado declara contratos, módulos aplicáveis implementam | — |

#### Decisões e observações

- Dependências de pacote seguem a Tabela 3 do DPac-02; os componentes não acessam repositórios nem tabelas de outro módulo.
- Esquema usado: `trilha`. Acesso por JDBC/TLS com o papel `app`.
- O canal de denúncias aparece em DCmp-01 como destino configurado, mas o link HTTPS é aberto pelo navegador, sem chamada nem troca de dados com o backend. O serviço de e-mail aparece em DCmp-08, ligado por SMTP com TLS.
- Dados ou operações de avaliação/feedback que preservam identidade são isolados conforme ADR-10; nenhum registro técnico associa usuário ao conteúdo de resposta.

#### Rastreabilidade

| Requisito ou decisão | Elemento do diagrama |
|---|---|
| ADR-04, ADR-06, ADR-08, ADR-11 | Componentes, fronteiras e interfaces do pacote |
| ADR-04, ADR-06, ADR-08, ADR-11 | Serviços públicos e repositórios do módulo |
| ADR-05 | Componentes que acessam persistência ligados ao esquema e papel correspondente |
| ADR-13 | Serviço de e-mail por SMTP com TLS (DCmp-08); canal de denúncias por link HTTPS aberto pelo navegador (DCmp-01) |

## Consistência com DImp-01 e DPac-02

| Verificação | Tratamento |
|---|---|
| Um DCmp por pacote do backend com componentes | DCmp-01 a DCmp-09 correspondem à Tabela 5 do DPac-02 |
| Implantação | Todos os componentes pertencem ao JAR Spring Boot 3 no servidor de aplicação do DImp-01 |
| Banco | Esquemas `trilha`, `auditoria` e `confidencial` correspondem aos esquemas no PostgreSQL 17 do DImp-01; DCmp-07 isola `app_confidencial` |
| Sistemas externos | SMTP com TLS em DCmp-08; canal de denúncias HTTPS é aberto pelo navegador, fora do backend; agenda corporativa fora desta versão |
| Componentes exibidos no DImp | O DImp implanta o JAR que contém os módulos DCmp-01 a DCmp-09; ver nota de correspondência no DImp-01 |

## Referências

- [Guia de padrões da arquitetura](../../Padroes.md) (#79).
- [Decisões arquiteturais e stack](../../Decisoes_Arquiteturais.md) (#80): ADR-01, ADR-04 a ADR-13.
- [DImp-01 – Implantação](../n1-contexto/DImp-01_Implantacao.md) (#87).
- [DPac-02 – Módulos de negócio](../n2-containers/DPac_Pacotes.md) (#90), especialmente as regras de dependência e as Tabelas 3, 5 e 6.

## Histórico de revisões

| Versão | Data | Autora | Alteração |
|---|---|---|---|
| 1.0 | 08/12/2026 | Isadora Yasmim da Silva | Versão inicial dos DCmp-01 a DCmp-09 (issue #97) |
