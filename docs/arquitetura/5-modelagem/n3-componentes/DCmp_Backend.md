# Diagramas de componentes do backend

**Projeto:** Sistema Web de Feedback e Gestão de Competências (Trilha) · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Versão:** 1.1 · **Data:** 08/12/2026 · **Issue:** #97 · **Autora:** Isadora Yasmim da Silva · **Revisora:** Júlia de Souza Nascimento

| Item | Descrição |
|---|---|
| Tipo e natureza | Diagramas UML 2.5 de componentes do backend modular |
| Propósito | Detalhar componentes, interfaces fornecidas/requeridas e dependências de persistência de cada pacote |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos ECBD (#99), DSeq (#100, #101) e DCla (#103) |
| Uso no documento final | Seção 5 – N3 (Componentes) |
| Identificadores | `DCmp-01` a `DCmp-09` |

## Sumário

- [DCmp-01 – Organizacao](#dcmp-01--organizacao)
- [DCmp-02 – Competencias](#dcmp-02--competencias)
- [DCmp-03 – Feedback](#dcmp-03--feedback)
- [DCmp-04 – Avaliacao](#dcmp-04--avaliacao)
- [DCmp-05 – Desenvolvimento](#dcmp-05--desenvolvimento)
- [DCmp-06 – Analise](#dcmp-06--analise)
- [DCmp-07 – Privacidade](#dcmp-07--privacidade)
- [DCmp-08 – Notificacao](#dcmp-08--notificacao)
- [DCmp-09 – Compartilhado](#dcmp-09--compartilhado)

## Convenções e escopo

Cada diagrama mostra componentes de um pacote do DPac-02; todos pertencem ao JAR Spring Boot 3 implantado no DImp-01. Os pacotes de negócio dependem de `organizacao` para consultar colaboradores, hierarquia e perfis, e usam `compartilhado` para contratos e mecanismos transversais. Dependências entre módulos usam apenas serviços da camada de aplicação; nenhum pacote acessa repositórios ou tabelas de outro pacote.

As setas tracejadas para interfaces indicam contratos requeridos; a ligação sólida da interface a um componente indica implementação. As interfaces `Auditoria`, `Notificador`, `DadosDoTitular` e `ConsultaCiclo` são declaradas por `compartilhado` e implementadas pelos módulos apontados nas tabelas abaixo. `analise` é somente leitura e não possui esquema próprio.

Os únicos sistemas externos nesta versão são o serviço de e-mail, integrado por SMTP com TLS (DCmp-08), e o canal de denúncias, aberto pelo navegador por link HTTPS, sem chamada do backend (DCmp-01). A agenda corporativa está fora do escopo (ADR-13).

## DCmp – Diagramas por pacote

### DCmp-01 – Organização

| Campo | Valor |
|---|---|
| Identificador | `DCmp-01` |
| Título | Componentes do pacote `trilha.organizacao` |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Autenticação e autorização de sessão; execução de cadastros, hierarquia e importação CSV. |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Isadora Yasmim da Silva |
| Revisora | Júlia de Souza Nascimento |
| Referências | ADR-07, ADR-09, ADR-13; UC-01, UC-02; RF-001, RF-002, RF-003, RF-064; RN-009; DPac-02, DImp-01 |
| Fonte | [`DCmp-01_Organizacao.puml`](DCmp-01_Organizacao.puml) |
| Versão | 1.1 (08/12/2026) |

**Figura 1 – Componentes do pacote `organizacao` (DCmp-01).**

![DCmp-01 – Componentes do pacote organizacao](img/DCmp-01_Organizacao.png)

Fonte: elaborado pelo grupo (2026).

#### Descrição

Autentica usuários; administra colaboradores, cargos, equipes, hierarquia, perfis, importação CSV e configuração da organização. O pacote está implantado dentro do mesmo JAR do DImp-01.

#### Componentes

| Componente | Responsabilidade | Persistência |
|---|---|---|
| `API de organização` | Valida formato HTTP, converte DTOs e delega autenticação e operações de organização à aplicação. | Sem acesso direto ao banco; delega à aplicação |
| `AuthService` (Componente de aplicação) | Valida credenciais e segundo fator; cria a sessão autenticada. | `trilha` |
| `OrganizacaoService` (Componente de aplicação) | Mantém colaboradores, cargos, equipes, hierarquia, perfis, importações e configuração. | `trilha` |
| `URL configurada do canal` (artefato) | Valor da `ConfiguracaoOrganizacao` consumido pela SPA para abrir o link HTTPS; o backend não chama o canal. | `trilha` |
| `Repositórios de organização` (Componente de persistência) | Lê e grava as entidades do pacote. | `trilha` |

#### Interfaces

| Direção | Interface | Contrato neste pacote | Implementação/fornecedor |
|---|---|---|---|
| Fornecida | `OrganizacaoService` | API interna usada pelos módulos para consultar e administrar estrutura, colaboradores e perfis. | `OrganizacaoService` |
| Fornecida | `DadosDoTitular` | Exporta, anonimiza ou elimina os dados de organização sob responsabilidade do pacote. | `OrganizacaoService` |
| Requerida | `Auditoria` | Registra alterações de cadastro, importação e configuração. | `AuditoriaService` (`privacidade`) |

#### Decisões e observações

- O endereço do canal de denúncias é configuração consumida pela SPA; a navegação HTTPS é feita pelo navegador e não há chamada ao backend.

#### Rastreabilidade

| Elementos relacionados | Aplicação |
|---|---|
| Cadastro, acesso e importação | `AuthService`, `OrganizacaoService`, repositório de `ConfiguracaoOrganizacao` e artefato da URL; contrato `DadosDoTitular`. |

### DCmp-02 – Competências

| Campo | Valor |
|---|---|
| Identificador | `DCmp-02` |
| Título | Componentes do pacote `trilha.competencias` |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Operações de consulta e manutenção do catálogo e dos questionários. |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Isadora Yasmim da Silva |
| Revisora | Júlia de Souza Nascimento |
| Referências | ADR-01, ADR-09; UC-03 a UC-05; RF-005 a RF-009; DPac-02, DImp-01 |
| Fonte | [`DCmp-02_Competencias.puml`](DCmp-02_Competencias.puml) |
| Versão | 1.1 (08/12/2026) |

**Figura 2 – Componentes do pacote `competencias` (DCmp-02).**

![DCmp-02 – Componentes do pacote competencias](img/DCmp-02_Competencias.png)

Fonte: elaborado pelo grupo (2026).

#### Descrição

Mantém o catálogo de competências, sua associação a cargos e pessoas e os questionários e perguntas usados nas avaliações. O pacote está implantado dentro do mesmo JAR do DImp-01.

#### Componentes

| Componente | Responsabilidade | Persistência |
|---|---|---|
| `API de competências` | Valida requisições e delega operações de competências e questionários à aplicação. | Sem acesso direto ao banco; delega à aplicação |
| `CompetenciaService` (Componente de aplicação) | Mantém competências, associações e questionários. | `trilha` |
| `Repositórios de competências` (Componente de persistência) | Lê e grava entidades do catálogo e dos questionários. | `trilha` |

#### Interfaces

| Direção | Interface | Contrato neste pacote | Implementação/fornecedor |
|---|---|---|---|
| Fornecida | `CompetenciaService` | Consulta e manutenção de competências e questionários por outros módulos. | `CompetenciaService` |
| Fornecida | `DadosDoTitular` | Atende pedidos de exportação, anonimização e eliminação dos dados atribuídos a pessoas. | `CompetenciaService` |
| Requerida | `OrganizacaoService` | Consulta cargos, colaboradores e perfis para validar atribuições. | `organizacao` |
| Requerida | `Auditoria` | Registra alterações no catálogo e nas atribuições. | `AuditoriaService` (`privacidade`) |

#### Decisões e observações

- A interface requerida `OrganizacaoService` corresponde à dependência `competencias → organizacao` do DPac-02.

#### Rastreabilidade

| Elementos relacionados | Aplicação |
|---|---|
| Catálogo e questionários | `CompetenciaService`, repositórios e contratos `OrganizacaoService`/`DadosDoTitular`. |

### DCmp-03 – Feedback

| Campo | Valor |
|---|---|
| Identificador | `DCmp-03` |
| Título | Componentes do pacote `trilha.feedback` |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Recebe comandos da API, aplica visibilidade e regras de negócio, e coordena persistência e integrações por interfaces. |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Isadora Yasmim da Silva |
| Revisora | Júlia de Souza Nascimento |
| Referências | ADR-01, ADR-06, ADR-09, ADR-10; UC-06 a UC-12; RF-011 a RF-021, RF-031, RF-034, RF-037 a RF-039; DPac-02, DImp-01 |
| Fonte | [`DCmp-03_Feedback.puml`](DCmp-03_Feedback.puml) |
| Versão | 1.1 (08/12/2026) |

**Figura 3 – Componentes do pacote `feedback` (DCmp-03).**

![DCmp-03 – Componentes do pacote feedback](img/DCmp-03_Feedback.png)

Fonte: elaborado pelo grupo (2026).

#### Descrição

Registra fatos e feedbacks, versões e réplicas; gerencia solicitações, sessões e regras de visibilidade. O pacote está implantado dentro do mesmo JAR do DImp-01.

#### Componentes

| Componente | Responsabilidade | Persistência |
|---|---|---|
| `API de feedback` | Recebe comandos e consultas de feedback, valida DTOs e delega as regras à aplicação. | Sem acesso direto ao banco; delega à aplicação |
| `FeedbackService` (Componente de aplicação) | Executa fluxos de fatos, feedbacks, réplicas, pedidos e sessões. | `trilha` |
| `Repositórios de feedback` (Componente de persistência) | Lê e grava entidades e vínculos do pacote. | `trilha` |

#### Interfaces

| Direção | Interface | Contrato neste pacote | Implementação/fornecedor |
|---|---|---|---|
| Fornecida | `FeedbackService` | Serviços públicos de fatos, feedbacks, solicitações e sessões. | `FeedbackService` |
| Fornecida | `DadosDoTitular` | Atende direitos do titular sobre fatos, feedbacks, pedidos e sessões. | `FeedbackService` |
| Requerida | `OrganizacaoService` | Consulta pessoas, hierarquia e perfis para escopo e autorização. | `organizacao` |
| Requerida | `CompetenciaService` | Consulta competências vinculadas a fatos e feedbacks. | `competencias` |
| Requerida | `ConsultaCiclo` | Lista e valida ciclos elegíveis para feedback formal. | `AvaliacaoService` (`avaliacao`); contrato declarado em `compartilhado` |
| Requerida | `VinculoConfidencialService` | Grava o vínculo de feedback confidencial sem expor a identidade no conteúdo. | `privacidade` |
| Requerida | `Notificador` | Solicita notificações e lembretes de sessões e pedidos. | `NotificacaoService` (`notificacao`) |

#### Decisões e observações

- O conteúdo de feedback confidencial/anônimo não é associado a identidade nos registros técnicos (ADR-10). O vínculo confidencial é delegado a `privacidade`.

#### Rastreabilidade

| Elementos relacionados | Aplicação |
|---|---|
| Feedback e confidencialidade | `FeedbackService`, `VinculoConfidencialService` e contratos de organização, competências, ciclo, auditoria e notificação. |

### DCmp-04 – Avaliação

| Campo | Valor |
|---|---|
| Identificador | `DCmp-04` |
| Título | Componentes do pacote `trilha.avaliacao` |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Coordena os fluxos de avaliação e expõe a consulta de ciclo sem criar dependência cíclica. |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Isadora Yasmim da Silva |
| Revisora | Júlia de Souza Nascimento |
| Referências | ADR-01, ADR-05, ADR-06, ADR-09, ADR-10; UC-13 a UC-17; RF-022 a RF-035; DPac-02, DImp-01 |
| Fonte | [`DCmp-04_Avaliacao.puml`](DCmp-04_Avaliacao.puml) |
| Versão | 1.1 (08/12/2026) |

**Figura 4 – Componentes do pacote `avaliacao` (DCmp-04).**

![DCmp-04 – Componentes do pacote avaliacao](img/DCmp-04_Avaliacao.png)

Fonte: elaborado pelo grupo (2026).

#### Descrição

Planeja e acompanha ciclos, convites, respostas, consolidação e moderação; implementa a consulta de ciclos usada pelo feedback. O pacote está implantado dentro do mesmo JAR do DImp-01.

#### Componentes

| Componente | Responsabilidade | Persistência |
|---|---|---|
| `API de avaliação` | Recebe comandos e consultas do ciclo, valida DTOs e delega a execução da avaliação à aplicação. | Sem acesso direto ao banco; delega à aplicação |
| `AvaliacaoService` (Componente de aplicação) | Planeja ciclos, emite convites, recebe respostas, consolida resultados e modera respostas. | `trilha` |
| `Repositórios de avaliação` (Componente de persistência) | Lê e grava ciclos, convites, respostas e resultados consolidados. | `trilha` |

#### Interfaces

| Direção | Interface | Contrato neste pacote | Implementação/fornecedor |
|---|---|---|---|
| Fornecida | `AvaliacaoService` | Serviços públicos para ciclos, convites, respostas e consolidação. | `AvaliacaoService` |
| Fornecida | `ConsultaCiclo` | Consulta ciclos e objetivos elegíveis para o feedback formal. | `AvaliacaoService` (este pacote); contrato declarado em `compartilhado` |
| Fornecida | `DadosDoTitular` | Atende pedidos sobre dados de avaliação sob responsabilidade do pacote. | `AvaliacaoService` |
| Requerida | `OrganizacaoService` | Valida organização, hierarquia, participantes e perfis. | `organizacao` |
| Requerida | `DesenvolvimentoService` | Cria indicadores dos objetivos e agenda check-ins do ciclo. | `desenvolvimento` |
| Requerida | `FeedbackService` | Consulta fatos e feedbacks do período durante a resposta à avaliação. | `feedback` |
| Requerida | `CompetenciaService` | Consulta competências e questionários do ciclo. | `competencias` |
| Requerida | `VinculoConfidencialService` | Grava ou consulta o vínculo das respostas confidenciais. | `privacidade` |
| Requerida | `Auditoria` | Registra ações auditáveis do ciclo. | `AuditoriaService` (`privacidade`) |
| Requerida | `Notificador` | Solicita convites e lembretes. | `NotificacaoService` (`notificacao`) |

#### Decisões e observações

- O acesso ao vínculo confidencial é feito pelo serviço de `privacidade`; somente o componente de vínculo usa `app_confidencial` e `K_vinculo`.

#### Rastreabilidade

| Elementos relacionados | Aplicação |
|---|---|
| Ciclos, respostas e consolidação | `AvaliacaoService`, interface fornecida `ConsultaCiclo` e interfaces requeridas listadas acima. |

### DCmp-05 – Desenvolvimento

| Campo | Valor |
|---|---|
| Identificador | `DCmp-05` |
| Título | Componentes do pacote `trilha.desenvolvimento` |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Executa operações de desenvolvimento e coordena avisos associados a prazos. |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Isadora Yasmim da Silva |
| Revisora | Júlia de Souza Nascimento |
| Referências | ADR-01, ADR-06, ADR-09; UC-18 a UC-21; RF-023, RF-036, RF-041 a RF-047; DPac-02, DImp-01 |
| Fonte | [`DCmp-05_Desenvolvimento.puml`](DCmp-05_Desenvolvimento.puml) |
| Versão | 1.1 (08/12/2026) |

**Figura 5 – Componentes do pacote `desenvolvimento` (DCmp-05).**

![DCmp-05 – Componentes do pacote desenvolvimento](img/DCmp-05_Desenvolvimento.png)

Fonte: elaborado pelo grupo (2026).

#### Descrição

Mantém metas, indicadores e medições, configura check-ins e acompanha planos de ação. O pacote está implantado dentro do mesmo JAR do DImp-01.

#### Componentes

| Componente | Responsabilidade | Persistência |
|---|---|---|
| `API de desenvolvimento` | Recebe comandos e consultas de metas, indicadores, check-ins e planos e os delega à aplicação. | Sem acesso direto ao banco; delega à aplicação |
| `DesenvolvimentoService` (Componente de aplicação) | Mantém metas, indicadores, check-ins e planos de ação. | `trilha` |
| `Repositórios de desenvolvimento` (Componente de persistência) | Lê e grava entidades e medições do pacote. | `trilha` |

#### Interfaces

| Direção | Interface | Contrato neste pacote | Implementação/fornecedor |
|---|---|---|---|
| Fornecida | `DesenvolvimentoService` | Serviços públicos de metas, indicadores, check-ins e planos. | `DesenvolvimentoService` |
| Fornecida | `DadosDoTitular` | Atende pedidos sobre metas, medições, check-ins e planos. | `DesenvolvimentoService` |
| Requerida | `OrganizacaoService` | Valida colaboradores, equipes, hierarquia e perfis. | `organizacao` |
| Requerida | `FeedbackService` | Obtém feedback construtivo que pode originar plano de ação. | `feedback` |
| Requerida | `CompetenciaService` | Consulta competências opcionais associadas a metas. | `competencias` |
| Requerida | `Auditoria` | Registra alterações auditáveis. | `AuditoriaService` (`privacidade`) |
| Requerida | `Notificador` | Solicita lembretes de check-ins e planos. | `NotificacaoService` (`notificacao`) |

#### Decisões e observações

- A rotina que identifica prazos fica no módulo dono da informação; este pacote solicita o envio pelo contrato `Notificador`.

#### Rastreabilidade

| Elementos relacionados | Aplicação |
|---|---|
| Metas, indicadores e check-ins | `DesenvolvimentoService`, repositórios e contratos de organização, feedback, competências, auditoria e notificação. |

### DCmp-06 – Análise

| Campo | Valor |
|---|---|
| Identificador | `DCmp-06` |
| Título | Componentes do pacote `trilha.analise` |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Agrega leituras para consultas sem escrever em tabelas do domínio. |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Isadora Yasmim da Silva |
| Revisora | Júlia de Souza Nascimento |
| Referências | ADR-01, ADR-09; RNF-020; UC-22 a UC-24; RF-048 a RF-052; DPac-02, DImp-01 |
| Fonte | [`DCmp-06_Analise.puml`](DCmp-06_Analise.puml) |
| Versão | 1.1 (08/12/2026) |

**Figura 6 – Componentes do pacote `analise` (DCmp-06).**

![DCmp-06 – Componentes do pacote analise](img/DCmp-06_Analise.png)

Fonte: elaborado pelo grupo (2026).

#### Descrição

Produz histórico, painéis individuais, de equipe e de organização e exportações. Não mantém dados próprios: lê os módulos de origem. O pacote está implantado dentro do mesmo JAR do DImp-01.

#### Componentes

| Componente | Responsabilidade | Persistência |
|---|---|---|
| `API de análise` | Expõe consultas de painéis, histórico e exportação; não oferece operações de escrita de domínio. | Sem acesso direto ao banco; delega à aplicação |
| `AnaliseService` (Componente de aplicação) | Monta painéis, tendências, histórico e exportações com dados dos módulos de origem. | `Sem esquema próprio; somente leitura via serviços` |

#### Interfaces

| Direção | Interface | Contrato neste pacote | Implementação/fornecedor |
|---|---|---|---|
| Fornecida | `AnaliseService` | Consultas públicas de painéis, histórico e exportação. | `AnaliseService` |
| Requerida | `OrganizacaoService` | Resolve escopo de equipe/organização e permissões do usuário. | `organizacao` |
| Requerida | `AvaliacaoService` | Lê resultados consolidados de ciclos. | `avaliacao` |
| Requerida | `DesenvolvimentoService` | Lê metas, indicadores, medições e planos. | `desenvolvimento` |
| Requerida | `FeedbackService` | Lê histórico de feedbacks recebidos e enviados. | `feedback` |
| Requerida | `CompetenciaService` | Lê nomes e dados de competências para as consultas. | `competencias` |
| Requerida | `Auditoria` | Registra consultas e exportações conforme as regras de acesso. | `AuditoriaService` (`privacidade`) |

#### Decisões e observações

- O pacote é exclusivamente de leitura e não tem repositório nem seta para banco; as quatro consultas de domínio usam interfaces dos módulos de origem.

#### Rastreabilidade

| Elementos relacionados | Aplicação |
|---|---|
| Painéis, histórico e exportação | `AnaliseService` e consultas somente leitura dos quatro módulos de origem, com escopo de organização. |

### DCmp-07 – Privacidade

| Campo | Valor |
|---|---|
| Identificador | `DCmp-07` |
| Título | Componentes do pacote `trilha.privacidade` |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Coordena solicitações de titulares; fornece as interfaces transversais de auditoria e de dados do titular; isola a leitura do vínculo. |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Isadora Yasmim da Silva |
| Revisora | Júlia de Souza Nascimento |
| Referências | ADR-05, ADR-09, ADR-10, ADR-11, ADR-12; UC-25 a UC-30; RF-053 a RF-063; DPac-02, DImp-01 |
| Fonte | [`DCmp-07_Privacidade.puml`](DCmp-07_Privacidade.puml) |
| Versão | 1.1 (08/12/2026) |

**Figura 7 – Componentes do pacote `privacidade` (DCmp-07).**

![DCmp-07 – Componentes do pacote privacidade](img/DCmp-07_Privacidade.png)

Fonte: elaborado pelo grupo (2026).

#### Descrição

Gerencia inventário, consentimentos, direitos, retenção, incidentes, auditoria e vínculo confidencial. O pacote está implantado dentro do mesmo JAR do DImp-01.

#### Componentes

| Componente | Responsabilidade | Persistência |
|---|---|---|
| `API de privacidade` | Expõe os endpoints de privacidade e delega solicitações à aplicação, sem devolver o vínculo fora das regras autorizadas. | Sem acesso direto ao banco; delega à aplicação |
| `PrivacidadeService` (Componente de aplicação) | Gerencia consentimentos, direitos do titular, retenção e incidentes. | `trilha (papel app)` |
| `AuditoriaService` (Componente de aplicação) | Grava e consulta a trilha de auditoria; implementa `Auditoria`. | `auditoria (papel app: INSERT/SELECT)` |
| `DadosDoTitularService` (Componente de aplicação) | Coordena as operações de exportação, anonimização e eliminação nos módulos; implementa `DadosDoTitular`. | `Sem persistência própria` |
| `VinculoConfidencialService` (Componente confidencial) | Criptografa, grava e consulta vínculos; única unidade que recebe `K_vinculo`. | `confidencial (papel app_confidencial)` |
| `Repositórios de privacidade` (Componentes de persistência) | Acessam consentimentos, solicitações, incidentes e auditoria. | `trilha/auditoria; nunca confidencial` |
| `RepositorioVinculoConfidencial` (Componente de persistência confidencial) | Acessa exclusivamente a entidade `VinculoConfidencial`. | `confidencial (papel app_confidencial)` |

#### Interfaces

| Direção | Interface | Contrato neste pacote | Implementação/fornecedor |
|---|---|---|---|
| Fornecida | `PrivacidadeService` | Serviços de consentimento, direitos do titular, retenção e incidentes. | `PrivacidadeService` |
| Fornecida | `VinculoConfidencialService` | Grava e consulta vínculos confidenciais com controle de autorização e auditoria. | `VinculoConfidencialService` |
| Fornecida | `Auditoria` | Registra operações auditáveis e consultas ao vínculo antes de devolver qualquer dado. | `AuditoriaService → esquema auditoria; app com INSERT/SELECT` |
| Fornecida | `DadosDoTitular` | Coordena pedidos de titulares com os módulos que guardam os dados. | `DadosDoTitularService; sem persistência própria` |
| Requerida | `OrganizacaoService` | Valida perfis e escopo das solicitações e consultas. | `OrganizacaoService` (`organizacao`) |

#### Decisões e observações

- Somente `VinculoConfidencialService` usa o papel `app_confidencial` e recebe `K_vinculo`; as demais operações usam `app` em `trilha` ou `auditoria`.
- A leitura da identidade requer autorização e auditoria prévia, conforme ADR-10.

#### Rastreabilidade

| Elementos relacionados | Aplicação |
|---|---|
| Direitos, auditoria e vínculo confidencial | Os componentes e papéis de banco são especificados na tabela de componentes e na interface acima. |

### DCmp-08 – Notificação

| Campo | Valor |
|---|---|
| Identificador | `DCmp-08` |
| Título | Componentes do pacote `trilha.notificacao` |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Implementa `Notificador`, aplica preferências e envia mensagens por adaptador SMTP. |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Isadora Yasmim da Silva |
| Revisora | Júlia de Souza Nascimento |
| Referências | ADR-06, ADR-13; UC-31; RF-026, RF-037, RF-040; DPac-02, DImp-01 |
| Fonte | [`DCmp-08_Notificacao.puml`](DCmp-08_Notificacao.puml) |
| Versão | 1.1 (08/12/2026) |

**Figura 8 – Componentes do pacote `notificacao` (DCmp-08).**

![DCmp-08 – Componentes do pacote notificacao](img/DCmp-08_Notificacao.png)

Fonte: elaborado pelo grupo (2026).

#### Descrição

Mantém notificações internas e preferências, grava e processa a caixa de saída e envia e-mails. O pacote está implantado dentro do mesmo JAR do DImp-01.

#### Componentes

| Componente | Responsabilidade | Persistência |
|---|---|---|
| `API de notificação` | Expõe a leitura de notificações e preferências; os pedidos de envio entram pelo contrato Notificador. | Sem acesso direto ao banco; delega à aplicação |
| `NotificacaoService` (Componente de aplicação) | Cria e consulta notificações, aplica preferências e processa a caixa de saída. | `trilha (papel app)` |
| `AdaptadorSMTP` (Adaptador de saída) | Entrega mensagens ao provedor contratado por SMTP com TLS; não envia conteúdo de feedback nem identidade do emissor. | `Sem persistência; lê a caixa de saída por NotificacaoService` |
| `Repositório de notificações` (Componente de persistência) | Lê e grava notificações, preferências e mensagens da caixa de saída. | `trilha (papel app)` |

#### Interfaces

| Direção | Interface | Contrato neste pacote | Implementação/fornecedor |
|---|---|---|---|
| Fornecida | `NotificacaoService` | Consulta de notificações e preferências exposta à API. | `NotificacaoService` |
| Fornecida | `Notificador` | Aceita pedidos de aviso e lembrete dos módulos do domínio. | `NotificacaoService` |
| Fornecida | `DadosDoTitular` | Atende pedidos sobre notificações e preferências. | `NotificacaoService` |
| Requerida | `OrganizacaoService` | Resolve destinatários e preferências associadas aos colaboradores. | `organizacao` |
| Requerida | `Auditoria` | Registra operações auditáveis de notificação. | `AuditoriaService` (`privacidade`) |

#### Decisões e observações

- A ligação ao único sistema externo de backend é SMTP com TLS. O canal de denúncias é link aberto no navegador e não é dependência deste pacote.

#### Rastreabilidade

| Elementos relacionados | Aplicação |
|---|---|
| Notificações e envio de e-mail | `NotificacaoService` implementa `Notificador`; `AdaptadorSMTP` liga-se ao provedor por SMTP com TLS. |

### DCmp-09 – Compartilhado

| Campo | Valor |
|---|---|
| Identificador | `DCmp-09` |
| Título | Componentes do pacote `trilha.compartilhado` |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Suporte técnico compartilhado, sem lógica de negócio nem dependências de módulos de negócio. |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Isadora Yasmim da Silva |
| Revisora | Júlia de Souza Nascimento |
| Referências | ADR-04, ADR-06, ADR-08, ADR-11; RNF-001, RNF-002, RNF-004, RNF-008; DPac-02, DImp-01 |
| Fonte | [`DCmp-09_Compartilhado.puml`](DCmp-09_Compartilhado.puml) |
| Versão | 1.1 (08/12/2026) |

**Figura 9 – Componentes do pacote `compartilhado` (DCmp-09).**

![DCmp-09 – Componentes do pacote compartilhado](img/DCmp-09_Compartilhado.png)

Fonte: elaborado pelo grupo (2026).

#### Descrição

Oferece mecanismos transversais de segurança, sessão e CSRF, tratamento de erros, criptografia com `K_dados` e agendamento com trava. Declara os contratos transversais sem implementá-los. O pacote está implantado dentro do mesmo JAR do DImp-01.

#### Componentes

| Componente | Responsabilidade | Persistência |
|---|---|---|
| `SegurancaSessaoCsrf` (Componente transversal) | Valida sessão no servidor e proteção CSRF nas chamadas da API. | `sessões HTTP em trilha (biblioteca Spring Session)` |
| `TratamentoErros` (Componente transversal) | Converte falhas em respostas Problem Details sem expor dados internos. | `Sem persistência` |
| `CriptografiaCampos` (Componente transversal) | Cifra campos sensíveis com `K_dados`; não recebe `K_vinculo`. | `Sem persistência` |
| `AgendadorComTrava` (Componente transversal) | Executa rotinas Spring e obtém trava no banco para evitar execução concorrente entre instâncias. | `trava técnica em trilha` |
| `Auditoria, Notificador, DadosDoTitular, ConsultaCiclo` (Interfaces declaradas) | Contratos para dependências inversas; os módulos indicados no DPac-02 implementam as interfaces. | `Sem persistência` |

#### Interfaces

| Direção | Interface | Contrato neste pacote | Implementação/fornecedor |
|---|---|---|---|
| Declarada | `Auditoria` | Contrato de registro usado pelos módulos; implementado por `privacidade`. | `—` |
| Declarada | `Notificador` | Contrato de notificações e lembretes; implementado por `notificacao`. | `—` |
| Declarada | `DadosDoTitular` | Contrato de exportação, anonimização e eliminação; implementado pelos módulos com dados pessoais. | `—` |
| Declarada | `ConsultaCiclo` | Contrato de consulta de ciclos usado por `feedback`; implementado por `avaliacao`. | `—` |

#### Decisões e observações

- `compartilhado` declara interfaces, mas não oferece suas implementações. Não tem API de negócio nem componente de repositório próprio.
- A tabela física contém apenas sessões e trava técnica, no esquema `trilha` com papel `app`.

#### Rastreabilidade

| Elementos relacionados | Aplicação |
|---|---|
| Mecanismos técnicos e contratos | Os quatro componentes técnicos e as quatro interfaces declaradas estão enumerados acima. |

## Consistência com DImp-01 e DPac-02

| Verificação | Tratamento |
|---|---|
| Um DCmp por pacote do backend | DCmp-01 a DCmp-09 correspondem à Tabela 5 do DPac-02 |
| Implantação | Todos os componentes pertencem ao JAR Spring Boot 3 do DImp-01 |
| Persistência | Os componentes de análise não têm esquema; `privacidade` separa `trilha`, `auditoria` e `confidencial`; `compartilhado` acessa apenas tabelas técnicas em `trilha` |
| Interfaces transversais | `compartilhado` apenas declara as quatro interfaces; implementação e consumo seguem a regra 4 do DPac-02 |
| Sistemas externos | SMTP com TLS em DCmp-08; canal de denúncias por link HTTPS aberto pelo navegador em DCmp-01; sem agenda corporativa |

## Referências

- [Guia de padrões da arquitetura](../../Padroes.md) (#79).
- [Decisões arquiteturais e stack](../../Decisoes_Arquiteturais.md) (#80).
- [DImp-01 – Implantação](../n1-contexto/DImp-01_Implantacao.md) (#87).
- [DPac-02 – Módulos de negócio](../n2-containers/DPac_Pacotes.md) (#90), Tabelas 2, 3, 5 e 6, regras 1 a 6.

## Histórico de revisões

| Versão | Data | Autora | Alteração |
|---|---|---|---|
| 1.0 | 08/12/2026 | Isadora Yasmim da Silva | Versão inicial dos DCmp-01 a DCmp-09 (issue #97) |
| 1.1 | 08/12/2026 | Isadora Yasmim da Silva | Correções solicitadas na revisão da PR #136: dependências, interfaces, responsabilidades e persistência por componente |
