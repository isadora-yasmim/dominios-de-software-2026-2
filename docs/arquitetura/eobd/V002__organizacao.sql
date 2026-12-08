-- Sistema Web de Feedback e Gestão de Competências (Trilha) · 2ª Entrega · EOBD (#102)
-- EOBD-01 – Organização, usuários e acesso
-- PostgreSQL 17 (ADR-05). Migração do Flyway; não altere depois de aplicada, crie uma nova.

CREATE TABLE trilha.colaborador (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    matricula varchar(30) NOT NULL,
    nome varchar(150) NOT NULL,
    email varchar(254) NOT NULL,
    senha_hash varchar(255) NOT NULL,
    dois_fatores_ativo boolean NOT NULL,
    totp_segredo_cifrado bytea,
    falhas_login_consecutivas integer NOT NULL,
    login_bloqueado_ate timestamptz,
    data_nascimento date NOT NULL,
    data_admissao date NOT NULL,
    data_desligamento date,
    situacao varchar(40) NOT NULL,
    cargo_id uuid NOT NULL,
    equipe_id uuid NOT NULL,
    gestor_id uuid,
    CONSTRAINT pk_colaborador PRIMARY KEY (id),
    CONSTRAINT uk_colaborador_matricula UNIQUE (matricula),
    CONSTRAINT uk_colaborador_email UNIQUE (email),
    CONSTRAINT ck_colaborador_falhas_login_consecutivas CHECK (falhas_login_consecutivas BETWEEN 0 AND 100),
    CONSTRAINT ck_colaborador_situacao CHECK (situacao IN ('ATIVO', 'AFASTADO', 'DESLIGADO', 'ANONIMIZADO')),
    CONSTRAINT ck_colaborador_gestor_proprio CHECK (gestor_id IS NULL OR gestor_id <> id),
    CONSTRAINT ck_colaborador_email_minusculo CHECK (email = lower(email)),
    CONSTRAINT ck_colaborador_datas_vinculo CHECK (data_desligamento IS NULL OR data_desligamento >= data_admissao),
    CONSTRAINT ck_colaborador_desligado CHECK (situacao <> 'DESLIGADO' OR data_desligamento IS NOT NULL)
);
COMMENT ON TABLE trilha.colaborador IS 'Pessoa da organização cadastrada no sistema (RF-001). Guarda a hierarquia pelo autorrelacionamento `gestor_id`.';
COMMENT ON COLUMN trilha.colaborador.id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.colaborador.matricula IS 'Dado pessoal';
COMMENT ON COLUMN trilha.colaborador.nome IS 'Dado pessoal';
COMMENT ON COLUMN trilha.colaborador.email IS 'Dado pessoal';
COMMENT ON COLUMN trilha.colaborador.senha_hash IS 'Dado pessoal';
COMMENT ON COLUMN trilha.colaborador.totp_segredo_cifrado IS 'Dado pessoal (R); cifrado na aplicação (K_dados)';
COMMENT ON COLUMN trilha.colaborador.data_nascimento IS 'Dado pessoal';
COMMENT ON COLUMN trilha.colaborador.data_admissao IS 'Dado pessoal';
COMMENT ON COLUMN trilha.colaborador.data_desligamento IS 'Dado pessoal';
COMMENT ON COLUMN trilha.colaborador.situacao IS 'Dado pessoal';
COMMENT ON COLUMN trilha.colaborador.cargo_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.colaborador.equipe_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.colaborador.gestor_id IS 'Dado pessoal';

CREATE TABLE trilha.perfil_colaborador (
    colaborador_id uuid NOT NULL,
    perfil varchar(40) NOT NULL,
    concedido_em date NOT NULL,
    CONSTRAINT pk_perfil_colaborador PRIMARY KEY (colaborador_id, perfil),
    CONSTRAINT ck_perfil_colaborador_perfil CHECK (perfil IN ('COLABORADOR', 'GESTOR', 'RH', 'ADMINISTRADOR', 'DIRETORIA', 'ENCARREGADO'))
);
COMMENT ON TABLE trilha.perfil_colaborador IS 'Perfis de acesso de cada colaborador. Um colaborador pode acumular perfis (RF-003, decisão M-01).';
COMMENT ON COLUMN trilha.perfil_colaborador.colaborador_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.perfil_colaborador.perfil IS 'Dado pessoal';
COMMENT ON COLUMN trilha.perfil_colaborador.concedido_em IS 'Dado pessoal';

CREATE TABLE trilha.cargo (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    nome varchar(100) NOT NULL,
    descricao text,
    ativo boolean NOT NULL,
    CONSTRAINT pk_cargo PRIMARY KEY (id),
    CONSTRAINT uk_cargo_nome UNIQUE (nome),
    CONSTRAINT ck_cargo_descricao_tam CHECK (char_length(descricao) <= 2000)
);
COMMENT ON TABLE trilha.cargo IS 'Função formal ocupada pelo colaborador (RF-001).';

CREATE TABLE trilha.equipe (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    nome varchar(100) NOT NULL,
    gestor_id uuid NOT NULL,
    equipe_superior_id uuid,
    ativa boolean NOT NULL,
    CONSTRAINT pk_equipe PRIMARY KEY (id),
    CONSTRAINT uk_equipe_nome_superior UNIQUE NULLS NOT DISTINCT (nome, equipe_superior_id),
    CONSTRAINT ck_equipe_superior_propria CHECK (equipe_superior_id IS NULL OR equipe_superior_id <> id)
);
COMMENT ON TABLE trilha.equipe IS 'Grupo de colaboradores sob um gestor. Pode estar dentro de outra equipe (RF-001).';
COMMENT ON COLUMN trilha.equipe.gestor_id IS 'Dado pessoal';

CREATE TABLE trilha.importacao_cadastro (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    executada_por uuid NOT NULL,
    data_hora timestamptz NOT NULL,
    arquivo varchar(255) NOT NULL,
    linhas_importadas integer NOT NULL,
    linhas_com_erro integer NOT NULL,
    log_erros text,
    CONSTRAINT pk_importacao_cadastro PRIMARY KEY (id),
    CONSTRAINT ck_importacao_cadastro_linhas_importadas CHECK (linhas_importadas >= 0),
    CONSTRAINT ck_importacao_cadastro_linhas_com_erro CHECK (linhas_com_erro >= 0)
);
COMMENT ON TABLE trilha.importacao_cadastro IS 'Registro de cada importação de cadastro por planilha (RF-002).';
COMMENT ON COLUMN trilha.importacao_cadastro.executada_por IS 'Dado pessoal';
COMMENT ON COLUMN trilha.importacao_cadastro.log_erros IS 'Dado pessoal';

CREATE TABLE trilha.configuracao_organizacao (
    id integer NOT NULL,
    nome_organizacao varchar(150) NOT NULL,
    min_respondentes integer NOT NULL DEFAULT 3,
    retencao_pos_desligamento_meses integer NOT NULL DEFAULT 60,
    aviso_privacidade text NOT NULL,
    encarregado_nome varchar(150) NOT NULL,
    encarregado_contato varchar(254) NOT NULL,
    url_canal_denuncia varchar(2048),
    declaracao_acessibilidade text NOT NULL,
    CONSTRAINT pk_configuracao_organizacao PRIMARY KEY (id),
    CONSTRAINT ck_configuracao_organizacao_min_respondentes CHECK (min_respondentes >= 3),
    CONSTRAINT ck_configuracao_organizacao_retencao_pos_desligamento_meses CHECK (retencao_pos_desligamento_meses >= 1),
    CONSTRAINT ck_configuracao_organizacao_aviso_privacidade_tam CHECK (char_length(aviso_privacidade) <= 20000),
    CONSTRAINT ck_configuracao_organizacao_declaracao_acessibilidade_tam CHECK (char_length(declaracao_acessibilidade) <= 20000),
    CONSTRAINT ck_configuracao_organizacao_linha_unica CHECK (id = 1)
);
COMMENT ON TABLE trilha.configuracao_organizacao IS 'Configurações gerais. Tem uma única linha, porque cada instalação atende uma organização (RN-010, decisão M-06).';
COMMENT ON COLUMN trilha.configuracao_organizacao.encarregado_nome IS 'Dado pessoal';
COMMENT ON COLUMN trilha.configuracao_organizacao.encarregado_contato IS 'Dado pessoal';

CREATE TABLE trilha.codigo_recuperacao (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    colaborador_id uuid NOT NULL,
    codigo_hash varchar(255) NOT NULL,
    criado_em timestamptz NOT NULL DEFAULT now(),
    usado_em timestamptz,
    CONSTRAINT pk_codigo_recuperacao PRIMARY KEY (id)
);
COMMENT ON TABLE trilha.codigo_recuperacao IS 'Códigos de recuperação do segundo fator, de uso único, guardados só como hash (ADR-07, item 2). São 10 por cadastro do autenticador.';
COMMENT ON COLUMN trilha.codigo_recuperacao.colaborador_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.codigo_recuperacao.codigo_hash IS 'guardado só como hash';

CREATE TABLE trilha.token_redefinicao_senha (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    colaborador_id uuid NOT NULL,
    token_hash varchar(64) NOT NULL,
    criado_em timestamptz NOT NULL DEFAULT now(),
    expira_em timestamptz NOT NULL,
    usado_em timestamptz,
    CONSTRAINT pk_token_redefinicao_senha PRIMARY KEY (id),
    CONSTRAINT uk_token_redefinicao_senha_hash UNIQUE (token_hash),
    CONSTRAINT ck_token_redefinicao_senha_hash CHECK (token_hash ~ '^[0-9a-f]{64}$'),
    CONSTRAINT ck_token_redefinicao_senha_validade CHECK (expira_em > criado_em)
);
COMMENT ON TABLE trilha.token_redefinicao_senha IS 'Link de uso único para redefinir a senha, válido por 1 hora (ADR-07, item 4). Guarda só o hash do token enviado por e-mail.';
COMMENT ON COLUMN trilha.token_redefinicao_senha.colaborador_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.token_redefinicao_senha.token_hash IS 'guardado só como hash';
