# EOBD – Esquemas operacionais de banco de dados por módulo

**Projeto:** Sistema Web de Feedback e Gestão de Competências (Trilha) · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Versão:** 1.1 · **Data:** 08/12/2026 · **Issue:** #102 · **Autor(a):** Ana Luísa Pereira dos Santos · **Revisor(a):** Verônica Ribeiro Oliveira Palmeira

| Item | Descrição |
|---|---|
| Tipo e natureza | Esquema físico do banco de dados em tabelas Markdown (tabelas, colunas, tipos, chaves, índices e restrições) e scripts SQL, um item por módulo |
| Propósito | Transformar cada ECBD (DCD e DDC) em tabelas do PostgreSQL, com tipos e tamanhos, chaves primárias e estrangeiras, índices e restrições, e mostrar como o banco protege o anonimato e os dados pessoais |
| Público-alvo | Equipe de desenvolvimento (migrações do Flyway, ADR-05), autores dos DCla (#103) e dos DSeq de operações (#104), e Docente/PO |
| Uso no documento final | Seção 5 – N4 (Código) |
| Identificadores | `EOBD-01`, `EOBD-02`, `EOBD-03`, `EOBD-04`, `EOBD-05`, `EOBD-07`, `EOBD-08` e `EOBD-09` (o número é o do módulo, o mesmo do DCD; `analise` (06) não tem tabelas; `EOBD-09` só tem tabelas técnicas) |

---

## Sumário

1. [Como ler](#como-ler)
2. [Esquemas, papéis e permissões](#esquemas-papéis-e-permissões)
3. [EOBD-01 – Organização, usuários e acesso](#eobd-01--organização-usuários-e-acesso)
4. [EOBD-02 – Competências e questionários](#eobd-02--competências-e-questionários)
5. [EOBD-03 – Fatos, feedbacks e sessões](#eobd-03--fatos-feedbacks-e-sessões)
6. [EOBD-04 – Ciclos de avaliação, respostas e anonimato](#eobd-04--ciclos-de-avaliação-respostas-e-anonimato)
7. [EOBD-05 – Metas, indicadores, check-ins e planos de ação](#eobd-05--metas-indicadores-check-ins-e-planos-de-ação)
8. [EOBD-07 – LGPD, auditoria e vínculo confidencial](#eobd-07--lgpd-auditoria-e-vínculo-confidencial)
9. [EOBD-08 – Notificações, lembretes e caixa de saída](#eobd-08--notificações-lembretes-e-caixa-de-saída)
10. [EOBD-09 – Tabelas técnicas](#eobd-09--tabelas-técnicas)
11. [Tratamento físico do anonimato e dos dados pessoais](#tratamento-físico-do-anonimato-e-dos-dados-pessoais)
12. [Acréscimos ao modelo](#acréscimos-ao-modelo)
13. [Scripts SQL e verificação](#scripts-sql-e-verificação)
14. [Decisões e observações](#decisões-e-observações)
15. [Atendimento aos itens da issue](#atendimento-aos-itens-da-issue)
16. [Referências](#referências)
17. [Histórico de revisões](#histórico-de-revisões)

---

## Como ler

O EOBD parte do ECBD (#99): cada classe do [DDC](../n3-componentes/DDC_Dicionarios_de_Classes.md) vira uma tabela do PostgreSQL 17 ([ADR-05](../../Decisoes_Arquiteturais.md)), com os mesmos atributos na mesma ordem. O EOBD acrescenta o que só existe no banco: tipos físicos, chaves estrangeiras, índices, restrições e as tabelas técnicas. A definição de cada atributo está no DDC e não se repete aqui.

**Tabela 1 – Convenções do EOBD.** Mostra como o modelo lógico foi traduzido para o PostgreSQL.

| Assunto | Convenção |
|---|---|
| Nome da tabela | O nome da classe em `snake_case`, no singular (`CheckIn` vira `check_in`), dentro do esquema do módulo (`trilha`, `confidencial` ou `auditoria`) |
| Nome das restrições | `pk_<tabela>`, `uk_<tabela>_<colunas>`, `fk_<tabela>_<coluna>`, `ck_<tabela>_<assunto>` e `ix_<tabela>_<colunas>` |
| `uuid` | `uuid`, com valor padrão `gen_random_uuid()` (versão 4, aleatório) nas chaves `id`. Chaves aleatórias evitam que a ordem dos registros revele a ordem de gravação (ADR-05, ADR-10) |
| `string` | `varchar(n)`, com o `n` do dicionário |
| `text` | `text`, com `CHECK (char_length(coluna) <= n)` quando o dicionário dá o limite |
| `enum` | `varchar(40)` com `CHECK (coluna IN (...))` (ADR-05). O tamanho 40 cobre o maior valor, com 32 caracteres |
| `int` | `integer`, com `CHECK` quando o dicionário dá o intervalo |
| `decimal` | `numeric(12,3)` |
| `bool` | `boolean` |
| `date` | `date` |
| `datetime` | `timestamptz` (ADR-05) |
| Campo cifrado | `bytea`, cifrado pela aplicação com AES-256-GCM (ADR-11) |
| Obrigatório | `NOT NULL`. Quando o dicionário marca "sim*" ou "não*", o asterisco indica valor proposto pelo próprio dicionário, e o EOBD o segue |
| Chave estrangeira | Sempre existe no banco, mesmo entre módulos (regra 3 do [DPac](../n2-containers/DPac_Pacotes.md): a referência entre módulos é só por `uuid` no código, mas a integridade é do banco). Todas ficam no script `V010` |
| Exclusão em cascata | Só nas ligações de composição (a parte não existe sem o todo, como `item_resposta` e `resposta_avaliacao`). Nas demais, `ON DELETE RESTRICT` |
| Dado pessoal | Última coluna das tabelas de colunas, com a classificação do dicionário (seção 4.1): `Não`, `Pessoal`, `Pessoal (R)` ou `Pessoal (C)` |

---

## Esquemas, papéis e permissões

O banco tem três esquemas e dois papéis de aplicação, como decide o ADR-05. Os papéis não têm login nos scripts: o login e a senha de cada um são criados na implantação e ficam no cofre de segredos (ADR-11).

**Tabela 2 – Esquemas e permissões.** Mostra o que cada papel pode fazer em cada esquema, e quais tabelas ficam em cada um.

| Esquema | Tabelas | Papel | Permissões aplicadas (script `V012`) |
|---|---|---|---|
| `trilha` | 60 tabelas: as 54 entidades do domínio que não são as duas abaixo, mais as tabelas técnicas e os acréscimos | `app` | `SELECT`, `INSERT`, `UPDATE` e `DELETE` |
| `confidencial` | `vinculo_confidencial` | `app_confidencial` | `SELECT` e `INSERT`. O papel `app` não tem nenhum privilégio no esquema |
| `auditoria` | `registro_auditoria` | `app` | `SELECT` e `INSERT`. `UPDATE`, `DELETE` e `TRUNCATE` revogados, e uma *trigger* bloqueia também o dono das tabelas |

Os módulos usam os esquemas assim ([DPac](../n2-containers/DPac_Pacotes.md), Tabela 6): `privacidade` guarda `registro_auditoria` em `auditoria` e `vinculo_confidencial` em `confidencial`, e o resto de `privacidade` fica em `trilha`, junto com os outros módulos.

---

## EOBD-01 – Organização, usuários e acesso

| Campo | Valor |
|---|---|
| Identificador | `EOBD-01` |
| Título | Esquema operacional – Organização, usuários e acesso |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Definir as 8 tabelas do módulo `organizacao`, com tipos, chaves, índices e restrições (2 delas são acréscimos físicos, sem classe no ECBD) |
| Público-alvo | Equipe de desenvolvimento e autores dos DCla (#103) |
| Autor(a) | Ana Luísa Pereira dos Santos |
| Revisor(a) | Verônica Ribeiro Oliveira Palmeira |
| Referências | DCD-01; DDC-01; DPac-02; ADR-05; ADR-07; ADR-11; RF-001, RF-002, RF-003, RF-048, RF-053, RF-064, RF-065, RN-005, RN-010, RN-011, RN-013, RN-016, RNF-001, RNF-006 |
| Fonte | [DDC-01](../n3-componentes/DDC_Dicionarios_de_Classes.md) e [Decisões arquiteturais](../../Decisoes_Arquiteturais.md) |
| Script | [`V002__organizacao.sql`](../../eobd/V002__organizacao.sql) |
| Versão | 1.1 (08/12/2026) |

### Descrição

O módulo `organizacao` tem 8 tabelas no esquema `trilha`: `colaborador`, `perfil_colaborador`, `cargo`, `equipe`, `importacao_cadastro`, `configuracao_organizacao`, `codigo_recuperacao`, `token_redefinicao_senha`.

Acréscimos físicos, sem classe no ECBD: `codigo_recuperacao`, `token_redefinicao_senha`. Eles atendem decisões arquiteturais e estão na seção [Acréscimos ao modelo](#acréscimos-ao-modelo).

**Tabela 3 – Tabelas do EOBD-01.** Lista as tabelas do módulo, a classe de origem e o número de colunas.

| Tabela | Classe de origem | Colunas | O que guarda |
|---|---|---|---|
| [`trilha.colaborador`](#eobd-01-colaborador) | [`Colaborador`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-01-colaborador) | 16 | Pessoa da organização cadastrada no sistema (RF-001) |
| [`trilha.perfil_colaborador`](#eobd-01-perfil-colaborador) | [`PerfilColaborador`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-01-perfilcolaborador) | 3 | Perfis de acesso de cada colaborador |
| [`trilha.cargo`](#eobd-01-cargo) | [`Cargo`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-01-cargo) | 4 | Função formal ocupada pelo colaborador (RF-001) |
| [`trilha.equipe`](#eobd-01-equipe) | [`Equipe`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-01-equipe) | 5 | Grupo de colaboradores sob um gestor |
| [`trilha.importacao_cadastro`](#eobd-01-importacao-cadastro) | [`ImportacaoCadastro`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-01-importacaocadastro) | 7 | Registro de cada importação de cadastro por planilha (RF-002) |
| [`trilha.configuracao_organizacao`](#eobd-01-configuracao-organizacao) | [`ConfiguracaoOrganizacao`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-01-configuracaoorganizacao) | 9 | Configurações gerais |
| [`trilha.codigo_recuperacao`](#eobd-01-codigo-recuperacao) | Acréscimo físico | 5 | Códigos de recuperação do segundo fator, de uso único, guardados só como hash (ADR-07, item 2) |
| [`trilha.token_redefinicao_senha`](#eobd-01-token-redefinicao-senha) | Acréscimo físico | 6 | Link de uso único para redefinir a senha, válido por 1 hora (ADR-07, item 4) |

<a id="eobd-01-colaborador"></a>

### `trilha.colaborador`

**Tabela 4 – Colunas de `trilha.colaborador`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Pessoal |
| `matricula` | `varchar(30)` | não | - | UK | - | Pessoal |
| `nome` | `varchar(150)` | não | - | - | - | Pessoal |
| `email` | `varchar(254)` | não | - | UK | - | Pessoal |
| `senha_hash` | `varchar(255)` | não | - | - | Hash Argon2id (ADR-07) | Pessoal |
| `dois_fatores_ativo` | `boolean` | não | - | - | - | Não |
| `totp_segredo_cifrado` | `bytea` | sim | - | - | Segredo do autenticador TOTP, cifrado na aplicação (AES-256-GCM, chave K_dados). Nulo enquanto o autenticador não foi cadastrado (ADR-07); Cifrado na aplicação com AES-256-GCM (K_dados) | Pessoal (R) |
| `falhas_login_consecutivas` | `integer` | não | - | - | De 0 a 100 | Não |
| `login_bloqueado_ate` | `timestamptz` | sim | - | - | - | Não |
| `data_nascimento` | `date` | não | - | - | - | Pessoal |
| `data_admissao` | `date` | não | - | - | - | Pessoal |
| `data_desligamento` | `date` | sim | - | - | - | Pessoal |
| `situacao` | `varchar(40)` | não | - | - | Valores: `ATIVO`, `AFASTADO`, `DESLIGADO`, `ANONIMIZADO` | Pessoal |
| `cargo_id` | `uuid` | não | - | FK → `trilha.cargo` | - | Pessoal |
| `equipe_id` | `uuid` | não | - | FK → `trilha.equipe` | - | Pessoal |
| `gestor_id` | `uuid` | sim | - | FK → `trilha.colaborador` | - | Pessoal |

**Restrições da tabela `colaborador`:**

- `ck_colaborador_gestor_proprio`: Ninguém é gestor de si mesmo. `CHECK (gestor_id IS NULL OR gestor_id <> id)`
- `ck_colaborador_email_minusculo`: E-mail guardado em minúsculas, para a unicidade valer sem distinguir caixa. `CHECK (email = lower(email))`
- `ck_colaborador_datas_vinculo`: Desligamento depois da admissão. `CHECK (data_desligamento IS NULL OR data_desligamento >= data_admissao)`
- `ck_colaborador_desligado`: Desligado tem data de desligamento. `CHECK (situacao <> 'DESLIGADO' OR data_desligamento IS NOT NULL)`

<a id="eobd-01-perfil-colaborador"></a>

### `trilha.perfil_colaborador`

**Tabela 5 – Colunas de `trilha.perfil_colaborador`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `colaborador_id` | `uuid` | não | - | PK, FK → `trilha.colaborador` | - | Pessoal |
| `perfil` | `varchar(40)` | não | - | PK | Valores: `COLABORADOR`, `GESTOR`, `RH`, `ADMINISTRADOR`, `DIRETORIA`, `ENCARREGADO` | Pessoal |
| `concedido_em` | `date` | não | - | - | - | Pessoal |

<a id="eobd-01-cargo"></a>

### `trilha.cargo`

**Tabela 6 – Colunas de `trilha.cargo`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `nome` | `varchar(100)` | não | - | UK | - | Não |
| `descricao` | `text` | sim | - | - | No máximo 2.000 caracteres | Não |
| `ativo` | `boolean` | não | - | - | - | Não |

<a id="eobd-01-equipe"></a>

### `trilha.equipe`

**Tabela 7 – Colunas de `trilha.equipe`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `nome` | `varchar(100)` | não | - | - | - | Não |
| `gestor_id` | `uuid` | não | - | FK → `trilha.colaborador` | - | Pessoal |
| `equipe_superior_id` | `uuid` | sim | - | FK → `trilha.equipe` | - | Não |
| `ativa` | `boolean` | não | - | - | - | Não |

**Restrições da tabela `equipe`:**

- `uk_equipe_nome_superior`: Nome único dentro da mesma equipe superior (valores nulos contam como iguais). `UNIQUE (nome, equipe_superior_id)`
- `ck_equipe_superior_propria`: Equipe não é superior de si mesma. `CHECK (equipe_superior_id IS NULL OR equipe_superior_id <> id)`

<a id="eobd-01-importacao-cadastro"></a>

### `trilha.importacao_cadastro`

**Tabela 8 – Colunas de `trilha.importacao_cadastro`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `executada_por` | `uuid` | não | - | FK → `trilha.colaborador` | - | Pessoal |
| `data_hora` | `timestamptz` | não | - | - | - | Não |
| `arquivo` | `varchar(255)` | não | - | - | - | Não |
| `linhas_importadas` | `integer` | não | - | - | Maior ou igual a zero | Não |
| `linhas_com_erro` | `integer` | não | - | - | Maior ou igual a zero | Não |
| `log_erros` | `text` | sim | - | - | - | Pessoal |

<a id="eobd-01-configuracao-organizacao"></a>

### `trilha.configuracao_organizacao`

**Tabela 9 – Colunas de `trilha.configuracao_organizacao`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `integer` | não | - | PK | - | Não |
| `nome_organizacao` | `varchar(150)` | não | - | - | - | Não |
| `min_respondentes` | `integer` | não | `3` | - | Maior ou igual a 3 (RN-005) | Não |
| `retencao_pos_desligamento_meses` | `integer` | não | `60` | - | Maior ou igual a 1 | Não |
| `aviso_privacidade` | `text` | não | - | - | No máximo 20.000 caracteres | Não |
| `encarregado_nome` | `varchar(150)` | não | - | - | - | Pessoal |
| `encarregado_contato` | `varchar(254)` | não | - | - | - | Pessoal |
| `url_canal_denuncia` | `varchar(2048)` | sim | - | - | - | Não |
| `declaracao_acessibilidade` | `text` | não | - | - | No máximo 20.000 caracteres | Não |

**Restrições da tabela `configuracao_organizacao`:**

- `ck_configuracao_organizacao_linha_unica`: Uma única linha (RN-010, decisão M-06). `CHECK (id = 1)`

<a id="eobd-01-codigo-recuperacao"></a>

### `trilha.codigo_recuperacao`

Códigos de recuperação do segundo fator, de uso único, guardados só como hash (ADR-07, item 2). São 10 por cadastro do autenticador.

**Tabela 10 – Colunas de `trilha.codigo_recuperacao`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | Identificador do código | Não |
| `colaborador_id` | `uuid` | não | - | FK → `trilha.colaborador` | Colaborador dono do código | Pessoal |
| `codigo_hash` | `varchar(255)` | não | - | - | Hash Argon2id do código (ADR-07, ADR-11); o código em claro nunca é guardado; Só o hash é guardado | Não |
| `criado_em` | `timestamptz` | não | `now()` | - | Momento da geração | Não |
| `usado_em` | `timestamptz` | sim | - | - | Momento do uso. Preenchido uma única vez; o código usado não vale mais | Não |

<a id="eobd-01-token-redefinicao-senha"></a>

### `trilha.token_redefinicao_senha`

Link de uso único para redefinir a senha, válido por 1 hora (ADR-07, item 4). Guarda só o hash do token enviado por e-mail.

**Tabela 11 – Colunas de `trilha.token_redefinicao_senha`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | Identificador do pedido | Não |
| `colaborador_id` | `uuid` | não | - | FK → `trilha.colaborador` | Colaborador que pediu a redefinição | Pessoal |
| `token_hash` | `varchar(64)` | não | - | - | SHA-256 do token (hexadecimal) enviado no link; o token em claro nunca é guardado; Só o hash é guardado | Não |
| `criado_em` | `timestamptz` | não | `now()` | - | Momento do pedido | Não |
| `expira_em` | `timestamptz` | não | - | - | Criado em mais 1 hora (ADR-07) | Não |
| `usado_em` | `timestamptz` | sim | - | - | Momento do uso; depois dele o link não vale mais | Não |

**Restrições da tabela `token_redefinicao_senha`:**

- `uk_token_redefinicao_senha_hash`: Um token por pedido. `UNIQUE (token_hash)`
- `ck_token_redefinicao_senha_hash`: SHA-256 em hexadecimal minúsculo. `CHECK (token_hash ~ '^[0-9a-f]{64}$')`
- `ck_token_redefinicao_senha_validade`: Expira depois de criado. `CHECK (expira_em > criado_em)`

**Tabela 12 – Chaves estrangeiras do EOBD-01.** Todas ficam no script `V010`. As que apontam para outro módulo estão marcadas.

| Constraint | Coluna | Referencia | Ao excluir o registro pai | Outro módulo |
|---|---|---|---|---|
| `fk_colaborador_cargo_id` | `colaborador.cargo_id` | `trilha.cargo (id)` | RESTRICT | - |
| `fk_colaborador_equipe_id` (adiável) | `colaborador.equipe_id` | `trilha.equipe (id)` | NO ACTION | - |
| `fk_colaborador_gestor_id` | `colaborador.gestor_id` | `trilha.colaborador (id)` | RESTRICT | - |
| `fk_perfil_colaborador_colaborador_id` | `perfil_colaborador.colaborador_id` | `trilha.colaborador (id)` | CASCADE | - |
| `fk_equipe_gestor_id` (adiável) | `equipe.gestor_id` | `trilha.colaborador (id)` | NO ACTION | - |
| `fk_equipe_equipe_superior_id` | `equipe.equipe_superior_id` | `trilha.equipe (id)` | RESTRICT | - |
| `fk_importacao_cadastro_executada_por` | `importacao_cadastro.executada_por` | `trilha.colaborador (id)` | RESTRICT | - |
| `fk_codigo_recuperacao_colaborador_id` | `codigo_recuperacao.colaborador_id` | `trilha.colaborador (id)` | CASCADE | - |
| `fk_token_redefinicao_senha_colaborador_id` | `token_redefinicao_senha.colaborador_id` | `trilha.colaborador (id)` | CASCADE | - |

**Tabela 13 – Índices do EOBD-01.** Além dos índices das chaves primárias e das restrições `UNIQUE`. As colunas de chave estrangeira recebem índice porque o PostgreSQL não o cria sozinho.

| Índice | Tabela | Colunas | Condição | Para que serve |
|---|---|---|---|---|
| `ix_colaborador_situacao` | `colaborador` | `situacao` | - | Filtros por situação e rotina de retenção após o desligamento |
| `ix_colaborador_cargo_id` | `colaborador` | `cargo_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_colaborador_equipe_id` | `colaborador` | `equipe_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_colaborador_gestor_id` | `colaborador` | `gestor_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_equipe_gestor_id` | `equipe` | `gestor_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_equipe_equipe_superior_id` | `equipe` | `equipe_superior_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_importacao_cadastro_executada_por` | `importacao_cadastro` | `executada_por` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_codigo_recuperacao_colaborador_id` | `codigo_recuperacao` | `colaborador_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_token_redefinicao_senha_colaborador_id` | `token_redefinicao_senha` | `colaborador_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |

---

## EOBD-02 – Competências e questionários

| Campo | Valor |
|---|---|
| Identificador | `EOBD-02` |
| Título | Esquema operacional – Competências e questionários |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Definir as 5 tabelas do módulo `competencias`, com tipos, chaves, índices e restrições |
| Público-alvo | Equipe de desenvolvimento e autores dos DCla (#103) |
| Autor(a) | Ana Luísa Pereira dos Santos |
| Revisor(a) | Verônica Ribeiro Oliveira Palmeira |
| Referências | DCD-02; DDC-02; DPac-02; ADR-05; RF-005, RF-006, RF-007, RF-008, RF-009, RF-010, RN-001, RN-014, RNF-026 |
| Fonte | [DDC-02](../n3-componentes/DDC_Dicionarios_de_Classes.md) e [Decisões arquiteturais](../../Decisoes_Arquiteturais.md) |
| Script | [`V003__competencias.sql`](../../eobd/V003__competencias.sql) |
| Versão | 1.1 (08/12/2026) |

### Descrição

O módulo `competencias` tem 5 tabelas no esquema `trilha`: `competencia`, `cargo_competencia`, `competencia_atribuida`, `questionario`, `pergunta`.

**Tabela 14 – Tabelas do EOBD-02.** Lista as tabelas do módulo, a classe de origem e o número de colunas.

| Tabela | Classe de origem | Colunas | O que guarda |
|---|---|---|---|
| [`trilha.competencia`](#eobd-02-competencia) | [`Competencia`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-02-competencia) | 4 | Comportamentos observáveis esperados pela organização (RF-005) |
| [`trilha.cargo_competencia`](#eobd-02-cargo-competencia) | [`CargoCompetencia`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-02-cargocompetencia) | 3 | Competências fixas de cada cargo (RF-005) |
| [`trilha.competencia_atribuida`](#eobd-02-competencia-atribuida) | [`CompetenciaAtribuida`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-02-competenciaatribuida) | 7 | Competência específica atribuída pelo gestor a um colaborador, além das fixas do cargo (RF-006) |
| [`trilha.questionario`](#eobd-02-questionario) | [`Questionario`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-02-questionario) | 9 | Conjunto de perguntas reutilizável (RF-007, RF-008) |
| [`trilha.pergunta`](#eobd-02-pergunta) | [`Pergunta`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-02-pergunta) | 12 | Item de um questionário (RF-007 a RF-009) |

<a id="eobd-02-competencia"></a>

### `trilha.competencia`

**Tabela 15 – Colunas de `trilha.competencia`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `nome` | `varchar(100)` | não | - | UK | - | Não |
| `descricao` | `text` | não | - | - | No máximo 2.000 caracteres | Não |
| `ativa` | `boolean` | não | - | - | - | Não |

<a id="eobd-02-cargo-competencia"></a>

### `trilha.cargo_competencia`

**Tabela 16 – Colunas de `trilha.cargo_competencia`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `cargo_id` | `uuid` | não | - | PK, FK → `trilha.cargo` | - | Não |
| `competencia_id` | `uuid` | não | - | PK, FK → `trilha.competencia` | - | Não |
| `peso` | `numeric(12,3)` | sim | - | - | Maior ou igual a zero | Não |

<a id="eobd-02-competencia-atribuida"></a>

### `trilha.competencia_atribuida`

**Tabela 17 – Colunas de `trilha.competencia_atribuida`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `colaborador_id` | `uuid` | não | - | FK → `trilha.colaborador` | - | Pessoal |
| `competencia_id` | `uuid` | não | - | FK → `trilha.competencia` | - | Não |
| `atribuida_por` | `uuid` | não | - | FK → `trilha.colaborador` | - | Pessoal |
| `data_inicio` | `date` | não | - | - | - | Não |
| `data_fim` | `date` | sim | - | - | - | Não |
| `justificativa` | `text` | sim | - | - | No máximo 1.000 caracteres | Pessoal (R) |

**Restrições da tabela `competencia_atribuida`:**

- `ck_competencia_atribuida_periodo`: Fim depois do início. `CHECK (data_fim IS NULL OR data_fim >= data_inicio)`

<a id="eobd-02-questionario"></a>

### `trilha.questionario`

**Tabela 18 – Colunas de `trilha.questionario`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `titulo` | `varchar(150)` | não | - | - | - | Não |
| `descricao` | `text` | sim | - | - | No máximo 2.000 caracteres | Não |
| `eh_modelo` | `boolean` | não | - | - | - | Não |
| `eh_padrao_organizacao` | `boolean` | não | - | - | - | Não |
| `versao` | `integer` | não | - | - | Maior ou igual a 1 | Não |
| `questionario_origem_id` | `uuid` | sim | - | FK → `trilha.questionario` | - | Não |
| `criado_por` | `uuid` | não | - | FK → `trilha.colaborador` | - | Pessoal |
| `criado_em` | `timestamptz` | não | - | - | - | Não |

**Restrições da tabela `questionario`:**

- `ck_questionario_origem_propria`: Questionário não é cópia de si mesmo. `CHECK (questionario_origem_id IS NULL OR questionario_origem_id <> id)`

<a id="eobd-02-pergunta"></a>

### `trilha.pergunta`

**Tabela 19 – Colunas de `trilha.pergunta`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `questionario_id` | `uuid` | não | - | FK → `trilha.questionario` | - | Não |
| `competencia_id` | `uuid` | sim | - | FK → `trilha.competencia` | - | Não |
| `cargo_id` | `uuid` | sim | - | FK → `trilha.cargo` | - | Não |
| `colaborador_alvo_id` | `uuid` | sim | - | FK → `trilha.colaborador` | - | Pessoal |
| `enunciado` | `text` | não | - | - | No máximo 1.000 caracteres | Não |
| `tipo_resposta` | `varchar(40)` | não | - | - | Valores: `ESCALA_ORDINAL`, `NUMERICO`, `ATINGIDO_NAO_ATINGIDO`, `TEXTO_LIVRE` | Não |
| `escala_min` | `integer` | sim | - | - | - | Não |
| `escala_max` | `integer` | sim | - | - | - | Não |
| `peso` | `numeric(12,3)` | sim | - | - | Maior ou igual a zero | Não |
| `ordem` | `integer` | não | - | - | Maior ou igual a 1 | Não |
| `obrigatoria` | `boolean` | não | - | - | - | Não |

**Restrições da tabela `pergunta`:**

- `uk_pergunta_ordem`: Ordem única dentro do questionário. `UNIQUE (questionario_id, ordem)`
- `ck_pergunta_escala`: Mínimo menor que o máximo da escala. `CHECK (escala_min IS NULL OR escala_max IS NULL OR escala_min < escala_max)`
- `ck_pergunta_escala_ordinal`: Escala ordinal exige mínimo e máximo. `CHECK (tipo_resposta <> 'ESCALA_ORDINAL' OR (escala_min IS NOT NULL AND escala_max IS NOT NULL))`

**Tabela 20 – Chaves estrangeiras do EOBD-02.** Todas ficam no script `V010`. As que apontam para outro módulo estão marcadas.

| Constraint | Coluna | Referencia | Ao excluir o registro pai | Outro módulo |
|---|---|---|---|---|
| `fk_cargo_competencia_cargo_id` | `cargo_competencia.cargo_id` | `trilha.cargo (id)` | RESTRICT | EOBD-01 |
| `fk_cargo_competencia_competencia_id` | `cargo_competencia.competencia_id` | `trilha.competencia (id)` | RESTRICT | - |
| `fk_competencia_atribuida_colaborador_id` | `competencia_atribuida.colaborador_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_competencia_atribuida_competencia_id` | `competencia_atribuida.competencia_id` | `trilha.competencia (id)` | RESTRICT | - |
| `fk_competencia_atribuida_atribuida_por` | `competencia_atribuida.atribuida_por` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_questionario_questionario_origem_id` | `questionario.questionario_origem_id` | `trilha.questionario (id)` | RESTRICT | - |
| `fk_questionario_criado_por` | `questionario.criado_por` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_pergunta_questionario_id` | `pergunta.questionario_id` | `trilha.questionario (id)` | CASCADE | - |
| `fk_pergunta_competencia_id` | `pergunta.competencia_id` | `trilha.competencia (id)` | RESTRICT | - |
| `fk_pergunta_cargo_id` | `pergunta.cargo_id` | `trilha.cargo (id)` | RESTRICT | EOBD-01 |
| `fk_pergunta_colaborador_alvo_id` | `pergunta.colaborador_alvo_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |

**Tabela 21 – Índices do EOBD-02.** Além dos índices das chaves primárias e das restrições `UNIQUE`. As colunas de chave estrangeira recebem índice porque o PostgreSQL não o cria sozinho.

| Índice | Tabela | Colunas | Condição | Para que serve |
|---|---|---|---|---|
| `ix_cargo_competencia_competencia_id` | `cargo_competencia` | `competencia_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_competencia_atribuida_colaborador_id` | `competencia_atribuida` | `colaborador_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_competencia_atribuida_competencia_id` | `competencia_atribuida` | `competencia_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_competencia_atribuida_atribuida_por` | `competencia_atribuida` | `atribuida_por` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_questionario_questionario_origem_id` | `questionario` | `questionario_origem_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_questionario_criado_por` | `questionario` | `criado_por` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_pergunta_competencia_id` | `pergunta` | `competencia_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_pergunta_cargo_id` | `pergunta` | `cargo_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_pergunta_colaborador_alvo_id` | `pergunta` | `colaborador_alvo_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |

---

## EOBD-03 – Fatos, feedbacks e sessões

| Campo | Valor |
|---|---|
| Identificador | `EOBD-03` |
| Título | Esquema operacional – Fatos, feedbacks e sessões |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Definir as 14 tabelas do módulo `feedback`, com tipos, chaves, índices e restrições |
| Público-alvo | Equipe de desenvolvimento e autores dos DCla (#103) |
| Autor(a) | Ana Luísa Pereira dos Santos |
| Revisor(a) | Verônica Ribeiro Oliveira Palmeira |
| Referências | DCD-03; DDC-03; DPac-02; ADR-05; RF-010, RF-011, RF-012, RF-013, RF-014, RF-015, RF-016, RF-020, RF-021, RF-031, RF-034, RF-037, RF-038, RF-039, RF-048, RN-001, RN-002, RN-003, RN-004, RNF-002, RNF-024 |
| Fonte | [DDC-03](../n3-componentes/DDC_Dicionarios_de_Classes.md) e [Decisões arquiteturais](../../Decisoes_Arquiteturais.md) |
| Script | [`V004__feedback.sql`](../../eobd/V004__feedback.sql) |
| Versão | 1.1 (08/12/2026) |

### Descrição

O módulo `feedback` tem 14 tabelas no esquema `trilha`: `fato`, `feedback`, `versao_feedback`, `feedback_fato`, `feedback_competencia`, `membro_feedback_equipe`, `destinatario_visibilidade`, `disponibilidade_agenda`, `termo_ofensivo`, `replica`, `solicitacao_feedback`, `destinatario_solicitacao`, `sessao_feedback`, `participante_sessao`.

**Tabela 22 – Tabelas do EOBD-03.** Lista as tabelas do módulo, a classe de origem e o número de colunas.

| Tabela | Classe de origem | Colunas | O que guarda |
|---|---|---|---|
| [`trilha.fato`](#eobd-03-fato) | [`Fato`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-03-fato) | 10 | Comportamento ou resultado observado, que fundamenta um feedback (RF-011, RF-012) |
| [`trilha.feedback`](#eobd-03-feedback) | [`Feedback`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-03-feedback) | 17 | Cabeçalho do feedback |
| [`trilha.versao_feedback`](#eobd-03-versao-feedback) | [`VersaoFeedback`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-03-versaofeedback) | 12 | Conteúdo do feedback |
| [`trilha.feedback_fato`](#eobd-03-feedback-fato) | [`FeedbackFato`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-03-feedbackfato) | 2 | Fatos que embasam cada feedback (RN-002) |
| [`trilha.feedback_competencia`](#eobd-03-feedback-competencia) | [`FeedbackCompetencia`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-03-feedbackcompetencia) | 2 | Competências tratadas em cada feedback (RF-021) |
| [`trilha.membro_feedback_equipe`](#eobd-03-membro-feedback-equipe) | [`MembroFeedbackEquipe`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-03-membrofeedbackequipe) | 2 | Membros da equipe na data de um feedback em grupo (decisão M-09) |
| [`trilha.destinatario_visibilidade`](#eobd-03-destinatario-visibilidade) | [`DestinatarioVisibilidade`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-03-destinatariovisibilidade) | 3 | Pessoas a quem o emissor ampliou a visibilidade de um feedback (RNF-002) |
| [`trilha.disponibilidade_agenda`](#eobd-03-disponibilidade-agenda) | [`DisponibilidadeAgenda`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-03-disponibilidadeagenda) | 4 | Horários livres informados pelo colaborador, usados para sugerir o horário da sessão (RF-038) |
| [`trilha.termo_ofensivo`](#eobd-03-termo-ofensivo) | [`TermoOfensivo`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-03-termoofensivo) | 4 | Lista de termos que o sistema sinaliza ao emissor antes do envio (RNF-024, decisão DS-13) |
| [`trilha.replica`](#eobd-03-replica) | [`Replica`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-03-replica) | 5 | Manifestação do receptor sobre um feedback (RF-020) |
| [`trilha.solicitacao_feedback`](#eobd-03-solicitacao-feedback) | [`SolicitacaoFeedback`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-03-solicitacaofeedback) | 5 | Pedido de feedback fora do ciclo formal (RF-031) |
| [`trilha.destinatario_solicitacao`](#eobd-03-destinatario-solicitacao) | [`DestinatarioSolicitacao`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-03-destinatariosolicitacao) | 3 | Colegas a quem a solicitação foi enviada |
| [`trilha.sessao_feedback`](#eobd-03-sessao-feedback) | [`SessaoFeedback`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-03-sessaofeedback) | 7 | Sessão de feedback agendada (RF-037 a RF-039) |
| [`trilha.participante_sessao`](#eobd-03-participante-sessao) | [`ParticipanteSessao`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-03-participantesessao) | 3 | Participantes de cada sessão e suas anotações privadas (RF-039) |

<a id="eobd-03-fato"></a>

### `trilha.fato`

**Tabela 23 – Colunas de `trilha.fato`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `autor_id` | `uuid` | não | - | FK → `trilha.colaborador` | - | Pessoal |
| `observado_id` | `uuid` | sim | - | FK → `trilha.colaborador` | - | Pessoal |
| `observado_equipe_id` | `uuid` | sim | - | FK → `trilha.equipe` | - | Não |
| `data_ocorrencia` | `date` | não | - | - | - | Pessoal |
| `descricao` | `text` | não | - | - | No máximo 2.000 caracteres | Pessoal (R) |
| `eh_relato` | `boolean` | não | - | - | - | Não |
| `relator_id` | `uuid` | sim | - | FK → `trilha.colaborador` | - | Pessoal (C) |
| `confirmado_pelo_autor` | `boolean` | não | `false` | - | - | Não |
| `registrado_em` | `timestamptz` | não | - | - | - | Não |

**Restrições da tabela `fato`:**

- `ck_fato_observado`: Exatamente um entre colaborador e equipe observados. `CHECK (num_nonnulls(observado_id, observado_equipe_id) = 1)`
- `ck_fato_relato`: Relato tem relator (guardado só para quem a regra permite ver). `CHECK (NOT eh_relato OR relator_id IS NOT NULL)`

<a id="eobd-03-feedback"></a>

### `trilha.feedback`

**Tabela 24 – Colunas de `trilha.feedback`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `emissor_id` | `uuid` | sim | - | FK → `trilha.colaborador` | - | Pessoal |
| `receptor_colaborador_id` | `uuid` | sim | - | FK → `trilha.colaborador` | - | Pessoal |
| `receptor_equipe_id` | `uuid` | sim | - | FK → `trilha.equipe` | - | Não |
| `tipo` | `varchar(40)` | não | - | - | Valores: `POSITIVO`, `CONSTRUTIVO` | Pessoal |
| `modalidade` | `varchar(40)` | não | - | - | Valores: `FORMAL`, `INFORMAL` | Não |
| `direcao` | `varchar(40)` | não | - | - | Valores: `GESTOR_COLABORADOR`, `ASCENDENTE`, `PARES`, `EQUIPE`, `AUTOAVALIACAO`, `OUTRA_AREA` | Não |
| `peso` | `numeric(12,3)` | sim | - | - | Maior ou igual a zero | Não |
| `modo_identificacao` | `varchar(40)` | não | - | - | Valores: `IDENTIFICADO`, `CONFIDENCIAL`, `ANONIMO` | Não |
| `visibilidade` | `varchar(40)` | não | `'PUBLICO_MINIMO'` | - | Valores: `PUBLICO_MINIMO`, `AMPLIADA` | Não |
| `ciclo_id` | `uuid` | sim | - | FK → `trilha.ciclo_avaliacao` | - | Não |
| `solicitacao_id` | `uuid` | sim | - | FK → `trilha.solicitacao_feedback` | - | Não |
| `data_feedback` | `date` | não | - | - | - | Não |
| `postura_receptor` | `varchar(40)` | sim | - | - | Valores: `COLABORATIVA`, `REATIVA` | Pessoal |
| `agregou_valor` | `boolean` | sim | - | - | - | Pessoal |
| `status` | `varchar(40)` | não | - | - | Valores: `RASCUNHO`, `ENVIADO` | Não |
| `enviado_em` | `timestamptz` | sim | - | - | - | Não |

**Restrições da tabela `feedback`:**

- `ck_feedback_receptor`: Exatamente um entre colaborador e equipe receptores. `CHECK (num_nonnulls(receptor_colaborador_id, receptor_equipe_id) = 1)`
- `ck_feedback_ciclo_formal`: Ciclo só no feedback formal, e obrigatório nele. `CHECK ((modalidade = 'FORMAL') = (ciclo_id IS NOT NULL))`

<a id="eobd-03-versao-feedback"></a>

### `trilha.versao_feedback`

**Tabela 25 – Colunas de `trilha.versao_feedback`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `feedback_id` | `uuid` | não | - | FK → `trilha.feedback` | - | Não |
| `numero` | `integer` | não | - | - | Maior ou igual a 1 | Não |
| `descricao` | `text` | não | - | - | No máximo 4.000 caracteres | Pessoal (R) |
| `acao_comportamento` | `text` | sim | - | - | No máximo 2.000 caracteres | Pessoal (R) |
| `resultados` | `text` | sim | - | - | No máximo 2.000 caracteres | Pessoal (R) |
| `repercussao` | `text` | sim | - | - | No máximo 2.000 caracteres | Pessoal (R) |
| `aspecto_positivo` | `text` | sim | - | - | No máximo 2.000 caracteres | Pessoal (R) |
| `problema` | `text` | sim | - | - | No máximo 2.000 caracteres | Pessoal (R) |
| `reflexao` | `text` | sim | - | - | No máximo 2.000 caracteres | Pessoal (R) |
| `criada_em` | `timestamptz` | não | - | - | - | Não |
| `criada_por` | `uuid` | sim | - | FK → `trilha.colaborador` | - | Pessoal |

**Restrições da tabela `versao_feedback`:**

- `uk_versao_feedback_numero`: Número único por feedback. `UNIQUE (feedback_id, numero)`

<a id="eobd-03-feedback-fato"></a>

### `trilha.feedback_fato`

**Tabela 26 – Colunas de `trilha.feedback_fato`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `feedback_id` | `uuid` | não | - | PK, FK → `trilha.feedback` | - | Não |
| `fato_id` | `uuid` | não | - | PK, FK → `trilha.fato` | - | Não |

<a id="eobd-03-feedback-competencia"></a>

### `trilha.feedback_competencia`

**Tabela 27 – Colunas de `trilha.feedback_competencia`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `feedback_id` | `uuid` | não | - | PK, FK → `trilha.feedback` | - | Não |
| `competencia_id` | `uuid` | não | - | PK, FK → `trilha.competencia` | - | Não |

<a id="eobd-03-membro-feedback-equipe"></a>

### `trilha.membro_feedback_equipe`

**Tabela 28 – Colunas de `trilha.membro_feedback_equipe`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `feedback_id` | `uuid` | não | - | PK, FK → `trilha.feedback` | - | Não |
| `colaborador_id` | `uuid` | não | - | PK, FK → `trilha.colaborador` | - | Pessoal |

<a id="eobd-03-destinatario-visibilidade"></a>

### `trilha.destinatario_visibilidade`

**Tabela 29 – Colunas de `trilha.destinatario_visibilidade`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `feedback_id` | `uuid` | não | - | PK, FK → `trilha.feedback` | - | Não |
| `colaborador_id` | `uuid` | não | - | PK, FK → `trilha.colaborador` | - | Pessoal |
| `ampliada_em` | `timestamptz` | não | - | - | - | Não |

<a id="eobd-03-disponibilidade-agenda"></a>

### `trilha.disponibilidade_agenda`

**Tabela 30 – Colunas de `trilha.disponibilidade_agenda`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `colaborador_id` | `uuid` | não | - | FK → `trilha.colaborador` | - | Pessoal |
| `inicio` | `timestamptz` | não | - | - | - | Pessoal |
| `fim` | `timestamptz` | não | - | - | - | Pessoal |

**Restrições da tabela `disponibilidade_agenda`:**

- `ck_disponibilidade_agenda_periodo`: Fim depois do início. `CHECK (fim > inicio)`

<a id="eobd-03-termo-ofensivo"></a>

### `trilha.termo_ofensivo`

**Tabela 31 – Colunas de `trilha.termo_ofensivo`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `termo` | `varchar(100)` | não | - | UK | - | Não |
| `ativo` | `boolean` | não | - | - | - | Não |
| `cadastrado_por` | `uuid` | não | - | FK → `trilha.colaborador` | - | Pessoal |

<a id="eobd-03-replica"></a>

### `trilha.replica`

**Tabela 32 – Colunas de `trilha.replica`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `feedback_id` | `uuid` | não | - | FK → `trilha.feedback` | - | Não |
| `autor_id` | `uuid` | não | - | FK → `trilha.colaborador` | - | Pessoal |
| `texto` | `text` | não | - | - | No máximo 2.000 caracteres | Pessoal (R) |
| `registrada_em` | `timestamptz` | não | - | - | - | Não |

<a id="eobd-03-solicitacao-feedback"></a>

### `trilha.solicitacao_feedback`

**Tabela 33 – Colunas de `trilha.solicitacao_feedback`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `solicitante_id` | `uuid` | não | - | FK → `trilha.colaborador` | - | Pessoal |
| `tema` | `varchar(150)` | não | - | - | - | Pessoal (R) |
| `prazo` | `date` | não | - | - | - | Não |
| `criada_em` | `timestamptz` | não | - | - | - | Não |

<a id="eobd-03-destinatario-solicitacao"></a>

### `trilha.destinatario_solicitacao`

**Tabela 34 – Colunas de `trilha.destinatario_solicitacao`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `solicitacao_id` | `uuid` | não | - | PK, FK → `trilha.solicitacao_feedback` | - | Não |
| `destinatario_id` | `uuid` | não | - | PK, FK → `trilha.colaborador` | - | Pessoal |
| `status` | `varchar(40)` | não | `'PENDENTE'` | - | Valores: `PENDENTE`, `ATENDIDA`, `RECUSADA` | Não |

<a id="eobd-03-sessao-feedback"></a>

### `trilha.sessao_feedback`

**Tabela 35 – Colunas de `trilha.sessao_feedback`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `feedback_id` | `uuid` | sim | - | FK → `trilha.feedback` | - | Não |
| `organizador_id` | `uuid` | não | - | FK → `trilha.colaborador` | - | Pessoal |
| `data_hora` | `timestamptz` | não | - | - | - | Não |
| `assunto` | `varchar(150)` | não | - | - | - | Pessoal (R) |
| `pauta_compartilhada` | `text` | sim | - | - | No máximo 4.000 caracteres | Pessoal (R) |
| `status` | `varchar(40)` | não | - | - | Valores: `AGENDADA`, `REALIZADA`, `CANCELADA` | Não |

<a id="eobd-03-participante-sessao"></a>

### `trilha.participante_sessao`

**Tabela 36 – Colunas de `trilha.participante_sessao`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `sessao_id` | `uuid` | não | - | PK, FK → `trilha.sessao_feedback` | - | Não |
| `colaborador_id` | `uuid` | não | - | PK, FK → `trilha.colaborador` | - | Pessoal |
| `anotacao_privada` | `text` | sim | - | - | No máximo 4.000 caracteres | Pessoal (R) |

**Tabela 37 – Chaves estrangeiras do EOBD-03.** Todas ficam no script `V010`. As que apontam para outro módulo estão marcadas.

| Constraint | Coluna | Referencia | Ao excluir o registro pai | Outro módulo |
|---|---|---|---|---|
| `fk_fato_autor_id` | `fato.autor_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_fato_observado_id` | `fato.observado_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_fato_observado_equipe_id` | `fato.observado_equipe_id` | `trilha.equipe (id)` | RESTRICT | EOBD-01 |
| `fk_fato_relator_id` | `fato.relator_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_feedback_emissor_id` | `feedback.emissor_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_feedback_receptor_colaborador_id` | `feedback.receptor_colaborador_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_feedback_receptor_equipe_id` | `feedback.receptor_equipe_id` | `trilha.equipe (id)` | RESTRICT | EOBD-01 |
| `fk_feedback_ciclo_id` | `feedback.ciclo_id` | `trilha.ciclo_avaliacao (id)` | RESTRICT | EOBD-04 |
| `fk_feedback_solicitacao_id` | `feedback.solicitacao_id` | `trilha.solicitacao_feedback (id)` | RESTRICT | - |
| `fk_versao_feedback_feedback_id` | `versao_feedback.feedback_id` | `trilha.feedback (id)` | CASCADE | - |
| `fk_versao_feedback_criada_por` | `versao_feedback.criada_por` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_feedback_fato_feedback_id` | `feedback_fato.feedback_id` | `trilha.feedback (id)` | CASCADE | - |
| `fk_feedback_fato_fato_id` | `feedback_fato.fato_id` | `trilha.fato (id)` | RESTRICT | - |
| `fk_feedback_competencia_feedback_id` | `feedback_competencia.feedback_id` | `trilha.feedback (id)` | CASCADE | - |
| `fk_feedback_competencia_competencia_id` | `feedback_competencia.competencia_id` | `trilha.competencia (id)` | RESTRICT | EOBD-02 |
| `fk_membro_feedback_equipe_feedback_id` | `membro_feedback_equipe.feedback_id` | `trilha.feedback (id)` | CASCADE | - |
| `fk_membro_feedback_equipe_colaborador_id` | `membro_feedback_equipe.colaborador_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_destinatario_visibilidade_feedback_id` | `destinatario_visibilidade.feedback_id` | `trilha.feedback (id)` | CASCADE | - |
| `fk_destinatario_visibilidade_colaborador_id` | `destinatario_visibilidade.colaborador_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_disponibilidade_agenda_colaborador_id` | `disponibilidade_agenda.colaborador_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_termo_ofensivo_cadastrado_por` | `termo_ofensivo.cadastrado_por` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_replica_feedback_id` | `replica.feedback_id` | `trilha.feedback (id)` | CASCADE | - |
| `fk_replica_autor_id` | `replica.autor_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_solicitacao_feedback_solicitante_id` | `solicitacao_feedback.solicitante_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_destinatario_solicitacao_solicitacao_id` | `destinatario_solicitacao.solicitacao_id` | `trilha.solicitacao_feedback (id)` | CASCADE | - |
| `fk_destinatario_solicitacao_destinatario_id` | `destinatario_solicitacao.destinatario_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_sessao_feedback_feedback_id` | `sessao_feedback.feedback_id` | `trilha.feedback (id)` | RESTRICT | - |
| `fk_sessao_feedback_organizador_id` | `sessao_feedback.organizador_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_participante_sessao_sessao_id` | `participante_sessao.sessao_id` | `trilha.sessao_feedback (id)` | CASCADE | - |
| `fk_participante_sessao_colaborador_id` | `participante_sessao.colaborador_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |

**Tabela 38 – Índices do EOBD-03.** Além dos índices das chaves primárias e das restrições `UNIQUE`. As colunas de chave estrangeira recebem índice porque o PostgreSQL não o cria sozinho.

| Índice | Tabela | Colunas | Condição | Para que serve |
|---|---|---|---|---|
| `ix_fato_autor_id` | `fato` | `autor_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_fato_observado_id` | `fato` | `observado_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_fato_observado_equipe_id` | `fato` | `observado_equipe_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_fato_relator_id` | `fato` | `relator_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_feedback_receptor_colaborador_id_status` | `feedback` | `receptor_colaborador_id`, `status` | - | Feedbacks recebidos de um colaborador, por situação (UC-22) |
| `ix_feedback_emissor_id_status` | `feedback` | `emissor_id`, `status` | - | Feedbacks enviados e rascunhos do emissor |
| `ix_feedback_receptor_equipe_id` | `feedback` | `receptor_equipe_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_feedback_ciclo_id` | `feedback` | `ciclo_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_feedback_solicitacao_id` | `feedback` | `solicitacao_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_versao_feedback_criada_por` | `versao_feedback` | `criada_por` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_feedback_fato_fato_id` | `feedback_fato` | `fato_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_feedback_competencia_competencia_id` | `feedback_competencia` | `competencia_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_membro_feedback_equipe_colaborador_id` | `membro_feedback_equipe` | `colaborador_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_destinatario_visibilidade_colaborador_id` | `destinatario_visibilidade` | `colaborador_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_disponibilidade_agenda_colaborador_id` | `disponibilidade_agenda` | `colaborador_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_termo_ofensivo_cadastrado_por` | `termo_ofensivo` | `cadastrado_por` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_replica_feedback_id` | `replica` | `feedback_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_replica_autor_id` | `replica` | `autor_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_solicitacao_feedback_solicitante_id` | `solicitacao_feedback` | `solicitante_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_destinatario_solicitacao_destinatario_id` | `destinatario_solicitacao` | `destinatario_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_sessao_feedback_feedback_id` | `sessao_feedback` | `feedback_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_sessao_feedback_organizador_id` | `sessao_feedback` | `organizador_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_participante_sessao_colaborador_id` | `participante_sessao` | `colaborador_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |

---

## EOBD-04 – Ciclos de avaliação, respostas e anonimato

| Campo | Valor |
|---|---|
| Identificador | `EOBD-04` |
| Título | Esquema operacional – Ciclos de avaliação, respostas e anonimato |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Definir as 9 tabelas do módulo `avaliacao`, com tipos, chaves, índices e restrições |
| Público-alvo | Equipe de desenvolvimento e autores dos DCla (#103) |
| Autor(a) | Ana Luísa Pereira dos Santos |
| Revisor(a) | Verônica Ribeiro Oliveira Palmeira |
| Referências | DCD-04; DDC-04; DPac-02; ADR-05; ADR-10; ADR-11; RF-009, RF-022, RF-023, RF-024, RF-025, RF-026, RF-027, RF-028, RF-029, RF-030, RF-032, RF-033, RF-035, RF-049, RF-050, RF-052, RN-004, RN-005, RN-008, RNF-007, RNF-012 |
| Fonte | [DDC-04](../n3-componentes/DDC_Dicionarios_de_Classes.md) e [Decisões arquiteturais](../../Decisoes_Arquiteturais.md) |
| Script | [`V005__avaliacao.sql`](../../eobd/V005__avaliacao.sql) |
| Versão | 1.1 (08/12/2026) |

### Descrição

O módulo `avaliacao` tem 9 tabelas no esquema `trilha`: `ciclo_avaliacao`, `avaliado_ciclo`, `ciclo_competencia`, `objetivo_ciclo`, `modalidade_ciclo`, `convite_avaliacao`, `resposta_avaliacao`, `item_resposta`, `resultado_consolidado`.

**Tabela 39 – Tabelas do EOBD-04.** Lista as tabelas do módulo, a classe de origem e o número de colunas.

| Tabela | Classe de origem | Colunas | O que guarda |
|---|---|---|---|
| [`trilha.ciclo_avaliacao`](#eobd-04-ciclo-avaliacao) | [`CicloAvaliacao`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-04-cicloavaliacao) | 7 | Período planejado de feedback formal (RF-022) |
| [`trilha.avaliado_ciclo`](#eobd-04-avaliado-ciclo) | [`AvaliadoCiclo`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-04-avaliadociclo) | 4 | Quem é avaliado em cada ciclo (RF-022, RF-026) |
| [`trilha.ciclo_competencia`](#eobd-04-ciclo-competencia) | [`CicloCompetencia`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-04-ciclocompetencia) | 2 | Competências avaliadas no ciclo (RF-022) |
| [`trilha.objetivo_ciclo`](#eobd-04-objetivo-ciclo) | [`ObjetivoCiclo`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-04-objetivociclo) | 5 | Comportamento ou resultado esperado do avaliado no ciclo (RF-022, RF-023) |
| [`trilha.modalidade_ciclo`](#eobd-04-modalidade-ciclo) | [`ModalidadeCiclo`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-04-modalidadeciclo) | 7 | Cada modalidade combinada no ciclo, com questionário e modo de identificação (RF-024, RF-030) |
| [`trilha.convite_avaliacao`](#eobd-04-convite-avaliacao) | [`ConviteAvaliacao`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-04-conviteavaliacao) | 7 | Quem foi convidado a avaliar quem, e se respondeu |
| [`trilha.resposta_avaliacao`](#eobd-04-resposta-avaliacao) | [`RespostaAvaliacao`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-04-respostaavaliacao) | 7 | Conteúdo de uma avaliação respondida (RF-027) |
| [`trilha.item_resposta`](#eobd-04-item-resposta) | [`ItemResposta`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-04-itemresposta) | 6 | Resposta a cada pergunta (RF-009, RF-027) |
| [`trilha.resultado_consolidado`](#eobd-04-resultado-consolidado) | [`ResultadoConsolidado`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-04-resultadoconsolidado) | 9 | Resultado calculado ao encerrar o ciclo e guardado (RF-032, decisão M-08) |

<a id="eobd-04-ciclo-avaliacao"></a>

### `trilha.ciclo_avaliacao`

**Tabela 40 – Colunas de `trilha.ciclo_avaliacao`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `titulo` | `varchar(150)` | não | - | - | - | Não |
| `data_inicio` | `date` | não | - | - | - | Não |
| `data_fim` | `date` | não | - | - | - | Não |
| `status` | `varchar(40)` | não | - | - | Valores: `PLANEJADO`, `ABERTO`, `ENCERRADO`, `RESULTADOS_LIBERADOS` | Não |
| `criado_por` | `uuid` | não | - | FK → `trilha.colaborador` | - | Pessoal |
| `resultados_liberados_em` | `timestamptz` | sim | - | - | - | Não |

**Restrições da tabela `ciclo_avaliacao`:**

- `ck_ciclo_avaliacao_periodo`: Fim depois do início. `CHECK (data_fim >= data_inicio)`

<a id="eobd-04-avaliado-ciclo"></a>

### `trilha.avaliado_ciclo`

**Tabela 41 – Colunas de `trilha.avaliado_ciclo`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `ciclo_id` | `uuid` | não | - | PK, FK → `trilha.ciclo_avaliacao` | - | Não |
| `avaliado_id` | `uuid` | não | - | PK, FK → `trilha.colaborador` | - | Pessoal |
| `equipe_id` | `uuid` | sim | - | FK → `trilha.equipe` | - | Não |
| `notificado_em` | `timestamptz` | sim | - | - | - | Não |

<a id="eobd-04-ciclo-competencia"></a>

### `trilha.ciclo_competencia`

**Tabela 42 – Colunas de `trilha.ciclo_competencia`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `ciclo_id` | `uuid` | não | - | PK, FK → `trilha.ciclo_avaliacao` | - | Não |
| `competencia_id` | `uuid` | não | - | PK, FK → `trilha.competencia` | - | Não |

<a id="eobd-04-objetivo-ciclo"></a>

### `trilha.objetivo_ciclo`

**Tabela 43 – Colunas de `trilha.objetivo_ciclo`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `ciclo_id` | `uuid` | não | - | FK → `trilha.ciclo_avaliacao` | - | Não |
| `avaliado_id` | `uuid` | não | - | FK → `trilha.colaborador` | - | Pessoal |
| `tipo` | `varchar(40)` | não | - | - | Valores: `COMPORTAMENTO`, `RESULTADO` | Não |
| `descricao` | `text` | não | - | - | No máximo 2.000 caracteres | Pessoal (R) |

<a id="eobd-04-modalidade-ciclo"></a>

### `trilha.modalidade_ciclo`

**Tabela 44 – Colunas de `trilha.modalidade_ciclo`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `ciclo_id` | `uuid` | não | - | FK → `trilha.ciclo_avaliacao` | - | Não |
| `modalidade` | `varchar(40)` | não | - | - | Valores: `GESTOR_COLABORADOR`, `ASCENDENTE`, `PARES`, `EQUIPE`, `AUTOAVALIACAO`, `AVALIACAO_360` | Não |
| `questionario_id` | `uuid` | não | - | FK → `trilha.questionario` | - | Não |
| `modo_identificacao` | `varchar(40)` | não | - | - | Valores: `IDENTIFICADO`, `CONFIDENCIAL`, `ANONIMO` | Não |
| `peso` | `numeric(12,3)` | sim | - | - | Maior ou igual a zero | Não |
| `min_respondentes` | `integer` | não | - | - | Maior ou igual a 3, como o mínimo da organização (RN-005) | Não |

**Restrições da tabela `modalidade_ciclo`:**

- `uk_modalidade_ciclo_modalidade`: Uma modalidade por ciclo (RF-024). `UNIQUE (ciclo_id, modalidade)`

<a id="eobd-04-convite-avaliacao"></a>

### `trilha.convite_avaliacao`

**Tabela 45 – Colunas de `trilha.convite_avaliacao`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `modalidade_ciclo_id` | `uuid` | não | - | FK → `trilha.modalidade_ciclo` | - | Não |
| `avaliado_id` | `uuid` | não | - | FK → `trilha.colaborador` | - | Pessoal |
| `avaliador_id` | `uuid` | não | - | FK → `trilha.colaborador` | - | Pessoal |
| `status` | `varchar(40)` | não | `'PENDENTE'` | - | Valores: `PENDENTE`, `RESPONDIDO`, `EXPIRADO` | Não |
| `prazo` | `date` | não | - | - | - | Não |
| `rascunho_cifrado` | `bytea` | sim | - | - | Cifrado na aplicação com AES-256-GCM (K_dados); Cifrado na aplicação com AES-256-GCM (K_dados); apagado no envio da resposta | Pessoal (R) |

<a id="eobd-04-resposta-avaliacao"></a>

### `trilha.resposta_avaliacao`

**Tabela 46 – Colunas de `trilha.resposta_avaliacao`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `modalidade_ciclo_id` | `uuid` | não | - | FK → `trilha.modalidade_ciclo` | - | Não |
| `avaliado_id` | `uuid` | não | - | FK → `trilha.colaborador` | - | Pessoal |
| `avaliador_id` | `uuid` | sim | - | FK → `trilha.colaborador` | - | Pessoal |
| `data_envio` | `date` | não | - | - | - | Não |
| `oculta_pelo_rh` | `boolean` | não | `false` | - | - | Não |
| `motivo_ocultacao` | `text` | sim | - | - | No máximo 1.000 caracteres | Pessoal (R) |

**Restrições da tabela `resposta_avaliacao`:**

- `ck_resposta_avaliacao_ocultacao`: Resposta ocultada tem motivo. `CHECK (NOT oculta_pelo_rh OR motivo_ocultacao IS NOT NULL)`

<a id="eobd-04-item-resposta"></a>

### `trilha.item_resposta`

**Tabela 47 – Colunas de `trilha.item_resposta`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `resposta_id` | `uuid` | não | - | FK → `trilha.resposta_avaliacao` | - | Não |
| `pergunta_id` | `uuid` | não | - | FK → `trilha.pergunta` | - | Não |
| `valor_numerico` | `numeric(12,3)` | sim | - | - | - | Pessoal |
| `atingido` | `boolean` | sim | - | - | - | Pessoal |
| `valor_texto` | `text` | sim | - | - | No máximo 4.000 caracteres | Pessoal (R) |

**Restrições da tabela `item_resposta`:**

- `ck_item_resposta_valor`: Cada item guarda um só valor, conforme o tipo da pergunta. `CHECK (num_nonnulls(valor_numerico, atingido, valor_texto) = 1)`

<a id="eobd-04-resultado-consolidado"></a>

### `trilha.resultado_consolidado`

**Tabela 48 – Colunas de `trilha.resultado_consolidado`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `ciclo_id` | `uuid` | não | - | FK → `trilha.ciclo_avaliacao` | - | Não |
| `avaliado_id` | `uuid` | não | - | FK → `trilha.colaborador` | - | Pessoal |
| `modalidade` | `varchar(40)` | não | - | - | Valores: `GESTOR_COLABORADOR`, `ASCENDENTE`, `PARES`, `EQUIPE`, `AUTOAVALIACAO`, `AVALIACAO_360`, `AGREGADO` | Não |
| `competencia_id` | `uuid` | sim | - | FK → `trilha.competencia` | - | Não |
| `indicador_id` | `uuid` | sim | - | FK → `trilha.indicador` | - | Não |
| `valor` | `numeric(12,3)` | não | - | - | - | Pessoal |
| `num_respostas` | `integer` | não | - | - | Maior ou igual a 1 | Não |
| `calculado_em` | `timestamptz` | não | - | - | - | Não |

**Tabela 49 – Chaves estrangeiras do EOBD-04.** Todas ficam no script `V010`. As que apontam para outro módulo estão marcadas.

| Constraint | Coluna | Referencia | Ao excluir o registro pai | Outro módulo |
|---|---|---|---|---|
| `fk_ciclo_avaliacao_criado_por` | `ciclo_avaliacao.criado_por` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_avaliado_ciclo_ciclo_id` | `avaliado_ciclo.ciclo_id` | `trilha.ciclo_avaliacao (id)` | CASCADE | - |
| `fk_avaliado_ciclo_avaliado_id` | `avaliado_ciclo.avaliado_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_avaliado_ciclo_equipe_id` | `avaliado_ciclo.equipe_id` | `trilha.equipe (id)` | RESTRICT | EOBD-01 |
| `fk_ciclo_competencia_ciclo_id` | `ciclo_competencia.ciclo_id` | `trilha.ciclo_avaliacao (id)` | CASCADE | - |
| `fk_ciclo_competencia_competencia_id` | `ciclo_competencia.competencia_id` | `trilha.competencia (id)` | RESTRICT | EOBD-02 |
| `fk_objetivo_ciclo_ciclo_id` | `objetivo_ciclo.ciclo_id` | `trilha.ciclo_avaliacao (id)` | CASCADE | - |
| `fk_objetivo_ciclo_avaliado_id` | `objetivo_ciclo.avaliado_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_modalidade_ciclo_ciclo_id` | `modalidade_ciclo.ciclo_id` | `trilha.ciclo_avaliacao (id)` | CASCADE | - |
| `fk_modalidade_ciclo_questionario_id` | `modalidade_ciclo.questionario_id` | `trilha.questionario (id)` | RESTRICT | EOBD-02 |
| `fk_convite_avaliacao_modalidade_ciclo_id` | `convite_avaliacao.modalidade_ciclo_id` | `trilha.modalidade_ciclo (id)` | RESTRICT | - |
| `fk_convite_avaliacao_avaliado_id` | `convite_avaliacao.avaliado_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_convite_avaliacao_avaliador_id` | `convite_avaliacao.avaliador_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_resposta_avaliacao_modalidade_ciclo_id` | `resposta_avaliacao.modalidade_ciclo_id` | `trilha.modalidade_ciclo (id)` | RESTRICT | - |
| `fk_resposta_avaliacao_avaliado_id` | `resposta_avaliacao.avaliado_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_resposta_avaliacao_avaliador_id` | `resposta_avaliacao.avaliador_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_item_resposta_resposta_id` | `item_resposta.resposta_id` | `trilha.resposta_avaliacao (id)` | CASCADE | - |
| `fk_item_resposta_pergunta_id` | `item_resposta.pergunta_id` | `trilha.pergunta (id)` | RESTRICT | EOBD-02 |
| `fk_resultado_consolidado_ciclo_id` | `resultado_consolidado.ciclo_id` | `trilha.ciclo_avaliacao (id)` | RESTRICT | - |
| `fk_resultado_consolidado_avaliado_id` | `resultado_consolidado.avaliado_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_resultado_consolidado_competencia_id` | `resultado_consolidado.competencia_id` | `trilha.competencia (id)` | RESTRICT | EOBD-02 |
| `fk_resultado_consolidado_indicador_id` | `resultado_consolidado.indicador_id` | `trilha.indicador (id)` | RESTRICT | EOBD-05 |

**Tabela 50 – Índices do EOBD-04.** Além dos índices das chaves primárias e das restrições `UNIQUE`. As colunas de chave estrangeira recebem índice porque o PostgreSQL não o cria sozinho.

| Índice | Tabela | Colunas | Condição | Para que serve |
|---|---|---|---|---|
| `ix_ciclo_avaliacao_status` | `ciclo_avaliacao` | `status` | - | Rotinas de abertura e encerramento de ciclos (UC-15) |
| `ix_ciclo_avaliacao_criado_por` | `ciclo_avaliacao` | `criado_por` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_avaliado_ciclo_avaliado_id` | `avaliado_ciclo` | `avaliado_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_avaliado_ciclo_equipe_id` | `avaliado_ciclo` | `equipe_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_ciclo_competencia_competencia_id` | `ciclo_competencia` | `competencia_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_objetivo_ciclo_ciclo_id` | `objetivo_ciclo` | `ciclo_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_objetivo_ciclo_avaliado_id` | `objetivo_ciclo` | `avaliado_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_modalidade_ciclo_questionario_id` | `modalidade_ciclo` | `questionario_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_convite_avaliacao_avaliador_id_status` | `convite_avaliacao` | `avaliador_id`, `status` | - | Avaliações pendentes de quem avalia (UC-14); também serve à chave estrangeira |
| `ix_convite_avaliacao_modalidade_ciclo_id` | `convite_avaliacao` | `modalidade_ciclo_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_convite_avaliacao_avaliado_id` | `convite_avaliacao` | `avaliado_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_resposta_avaliacao_modalidade_ciclo_id` | `resposta_avaliacao` | `modalidade_ciclo_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_resposta_avaliacao_avaliado_id` | `resposta_avaliacao` | `avaliado_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_resposta_avaliacao_avaliador_id` | `resposta_avaliacao` | `avaliador_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_item_resposta_resposta_id` | `item_resposta` | `resposta_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_item_resposta_pergunta_id` | `item_resposta` | `pergunta_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_resultado_consolidado_ciclo_id` | `resultado_consolidado` | `ciclo_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_resultado_consolidado_avaliado_id` | `resultado_consolidado` | `avaliado_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_resultado_consolidado_competencia_id` | `resultado_consolidado` | `competencia_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_resultado_consolidado_indicador_id` | `resultado_consolidado` | `indicador_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |

---

## EOBD-05 – Metas, indicadores, check-ins e planos de ação

| Campo | Valor |
|---|---|
| Identificador | `EOBD-05` |
| Título | Esquema operacional – Metas, indicadores, check-ins e planos de ação |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Definir as 10 tabelas do módulo `desenvolvimento`, com tipos, chaves, índices e restrições |
| Público-alvo | Equipe de desenvolvimento e autores dos DCla (#103) |
| Autor(a) | Ana Luísa Pereira dos Santos |
| Revisor(a) | Verônica Ribeiro Oliveira Palmeira |
| Referências | DCD-05; DDC-05; DPac-02; ADR-05; RF-023, RF-036, RF-041, RF-042, RF-043, RF-044, RF-045, RF-046, RF-047, RF-049, RN-006 |
| Fonte | [DDC-05](../n3-componentes/DDC_Dicionarios_de_Classes.md) e [Decisões arquiteturais](../../Decisoes_Arquiteturais.md) |
| Script | [`V006__desenvolvimento.sql`](../../eobd/V006__desenvolvimento.sql) |
| Versão | 1.1 (08/12/2026) |

### Descrição

O módulo `desenvolvimento` tem 10 tabelas no esquema `trilha`: `meta`, `indicador`, `medicao_indicador`, `configuracao_check_in`, `check_in`, `check_in_meta`, `check_in_plano`, `plano_acao`, `acao_plano`, `ponto_monitoramento`.

**Tabela 51 – Tabelas do EOBD-05.** Lista as tabelas do módulo, a classe de origem e o número de colunas.

| Tabela | Classe de origem | Colunas | O que guarda |
|---|---|---|---|
| [`trilha.meta`](#eobd-05-meta) | [`Meta`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-05-meta) | 10 | Meta de desenvolvimento individual ou de equipe (RF-046, RF-047) |
| [`trilha.indicador`](#eobd-05-indicador) | [`Indicador`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-05-indicador) | 8 | Medida de um objetivo de ciclo ou de uma meta (RF-023, decisão M-05) |
| [`trilha.medicao_indicador`](#eobd-05-medicao-indicador) | [`MedicaoIndicador`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-05-medicaoindicador) | 6 | Valor observado de um indicador em uma data (RF-023, RF-049) |
| [`trilha.configuracao_check_in`](#eobd-05-configuracao-check-in) | [`ConfiguracaoCheckIn`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-05-configuracaocheckin) | 6 | Regra de check-ins periódicos definida pelo gestor (RF-041, RF-036) |
| [`trilha.check_in`](#eobd-05-check-in) | [`CheckIn`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-05-checkin) | 8 | Check-in realizado ou previsto (RF-023, RF-041) |
| [`trilha.check_in_meta`](#eobd-05-check-in-meta) | [`CheckInMeta`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-05-checkinmeta) | 2 | Metas em andamento acompanhadas em um check-in periódico (RF-041) |
| [`trilha.check_in_plano`](#eobd-05-check-in-plano) | [`CheckInPlano`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-05-checkinplano) | 2 | Planos de ação em andamento acompanhados em um check-in periódico (RF-041) |
| [`trilha.plano_acao`](#eobd-05-plano-acao) | [`PlanoAcao`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-05-planoacao) | 9 | Plano criado a partir de um feedback construtivo (RF-042, RF-043) |
| [`trilha.acao_plano`](#eobd-05-acao-plano) | [`AcaoPlano`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-05-acaoplano) | 7 | Ações de um plano (RF-042) |
| [`trilha.ponto_monitoramento`](#eobd-05-ponto-monitoramento) | [`PontoMonitoramento`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-05-pontomonitoramento) | 5 | Ponto de verificação do plano (RF-042, RF-043) |

<a id="eobd-05-meta"></a>

### `trilha.meta`

**Tabela 52 – Colunas de `trilha.meta`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `escopo` | `varchar(40)` | não | - | - | Valores: `INDIVIDUAL`, `EQUIPE` | Não |
| `colaborador_id` | `uuid` | sim | - | FK → `trilha.colaborador` | - | Pessoal |
| `equipe_id` | `uuid` | sim | - | FK → `trilha.equipe` | - | Não |
| `competencia_id` | `uuid` | sim | - | FK → `trilha.competencia` | - | Não |
| `descricao` | `text` | não | - | - | No máximo 2.000 caracteres | Pessoal (R) |
| `data_inicio` | `date` | não | - | - | - | Não |
| `prazo` | `date` | não | - | - | - | Não |
| `status` | `varchar(40)` | não | - | - | Valores: `EM_ANDAMENTO`, `ATINGIDA`, `NAO_ATINGIDA`, `CANCELADA` | Pessoal |
| `criada_por` | `uuid` | não | - | FK → `trilha.colaborador` | - | Pessoal |

**Restrições da tabela `meta`:**

- `ck_meta_escopo_alvo`: Meta individual tem colaborador; meta de equipe tem equipe. `CHECK ((escopo = 'INDIVIDUAL' AND colaborador_id IS NOT NULL AND equipe_id IS NULL) OR (escopo = 'EQUIPE' AND equipe_id IS NOT NULL AND colaborador_id IS NULL))`

<a id="eobd-05-indicador"></a>

### `trilha.indicador`

**Tabela 53 – Colunas de `trilha.indicador`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `objetivo_id` | `uuid` | sim | - | FK → `trilha.objetivo_ciclo` | - | Não |
| `meta_id` | `uuid` | sim | - | FK → `trilha.meta` | - | Não |
| `descricao` | `varchar(255)` | não | - | - | - | Não |
| `tipo_valor` | `varchar(40)` | não | - | - | Valores: `ESCALA_ORDINAL`, `NUMERICO`, `ATINGIDO_NAO_ATINGIDO`, `TEXTO_LIVRE` | Não |
| `valor_esperado` | `varchar(100)` | não | - | - | - | Não |
| `fonte_evidencia` | `varchar(255)` | sim | - | - | - | Não |
| `peso` | `numeric(12,3)` | sim | - | - | Maior ou igual a zero | Não |

**Restrições da tabela `indicador`:**

- `ck_indicador_origem`: Exatamente um entre objetivo do ciclo e meta. `CHECK (num_nonnulls(objetivo_id, meta_id) = 1)`

<a id="eobd-05-medicao-indicador"></a>

### `trilha.medicao_indicador`

**Tabela 54 – Colunas de `trilha.medicao_indicador`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `indicador_id` | `uuid` | não | - | FK → `trilha.indicador` | - | Não |
| `checkin_id` | `uuid` | sim | - | FK → `trilha.check_in` | - | Não |
| `valor_observado` | `varchar(100)` | não | - | - | - | Pessoal |
| `data_medicao` | `date` | não | - | - | - | Não |
| `registrada_por` | `uuid` | não | - | FK → `trilha.colaborador` | - | Pessoal |

<a id="eobd-05-configuracao-check-in"></a>

### `trilha.configuracao_check_in`

**Tabela 55 – Colunas de `trilha.configuracao_check_in`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `gestor_id` | `uuid` | não | - | FK → `trilha.colaborador` | - | Pessoal |
| `colaborador_id` | `uuid` | não | - | FK → `trilha.colaborador` | - | Pessoal |
| `frequencia` | `varchar(40)` | não | - | - | Valores: `SEMANAL`, `QUINZENAL`, `MENSAL` | Não |
| `questionario_id` | `uuid` | sim | - | FK → `trilha.questionario` | - | Não |
| `ativa` | `boolean` | não | - | - | - | Não |

<a id="eobd-05-check-in"></a>

### `trilha.check_in`

**Tabela 56 – Colunas de `trilha.check_in`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `configuracao_id` | `uuid` | sim | - | FK → `trilha.configuracao_check_in` | - | Não |
| `ciclo_id` | `uuid` | sim | - | FK → `trilha.ciclo_avaliacao` | - | Não |
| `gestor_id` | `uuid` | não | - | FK → `trilha.colaborador` | - | Pessoal |
| `colaborador_id` | `uuid` | não | - | FK → `trilha.colaborador` | - | Pessoal |
| `data_prevista` | `date` | não | - | - | - | Não |
| `data_realizada` | `date` | sim | - | - | - | Não |
| `anotacoes` | `text` | sim | - | - | No máximo 4.000 caracteres | Pessoal (R) |

**Restrições da tabela `check_in`:**

- `ck_check_in_origem`: Exatamente um entre configuração periódica e ciclo. `CHECK (num_nonnulls(configuracao_id, ciclo_id) = 1)`

<a id="eobd-05-check-in-meta"></a>

### `trilha.check_in_meta`

**Tabela 57 – Colunas de `trilha.check_in_meta`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `checkin_id` | `uuid` | não | - | PK, FK → `trilha.check_in` | - | Não |
| `meta_id` | `uuid` | não | - | PK, FK → `trilha.meta` | - | Não |

<a id="eobd-05-check-in-plano"></a>

### `trilha.check_in_plano`

**Tabela 58 – Colunas de `trilha.check_in_plano`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `checkin_id` | `uuid` | não | - | PK, FK → `trilha.check_in` | - | Não |
| `plano_id` | `uuid` | não | - | PK, FK → `trilha.plano_acao` | - | Não |

<a id="eobd-05-plano-acao"></a>

### `trilha.plano_acao`

**Tabela 59 – Colunas de `trilha.plano_acao`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `feedback_id` | `uuid` | não | - | FK → `trilha.feedback`, UK | - | Não |
| `receptor_id` | `uuid` | não | - | FK → `trilha.colaborador` | - | Pessoal |
| `emissor_id` | `uuid` | sim | - | FK → `trilha.colaborador` | - | Pessoal |
| `gestor_id` | `uuid` | sim | - | FK → `trilha.colaborador` | - | Pessoal |
| `data_final` | `date` | não | - | - | - | Não |
| `status` | `varchar(40)` | não | - | - | Valores: `AGUARDANDO_CONFIRMACAO`, `ABERTO`, `EM_ACOMPANHAMENTO`, `CONCLUIDO` | Não |
| `resultado_final` | `varchar(40)` | sim | - | - | Valores: `MELHOROU`, `NOVO_FEEDBACK` | Pessoal |
| `conclusao` | `text` | sim | - | - | No máximo 2.000 caracteres | Pessoal (R) |

<a id="eobd-05-acao-plano"></a>

### `trilha.acao_plano`

**Tabela 60 – Colunas de `trilha.acao_plano`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `plano_id` | `uuid` | não | - | FK → `trilha.plano_acao` | - | Não |
| `descricao` | `text` | não | - | - | No máximo 1.000 caracteres | Pessoal (R) |
| `responsavel_id` | `uuid` | não | - | FK → `trilha.colaborador` | - | Pessoal |
| `meta_acao` | `varchar(255)` | não | - | - | - | Não |
| `prazo` | `date` | não | - | - | - | Não |
| `status` | `varchar(40)` | não | - | - | Valores: `PENDENTE`, `EM_ANDAMENTO`, `CONCLUIDA` | Não |

<a id="eobd-05-ponto-monitoramento"></a>

### `trilha.ponto_monitoramento`

**Tabela 61 – Colunas de `trilha.ponto_monitoramento`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `plano_id` | `uuid` | não | - | FK → `trilha.plano_acao` | - | Não |
| `data_prevista` | `date` | não | - | - | - | Não |
| `resultado` | `text` | sim | - | - | No máximo 2.000 caracteres | Pessoal (R) |
| `data_registro` | `date` | sim | - | - | - | Não |

**Tabela 62 – Chaves estrangeiras do EOBD-05.** Todas ficam no script `V010`. As que apontam para outro módulo estão marcadas.

| Constraint | Coluna | Referencia | Ao excluir o registro pai | Outro módulo |
|---|---|---|---|---|
| `fk_meta_colaborador_id` | `meta.colaborador_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_meta_equipe_id` | `meta.equipe_id` | `trilha.equipe (id)` | RESTRICT | EOBD-01 |
| `fk_meta_competencia_id` | `meta.competencia_id` | `trilha.competencia (id)` | RESTRICT | EOBD-02 |
| `fk_meta_criada_por` | `meta.criada_por` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_indicador_objetivo_id` | `indicador.objetivo_id` | `trilha.objetivo_ciclo (id)` | RESTRICT | EOBD-04 |
| `fk_indicador_meta_id` | `indicador.meta_id` | `trilha.meta (id)` | RESTRICT | - |
| `fk_medicao_indicador_indicador_id` | `medicao_indicador.indicador_id` | `trilha.indicador (id)` | CASCADE | - |
| `fk_medicao_indicador_checkin_id` | `medicao_indicador.checkin_id` | `trilha.check_in (id)` | RESTRICT | - |
| `fk_medicao_indicador_registrada_por` | `medicao_indicador.registrada_por` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_configuracao_check_in_gestor_id` | `configuracao_check_in.gestor_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_configuracao_check_in_colaborador_id` | `configuracao_check_in.colaborador_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_configuracao_check_in_questionario_id` | `configuracao_check_in.questionario_id` | `trilha.questionario (id)` | RESTRICT | EOBD-02 |
| `fk_check_in_configuracao_id` | `check_in.configuracao_id` | `trilha.configuracao_check_in (id)` | RESTRICT | - |
| `fk_check_in_ciclo_id` | `check_in.ciclo_id` | `trilha.ciclo_avaliacao (id)` | RESTRICT | EOBD-04 |
| `fk_check_in_gestor_id` | `check_in.gestor_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_check_in_colaborador_id` | `check_in.colaborador_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_check_in_meta_checkin_id` | `check_in_meta.checkin_id` | `trilha.check_in (id)` | CASCADE | - |
| `fk_check_in_meta_meta_id` | `check_in_meta.meta_id` | `trilha.meta (id)` | RESTRICT | - |
| `fk_check_in_plano_checkin_id` | `check_in_plano.checkin_id` | `trilha.check_in (id)` | CASCADE | - |
| `fk_check_in_plano_plano_id` | `check_in_plano.plano_id` | `trilha.plano_acao (id)` | RESTRICT | - |
| `fk_plano_acao_feedback_id` | `plano_acao.feedback_id` | `trilha.feedback (id)` | RESTRICT | EOBD-03 |
| `fk_plano_acao_receptor_id` | `plano_acao.receptor_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_plano_acao_emissor_id` | `plano_acao.emissor_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_plano_acao_gestor_id` | `plano_acao.gestor_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_acao_plano_plano_id` | `acao_plano.plano_id` | `trilha.plano_acao (id)` | CASCADE | - |
| `fk_acao_plano_responsavel_id` | `acao_plano.responsavel_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_ponto_monitoramento_plano_id` | `ponto_monitoramento.plano_id` | `trilha.plano_acao (id)` | CASCADE | - |

**Tabela 63 – Índices do EOBD-05.** Além dos índices das chaves primárias e das restrições `UNIQUE`. As colunas de chave estrangeira recebem índice porque o PostgreSQL não o cria sozinho.

| Índice | Tabela | Colunas | Condição | Para que serve |
|---|---|---|---|---|
| `ix_meta_colaborador_id_status` | `meta` | `colaborador_id`, `status` | - | Metas de um colaborador por situação (UC-21, UC-22) |
| `ix_meta_equipe_id` | `meta` | `equipe_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_meta_competencia_id` | `meta` | `competencia_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_meta_criada_por` | `meta` | `criada_por` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_indicador_objetivo_id` | `indicador` | `objetivo_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_indicador_meta_id` | `indicador` | `meta_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_medicao_indicador_indicador_id` | `medicao_indicador` | `indicador_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_medicao_indicador_checkin_id` | `medicao_indicador` | `checkin_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_medicao_indicador_registrada_por` | `medicao_indicador` | `registrada_por` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_configuracao_check_in_gestor_id` | `configuracao_check_in` | `gestor_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_configuracao_check_in_colaborador_id` | `configuracao_check_in` | `colaborador_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_configuracao_check_in_questionario_id` | `configuracao_check_in` | `questionario_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_check_in_configuracao_id` | `check_in` | `configuracao_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_check_in_ciclo_id` | `check_in` | `ciclo_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_check_in_gestor_id` | `check_in` | `gestor_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_check_in_colaborador_id` | `check_in` | `colaborador_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_check_in_meta_meta_id` | `check_in_meta` | `meta_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_check_in_plano_plano_id` | `check_in_plano` | `plano_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_plano_acao_receptor_id_status` | `plano_acao` | `receptor_id`, `status` | - | Planos de um colaborador por situação (UC-20) |
| `ix_plano_acao_feedback_id` | `plano_acao` | `feedback_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_plano_acao_emissor_id` | `plano_acao` | `emissor_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_plano_acao_gestor_id` | `plano_acao` | `gestor_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_acao_plano_plano_id` | `acao_plano` | `plano_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_acao_plano_responsavel_id` | `acao_plano` | `responsavel_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_ponto_monitoramento_plano_id` | `ponto_monitoramento` | `plano_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |

---

## EOBD-07 – LGPD, auditoria e vínculo confidencial

| Campo | Valor |
|---|---|
| Identificador | `EOBD-07` |
| Título | Esquema operacional – LGPD, auditoria e vínculo confidencial |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Definir as 10 tabelas do módulo `privacidade`, com tipos, chaves, índices e restrições |
| Público-alvo | Equipe de desenvolvimento e autores dos DCla (#103) |
| Autor(a) | Ana Luísa Pereira dos Santos |
| Revisor(a) | Verônica Ribeiro Oliveira Palmeira |
| Referências | DCD-07; DDC-07; DPac-02; ADR-05; ADR-10; ADR-11; ADR-12; RF-035, RF-054, RF-055, RF-056, RF-057, RF-058, RF-059, RF-060, RF-061, RF-062, RF-063, RN-004, RN-012, RN-016, RNF-003, RNF-005, RNF-032 |
| Fonte | [DDC-07](../n3-componentes/DDC_Dicionarios_de_Classes.md) e [Decisões arquiteturais](../../Decisoes_Arquiteturais.md) |
| Script | [`V007__privacidade.sql`](../../eobd/V007__privacidade.sql) |
| Versão | 1.1 (08/12/2026) |

### Descrição

O módulo `privacidade` tem 10 tabelas no esquema `auditoria` e `confidencial` e `trilha`: `categoria_dado`, `compartilhamento_dados`, `bloqueio_legal`, `termo_consentimento`, `consentimento`, `solicitacao_titular`, `incidente_seguranca`, `titular_afetado`, `registro_auditoria`, `vinculo_confidencial`.

**Tabela 64 – Tabelas do EOBD-07.** Lista as tabelas do módulo, a classe de origem e o número de colunas.

| Tabela | Classe de origem | Colunas | O que guarda |
|---|---|---|---|
| [`trilha.categoria_dado`](#eobd-07-categoria-dado) | [`CategoriaDado`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-07-categoriadado) | 6 | Inventário das categorias de dados e da política de retenção (RF-054, RF-062) |
| [`trilha.compartilhamento_dados`](#eobd-07-compartilhamento-dados) | [`CompartilhamentoDados`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-07-compartilhamentodados) | 9 | Entidades com quem os dados são compartilhados (RF-060) |
| [`trilha.bloqueio_legal`](#eobd-07-bloqueio-legal) | [`BloqueioLegal`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-07-bloqueiolegal) | 5 | Suspensão da eliminação por processo judicial (RF-062) |
| [`trilha.termo_consentimento`](#eobd-07-termo-consentimento) | [`TermoConsentimento`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-07-termoconsentimento) | 5 | Versão de um termo de consentimento para função opcional (RF-055) |
| [`trilha.consentimento`](#eobd-07-consentimento) | [`Consentimento`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-07-consentimento) | 5 | Registro de quem consentiu, quando e em qual versão (RF-055) |
| [`trilha.solicitacao_titular`](#eobd-07-solicitacao-titular) | [`SolicitacaoTitular`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-07-solicitacaotitular) | 9 | Pedido do titular para exercer um direito da LGPD (RF-056 a RF-061) |
| [`trilha.incidente_seguranca`](#eobd-07-incidente-seguranca) | [`IncidenteSeguranca`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-07-incidenteseguranca) | 7 | Registro de incidente de segurança com dados pessoais (RF-063) |
| [`trilha.titular_afetado`](#eobd-07-titular-afetado) | [`TitularAfetado`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-07-titularafetado) | 3 | Titulares atingidos por um incidente (RF-063) |
| [`auditoria.registro_auditoria`](#eobd-07-registro-auditoria) | [`RegistroAuditoria`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-07-registroauditoria) | 9 | Trilha de auditoria |
| [`confidencial.vinculo_confidencial`](#eobd-07-vinculo-confidencial) | [`VinculoConfidencial`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-07-vinculoconfidencial) | 5 | Identidade do emissor no modo confidencial, guardada em esquema separado, com chave de criptografia própria (RNF-003, decisão M-04) |

<a id="eobd-07-categoria-dado"></a>

### `trilha.categoria_dado`

**Tabela 65 – Colunas de `trilha.categoria_dado`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `nome` | `varchar(100)` | não | - | UK | - | Não |
| `finalidade` | `text` | não | - | - | No máximo 1.000 caracteres | Não |
| `base_legal` | `varchar(40)` | não | - | - | Valores: `EXECUCAO_CONTRATO`, `LEGITIMO_INTERESSE`, `OBRIGACAO_LEGAL`, `CONSENTIMENTO`, `EXERCICIO_DIREITOS` | Não |
| `prazo_retencao_meses` | `integer` | não | - | - | Maior ou igual a 1 | Não |
| `acao_fim_prazo` | `varchar(40)` | não | - | - | Valores: `ELIMINAR`, `ANONIMIZAR` | Não |

<a id="eobd-07-compartilhamento-dados"></a>

### `trilha.compartilhamento_dados`

**Tabela 66 – Colunas de `trilha.compartilhamento_dados`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `categoria_id` | `uuid` | não | - | FK → `trilha.categoria_dado` | - | Não |
| `entidade_destino` | `varchar(150)` | não | - | - | - | Não |
| `tipo_entidade` | `varchar(40)` | não | - | - | Valores: `PUBLICA`, `PRIVADA` | Não |
| `finalidade` | `text` | não | - | - | No máximo 1.000 caracteres | Não |
| `inclui_menores` | `boolean` | não | `false` | - | - | Não |
| `justificativa_menores` | `text` | sim | - | - | No máximo 1.000 caracteres | Não |
| `data_inicio` | `date` | não | - | - | - | Não |
| `data_fim` | `date` | sim | - | - | - | Não |

**Restrições da tabela `compartilhamento_dados`:**

- `ck_compartilhamento_dados_periodo`: Fim depois do início. `CHECK (data_fim IS NULL OR data_fim >= data_inicio)`

<a id="eobd-07-bloqueio-legal"></a>

### `trilha.bloqueio_legal`

**Tabela 67 – Colunas de `trilha.bloqueio_legal`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `colaborador_id` | `uuid` | não | - | FK → `trilha.colaborador` | - | Pessoal |
| `numero_processo` | `varchar(25)` | não | - | - | - | Pessoal |
| `data_inicio` | `date` | não | - | - | - | Não |
| `data_fim` | `date` | sim | - | - | - | Não |

**Restrições da tabela `bloqueio_legal`:**

- `ck_bloqueio_legal_periodo`: Fim depois do início. `CHECK (data_fim IS NULL OR data_fim >= data_inicio)`

<a id="eobd-07-termo-consentimento"></a>

### `trilha.termo_consentimento`

**Tabela 68 – Colunas de `trilha.termo_consentimento`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `finalidade` | `text` | não | - | - | No máximo 1.000 caracteres | Não |
| `versao` | `varchar(20)` | não | - | - | - | Não |
| `texto` | `text` | não | - | - | No máximo 20.000 caracteres | Não |
| `vigente_desde` | `date` | não | - | - | - | Não |

**Restrições da tabela `termo_consentimento`:**

- `uk_termo_consentimento_finalidade_versao`: Versão única por finalidade (RF-055). `UNIQUE (finalidade, versao)`

<a id="eobd-07-consentimento"></a>

### `trilha.consentimento`

**Tabela 69 – Colunas de `trilha.consentimento`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `colaborador_id` | `uuid` | não | - | FK → `trilha.colaborador` | - | Pessoal |
| `termo_id` | `uuid` | não | - | FK → `trilha.termo_consentimento` | - | Não |
| `concedido_em` | `timestamptz` | não | - | - | - | Pessoal |
| `revogado_em` | `timestamptz` | sim | - | - | - | Pessoal |

<a id="eobd-07-solicitacao-titular"></a>

### `trilha.solicitacao_titular`

**Tabela 70 – Colunas de `trilha.solicitacao_titular`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `titular_id` | `uuid` | não | - | FK → `trilha.colaborador` | - | Pessoal |
| `tipo` | `varchar(40)` | não | - | - | Valores: `CONFIRMACAO_ACESSO`, `CORRECAO`, `ANONIMIZACAO_BLOQUEIO_ELIMINACAO`, `PORTABILIDADE`, `INFORMACAO_COMPARTILHAMENTO`, `REVOGACAO_CONSENTIMENTO` | Pessoal |
| `aberta_em` | `timestamptz` | não | - | - | - | Não |
| `prazo` | `date` | não | - | - | - | Não |
| `status` | `varchar(40)` | não | - | - | Valores: `ABERTA`, `EM_ANALISE`, `ATENDIDA`, `NEGADA` | Não |
| `responsavel_id` | `uuid` | sim | - | FK → `trilha.colaborador` | - | Pessoal |
| `resposta` | `text` | sim | - | - | No máximo 10.000 caracteres | Pessoal (R) |
| `respondida_em` | `timestamptz` | sim | - | - | - | Não |

<a id="eobd-07-incidente-seguranca"></a>

### `trilha.incidente_seguranca`

**Tabela 71 – Colunas de `trilha.incidente_seguranca`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `detectado_em` | `timestamptz` | não | - | - | - | Não |
| `descricao` | `text` | não | - | - | No máximo 4.000 caracteres | Pessoal (R) |
| `dados_afetados` | `text` | não | - | - | No máximo 2.000 caracteres | Pessoal (R) |
| `medidas_adotadas` | `text` | não | - | - | No máximo 4.000 caracteres | Não |
| `comunicado_anpd` | `boolean` | não | `false` | - | - | Não |
| `guardar_ate` | `date` | não | - | - | - | Não |

<a id="eobd-07-titular-afetado"></a>

### `trilha.titular_afetado`

**Tabela 72 – Colunas de `trilha.titular_afetado`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `incidente_id` | `uuid` | não | - | PK, FK → `trilha.incidente_seguranca` | - | Não |
| `colaborador_id` | `uuid` | não | - | PK, FK → `trilha.colaborador` | - | Pessoal |
| `comunicado_em` | `timestamptz` | sim | - | - | - | Não |

<a id="eobd-07-registro-auditoria"></a>

### `auditoria.registro_auditoria`

**Tabela 73 – Colunas de `auditoria.registro_auditoria`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `ator_id` | `uuid` | sim | - | FK → `trilha.colaborador` | - | Pessoal |
| `data_hora` | `timestamptz` | não | - | - | - | Não |
| `acao` | `varchar(40)` | não | - | - | Valores: `CONSULTA`, `CRIACAO`, `ALTERACAO`, `OCULTACAO`, `CONSULTA_IDENTIDADE`, `EXPORTACAO`, `ANONIMIZACAO`, `ELIMINACAO` | Não |
| `entidade` | `varchar(60)` | não | - | - | - | Não |
| `entidade_id` | `uuid` | não | - | - | - | Não |
| `ip_origem` | `varchar(45)` | sim | - | - | - | Pessoal |
| `detalhes` | `text` | sim | - | - | No máximo 4.000 caracteres | Pessoal (R) |
| `hash_anterior` | `varchar(64)` | não | - | - | Hash do registro anterior, que encadeia a trilha (ADR-12) | Não |

**Restrições da tabela `registro_auditoria`:**

- `ck_registro_auditoria_ip`: IP obrigatório quando há ator (RNF-005). `CHECK (ator_id IS NULL OR ip_origem IS NOT NULL)`
- `ck_registro_auditoria_hash`: SHA-256 em hexadecimal minúsculo. `CHECK (hash_anterior ~ '^[0-9a-f]{64}$')`

<a id="eobd-07-vinculo-confidencial"></a>

### `confidencial.vinculo_confidencial`

**Tabela 74 – Colunas de `confidencial.vinculo_confidencial`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `origem` | `varchar(40)` | não | - | - | Valores: `RESPOSTA`, `FEEDBACK` | Não |
| `referencia_id` | `uuid` | não | - | - | - | Não |
| `emissor_cifrado` | `bytea` | não | - | - | Identidade do emissor, cifrada na aplicação (AES-256-GCM, chave K_vinculo). Substitui o identificador do emissor em claro, sem chave estrangeira | Pessoal (C) |
| `criado_em` | `timestamptz` | não | - | - | - | Não |

**Restrições da tabela `vinculo_confidencial`:**

- `uk_vinculo_confidencial_referencia`: No máximo um vínculo por resposta ou feedback. `UNIQUE (origem, referencia_id)`

**Tabela 75 – Chaves estrangeiras do EOBD-07.** Todas ficam no script `V010`. As que apontam para outro módulo estão marcadas.

| Constraint | Coluna | Referencia | Ao excluir o registro pai | Outro módulo |
|---|---|---|---|---|
| `fk_compartilhamento_dados_categoria_id` | `compartilhamento_dados.categoria_id` | `trilha.categoria_dado (id)` | RESTRICT | - |
| `fk_bloqueio_legal_colaborador_id` | `bloqueio_legal.colaborador_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_consentimento_colaborador_id` | `consentimento.colaborador_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_consentimento_termo_id` | `consentimento.termo_id` | `trilha.termo_consentimento (id)` | RESTRICT | - |
| `fk_solicitacao_titular_titular_id` | `solicitacao_titular.titular_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_solicitacao_titular_responsavel_id` | `solicitacao_titular.responsavel_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_titular_afetado_incidente_id` | `titular_afetado.incidente_id` | `trilha.incidente_seguranca (id)` | CASCADE | - |
| `fk_titular_afetado_colaborador_id` | `titular_afetado.colaborador_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_registro_auditoria_ator_id` | `registro_auditoria.ator_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |

**Tabela 76 – Índices do EOBD-07.** Além dos índices das chaves primárias e das restrições `UNIQUE`. As colunas de chave estrangeira recebem índice porque o PostgreSQL não o cria sozinho.

| Índice | Tabela | Colunas | Condição | Para que serve |
|---|---|---|---|---|
| `ix_compartilhamento_dados_categoria_id` | `compartilhamento_dados` | `categoria_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_bloqueio_legal_colaborador_id` | `bloqueio_legal` | `colaborador_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_consentimento_colaborador_id` | `consentimento` | `colaborador_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_consentimento_termo_id` | `consentimento` | `termo_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_solicitacao_titular_status_prazo` | `solicitacao_titular` | `status`, `prazo` | - | Fila de solicitações por situação e prazo (UC-27) |
| `ix_solicitacao_titular_titular_id` | `solicitacao_titular` | `titular_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_solicitacao_titular_responsavel_id` | `solicitacao_titular` | `responsavel_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_titular_afetado_colaborador_id` | `titular_afetado` | `colaborador_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |
| `ix_registro_auditoria_entidade_entidade_id` | `registro_auditoria` | `entidade`, `entidade_id` | - | Histórico de um registro (RNF-005) |
| `ix_registro_auditoria_ator_id_data_hora` | `registro_auditoria` | `ator_id`, `data_hora` | - | Consulta por usuário e período (RNF-005) |
| `ix_registro_auditoria_data_hora` | `registro_auditoria` | `data_hora` | - | Verificação diária da cadeia de hash (ADR-12) |

---

## EOBD-08 – Notificações, lembretes e caixa de saída

| Campo | Valor |
|---|---|
| Identificador | `EOBD-08` |
| Título | Esquema operacional – Notificações, lembretes e caixa de saída |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Definir as 3 tabelas do módulo `notificacao`, com tipos, chaves, índices e restrições (1 delas são acréscimos físicos, sem classe no ECBD) |
| Público-alvo | Equipe de desenvolvimento e autores dos DCla (#103) |
| Autor(a) | Ana Luísa Pereira dos Santos |
| Revisor(a) | Verônica Ribeiro Oliveira Palmeira |
| Referências | DCD-08; DDC-08; DPac-02; ADR-05; ADR-06; RF-026, RF-037, RF-040 |
| Fonte | [DDC-08](../n3-componentes/DDC_Dicionarios_de_Classes.md) e [Decisões arquiteturais](../../Decisoes_Arquiteturais.md) |
| Script | [`V008__notificacao.sql`](../../eobd/V008__notificacao.sql) |
| Versão | 1.1 (08/12/2026) |

### Descrição

O módulo `notificacao` tem 3 tabelas no esquema `trilha`: `notificacao`, `preferencia_notificacao`, `caixa_saida_email`.

Acréscimos físicos, sem classe no ECBD: `caixa_saida_email`. Eles atendem decisões arquiteturais e estão na seção [Acréscimos ao modelo](#acréscimos-ao-modelo).

**Tabela 77 – Tabelas do EOBD-08.** Lista as tabelas do módulo, a classe de origem e o número de colunas.

| Tabela | Classe de origem | Colunas | O que guarda |
|---|---|---|---|
| [`trilha.notificacao`](#eobd-08-notificacao) | [`Notificacao`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-08-notificacao) | 8 | Notificações e lembretes enviados ou agendados (RF-026, RF-037, RF-040) |
| [`trilha.preferencia_notificacao`](#eobd-08-preferencia-notificacao) | [`PreferenciaNotificacao`](../n3-componentes/DDC_Dicionarios_de_Classes.md#ddc-08-preferencianotificacao) | 3 | Lembretes que cada usuário mantém ativos (RF-040) |
| [`trilha.caixa_saida_email`](#eobd-08-caixa-saida-email) | Acréscimo físico | 11 | Caixa de saída transacional de e-mails (ADR-06) |

<a id="eobd-08-notificacao"></a>

### `trilha.notificacao`

**Tabela 78 – Colunas de `trilha.notificacao`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | UUID v4 gerado pelo banco se a aplicação não informar | Não |
| `destinatario_id` | `uuid` | não | - | FK → `trilha.colaborador` | - | Pessoal |
| `tipo` | `varchar(40)` | não | - | - | Valores: `SESSAO_AGENDADA`, `LEMBRETE_SESSAO`, `AVALIACAO_PENDENTE`, `CHECKIN`, `PRAZO_PLANO`, `CICLO_ABERTO`, `RESPOSTA_OCULTADA`, `FEEDBACK_RECEBIDO`, `PLANO_PARA_CONFIRMAR` | Não |
| `entidade` | `varchar(60)` | não | - | - | - | Não |
| `entidade_id` | `uuid` | não | - | - | - | Não |
| `agendada_para` | `timestamptz` | não | - | - | - | Não |
| `enviada_em` | `timestamptz` | sim | - | - | - | Não |
| `lida` | `boolean` | não | `false` | - | - | Não |

**Restrições da tabela `notificacao`:**

- `ck_notificacao_envio`: Envio depois do agendamento. `CHECK (enviada_em IS NULL OR enviada_em >= agendada_para)`

<a id="eobd-08-preferencia-notificacao"></a>

### `trilha.preferencia_notificacao`

**Tabela 79 – Colunas de `trilha.preferencia_notificacao`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `colaborador_id` | `uuid` | não | - | PK, FK → `trilha.colaborador` | - | Pessoal |
| `tipo` | `varchar(40)` | não | - | PK | Valores: `SESSAO_AGENDADA`, `LEMBRETE_SESSAO`, `AVALIACAO_PENDENTE`, `CHECKIN`, `PRAZO_PLANO`, `CICLO_ABERTO`, `RESPOSTA_OCULTADA`, `FEEDBACK_RECEBIDO`, `PLANO_PARA_CONFIRMAR` | Não |
| `ativa` | `boolean` | não | `true` | - | - | Não |

<a id="eobd-08-caixa-saida-email"></a>

### `trilha.caixa_saida_email`

Caixa de saída transacional de e-mails (ADR-06). A ação de negócio grava a mensagem na mesma transação; uma rotina agendada envia por SMTP com TLS e marca o envio. O texto leva só o aviso e o link para o sistema, sem conteúdo de feedback nem identidade de emissor.

**Tabela 80 – Colunas de `trilha.caixa_saida_email`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `id` | `uuid` | não | `gen_random_uuid()` | PK | Identificador da mensagem | Não |
| `notificacao_id` | `uuid` | sim | - | FK → `trilha.notificacao` | Notificação que originou o e-mail. Nulo nos e-mails que não são notificações, como a redefinição de senha | Não |
| `destinatario_id` | `uuid` | não | - | FK → `trilha.colaborador` | Colaborador que recebe. O endereço é lido do cadastro no momento do envio, para não duplicar dado pessoal | Pessoal |
| `assunto` | `varchar(150)` | não | - | - | Assunto do e-mail, sem conteúdo de feedback | Não |
| `corpo` | `text` | não | - | - | Texto do aviso e link para o sistema; No máximo 2.000 caracteres | Não |
| `situacao` | `varchar(40)` | não | `'PENDENTE'` | - | PENDENTE, ENVIADO ou FALHA_DEFINITIVA; Valores: PENDENTE, ENVIADO, FALHA_DEFINITIVA | Não |
| `tentativas` | `integer` | não | `0` | - | Número de envios já tentados; Maior ou igual a zero | Não |
| `proxima_tentativa_em` | `timestamptz` | não | `now()` | - | Quando a rotina deve tentar de novo (espera crescente entre tentativas) | Não |
| `enviado_em` | `timestamptz` | sim | - | - | Momento do envio aceito pelo provedor | Não |
| `ultimo_erro` | `varchar(500)` | sim | - | - | Resumo do último erro do provedor, sem dado pessoal | Não |
| `criado_em` | `timestamptz` | não | `now()` | - | Momento em que a mensagem foi gravada | Não |

**Restrições da tabela `caixa_saida_email`:**

- `uk_caixa_saida_email_notificacao`: No máximo um e-mail por notificação. `UNIQUE (notificacao_id)`
- `ck_caixa_saida_email_envio`: enviado_em só existe quando a situação é ENVIADO. `CHECK ((situacao = 'ENVIADO') = (enviado_em IS NOT NULL))`

**Tabela 81 – Chaves estrangeiras do EOBD-08.** Todas ficam no script `V010`. As que apontam para outro módulo estão marcadas.

| Constraint | Coluna | Referencia | Ao excluir o registro pai | Outro módulo |
|---|---|---|---|---|
| `fk_notificacao_destinatario_id` | `notificacao.destinatario_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |
| `fk_preferencia_notificacao_colaborador_id` | `preferencia_notificacao.colaborador_id` | `trilha.colaborador (id)` | CASCADE | EOBD-01 |
| `fk_caixa_saida_email_notificacao_id` | `caixa_saida_email.notificacao_id` | `trilha.notificacao (id)` | CASCADE | - |
| `fk_caixa_saida_email_destinatario_id` | `caixa_saida_email.destinatario_id` | `trilha.colaborador (id)` | RESTRICT | EOBD-01 |

**Tabela 82 – Índices do EOBD-08.** Além dos índices das chaves primárias e das restrições `UNIQUE`. As colunas de chave estrangeira recebem índice porque o PostgreSQL não o cria sozinho.

| Índice | Tabela | Colunas | Condição | Para que serve |
|---|---|---|---|---|
| `ix_notificacao_destinatario_id_lida` | `notificacao` | `destinatario_id`, `lida` | - | Notificações não lidas de um usuário; também serve à chave estrangeira |
| `ix_notificacao_agendada_para_parcial` | `notificacao` | `agendada_para` | `WHERE enviada_em IS NULL` | Rotina de envio dos lembretes (UC-31) |
| `ix_caixa_saida_email_pendentes` | `caixa_saida_email` | `proxima_tentativa_em` | `WHERE situacao = 'PENDENTE'` | A rotina de envio lê só as pendentes, por ordem de tentativa |
| `ix_caixa_saida_email_destinatario_id` | `caixa_saida_email` | `destinatario_id` | - | Chave estrangeira (o PostgreSQL não cria índice sozinho) |

---

## EOBD-09 – Tabelas técnicas

| Campo | Valor |
|---|---|
| Identificador | `EOBD-09` |
| Título | Esquema operacional – Tabelas técnicas |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Definir as tabelas técnicas das bibliotecas de sessão e de trava de rotinas, que não representam conceitos do domínio |
| Público-alvo | Equipe de desenvolvimento e autores dos DCla (#103) |
| Autor(a) | Ana Luísa Pereira dos Santos |
| Revisor(a) | Verônica Ribeiro Oliveira Palmeira |
| Referências | DPac-02; ADR-05; ADR-06; ADR-08 |
| Fonte | [Decisões arquiteturais](../../Decisoes_Arquiteturais.md), ADR-06 e ADR-08, e [DPac](../n2-containers/DPac_Pacotes.md), decisão D-05 |
| Script | [`V009__compartilhado.sql`](../../eobd/V009__compartilhado.sql) |
| Versão | 1.1 (08/12/2026) |

### Descrição

O módulo `compartilhado` não tem entidade do domínio (DPac, Tabela 5). Suas três tabelas pertencem às bibliotecas que o ADR-08 (sessão no PostgreSQL, Spring Session JDBC) e o ADR-06 (trava das rotinas) escolhem. Ficam só no EOBD, no esquema `trilha`, e a estrutura segue o script de cada biblioteca, com os nomes das colunas na grafia dela.

**Tabela 83 – Tabelas do EOBD-09.** Lista as tabelas do módulo, a classe de origem e o número de colunas.

| Tabela | Classe de origem | Colunas | O que guarda |
|---|---|---|---|
| [`trilha.spring_session`](#eobd-09-spring-session) | Acréscimo físico | 7 | Sessões HTTP do Spring Session JDBC (ADR-08) |
| [`trilha.spring_session_attributes`](#eobd-09-spring-session-attributes) | Acréscimo físico | 3 | Atributos de cada sessão (perfis, segundo fator concluído, token CSRF), serializados pela biblioteca |
| [`trilha.shedlock`](#eobd-09-shedlock) | Acréscimo físico | 4 | Trava das rotinas agendadas no banco, para que só uma instância execute cada rotina (ADR-06, item 3) |

<a id="eobd-09-spring-session"></a>

### `trilha.spring_session`

Sessões HTTP do Spring Session JDBC (ADR-08). A estrutura é a da biblioteca; os tamanhos acompanham o script da versão adotada.

**Tabela 84 – Colunas de `trilha.spring_session`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `primary_id` | `char(36)` | não | - | PK | Identificador interno da sessão | Não |
| `session_id` | `char(36)` | não | - | - | Identificador opaco enviado no cookie `SESSION`; trocado a cada login e elevação de privilégio | Não |
| `creation_time` | `bigint` | não | - | - | Criação, em milissegundos (limite de 24 h) | Não |
| `last_access_time` | `bigint` | não | - | - | Último acesso, em milissegundos (limite de 1 h de inatividade) | Não |
| `max_inactive_interval` | `integer` | não | - | - | Inatividade máxima, em segundos | Não |
| `expiry_time` | `bigint` | não | - | - | Expiração, em milissegundos | Não |
| `principal_name` | `varchar(100)` | sim | - | - | Identificação do usuário autenticado | Pessoal |

**Restrições da tabela `spring_session`:**

- `spring_session_ix1`: Um identificador por sessão. `UNIQUE (session_id)`

<a id="eobd-09-spring-session-attributes"></a>

### `trilha.spring_session_attributes`

Atributos de cada sessão (perfis, segundo fator concluído, token CSRF), serializados pela biblioteca.

**Tabela 85 – Colunas de `trilha.spring_session_attributes`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `session_primary_id` | `char(36)` | não | - | PK, FK → `trilha.spring_session` | Sessão dona do atributo | Não |
| `attribute_name` | `varchar(200)` | não | - | PK | Nome do atributo | Não |
| `attribute_bytes` | `bytea` | não | - | - | Valor serializado | Não |

<a id="eobd-09-shedlock"></a>

### `trilha.shedlock`

Trava das rotinas agendadas no banco, para que só uma instância execute cada rotina (ADR-06, item 3). Estrutura da biblioteca ShedLock.

**Tabela 86 – Colunas de `trilha.shedlock`.** Tipo físico, obrigatoriedade, chaves e restrições de cada coluna.

| Coluna | Tipo | Nulo | Padrão | Chave | Restrições e observações | Dado pessoal |
|---|---|---|---|---|---|---|
| `name` | `varchar(64)` | não | - | PK | Nome da rotina | Não |
| `lock_until` | `timestamptz` | não | - | - | Trava vale até este momento | Não |
| `locked_at` | `timestamptz` | não | - | - | Momento em que a trava foi tomada | Não |
| `locked_by` | `varchar(255)` | não | - | - | Instância que tomou a trava | Não |

**Tabela 87 – Chaves estrangeiras do EOBD-09.** Todas ficam no script `V010`. As que apontam para outro módulo estão marcadas.

| Constraint | Coluna | Referencia | Ao excluir o registro pai | Outro módulo |
|---|---|---|---|---|
| `fk_spring_session_attributes_session_primary_id` | `spring_session_attributes.session_primary_id` | `trilha.spring_session (primary_id)` | CASCADE | - |

**Tabela 88 – Índices do EOBD-09.** Além dos índices das chaves primárias e das restrições `UNIQUE`. As colunas de chave estrangeira recebem índice porque o PostgreSQL não o cria sozinho.

| Índice | Tabela | Colunas | Condição | Para que serve |
|---|---|---|---|---|
| `spring_session_ix2` | `spring_session` | `expiry_time` | - | Limpeza das sessões expiradas |
| `spring_session_ix3` | `spring_session` | `principal_name` | - | Encerrar todas as sessões de um colaborador desligado ou com senha trocada (ADR-08, item 5) |

---

## Tratamento físico do anonimato e dos dados pessoais

O tratamento do anonimato começa no modelo ER (seção 10) e na arquitetura ([ADR-10](../../Decisoes_Arquiteturais.md), com oito mecanismos). Esta seção mostra o que cada mecanismo vira no banco.

**Tabela 89 – Mecanismos do ADR-10 no banco.** Relaciona o mecanismo à medida física do EOBD. Os mecanismos 4, 6 e 8 (Nginx, serviço único de consulta e interface) não dependem do esquema de banco e não aparecem na tabela.

| Mecanismo (ADR-10) | Medida física | Onde |
|---|---|---|
| 1. Conteúdo sem identificação do emissor; vínculo em componente próprio | `resposta_avaliacao.avaliador_id` é nulo nos modos `CONFIDENCIAL` e `ANONIMO`. A identidade fica em `confidencial.vinculo_confidencial`, que só o papel `app_confidencial` lê e grava, e o emissor está cifrado (`emissor_cifrado`, K_vinculo). No modo anônimo nenhum vínculo é criado | EOBD-04, EOBD-07, `V012` |
| 2. Marcação do convite e gravação da resposta em transações separadas; resposta só com a data | `resposta_avaliacao.data_envio` é `date`, não `timestamptz`. `convite_avaliacao` não tem coluna com o momento da mudança de status. Não há chave estrangeira entre `resposta_avaliacao` e `convite_avaliacao` (decisão M-04) | EOBD-04 |
| 3. Registros da aplicação sem usuário junto com a resposta; registros de SQL desligados | Chaves `id` aleatórias (`gen_random_uuid()`), sem sequência nem UUID ordenado por tempo. `log_statement` e `log_min_duration_statement` desligados no servidor, para o texto das consultas não ir ao registro do banco | EOBD-04, implantação |
| 5. Auditoria sem o identificador da resposta anônima | `registro_auditoria` guarda `entidade` e `entidade_id`, sem ator, na criação da resposta anônima (`ck_registro_auditoria_ip` só exige IP quando há ator) | EOBD-07 |
| 7. Resultado consolidado só com o mínimo de respondentes | `configuracao_organizacao.min_respondentes` e `modalidade_ciclo.min_respondentes` com `CHECK (>= 3)`, os dois. O `resultado_consolidado` guarda `num_respostas`, e a regra de exibição é da aplicação | EOBD-01, EOBD-04 |

**Tabela 90 – Colunas cifradas ou guardadas como hash.** O que não pode ser lido em claro por quem acessa o banco.

| Coluna | Proteção | Chave ou algoritmo | Origem |
|---|---|---|---|
| `confidencial.vinculo_confidencial.emissor_cifrado` | Cifrada na aplicação (AES-256-GCM) | K_vinculo, só do componente de vínculo confidencial | ADR-10, ADR-11 |
| `trilha.convite_avaliacao.rascunho_cifrado` | Cifrada na aplicação (AES-256-GCM) | K_dados | ADR-11, ER |
| `trilha.colaborador.totp_segredo_cifrado` | Cifrada na aplicação (AES-256-GCM) | K_dados | ADR-07, ADR-11 |
| `trilha.colaborador.senha_hash` | Hash | Argon2id com sal | ADR-07 |
| `trilha.codigo_recuperacao.codigo_hash` | Hash | Argon2id | ADR-07 |
| `trilha.token_redefinicao_senha.token_hash` | Hash | SHA-256 do token enviado por e-mail | ADR-07 |
| `auditoria.registro_auditoria.hash_anterior` | Encadeamento | SHA-256 do registro anterior | ADR-12 |

Campos cifrados não podem ser pesquisados nem indexados pelo conteúdo (ADR-11). Nenhum caso de uso busca pelo vínculo ou pelo rascunho, e por isso nenhum índice foi criado sobre eles.

**Tabela 91 – Índices evitados de propósito.** Índices que ajudariam consultas, mas permitiriam ligar convite e resposta pela ordem física ou pelo tempo.

| Índice evitado | Motivo |
|---|---|
| `resposta_avaliacao (data_envio)` e `resposta_avaliacao (avaliado_id, data_envio)` | Permitiriam ordenar as respostas de um avaliado por data e cruzar com os convites respondidos naquele dia |
| Índice composto entre `convite_avaliacao` e `resposta_avaliacao` | Não há coluna em comum que sirva de chave entre as duas tabelas, de propósito (M-04) |
| Qualquer índice sobre `vinculo_confidencial.emissor_cifrado` | O valor é cifrado e aleatório; um índice não ajuda e só expõe a ordem |
| Qualquer coluna de momento de criação ou alteração em `resposta_avaliacao` e `item_resposta` | O ER já registra só a data (seção 10, item 2) |

**Risco que continua.** Quem tem acesso administrativo direto ao servidor de banco poderia correlacionar a ordem física de gravação das linhas. O ADR-10 aceita esse risco, mitigado pelo acesso restrito à infraestrutura e pela auditoria do provedor. Também continua o fato de que `convite_avaliacao` e `resposta_avaliacao` têm em comum `modalidade_ciclo_id` e `avaliado_id`, e por isso o mínimo de respondentes (RN-005) é o que impede apontar quem respondeu.

**Retenção e eliminação.** A política de retenção (RF-062, UC-30) usa `categoria_dado.prazo_retencao_meses` e `acao_fim_prazo` (`ELIMINAR` ou `ANONIMIZAR`) e respeita `bloqueio_legal`. As exclusões em cascata do EOBD apagam a parte junto com o todo (por exemplo, as versões de um feedback eliminado); o resto é `RESTRICT`, e a rotina elimina na ordem certa. O colaborador não é apagado: ele passa à situação `ANONIMIZADO`, e a `registro_auditoria` continua apontando para ele.

**Tabela 92 – Colunas com dado pessoal, por tabela.** Resume a classificação do dicionário (seção 4.1) nas tabelas físicas. Em `Pessoal (R)` há risco de dado sensível por descuido de quem escreve (RF-018), e `Pessoal (C)` é identidade de acesso restrito.

| Tabela | Pessoal | Pessoal (R) | Pessoal (C) |
|---|---|---|---|
| `trilha.colaborador` | `id`, `matricula`, `nome`, `email`, `senha_hash`, `data_nascimento`, `data_admissao`, `data_desligamento`, `situacao`, `cargo_id`, `equipe_id`, `gestor_id` | `totp_segredo_cifrado` | - |
| `trilha.perfil_colaborador` | `colaborador_id`, `perfil`, `concedido_em` | - | - |
| `trilha.equipe` | `gestor_id` | - | - |
| `trilha.importacao_cadastro` | `executada_por`, `log_erros` | - | - |
| `trilha.configuracao_organizacao` | `encarregado_nome`, `encarregado_contato` | - | - |
| `trilha.codigo_recuperacao` | `colaborador_id` | - | - |
| `trilha.token_redefinicao_senha` | `colaborador_id` | - | - |
| `trilha.competencia_atribuida` | `colaborador_id`, `atribuida_por` | `justificativa` | - |
| `trilha.questionario` | `criado_por` | - | - |
| `trilha.pergunta` | `colaborador_alvo_id` | - | - |
| `trilha.fato` | `autor_id`, `observado_id`, `data_ocorrencia` | `descricao` | `relator_id` |
| `trilha.feedback` | `emissor_id`, `receptor_colaborador_id`, `tipo`, `postura_receptor`, `agregou_valor` | - | - |
| `trilha.versao_feedback` | `criada_por` | `descricao`, `acao_comportamento`, `resultados`, `repercussao`, `aspecto_positivo`, `problema`, `reflexao` | - |
| `trilha.membro_feedback_equipe` | `colaborador_id` | - | - |
| `trilha.destinatario_visibilidade` | `colaborador_id` | - | - |
| `trilha.disponibilidade_agenda` | `colaborador_id`, `inicio`, `fim` | - | - |
| `trilha.termo_ofensivo` | `cadastrado_por` | - | - |
| `trilha.replica` | `autor_id` | `texto` | - |
| `trilha.solicitacao_feedback` | `solicitante_id` | `tema` | - |
| `trilha.destinatario_solicitacao` | `destinatario_id` | - | - |
| `trilha.sessao_feedback` | `organizador_id` | `assunto`, `pauta_compartilhada` | - |
| `trilha.participante_sessao` | `colaborador_id` | `anotacao_privada` | - |
| `trilha.ciclo_avaliacao` | `criado_por` | - | - |
| `trilha.avaliado_ciclo` | `avaliado_id` | - | - |
| `trilha.objetivo_ciclo` | `avaliado_id` | `descricao` | - |
| `trilha.convite_avaliacao` | `avaliado_id`, `avaliador_id` | `rascunho_cifrado` | - |
| `trilha.resposta_avaliacao` | `avaliado_id`, `avaliador_id` | `motivo_ocultacao` | - |
| `trilha.item_resposta` | `valor_numerico`, `atingido` | `valor_texto` | - |
| `trilha.resultado_consolidado` | `avaliado_id`, `valor` | - | - |
| `trilha.meta` | `colaborador_id`, `status`, `criada_por` | `descricao` | - |
| `trilha.medicao_indicador` | `valor_observado`, `registrada_por` | - | - |
| `trilha.configuracao_check_in` | `gestor_id`, `colaborador_id` | - | - |
| `trilha.check_in` | `gestor_id`, `colaborador_id` | `anotacoes` | - |
| `trilha.plano_acao` | `receptor_id`, `emissor_id`, `gestor_id`, `resultado_final` | `conclusao` | - |
| `trilha.acao_plano` | `responsavel_id` | `descricao` | - |
| `trilha.ponto_monitoramento` | - | `resultado` | - |
| `trilha.bloqueio_legal` | `colaborador_id`, `numero_processo` | - | - |
| `trilha.consentimento` | `colaborador_id`, `concedido_em`, `revogado_em` | - | - |
| `trilha.solicitacao_titular` | `titular_id`, `tipo`, `responsavel_id` | `resposta` | - |
| `trilha.incidente_seguranca` | - | `descricao`, `dados_afetados` | - |
| `trilha.titular_afetado` | `colaborador_id` | - | - |
| `auditoria.registro_auditoria` | `ator_id`, `ip_origem` | `detalhes` | - |
| `confidencial.vinculo_confidencial` | - | - | `emissor_cifrado` |
| `trilha.notificacao` | `destinatario_id` | - | - |
| `trilha.preferencia_notificacao` | `colaborador_id` | - | - |
| `trilha.caixa_saida_email` | `destinatario_id` | - | - |
| `trilha.spring_session` | `principal_name` | - | - |

---

## Acréscimos ao modelo

O [ADR-07](../../Decisoes_Arquiteturais.md), o ADR-06 e o ADR-08 pedem itens que o modelo ER 1.2 e o dicionário não têm. O EOBD os cria só no esquema físico, sem alterar o ECBD (decisão D-10).

**Tabela 93 – Acréscimos físicos.** Tudo o que o EOBD tem além das 56 entidades do ER.

| Acréscimo | Tabela | Origem | Observação |
|---|---|---|---|
| Segredo do autenticador TOTP, cifrado | `colaborador.totp_segredo_cifrado` | ADR-07, item 2 | O indicador de segundo fator ativo já existe (`dois_fatores_ativo`) |
| Códigos de recuperação em hash (10 por cadastro) | `codigo_recuperacao` | ADR-07, item 2 | De uso único |
| Token de redefinição de senha (hash, 1 hora) | `token_redefinicao_senha` | ADR-07, item 4 | **Proposta do EOBD.** O ADR-07 pede o link de uso único, mas a seção 5 do documento de decisões não lista esta tabela. Se o grupo preferir, a validade pode ficar só na aplicação |
| Caixa de saída de e-mails | `caixa_saida_email` | ADR-06, item 2 | Ver decisão D-09 |
| Sessões HTTP | `spring_session` e `spring_session_attributes` | ADR-08 | Estrutura da biblioteca |
| Trava das rotinas agendadas | `shedlock` | ADR-06, item 3 | Estrutura da biblioteca |

---

## Scripts SQL e verificação

Os scripts ficam em [`docs/arquitetura/eobd/`](../../eobd/). Têm o formato de migração do Flyway (`V<número>__<descrição>.sql`, ADR-05) e, na implementação, vão para o pacote `db.migration` do `trilha-api` ([DPac](../n2-containers/DPac_Pacotes.md), Tabela 6).

**Tabela 94 – Scripts e ordem de aplicação.**

| Script | O que faz |
|---|---|
| `V001__esquemas_e_papeis.sql` | Cria os esquemas `trilha`, `confidencial` e `auditoria` e os papéis `app` e `app_confidencial` |
| `V002__organizacao.sql` | Cria as 8 tabelas do EOBD-01 |
| `V003__competencias.sql` | Cria as 5 tabelas do EOBD-02 |
| `V004__feedback.sql` | Cria as 14 tabelas do EOBD-03 |
| `V005__avaliacao.sql` | Cria as 9 tabelas do EOBD-04 |
| `V006__desenvolvimento.sql` | Cria as 10 tabelas do EOBD-05 |
| `V007__privacidade.sql` | Cria as 10 tabelas do EOBD-07 e a *trigger* que torna a auditoria somente de inclusão |
| `V008__notificacao.sql` | Cria as 3 tabelas do EOBD-08 |
| `V009__compartilhado.sql` | Cria as 3 tabelas do EOBD-09 |
| `V010__chaves_estrangeiras.sql` | Cria as 113 chaves estrangeiras, todas depois das tabelas, por causa das referências cíclicas |
| `V011__indices.sql` | Cria os índices que não vêm de chave primária nem de `UNIQUE` |
| `V012__permissoes.sql` | Aplica as permissões por papel (ADR-05) |

**Verificação feita.** Os 12 scripts foram aplicados, em ordem, num banco vazio do PostgreSQL 16 (versão disponível para o teste; o sistema usa a 17, e os recursos usados existem desde a 15), sem erro. O resultado foi: 62 tabelas, 113 chaves estrangeiras, 118 restrições `CHECK` e 181 índices, contando os de chave primária e de `UNIQUE`. Depois, testes conferiram as permissões (o papel `app` não lê o esquema `confidencial`, o papel `app_confidencial` lê, o papel `app` não altera a auditoria, e a *trigger* bloqueia `TRUNCATE` até para o dono) e 28 casos conferiram as restrições e a inclusão do primeiro colaborador e da primeira equipe, que recusaram os casos inválidos (por exemplo, fato com dois observados, feedback formal sem ciclo, item de resposta sem valor ou com dois valores, e vínculo confidencial duplicado) e aceitaram os válidos. As tabelas das bibliotecas (`spring_session`, `spring_session_attributes` e `shedlock`) foram escritas conforme os scripts delas e precisam ser comparadas com os da versão adotada antes da implantação (decisão D-12).

---

## Decisões e observações

- **D-01 – Fonte.** As tabelas seguem o [DDC](../n3-componentes/DDC_Dicionarios_de_Classes.md) 1.0, que segue o modelo ER 1.2 e o dicionário de dados 1.2. As 56 entidades do ER viram 56 tabelas, uma para cada, no módulo do DPac. Os acréscimos físicos (seção [Acréscimos ao modelo](#acréscimos-ao-modelo)) somam 6 tabelas, num total de 62.
- **D-02 – Local dos arquivos.** O documento fica em `n4-codigo/`, como o guia de padrões ([Padroes.md](../../Padroes.md)) define para o EOBD, e os scripts SQL ficam em `docs/arquitetura/eobd/`, onde a issue #102 e o README os previam.
- **D-03 – Tipos.** Seguem o ADR-05 (Tabela 1). Dois pontos vêm de escolha do EOBD: as enumerações usam `varchar(40)`, e os decimais usam `numeric(12,3)` (o dicionário só dá as 3 casas do peso; as demais colunas `decimal` usam a mesma precisão porque a escala varia por pergunta). Os tamanhos marcados com asterisco no dicionário são propostas do próprio dicionário, que o ER não define, e o EOBD os usa como estão.
- **D-04 – Emissor do vínculo confidencial cifrado.** O dicionário traz `VinculoConfidencial.emissor_id` como chave estrangeira. O ADR-11 manda cifrar o vínculo com a chave K_vinculo, e um valor cifrado não pode ser chave estrangeira. Por isso a coluna vira `emissor_cifrado` (`bytea`), sem chave estrangeira, e a integridade fica com o componente de vínculo confidencial. A consequência é que a retenção e a anonimização de um colaborador não encontram os vínculos dele por consulta ao banco: precisam do componente que tem a chave.
- **D-05 – Rascunho da avaliação cifrado.** O dicionário traz `rascunho_cifrado` como `text`. O ADR-05 manda `bytea` para campo cifrado, e a coluna usa `bytea`.
- **D-06 – Chaves estrangeiras e exclusão.** Todas as chaves estrangeiras são criadas no `V010`, depois das tabelas, para tratar a criação das referências cíclicas. A inclusão dos dados tem o mesmo problema entre `colaborador` e `equipe`: o colaborador exige uma equipe, e a equipe exige um gestor. Por isso `fk_colaborador_equipe_id` e `fk_equipe_gestor_id` são `DEFERRABLE INITIALLY DEFERRED`, e a verificação acontece no fim da transação. Nessas duas, a exclusão usa `NO ACTION`, que impede apagar o registro pai como `RESTRICT`, mas só no fim da transação (o `RESTRICT` não pode ser adiado). Assim, a primeira equipe e o primeiro colaborador entram na mesma transação (UC-01, UC-02). A exclusão em cascata só vale na composição. A rotina de retenção respeita o bloqueio legal e elimina na ordem certa.
- **D-07 – Restrições vindas das regras do dicionário.** As regras de validação que o banco consegue garantir sozinho viraram `CHECK` ou `UNIQUE`: exatamente um entre dois campos, escopo da meta, ciclo só no feedback formal, ordem única das perguntas, e outras (ver as restrições da tabela em cada item). As que dependem de outro registro (por exemplo, "o avaliado deve estar no ciclo") ou do perfil do usuário ficam na aplicação, e o DDC continua sendo a fonte delas.
- **D-08 – Auditoria protegida além do ADR-05.** O ADR-05 revoga `UPDATE`, `DELETE` e `TRUNCATE` do papel `app`. O EOBD acrescenta uma *trigger* que bloqueia essas operações até para o dono das tabelas, porque o RNF-005 pede trilha inalterável.
- **D-09 – Caixa de saída de e-mails só no EOBD.** O DPac (decisão D-05) previa a tabela de saída no DCD-08 e no DDC-08, mas o DCD (decisão D-07) a deixou para o EOBD-08, por ser tabela técnica do módulo `notificacao`. O EOBD segue o DCD. O DPac continua dizendo o contrário e precisa de um ajuste de texto, a combinar com a autora do DPac.
- **D-10 – Acréscimos fora do ECBD.** O ADR pede que os acréscimos do ADR-07 sejam registrados como inconsistência resolvida no dicionário de dados (seção 5.2). O EOBD não altera o dicionário, que é de outro artefato; a linha de registro fica como pendência do grupo.
- **D-11 – Pendências do ECBD.** Os 8 pontos que outros artefatos pediram ao modelo (comentário do PR #137: `mensagem` na solicitação de feedback, `prazo_resposta` no ciclo, `titulo` no plano, prazo de retenção vazio, protocolo da solicitação do titular, origem e situação do incidente, execução da rotina de retenção e status "aguardando confirmação" da meta) também mudariam o esquema físico. Não foram aplicados, para o EOBD continuar igual ao DDC. Se o grupo os aprovar, entram no ER, no dicionário, no DCD, no DDC e neste EOBD no mesmo PR.
- **D-12 – Tabelas das bibliotecas.** `spring_session`, `spring_session_attributes` e `shedlock` seguem a estrutura que cada biblioteca usa, com os tamanhos que conheço dos scripts delas. Não foram comparadas com os scripts da versão adotada, porque a implementação ainda não escolheu as versões. Antes de aplicar, a equipe deve compará-las.
- **D-13 – `Fato.relator_id` em claro.** O dicionário classifica `Fato.relator_id` como `Pessoal (C)`, mas o ADR-11 só manda cifrar o vínculo confidencial, o rascunho e o segredo TOTP. A coluna fica em claro na tabela `fato`, protegida só por regra da aplicação (RF-012). Se o grupo quiser o mesmo nível do vínculo confidencial, precisa decidir se ela passa para o esquema `confidencial` ou se é cifrada.
- **D-14 – Eliminação de vínculos.** O ADR-05 dá ao papel `app_confidencial` só leitura e inclusão. Quando a retenção eliminar uma resposta ou um feedback confidencial, o vínculo correspondente também deveria sair, e isso exige `DELETE`. O EOBD segue o ADR-05 (sem `DELETE`) e deixa o ponto para o grupo decidir.
- **D-15 – Versão do PostgreSQL no teste.** O teste usou o PostgreSQL 16. O ADR-05 manda a 17. Os recursos usados (`gen_random_uuid()`, `NULLS NOT DISTINCT`, `num_nonnulls`) existem nas duas, e o teste deve ser repetido na 17 quando houver ambiente.

---

## Atendimento aos itens da issue

**Tabela 95 – Itens da issue #102.** Mostra onde cada item é atendido.

| Item da issue | Situação | Onde |
|---|---|---|
| Para cada ECBD da #99 | Atendido | EOBD-01 a EOBD-08, um por módulo com DCD/DDC, e EOBD-09 para as tabelas técnicas |
| Tabelas com atributos, tipos e tamanhos no SGBD escolhido (#80) | Atendido: PostgreSQL 17 | Tabelas de colunas de cada item, Tabela 1 (tipos) |
| Chaves primárias, estrangeiras, índices e restrições (`NOT NULL`, `UNIQUE`, `CHECK`) | Atendido | Tabelas de colunas, de chaves estrangeiras e de índices de cada item; restrições da tabela |
| Tratamento físico do anonimato e de dados pessoais (criptografia, separação de tabelas) | Atendido | Seções [Esquemas, papéis e permissões](#esquemas-papéis-e-permissões) e [Tratamento físico do anonimato e dos dados pessoais](#tratamento-físico-do-anonimato-e-dos-dados-pessoais) |
| (Opcional) script DDL em `docs/arquitetura/eobd/` | Atendido | [`docs/arquitetura/eobd/`](../../eobd/), 12 scripts |

---

## Referências

- POSTGRESQL GLOBAL DEVELOPMENT GROUP. [PostgreSQL 17 Documentation](https://www.postgresql.org/docs/17/). Tipos de dados, restrições, índices, esquemas e privilégios.
- LARMAN, C. *Utilizando UML e Padrões: uma introdução à análise e ao projeto orientados a objetos e ao desenvolvimento iterativo*. 3. ed. Porto Alegre: Bookman, 2007. Cap. 13 (arquitetura lógica em camadas e persistência).
- BRASIL. [Lei nº 13.709, de 14 de agosto de 2018](https://www.planalto.gov.br/ccivil_03/_ato2015-2018/2018/lei/l13709.htm) – Lei Geral de Proteção de Dados Pessoais (LGPD). Arts. 6º e 46 (princípios e segurança).
- ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para gerar o EOBD e os scripts SQL a partir da issue #102, do DDC (#99), das decisões arquiteturais (#80) e do DPac (#90). Questão: Apêndice II, Seção II.14.

**Fontes internas do projeto**

- [DDC – Dicionários de classes](../n3-componentes/DDC_Dicionarios_de_Classes.md) e [DCD – Diagramas conceituais](../n3-componentes/DCD_Diagramas_Conceituais.md) (#99): classes, atributos e associações.
- [Decisões arquiteturais](../../Decisoes_Arquiteturais.md) (#80): ADR-05 (PostgreSQL e esquemas), ADR-06 (caixa de saída e agendador), ADR-07 (autenticação), ADR-08 (sessões), ADR-10 (anonimato), ADR-11 (criptografia) e ADR-12 (auditoria).
- [Diagramas de pacotes](../n2-containers/DPac_Pacotes.md) (#90): módulos, números e esquema de cada módulo.
- [Guia de padrões](../../Padroes.md) (#79): identificadores e formato dos itens.
- [Modelo de domínio e ER](../../../modelagem/modelo-dados/Modelo_Dominio_ER.md) (#52), seção 10, e [dicionário de dados](../../../especificacao/Dicionario_de_Dados.md) (#53), seções 3 e 4.

---

## Histórico de revisões

| Versão | Data | Autor(a) | Alteração |
|---|---|---|---|
| 1.0 | 08/12/2026 | Ana Luísa Pereira dos Santos | Versão inicial (issue #102): EOBD-01 a EOBD-05, EOBD-07, EOBD-08 e EOBD-09, tratamento físico do anonimato e scripts SQL |
| 1.1 | 08/12/2026 | Ana Luísa Pereira dos Santos | Ajustes da revisão: chaves adiáveis entre colaborador e equipe (D-06), mínimo de respondentes da modalidade a partir de 3, regra de horário da disponibilidade, restrição única duplicada em `plano_acao`, índices redundantes e condição do período do ciclo |
