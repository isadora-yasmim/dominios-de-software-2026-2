# Diagramas de pacotes

**Projeto:** Sistema Web de Feedback e Gestão de Competências (Trilha) · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Versão:** 1.1 · **Data:** 08/12/2026 · **Issue:** #90 · **Autora:** Isadora Yasmim da Silva · **Revisor:** Davi Augusto Ferreira de Carvalho

| Item | Descrição |
|---|---|
| Tipo e natureza | Diagramas UML de pacotes, descritivos, da organização lógica do código do front-end e do back-end |
| Propósito | Mostrar como o sistema é dividido em pacotes, que dependências são permitidas entre eles, em que pacote fica o esquema de banco de dados e quais pacotes geram diagramas de componentes (DCmp) e esquemas conceituais de banco de dados (ECBD) |
| Público-alvo | Equipe de desenvolvimento; autores dos DCmp (#97, #98), do ECBD (#99), do EOBD (#102), dos DCla (#103) e da matriz da arquitetura (#106) |
| Uso no documento final | Seção 5 – N2 (Containers) |
| Identificadores | `DPac-01` (visão geral), `DPac-02` (módulos do back-end) e `DPac-03` (pacotes do front-end) |

---

## Sumário

1. [DPac-01 – Visão geral: front-end, back-end e camadas](#dpac-01--visão-geral-front-end-back-end-e-camadas)
2. [DPac-02 – Módulos de negócio do back-end](#dpac-02--módulos-de-negócio-do-back-end)
3. [DPac-03 – Pacotes do front-end](#dpac-03--pacotes-do-front-end)
4. [Regras de dependência](#regras-de-dependência)
5. [Pacotes que geram DCmp e ECBD](#pacotes-que-geram-dcmp-e-ecbd)
6. [Onde fica o esquema de banco de dados](#onde-fica-o-esquema-de-banco-de-dados)
7. [Decisões e observações](#decisões-e-observações)
8. [Rastreabilidade](#rastreabilidade)
9. [Referências](#referências)
10. [Histórico de revisões](#histórico-de-revisões)

A divisão em três diagramas segue a regra de 7 ± 2 elementos por diagrama. O DPac-01 é a visão de conjunto pedida na issue. O DPac-02 e o DPac-03 detalham os dois pacotes de nível mais alto, como prevê a seção 2 do [guia de padrões](../../Padroes.md) ("vistas adicionais a partir de `DPac-02`").

---

## DPac-01 – Visão geral: front-end, back-end e camadas

| Campo | Valor |
|---|---|
| Identificador | `DPac-01` |
| Título | Visão geral: front-end, back-end e camadas |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar os dois pacotes de nível mais alto (SPA e API), os pacotes internos de cada um, as camadas de um módulo de negócio, as dependências permitidas e o pacote que contém o esquema de banco de dados |
| Público-alvo | Equipe de desenvolvimento; revisores do checklist de consistência |
| Autora | Isadora Yasmim da Silva |
| Revisor | Davi Augusto Ferreira de Carvalho |
| Referências | ADR-01, ADR-02, ADR-04, ADR-05, ADR-08, ADR-09, ADR-11; RNF-026, RNF-028, RNF-035; DImp-01, DPac-02, DPac-03 |
| Fonte | [`DPac-01_Visao_Geral.puml`](DPac-01_Visao_Geral.puml) |
| Versão | 1.1 (08/12/2026) |

**Figura 1 – Visão geral dos pacotes: front-end, back-end e camadas (DPac-01).**

![DPac-01 – Visão geral dos pacotes: front-end, back-end e camadas](img/DPac-01_Visao_Geral.png)

Fonte: elaborado pelo grupo (2026), com base no ADR-01, ADR-02, ADR-04 e ADR-05.

### Descrição

O sistema tem dois pacotes de nível mais alto, que correspondem aos dois artefatos do DImp-01: `trilha-web`, a SPA servida pelo Nginx, e `trilha-api`, o JAR executado no servidor de aplicação. A única dependência entre eles é a chamada à API REST (`/api/v1`) por HTTPS, feita pelo pacote `nucleo` da SPA. Assim, a interface web não acessa dados por outro caminho, como exige o item 2 do RNF-028, e o futuro aplicativo móvel poderá usar a mesma API (RNF-035).

No back-end, cada módulo de negócio do DPac-02 é dividido nas camadas do ADR-01, que ficam como subpacotes do módulo (por exemplo, `trilha.feedback.api`, `trilha.feedback.aplicacao`). A camada "aplicação e domínio" do ADR-01 aparece em dois pacotes, `aplicacao` e `dominio`. A separação deixa explícito onde ficam as entidades persistentes, que formam a parte do esquema conceitual de cada módulo. A camada de infraestrutura citada na issue corresponde a `persistencia`, dentro de cada módulo, e a `trilha.compartilhado`, que reúne o que é comum a todos os módulos. O pacote `db.migration`, com estereótipo «schema», contém os scripts do Flyway que criam os esquemas de banco (ADR-04, ADR-05).

O diagrama mostra a estrutura de **um** módulo, que se repete nos oito. As dependências entre os módulos estão no DPac-02, e as áreas do front-end, no DPac-03.

### Elementos

**Tabela 1 – Pacotes do DPac-01.** Liga cada pacote à responsabilidade e à decisão que o justifica.

| Pacote | Tipo | Responsabilidade | Referências |
|---|---|---|---|
| `trilha-web` | Pacote do front-end (artefato "SPA React + TypeScript" do DImp-01) | Interface do sistema; usa os dados só pela API | ADR-02, RNF-028 |
| `areas` | Pacote | Telas de cada área de negócio, detalhadas no DPac-03 | ADR-02 |
| `nucleo` | Pacote | Cliente da API, estado da sessão em memória, roteamento e guarda de rotas por perfil, leiaute com menu por perfil | ADR-02, ADR-08 |
| `componentes` | Pacote | Componentes visuais reutilizáveis, os mesmos da página Componentes do Figma | ADR-02 |
| `trilha-api` | Pacote do back-end (artefato "API REST e rotinas, JAR Spring Boot 3" do DImp-01) | API REST, regras de negócio e rotinas agendadas | ADR-01, ADR-04 |
| `trilha.<modulo>` | Pacote | Um dos oito módulos de negócio do DPac-02, com as quatro camadas abaixo | ADR-01 |
| `api` | Camada de apresentação | Controladores REST e DTOs: valida o formato, converte JSON, declara os perfis de cada endpoint e devolve erros no formato *Problem Details* | ADR-01, ADR-09 |
| `aplicacao` | Camada de aplicação | Serviços do módulo, que são a sua interface pública; autorização por escopo do registro, transações e gravação na trilha de auditoria | ADR-01, ADR-09, ADR-12 |
| `dominio` | Camada de domínio | Entidades persistentes e regras de negócio; contém a parte do esquema conceitual que cabe ao módulo | ADR-01, ADR-05 |
| `persistencia` | Camada de persistência | Repositórios de acesso ao banco | ADR-01, ADR-04 |
| `trilha.compartilhado` | Pacote transversal | Configuração de segurança, sessão e CSRF; tratamento de erros; criptografia de campos com `K_dados`; agendador com trava no banco; interfaces `Auditoria`, `Notificador`, `DadosDoTitular` e `ConsultaCiclo` (ver [Regras de dependência](#regras-de-dependência)) | ADR-04, ADR-06, ADR-08, ADR-11 |
| `db.migration` «schema» | Pacote de recursos do JAR | Scripts versionados do Flyway que criam os esquemas `trilha`, `auditoria` e `confidencial` e os papéis de banco; instalado no PostgreSQL do DImp-01 | ADR-04, ADR-05 |

---

## DPac-02 – Módulos de negócio do back-end

| Campo | Valor |
|---|---|
| Identificador | `DPac-02` |
| Título | Módulos de negócio do back-end e suas dependências |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar os módulos de negócio do back-end, as dependências entre eles, quais geram DCmp e ECBD e quais tratam dado confidencial ou anônimo |
| Público-alvo | Equipe de desenvolvimento; autores dos DCmp do back-end (#97), do ECBD (#99) e do EOBD (#102) |
| Autora | Isadora Yasmim da Silva |
| Revisor | Davi Augusto Ferreira de Carvalho |
| Referências | ADR-01, ADR-05, ADR-06, ADR-07, ADR-09, ADR-10, ADR-12, ADR-13; RNF-001, RNF-003, RNF-005, RNF-026; RN-004, RN-006; UC-01 a UC-31; DPac-01 |
| Fonte | [`DPac-02_Modulos_Backend.puml`](DPac-02_Modulos_Backend.puml) |
| Versão | 1.1 (08/12/2026) |

**Figura 2 – Módulos de negócio do back-end e suas dependências (DPac-02).**

![DPac-02 – Módulos de negócio do back-end e suas dependências](img/DPac-02_Modulos_Backend.png)

Fonte: elaborado pelo grupo (2026), com base no ADR-01 e no modelo de domínio e ER (#52).

### Descrição

O back-end tem **oito módulos de negócio** e um pacote transversal, `trilha.compartilhado`. Os módulos seguem as áreas do modelo ER (#52) e os grupos de casos de uso, como propõe o ADR-01, com três ajustes explicados em [Decisões e observações](#decisões-e-observações): notificações em módulo próprio, check-ins e indicadores em `desenvolvimento` e vínculo confidencial em `privacidade`.

Os módulos estão desenhados em níveis, e toda seta aponta para baixo: um módulo só depende de módulos de nível inferior, o que impede ciclos. Cada seta indica que o módulo de origem chama os serviços da camada `aplicacao` do destino. Todos os módulos de negócio usam `organizacao`, que mantém colaboradores, hierarquia e perfis, e `compartilhado`. Essas setas foram omitidas para o diagrama continuar legível, exceto as que saem de `organizacao` e de `notificacao` para `compartilhado`, para que nenhum módulo fique sem seta. A Tabela 3 lista todas as dependências.

Os três módulos em laranja tratam dado confidencial ou anônimo (ADR-10): `feedback` (feedback confidencial), `avaliacao` (respostas confidenciais e anônimas) e `privacidade` (vínculo confidencial e trilha de auditoria).

### Elementos

**Tabela 2 – Módulos do back-end, casos de uso e entidades.** Define a lista definitiva de módulos que o ADR-01 deixou para o DPac e mostra que entidade do modelo ER fica em cada um.

| Módulo | Responsabilidade | Casos de uso | Entidades do modelo ER (#52) |
|---|---|---|---|
| `organizacao` | Colaboradores, cargos, equipes, hierarquia, perfis, importação por planilha e configuração da organização; autenticação com senha e segundo fator (ADR-07) | UC-01, UC-02; login (T-01 a T-03, sem caso de uso) | `Colaborador`, `PerfilColaborador`, `Cargo`, `Equipe`, `ImportacaoCadastro`, `ConfiguracaoOrganizacao` |
| `competencias` | Competências, competências dos cargos e específicas, questionários e perguntas | UC-03, UC-04, UC-05 | `Competencia`, `CargoCompetencia`, `CompetenciaAtribuida`, `Questionario`, `Pergunta` |
| `feedback` | Fatos, feedbacks com versões e réplica, pedidos de feedback, sessões de feedback e termos ofensivos | UC-06 a UC-12 | `Fato`, `Feedback`, `VersaoFeedback`, `FeedbackFato`, `FeedbackCompetencia`, `MembroFeedbackEquipe`, `DestinatarioVisibilidade`, `DisponibilidadeAgenda`, `TermoOfensivo`, `Replica`, `SolicitacaoFeedback`, `DestinatarioSolicitacao`, `SessaoFeedback`, `ParticipanteSessao` |
| `avaliacao` | Ciclos, modalidades, convites, respostas, consolidação e moderação; rotina de abertura do ciclo na data planejada (o encerramento é feito pelo Gestor ou pelo RH no UC-15, como no DCdu e no DPN-02) | UC-13 a UC-17 | `CicloAvaliacao`, `AvaliadoCiclo`, `CicloCompetencia`, `ObjetivoCiclo`, `ModalidadeCiclo`, `ConviteAvaliacao`, `RespostaAvaliacao`, `ItemResposta`, `ResultadoConsolidado` |
| `desenvolvimento` | Metas, indicadores e medições, check-ins e planos de ação | UC-18 a UC-21 | `Meta`, `Indicador`, `MedicaoIndicador`, `ConfiguracaoCheckIn`, `CheckIn`, `CheckInMeta`, `CheckInPlano`, `PlanoAcao`, `AcaoPlano`, `PontoMonitoramento` |
| `analise` | Histórico, painéis do colaborador, da equipe e da organização e exportação do histórico; só leitura | UC-22, UC-23, UC-24 | Nenhuma: lê os dados dos outros módulos pelos serviços deles |
| `privacidade` | Inventário de dados e retenção, consentimentos, direitos do titular, incidentes, trilha de auditoria e vínculo confidencial | UC-25 a UC-30 | `CategoriaDado`, `CompartilhamentoDados`, `BloqueioLegal`, `TermoConsentimento`, `Consentimento`, `SolicitacaoTitular`, `IncidenteSeguranca`, `TitularAfetado`, `RegistroAuditoria` (esquema `auditoria`), `VinculoConfidencial` (esquema `confidencial`) |
| `notificacao` | Notificações internas, preferências de lembrete, caixa de saída e envio de e-mail por SMTP | UC-31 | `Notificacao`, `PreferenciaNotificacao` e a tabela de saída de e-mails do ADR-06, que ainda não está no modelo ER |
| `compartilhado` | Transversal (Tabela 1) | — | Nenhuma entidade do domínio |

Com essa divisão, cada uma das 56 entidades do modelo ER fica em exatamente um módulo.

**Tabela 3 – Dependências entre os módulos do back-end.** Lista todas as dependências «use», inclusive as omitidas na Figura 2, e o motivo de cada uma.

| De | Para | Motivo |
|---|---|---|
| `analise` | `avaliacao` | Ler o `ResultadoConsolidado` de cada ciclo para o painel e o histórico (RF-048 a RF-050, M-08) |
| `analise` | `desenvolvimento` | Metas, indicadores e medições, planos e seus resultados (RF-044, RF-045, RF-049) |
| `analise` | `feedback` | Feedbacks recebidos e enviados no histórico e na exportação (RF-048, RF-051) |
| `analise` | `competencias` | Nomes das competências nos gráficos de evolução (RF-049) |
| `avaliacao` | `desenvolvimento` | Criar os indicadores dos objetivos do ciclo e agendar os check-ins do ciclo (RF-023, UC-13) |
| `avaliacao` | `feedback` | Mostrar os fatos e feedbacks do período a quem responde a avaliação (UC-14) |
| `avaliacao` | `competencias` | Questionário e competências do ciclo (UC-13) |
| `avaliacao` | `privacidade` | Gravar e consultar o vínculo confidencial das respostas (ADR-10) |
| `desenvolvimento` | `feedback` | O plano de ação nasce de um feedback construtivo, e o modo de identificação do feedback decide se o plano é definido com o emissor ou com o gestor (RF-042, RN-004, RN-006) |
| `desenvolvimento` | `competencias` | Competência opcional da meta (RF-046) |
| `feedback` | `competencias` | Competências tratadas no feedback (RF-013, RF-014) |
| `feedback` | `privacidade` | Gravar o vínculo do feedback confidencial (RN-004, RNF-003) |
| Os outros sete módulos de negócio | `organizacao` | Colaborador, hierarquia (escopo do ADR-09) e perfis |
| Os oito módulos de negócio | `compartilhado` | Segurança, erros, criptografia, agendador e interfaces comuns |
| `privacidade` | `compartilhado` | Implementa as interfaces `Auditoria` e `DadosDoTitular` |
| `notificacao` | `compartilhado` | Implementa a interface `Notificador` |
| `avaliacao` | `compartilhado` | Implementa a interface `ConsultaCiclo`, que `feedback` usa no feedback formal (D-07) |

---

## DPac-03 – Pacotes do front-end

| Campo | Valor |
|---|---|
| Identificador | `DPac-03` |
| Título | Pacotes do front-end (SPA) |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar os pacotes da SPA, as dependências entre eles e o único ponto de ligação com a API |
| Público-alvo | Equipe de desenvolvimento; autora do DCmp do front-end (#98) e do PIhc (#96) |
| Autora | Isadora Yasmim da Silva |
| Revisor | Davi Augusto Ferreira de Carvalho |
| Referências | ADR-01, ADR-02, ADR-08, ADR-09; RNF-012, RNF-027, RNF-028; T-01 a T-54; DPac-01 |
| Fonte | [`DPac-03_Pacotes_Frontend.puml`](DPac-03_Pacotes_Frontend.puml) |
| Versão | 1.1 (08/12/2026) |

**Figura 3 – Pacotes do front-end (DPac-03).**

![DPac-03 – Pacotes do front-end](img/DPac-03_Pacotes_Frontend.png)

Fonte: elaborado pelo grupo (2026), com base no ADR-02 e no protótipo (#50).

### Descrição

A SPA tem sete pacotes de área, agrupados em `areas`, e dois pacotes de apoio: `nucleo` e `componentes`. As áreas seguem os grupos de telas do protótipo e usam os nomes dos módulos do back-end sempre que a correspondência é direta. As exceções são `acesso`, que usa o módulo `organizacao` para o login, `administracao`, que reúne `organizacao` e `competencias`, e `paineis`, que usa o módulo `analise`.

Só o `nucleo` chama a API. As áreas usam o cliente da API que o `nucleo` oferece e não usam umas às outras: a navegação de uma área para outra passa pelo roteador. Nenhum pacote do front-end guarda dado persistente. O estado fica em memória, o rascunho é enviado à API a cada campo alterado (RNF-012), e o conteúdo de feedback não vai para o armazenamento do navegador (ADR-02, ADR-08). O menu e as rotas escondidos por perfil servem só à usabilidade, e o controle de acesso continua na API (ADR-09).

### Elementos

**Tabela 4 – Pacotes do front-end, telas e casos de uso.** Liga cada pacote às telas do protótipo, que o PIhc (#96) e o DCmp do front-end (#98) usam.

| Pacote | Responsabilidade | Telas | Casos de uso | Módulos da API usados |
|---|---|---|---|---|
| `nucleo` | Cliente da API com tipos gerados do OpenAPI, cabeçalho CSRF e redirecionamento ao login quando recebe `401`; estado da sessão em memória; roteamento e guarda de rotas por perfil; leiaute com menu por perfil; central de notificações | T-47 | UC-31 (leitura das notificações) | Todos (é o único pacote que chama a API) |
| `componentes` | Componentes visuais reutilizáveis da página Componentes do Figma: campos, cartões, status e gráficos com tabela equivalente (RNF-020) | — | — | Nenhum |
| `acesso` | Login, verificação em duas etapas, erro de login e declaração de acessibilidade | T-01, T-02, T-03, T-45 | Nenhum | `organizacao` |
| `administracao` | Usuários e estrutura, importação de planilha, competências e questionários | T-37, T-44, T-52, T-53 | UC-01 a UC-05 | `organizacao`, `competencias` |
| `feedback` | Registrar fato, dar feedback (inclusive no celular), pedir feedback, ver feedbacks, réplica e sessões | T-08 a T-13, T-25, T-26, T-42, T-43, T-46, T-50, T-51 | UC-06 a UC-12; UC-22 (T-25 e T-26) | `feedback`; `analise` (histórico de feedbacks do UC-22, em T-25 e T-26) |
| `avaliacao` | Planejar, acompanhar e encerrar ciclos, responder avaliação, moderar e ver o resultado do ciclo | T-14 a T-19, T-28 a T-36, T-38 | UC-13 a UC-17 | `avaliacao` |
| `desenvolvimento` | Planos de ação, metas e check-ins | T-20 a T-24 | UC-18 a UC-21 | `desenvolvimento` |
| `paineis` | Painel do colaborador (inclusive no celular), painéis da equipe e da organização e histórico na visão do RH | T-05, T-06, T-07, T-27, T-39, T-40, T-48, T-49 | UC-22, UC-23, UC-24 | `analise` |
| `privacidade` | Aviso no primeiro acesso, meus dados, consentimentos, retenção e finalidades | T-04, T-41, T-54 | UC-25, UC-26, UC-28 | `privacidade` |

As 54 telas do protótipo ficam, cada uma, em um único pacote. UC-18, UC-27 e UC-29 não têm tela no protótipo da 1ª etapa; quando o PIhc (#96) as criar, elas entram em `desenvolvimento` (UC-18) e `privacidade` (UC-27, UC-29). UC-30 e UC-31 são rotinas disparadas pelo Relógio do sistema e não têm tela própria, exceto a lista de notificações (T-47). Na T-09 (feedback formal), o ciclo, sua situação e o objetivo relacionado vêm da própria API de `feedback`, que os obtém de `avaliacao` pela interface `ConsultaCiclo` (regra 4 e D-07).

---

## Regras de dependência

Valem para todo o código e são a base para o revisor conferir os DCmp e os DCla.

1. **Camadas de um módulo (DPac-01).** `api` usa `aplicacao`; `aplicacao` usa `dominio` e `persistencia`; `persistencia` usa `dominio`. A `api` não usa as entidades de `dominio`: recebe e devolve DTOs. Assim, um campo interno como `emissor_id` ou um dado do vínculo confidencial não chega à resposta HTTP por descuido (ADR-10, LGPD art. 46).
2. **Entre módulos (DPac-02).** Um módulo só usa os serviços da camada `aplicacao` de outro, nunca os repositórios nem as tabelas dele (ADR-01).
3. **Referência entre entidades de módulos diferentes.** É feita pelo identificador (`uuid`), sem associação de objeto. A chave estrangeira continua existindo no banco (EOBD), mas não cria dependência entre os pacotes.
4. **Sem ciclos.** As dependências seguem os níveis do DPac-02. Quando um módulo precisa acionar outro de nível superior, ele usa uma interface declarada em `compartilhado`, implementada pelo outro módulo (inversão de dependência):
   - `Auditoria`: todos os módulos gravam na trilha por ela; `privacidade` a implementa (ADR-12);
   - `Notificador`: os módulos que têm prazos (sessões em `feedback`, convites em `avaliacao`, check-ins e planos em `desenvolvimento`) pedem o envio por ela; `notificacao` a implementa, aplica as preferências do colaborador (RF-040) e grava a mensagem na caixa de saída (ADR-06);
   - `DadosDoTitular`: cada módulo com dados pessoais a implementa para exportar, anonimizar ou eliminar os dados de um titular; `privacidade` chama todas as implementações para atender os direitos do titular e a política de retenção (UC-25, UC-30);
   - `ConsultaCiclo`: `feedback` a usa para listar os ciclos abertos em que o receptor é avaliado, com os objetivos do ciclo, e validar o ciclo de um feedback formal (`Feedback.ciclo_id`); `avaliacao` a implementa (D-07).
5. **`compartilhado` não depende de nenhum módulo de negócio.**
6. **Vínculo confidencial.** Só o componente de vínculo confidencial, em `privacidade`, usa o papel de banco `app_confidencial` e recebe a chave `K_vinculo` (ADR-05, ADR-10, ADR-11). A consulta do RH à identidade do emissor entra pelo módulo que conhece o avaliado (`avaliacao` ou `feedback`), que passa o avaliado ao serviço de `privacidade`. Esse serviço recusa a consulta se o RH for o próprio avaliado (RN-004) e grava `CONSULTA_IDENTIDADE` na auditoria antes de devolver o dado (RNF-003).
7. **Front-end (DPac-03).** As áreas usam `nucleo` e `componentes`; `nucleo` usa `componentes`; uma área não usa outra; só o `nucleo` chama a API.

---

## Pacotes que geram DCmp e ECBD

**Tabela 5 – Pacotes, DCmp e ECBD.** Fixa o número de cada pacote. Os DCmp (#97, #98), os ECBD (#99) e os EOBD (#102) usam esses números, e o número de cada módulo na seção 2 do [guia de padrões](../../Padroes.md) foi atualizado com eles.

| `mm` | Pacote | Tem componentes (DCmp) | Tem dados persistentes (ECBD: DCD e DDC) | EOBD |
|---|---|---|---|---|
| 01 | `trilha.organizacao` | DCmp-01 | DCD-01, DDC-01 | EOBD-01 |
| 02 | `trilha.competencias` | DCmp-02 | DCD-02, DDC-02 | EOBD-02 |
| 03 | `trilha.feedback` | DCmp-03 | DCD-03, DDC-03 | EOBD-03 |
| 04 | `trilha.avaliacao` | DCmp-04 | DCD-04, DDC-04 | EOBD-04 |
| 05 | `trilha.desenvolvimento` | DCmp-05 | DCD-05, DDC-05 | EOBD-05 |
| 06 | `trilha.analise` | DCmp-06 | Não: só lê os outros módulos | — |
| 07 | `trilha.privacidade` | DCmp-07 | DCD-07, DDC-07 | EOBD-07 |
| 08 | `trilha.notificacao` | DCmp-08 | DCD-08, DDC-08 | EOBD-08 |
| 09 | `trilha.compartilhado` | DCmp-09 | Não: só tabelas técnicas (sessões HTTP do ADR-08 e trava do agendador do ADR-06), sem conceito do domínio | EOBD-09 |
| 11 | `nucleo` (front-end) | DCmp-11 | Não (ADR-02, ADR-08) | — |
| 12 | `componentes` (front-end) | DCmp-12 | Não | — |
| 13 a 19 | `acesso`, `administracao`, `feedback`, `avaliacao`, `desenvolvimento`, `paineis`, `privacidade` (front-end) | DCmp-13 a DCmp-19, na ordem | Não | — |

Todos os pacotes têm componentes. `db.migration` não entra na tabela porque contém scripts, não componentes, e é o próprio esquema de banco de dados.

---

## Onde fica o esquema de banco de dados

O esquema de banco de dados fica em dois lugares, um para cada visão:

- **Esquema conceitual (ECBD):** dividido por módulo, no pacote `dominio` de cada módulo com dados persistentes (Tabela 5). Cada parte é descrita pelo DCD-mm e pelo DDC-mm do módulo (#99).
- **Esquema físico (EOBD):** no pacote `db.migration` «schema» do `trilha-api` (DPac-01). Os scripts do Flyway criam os esquemas `trilha`, `auditoria` e `confidencial` (ADR-05). O DImp-01 mostra esse esquema instalado no PostgreSQL 17 do servidor de banco, e os DCmp devem mostrar quais componentes dependem dele (item d do checklist).

**Tabela 6 – Esquema de banco de cada módulo com dados persistentes.** Indica em qual esquema do PostgreSQL ficam as tabelas de cada módulo.

| Esquema (ADR-05) | Módulos | Observação |
|---|---|---|
| `trilha` | `organizacao`, `competencias`, `feedback`, `avaliacao`, `desenvolvimento`, `privacidade` (exceto as duas entidades abaixo), `notificacao`, `compartilhado` | Papel `app` |
| `auditoria` | `privacidade` (`RegistroAuditoria`) | Papel `app`, só `INSERT` e `SELECT` (ADR-05, ADR-12) |
| `confidencial` | `privacidade` (`VinculoConfidencial`) | Papel `app_confidencial`, usado só pelo componente de vínculo confidencial (ADR-10) |

---

## Decisões e observações

- **D-01 – Notificações em módulo próprio (`notificacao`).** O ADR-01 deixava notificações em `privacidade`, junto com LGPD e auditoria. Lembretes e envio de e-mail são usados por quase todos os módulos e não têm relação com proteção de dados. Com módulo próprio, `privacidade` fica coesa, e a issue #90 já citava "notificações" como área de negócio. O módulo ganhou o número 08 na seção 2 do guia de padrões.
- **D-02 – Check-ins e indicadores em `desenvolvimento`.** O ADR-01 deixava o check-in (seção 8 do ER) em `avaliacao`. Mas o `CheckIn` se liga a `Meta` e `PlanoAcao` (`CheckInMeta`, `CheckInPlano`), e o `Indicador` pertence a um objetivo de ciclo ou a uma meta (M-05). Separar essas entidades criaria dependência nos dois sentidos entre `avaliacao` e `desenvolvimento`. Com toda a seção 8 do ER em `desenvolvimento`, só `avaliacao` usa `desenvolvimento`: ao planejar o ciclo (UC-13), pede a criação dos indicadores dos objetivos e o agendamento dos check-ins. UC-18 (registrar check-in) passa para `desenvolvimento`.
- **D-03 – Vínculo confidencial em `privacidade`.** No modelo ER, `VinculoConfidencial` está na seção 7 (ciclos), mas guarda o emissor tanto de respostas de avaliação quanto de feedbacks confidenciais (`origem` = `RESPOSTA` ou `FEEDBACK`). Em `avaliacao`, ele obrigaria `feedback` a usar `avaliacao`, que já usa `feedback` (UC-14), e isso criaria um ciclo. Em `privacidade`, os dois módulos o usam sem ciclo, e ele fica junto da trilha de auditoria, onde toda consulta é registrada (RNF-003). O ECBD (#99) deve colocá-lo no DCD-07, sem mudar o tratamento do anonimato da seção 10 do ER.
- **D-04 – Camada "aplicação e domínio" em dois pacotes.** O ADR-01 define três camadas. O DPac-01 divide a do meio em `aplicacao` e `dominio` sem mudar a responsabilidade dela, para mostrar em que pacote ficam as entidades persistentes (esquema conceitual).
- **D-05 – Tabelas técnicas fora do ECBD.** A seção 5 do documento de decisões arquiteturais pedia a tabela de sessões no ECBD e no EOBD. As tabelas de sessão (Spring Session JDBC) e de trava do agendador são definidas pelas bibliotecas e não representam conceitos do domínio. Por isso ficam só no EOBD-09, de `compartilhado`. A tabela de saída de e-mails, que é do domínio das notificações, entra no DCD-08 e no DDC-08.
- **D-06 – Lembretes disparados pelo módulo dono do prazo.** O UC-31 fica em `notificacao`, que aplica as preferências (RF-040) e envia. A rotina que descobre o prazo vencendo fica no módulo que o conhece, que pede o envio pela interface `Notificador`. Assim, `notificacao` não depende dos módulos que o usam.
- **D-07 – Ciclo do feedback formal por interface (`ConsultaCiclo`).** No modelo ER, o feedback formal guarda o ciclo a que pertence (`Feedback.ciclo_id`), e a T-09 mostra o ciclo, sua situação e o objetivo relacionado. A chave estrangeira não cria dependência entre os pacotes (regra 3), mas `feedback` precisa listar os ciclos abertos em que o receptor é avaliado e validar o ciclo informado. Se usasse o serviço de `avaliacao`, criaria um ciclo, porque `avaliacao` já usa `feedback` (UC-14). Por isso, `compartilhado` declara a interface `ConsultaCiclo`, que `avaliacao` implementa e `feedback` usa, como já acontece com `Auditoria`, `Notificador` e `DadosDoTitular`.
- **Quantidade de elementos (7 ± 2).** DPac-01: 9 pacotes internos (3 do front-end, 4 camadas, `compartilhado` e `db.migration`). DPac-02: 9 pacotes (8 módulos e `compartilhado`). DPac-03: 9 pacotes (7 áreas, `nucleo` e `componentes`), mais o `trilha-api` como contexto.
- **Coerência com o DImp-01.** `trilha-web` e `trilha-api` são os artefatos "SPA React + TypeScript" e "API REST e rotinas (JAR Spring Boot 3)" do DImp-01. O pacote `db.migration` corresponde aos esquemas `trilha`, `auditoria` e `confidencial` instalados no servidor de banco.
- **Impacto em outros artefatos.**
  - A tabela de módulos do ADR-01, que era proposta, passa a ser a Tabela 2 deste documento, como o próprio ADR-01 prevê. O [ADR-01](../../Decisoes_Arquiteturais.md) ganhou uma nota que aponta para o DPac-02 e para as decisões D-01 a D-03, e o número de cada módulo na seção 2 do [guia de padrões](../../Padroes.md) foi atualizado neste PR.
  - A [seção 3](../../3-rnf-mecanismos/README.md) (#83) e a seção 4 ([browser, servidor e HTTP](../../4-ambiente-web/Browser_Servidor_HTTP.md) e [sessão e estado](../../4-ambiente-web/Sessao_Estado.md)) citavam números de DCmp escritos antes desta numeração (por exemplo, "DCmp-01/05" para a consolidação, que fica em `avaliacao`, DCmp-04). As citações foram alinhadas à Tabela 5 neste PR.
  - A issue do DCmp do back-end (#97) citava "calendário" entre os sistemas externos, mas o ADR-13 deixa a agenda corporativa fora desta versão. A issue foi corrigida para citar o serviço de e-mail e o canal de denúncias.

---

## Rastreabilidade

**Tabela 7 – Requisitos e decisões atendidos pelos DPac.**

| Requisito ou decisão | Onde aparece |
|---|---|
| ADR-01, RNF-026 (monólito modular em camadas, modificabilidade) | DPac-01 (camadas) e DPac-02 (módulos sem ciclos) |
| RNF-028, RNF-035 (API independente da interface) | DPac-01 e DPac-03: só o `nucleo` chama a API, por HTTPS |
| ADR-05, ADR-10, RNF-003, RN-004 (vínculo confidencial isolado) | DPac-02: `privacidade` em destaque; regra de dependência 6; Tabela 6 |
| ADR-12, RNF-005 (trilha de auditoria) | Interface `Auditoria` em `compartilhado`, implementada por `privacidade` |
| ADR-06, RF-026, RF-037, RF-040 (notificações e caixa de saída) | Módulo `notificacao` e interface `Notificador` |
| ADR-07, ADR-13 (autenticação substituível por SSO) | Autenticação em `organizacao` (Tabela 2) |
| ADR-08, ADR-02, RNF-012 (sessão no servidor, nenhum dado de feedback no navegador) | DPac-03: nota e Tabela 5 (front-end sem dados persistentes) |
| ADR-09, RNF-001 (autorização por perfil e por escopo) | Camadas `api` (perfil) e `aplicacao` (escopo), Tabela 1 |
| LGPD, arts. 18 e 46; UC-25, UC-30 (direitos do titular, retenção e segurança) | Interface `DadosDoTitular`; regra de dependência 1 (DTOs) |

**Tabela 8 – Itens do checklist de consistência (Apêndice 2 do enunciado) tratados aqui.**

| Item | Situação |
|---|---|
| c) Em que pacote fica o esquema de banco de dados | Atendido: `dominio` de cada módulo (conceitual) e `db.migration` «schema» (físico); seção [Onde fica o esquema de banco de dados](#onde-fica-o-esquema-de-banco-de-dados) |
| j) Componentes coerentes entre DImp, DPac, DCmp e DCla | Parcial: DImp-01 ↔ DPac conferido (artefatos SPA e JAR, esquemas de banco). Os DCmp (#97, #98) devem ter um diagrama por pacote da Tabela 5, com o mesmo número |

---

## Referências

- LARMAN, C. *Utilizando UML e Padrões: uma introdução à análise e ao projeto orientados a objetos e ao desenvolvimento iterativo*. 3. ed. Porto Alegre: Bookman, 2007. Cap. 13 (arquitetura lógica em camadas).
- OMG. [Unified Modeling Language (UML), versão 2.5.1](https://www.omg.org/spec/UML/2.5.1). 2017. Notação dos diagramas de pacotes e da dependência «use».
- BRASIL. [Lei nº 13.709, de 14 de agosto de 2018](https://www.planalto.gov.br/ccivil_03/_ato2015-2018/2018/lei/l13709.htm) – Lei Geral de Proteção de Dados Pessoais (LGPD). Arts. 18 (direitos do titular) e 46 (segurança dos dados).

**Fontes internas do projeto**

- [Decisões arquiteturais e stack](../../Decisoes_Arquiteturais.md) (#80): ADR-01 (módulos e camadas), ADR-02, ADR-04 a ADR-13.
- [Guia de padrões da arquitetura](../../Padroes.md) (#79): identificadores e número de cada módulo (seção 2) e estilo dos diagramas.
- [DImp-01](../n1-contexto/DImp-01_Implantacao.md) (#87): artefatos e esquemas de banco.
- [Modelo de domínio e ER](../../../modelagem/modelo-dados/Modelo_Dominio_ER.md) (#52): seções 4 a 10 e decisão M-05.
- [Diagrama de casos de uso](../../../modelagem/casos-de-uso/Diagrama_Casos_de_Uso.md): UC-01 a UC-31.
- [Protótipo](../../../prototipacao/Prototipo.md) (#50): telas T-01 a T-54.

**Uso de inteligência artificial**

- ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para redigir a primeira versão dos DPac-01 a DPac-03 e desta descrição a partir da issue #90, das decisões arquiteturais (#80), do modelo ER (#52) e do protótipo (#50). Questão: Apêndice II, Seção II.10 ([Apêndice II](../../../entrega/apendices/Apendice_II_Prompts_IA.md)).
- ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para revisar o PR #130 e aplicar as correções da revisão: interface `ConsultaCiclo` (D-07), módulos da API na Tabela 4, citações entre arquivos pelo identificador e ajustes de leiaute dos diagramas. Questão: Apêndice II, Seção II.11 ([Apêndice II](../../../entrega/apendices/Apendice_II_Prompts_IA.md)).

A lista consolidada do projeto está em [Referências](../../../entrega/Referencias.md).

---

## Histórico de revisões

| Versão | Data | Autor(a) | Alteração |
|---|---|---|---|
| 1.0 | 08/12/2026 | Isadora Yasmim da Silva | Versão inicial: DPac-01 a DPac-03, regras de dependência, numeração dos pacotes e local do esquema de banco (issue #90) |
| 1.1 | 08/12/2026 | Isadora Yasmim da Silva | Correções da revisão do PR #130: interface `ConsultaCiclo` para o feedback formal (D-07, regra 4, Tabela 3); `analise` entre os módulos usados pela área `feedback` (Tabela 4); citações ao guia de padrões pela seção; DCD-08 e DDC-08 na D-05; seta `notificacao → compartilhado` e legenda no DPac-02; seta da API sem cruzar títulos no DPac-01 e no DPac-03 |
