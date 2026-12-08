# DDC – Dicionários de classes de dados por módulo

**Projeto:** Sistema Web de Feedback e Gestão de Competências (Trilha) · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Versão:** 1.0 · **Data:** 08/12/2026 · **Issue:** #99 · **Autor(a):** Ana Luísa Pereira dos Santos · **Revisor(a):** Isadora Yasmim da Silva

| Item | Descrição |
|---|---|
| Tipo e natureza | Dicionários de dados das classes do esquema conceitual, em tabelas, um por módulo com dados persistentes |
| Propósito | Descrever cada classe de dados e cada atributo dos DCD, com tipo, tamanho ou domínio, obrigatoriedade, chave, relacionamento e regra de validação, e provar que toda classe do DCD está no DDC e vice-versa |
| Público-alvo | Equipe de desenvolvimento, autores do EOBD (#102) e dos DCla (#103), e Docente/PO |
| Uso no documento final | Seção 5 – N3 (Componentes) |
| Identificadores | `DDC-01`, `DDC-02`, `DDC-03`, `DDC-04`, `DDC-05`, `DDC-07` e `DDC-08` (o número é o do módulo, o mesmo dos DCD) |

---

## Sumário

1. [Como ler](#como-ler)
2. [DDC-01 – Organização, usuários e acesso](#ddc-01--organização-usuários-e-acesso)
3. [DDC-02 – Competências e questionários](#ddc-02--competências-e-questionários)
4. [DDC-03 – Fatos, feedbacks e sessões](#ddc-03--fatos-feedbacks-e-sessões)
5. [DDC-04 – Ciclos de avaliação, respostas e anonimato](#ddc-04--ciclos-de-avaliação-respostas-e-anonimato)
6. [DDC-05 – Metas, indicadores, check-ins e planos de ação](#ddc-05--metas-indicadores-check-ins-e-planos-de-ação)
7. [DDC-07 – LGPD, auditoria e vínculo confidencial](#ddc-07--lgpd-auditoria-e-vínculo-confidencial)
8. [DDC-08 – Notificações e lembretes](#ddc-08--notificações-e-lembretes)
9. [Consistência entre o DCD e o DDC](#consistência-entre-o-dcd-e-o-ddc)
10. [Decisões e observações](#decisões-e-observações)
11. [Referências](#referências)
12. [Histórico de revisões](#histórico-de-revisões)

---

## Como ler

O DDC-mm descreve as classes do [DCD-mm](DCD_Diagramas_Conceituais.md), com o mesmo número de módulo. O conteúdo das tabelas é o da seção 3 do [dicionário de dados](../../../especificacao/Dicionario_de_Dados.md) (#53, versão 1.2), reorganizado por módulo do [DPac](../n2-containers/DPac_Pacotes.md) e sem alteração de valores. As definições de termos de negócio e a classificação dos dados pessoais (LGPD) continuam no dicionário, seções 2 e 4.

**Tabela 1 – Colunas das tabelas de atributos.** Mostra o que cada coluna traz.

| Coluna | Conteúdo |
|---|---|
| **Atributo** | Nome no modelo ER |
| **Definição** | O que o dado representa |
| **Tipo** | Tipo do ER: `uuid`, `string`, `text`, `int`, `decimal`, `bool`, `date`, `datetime` ou `enum` |
| **Tamanho ou domínio** | Tamanho máximo, faixa de valores ou enumeração |
| **Unid.** | Unidade de medida, quando houver |
| **Obr.** | Obrigatório: `sim` ou `não` |
| **Chave** | `PK` chave primária, `FK` chave estrangeira, `UK` valor único |
| **Relacionamento** | Classe referenciada ou ligação relevante |
| **Regra de validação** | Restrição que o valor precisa cumprir, com o requisito de origem |
| **Dado pessoal** | Classificação do dicionário, seção 4.1: `Não`, `Pessoal`, `Pessoal (R)` ou `Pessoal (C)` |

**Legenda.** `*` = valor **proposto**: o ER não o define, e ele é uma sugestão do dicionário de dados. Valores sem `*` vêm do ER ou de um requisito citado na regra.

---

## DDC-01 – Organização, usuários e acesso

| Campo | Valor |
|---|---|
| Identificador | `DDC-01` |
| Título | Dicionário de classes – Organização, usuários e acesso |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Descrever as 6 classes e os 43 atributos do módulo `organizacao` |
| Público-alvo | Equipe de desenvolvimento e autores do EOBD-01 e dos DCla |
| Autor(a) | Ana Luísa Pereira dos Santos |
| Revisor(a) | Isadora Yasmim da Silva |
| Referências | DCD-01; UC-01, UC-02; ADR-01, ADR-05; DPac-02; RF-001, RF-002, RF-003, RF-048, RF-053, RF-064, RF-065, RNF-001, RNF-006, RN-005, RN-010, RN-011, RN-013, RN-016 |
| Fonte | [Dicionário de dados](../../../especificacao/Dicionario_de_Dados.md), seção 3, e [modelo ER](../../../modelagem/modelo-dados/Modelo_Dominio_ER.md), seção 4 |
| Versão | 1.0 (08/12/2026) |

**Tabela 2 – Classes do DDC-01.** Lista as classes do módulo, os requisitos de origem e o número de atributos.

| Classe | Descrição | Requisitos de origem | Atributos |
|---|---|---|---|
| [`Colaborador`](#ddc-01-colaborador) | Pessoa da organização cadastrada no sistema (RF-001). Guarda a hierarquia pelo autorrelacionamento `gestor_id`. | RF-001, RF-048, RNF-001, RNF-006, RN-013, RN-016 | 15 |
| [`PerfilColaborador`](#ddc-01-perfilcolaborador) | Perfis de acesso de cada colaborador. Um colaborador pode acumular perfis (RF-003, decisão M-01). | RF-003, RNF-001, RNF-006 | 3 |
| [`Cargo`](#ddc-01-cargo) | Função formal ocupada pelo colaborador (RF-001). | RF-001, RF-048, RNF-001 | 4 |
| [`Equipe`](#ddc-01-equipe) | Grupo de colaboradores sob um gestor. Pode estar dentro de outra equipe (RF-001). | RF-001, RF-048, RNF-001 | 5 |
| [`ImportacaoCadastro`](#ddc-01-importacaocadastro) | Registro de cada importação de cadastro por planilha (RF-002). | RF-002 | 7 |
| [`ConfiguracaoOrganizacao`](#ddc-01-configuracaoorganizacao) | Configurações gerais. Tem uma única linha, porque cada instalação atende uma organização (RN-010, decisão M-06). | RN-005, RN-010, RN-011, RF-053, RF-064, RF-065 | 9 |

<a id="ddc-01-colaborador"></a>

### `Colaborador`

Pessoa da organização cadastrada no sistema (RF-001). Guarda a hierarquia pelo autorrelacionamento `gestor_id`.

**Requisitos de origem:** RF-001, RF-048, RNF-001, RNF-006, RN-013, RN-016

**Tabela 3 – Atributos de `Colaborador`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador do colaborador | `uuid` | 36 | - | sim | PK | Referenciado pela maioria das entidades | Gerado pelo sistema | Pessoal |
| `matricula` | Matrícula na organização | `string` | 30* | - | sim* | UK | - | Única na organização | Pessoal |
| `nome` | Nome completo | `string` | 150* | - | sim* | - | - | Não pode ser vazio* | Pessoal |
| `email` | E-mail usado como login | `string` | 254* | - | sim* | UK | - | Formato de e-mail válido*. Único | Pessoal |
| `senha_hash` | Resumo criptográfico da senha | `string` | 255* | - | sim* | - | - | A senha nunca é guardada em claro. Usar algoritmo próprio para senhas, com sal* (RNF-004) | Pessoal |
| `dois_fatores_ativo` | Indica se a autenticação em dois fatores está ativa | `bool` | verdadeiro ou falso | - | sim | - | `PerfilColaborador` | Deve ser verdadeiro para quem tem perfil `RH` ou `ADMINISTRADOR` (RNF-006) | Não |
| `falhas_login_consecutivas` | Tentativas de login sem sucesso seguidas | `int` | 0 a 100 | tentativas | sim | - | - | Volta a zero no login com sucesso. Em 100 falhas seguidas, o autenticador é desativado (RNF-006, DS-06) | Não |
| `login_bloqueado_ate` | Fim da espera imposta após uma falha de login | `datetime` | data e hora | - | não | - | - | Espera crescente de 30 s até 1 h a cada falha (RNF-006, DS-06) | Não |
| `data_nascimento` | Data de nascimento | `date` | data passada | - | sim* | - | - | Usada só para calcular se o colaborador é menor de 18 anos, sem atributo próprio (RN-016, decisão M-07) | Pessoal |
| `data_admissao` | Data de entrada na organização | `date` | data | - | sim* | - | - | Menor ou igual a `data_desligamento`, quando houver* | Pessoal |
| `data_desligamento` | Data de saída da organização | `date` | data | - | não | - | `CategoriaDado` | Maior ou igual a `data_admissao`*. Preenchida quando `situacao = DESLIGADO`*. Inicia a contagem do prazo de retenção (RN-011) | Pessoal |
| `situacao` | Situação do vínculo | `enum` | `SituacaoColaborador`: `ATIVO`, `AFASTADO`, `DESLIGADO`, `ANONIMIZADO` | - | sim | - | - | `ANONIMIZADO` só pela política de retenção ou por pedido do titular* (RF-059, RF-062) | Pessoal |
| `cargo_id` | Cargo ocupado | `uuid` | 36 | - | sim | FK | `Cargo` | Cargo ativo* | Pessoal |
| `equipe_id` | Equipe que o colaborador integra | `uuid` | 36 | - | sim | FK | `Equipe` | Equipe ativa* | Pessoal |
| `gestor_id` | Gestor direto | `uuid` | 36 | - | não | FK | `Colaborador` (autorrelacionamento) | Nulo indica o topo da hierarquia. Não pode ser o próprio colaborador nem formar ciclo na hierarquia* (RF-001, RNF-001) | Pessoal |

<a id="ddc-01-perfilcolaborador"></a>

### `PerfilColaborador`

Perfis de acesso de cada colaborador. Um colaborador pode acumular perfis (RF-003, decisão M-01).

**Requisitos de origem:** RF-003, RNF-001, RNF-006

**Tabela 4 – Atributos de `PerfilColaborador`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `colaborador_id` | Colaborador que tem o perfil | `uuid` | 36 | - | sim | PK, FK | `Colaborador` | Todo colaborador tem ao menos o perfil `COLABORADOR` (ER, seção 4) | Pessoal |
| `perfil` | Perfil concedido | `enum` | `Perfil`: `COLABORADOR`, `GESTOR`, `RH`, `ADMINISTRADOR`, `DIRETORIA`, `ENCARREGADO` | - | sim | PK | - | Perfis `RH` e `ADMINISTRADOR` exigem dois fatores (RNF-006). `DIRETORIA` vê só resultados agregados (RNF-001, RN-005). `ENCARREGADO` acessa as solicitações de titulares e os incidentes (RF-061, RF-063) | Pessoal |
| `concedido_em` | Data da concessão | `date` | data | - | sim* | - | - | Não futura* | Pessoal |

<a id="ddc-01-cargo"></a>

### `Cargo`

Função formal ocupada pelo colaborador (RF-001).

**Requisitos de origem:** RF-001, RF-048, RNF-001

**Tabela 5 – Atributos de `Cargo`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador do cargo | `uuid` | 36 | - | sim | PK | `Colaborador`, `CargoCompetencia`, `Pergunta` | Gerado pelo sistema | Não |
| `nome` | Nome do cargo | `string` | 100* | - | sim | UK | - | Único | Não |
| `descricao` | Descrição das atribuições | `text` | 2.000* caracteres | - | não* | - | - | - | Não |
| `ativo` | Indica se o cargo pode receber colaboradores | `bool` | verdadeiro ou falso | - | sim | - | - | Cargo inativo não recebe novos colaboradores* | Não |

<a id="ddc-01-equipe"></a>

### `Equipe`

Grupo de colaboradores sob um gestor. Pode estar dentro de outra equipe (RF-001).

**Requisitos de origem:** RF-001, RF-048, RNF-001

**Tabela 6 – Atributos de `Equipe`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador da equipe | `uuid` | 36 | - | sim | PK | `Colaborador`, `Feedback`, `Meta`, `AvaliadoCiclo` | Gerado pelo sistema | Não |
| `nome` | Nome da equipe | `string` | 100* | - | sim | - | - | Único dentro da mesma equipe superior* | Não |
| `gestor_id` | Gestor responsável pela equipe | `uuid` | 36 | - | sim | FK | `Colaborador` | Colaborador com perfil `GESTOR`* | Pessoal |
| `equipe_superior_id` | Equipe que agrupa esta | `uuid` | 36 | - | não | FK | `Equipe` (autorrelacionamento) | Não pode formar ciclo* | Não |
| `ativa` | Indica se a equipe está em uso | `bool` | verdadeiro ou falso | - | sim | - | - | - | Não |

<a id="ddc-01-importacaocadastro"></a>

### `ImportacaoCadastro`

Registro de cada importação de cadastro por planilha (RF-002).

**Requisitos de origem:** RF-002

**Tabela 7 – Atributos de `ImportacaoCadastro`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador da importação | `uuid` | 36 | - | sim | PK | - | Gerado pelo sistema | Não |
| `executada_por` | Quem executou a importação | `uuid` | 36 | - | sim | FK | `Colaborador` | Colaborador com perfil `RH` ou `ADMINISTRADOR` (RF-001, RF-002) | Pessoal |
| `data_hora` | Momento da importação | `datetime` | data e hora | - | sim | - | - | Gerado pelo sistema | Não |
| `arquivo` | Nome do arquivo importado | `string` | 255* | - | sim | - | - | Arquivo CSV (RF-002) | Não |
| `linhas_importadas` | Linhas gravadas com sucesso | `int` | 0 ou mais | linhas | sim | - | - | Maior ou igual a zero | Não |
| `linhas_com_erro` | Linhas rejeitadas | `int` | 0 ou mais | linhas | sim | - | - | Maior ou igual a zero | Não |
| `log_erros` | Descrição dos erros encontrados | `text` | sem limite* (gerado pelo sistema) | - | não | - | - | Preenchido quando `linhas_com_erro` for maior que zero* | Pessoal |

<a id="ddc-01-configuracaoorganizacao"></a>

### `ConfiguracaoOrganizacao`

Configurações gerais. Tem uma única linha, porque cada instalação atende uma organização (RN-010, decisão M-06).

**Requisitos de origem:** RN-005, RN-010, RN-011, RF-053, RF-064, RF-065

**Tabela 8 – Atributos de `ConfiguracaoOrganizacao`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador da linha única | `int` | sempre 1* | - | sim | PK | - | Só existe uma linha (RN-010) | Não |
| `nome_organizacao` | Nome da organização | `string` | 150* | - | sim* | - | - | - | Não |
| `min_respondentes` | Mínimo de respondentes para exibir resultado de fonte confidencial ou anônima | `int` | inteiro maior ou igual a 3; padrão 3 | respostas | sim | - | `ModalidadeCiclo.min_respondentes` | Padrão 3, configurável, nunca menor que 3 (RN-005) | Não |
| `retencao_pos_desligamento_meses` | Prazo de guarda após o desligamento | `int` | inteiro positivo; padrão 60 | meses | sim | - | `CategoriaDado.prazo_retencao_meses` | Padrão 60 meses (5 anos), configurável (RN-011). Vale para feedbacks, avaliações e planos quando a categoria não define prazo próprio. O prazo de `CategoriaDado` prevalece (RF-062) | Não |
| `aviso_privacidade` | Texto do aviso de privacidade | `text` | 20.000* caracteres | - | sim | - | - | Deve trazer finalidades, bases legais, compartilhamentos, prazos de retenção, direitos do titular e identidade e contato do encarregado (RF-053) | Não |
| `encarregado_nome` | Nome do encarregado de dados | `string` | 150* | - | sim | - | - | Exibido no aviso de privacidade (RF-053). Se a organização for agente de pequeno porte dispensado de indicar encarregado (Res. CD/ANPD nº 2/2022), guarda o responsável pelo canal de comunicação com o titular (pesquisa documental, seção 3.7) | Pessoal |
| `encarregado_contato` | Contato do encarregado | `string` | 254* | - | sim | - | - | E-mail ou telefone válido* (RF-053) | Pessoal |
| `url_canal_denuncia` | Endereço do canal de denúncias da organização | `string` | 2.048* | - | não* | - | - | URL válida, com `https`* (RF-064) | Não |
| `declaracao_acessibilidade` | Texto da declaração de acessibilidade | `text` | 20.000* caracteres | - | sim | - | - | Deve trazer o nível de conformidade e um canal para reportar barreiras (RF-065) | Não |

**Tabela 9 – Enumerações do DDC-01.** Valores permitidos dos atributos do tipo `enum` do módulo.

| Enumeração ou atributo | Valores |
|---|---|
| `Perfil` | `COLABORADOR`, `GESTOR`, `RH`, `ADMINISTRADOR`, `DIRETORIA`, `ENCARREGADO` |
| `SituacaoColaborador` | `ATIVO`, `AFASTADO`, `DESLIGADO`, `ANONIMIZADO` |

---

## DDC-02 – Competências e questionários

| Campo | Valor |
|---|---|
| Identificador | `DDC-02` |
| Título | Dicionário de classes – Competências e questionários |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Descrever as 5 classes e os 35 atributos do módulo `competencias` |
| Público-alvo | Equipe de desenvolvimento e autores do EOBD-02 e dos DCla |
| Autor(a) | Ana Luísa Pereira dos Santos |
| Revisor(a) | Isadora Yasmim da Silva |
| Referências | DCD-02; UC-03 a UC-05; ADR-01, ADR-05; DPac-02; RF-005, RF-006, RF-007, RF-008, RF-009, RF-010, RNF-026, RN-001, RN-014 |
| Fonte | [Dicionário de dados](../../../especificacao/Dicionario_de_Dados.md), seção 3, e [modelo ER](../../../modelagem/modelo-dados/Modelo_Dominio_ER.md), seção 5 |
| Versão | 1.0 (08/12/2026) |

**Tabela 10 – Classes do DDC-02.** Lista as classes do módulo, os requisitos de origem e o número de atributos.

| Classe | Descrição | Requisitos de origem | Atributos |
|---|---|---|---|
| [`Competencia`](#ddc-02-competencia) | Comportamentos observáveis esperados pela organização (RF-005). | RF-005, RF-006, RN-014 | 4 |
| [`CargoCompetencia`](#ddc-02-cargocompetencia) | Competências fixas de cada cargo (RF-005). | RF-005, RF-010 | 3 |
| [`CompetenciaAtribuida`](#ddc-02-competenciaatribuida) | Competência específica atribuída pelo gestor a um colaborador, além das fixas do cargo (RF-006). A atribuição a um grupo gera uma linha por membro. | RF-006 | 7 |
| [`Questionario`](#ddc-02-questionario) | Conjunto de perguntas reutilizável (RF-007, RF-008). | RF-007, RF-008, RNF-026 | 9 |
| [`Pergunta`](#ddc-02-pergunta) | Item de um questionário (RF-007 a RF-009). | RF-007, RF-008, RF-009, RF-010, RN-001, RN-014 | 12 |

<a id="ddc-02-competencia"></a>

### `Competencia`

Comportamentos observáveis esperados pela organização (RF-005).

**Requisitos de origem:** RF-005, RF-006, RN-014

**Tabela 11 – Atributos de `Competencia`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador da competência | `uuid` | 36 | - | sim | PK | `CargoCompetencia`, `CompetenciaAtribuida`, `Pergunta`, `FeedbackCompetencia`, `Meta` | Gerado pelo sistema | Não |
| `nome` | Nome da competência | `string` | 100* | - | sim | UK | - | Único | Não |
| `descricao` | Comportamentos observáveis que a definem | `text` | 2.000* caracteres | - | sim* | - | - | Sem traços de personalidade nem critério discriminatório (RN-001, RN-014). Verificado na revisão, não pelo esquema (ER, seção 5) | Não |
| `ativa` | Indica se a competência está em uso | `bool` | verdadeiro ou falso | - | sim | - | - | - | Não |

<a id="ddc-02-cargocompetencia"></a>

### `CargoCompetencia`

Competências fixas de cada cargo (RF-005).

**Requisitos de origem:** RF-005, RF-010

**Tabela 12 – Atributos de `CargoCompetencia`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `cargo_id` | Cargo | `uuid` | 36 | - | sim | PK, FK | `Cargo` | - | Não |
| `competencia_id` | Competência exigida | `uuid` | 36 | - | sim | PK, FK | `Competencia` | Competência ativa* | Não |
| `peso` | Peso da competência no cargo | `decimal` | 0 ou mais*, 3 casas* | - | não | - | - | Maior ou igual a zero*. Peso de projeto, além do RF-010, exibido junto com o resultado (RN-008; I-06) | Não |

<a id="ddc-02-competenciaatribuida"></a>

### `CompetenciaAtribuida`

Competência específica atribuída pelo gestor a um colaborador, além das fixas do cargo (RF-006). A atribuição a um grupo gera uma linha por membro.

**Requisitos de origem:** RF-006

**Tabela 13 – Atributos de `CompetenciaAtribuida`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador da atribuição | `uuid` | 36 | - | sim | PK | - | Gerado pelo sistema | Não |
| `colaborador_id` | Colaborador que recebe a competência | `uuid` | 36 | - | sim | FK | `Colaborador` | Membro da equipe de quem atribui* | Pessoal |
| `competencia_id` | Competência atribuída | `uuid` | 36 | - | sim | FK | `Competencia` | Competência ativa* | Não |
| `atribuida_por` | Gestor que atribuiu | `uuid` | 36 | - | sim | FK | `Colaborador` | Colaborador com perfil `GESTOR` (RF-006) | Pessoal |
| `data_inicio` | Início da vigência | `date` | data | - | sim* | - | - | - | Não |
| `data_fim` | Fim da vigência | `date` | data | - | não | - | - | Maior ou igual a `data_inicio`* | Não |
| `justificativa` | Motivo da atribuição | `text` | 1.000* caracteres | - | não | - | - | Orientação do RF-018 sobre dados sensíveis* | Pessoal (R) |

<a id="ddc-02-questionario"></a>

### `Questionario`

Conjunto de perguntas reutilizável (RF-007, RF-008).

**Requisitos de origem:** RF-007, RF-008, RNF-026

**Tabela 14 – Atributos de `Questionario`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador do questionário | `uuid` | 36 | - | sim | PK | `Pergunta`, `ModalidadeCiclo`, `ConfiguracaoCheckIn` | Gerado pelo sistema | Não |
| `titulo` | Título | `string` | 150* | - | sim | - | - | - | Não |
| `descricao` | Descrição e orientações | `text` | 2.000* caracteres | - | não | - | - | - | Não |
| `eh_modelo` | Indica se é modelo reutilizável em outros ciclos | `bool` | verdadeiro ou falso | - | sim | - | - | (RF-007) | Não |
| `eh_padrao_organizacao` | Indica se é o questionário padrão da organização | `bool` | verdadeiro ou falso | - | sim | - | - | Só o RH define (RF-008). No máximo um padrão vigente* | Não |
| `versao` | Número da versão | `int` | 1 ou mais | - | sim | - | - | Maior ou igual a 1* | Não |
| `questionario_origem_id` | Modelo do qual este é cópia | `uuid` | 36 | - | não | FK | `Questionario` (autorrelacionamento) | - | Não |
| `criado_por` | Quem criou | `uuid` | 36 | - | sim | FK | `Colaborador` | Perfil `RH`, `GESTOR` ou `ADMINISTRADOR`* (RF-008, RNF-026) | Pessoal |
| `criado_em` | Momento da criação | `datetime` | data e hora | - | sim | - | - | Gerado pelo sistema | Não |

<a id="ddc-02-pergunta"></a>

### `Pergunta`

Item de um questionário (RF-007 a RF-009).

**Requisitos de origem:** RF-007, RF-008, RF-009, RF-010, RN-001, RN-014

**Tabela 15 – Atributos de `Pergunta`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador da pergunta | `uuid` | 36 | - | sim | PK | `ItemResposta` | Gerado pelo sistema | Não |
| `questionario_id` | Questionário a que pertence | `uuid` | 36 | - | sim | FK | `Questionario` | - | Não |
| `competencia_id` | Competência avaliada | `uuid` | 36 | - | não | FK | `Competencia` | - | Não |
| `cargo_id` | Cargo a que a pergunta se restringe | `uuid` | 36 | - | não | FK | `Cargo` | - | Não |
| `colaborador_alvo_id` | Colaborador para quem o gestor acrescentou a pergunta | `uuid` | 36 | - | não | FK | `Colaborador` | Só o gestor do colaborador acrescenta* (RF-008) | Pessoal |
| `enunciado` | Texto da pergunta | `text` | 1.000* caracteres | - | sim | - | - | Não pode tratar de personalidade, vida privada ou critério discriminatório (RN-001, RN-014) | Não |
| `tipo_resposta` | Formato da resposta | `enum` | `TipoResposta`: `ESCALA_ORDINAL`, `NUMERICO`, `ATINGIDO_NAO_ATINGIDO`, `TEXTO_LIVRE` | - | sim | - | - | (RF-009) | Não |
| `escala_min` | Menor valor da escala | `int` | inteiro* | - | não | - | - | Obrigatório quando `tipo_resposta = ESCALA_ORDINAL`*. Menor que `escala_max` | Não |
| `escala_max` | Maior valor da escala | `int` | inteiro* | - | não | - | - | Obrigatório quando `tipo_resposta = ESCALA_ORDINAL`*. Maior que `escala_min` | Não |
| `peso` | Peso da pergunta no resultado | `decimal` | 0 ou mais*, 3 casas* | - | não | - | - | Maior ou igual a zero* (RF-010) | Não |
| `ordem` | Posição no questionário | `int` | 1 ou mais | - | sim* | - | - | Única dentro do questionário* | Não |
| `obrigatoria` | Indica se a resposta é obrigatória | `bool` | verdadeiro ou falso | - | sim | - | - | - | Não |

**Tabela 16 – Enumerações do DDC-02.** Valores permitidos dos atributos do tipo `enum` do módulo.

| Enumeração ou atributo | Valores |
|---|---|
| `TipoResposta` | `ESCALA_ORDINAL`, `NUMERICO`, `ATINGIDO_NAO_ATINGIDO`, `TEXTO_LIVRE` |

---

## DDC-03 – Fatos, feedbacks e sessões

| Campo | Valor |
|---|---|
| Identificador | `DDC-03` |
| Título | Dicionário de classes – Fatos, feedbacks e sessões |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Descrever as 14 classes e os 79 atributos do módulo `feedback` |
| Público-alvo | Equipe de desenvolvimento e autores do EOBD-03 e dos DCla |
| Autor(a) | Ana Luísa Pereira dos Santos |
| Revisor(a) | Isadora Yasmim da Silva |
| Referências | DCD-03; UC-06 a UC-12; ADR-01, ADR-05; DPac-02; RF-010, RF-011, RF-012, RF-013, RF-014, RF-015, RF-016, RF-020, RF-021, RF-031, RF-034, RF-037, RF-038, RF-039, RF-048, RNF-002, RNF-024, RN-001, RN-002, RN-003, RN-004 |
| Fonte | [Dicionário de dados](../../../especificacao/Dicionario_de_Dados.md), seção 3, e [modelo ER](../../../modelagem/modelo-dados/Modelo_Dominio_ER.md), seção 6 |
| Versão | 1.0 (08/12/2026) |

**Tabela 17 – Classes do DDC-03.** Lista as classes do módulo, os requisitos de origem e o número de atributos.

| Classe | Descrição | Requisitos de origem | Atributos |
|---|---|---|---|
| [`Fato`](#ddc-03-fato) | Comportamento ou resultado observado, que fundamenta um feedback (RF-011, RF-012). | RF-011, RF-012, RN-001 | 10 |
| [`Feedback`](#ddc-03-feedback) | Cabeçalho do feedback. O conteúdo fica em `VersaoFeedback` (RN-003). | RF-010, RF-013, RF-014, RF-015, RF-021, RF-034, RN-002, RN-004, RNF-002 | 17 |
| [`VersaoFeedback`](#ddc-03-versaofeedback) | Conteúdo do feedback. Cada edição cria uma versão; a vigente é a de maior `numero` (RN-003, decisão M-03). | RF-016, RN-003 | 12 |
| [`FeedbackFato`](#ddc-03-feedbackfato) | Fatos que embasam cada feedback (RN-002). | RF-013, RN-002 | 2 |
| [`FeedbackCompetencia`](#ddc-03-feedbackcompetencia) | Competências tratadas em cada feedback (RF-021). | RF-021 | 2 |
| [`MembroFeedbackEquipe`](#ddc-03-membrofeedbackequipe) | Membros da equipe na data de um feedback em grupo (decisão M-09). | RF-013, RF-048 | 2 |
| [`DestinatarioVisibilidade`](#ddc-03-destinatariovisibilidade) | Pessoas a quem o emissor ampliou a visibilidade de um feedback (RNF-002). | RNF-002 | 3 |
| [`DisponibilidadeAgenda`](#ddc-03-disponibilidadeagenda) | Horários livres informados pelo colaborador, usados para sugerir o horário da sessão (RF-038). | RF-038 | 4 |
| [`TermoOfensivo`](#ddc-03-termoofensivo) | Lista de termos que o sistema sinaliza ao emissor antes do envio (RNF-024, decisão DS-13). | RNF-024 | 4 |
| [`Replica`](#ddc-03-replica) | Manifestação do receptor sobre um feedback (RF-020). | RF-020 | 5 |
| [`SolicitacaoFeedback`](#ddc-03-solicitacaofeedback) | Pedido de feedback fora do ciclo formal (RF-031). | RF-031 | 5 |
| [`DestinatarioSolicitacao`](#ddc-03-destinatariosolicitacao) | Colegas a quem a solicitação foi enviada. | RF-031 | 3 |
| [`SessaoFeedback`](#ddc-03-sessaofeedback) | Sessão de feedback agendada (RF-037 a RF-039). | RF-037, RF-038, RF-039 | 7 |
| [`ParticipanteSessao`](#ddc-03-participantesessao) | Participantes de cada sessão e suas anotações privadas (RF-039). | RF-037, RF-039 | 3 |

<a id="ddc-03-fato"></a>

### `Fato`

Comportamento ou resultado observado, que fundamenta um feedback (RF-011, RF-012).

**Requisitos de origem:** RF-011, RF-012, RN-001

**Tabela 18 – Atributos de `Fato`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador do fato | `uuid` | 36 | - | sim | PK | `FeedbackFato` | Gerado pelo sistema | Não |
| `autor_id` | Quem registrou | `uuid` | 36 | - | sim | FK | `Colaborador` | Enquanto não houver vínculo em `FeedbackFato`, só o autor vê o fato (RF-011) | Pessoal |
| `observado_id` | Colaborador observado | `uuid` | 36 | - | não | FK | `Colaborador` | Exatamente um entre este e `observado_equipe_id` | Pessoal |
| `observado_equipe_id` | Equipe observada como um todo | `uuid` | 36 | - | não | FK | `Equipe` | Exatamente um entre este e `observado_id`. Só embasa feedback para a equipe (RN-001, decisão UC08-D02) | Não |
| `data_ocorrencia` | Data em que o fato ocorreu | `date` | data | - | sim | - | - | Não futura* (RF-011) | Pessoal |
| `descricao` | Descrição do fato | `text` | 2.000* caracteres | - | sim | - | - | Fato ou comportamento observável, sem personalidade nem vida privada (RN-001). Orientação contra dados sensíveis (RF-018) | Pessoal (R) |
| `eh_relato` | Indica se o fato veio do relato de outro colaborador | `bool` | verdadeiro ou falso | - | sim | - | - | Verdadeiro só se o autor tem perfil `GESTOR` (RF-012) | Não |
| `relator_id` | Colaborador que relatou | `uuid` | 36 | - | não | FK | `Colaborador` | Obrigatório quando `eh_relato` é verdadeiro*. Nunca exibido ao receptor (RF-012) | Pessoal (C) |
| `confirmado_pelo_autor` | Indica se o gestor confirmou o relato por observação própria | `bool` | verdadeiro ou falso; padrão falso* | - | sim | - | - | Um relato só pode ser vinculado a feedback se este campo for verdadeiro (RF-012) | Não |
| `registrado_em` | Momento do registro | `datetime` | data e hora | - | sim | - | - | Gerado pelo sistema | Não |

<a id="ddc-03-feedback"></a>

### `Feedback`

Cabeçalho do feedback. O conteúdo fica em `VersaoFeedback` (RN-003).

**Requisitos de origem:** RF-010, RF-013, RF-014, RF-015, RF-021, RF-034, RN-002, RN-004, RNF-002

**Tabela 19 – Atributos de `Feedback`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador do feedback | `uuid` | 36 | - | sim | PK | `VersaoFeedback`, `FeedbackFato`, `Replica`, `PlanoAcao`, `SessaoFeedback` | Gerado pelo sistema | Não |
| `emissor_id` | Quem deu o feedback | `uuid` | 36 | - | não | FK | `Colaborador` | Obrigatório no modo `IDENTIFICADO` e enquanto o feedback é rascunho. No modo `CONFIDENCIAL`, fica nulo após o envio, e a identidade vai para `VinculoConfidencial` (RN-002, RN-004, RNF-003) | Pessoal |
| `receptor_colaborador_id` | Colaborador que recebe | `uuid` | 36 | - | não | FK | `Colaborador` | Exatamente um entre este e `receptor_equipe_id` (ER, seção 6) | Pessoal |
| `receptor_equipe_id` | Equipe que recebe | `uuid` | 36 | - | não | FK | `Equipe` | Exatamente um entre este e `receptor_colaborador_id`. Gera `MembroFeedbackEquipe` | Não |
| `tipo` | Tipo do feedback | `enum` | `TipoFeedback`: `POSITIVO`, `CONSTRUTIVO` | - | sim | - | - | Obrigatório (RN-002). Define a estrutura de `VersaoFeedback` (RF-016) | Pessoal |
| `modalidade` | Formal ou informal | `enum` | `FORMAL`, `INFORMAL` | - | sim | - | - | Obrigatório (RN-002). Ver o termo "Modalidade" na seção 5.3 | Não |
| `direcao` | Quem avalia quem | `enum` | `DirecaoFeedback`: `GESTOR_COLABORADOR`, `ASCENDENTE`, `PARES`, `EQUIPE`, `AUTOAVALIACAO`, `OUTRA_AREA` | - | sim* | - | - | `GESTOR_COLABORADOR` e `OUTRA_AREA` usam o modo `IDENTIFICADO` (RN-004, ERS-D06) | Não |
| `peso` | Peso do feedback no cálculo dos resultados do período | `decimal` | 0 ou mais*, 3 casas* | - | não | - | - | Maior ou igual a zero* (RF-010). Exibido junto com o resultado calculado (RN-008) | Não |
| `modo_identificacao` | Modo de identificação do emissor | `enum` | `ModoIdentificacao`: `IDENTIFICADO`, `CONFIDENCIAL`, `ANONIMO` | - | sim | - | - | Segue a configuração da modalidade e a RN-004. O emissor vê o efeito antes do envio (RF-019). `ANONIMO` não é aceito em feedback: o anonimato só existe nas respostas de avaliação (ERS-D03) | Não |
| `visibilidade` | Quem pode ver | `enum` | `Visibilidade`: `PUBLICO_MINIMO`, `AMPLIADA` | - | sim | - | - | Padrão `PUBLICO_MINIMO`. Só o emissor amplia, por nova ação explícita (RNF-001, RNF-002) | Não |
| `ciclo_id` | Ciclo do feedback formal | `uuid` | 36 | - | não | FK | `CicloAvaliacao` | Obrigatório se `modalidade = FORMAL`* e nulo se `INFORMAL` (ER: "só feedback formal") | Não |
| `solicitacao_id` | Solicitação que o feedback atende | `uuid` | 36 | - | não | FK | `SolicitacaoFeedback` | O emissor deve ser destinatário da solicitação* (RF-031) | Não |
| `data_feedback` | Data do feedback | `date` | data | - | sim | - | - | Obrigatório (RN-002). Pode ser anterior à data do registro, mas não futura (UC08-D05) | Não |
| `postura_receptor` | Postura do receptor na sessão, na avaliação do emissor | `enum` | `PosturaReceptor`: `COLABORATIVA`, `REATIVA` | - | não | - | - | Preenchido só pelo emissor, após a sessão (RF-034) | Pessoal |
| `agregou_valor` | Avaliação do receptor sobre o feedback | `bool` | verdadeiro ou falso | - | não | - | - | Preenchido só pelo receptor, após a sessão (RF-034) | Pessoal |
| `status` | Situação do registro | `enum` | `RASCUNHO`, `ENVIADO` | - | sim | - | - | Rascunho visível só ao autor (Especificação Suplementar, seção 8.1). Para enviar, precisa de ao menos um fato (RN-002). Depois de enviado, não pode ser excluído (RN-003) | Não |
| `enviado_em` | Momento do envio | `datetime` | data e hora | - | não | - | - | Obrigatório quando `status = ENVIADO`* | Não |

<a id="ddc-03-versaofeedback"></a>

### `VersaoFeedback`

Conteúdo do feedback. Cada edição cria uma versão; a vigente é a de maior `numero` (RN-003, decisão M-03).

**Requisitos de origem:** RF-016, RN-003

**Tabela 20 – Atributos de `VersaoFeedback`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador da versão | `uuid` | 36 | - | sim | PK | - | Gerado pelo sistema | Não |
| `feedback_id` | Feedback | `uuid` | 36 | - | sim | FK | `Feedback` | - | Não |
| `numero` | Número sequencial da versão | `int` | 1, 2, 3... | - | sim | - | - | Único por feedback* e crescente. Nenhuma versão é apagada (RN-003) | Não |
| `descricao` | Descrição geral | `text` | 4.000* caracteres | - | sim* | - | - | Baseada em fatos (RN-001). Orientação do RF-018 | Pessoal (R) |
| `acao_comportamento` | Ação ou comportamento reconhecido | `text` | 2.000* caracteres | - | não | - | - | Exigido no tipo `POSITIVO`*, salvo no formulário simplificado (RF-015, RF-016) | Pessoal (R) |
| `resultados` | Resultados da ação | `text` | 2.000* caracteres | - | não | - | - | Exigido no tipo `POSITIVO`*, salvo no formulário simplificado (RF-016) | Pessoal (R) |
| `repercussao` | Repercussão para o gestor, o time e a organização | `text` | 2.000* caracteres | - | não | - | - | Usado nos dois tipos (RF-016) | Pessoal (R) |
| `aspecto_positivo` | Aspecto positivo que abre o feedback construtivo | `text` | 2.000* caracteres | - | não | - | - | Exigido no tipo `CONSTRUTIVO`* (RF-016) | Pessoal (R) |
| `problema` | Problema associado aos fatos | `text` | 2.000* caracteres | - | não | - | - | Exigido no tipo `CONSTRUTIVO`* (RF-016) | Pessoal (R) |
| `reflexao` | Reflexão conduzida com o receptor | `text` | 2.000* caracteres | - | não | - | - | Usado no tipo `CONSTRUTIVO` (RF-016) | Pessoal (R) |
| `criada_em` | Momento da versão | `datetime` | data e hora | - | sim | - | - | Gerado pelo sistema. Torna cada versão datada (RN-003) | Não |
| `criada_por` | Autor da versão | `uuid` | 36 | - | não | FK | `Colaborador` | Preenchido quando o feedback é identificado, e deve ser o emissor (RN-003). Nulo no modo confidencial: o autor é o emissor guardado em `VinculoConfidencial` (RNF-003) | Pessoal |

<a id="ddc-03-feedbackfato"></a>

### `FeedbackFato`

Fatos que embasam cada feedback (RN-002).

**Requisitos de origem:** RF-013, RN-002

**Tabela 21 – Atributos de `FeedbackFato`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `feedback_id` | Feedback | `uuid` | 36 | - | sim | PK, FK | `Feedback` | Todo feedback enviado tem ao menos uma linha (RN-002) | Não |
| `fato_id` | Fato vinculado | `uuid` | 36 | - | sim | PK, FK | `Fato` | Relato só com `confirmado_pelo_autor` verdadeiro (RF-012). O observado deve ser o receptor ou membro da equipe receptora* | Não |

<a id="ddc-03-feedbackcompetencia"></a>

### `FeedbackCompetencia`

Competências tratadas em cada feedback (RF-021).

**Requisitos de origem:** RF-021

**Tabela 22 – Atributos de `FeedbackCompetencia`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `feedback_id` | Feedback | `uuid` | 36 | - | sim | PK, FK | `Feedback` | - | Não |
| `competencia_id` | Competência do receptor | `uuid` | 36 | - | sim | PK, FK | `Competencia` | Competência fixa do cargo ou atribuída ao receptor* (RF-021) | Não |

<a id="ddc-03-membrofeedbackequipe"></a>

### `MembroFeedbackEquipe`

Membros da equipe na data de um feedback em grupo (decisão M-09).

**Requisitos de origem:** RF-013, RF-048

**Tabela 23 – Atributos de `MembroFeedbackEquipe`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `feedback_id` | Feedback em grupo | `uuid` | 36 | - | sim | PK, FK | `Feedback` | O feedback tem `receptor_equipe_id` preenchido | Não |
| `colaborador_id` | Membro da equipe na data do feedback | `uuid` | 36 | - | sim | PK, FK | `Colaborador` | Gravado no envio. Quem entra depois não recebe o feedback (M-09) | Pessoal |

<a id="ddc-03-destinatariovisibilidade"></a>

### `DestinatarioVisibilidade`

Pessoas a quem o emissor ampliou a visibilidade de um feedback (RNF-002).

**Requisitos de origem:** RNF-002

**Tabela 24 – Atributos de `DestinatarioVisibilidade`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `feedback_id` | Feedback com visibilidade ampliada | `uuid` | 36 | - | sim | PK, FK | `Feedback` | O feedback tem `visibilidade = AMPLIADA` | Não |
| `colaborador_id` | Pessoa incluída | `uuid` | 36 | - | sim | PK, FK | `Colaborador` | Incluída só por ação explícita do emissor (RNF-002) | Pessoal |
| `ampliada_em` | Momento da ampliação | `datetime` | data e hora | - | sim | - | - | Gerado pelo sistema | Não |

<a id="ddc-03-disponibilidadeagenda"></a>

### `DisponibilidadeAgenda`

Horários livres informados pelo colaborador, usados para sugerir o horário da sessão (RF-038).

**Requisitos de origem:** RF-038

**Tabela 25 – Atributos de `DisponibilidadeAgenda`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador do horário | `uuid` | 36 | - | sim | PK | - | Gerado pelo sistema | Não |
| `colaborador_id` | Dono da agenda | `uuid` | 36 | - | sim | FK | `Colaborador` | - | Pessoal |
| `inicio` | Início do horário livre | `datetime` | data e hora | - | sim | - | - | Anterior a `fim` | Pessoal |
| `fim` | Fim do horário livre | `datetime` | data e hora | - | sim | - | - | Posterior a `inicio` | Pessoal |

<a id="ddc-03-termoofensivo"></a>

### `TermoOfensivo`

Lista de termos que o sistema sinaliza ao emissor antes do envio (RNF-024, decisão DS-13).

**Requisitos de origem:** RNF-024

**Tabela 26 – Atributos de `TermoOfensivo`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador do termo | `uuid` | 36 | - | sim | PK | - | Gerado pelo sistema | Não |
| `termo` | Palavra ou expressão sinalizada | `string` | 100* | - | sim | UK | - | Único. Sinaliza sem bloquear o envio (RNF-024) | Não |
| `ativo` | Indica se o termo está em uso | `bool` | verdadeiro ou falso | - | sim | - | - | - | Não |
| `cadastrado_por` | Administrador que cadastrou | `uuid` | 36 | - | sim | FK | `Colaborador` | Perfil `ADMINISTRADOR` (DS-13) | Pessoal |

<a id="ddc-03-replica"></a>

### `Replica`

Manifestação do receptor sobre um feedback (RF-020).

**Requisitos de origem:** RF-020

**Tabela 27 – Atributos de `Replica`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador da réplica | `uuid` | 36 | - | sim | PK | - | Gerado pelo sistema | Não |
| `feedback_id` | Feedback comentado | `uuid` | 36 | - | sim | FK | `Feedback` | Feedback com `status = ENVIADO`* | Não |
| `autor_id` | Receptor que replica | `uuid` | 36 | - | sim | FK | `Colaborador` | Deve ser o receptor ou membro da equipe receptora* (RF-020) | Pessoal |
| `texto` | Conteúdo da réplica | `text` | 2.000* caracteres | - | sim | - | - | Não altera o conteúdo do emissor (RF-020). Orientação do RF-018 | Pessoal (R) |
| `registrada_em` | Momento do registro | `datetime` | data e hora | - | sim | - | - | Gerado pelo sistema | Não |

<a id="ddc-03-solicitacaofeedback"></a>

### `SolicitacaoFeedback`

Pedido de feedback fora do ciclo formal (RF-031).

**Requisitos de origem:** RF-031

**Tabela 28 – Atributos de `SolicitacaoFeedback`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador da solicitação | `uuid` | 36 | - | sim | PK | `DestinatarioSolicitacao`, `Feedback` | Gerado pelo sistema | Não |
| `solicitante_id` | Quem pede o feedback | `uuid` | 36 | - | sim | FK | `Colaborador` | - | Pessoal |
| `tema` | Assunto do pedido | `string` | 150* | - | sim | - | - | Informado pelo solicitante (RF-031) | Pessoal (R) |
| `prazo` | Data limite para resposta | `date` | data | - | sim | - | - | Posterior à data do pedido* (RF-031) | Não |
| `criada_em` | Momento do pedido | `datetime` | data e hora | - | sim | - | - | Gerado pelo sistema | Não |

<a id="ddc-03-destinatariosolicitacao"></a>

### `DestinatarioSolicitacao`

Colegas a quem a solicitação foi enviada.

**Requisitos de origem:** RF-031

**Tabela 29 – Atributos de `DestinatarioSolicitacao`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `solicitacao_id` | Solicitação | `uuid` | 36 | - | sim | PK, FK | `SolicitacaoFeedback` | Ao menos um destinatário por solicitação | Não |
| `destinatario_id` | Colega convidado a responder | `uuid` | 36 | - | sim | PK, FK | `Colaborador` | Diferente do solicitante* | Pessoal |
| `status` | Situação do pedido para este destinatário | `enum` | `PENDENTE`, `ATENDIDA`, `RECUSADA` | - | sim | - | - | Padrão `PENDENTE`* | Não |

<a id="ddc-03-sessaofeedback"></a>

### `SessaoFeedback`

Sessão de feedback agendada (RF-037 a RF-039).

**Requisitos de origem:** RF-037, RF-038, RF-039

**Tabela 30 – Atributos de `SessaoFeedback`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador da sessão | `uuid` | 36 | - | sim | PK | `ParticipanteSessao` | Gerado pelo sistema | Não |
| `feedback_id` | Feedback discutido | `uuid` | 36 | - | não | FK | `Feedback` | - | Não |
| `organizador_id` | Quem agendou | `uuid` | 36 | - | sim | FK | `Colaborador` | O emissor agenda a sessão* (RF-037) | Pessoal |
| `data_hora` | Data e hora da sessão | `datetime` | data e hora | - | sim | - | - | Futura no momento do agendamento* | Não |
| `assunto` | Assunto da sessão | `string` | 150* | - | sim | - | - | (RF-037) | Pessoal (R) |
| `pauta_compartilhada` | Pauta visível a todos os participantes | `text` | 4.000* caracteres | - | não | - | - | (RF-039) | Pessoal (R) |
| `status` | Situação da sessão | `enum` | `AGENDADA`, `REALIZADA`, `CANCELADA` | - | sim | - | - | - | Não |

<a id="ddc-03-participantesessao"></a>

### `ParticipanteSessao`

Participantes de cada sessão e suas anotações privadas (RF-039).

**Requisitos de origem:** RF-037, RF-039

**Tabela 31 – Atributos de `ParticipanteSessao`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `sessao_id` | Sessão | `uuid` | 36 | - | sim | PK, FK | `SessaoFeedback` | Ao menos um participante por sessão | Não |
| `colaborador_id` | Participante | `uuid` | 36 | - | sim | PK, FK | `Colaborador` | - | Pessoal |
| `anotacao_privada` | Anotações do participante | `text` | 4.000* caracteres | - | não | - | - | Visível só ao próprio participante (RF-039) | Pessoal (R) |

**Tabela 32 – Enumerações do DDC-03.** Valores permitidos dos atributos do tipo `enum` do módulo.

| Enumeração ou atributo | Valores |
|---|---|
| `DirecaoFeedback` | `GESTOR_COLABORADOR`, `ASCENDENTE`, `PARES`, `EQUIPE`, `AUTOAVALIACAO`, `OUTRA_AREA` |
| `ModoIdentificacao` | `IDENTIFICADO`, `CONFIDENCIAL`, `ANONIMO` |
| `PosturaReceptor` | `COLABORATIVA`, `REATIVA` |
| `TipoFeedback` | `POSITIVO`, `CONSTRUTIVO` |
| `Visibilidade` | `PUBLICO_MINIMO` (padrão, RNF-001), `AMPLIADA` (só por ação do emissor, RNF-002) |
| `Feedback.modalidade` | `FORMAL`, `INFORMAL` |
| `Feedback.status` | `RASCUNHO`, `ENVIADO` |
| `DestinatarioSolicitacao.status` | `PENDENTE`, `ATENDIDA`, `RECUSADA` |
| `SessaoFeedback.status` | `AGENDADA`, `REALIZADA`, `CANCELADA` |

---

## DDC-04 – Ciclos de avaliação, respostas e anonimato

| Campo | Valor |
|---|---|
| Identificador | `DDC-04` |
| Título | Dicionário de classes – Ciclos de avaliação, respostas e anonimato |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Descrever as 9 classes e os 54 atributos do módulo `avaliacao` |
| Público-alvo | Equipe de desenvolvimento e autores do EOBD-04 e dos DCla |
| Autor(a) | Ana Luísa Pereira dos Santos |
| Revisor(a) | Isadora Yasmim da Silva |
| Referências | DCD-04; UC-13 a UC-17; ADR-01, ADR-05; DPac-02; RF-022, RF-024, RF-025, RF-026, RF-027, RF-028, RF-029, RF-030, RF-032, RF-033, RF-035, RF-049, RF-050, RF-052, RNF-007, RNF-012, RN-004, RN-005, RN-008 |
| Fonte | [Dicionário de dados](../../../especificacao/Dicionario_de_Dados.md), seção 3, e [modelo ER](../../../modelagem/modelo-dados/Modelo_Dominio_ER.md), seção 7 |
| Versão | 1.0 (08/12/2026) |

**Tabela 33 – Classes do DDC-04.** Lista as classes do módulo, os requisitos de origem e o número de atributos.

| Classe | Descrição | Requisitos de origem | Atributos |
|---|---|---|---|
| [`CicloAvaliacao`](#ddc-04-cicloavaliacao) | Período planejado de feedback formal (RF-022). | RF-022, RF-026 | 7 |
| [`AvaliadoCiclo`](#ddc-04-avaliadociclo) | Quem é avaliado em cada ciclo (RF-022, RF-026). | RF-022, RF-026 | 4 |
| [`CicloCompetencia`](#ddc-04-ciclocompetencia) | Competências avaliadas no ciclo (RF-022). | RF-022 | 2 |
| [`ObjetivoCiclo`](#ddc-04-objetivociclo) | Comportamento ou resultado esperado do avaliado no ciclo (RF-022, RF-023). | RF-022, RF-023 | 5 |
| [`ModalidadeCiclo`](#ddc-04-modalidadeciclo) | Cada modalidade combinada no ciclo, com questionário e modo de identificação (RF-024, RF-030). | RF-024, RF-025, RF-030, RN-004 | 7 |
| [`ConviteAvaliacao`](#ddc-04-conviteavaliacao) | Quem foi convidado a avaliar quem, e se respondeu. Não tem ligação com a resposta (ER, seção 10). | RF-025, RF-027, RF-029, RNF-012 | 7 |
| [`RespostaAvaliacao`](#ddc-04-respostaavaliacao) | Conteúdo de uma avaliação respondida (RF-027). | RF-027, RF-028, RF-035 | 7 |
| [`ItemResposta`](#ddc-04-itemresposta) | Resposta a cada pergunta (RF-009, RF-027). | RF-009, RF-027 | 6 |
| [`ResultadoConsolidado`](#ddc-04-resultadoconsolidado) | Resultado calculado ao encerrar o ciclo e guardado (RF-032, decisão M-08). | RF-032, RF-033, RF-049, RF-050, RF-052, RN-005, RN-008, RNF-007 | 9 |

<a id="ddc-04-cicloavaliacao"></a>

### `CicloAvaliacao`

Período planejado de feedback formal (RF-022).

**Requisitos de origem:** RF-022, RF-026

**Tabela 34 – Atributos de `CicloAvaliacao`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador do ciclo | `uuid` | 36 | - | sim | PK | `AvaliadoCiclo`, `ModalidadeCiclo`, `ObjetivoCiclo`, `ResultadoConsolidado`, `CheckIn`, `Feedback` | Gerado pelo sistema | Não |
| `titulo` | Nome do ciclo | `string` | 150* | - | sim | - | - | - | Não |
| `data_inicio` | Início do ciclo | `date` | data | - | sim | - | - | Menor ou igual a `data_fim` | Não |
| `data_fim` | Prazo de resposta | `date` | data | - | sim | - | - | Maior ou igual a `data_inicio` | Não |
| `status` | Situação do ciclo | `enum` | `StatusCiclo`: `PLANEJADO`, `ABERTO`, `ENCERRADO`, `RESULTADOS_LIBERADOS` | - | sim | - | - | Avança só nessa ordem*. A abertura notifica os avaliados (RF-026); o encerramento consolida os resultados (RF-032) | Não |
| `criado_por` | Quem planejou | `uuid` | 36 | - | sim | FK | `Colaborador` | Perfil `GESTOR` ou `RH` (RF-022) | Pessoal |
| `resultados_liberados_em` | Momento da liberação dos resultados | `datetime` | data e hora | - | não | - | - | Preenchido quando `status = RESULTADOS_LIBERADOS`* | Não |

<a id="ddc-04-avaliadociclo"></a>

### `AvaliadoCiclo`

Quem é avaliado em cada ciclo (RF-022, RF-026).

**Requisitos de origem:** RF-022, RF-026

**Tabela 35 – Atributos de `AvaliadoCiclo`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `ciclo_id` | Ciclo | `uuid` | 36 | - | sim | PK, FK | `CicloAvaliacao` | Ao menos um avaliado por ciclo | Não |
| `avaliado_id` | Avaliado individual ou membro da equipe avaliada | `uuid` | 36 | - | sim | PK, FK | `Colaborador` | - | Pessoal |
| `equipe_id` | Equipe, quando o receptor do ciclo é uma equipe | `uuid` | 36 | - | não | FK | `Equipe` | O avaliado deve ser membro da equipe* | Não |
| `notificado_em` | Momento da notificação de abertura | `datetime` | data e hora | - | não | - | - | Preenchido ao abrir o ciclo (RF-026) | Não |

<a id="ddc-04-ciclocompetencia"></a>

### `CicloCompetencia`

Competências avaliadas no ciclo (RF-022).

**Requisitos de origem:** RF-022

**Tabela 36 – Atributos de `CicloCompetencia`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `ciclo_id` | Ciclo | `uuid` | 36 | - | sim | PK, FK | `CicloAvaliacao` | - | Não |
| `competencia_id` | Competência avaliada | `uuid` | 36 | - | sim | PK, FK | `Competencia` | Competência ativa* | Não |

<a id="ddc-04-objetivociclo"></a>

### `ObjetivoCiclo`

Comportamento ou resultado esperado do avaliado no ciclo (RF-022, RF-023).

**Requisitos de origem:** RF-022, RF-023

**Tabela 37 – Atributos de `ObjetivoCiclo`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador do objetivo | `uuid` | 36 | - | sim | PK | `Indicador` | Gerado pelo sistema | Não |
| `ciclo_id` | Ciclo | `uuid` | 36 | - | sim | FK | `CicloAvaliacao` | - | Não |
| `avaliado_id` | Avaliado a quem o objetivo se aplica | `uuid` | 36 | - | sim | FK | `Colaborador` | Deve estar em `AvaliadoCiclo` do mesmo ciclo* | Pessoal |
| `tipo` | Natureza do objetivo | `enum` | `COMPORTAMENTO`, `RESULTADO` | - | sim | - | - | (RF-022) | Não |
| `descricao` | Descrição do objetivo | `text` | 2.000* caracteres | - | sim | - | - | Comportamento ou resultado observável (RN-001) | Pessoal (R) |

<a id="ddc-04-modalidadeciclo"></a>

### `ModalidadeCiclo`

Cada modalidade combinada no ciclo, com questionário e modo de identificação (RF-024, RF-030).

**Requisitos de origem:** RF-024, RF-025, RF-030, RN-004

**Tabela 38 – Atributos de `ModalidadeCiclo`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador da modalidade no ciclo | `uuid` | 36 | - | sim | PK | `ConviteAvaliacao`, `RespostaAvaliacao` | Gerado pelo sistema | Não |
| `ciclo_id` | Ciclo | `uuid` | 36 | - | sim | FK | `CicloAvaliacao` | Ao menos uma modalidade por ciclo | Não |
| `modalidade` | Quem avalia quem | `enum` | `ModalidadeAvaliacao`: `GESTOR_COLABORADOR`, `ASCENDENTE`, `PARES`, `EQUIPE`, `AUTOAVALIACAO`, `AVALIACAO_360` | - | sim | - | - | Única por ciclo* (RF-024) | Não |
| `questionario_id` | Questionário aplicado | `uuid` | 36 | - | sim | FK | `Questionario` | - | Não |
| `modo_identificacao` | Modo de identificação do emissor | `enum` | `ModoIdentificacao`: `IDENTIFICADO`, `CONFIDENCIAL`, `ANONIMO` | - | sim | - | - | Só RH ou administrador configura (RF-030). `GESTOR_COLABORADOR` e `AUTOAVALIACAO` são identificados. `ASCENDENTE`, `PARES` e `EQUIPE`: padrão `CONFIDENCIAL`, com opção `ANONIMO` (RN-004; ER, seção 7) | Não |
| `peso` | Peso da modalidade no resultado | `decimal` | 0 ou mais*, 3 casas* | - | não | - | - | Maior ou igual a zero* (RF-010) | Não |
| `min_respondentes` | Mínimo de respondentes desta modalidade | `int` | inteiro positivo | respostas | sim | - | `ConfiguracaoOrganizacao.min_respondentes` | Herda o valor da organização (RN-005). Não pode ser menor que ele* | Não |

<a id="ddc-04-conviteavaliacao"></a>

### `ConviteAvaliacao`

Quem foi convidado a avaliar quem, e se respondeu. Não tem ligação com a resposta (ER, seção 10).

**Requisitos de origem:** RF-025, RF-027, RF-029, RNF-012

**Tabela 39 – Atributos de `ConviteAvaliacao`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador do convite | `uuid` | 36 | - | sim | PK | - | Gerado pelo sistema | Não |
| `modalidade_ciclo_id` | Modalidade do ciclo | `uuid` | 36 | - | sim | FK | `ModalidadeCiclo` | - | Não |
| `avaliado_id` | Quem será avaliado | `uuid` | 36 | - | sim | FK | `Colaborador` | Deve estar em `AvaliadoCiclo`* | Pessoal |
| `avaliador_id` | Avaliador convidado | `uuid` | 36 | - | sim | FK | `Colaborador` | Na 360°, membro do time do gestor que abriu o ciclo (RF-025) | Pessoal |
| `status` | Situação do convite | `enum` | `StatusConvite`: `PENDENTE`, `RESPONDIDO`, `EXPIRADO` | - | sim | - | - | Padrão `PENDENTE`*. Não guarda o momento da mudança de status (ER, seção 10, item 2). Base do RF-029 | Não |
| `prazo` | Data limite para responder | `date` | data | - | sim | - | - | Menor ou igual a `CicloAvaliacao.data_fim`* | Não |
| `rascunho_cifrado` | Rascunho da resposta, salvo automaticamente | `text` | cifrado; tamanho da resposta* | - | não | - | - | Visível só ao avaliador. Apagado quando a resposta é enviada (RNF-012; ER, seção 10, item 4) | Pessoal (R) |

<a id="ddc-04-respostaavaliacao"></a>

### `RespostaAvaliacao`

Conteúdo de uma avaliação respondida (RF-027).

**Requisitos de origem:** RF-027, RF-028, RF-035

**Tabela 40 – Atributos de `RespostaAvaliacao`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador da resposta | `uuid` | 36 | - | sim | PK | `ItemResposta`, `VinculoConfidencial` | Gerado pelo sistema. Sem FK para `ConviteAvaliacao` (decisão M-04) | Não |
| `modalidade_ciclo_id` | Modalidade do ciclo | `uuid` | 36 | - | sim | FK | `ModalidadeCiclo` | - | Não |
| `avaliado_id` | Quem foi avaliado | `uuid` | 36 | - | sim | FK | `Colaborador` | - | Pessoal |
| `avaliador_id` | Quem respondeu | `uuid` | 36 | - | não | FK | `Colaborador` | Preenchido só no modo `IDENTIFICADO`. Nulo nos modos `CONFIDENCIAL` e `ANONIMO` (ER, seção 10) | Pessoal |
| `data_envio` | Data do envio | `date` | data, sem hora | - | sim | - | - | Só a data, para não permitir cruzar com o convite (ER, seção 10, item 2) | Não |
| `oculta_pelo_rh` | Indica se o RH ocultou a resposta do avaliado | `bool` | verdadeiro ou falso; padrão falso* | - | sim | - | `RegistroAuditoria` | Só o RH, antes da liberação dos resultados. Não apaga a resposta, registra na auditoria e avisa o emissor (RF-035) | Não |
| `motivo_ocultacao` | Motivo da ocultação | `text` | 1.000* caracteres | - | não | - | - | Obrigatório quando `oculta_pelo_rh` é verdadeiro* | Pessoal (R) |

<a id="ddc-04-itemresposta"></a>

### `ItemResposta`

Resposta a cada pergunta (RF-009, RF-027).

**Requisitos de origem:** RF-009, RF-027

**Tabela 41 – Atributos de `ItemResposta`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador do item | `uuid` | 36 | - | sim | PK | - | Gerado pelo sistema | Não |
| `resposta_id` | Resposta | `uuid` | 36 | - | sim | FK | `RespostaAvaliacao` | Ao menos um item por resposta | Não |
| `pergunta_id` | Pergunta respondida | `uuid` | 36 | - | sim | FK | `Pergunta` | Pergunta do questionário da modalidade* | Não |
| `valor_numerico` | Valor da escala ou número | `decimal` | entre `escala_min` e `escala_max` na escala ordinal | - | não | - | - | Usado quando `tipo_resposta` é `ESCALA_ORDINAL` ou `NUMERICO`* | Pessoal |
| `atingido` | Atingido ou não atingido | `bool` | verdadeiro ou falso | - | não | - | - | Usado quando `tipo_resposta = ATINGIDO_NAO_ATINGIDO`* | Pessoal |
| `valor_texto` | Resposta em texto livre | `text` | 4.000* caracteres | - | não | - | - | Usado quando `tipo_resposta = TEXTO_LIVRE`*. Orientação do RF-018. Nos modos não identificados, exibido sem autor e só com o mínimo de respondentes (ER, seção 10, item 6) | Pessoal (R) |

<a id="ddc-04-resultadoconsolidado"></a>

### `ResultadoConsolidado`

Resultado calculado ao encerrar o ciclo e guardado (RF-032, decisão M-08).

**Requisitos de origem:** RF-032, RF-033, RF-049, RF-050, RF-052, RN-005, RN-008, RNF-007

**Tabela 42 – Atributos de `ResultadoConsolidado`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador do resultado | `uuid` | 36 | - | sim | PK | - | Gerado pelo sistema | Não |
| `ciclo_id` | Ciclo | `uuid` | 36 | - | sim | FK | `CicloAvaliacao` | - | Não |
| `avaliado_id` | Avaliado | `uuid` | 36 | - | sim | FK | `Colaborador` | - | Pessoal |
| `modalidade` | Fonte do resultado | `enum` | `ModalidadeAvaliacao` ou `AGREGADO` | - | sim | - | - | `AGREGADO` reúne fontes abaixo do mínimo de respondentes (RN-005) | Não |
| `competencia_id` | Competência do resultado | `uuid` | 36 | - | não | FK | `Competencia` | - | Não |
| `indicador_id` | Indicador do resultado | `uuid` | 36 | - | não | FK | `Indicador` | - | Não |
| `valor` | Valor consolidado | `decimal` | conforme a escala* | - | sim | - | - | Apoio à decisão humana. Critérios e dados do cálculo exibíveis (RN-008) | Pessoal |
| `num_respostas` | Número de respostas consideradas | `int` | 1 ou mais | respostas | sim | - | - | Em fontes confidenciais ou anônimas, só exibido se for maior ou igual ao mínimo (RN-005). Exibido junto com o valor (RNF-007) | Não |
| `calculado_em` | Momento do cálculo | `datetime` | data e hora | - | sim | - | - | Não é recalculado depois da liberação (M-08) | Não |

**Tabela 43 – Enumerações do DDC-04.** Valores permitidos dos atributos do tipo `enum` do módulo.

| Enumeração ou atributo | Valores |
|---|---|
| `ModalidadeAvaliacao` | `GESTOR_COLABORADOR`, `ASCENDENTE`, `PARES`, `EQUIPE`, `AUTOAVALIACAO`, `AVALIACAO_360` |
| `ModoIdentificacao` | `IDENTIFICADO`, `CONFIDENCIAL`, `ANONIMO` |
| `StatusCiclo` | `PLANEJADO`, `ABERTO`, `ENCERRADO`, `RESULTADOS_LIBERADOS` |
| `StatusConvite` | `PENDENTE`, `RESPONDIDO`, `EXPIRADO` |
| `ObjetivoCiclo.tipo` | `COMPORTAMENTO`, `RESULTADO` |
| `ResultadoConsolidado.modalidade` | valores de `ModalidadeAvaliacao` e `AGREGADO` |

---

## DDC-05 – Metas, indicadores, check-ins e planos de ação

| Campo | Valor |
|---|---|
| Identificador | `DDC-05` |
| Título | Dicionário de classes – Metas, indicadores, check-ins e planos de ação |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Descrever as 10 classes e os 63 atributos do módulo `desenvolvimento` |
| Público-alvo | Equipe de desenvolvimento e autores do EOBD-05 e dos DCla |
| Autor(a) | Ana Luísa Pereira dos Santos |
| Revisor(a) | Isadora Yasmim da Silva |
| Referências | DCD-05; UC-18 a UC-21; ADR-01, ADR-05; DPac-02; RF-023, RF-036, RF-041, RF-042, RF-043, RF-044, RF-045, RF-046, RF-047, RF-049, RN-006 |
| Fonte | [Dicionário de dados](../../../especificacao/Dicionario_de_Dados.md), seção 3, e [modelo ER](../../../modelagem/modelo-dados/Modelo_Dominio_ER.md), seção 8 |
| Versão | 1.0 (08/12/2026) |

**Tabela 44 – Classes do DDC-05.** Lista as classes do módulo, os requisitos de origem e o número de atributos.

| Classe | Descrição | Requisitos de origem | Atributos |
|---|---|---|---|
| [`Meta`](#ddc-05-meta) | Meta de desenvolvimento individual ou de equipe (RF-046, RF-047). | RF-046, RF-047 | 10 |
| [`Indicador`](#ddc-05-indicador) | Medida de um objetivo de ciclo ou de uma meta (RF-023, decisão M-05). | RF-023, RF-046, RF-049 | 8 |
| [`MedicaoIndicador`](#ddc-05-medicaoindicador) | Valor observado de um indicador em uma data (RF-023, RF-049). | RF-023, RF-049 | 6 |
| [`ConfiguracaoCheckIn`](#ddc-05-configuracaocheckin) | Regra de check-ins periódicos definida pelo gestor (RF-041, RF-036). | RF-036, RF-041 | 6 |
| [`CheckIn`](#ddc-05-checkin) | Check-in realizado ou previsto (RF-023, RF-041). | RF-023, RF-041 | 8 |
| [`CheckInMeta`](#ddc-05-checkinmeta) | Metas em andamento acompanhadas em um check-in periódico (RF-041). | RF-041 | 2 |
| [`CheckInPlano`](#ddc-05-checkinplano) | Planos de ação em andamento acompanhados em um check-in periódico (RF-041). | RF-041 | 2 |
| [`PlanoAcao`](#ddc-05-planoacao) | Plano criado a partir de um feedback construtivo (RF-042, RF-043). | RF-042, RF-043, RF-044, RF-045, RN-006 | 9 |
| [`AcaoPlano`](#ddc-05-acaoplano) | Ações de um plano (RF-042). | RF-042 | 7 |
| [`PontoMonitoramento`](#ddc-05-pontomonitoramento) | Ponto de verificação do plano (RF-042, RF-043). | RF-042, RF-043 | 5 |

<a id="ddc-05-meta"></a>

### `Meta`

Meta de desenvolvimento individual ou de equipe (RF-046, RF-047).

**Requisitos de origem:** RF-046, RF-047

**Tabela 45 – Atributos de `Meta`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador da meta | `uuid` | 36 | - | sim | PK | `Indicador` | Gerado pelo sistema | Não |
| `escopo` | Meta individual ou de equipe | `enum` | `INDIVIDUAL`, `EQUIPE` | - | sim | - | - | - | Não |
| `colaborador_id` | Colaborador da meta individual | `uuid` | 36 | - | não | FK | `Colaborador` | Obrigatório se `escopo = INDIVIDUAL` e nulo se `EQUIPE`* (RF-046) | Pessoal |
| `equipe_id` | Equipe da meta de equipe | `uuid` | 36 | - | não | FK | `Equipe` | Obrigatório se `escopo = EQUIPE` e nulo se `INDIVIDUAL`* (RF-047) | Não |
| `competencia_id` | Competência relacionada | `uuid` | 36 | - | não | FK | `Competencia` | (RF-046) | Não |
| `descricao` | Descrição da meta | `text` | 2.000* caracteres | - | sim | - | - | Orientação do RF-018* | Pessoal (R) |
| `data_inicio` | Início | `date` | data | - | sim* | - | - | Menor ou igual a `prazo` | Não |
| `prazo` | Data limite | `date` | data | - | sim | - | - | Maior ou igual a `data_inicio` (RF-046) | Não |
| `status` | Situação da meta | `enum` | `StatusMeta`: `EM_ANDAMENTO`, `ATINGIDA`, `NAO_ATINGIDA`, `CANCELADA` | - | sim | - | - | Único registro do resultado da meta (RF-047) | Pessoal |
| `criada_por` | Quem cadastrou | `uuid` | 36 | - | sim | FK | `Colaborador` | Colaborador ou gestor, na meta individual; gestor ou membro da equipe, na meta de equipe (RF-046, RF-047, RN-006) | Pessoal |

<a id="ddc-05-indicador"></a>

### `Indicador`

Medida de um objetivo de ciclo ou de uma meta (RF-023, decisão M-05).

**Requisitos de origem:** RF-023, RF-046, RF-049

**Tabela 46 – Atributos de `Indicador`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador do indicador | `uuid` | 36 | - | sim | PK | `MedicaoIndicador`, `ResultadoConsolidado` | Gerado pelo sistema | Não |
| `objetivo_id` | Objetivo de ciclo medido | `uuid` | 36 | - | não | FK | `ObjetivoCiclo` | Exatamente um entre `objetivo_id` e `meta_id` (ER, seção 8) | Não |
| `meta_id` | Meta medida | `uuid` | 36 | - | não | FK | `Meta` | Exatamente um entre `objetivo_id` e `meta_id` | Não |
| `descricao` | O que é medido | `string` | 255* | - | sim | - | - | - | Não |
| `tipo_valor` | Formato do valor | `enum` | `TipoResposta` | - | sim | - | - | (RF-009) | Não |
| `valor_esperado` | Valor que indica o objetivo atingido | `string` | 100* | - | sim | - | - | Compatível com `tipo_valor`* (RF-023) | Não |
| `fonte_evidencia` | De onde vem o dado medido | `string` | 255* | - | não* | - | - | Obrigatório para indicador de objetivo de ciclo* (RF-023) | Não |
| `peso` | Peso do indicador | `decimal` | 0 ou mais*, 3 casas* | - | não | - | - | Maior ou igual a zero* (RF-010) | Não |

<a id="ddc-05-medicaoindicador"></a>

### `MedicaoIndicador`

Valor observado de um indicador em uma data (RF-023, RF-049).

**Requisitos de origem:** RF-023, RF-049

**Tabela 47 – Atributos de `MedicaoIndicador`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador da medição | `uuid` | 36 | - | sim | PK | - | Gerado pelo sistema | Não |
| `indicador_id` | Indicador medido | `uuid` | 36 | - | sim | FK | `Indicador` | - | Não |
| `checkin_id` | Check-in em que foi medido | `uuid` | 36 | - | não | FK | `CheckIn` | - | Não |
| `valor_observado` | Valor medido | `string` | 100* | - | sim | - | - | Compatível com `Indicador.tipo_valor`* | Pessoal |
| `data_medicao` | Data da medição | `date` | data | - | sim | - | - | Não futura* | Não |
| `registrada_por` | Quem registrou | `uuid` | 36 | - | sim | FK | `Colaborador` | - | Pessoal |

<a id="ddc-05-configuracaocheckin"></a>

### `ConfiguracaoCheckIn`

Regra de check-ins periódicos definida pelo gestor (RF-041, RF-036).

**Requisitos de origem:** RF-036, RF-041

**Tabela 48 – Atributos de `ConfiguracaoCheckIn`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador da configuração | `uuid` | 36 | - | sim | PK | `CheckIn` | Gerado pelo sistema | Não |
| `gestor_id` | Gestor que configurou | `uuid` | 36 | - | sim | FK | `Colaborador` | Perfil `GESTOR` (RF-041) | Pessoal |
| `colaborador_id` | Colaborador incluído nos check-ins | `uuid` | 36 | - | sim | FK | `Colaborador` | Membro da equipe do gestor (RF-041, P-09) | Pessoal |
| `frequencia` | Periodicidade | `enum` | `FrequenciaCheckIn`: `SEMANAL`, `QUINZENAL`, `MENSAL` | - | sim | - | - | Configurável pelo gestor (RF-041) | Não |
| `questionario_id` | Perguntas do check-in | `uuid` | 36 | - | não | FK | `Questionario` | Perguntas alternáveis entre períodos (RF-036) | Não |
| `ativa` | Indica se a configuração está em vigor | `bool` | verdadeiro ou falso | - | sim | - | - | - | Não |

<a id="ddc-05-checkin"></a>

### `CheckIn`

Check-in realizado ou previsto (RF-023, RF-041).

**Requisitos de origem:** RF-023, RF-041

**Tabela 49 – Atributos de `CheckIn`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador do check-in | `uuid` | 36 | - | sim | PK | `MedicaoIndicador` | Gerado pelo sistema | Não |
| `configuracao_id` | Configuração periódica de origem | `uuid` | 36 | - | não | FK | `ConfiguracaoCheckIn` | Exatamente um entre `configuracao_id` e `ciclo_id`* | Não |
| `ciclo_id` | Ciclo de origem | `uuid` | 36 | - | não | FK | `CicloAvaliacao` | Exatamente um entre `configuracao_id` e `ciclo_id`* | Não |
| `gestor_id` | Gestor do check-in | `uuid` | 36 | - | sim | FK | `Colaborador` | - | Pessoal |
| `colaborador_id` | Colaborador do check-in | `uuid` | 36 | - | sim | FK | `Colaborador` | - | Pessoal |
| `data_prevista` | Data planejada | `date` | data | - | sim | - | - | - | Não |
| `data_realizada` | Data em que ocorreu | `date` | data | - | não | - | - | Não futura* | Não |
| `anotacoes` | Registro do check-in | `text` | 4.000* caracteres | - | não | - | - | Orientação do RF-018* | Pessoal (R) |

<a id="ddc-05-checkinmeta"></a>

### `CheckInMeta`

Metas em andamento acompanhadas em um check-in periódico (RF-041).

**Requisitos de origem:** RF-041

**Tabela 50 – Atributos de `CheckInMeta`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `checkin_id` | Check-in | `uuid` | 36 | - | sim | PK, FK | `CheckIn` | - | Não |
| `meta_id` | Meta acompanhada | `uuid` | 36 | - | sim | PK, FK | `Meta` | Meta do colaborador do check-in, com `status = EM_ANDAMENTO`* | Não |

<a id="ddc-05-checkinplano"></a>

### `CheckInPlano`

Planos de ação em andamento acompanhados em um check-in periódico (RF-041).

**Requisitos de origem:** RF-041

**Tabela 51 – Atributos de `CheckInPlano`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `checkin_id` | Check-in | `uuid` | 36 | - | sim | PK, FK | `CheckIn` | - | Não |
| `plano_id` | Plano acompanhado | `uuid` | 36 | - | sim | PK, FK | `PlanoAcao` | Plano do colaborador do check-in, ainda não concluído* | Não |

<a id="ddc-05-planoacao"></a>

### `PlanoAcao`

Plano criado a partir de um feedback construtivo (RF-042, RF-043).

**Requisitos de origem:** RF-042, RF-043, RF-044, RF-045, RN-006

**Tabela 52 – Atributos de `PlanoAcao`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador do plano | `uuid` | 36 | - | sim | PK | `AcaoPlano`, `PontoMonitoramento` | Gerado pelo sistema | Não |
| `feedback_id` | Feedback de origem | `uuid` | 36 | - | sim | FK, UK | `Feedback` | Feedback do tipo `CONSTRUTIVO` (RF-042). No máximo um plano por feedback | Não |
| `receptor_id` | Receptor do feedback | `uuid` | 36 | - | sim | FK | `Colaborador` | Igual ao receptor do feedback de origem* (RN-006) | Pessoal |
| `emissor_id` | Emissor do feedback | `uuid` | 36 | - | não | FK | `Colaborador` | Igual ao emissor do feedback de origem quando ele é identificado (RN-006). Nulo se o feedback de origem é confidencial (RN-004, ERS-D05) | Pessoal |
| `gestor_id` | Gestor direto do receptor | `uuid` | 36 | - | não | FK | `Colaborador` | Obrigatório quando o feedback de origem é confidencial: o plano é definido pelo receptor e pelo gestor direto, sem o emissor (RN-006, ERS-D05) | Pessoal |
| `data_final` | Data de verificação final | `date` | data | - | sim | - | - | (RF-042) | Não |
| `status` | Situação do plano | `enum` | `StatusPlano`: `AGUARDANDO_CONFIRMACAO`, `ABERTO`, `EM_ACOMPANHAMENTO`, `CONCLUIDO` | - | sim | - | - | Fica em `AGUARDANDO_CONFIRMACAO` até o receptor confirmar o plano registrado pelo emissor (RN-006, decisão UC19-D01) | Não |
| `resultado_final` | Desfecho na data final | `enum` | `MELHOROU`, `NOVO_FEEDBACK` | - | não | - | - | Obrigatório para concluir o plano* (RF-043). Base do RF-045 | Pessoal |
| `conclusao` | Comentário final | `text` | 2.000* caracteres | - | não | - | - | Orientação do RF-018* | Pessoal (R) |

<a id="ddc-05-acaoplano"></a>

### `AcaoPlano`

Ações de um plano (RF-042).

**Requisitos de origem:** RF-042

**Tabela 53 – Atributos de `AcaoPlano`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador da ação | `uuid` | 36 | - | sim | PK | - | Gerado pelo sistema | Não |
| `plano_id` | Plano | `uuid` | 36 | - | sim | FK | `PlanoAcao` | Ao menos uma ação por plano | Não |
| `descricao` | O que será feito | `text` | 1.000* caracteres | - | sim | - | - | - | Pessoal (R) |
| `responsavel_id` | Responsável pela ação | `uuid` | 36 | - | sim | FK | `Colaborador` | O receptor ou o emissor do feedback de origem; no plano de feedback confidencial, o receptor ou o gestor direto (RF-042, RNF-001, UC19-D02) | Pessoal |
| `meta_acao` | Resultado esperado da ação | `string` | 255* | - | sim | - | - | Toda ação tem meta (RF-042; UC-19, seção 6 e extensão 6a) | Não |
| `prazo` | Data limite da ação | `date` | data | - | sim* | - | - | Menor ou igual a `PlanoAcao.data_final`* | Não |
| `status` | Situação da ação | `enum` | `PENDENTE`, `EM_ANDAMENTO`, `CONCLUIDA` | - | sim | - | - | - | Não |

<a id="ddc-05-pontomonitoramento"></a>

### `PontoMonitoramento`

Ponto de verificação do plano (RF-042, RF-043).

**Requisitos de origem:** RF-042, RF-043

**Tabela 54 – Atributos de `PontoMonitoramento`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador do ponto | `uuid` | 36 | - | sim | PK | - | Gerado pelo sistema | Não |
| `plano_id` | Plano | `uuid` | 36 | - | sim | FK | `PlanoAcao` | Ao menos um ponto por plano | Não |
| `data_prevista` | Data planejada | `date` | data | - | sim | - | - | Menor ou igual a `PlanoAcao.data_final`* | Não |
| `resultado` | Resultado registrado | `text` | 2.000* caracteres | - | não | - | - | (RF-043) | Pessoal (R) |
| `data_registro` | Data do registro do resultado | `date` | data | - | não | - | - | Obrigatório quando `resultado` está preenchido* | Não |

**Tabela 55 – Enumerações do DDC-05.** Valores permitidos dos atributos do tipo `enum` do módulo.

| Enumeração ou atributo | Valores |
|---|---|
| `FrequenciaCheckIn` | `SEMANAL`, `QUINZENAL`, `MENSAL` |
| `StatusMeta` | `EM_ANDAMENTO`, `ATINGIDA`, `NAO_ATINGIDA`, `CANCELADA` |
| `StatusPlano` | `AGUARDANDO_CONFIRMACAO`, `ABERTO`, `EM_ACOMPANHAMENTO`, `CONCLUIDO` |
| `Meta.escopo` | `INDIVIDUAL`, `EQUIPE` |
| `Indicador.tipo_valor` | `TipoResposta` |
| `PlanoAcao.resultado_final` | `MELHOROU`, `NOVO_FEEDBACK` |
| `AcaoPlano.status` | `PENDENTE`, `EM_ANDAMENTO`, `CONCLUIDA` |

---

## DDC-07 – LGPD, auditoria e vínculo confidencial

| Campo | Valor |
|---|---|
| Identificador | `DDC-07` |
| Título | Dicionário de classes – LGPD, auditoria e vínculo confidencial |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Descrever as 10 classes e os 63 atributos do módulo `privacidade` |
| Público-alvo | Equipe de desenvolvimento e autores do EOBD-07 e dos DCla |
| Autor(a) | Ana Luísa Pereira dos Santos |
| Revisor(a) | Isadora Yasmim da Silva |
| Referências | DCD-07; UC-25 a UC-30; ADR-01, ADR-05; DPac-02; RF-035, RF-054, RF-055, RF-056, RF-057, RF-058, RF-059, RF-060, RF-061, RF-062, RF-063, RNF-003, RNF-005, RNF-032, RN-004, RN-012, RN-016 |
| Fonte | [Dicionário de dados](../../../especificacao/Dicionario_de_Dados.md), seção 3, e [modelo ER](../../../modelagem/modelo-dados/Modelo_Dominio_ER.md), seção 9 e 7 |
| Versão | 1.0 (08/12/2026) |

**Tabela 56 – Classes do DDC-07.** Lista as classes do módulo, os requisitos de origem e o número de atributos.

| Classe | Descrição | Requisitos de origem | Atributos |
|---|---|---|---|
| [`CategoriaDado`](#ddc-07-categoriadado) | Inventário das categorias de dados e da política de retenção (RF-054, RF-062). | RF-054, RF-062, RNF-032 | 6 |
| [`CompartilhamentoDados`](#ddc-07-compartilhamentodados) | Entidades com quem os dados são compartilhados (RF-060). | RF-060, RN-016 | 9 |
| [`BloqueioLegal`](#ddc-07-bloqueiolegal) | Suspensão da eliminação por processo judicial (RF-062). | RF-062 | 5 |
| [`TermoConsentimento`](#ddc-07-termoconsentimento) | Versão de um termo de consentimento para função opcional (RF-055). | RF-055, RN-012 | 5 |
| [`Consentimento`](#ddc-07-consentimento) | Registro de quem consentiu, quando e em qual versão (RF-055). | RF-055, RN-012 | 5 |
| [`SolicitacaoTitular`](#ddc-07-solicitacaotitular) | Pedido do titular para exercer um direito da LGPD (RF-056 a RF-061). | RF-056, RF-057, RF-058, RF-059, RF-061 | 9 |
| [`IncidenteSeguranca`](#ddc-07-incidenteseguranca) | Registro de incidente de segurança com dados pessoais (RF-063). | RF-063 | 7 |
| [`TitularAfetado`](#ddc-07-titularafetado) | Titulares atingidos por um incidente (RF-063). | RF-063 | 3 |
| [`RegistroAuditoria`](#ddc-07-registroauditoria) | Trilha de auditoria. Somente inclusão: sem alteração nem exclusão (RNF-005). | RNF-005, RF-035 | 9 |
| [`VinculoConfidencial`](#ddc-07-vinculoconfidencial) | Identidade do emissor no modo confidencial, guardada em esquema separado, com chave de criptografia própria (RNF-003, decisão M-04). | RNF-003, RN-004 | 5 |

<a id="ddc-07-categoriadado"></a>

### `CategoriaDado`

Inventário das categorias de dados e da política de retenção (RF-054, RF-062).

**Requisitos de origem:** RF-054, RF-062, RNF-032

**Tabela 57 – Atributos de `CategoriaDado`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador da categoria | `uuid` | 36 | - | sim | PK | `CompartilhamentoDados` | Gerado pelo sistema | Não |
| `nome` | Nome da categoria | `string` | 100* | - | sim | UK | - | Exemplos do ER: cadastro, feedbacks, planos, acessos | Não |
| `finalidade` | Para que os dados são tratados | `text` | 1.000* caracteres | - | sim | - | - | (RF-054) | Não |
| `base_legal` | Base legal do tratamento | `enum` | `BaseLegal`: `EXECUCAO_CONTRATO`, `LEGITIMO_INTERESSE`, `OBRIGACAO_LEGAL`, `CONSENTIMENTO`, `EXERCICIO_DIREITOS` | - | sim | - | - | `CONSENTIMENTO` só para funções opcionais (RN-012) | Não |
| `prazo_retencao_meses` | Prazo de guarda | `int` | inteiro positivo | meses | sim | - | - | Feedbacks, avaliações e planos: padrão 60 meses após o desligamento (RN-011). Registros de acesso: no mínimo 6 meses (RNF-032) | Não |
| `acao_fim_prazo` | O que fazer ao fim do prazo | `enum` | `ELIMINAR`, `ANONIMIZAR` | - | sim | - | - | Suspensa enquanto houver `BloqueioLegal` ativo (RF-062) | Não |

<a id="ddc-07-compartilhamentodados"></a>

### `CompartilhamentoDados`

Entidades com quem os dados são compartilhados (RF-060).

**Requisitos de origem:** RF-060, RN-016

**Tabela 58 – Atributos de `CompartilhamentoDados`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador do compartilhamento | `uuid` | 36 | - | sim | PK | - | Gerado pelo sistema | Não |
| `categoria_id` | Categoria compartilhada | `uuid` | 36 | - | sim | FK | `CategoriaDado` | - | Não |
| `entidade_destino` | Quem recebe os dados | `string` | 150* | - | sim | - | - | (RF-060) | Não |
| `tipo_entidade` | Natureza de quem recebe | `enum` | `PUBLICA`, `PRIVADA` | - | sim | - | - | (RF-060) | Não |
| `finalidade` | Para que os dados são compartilhados | `text` | 1.000* caracteres | - | sim | - | - | - | Não |
| `inclui_menores` | Indica se o compartilhamento abrange dados de menores de 18 anos | `bool` | verdadeiro ou falso; padrão falso | - | sim | - | - | Verdadeiro só com justificativa (RN-016; LGPD, art. 14) | Não |
| `justificativa_menores` | Por que os dados de menores são necessários | `text` | 1.000* caracteres | - | não | - | - | Obrigatória quando `inclui_menores` é verdadeiro (RN-016) | Não |
| `data_inicio` | Início do compartilhamento | `date` | data | - | sim | - | - | - | Não |
| `data_fim` | Fim do compartilhamento | `date` | data | - | não | - | - | Maior ou igual a `data_inicio`* | Não |

<a id="ddc-07-bloqueiolegal"></a>

### `BloqueioLegal`

Suspensão da eliminação por processo judicial (RF-062).

**Requisitos de origem:** RF-062

**Tabela 59 – Atributos de `BloqueioLegal`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador do bloqueio | `uuid` | 36 | - | sim | PK | - | Gerado pelo sistema | Não |
| `colaborador_id` | Titular cujos dados ficam bloqueados | `uuid` | 36 | - | sim | FK | `Colaborador` | - | Pessoal |
| `numero_processo` | Número do processo judicial | `string` | 25* (número único do CNJ, com máscara*) | - | sim | - | - | Formato do número único de processo* | Pessoal |
| `data_inicio` | Início do bloqueio | `date` | data | - | sim | - | - | - | Não |
| `data_fim` | Fim do bloqueio | `date` | data | - | não | - | - | Enquanto vazio, a eliminação fica suspensa (RF-062) | Não |

<a id="ddc-07-termoconsentimento"></a>

### `TermoConsentimento`

Versão de um termo de consentimento para função opcional (RF-055).

**Requisitos de origem:** RF-055, RN-012

**Tabela 60 – Atributos de `TermoConsentimento`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador do termo | `uuid` | 36 | - | sim | PK | `Consentimento` | Gerado pelo sistema | Não |
| `finalidade` | Função opcional coberta | `text` | 1.000* caracteres | - | sim | - | - | Só funcionalidade opcional (RN-012) | Não |
| `versao` | Versão do termo | `string` | 20* | - | sim | - | - | Única por finalidade* (RF-055) | Não |
| `texto` | Texto apresentado ao titular | `text` | 20.000* caracteres | - | sim | - | - | Linguagem clara (RNF-016) | Não |
| `vigente_desde` | Início da vigência | `date` | data | - | sim | - | - | - | Não |

<a id="ddc-07-consentimento"></a>

### `Consentimento`

Registro de quem consentiu, quando e em qual versão (RF-055).

**Requisitos de origem:** RF-055, RN-012

**Tabela 61 – Atributos de `Consentimento`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador do consentimento | `uuid` | 36 | - | sim | PK | - | Gerado pelo sistema | Não |
| `colaborador_id` | Titular que consentiu | `uuid` | 36 | - | sim | FK | `Colaborador` | - | Pessoal |
| `termo_id` | Termo aceito | `uuid` | 36 | - | sim | FK | `TermoConsentimento` | Termo vigente no momento* | Não |
| `concedido_em` | Momento do consentimento | `datetime` | data e hora | - | sim | - | - | (RF-055) | Pessoal |
| `revogado_em` | Momento da revogação | `datetime` | data e hora | - | não | - | - | Maior que `concedido_em`*. Revogação por meio tão simples quanto o consentimento (RF-055). Recusar ou revogar não bloqueia o uso (RN-012) | Pessoal |

<a id="ddc-07-solicitacaotitular"></a>

### `SolicitacaoTitular`

Pedido do titular para exercer um direito da LGPD (RF-056 a RF-061).

**Requisitos de origem:** RF-056, RF-057, RF-058, RF-059, RF-061

**Tabela 62 – Atributos de `SolicitacaoTitular`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador da solicitação | `uuid` | 36 | - | sim | PK | - | Gerado pelo sistema | Não |
| `titular_id` | Titular que pediu | `uuid` | 36 | - | sim | FK | `Colaborador` | - | Pessoal |
| `tipo` | Direito exercido | `enum` | `TipoSolicitacaoTitular`: `CONFIRMACAO_ACESSO`, `CORRECAO`, `ANONIMIZACAO_BLOQUEIO_ELIMINACAO`, `PORTABILIDADE`, `INFORMACAO_COMPARTILHAMENTO`, `REVOGACAO_CONSENTIMENTO` | - | sim | - | - | (RF-056 a RF-060) | Pessoal |
| `aberta_em` | Momento da abertura | `datetime` | data e hora | - | sim | - | - | Gerado pelo sistema (RF-061) | Não |
| `prazo` | Data limite de resposta | `date` | data | - | sim | - | - | 15 dias para a declaração completa (RF-056). Os demais prazos são definidos pela organização (ERS-D10) | Não |
| `status` | Situação | `enum` | `ABERTA`, `EM_ANALISE`, `ATENDIDA`, `NEGADA` | - | sim | - | - | (RF-061) | Não |
| `responsavel_id` | Quem trata a solicitação | `uuid` | 36 | - | não | FK | `Colaborador` | RH ou encarregado (RF-061) | Pessoal |
| `resposta` | Resposta enviada ao titular | `text` | 10.000* caracteres | - | não | - | - | Obrigatória quando `status` é `ATENDIDA` ou `NEGADA`*. Não revela emissores confidenciais (RF-056) | Pessoal (R) |
| `respondida_em` | Momento da resposta | `datetime` | data e hora | - | não | - | - | Maior ou igual a `aberta_em`* | Não |

<a id="ddc-07-incidenteseguranca"></a>

### `IncidenteSeguranca`

Registro de incidente de segurança com dados pessoais (RF-063).

**Requisitos de origem:** RF-063

**Tabela 63 – Atributos de `IncidenteSeguranca`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador do incidente | `uuid` | 36 | - | sim | PK | `TitularAfetado` | Gerado pelo sistema | Não |
| `detectado_em` | Momento da detecção | `datetime` | data e hora | - | sim | - | - | (RF-063) | Não |
| `descricao` | Descrição do incidente | `text` | 4.000* caracteres | - | sim | - | - | - | Pessoal (R) |
| `dados_afetados` | Dados atingidos | `text` | 2.000* caracteres | - | sim | - | - | (RF-063) | Pessoal (R) |
| `medidas_adotadas` | Medidas tomadas | `text` | 4.000* caracteres | - | sim* | - | - | (RF-063) | Não |
| `comunicado_anpd` | Indica se a ANPD foi comunicada | `bool` | verdadeiro ou falso; padrão falso* | - | sim | - | - | - | Não |
| `guardar_ate` | Data até a qual o registro é guardado | `date` | data | - | sim | - | - | No mínimo 5 anos após `detectado_em` (RF-063) | Não |

<a id="ddc-07-titularafetado"></a>

### `TitularAfetado`

Titulares atingidos por um incidente (RF-063).

**Requisitos de origem:** RF-063

**Tabela 64 – Atributos de `TitularAfetado`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `incidente_id` | Incidente | `uuid` | 36 | - | sim | PK, FK | `IncidenteSeguranca` | - | Não |
| `colaborador_id` | Titular afetado | `uuid` | 36 | - | sim | PK, FK | `Colaborador` | - | Pessoal |
| `comunicado_em` | Momento da comunicação ao titular | `datetime` | data e hora | - | não | - | - | - | Não |

<a id="ddc-07-registroauditoria"></a>

### `RegistroAuditoria`

Trilha de auditoria. Somente inclusão: sem alteração nem exclusão (RNF-005).

**Requisitos de origem:** RNF-005, RF-035

**Tabela 65 – Atributos de `RegistroAuditoria`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador do registro | `uuid` | 36 | - | sim | PK | - | Gerado pelo sistema | Não |
| `ator_id` | Quem fez a ação | `uuid` | 36 | - | não | FK | `Colaborador` | Obrigatório nas ações de usuário (RNF-005: "quem"). Nulo só nas ações das rotinas automáticas do relógio do sistema, como a eliminação ou a anonimização da política de retenção (UC-30), identificadas em `detalhes` | Pessoal |
| `data_hora` | Momento da ação | `datetime` | data e hora | - | sim | - | - | Gerado pelo sistema (RNF-005: "quando") | Não |
| `acao` | Ação registrada | `enum` | `AcaoAuditoria`: `CONSULTA`, `CRIACAO`, `ALTERACAO`, `OCULTACAO`, `CONSULTA_IDENTIDADE`, `EXPORTACAO`, `ANONIMIZACAO`, `ELIMINACAO` | - | sim | - | - | Toda leitura de `VinculoConfidencial` gera `CONSULTA_IDENTIDADE` (RNF-003). Exportação, anonimização e eliminação de dados também são registradas (RF-058, RF-062) | Não |
| `entidade` | Entidade afetada | `string` | 60* | - | sim | - | - | Nome de entidade do ER* (RNF-005: "o quê") | Não |
| `entidade_id` | Registro afetado | `uuid` | 36 | - | sim | - | Qualquer entidade | - | Não |
| `ip_origem` | Endereço IP de origem | `string` | 45* (IPv4 ou IPv6) | - | não | - | - | Endereço IP válido*, obrigatório quando `ator_id` está preenchido (RNF-005: "de onde"; RNF-032) | Pessoal |
| `detalhes` | Informações adicionais | `text` | 4.000* caracteres | - | não | - | - | Não copia o conteúdo do feedback nem a identidade consultada* | Pessoal (R) |
| `hash_anterior` | Resumo do registro anterior | `string` | 64* (SHA-256 em hexadecimal*) | - | sim | - | `RegistroAuditoria` anterior | Encadeamento que torna a trilha inalterável (RNF-005) | Não |

<a id="ddc-07-vinculoconfidencial"></a>

### `VinculoConfidencial`

Identidade do emissor no modo confidencial, guardada em esquema separado, com chave de criptografia própria (RNF-003, decisão M-04).

**Requisitos de origem:** RNF-003, RN-004

**Tabela 66 – Atributos de `VinculoConfidencial`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador do vínculo | `uuid` | 36 | - | sim | PK | - | Gerado pelo sistema | Não |
| `origem` | Tipo de registro vinculado | `enum` | `RESPOSTA`, `FEEDBACK` | - | sim | - | - | - | Não |
| `referencia_id` | Registro vinculado | `uuid` | 36 | - | sim | - | `RespostaAvaliacao` ou `Feedback`, conforme `origem` | Sem FK declarada, porque fica em esquema separado. No máximo um vínculo por registro* | Não |
| `emissor_id` | Emissor confidencial | `uuid` | 36 | - | sim | FK | `Colaborador` | Criado só no modo `CONFIDENCIAL`. Toda leitura gera `RegistroAuditoria` com `acao = CONSULTA_IDENTIDADE` (RNF-003, RNF-005). O RH nunca lê vínculos de avaliações em que ele é o avaliado (RN-004) | Pessoal (C) |
| `criado_em` | Momento da criação | `datetime` | data e hora | - | sim | - | - | Gerado pelo sistema | Não |

**Tabela 67 – Enumerações do DDC-07.** Valores permitidos dos atributos do tipo `enum` do módulo.

| Enumeração ou atributo | Valores |
|---|---|
| `AcaoAuditoria` | `CONSULTA`, `CRIACAO`, `ALTERACAO`, `OCULTACAO`, `CONSULTA_IDENTIDADE`, `EXPORTACAO`, `ANONIMIZACAO`, `ELIMINACAO` |
| `BaseLegal` | `EXECUCAO_CONTRATO`, `LEGITIMO_INTERESSE`, `OBRIGACAO_LEGAL`, `CONSENTIMENTO`, `EXERCICIO_DIREITOS` |
| `TipoSolicitacaoTitular` | `CONFIRMACAO_ACESSO`, `CORRECAO`, `ANONIMIZACAO_BLOQUEIO_ELIMINACAO`, `PORTABILIDADE`, `INFORMACAO_COMPARTILHAMENTO`, `REVOGACAO_CONSENTIMENTO` |
| `CategoriaDado.acao_fim_prazo` | `ELIMINAR`, `ANONIMIZAR` |
| `CompartilhamentoDados.tipo_entidade` | `PUBLICA`, `PRIVADA` |
| `SolicitacaoTitular.status` | `ABERTA`, `EM_ANALISE`, `ATENDIDA`, `NEGADA` |
| `VinculoConfidencial.origem` | `RESPOSTA`, `FEEDBACK` |

---

## DDC-08 – Notificações e lembretes

| Campo | Valor |
|---|---|
| Identificador | `DDC-08` |
| Título | Dicionário de classes – Notificações e lembretes |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Descrever as 2 classes e os 11 atributos do módulo `notificacao` |
| Público-alvo | Equipe de desenvolvimento e autores do EOBD-08 e dos DCla |
| Autor(a) | Ana Luísa Pereira dos Santos |
| Revisor(a) | Isadora Yasmim da Silva |
| Referências | DCD-08; UC-31; ADR-01, ADR-05; DPac-02; RF-026, RF-037, RF-040 |
| Fonte | [Dicionário de dados](../../../especificacao/Dicionario_de_Dados.md), seção 3, e [modelo ER](../../../modelagem/modelo-dados/Modelo_Dominio_ER.md), seção 9 |
| Versão | 1.0 (08/12/2026) |

**Tabela 68 – Classes do DDC-08.** Lista as classes do módulo, os requisitos de origem e o número de atributos.

| Classe | Descrição | Requisitos de origem | Atributos |
|---|---|---|---|
| [`Notificacao`](#ddc-08-notificacao) | Notificações e lembretes enviados ou agendados (RF-026, RF-037, RF-040). | RF-026, RF-037, RF-040 | 8 |
| [`PreferenciaNotificacao`](#ddc-08-preferencianotificacao) | Lembretes que cada usuário mantém ativos (RF-040). | RF-040 | 3 |

<a id="ddc-08-notificacao"></a>

### `Notificacao`

Notificações e lembretes enviados ou agendados (RF-026, RF-037, RF-040).

**Requisitos de origem:** RF-026, RF-037, RF-040

**Tabela 69 – Atributos de `Notificacao`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `id` | Identificador da notificação | `uuid` | 36 | - | sim | PK | - | Gerado pelo sistema | Não |
| `destinatario_id` | Quem recebe | `uuid` | 36 | - | sim | FK | `Colaborador` | - | Pessoal |
| `tipo` | Tipo da notificação | `enum` | `TipoNotificacao`: `SESSAO_AGENDADA`, `LEMBRETE_SESSAO`, `AVALIACAO_PENDENTE`, `CHECKIN`, `PRAZO_PLANO`, `CICLO_ABERTO`, `RESPOSTA_OCULTADA`, `FEEDBACK_RECEBIDO`, `PLANO_PARA_CONFIRMAR` | - | sim | - | `PreferenciaNotificacao` | Lembretes não são enviados a quem os desativou (RF-040) | Não |
| `entidade` | Entidade de origem | `string` | 60* | - | sim | - | - | Nome de entidade do ER* | Não |
| `entidade_id` | Registro de origem | `uuid` | 36 | - | sim | - | Qualquer entidade | - | Não |
| `agendada_para` | Momento previsto do envio | `datetime` | data e hora | - | sim | - | - | - | Não |
| `enviada_em` | Momento do envio | `datetime` | data e hora | - | não | - | - | Maior ou igual a `agendada_para`* | Não |
| `lida` | Indica se foi lida | `bool` | verdadeiro ou falso; padrão falso* | - | sim | - | - | - | Não |

<a id="ddc-08-preferencianotificacao"></a>

### `PreferenciaNotificacao`

Lembretes que cada usuário mantém ativos (RF-040).

**Requisitos de origem:** RF-040

**Tabela 70 – Atributos de `PreferenciaNotificacao`.** Descreve cada atributo da classe.

| Atributo | Definição | Tipo | Tamanho ou domínio | Unid. | Obr. | Chave | Relacionamento | Regra de validação | Dado pessoal |
|---|---|---|---|---|---|---|---|---|---|
| `colaborador_id` | Usuário | `uuid` | 36 | - | sim | PK, FK | `Colaborador` | - | Pessoal |
| `tipo` | Tipo de notificação | `enum` | `TipoNotificacao` | - | sim | PK | - | - | Não |
| `ativa` | Indica se o usuário quer receber | `bool` | verdadeiro ou falso; padrão verdadeiro* | - | sim | - | - | Cada usuário pode desativar (RF-040) | Não |

**Tabela 71 – Enumerações do DDC-08.** Valores permitidos dos atributos do tipo `enum` do módulo.

| Enumeração ou atributo | Valores |
|---|---|
| `TipoNotificacao` | `SESSAO_AGENDADA`, `LEMBRETE_SESSAO`, `AVALIACAO_PENDENTE`, `CHECKIN`, `PRAZO_PLANO`, `CICLO_ABERTO`, `RESPOSTA_OCULTADA`, `FEEDBACK_RECEBIDO`, `PLANO_PARA_CONFIRMAR` |
| `PreferenciaNotificacao.tipo` | `TipoNotificacao` |

---

## Consistência entre o DCD e o DDC

Toda classe do DCD está no DDC do mesmo módulo, e toda classe do DDC está no DCD. A conferência foi feita por programa, que leu as classes e os atributos do arquivo `.puml` e das tabelas deste arquivo e comparou nome por nome, e também comparou o total com as 56 entidades do modelo ER e do dicionário de dados.

**Tabela 72 – Conferência DCD × DDC por módulo.** Compara o número de classes e de atributos nos dois itens.

| `mm` | Módulo | Classes no DCD | Classes no DDC | Atributos no DCD | Atributos no DDC | Resultado |
|---|---|---|---|---|---|---|
| 01 | `organizacao` | 6 | 6 | 43 | 43 | Confere |
| 02 | `competencias` | 5 | 5 | 35 | 35 | Confere |
| 03 | `feedback` | 14 | 14 | 79 | 79 | Confere |
| 04 | `avaliacao` | 9 | 9 | 54 | 54 | Confere |
| 05 | `desenvolvimento` | 10 | 10 | 63 | 63 | Confere |
| 07 | `privacidade` | 10 | 10 | 63 | 63 | Confere |
| 08 | `notificacao` | 2 | 2 | 11 | 11 | Confere |
| | **Total** | **56** | **56** | **348** | **348** | **Confere** |

---

## Decisões e observações

- **D-01 – Origem do conteúdo.** As tabelas são as do dicionário de dados 1.2, agrupadas por módulo. Se um atributo mudar, a mudança é feita no ER, no dicionário e neste arquivo, no mesmo PR.
- **D-02 – Atributos nulos por confidencialidade.** `Feedback.emissor_id`, `VersaoFeedback.criada_por` e `PlanoAcao.emissor_id` são nulos quando o feedback é confidencial (seção 10 do ER). Isso está na regra de validação de cada atributo.

---

## Referências

- ABNT. *NBR 14724: Informação e documentação – Trabalhos acadêmicos – Apresentação*. Rio de Janeiro: ABNT, 2011. Identificação de tabelas.
- LARMAN, C. *Utilizando UML e Padrões: uma introdução à análise e ao projeto orientados a objetos e ao desenvolvimento iterativo*. 3. ed. Porto Alegre: Bookman, 2007. Cap. 7 (glossário e dicionário de dados).
- BRASIL. [Lei nº 13.709, de 14 de agosto de 2018](https://www.planalto.gov.br/ccivil_03/_ato2015-2018/2018/lei/l13709.htm) – Lei Geral de Proteção de Dados Pessoais (LGPD). Arts. 5º e 6º (conceito de dado pessoal e princípios).

**Fontes internas do projeto**

- [Dicionário de dados](../../../especificacao/Dicionario_de_Dados.md) (#53), versão 1.2: seção 3.
- [Modelo de domínio e ER](../../../modelagem/modelo-dados/Modelo_Dominio_ER.md) (#52), versão 1.2.
- [DCD](DCD_Diagramas_Conceituais.md) (#99): diagramas dos mesmos módulos.
- [Diagramas de pacotes](../n2-containers/DPac_Pacotes.md) (#90): módulos e número de cada pacote.
- [Guia de padrões](../../Padroes.md) (#79).

**Uso de inteligência artificial**

- ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para gerar os diagramas DCD-01 a DCD-08 e o dicionário DDC-01 a DDC-08 a partir da issue #99, do modelo ER (#52), do dicionário de dados (#53) e do DPac (#90). Questão: Apêndice II, Seção II.12 ([Apêndice II](../../../entrega/apendices/Apendice_II_Prompts_IA.md)).

A lista consolidada do projeto está em [Referências](../../../entrega/Referencias.md).

---

## Histórico de revisões

| Versão | Data | Autor(a) | Alteração |
|---|---|---|---|
| 1.0 | 08/12/2026 | Ana Luísa Pereira dos Santos | Versão inicial: DDC-01 a DDC-05, DDC-07 e DDC-08 (issue #99) |
