-- Sistema Web de Feedback e Gestão de Competências (Trilha) · 2ª Entrega · EOBD (#102)
-- EOBD-02 – Competências e questionários
-- PostgreSQL 17 (ADR-05). Migração do Flyway; não altere depois de aplicada, crie uma nova.

CREATE TABLE trilha.competencia (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    nome varchar(100) NOT NULL,
    descricao text NOT NULL,
    ativa boolean NOT NULL,
    CONSTRAINT pk_competencia PRIMARY KEY (id),
    CONSTRAINT uk_competencia_nome UNIQUE (nome),
    CONSTRAINT ck_competencia_descricao_tam CHECK (char_length(descricao) <= 2000)
);
COMMENT ON TABLE trilha.competencia IS 'Comportamentos observáveis esperados pela organização (RF-005).';

CREATE TABLE trilha.cargo_competencia (
    cargo_id uuid NOT NULL,
    competencia_id uuid NOT NULL,
    peso numeric(12,3),
    CONSTRAINT pk_cargo_competencia PRIMARY KEY (cargo_id, competencia_id),
    CONSTRAINT ck_cargo_competencia_peso CHECK (peso >= 0)
);
COMMENT ON TABLE trilha.cargo_competencia IS 'Competências fixas de cada cargo (RF-005).';

CREATE TABLE trilha.competencia_atribuida (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    colaborador_id uuid NOT NULL,
    competencia_id uuid NOT NULL,
    atribuida_por uuid NOT NULL,
    data_inicio date NOT NULL,
    data_fim date,
    justificativa text,
    CONSTRAINT pk_competencia_atribuida PRIMARY KEY (id),
    CONSTRAINT ck_competencia_atribuida_justificativa_tam CHECK (char_length(justificativa) <= 1000),
    CONSTRAINT ck_competencia_atribuida_periodo CHECK (data_fim IS NULL OR data_fim >= data_inicio)
);
COMMENT ON TABLE trilha.competencia_atribuida IS 'Competência específica atribuída pelo gestor a um colaborador, além das fixas do cargo (RF-006). A atribuição a um grupo gera uma linha por membro.';
COMMENT ON COLUMN trilha.competencia_atribuida.colaborador_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.competencia_atribuida.atribuida_por IS 'Dado pessoal';
COMMENT ON COLUMN trilha.competencia_atribuida.justificativa IS 'Dado pessoal (R)';

CREATE TABLE trilha.questionario (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    titulo varchar(150) NOT NULL,
    descricao text,
    eh_modelo boolean NOT NULL,
    eh_padrao_organizacao boolean NOT NULL,
    versao integer NOT NULL,
    questionario_origem_id uuid,
    criado_por uuid NOT NULL,
    criado_em timestamptz NOT NULL,
    CONSTRAINT pk_questionario PRIMARY KEY (id),
    CONSTRAINT ck_questionario_descricao_tam CHECK (char_length(descricao) <= 2000),
    CONSTRAINT ck_questionario_versao CHECK (versao >= 1),
    CONSTRAINT ck_questionario_origem_propria CHECK (questionario_origem_id IS NULL OR questionario_origem_id <> id)
);
COMMENT ON TABLE trilha.questionario IS 'Conjunto de perguntas reutilizável (RF-007, RF-008).';
COMMENT ON COLUMN trilha.questionario.criado_por IS 'Dado pessoal';

CREATE TABLE trilha.pergunta (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    questionario_id uuid NOT NULL,
    competencia_id uuid,
    cargo_id uuid,
    colaborador_alvo_id uuid,
    enunciado text NOT NULL,
    tipo_resposta varchar(40) NOT NULL,
    escala_min integer,
    escala_max integer,
    peso numeric(12,3),
    ordem integer NOT NULL,
    obrigatoria boolean NOT NULL,
    CONSTRAINT pk_pergunta PRIMARY KEY (id),
    CONSTRAINT uk_pergunta_ordem UNIQUE (questionario_id, ordem),
    CONSTRAINT ck_pergunta_enunciado_tam CHECK (char_length(enunciado) <= 1000),
    CONSTRAINT ck_pergunta_tipo_resposta CHECK (tipo_resposta IN ('ESCALA_ORDINAL', 'NUMERICO', 'ATINGIDO_NAO_ATINGIDO', 'TEXTO_LIVRE')),
    CONSTRAINT ck_pergunta_peso CHECK (peso >= 0),
    CONSTRAINT ck_pergunta_ordem CHECK (ordem >= 1),
    CONSTRAINT ck_pergunta_escala CHECK (escala_min IS NULL OR escala_max IS NULL OR escala_min < escala_max),
    CONSTRAINT ck_pergunta_escala_ordinal CHECK (tipo_resposta <> 'ESCALA_ORDINAL' OR (escala_min IS NOT NULL AND escala_max IS NOT NULL))
);
COMMENT ON TABLE trilha.pergunta IS 'Item de um questionário (RF-007 a RF-009).';
COMMENT ON COLUMN trilha.pergunta.colaborador_alvo_id IS 'Dado pessoal';
