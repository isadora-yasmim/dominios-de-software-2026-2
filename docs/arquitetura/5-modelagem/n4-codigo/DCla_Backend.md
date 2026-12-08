# DCla – Diagramas de classes dos componentes do backend

**Projeto:** Sistema Web de Feedback e Gestão de Competências (Trilha) · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Versão:** 1.3 · **Data:** 08/12/2026 · **Issue:** #103, #104 e #105 · **Autora:** Isadora Yasmim da Silva · **Revisora:** Ana Luísa Pereira dos Santos

| Item | Descrição |
|---|---|
| Tipo e natureza | Diagramas UML 2.5 de classes de projeto (com atributos, operações, visibilidade, relacionamentos e multiplicidades), descritivos, um conjunto por componente dos DCmp-01 a DCmp-09 |
| Propósito | Mostrar as classes que implementam cada componente do backend (controladores, DTOs, serviços, repositórios e entidades), as restrições de integridade e a correspondência com o ECBD (DCD/DDC) e o EOBD |
| Público-alvo | Equipe de desenvolvimento (backend), autores dos DSeq de operações (#104), dos contratos (#105) e da matriz da arquitetura (#106), e Docente/PO |
| Uso no documento final | Seção 5 – N4 (Código) |
| Identificadores | `DCla-01` a `DCla-20` (o frontend usa `DCla-21` a `DCla-29`, em [DCla_Frontend.md](DCla_Frontend.md)) |

---

## Sumário

1. [Como ler](#como-ler)
2. [Diagramas por componente](#diagramas-por-componente)
3. [DCla-01 e DCla-02 – `organizacao`](#dcla-01--organização-api-e-aplicação)
4. [DCla-03 e DCla-04 – `competencias`](#dcla-03--competências-api-e-aplicação)
5. [DCla-05 a DCla-07 – `feedback`](#dcla-05--feedback-api-e-aplicação)
6. [DCla-08 a DCla-10 – `avaliacao`](#dcla-08--avaliação-api-e-aplicação)
7. [DCla-11 a DCla-13 – `desenvolvimento`](#dcla-11--desenvolvimento-api-e-aplicação)
8. [DCla-14 – `analise`](#dcla-14--análise-api-e-aplicação)
9. [DCla-15 a DCla-17 – `privacidade`](#dcla-15--privacidade-api-e-aplicação)
10. [DCla-18 – `notificacao`](#dcla-18--notificação)
11. [DCla-19 e DCla-20 – `compartilhado`](#dcla-19--compartilhado-contratos-transversais)
12. [Coerência com o ECBD e o EOBD](#coerência-com-o-ecbd-e-o-eobd)
13. [Operações para os DSeq e contratos](#operações-para-os-dseq-e-contratos)
14. [Verificação de consistência](#verificação-de-consistência)
15. [Decisões e observações](#decisões-e-observações)
16. [Referências](#referências)
17. [Histórico de revisões](#histórico-de-revisões)

---

## Como ler

Os diagramas seguem as camadas do ADR-01 e as regras de dependência do [DPac](../n2-containers/DPac_Pacotes.md): `api` (controladores e DTOs), `aplicacao` (serviços), `dominio` (entidades) e `persistencia` (repositórios). A linguagem é Java 21 com Spring Boot 3 (ADR-04).

**Tabela 1 – Convenções dos DCla do backend.**

| Elemento | Como ler |
|---|---|
| `«controlador»` | Classe da camada `api` (`@RestController`). Recebe e devolve só DTOs (regra 1 do DPac); o caminho HTTP fica em `/api/v1/<módulo>` |
| `«DTO»`, `«record»` | Objeto de transporte, imutável (`record` do Java). Nunca expõe `emissorId` nem dado do vínculo (ADR-10) |
| `«serviço»` | Classe da camada `aplicacao` (`@Service`, `@Transactional`). Aplica regras de negócio e a autorização por escopo (ADR-09); recebe o `UsuarioAutenticado` (DCla-20) |
| `«repositório»` | Interface da camada `persistencia`, que estende `JpaRepository<Entidade, UUID>` do Spring Data. Só as operações de consulta próprias são desenhadas; `save`, `findById` e `delete` vêm da interface-mãe |
| `«entidade»`, `«embutível»` | Classe de domínio persistida (`@Entity`) ou valor embutido numa coleção da entidade (`@Embeddable`) |
| `«confidencial»` | Guarda ou trata dado confidencial ou anônimo (ADR-10), com a cor da Tabela 3 do guia de padrões; mesmo critério da decisão D-04 do DCD |
| Visibilidade | `-` privado, `+` público, `#` protegido; operação sublinhada é estática |
| Atributos | Nome do DDC em `camelCase` (`data_ocorrencia` vira `dataOcorrencia`); tipos Java: `uuid` → `UUID`, `varchar`/`text` → `String`, `integer` → `int` (ou `Integer`, se pode ser nulo), `numeric` → `BigDecimal`, `boolean` → `boolean`, `date` → `LocalDate`, `timestamptz` → `OffsetDateTime`, `bytea` → `byte[]` |
| Enumerações | Não são desenhadas, como no DCD (decisão D-06 do DCD). O tipo do atributo dá o nome; os valores estão no DDC do módulo. As enumerações locais do DDC recebem nome no código (decisão D-01 deste documento) |
| Referência entre módulos | Atributo `UUID` com sufixo `Id`, sem associação de objeto (regra 3 do DPac). Dentro do módulo, a referência é de objeto, com seta de navegação e multiplicidade |
| Composição (losango cheio) | A parte não existe sem o todo (por exemplo, `VersaoFeedback` em `Feedback`), o mesmo critério do `ON DELETE CASCADE` do EOBD |
| Restrições `{...}` | Restrições de integridade em nota, em linguagem próxima da OCL, com o requisito que as origina |
| Interfaces de outros pacotes | Aparecem com o ID do DCla onde estão detalhadas, só como contexto; não contam nos 7 ± 2 elementos principais |

As exceções das operações seguem a hierarquia do DCla-20: `RegistroNaoEncontradoException` (404, registro inexistente ou fora do escopo, ADR-09), `AcessoNegadoException` (403), `ConflitoException` (409), `RegraNegocioException` (422) e sessão expirada (401, pelo Spring Security), devolvidas em *Problem Details* (RFC 9457, ADR-01).

---

## Diagramas por componente

Cada componente dos DCmp tem pelo menos um DCla. Para respeitar o limite de 7 ± 2 elementos principais, cada módulo com dados tem um diagrama da API e da aplicação e um ou dois diagramas do domínio. A numeração é sequencial, na ordem dos módulos da Tabela 2 do [guia de padrões](../../Padroes.md).

**Tabela 2 – DCla do backend e componentes de origem.**

| DCla | Módulo | Componentes do DCmp detalhados | Classes principais |
|---|---|---|---|
| DCla-01 | `organizacao` | API de organização, `AuthService`, `OrganizacaoService`, repositórios (DCmp-01) | `AuthController`, `OrganizacaoController`, `AuthService`, `OrganizacaoService`, `ColaboradorRepository` e 3 DTOs |
| DCla-02 | `organizacao` | Domínio persistido pelos repositórios de organização (DCmp-01) | 8 entidades |
| DCla-03 | `competencias` | API de competências, `CompetenciaService`, repositórios (DCmp-02) | 2 controladores, `CompetenciaService`, 2 repositórios e 3 DTOs |
| DCla-04 | `competencias` | Domínio de competências e questionários (DCmp-02) | 5 entidades |
| DCla-05 | `feedback` | API de feedback, `FeedbackService`, repositórios (DCmp-03) | 2 controladores, `FeedbackService`, 2 repositórios e 3 DTOs |
| DCla-06 | `feedback` | Domínio de fatos, feedbacks e versões (DCmp-03) | 6 classes |
| DCla-07 | `feedback` | Domínio de solicitações e sessões (DCmp-03) | 5 entidades e a referência a `Feedback` |
| DCla-08 | `avaliacao` | API de avaliação, `AvaliacaoService`, repositórios (DCmp-04) | `AvaliacaoController`, `AvaliacaoService`, `ConsolidadorResultados`, 3 repositórios e 3 DTOs |
| DCla-09 | `avaliacao` | Domínio do ciclo e de sua configuração (DCmp-04) | 4 entidades |
| DCla-10 | `avaliacao` | Domínio de convites, respostas e resultados (DCmp-04) | 4 entidades e 2 referências |
| DCla-11 | `desenvolvimento` | API de desenvolvimento, `DesenvolvimentoService`, repositórios (DCmp-05) | `DesenvolvimentoController`, `DesenvolvimentoService`, 3 repositórios e 3 DTOs |
| DCla-12 | `desenvolvimento` | Domínio de metas, indicadores e check-ins (DCmp-05) | 5 entidades |
| DCla-13 | `desenvolvimento` | Domínio de planos de ação (DCmp-05) | 3 entidades e o DTO de origem |
| DCla-14 | `analise` | API de análise e `AnaliseService` (DCmp-06) | `AnaliseController`, `AnaliseService` e 4 DTOs |
| DCla-15 | `privacidade` | API de privacidade, `PrivacidadeService`, `DadosDoTitularService`, repositórios (DCmp-07) | `PrivacidadeController`, 2 serviços, 2 repositórios e 2 DTOs |
| DCla-16 | `privacidade` | Domínio LGPD (DCmp-07) | 8 classes |
| DCla-17 | `privacidade` | `AuditoriaService`, `VinculoConfidencialService`, `RepositorioVinculoConfidencial` (DCmp-07) | 7 classes |
| DCla-18 | `notificacao` | API de notificação, `NotificacaoService`, `AdaptadorSMTP`, repositório (DCmp-08) | 9 classes |
| DCla-19 | `compartilhado` | Interfaces declaradas (DCmp-09) | 4 interfaces e 4 `record` |
| DCla-20 | `compartilhado` | `SegurancaSessaoCsrf`, `TratamentoErros`, `CriptografiaCampos`, `AgendadorComTrava` (DCmp-09) | 6 classes e a hierarquia de exceções |

---

## DCla-01 – Organização: API e aplicação

| Campo | Valor |
|---|---|
| Identificador | `DCla-01` |
| Título | Organização: API e aplicação |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar as classes que autenticam o usuário e mantêm colaboradores, estrutura, importação e configuração |
| Público-alvo | Equipe de desenvolvimento e autores dos DSeq (#101) |
| Autora | Isadora Yasmim da Silva |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | DCmp-01; DCD-01, DDC-01, EOBD-01; UC-01, UC-02; RF-001, RF-002, RF-003; RNF-006; RN-010, RN-013, RN-016; ADR-01, ADR-07, ADR-08, ADR-09 |
| Fonte | [`DCla_Backend.puml`](DCla_Backend.puml), diagrama `DCla-01_Organizacao_API_Aplicacao` |
| Versão | 1.0 (08/12/2026) |

**Figura 1 – Organização: API e aplicação (DCla-01).**

![DCla-01 – Organização: API e aplicação](img/DCla-01_Organizacao_API_Aplicacao.png)

Fonte: elaborado pelo grupo (2026), com base no DCmp-01 e no ADR-07.

O `AuthController` atende o login (T-01 a T-03) e o `OrganizacaoController`, os cadastros e a importação (T-44, T-63). O `OrganizacaoService` é também a interface pública usada pelos outros módulos para consultar colaboradores, hierarquia e perfis (`buscarColaborador`, `ehGestorDireto`, `membrosDaEquipe`, `perfisDe`), e implementa `DadosDoTitular`.

**Tabela 3 – Classes do DCla-01.**

| Classe | Estereótipo | Responsabilidade | Exceções (HTTP) |
|---|---|---|---|
| `AuthController` | controlador | Endpoints de login, segundo fator, sessão atual, redefinição de senha e saída | — |
| `OrganizacaoController` | controlador | Endpoints de colaboradores, importação CSV e configuração | — |
| `LoginRequest`, `ColaboradorRequest`, `ColaboradorResponse` | DTO | Entrada e saída da API, sem `senhaHash` nem segredo TOTP | 400 na validação do formato |
| `AuthService` | serviço | Verifica senha (Argon2id) e TOTP, conta falhas e bloqueia, usa código de recuperação, redefine a senha | 401 credencial inválida (mensagem única); 409 conta bloqueada |
| `OrganizacaoService` | serviço | Cadastros, hierarquia, perfis acumulados (RF-003), importação com relatório de rejeitadas, configuração; `DadosDoTitular` | 404 fora do escopo; 409 matrícula ou e-mail repetido; 422 regra violada |
| `ColaboradorRepository` | repositório | Consultas de colaborador. Demais: `CargoRepository`, `EquipeRepository`, `ImportacaoCadastroRepository`, `ConfiguracaoOrganizacaoRepository`, `CodigoRecuperacaoRepository`, `TokenRedefinicaoSenhaRepository` | — |

---

## DCla-02 – Organização: domínio

| Campo | Valor |
|---|---|
| Identificador | `DCla-02` |
| Título | Organização: domínio |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar as entidades do módulo `organizacao`, com operações, associações e restrições |
| Público-alvo | Equipe de desenvolvimento e DBA |
| Autora | Isadora Yasmim da Silva |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | DCmp-01; DCD-01, DDC-01, EOBD-01; RF-001, RF-003; RNF-006; RN-005, RN-010, RN-013, RN-016; ADR-07 |
| Fonte | [`DCla_Backend.puml`](DCla_Backend.puml), diagrama `DCla-02_Organizacao_Dominio` |
| Versão | 1.0 (08/12/2026) |

**Figura 2 – Organização: domínio (DCla-02).**

![DCla-02 – Organização: domínio](img/DCla-02_Organizacao_Dominio.png)

Fonte: elaborado pelo grupo (2026), com base no DCD-01 e no EOBD-01.

As seis classes do DCD-01 mantêm os atributos do DDC-01. `CodigoRecuperacao`, `TokenRedefinicaoSenha` e o atributo `totpSegredoCifrado` vêm dos acréscimos físicos do EOBD-01 (ADR-07). As associações do DCD viram referências de objeto, porque todas são internas ao módulo.

**Tabela 4 – Restrições de integridade do DCla-02.**

| Restrição | Origem |
|---|---|
| `ConfiguracaoOrganizacao` tem uma única instância (`id = 1`) | RN-010; `ck_configuracao_organizacao_linha_unica` |
| `definirMinRespondentes(n)` recusa `n < 3` (`RegraNegocioException`, 422) | RN-005 |
| `email` e `matricula` únicos | DDC-01; `UNIQUE` do EOBD-01 |
| Nenhum atributo de dado pessoal sensível; a menoridade é derivada de `dataNascimento` (`ehMenorDeIdade`) | RN-013, RN-016 |
| `CodigoRecuperacao` e `TokenRedefinicaoSenha` guardam só *hash*; `usar()` só uma vez; o token vale 1 hora | ADR-07; `ck_token_redefinicao_senha_validade` |

---

## DCla-03 – Competências: API e aplicação

| Campo | Valor |
|---|---|
| Identificador | `DCla-03` |
| Título | Competências: API e aplicação |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar as classes que mantêm o catálogo de competências, as atribuições e os questionários |
| Público-alvo | Equipe de desenvolvimento |
| Autora | Isadora Yasmim da Silva |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | DCmp-02; DCD-02, DDC-02, EOBD-02; UC-03, UC-04, UC-05; RF-005 a RF-009; RN-001, RN-014; ADR-01, ADR-09 |
| Fonte | [`DCla_Backend.puml`](DCla_Backend.puml), diagrama `DCla-03_Competencias_API_Aplicacao` |
| Versão | 1.0 (08/12/2026) |

**Figura 3 – Competências: API e aplicação (DCla-03).**

![DCla-03 – Competências: API e aplicação](img/DCla-03_Competencias_API_Aplicacao.png)

Fonte: elaborado pelo grupo (2026), com base no DCmp-02.

**Tabela 5 – Classes do DCla-03.**

| Classe | Estereótipo | Responsabilidade | Exceções (HTTP) |
|---|---|---|---|
| `CompetenciaController`, `QuestionarioController` | controlador | Endpoints de competências, competências do cargo, atribuições (T-52, T-53) e questionários (T-37) | — |
| `CompetenciaRequest`, `AtribuicaoRequest`, `QuestionarioRequest` | DTO | Entrada da API | 400 |
| `CompetenciaService` | serviço | Regras do catálogo, atribuição pelo gestor só à própria equipe, cópia e versão de questionário; consultas usadas por `feedback`, `avaliacao`, `desenvolvimento` e `analise`; `DadosDoTitular` | 403 perfil sem permissão; 404 colaborador fora da equipe; 409 nome repetido |
| `CompetenciaRepository`, `QuestionarioRepository` | repositório | Consultas próprias. Demais: `CargoCompetenciaRepository`, `CompetenciaAtribuidaRepository` | — |

---

## DCla-04 – Competências: domínio

| Campo | Valor |
|---|---|
| Identificador | `DCla-04` |
| Título | Competências: domínio |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar as entidades de competências e questionários |
| Público-alvo | Equipe de desenvolvimento e DBA |
| Autora | Isadora Yasmim da Silva |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | DCmp-02; DCD-02, DDC-02, EOBD-02; RF-005 a RF-010; RN-001, RN-014 |
| Fonte | [`DCla_Backend.puml`](DCla_Backend.puml), diagrama `DCla-04_Competencias_Dominio` |
| Versão | 1.0 (08/12/2026) |

**Figura 4 – Competências: domínio (DCla-04).**

![DCla-04 – Competências: domínio](img/DCla-04_Competencias_Dominio.png)

Fonte: elaborado pelo grupo (2026), com base no DCD-02 e no EOBD-02.

As cinco classes do DCD-02. `cargoId`, `colaboradorId`, `atribuidaPor`, `criadoPor` e `colaboradorAlvoId` são `UUID`, porque apontam para `organizacao`. As restrições estão nas notas: escala válida e ordem única na `Pergunta`, período da `CompetenciaAtribuida` e enunciado sobre comportamento observável, sem critério discriminatório (RN-001, RN-014), conferido na revisão do questionário, porque não é verificável pelo banco.

---

## DCla-05 – Feedback: API e aplicação

| Campo | Valor |
|---|---|
| Identificador | `DCla-05` |
| Título | Feedback: API e aplicação |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar as classes que registram fatos, feedbacks, réplicas, pedidos e sessões |
| Público-alvo | Equipe de desenvolvimento e autores dos DSeq (#100, #104) |
| Autora | Isadora Yasmim da Silva |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | DCmp-03; DCD-03, DDC-03, EOBD-03; UC-06 a UC-12; RF-011 a RF-021, RF-031, RF-034; RNF-001, RNF-002, RNF-012, RNF-024; RN-002, RN-003, RN-004; ADR-06, ADR-09, ADR-10 |
| Fonte | [`DCla_Backend.puml`](DCla_Backend.puml), diagrama `DCla-05_Feedback_API_Aplicacao` |
| Versão | 1.0 (08/12/2026) |

**Figura 5 – Feedback: API e aplicação (DCla-05).**

![DCla-05 – Feedback: API e aplicação](img/DCla-05_Feedback_API_Aplicacao.png)

Fonte: elaborado pelo grupo (2026), com base no DCmp-03 e no ADR-10.

O rascunho é salvo a cada campo (`salvarRascunho`, RNF-012) e o envio é `registrarFeedback`, que valida RN-002, verifica termos ofensivos (alerta não bloqueante, RNF-024), consulta o ciclo do feedback formal por `ConsultaCiclo` e, nos modos confidencial e anônimo, grava o feedback sem `emissorId`; só no confidencial chama `VinculoConfidencialService.gravarVinculo` (ADR-10, item 1). Essa é a operação 1 sugerida para o DSeq-31 (#104).

**Tabela 6 – Classes do DCla-05.**

| Classe | Estereótipo | Responsabilidade | Exceções (HTTP) |
|---|---|---|---|
| `FeedbackController` | controlador | Fatos, relatos, rascunho, envio, edição e réplica (T-08 a T-13, T-25, T-26, T-42, T-55, T-56) | — |
| `SessaoFeedbackController` | controlador | Pedido de feedback e sessões (T-43, T-46, T-57, T-58) | — |
| `FatoRequest`, `FeedbackRequest`, `FeedbackResponse` | DTO | A resposta mostra o emissor só no modo identificado e devolve os alertas de termo ofensivo | 400 |
| `FeedbackService` | serviço | Regras do feedback; consultas usadas por `avaliacao`, `desenvolvimento` e `analise`; implementa `DadosDoTitular` | 404 fora do escopo (RNF-001); 409 feedback já enviado ou relato não confirmado; 422 sem fato, ciclo inválido ou modo não permitido (RN-002, RN-004) |
| `FeedbackRepository`, `FatoRepository` | repositório | Consultas próprias. Demais: `ReplicaRepository`, `SolicitacaoFeedbackRepository`, `SessaoFeedbackRepository`, `DisponibilidadeAgendaRepository`, `TermoOfensivoRepository` | — |

---

## DCla-06 – Feedback: domínio de feedbacks e fatos

| Campo | Valor |
|---|---|
| Identificador | `DCla-06` |
| Título | Feedback: domínio de feedbacks e fatos |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar as entidades do feedback, suas versões e as restrições de anonimato e de histórico |
| Público-alvo | Equipe de desenvolvimento, DBA e autores dos contratos (#105) |
| Autora | Isadora Yasmim da Silva |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | DCmp-03; DCD-03, DDC-03, EOBD-03; RF-011 a RF-016, RF-021; RNF-002; RN-001, RN-002, RN-003, RN-004; ADR-10 |
| Fonte | [`DCla_Backend.puml`](DCla_Backend.puml), diagrama `DCla-06_Feedback_Dominio_Feedbacks` |
| Versão | 1.0 (08/12/2026) |

**Figura 6 – Feedback: domínio de feedbacks e fatos (DCla-06).**

![DCla-06 – Feedback: domínio de feedbacks e fatos](img/DCla-06_Feedback_Dominio_Feedbacks.png)

Fonte: elaborado pelo grupo (2026), com base no DCD-03, no EOBD-03 e no ADR-10.

As tabelas associativas do DCD-03 aparecem como coleções do `Feedback`: `fatos` (`FeedbackFato`, referência de objeto, porque `Fato` é do módulo), `competenciaIds` (`FeedbackCompetencia`) e `membrosEquipeIds` (`MembroFeedbackEquipe`), como `Set<UUID>` porque apontam para outros módulos, e `destinatarios`, coleção de `DestinatarioVisibilidade` embutível, porque tem o atributo `ampliadaEm`. Nos modos confidencial e anônimo, `emissorId` e `criadaPor` ficam nulos (ADR-10, item 1), o que `emissorOculto()` indica. `Feedback` não tem operação de exclusão (RN-003): `editar()` cria uma nova `VersaoFeedback`, e a vigente é a de maior `numero`.

---

## DCla-07 – Feedback: domínio de solicitações e sessões

| Campo | Valor |
|---|---|
| Identificador | `DCla-07` |
| Título | Feedback: domínio de solicitações e sessões |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar as entidades de pedido de feedback, sessões e disponibilidade de agenda |
| Público-alvo | Equipe de desenvolvimento e DBA |
| Autora | Isadora Yasmim da Silva |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | DCmp-03; DCD-03, DDC-03, EOBD-03; UC-09, UC-11, UC-12; RF-031, RF-037, RF-038, RF-039; ADR-13 |
| Fonte | [`DCla_Backend.puml`](DCla_Backend.puml), diagrama `DCla-07_Feedback_Dominio_Solicitacoes_Sessoes` |
| Versão | 1.0 (08/12/2026) |

**Figura 7 – Feedback: domínio de solicitações e sessões (DCla-07).**

![DCla-07 – Feedback: domínio de solicitações e sessões](img/DCla-07_Feedback_Dominio_Solicitacoes_Sessoes.png)

Fonte: elaborado pelo grupo (2026), com base no DCD-03 e no EOBD-03.

`Feedback` aparece só com o nome, para mostrar as associações com `SolicitacaoFeedback` e `SessaoFeedback`; seus atributos estão no DCla-06. A anotação privada do participante é lida só por ele, e a avaliação da sessão (UC-12) é gravada em `Feedback.registrarAvaliacaoSessao` (`posturaReceptor`, `agregouValor`), atributos do DDC-03.

---

## DCla-08 – Avaliação: API e aplicação

| Campo | Valor |
|---|---|
| Identificador | `DCla-08` |
| Título | Avaliação: API e aplicação |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar as classes que planejam, executam, encerram, consolidam e moderam os ciclos de avaliação |
| Público-alvo | Equipe de desenvolvimento e autores dos DSeq (#100, #104) e contratos (#105) |
| Autora | Isadora Yasmim da Silva |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | DCmp-04; DCD-04, DDC-04, EOBD-04; UC-13 a UC-17; RF-022 a RF-035; RNF-003, RNF-007, RNF-012; RN-004, RN-005, RN-008; ADR-06, ADR-09, ADR-10 |
| Fonte | [`DCla_Backend.puml`](DCla_Backend.puml), diagrama `DCla-08_Avaliacao_API_Aplicacao` |
| Versão | 1.0 (08/12/2026) |

**Figura 8 – Avaliação: API e aplicação (DCla-08).**

![DCla-08 – Avaliação: API e aplicação](img/DCla-08_Avaliacao_API_Aplicacao.png)

Fonte: elaborado pelo grupo (2026), com base no DCmp-04 e no ADR-10.

`responderAvaliacao` (UC-14, operação 2 sugerida para o DSeq-32) valida o convite e o prazo, marca o convite como `RESPONDIDO` e grava a resposta em transações separadas; grava `avaliadorId` só no modo identificado e, no confidencial, chama `gravarVinculo` (ADR-10, itens 1 e 2). `consolidarResultadosCiclo` (UC-16, operação 3, DSeq-33) delega o cálculo a `ConsolidadorResultados`, que aplica pesos, o mínimo de respondentes e grava `ResultadoConsolidado` com os critérios do cálculo (RN-005, RN-008). `consultarIdentidadeEmissor` passa o avaliado ao `VinculoConfidencialService` (regra 6 do DPac).

**Tabela 7 – Classes do DCla-08.**

| Classe | Estereótipo | Responsabilidade | Exceções (HTTP) |
|---|---|---|---|
| `AvaliacaoController` | controlador | Endpoints do ciclo, da resposta, da moderação e do resultado (T-14 a T-19, T-28 a T-38) | — |
| `CicloRequest`, `RespostaRequest`, `ResultadoResponse` | DTO | `ResultadoResponse` traz só dados consolidados e os critérios do cálculo | 400 |
| `AvaliacaoService` | serviço | Fluxo do ciclo; implementa `ConsultaCiclo` e `DadosDoTitular` | 403 perfil; 404 convite de outro avaliador ou fora do escopo; 409 ciclo fora do status esperado ou convite já respondido; 422 prazo vencido, item obrigatório ausente ou modo não permitido (RN-004) |
| `ConsolidadorResultados` | serviço | Cálculo da consolidação, sem acesso a banco: recebe as respostas, os questionários e as medições já lidos pelo `AvaliacaoService` (DSeq-33) | — |
| `CicloAvaliacaoRepository`, `ConviteAvaliacaoRepository`, `RespostaAvaliacaoRepository` | repositório | Consultas próprias. Demais: `ResultadoConsolidadoRepository` | — |

---

## DCla-09 – Avaliação: domínio do ciclo

| Campo | Valor |
|---|---|
| Identificador | `DCla-09` |
| Título | Avaliação: domínio do ciclo |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar o ciclo e sua configuração (avaliados, modalidades, objetivos) |
| Público-alvo | Equipe de desenvolvimento e DBA |
| Autora | Isadora Yasmim da Silva |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | DCmp-04; DCD-04, DDC-04, EOBD-04; UC-13, UC-15; RF-022, RF-024, RF-025, RF-030; RN-004, RN-005 |
| Fonte | [`DCla_Backend.puml`](DCla_Backend.puml), diagrama `DCla-09_Avaliacao_Dominio_Ciclo` |
| Versão | 1.0 (08/12/2026) |

**Figura 9 – Avaliação: domínio do ciclo (DCla-09).**

![DCla-09 – Avaliação: domínio do ciclo](img/DCla-09_Avaliacao_Dominio_Ciclo.png)

Fonte: elaborado pelo grupo (2026), com base no DCD-04 e no EOBD-04.

`CicloAvaliacao` é a raiz do agregado: avaliados, modalidades e objetivos só são alterados por suas operações, que verificam o status (só em `PLANEJADO`). `CicloCompetencia` é a coleção `competenciaIds`. `ModalidadeCiclo` concentra as regras de RN-004 (modo de identificação) e RN-005 (mínimo de 3 respondentes).

---

## DCla-10 – Avaliação: domínio de convites, respostas e resultados

| Campo | Valor |
|---|---|
| Identificador | `DCla-10` |
| Título | Avaliação: domínio de convites, respostas e resultados |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar como convite, resposta e resultado ficam desvinculados no código, como no ECBD |
| Público-alvo | Equipe de desenvolvimento, DBA e autores dos contratos (#105) |
| Autora | Isadora Yasmim da Silva |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | DCmp-04; DCD-04, DDC-04, EOBD-04; UC-14, UC-16, UC-17; RF-027, RF-032, RF-035; RNF-003, RNF-007; RN-005, RN-008; ADR-10; decisão M-04 e M-08 do modelo ER |
| Fonte | [`DCla_Backend.puml`](DCla_Backend.puml), diagrama `DCla-10_Avaliacao_Dominio_Respostas` |
| Versão | 1.0 (08/12/2026) |

**Figura 10 – Avaliação: domínio de convites, respostas e resultados (DCla-10).**

![DCla-10 – Avaliação: domínio de convites, respostas e resultados](img/DCla-10_Avaliacao_Dominio_Respostas.png)

Fonte: elaborado pelo grupo (2026), com base no DCD-04, no EOBD-04 e no ADR-10.

Não há associação entre `ConviteAvaliacao` e `RespostaAvaliacao` (M-04), nem atributo de horário na resposta. `rascunhoCifrado` é cifrado por `CriptografiaCampos` (K_dados, DCla-20) e apagado em `marcarRespondido()`. `ItemResposta` de modalidade não identificada não tem consulta para o avaliado, o gestor ou a diretoria; eles leem só `ResultadoConsolidado` (ADR-10, item 7).

---

## DCla-11 – Desenvolvimento: API e aplicação

| Campo | Valor |
|---|---|
| Identificador | `DCla-11` |
| Título | Desenvolvimento: API e aplicação |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar as classes que mantêm planos de ação, metas, indicadores e check-ins |
| Público-alvo | Equipe de desenvolvimento e autores dos DSeq (#101, #104) |
| Autora | Isadora Yasmim da Silva |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | DCmp-05; DCD-05, DDC-05, EOBD-05; UC-18 a UC-21; RF-023, RF-036, RF-041 a RF-047; RN-004, RN-006; ADR-06, ADR-09 |
| Fonte | [`DCla_Backend.puml`](DCla_Backend.puml), diagrama `DCla-11_Desenvolvimento_API_Aplicacao` |
| Versão | 1.0 (08/12/2026) |

**Figura 11 – Desenvolvimento: API e aplicação (DCla-11).**

![DCla-11 – Desenvolvimento: API e aplicação](img/DCla-11_Desenvolvimento_API_Aplicacao.png)

Fonte: elaborado pelo grupo (2026), com base no DCmp-05.

**Tabela 8 – Classes do DCla-11.**

| Classe | Estereótipo | Responsabilidade | Exceções (HTTP) |
|---|---|---|---|
| `DesenvolvimentoController` | controlador | Planos (T-20 a T-22), metas (T-23, T-24, T-64) e check-ins (T-59) | — |
| `PlanoAcaoRequest`, `MetaRequest`, `CheckInRequest` | DTO | Entrada da API; o plano recebe só `feedbackId`, e os participantes são definidos pelo serviço | 400 |
| `DesenvolvimentoService` | serviço | `criarPlanoAcao` (UC-19, alternativa sugerida para o #104) lê o feedback de origem e aplica RN-006; metas, medições e check-ins; operações chamadas por `avaliacao` (`criarIndicadoresDoCiclo`, `agendarCheckInsDoCiclo`, `medicoesDoCiclo`); rotina `lembrarPrazos`; `DadosDoTitular` | 403 quem não é participante; 404 feedback ou plano fora do escopo; 409 já existe plano para o feedback; 422 feedback não construtivo ou datas inválidas |
| `MetaRepository`, `PlanoAcaoRepository`, `CheckInRepository` | repositório | Consultas próprias. Demais: `IndicadorRepository`, `ConfiguracaoCheckInRepository` | — |

---

## DCla-12 – Desenvolvimento: domínio de metas, indicadores e check-ins

| Campo | Valor |
|---|---|
| Identificador | `DCla-12` |
| Título | Desenvolvimento: domínio de metas, indicadores e check-ins |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar as entidades de metas, indicadores, medições e check-ins |
| Público-alvo | Equipe de desenvolvimento e DBA |
| Autora | Isadora Yasmim da Silva |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | DCmp-05; DCD-05, DDC-05, EOBD-05; UC-18, UC-21; RF-023, RF-036, RF-046, RF-047; RN-006 |
| Fonte | [`DCla_Backend.puml`](DCla_Backend.puml), diagrama `DCla-12_Desenvolvimento_Dominio_Metas` |
| Versão | 1.0 (08/12/2026) |

**Figura 12 – Desenvolvimento: domínio de metas, indicadores e check-ins (DCla-12).**

![DCla-12 – Desenvolvimento: domínio de metas, indicadores e check-ins](img/DCla-12_Desenvolvimento_Dominio_Metas.png)

Fonte: elaborado pelo grupo (2026), com base no DCD-05 e no EOBD-05.

`CheckInMeta` e `CheckInPlano` são as coleções `metas` e `planos` do `CheckIn`. O indicador pertence a uma meta (objeto) ou a um objetivo do ciclo (`objetivoId`, porque `ObjetivoCiclo` é de `avaliacao`), nunca aos dois. `PlanoAcao` aparece só com o nome; está detalhado no DCla-13.

---

## DCla-13 – Desenvolvimento: domínio de planos de ação

| Campo | Valor |
|---|---|
| Identificador | `DCla-13` |
| Título | Desenvolvimento: domínio de planos de ação |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar o plano de ação e a restrição de quem o define quando o feedback de origem é confidencial |
| Público-alvo | Equipe de desenvolvimento, DBA e autores dos contratos (#105) |
| Autora | Isadora Yasmim da Silva |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | DCmp-05; DCD-05, DDC-05, EOBD-05; UC-19, UC-20; RF-042 a RF-045; RN-004, RN-006; ADR-10 |
| Fonte | [`DCla_Backend.puml`](DCla_Backend.puml), diagrama `DCla-13_Desenvolvimento_Dominio_Planos` |
| Versão | 1.0 (08/12/2026) |

**Figura 13 – Desenvolvimento: domínio de planos de ação (DCla-13).**

![DCla-13 – Desenvolvimento: domínio de planos de ação](img/DCla-13_Desenvolvimento_Dominio_Planos.png)

Fonte: elaborado pelo grupo (2026), com base no DCD-05, na RN-006 e no ADR-10.

O plano é criado só pela operação estática `criarAPartirDe`, que recebe o `FeedbackResumo` do módulo `feedback` (DCla-05). Se a origem oculta o emissor (`emissorOculto`, verdadeiro nos modos confidencial e anônimo), `emissorId` fica nulo e os participantes são o receptor e o gestor direto; caso contrário, o receptor e o emissor (RN-006). Assim, o emissor de feedback confidencial ou anônimo nunca define o plano com o receptor, e o plano não revela a identidade que o feedback esconde (RN-004). O `FeedbackResumo` entregue a `desenvolvimento` traz `emissorId` nulo nesses dois modos (ADR-10, item 1).

---

## DCla-14 – Análise: API e aplicação

| Campo | Valor |
|---|---|
| Identificador | `DCla-14` |
| Título | Análise: API e aplicação |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar as classes que montam painéis, tendências, histórico e exportação, sem dados próprios |
| Público-alvo | Equipe de desenvolvimento e autores dos DSeq (#101) |
| Autora | Isadora Yasmim da Silva |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | DCmp-06; UC-22, UC-23, UC-24; RF-048 a RF-052; RNF-001, RNF-020; RN-005, RN-008, RN-015; ADR-09 |
| Fonte | [`DCla_Backend.puml`](DCla_Backend.puml), diagrama `DCla-14_Analise_API_Aplicacao` |
| Versão | 1.0 (08/12/2026) |

**Figura 14 – Análise: API e aplicação (DCla-14).**

![DCla-14 – Análise: API e aplicação](img/DCla-14_Analise_API_Aplicacao.png)

Fonte: elaborado pelo grupo (2026), com base no DCmp-06.

O módulo não tem entidade nem repositório (DCmp-06, D-02 do DCD). `AnaliseService` lê os serviços de `organizacao`, `avaliacao`, `desenvolvimento`, `feedback` e `competencias` e devolve DTOs. Cada série tem `resumoTextual`, para a tabela e o texto equivalentes ao gráfico (RNF-020). Exceções: 403 para perfil sem acesso ao painel; 404 para colaborador fora do escopo.

---

## DCla-15 – Privacidade: API e aplicação

| Campo | Valor |
|---|---|
| Identificador | `DCla-15` |
| Título | Privacidade: API e aplicação |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar as classes que atendem consentimentos, direitos do titular, retenção e incidentes |
| Público-alvo | Equipe de desenvolvimento, Encarregado (DPO) e autores dos DSeq (#101, #104) |
| Autora | Isadora Yasmim da Silva |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | DCmp-07; DCD-07, DDC-07, EOBD-07; UC-25 a UC-30; RF-053 a RF-063; RN-011, RN-012, RN-016; ADR-06, ADR-12 |
| Fonte | [`DCla_Backend.puml`](DCla_Backend.puml), diagrama `DCla-15_Privacidade_API_Aplicacao` |
| Versão | 1.0 (08/12/2026) |

**Figura 15 – Privacidade: API e aplicação (DCla-15).**

![DCla-15 – Privacidade: API e aplicação](img/DCla-15_Privacidade_API_Aplicacao.png)

Fonte: elaborado pelo grupo (2026), com base no DCmp-07.

**Tabela 9 – Classes do DCla-15.**

| Classe | Estereótipo | Responsabilidade | Exceções (HTTP) |
|---|---|---|---|
| `PrivacidadeController` | controlador | Endpoints de aviso, consentimento, direitos, fila do Encarregado, categorias e incidentes (T-04, T-41, T-54, T-60 a T-62) | — |
| `SolicitacaoTitularRequest`, `IncidenteRequest` | DTO | Entrada da API | 400 |
| `PrivacidadeService` | serviço | `solicitarDireitoTitular` (UC-25, alternativa sugerida para o #104), tratamento pelo Encarregado (UC-27), categorias e retenção (UC-28, UC-30), incidentes (UC-29) | 403 perfil (só Encarregado trata solicitações); 404 solicitação de outro titular; 409 solicitação já respondida; 422 retenção bloqueada por processo judicial |
| `DadosDoTitularService` | serviço | Coordena as implementações de `DadosDoTitular` dos módulos; ele próprio implementa a interface | — |
| `SolicitacaoTitularRepository`, `CategoriaDadoRepository` | repositório | Consultas próprias. Demais: `CompartilhamentoDadosRepository`, `BloqueioLegalRepository`, `TermoConsentimentoRepository`, `ConsentimentoRepository`, `IncidenteSegurancaRepository` | — |

---

## DCla-16 – Privacidade: domínio LGPD

| Campo | Valor |
|---|---|
| Identificador | `DCla-16` |
| Título | Privacidade: domínio LGPD |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar as entidades de inventário, consentimento, direitos do titular e incidentes |
| Público-alvo | Equipe de desenvolvimento, DBA e Encarregado (DPO) |
| Autora | Isadora Yasmim da Silva |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | DCmp-07; DCD-07, DDC-07, EOBD-07; RF-054 a RF-063; RNF-032; RN-012, RN-016 |
| Fonte | [`DCla_Backend.puml`](DCla_Backend.puml), diagrama `DCla-16_Privacidade_Dominio_LGPD` |
| Versão | 1.0 (08/12/2026) |

**Figura 16 – Privacidade: domínio LGPD (DCla-16).**

![DCla-16 – Privacidade: domínio LGPD](img/DCla-16_Privacidade_Dominio_LGPD.png)

Fonte: elaborado pelo grupo (2026), com base no DCD-07 e no EOBD-07.

As oito classes do DCD-07 que ficam no esquema `trilha`. `TitularAfetado` é embutível no `IncidenteSeguranca`, porque só existe com ele e não tem identificador próprio. `prazoRetencaoMeses` é `Integer`, porque pode ser nulo: nesse caso vale o prazo da `ConfiguracaoOrganizacao` (RN-011).

---

## DCla-17 – Privacidade: auditoria e vínculo confidencial

| Campo | Valor |
|---|---|
| Identificador | `DCla-17` |
| Título | Privacidade: auditoria e vínculo confidencial |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar as classes da trilha de auditoria e o caminho isolado do vínculo confidencial |
| Público-alvo | Equipe de desenvolvimento, DBA e autores dos DSeq (#100) |
| Autora | Isadora Yasmim da Silva |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | DCmp-07; DCD-07, DDC-07, EOBD-07; RNF-003, RNF-005; RN-004; ADR-05, ADR-10, ADR-11, ADR-12 |
| Fonte | [`DCla_Backend.puml`](DCla_Backend.puml), diagrama `DCla-17_Privacidade_Auditoria_Vinculo` |
| Versão | 1.0 (08/12/2026) |

**Figura 17 – Privacidade: auditoria e vínculo confidencial (DCla-17).**

![DCla-17 – Privacidade: auditoria e vínculo confidencial](img/DCla-17_Privacidade_Auditoria_Vinculo.png)

Fonte: elaborado pelo grupo (2026), com base no DCmp-07, no EOBD-07 e nos ADR-10 e ADR-11.

**Tabela 10 – Classes do DCla-17.**

| Classe | Estereótipo | Responsabilidade | Exceções (HTTP) |
|---|---|---|---|
| `AuditoriaService` | serviço | Implementa `Auditoria`; encadeia o *hash* do registro anterior (`hashAnterior`) | — |
| `RegistroAuditoria` | entidade | Registro somente de inclusão, no esquema `auditoria` | — |
| `RegistroAuditoriaRepository` | repositório | Inclusão e leitura; não há operação de alteração | — |
| `VinculoConfidencialService` | serviço, confidencial | Grava, consulta e elimina vínculos; único com o papel `app_confidencial` | 403 perfil diferente de RH ou RH avaliado (RN-004); 404 vínculo inexistente (inclusive no modo anônimo, em que nenhum vínculo existe) |
| `VinculoConfidencial` | entidade, confidencial | `emissorCifrado` no lugar de `emissor_id` (decisão D-04 do EOBD) | — |
| `RepositorioVinculoConfidencial` | repositório, confidencial | Acesso exclusivo ao esquema `confidencial`, por pool próprio | — |
| `CifradorVinculo` | confidencial | Cifra e decifra o emissor com AES-256-GCM e K_vinculo, recebida do cofre (ADR-11) | — |

`eliminarVinculosDoEmissor` existe porque o emissor cifrado não pode ser buscado por consulta (decisão D-04 do EOBD): a operação decifra os vínculos em lote dentro do componente e devolve quantos eliminou, para a retenção e a eliminação a pedido do titular.

---

## DCla-18 – Notificação

| Campo | Valor |
|---|---|
| Identificador | `DCla-18` |
| Título | Notificação |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar as classes que recebem pedidos de aviso, aplicam preferências e enviam e-mails pela caixa de saída |
| Público-alvo | Equipe de desenvolvimento e autores dos DSeq (#100) |
| Autora | Isadora Yasmim da Silva |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | DCmp-08; DCD-08, DDC-08, EOBD-08; UC-31; RF-026, RF-037, RF-040; ADR-06, ADR-13 |
| Fonte | [`DCla_Backend.puml`](DCla_Backend.puml), diagrama `DCla-18_Notificacao` |
| Versão | 1.0 (08/12/2026) |

**Figura 18 – Notificação (DCla-18).**

![DCla-18 – Notificação](img/DCla-18_Notificacao.png)

Fonte: elaborado pelo grupo (2026), com base no DCmp-08 e no ADR-06.

`NotificacaoService` implementa `Notificador` e `DadosDoTitular`. `notificar` grava a `Notificacao` e, se a preferência do tipo estiver ativa, a `CaixaSaidaEmail` na mesma transação da ação de negócio. `processarCaixaSaida` roda pelo `AgendadorComTrava` e entrega cada mensagem por `AdaptadorSmtp` ao serviço de e-mail (único sistema externo do backend), com novas tentativas e espera crescente. `CaixaSaidaEmail` é acréscimo físico do EOBD-08, sem classe no DCD (decisão D-07 do DCD). Exceção: 404 para notificação de outro usuário.

---

## DCla-19 – Compartilhado: contratos transversais

| Campo | Valor |
|---|---|
| Identificador | `DCla-19` |
| Título | Compartilhado: contratos transversais |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar as quatro interfaces declaradas em `compartilhado` e os objetos que elas trocam |
| Público-alvo | Equipe de desenvolvimento e revisores dos DCmp e DSeq |
| Autora | Isadora Yasmim da Silva |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | DCmp-09; DPac-02 (regras 4 e 5); ADR-06, ADR-10, ADR-12 |
| Fonte | [`DCla_Backend.puml`](DCla_Backend.puml), diagrama `DCla-19_Compartilhado_Contratos` |
| Versão | 1.0 (08/12/2026) |

**Figura 19 – Compartilhado: contratos transversais (DCla-19).**

![DCla-19 – Compartilhado: contratos transversais](img/DCla-19_Compartilhado_Contratos.png)

Fonte: elaborado pelo grupo (2026), com base no DCmp-09 e na regra 4 do DPac.

As interfaces permitem a inversão de dependência da regra 4 do DPac. As notas dizem quem implementa cada uma. Os tipos `AcaoAuditoria` e `TipoNotificacao`, usados por `EventoAuditoria` e `PedidoNotificacao`, são declarados aqui (decisão D-03).

---

## DCla-20 – Compartilhado: mecanismos técnicos e erros

| Campo | Valor |
|---|---|
| Identificador | `DCla-20` |
| Título | Compartilhado: mecanismos técnicos e erros |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar as classes de segurança de sessão, tratamento de erros, criptografia de campos e agendamento com trava |
| Público-alvo | Equipe de desenvolvimento e autores dos contratos (#105) |
| Autora | Isadora Yasmim da Silva |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | DCmp-09; EOBD-09; RNF-006, RNF-021; ADR-01, ADR-06, ADR-08, ADR-09, ADR-11 |
| Fonte | [`DCla_Backend.puml`](DCla_Backend.puml), diagrama `DCla-20_Compartilhado_Mecanismos` |
| Versão | 1.0 (08/12/2026) |

**Figura 20 – Compartilhado: mecanismos técnicos e erros (DCla-20).**

![DCla-20 – Compartilhado: mecanismos técnicos e erros](img/DCla-20_Compartilhado_Mecanismos.png)

Fonte: elaborado pelo grupo (2026), com base no DCmp-09 e nos ADR-01, ADR-08 e ADR-09.

**Tabela 11 – Classes do DCla-20 e componentes do DCmp-09.**

| Classe | Componente do DCmp-09 | Responsabilidade |
|---|---|---|
| `ConfiguracaoSeguranca` | `SegurancaSessaoCsrf` | Cadeia de filtros do Spring Security: sessão no PostgreSQL (`spring_session`, EOBD-09), CSRF por cabeçalho `X-XSRF-TOKEN`, perfis por endpoint (ADR-08, ADR-09) |
| `UsuarioAutenticado` | `SegurancaSessaoCsrf` | Usuário da sessão, passado aos serviços para a autorização por escopo |
| `ManipuladorErros`, `ExcecaoDominio` e subclasses | `TratamentoErros` | Converte exceções em *Problem Details* com o status HTTP, sem detalhes internos (RNF-021) |
| `CriptografiaCampos` | `CriptografiaCampos` | Cifra campos com K_dados (segredo TOTP, rascunho da avaliação) |
| `AgendadorComTrava` | `AgendadorComTrava` | Executa rotinas com trava em `shedlock` (EOBD-09), para uma única instância por vez (ADR-06) |

---

## Coerência com o ECBD e o EOBD

Toda tabela do EOBD corresponde a uma classe ou a uma coleção de classe nos DCla, e toda entidade dos DCla tem tabela.

**Tabela 12 – Tabelas do EOBD e sua representação nos DCla.** As 62 tabelas dos EOBD-01 a EOBD-09.

| EOBD | Tabela | Representação no código | DCla |
|---|---|---|---|
| EOBD-01 | `colaborador`, `perfil_colaborador`, `cargo`, `equipe`, `importacao_cadastro`, `configuracao_organizacao` | Entidades de mesmo nome (DCD-01) | DCla-02 |
| EOBD-01 | `codigo_recuperacao`, `token_redefinicao_senha` | `CodigoRecuperacao`, `TokenRedefinicaoSenha` (acréscimos do ADR-07) | DCla-02 |
| EOBD-02 | `competencia`, `cargo_competencia`, `competencia_atribuida`, `questionario`, `pergunta` | Entidades de mesmo nome | DCla-04 |
| EOBD-03 | `fato`, `feedback`, `versao_feedback`, `replica`, `termo_ofensivo` | Entidades de mesmo nome | DCla-06 |
| EOBD-03 | `feedback_fato`, `feedback_competencia`, `membro_feedback_equipe` | Coleções `Feedback.fatos`, `Feedback.competenciaIds`, `Feedback.membrosEquipeIds` | DCla-06 |
| EOBD-03 | `destinatario_visibilidade` | Embutível `DestinatarioVisibilidade` na coleção `Feedback.destinatarios` | DCla-06 |
| EOBD-03 | `solicitacao_feedback`, `destinatario_solicitacao`, `sessao_feedback`, `participante_sessao`, `disponibilidade_agenda` | Entidades de mesmo nome | DCla-07 |
| EOBD-04 | `ciclo_avaliacao`, `avaliado_ciclo`, `objetivo_ciclo`, `modalidade_ciclo` | Entidades de mesmo nome | DCla-09 |
| EOBD-04 | `ciclo_competencia` | Coleção `CicloAvaliacao.competenciaIds` | DCla-09 |
| EOBD-04 | `convite_avaliacao`, `resposta_avaliacao`, `item_resposta`, `resultado_consolidado` | Entidades de mesmo nome | DCla-10 |
| EOBD-05 | `meta`, `indicador`, `medicao_indicador`, `configuracao_check_in`, `check_in` | Entidades de mesmo nome | DCla-12 |
| EOBD-05 | `check_in_meta`, `check_in_plano` | Coleções `CheckIn.metas`, `CheckIn.planos` | DCla-12 |
| EOBD-05 | `plano_acao`, `acao_plano`, `ponto_monitoramento` | Entidades de mesmo nome | DCla-13 |
| EOBD-07 | `categoria_dado`, `compartilhamento_dados`, `bloqueio_legal`, `termo_consentimento`, `consentimento`, `solicitacao_titular`, `incidente_seguranca` | Entidades de mesmo nome | DCla-16 |
| EOBD-07 | `titular_afetado` | Embutível `TitularAfetado` na coleção `IncidenteSeguranca.titulares` | DCla-16 |
| EOBD-07 | `auditoria.registro_auditoria`, `confidencial.vinculo_confidencial` | `RegistroAuditoria`, `VinculoConfidencial` | DCla-17 |
| EOBD-08 | `notificacao`, `preferencia_notificacao`, `caixa_saida_email` | `Notificacao`, `PreferenciaNotificacao`, `CaixaSaidaEmail` | DCla-18 |
| EOBD-09 | `spring_session`, `spring_session_attributes`, `shedlock` | Sem classe: estrutura das bibliotecas, usada por `ConfiguracaoSeguranca` e `AgendadorComTrava` | DCla-20 |

**Tabela 13 – Diferenças de representação entre DDC, EOBD e DCla.**

| Ponto | DDC | EOBD | DCla |
|---|---|---|---|
| Emissor do vínculo confidencial | `emissor_id` (FK) | `emissor_cifrado` (`bytea`), decisão D-04 do EOBD | `emissorCifrado : byte[]`, segue o EOBD |
| Rascunho da avaliação | `rascunho_cifrado : text` | `bytea`, decisão D-05 do EOBD | `rascunhoCifrado : byte[]`, segue o EOBD |
| Segredo TOTP, códigos de recuperação, token de senha, caixa de saída | Ausentes | Acréscimos físicos | Classes ou atributos, seguem o EOBD |
| Enumerações locais (`Feedback.status` etc.) | Sem nome | `varchar(40)` com `CHECK` | Enum com nome (decisão D-01) |

---

## Operações para os DSeq e contratos

A issue #104 escolheu as três primeiras operações da Tabela 14, detalhadas nos DSeq-31 a DSeq-33 ([DSeq de operações de classe](DSeq_Operacoes_de_Classe.md)); a #105 escreve um contrato para cada. As alternativas ficam com os DSeq entre componentes (#101). As assinaturas nos DCla são:

**Tabela 14 – Operações candidatas aos DSeq-31 a DSeq-33 e aos CTR-01 a CTR-03.**

| Operação | Classe · DCla | Caso de uso | Regras que o DSeq e o contrato devem mostrar |
|---|---|---|---|
| `registrarFeedback(id : UUID, req : FeedbackRequest, ator : UsuarioAutenticado) : Feedback` | `FeedbackService` · DCla-05 (domínio no DCla-06) | UC-08 | RN-002, RN-004, RNF-024, `ConsultaCiclo`, `VinculoConfidencialService`, `Notificador` |
| `responderAvaliacao(conviteId : UUID, req : RespostaRequest, ator : UsuarioAutenticado) : void` | `AvaliacaoService` · DCla-08 (domínio no DCla-10) | UC-14 | ADR-10 itens 1, 2 e 5; prazo do convite |
| `consolidarResultadosCiclo(cicloId : UUID) : List<ResultadoConsolidado>` | `AvaliacaoService`, `ConsolidadorResultados` · DCla-08 (domínio nos DCla-09 e DCla-10) | UC-16 | RN-005, RN-008, M-08 |
| `criarPlanoAcao(req : PlanoAcaoRequest, ator : UsuarioAutenticado) : PlanoAcao` (alternativa) | `DesenvolvimentoService` · DCla-11 (domínio no DCla-13) | UC-19 | RN-004, RN-006, RF-042 |
| `solicitarDireitoTitular(req : SolicitacaoTitularRequest, ator : UsuarioAutenticado) : SolicitacaoTitular` (alternativa) | `PrivacidadeService` · DCla-15 (domínio no DCla-16) | UC-25 | RF-056 a RF-059, prazo da solicitação |

---

## Verificação de consistência

**Tabela 15 – Itens do checklist do Apêndice 2 do enunciado que envolvem os DCla.**

| Item | Situação |
|---|---|
| a) Classes do MER/DCD no dicionário | Atendido pelo ECBD (#99). Toda entidade dos DCla vem do DCD ou dos acréscimos do EOBD (Tabela 12) |
| c) DImp, DPac e DCmp mostram o banco | Os repositórios dos DCla correspondem aos componentes de persistência dos DCmp; os esquemas `trilha`, `auditoria` e `confidencial` são os do EOBD |
| f) Toda operação do DCla aparece em DSeq e tem contrato | Parcial: as três operações da Tabela 14 escolhidas pela #104 aparecem nos DSeq-31 a DSeq-33 e têm os contratos CTR-01 a CTR-03 ([contratos de operação](CTR_Contratos_de_Operacao.md), #105); as demais operações devem aparecer nos DSeq entre componentes (#100, #101) |
| j) Componentes coerentes entre DImp, DPac, DCmp e DCla | Atendido: cada componente dos DCmp-01 a DCmp-09 tem classe correspondente (Tabela 2 e Tabela 11), nos pacotes do DPac-02, dentro do JAR do DImp-01 |

---

## Decisões e observações

- **D-01 – Nome das enumerações locais.** O DDC dá valores a enumerações sem nome (por exemplo, `Feedback.status`). No código elas recebem nome: `ModalidadeFeedback`, `StatusFeedback`, `StatusDestinatario`, `StatusSessao`, `TipoObjetivo`, `ModalidadeResultado`, `EscopoMeta`, `ResultadoFinal`, `StatusAcao`, `AcaoFimPrazo`, `TipoEntidade`, `StatusSolicitacao`, `OrigemVinculo` e `SituacaoEnvio` (esta com os valores do EOBD-08). Os valores são os do DDC e do EOBD.
- **D-02 – Divisão dos módulos e numeração.** A issue pede um DCla por componente. Para manter 7 ± 2 elementos, a API e a aplicação de cada módulo ficam num diagrama e o domínio em um ou dois. A numeração é sequencial (`DCla-01` a `DCla-20` no backend e `DCla-21` a `DCla-29` no frontend), e a Tabela 1 do guia de padrões foi atualizada.
- **D-03 – `AcaoAuditoria` e `TipoNotificacao` em `compartilhado`.** O DDC-07 e o DDC-08 descrevem essas enumerações nos módulos `privacidade` e `notificacao`. Como `EventoAuditoria` e `PedidoNotificacao` fazem parte dos contratos de `compartilhado`, que não pode depender de módulo de negócio (regra 5 do DPac), as duas são declaradas em `compartilhado`. Os valores não mudam.
- **D-04 – `UsuarioAutenticado.perfis` em texto.** Pelo mesmo motivo, os perfis da sessão são os nomes dos valores de `Perfil` (DDC-01), e não o tipo do módulo `organizacao`.
- **D-05 – Ciência do aviso de privacidade.** O ECBD não tem classe para a ciência do aviso (T-04). `registrarCiencia` grava um `RegistroAuditoria` com a ação `CRIACAO` e a entidade `AvisoPrivacidade`, sem tabela nova. Se o grupo preferir uma classe própria, ela entra no ER, no DDC e no EOBD.
- **D-06 – Repositórios desenhados.** Cada diagrama de API e aplicação mostra os repositórios das raízes de agregado com consultas próprias; os demais estão listados nas tabelas de classes. Todos estendem `JpaRepository<T, UUID>`.
- **D-07 – Pendências do ECBD.** Os 8 pontos da decisão D-11 do EOBD (por exemplo, `mensagem` na solicitação de feedback e `titulo` no plano) não foram aplicados, para os DCla continuarem iguais ao DDC e ao EOBD.

---

## Referências

- LARMAN, C. *Utilizando UML e Padrões: uma introdução à análise e ao projeto orientados a objetos e ao desenvolvimento iterativo*. 3. ed. Porto Alegre: Bookman, 2007. Cap. 13 (arquitetura lógica em camadas).
- OMG. [Unified Modeling Language (UML), versão 2.5.1](https://www.omg.org/spec/UML/2.5.1). 2017. Notação dos diagramas de classes.
- PLANTUML. [Guia de referência da linguagem](https://plantuml.com/guide).

**Fontes internas do projeto**

- [Guia de padrões da arquitetura](../../Padroes.md) (#79).
- [Decisões arquiteturais](../../Decisoes_Arquiteturais.md) (#80): ADR-01, ADR-04 a ADR-12.
- [Diagramas de pacotes](../n2-containers/DPac_Pacotes.md) (#90): regras de dependência 1 a 6.
- [DCmp do backend](../n3-componentes/DCmp_Backend.md) (#97).
- [DCD](../n3-componentes/DCD_Diagramas_Conceituais.md) e [DDC](../n3-componentes/DDC_Dicionarios_de_Classes.md) (#99).
- [EOBD](EOBD_Esquemas_Operacionais.md) (#102).
- [Lista Geral de Requisitos](../../../analise/Lista_Geral_Requisitos.md) (#45).

**Uso de inteligência artificial**

- ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para redigir a primeira versão dos diagramas de classes DCla-01 a DCla-29 e de suas descrições a partir da issue #103, dos DCmp (#97, #98), do ECBD (#99), do EOBD (#102) e das decisões arquiteturais (#80). Questão: Apêndice II, Seção II.16 ([Apêndice II](../../../entrega/apendices/Apendice_II_Prompts_IA.md)).
- ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para revisar o PR #140 e corrigir os DCla-05, DCla-06 e DCla-13 (emissor oculto também no modo anônimo, ADR-10, item 1), gerar de novo as imagens dos DCla-05, DCla-06, DCla-10 e DCla-13 e resolver o conflito de mesclagem com a `main`. Questão: Apêndice II, Seção II.18 ([Apêndice II](../../../entrega/apendices/Apendice_II_Prompts_IA.md)).
- ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para acrescentar `medicoesDoCiclo` ao DCla-11 e os parâmetros `questionarios` e `medicoes` a `ConsolidadorResultados.consolidar` no DCla-08, junto com os DSeq-31 a DSeq-33 (#104). Questão: Apêndice II, Seção II.19 ([Apêndice II](../../../entrega/apendices/Apendice_II_Prompts_IA.md)).

A lista consolidada do projeto está em [Referências](../../../entrega/Referencias.md).

---

## Histórico de revisões

| Versão | Data | Autora | Alteração |
|---|---|---|---|
| 1.0 | 08/12/2026 | Isadora Yasmim da Silva | Versão inicial: DCla-01 a DCla-20 (issue #103) |
| 1.1 | 08/12/2026 | Isadora Yasmim da Silva | Revisão do PR #140: emissor oculto nos modos confidencial e anônimo (DCla-05, DCla-06, DCla-13); imagem do DCla-10 gerada de novo |
| 1.2 | 08/12/2026 | Isadora Yasmim da Silva | DSeq de operações (#104, decisão D-05): `DesenvolvimentoService.medicoesDoCiclo` (DCla-11) e parâmetros `questionarios` e `medicoes` em `ConsolidadorResultados.consolidar` (DCla-08); Tabelas 14 e 15 atualizadas |
| 1.3 | 08/12/2026 | Verônica Ribeiro Oliveira Palmeira | Tabela 15, item f: contratos CTR-01 a CTR-03 escritos, com link (issue #105) |
