-- Sistema Web de Feedback e Gestão de Competências (Trilha) · 2ª Entrega · EOBD (#102)
-- EOBD-05 – Metas, indicadores, check-ins e planos de ação
-- PostgreSQL 17 (ADR-05). Migração do Flyway; não altere depois de aplicada, crie uma nova.

CREATE TABLE trilha.meta (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    escopo varchar(40) NOT NULL,
    colaborador_id uuid,
    equipe_id uuid,
    competencia_id uuid,
    descricao text NOT NULL,
    data_inicio date NOT NULL,
    prazo date NOT NULL,
    status varchar(40) NOT NULL,
    criada_por uuid NOT NULL,
    CONSTRAINT pk_meta PRIMARY KEY (id),
    CONSTRAINT ck_meta_escopo CHECK (escopo IN ('INDIVIDUAL', 'EQUIPE')),
    CONSTRAINT ck_meta_descricao_tam CHECK (char_length(descricao) <= 2000),
    CONSTRAINT ck_meta_status CHECK (status IN ('EM_ANDAMENTO', 'ATINGIDA', 'NAO_ATINGIDA', 'CANCELADA')),
    CONSTRAINT ck_meta_escopo_alvo CHECK ((escopo = 'INDIVIDUAL' AND colaborador_id IS NOT NULL AND equipe_id IS NULL) OR (escopo = 'EQUIPE' AND equipe_id IS NOT NULL AND colaborador_id IS NULL))
);
COMMENT ON TABLE trilha.meta IS 'Meta de desenvolvimento individual ou de equipe (RF-046, RF-047).';
COMMENT ON COLUMN trilha.meta.colaborador_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.meta.descricao IS 'Dado pessoal (R)';
COMMENT ON COLUMN trilha.meta.status IS 'Dado pessoal';
COMMENT ON COLUMN trilha.meta.criada_por IS 'Dado pessoal';

CREATE TABLE trilha.indicador (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    objetivo_id uuid,
    meta_id uuid,
    descricao varchar(255) NOT NULL,
    tipo_valor varchar(40) NOT NULL,
    valor_esperado varchar(100) NOT NULL,
    fonte_evidencia varchar(255),
    peso numeric(12,3),
    CONSTRAINT pk_indicador PRIMARY KEY (id),
    CONSTRAINT ck_indicador_tipo_valor CHECK (tipo_valor IN ('ESCALA_ORDINAL', 'NUMERICO', 'ATINGIDO_NAO_ATINGIDO', 'TEXTO_LIVRE')),
    CONSTRAINT ck_indicador_peso CHECK (peso >= 0),
    CONSTRAINT ck_indicador_origem CHECK (num_nonnulls(objetivo_id, meta_id) = 1)
);
COMMENT ON TABLE trilha.indicador IS 'Medida de um objetivo de ciclo ou de uma meta (RF-023, decisão M-05).';

CREATE TABLE trilha.medicao_indicador (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    indicador_id uuid NOT NULL,
    checkin_id uuid,
    valor_observado varchar(100) NOT NULL,
    data_medicao date NOT NULL,
    registrada_por uuid NOT NULL,
    CONSTRAINT pk_medicao_indicador PRIMARY KEY (id)
);
COMMENT ON TABLE trilha.medicao_indicador IS 'Valor observado de um indicador em uma data (RF-023, RF-049).';
COMMENT ON COLUMN trilha.medicao_indicador.valor_observado IS 'Dado pessoal';
COMMENT ON COLUMN trilha.medicao_indicador.registrada_por IS 'Dado pessoal';

CREATE TABLE trilha.configuracao_check_in (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    gestor_id uuid NOT NULL,
    colaborador_id uuid NOT NULL,
    frequencia varchar(40) NOT NULL,
    questionario_id uuid,
    ativa boolean NOT NULL,
    CONSTRAINT pk_configuracao_check_in PRIMARY KEY (id),
    CONSTRAINT ck_configuracao_check_in_frequencia CHECK (frequencia IN ('SEMANAL', 'QUINZENAL', 'MENSAL'))
);
COMMENT ON TABLE trilha.configuracao_check_in IS 'Regra de check-ins periódicos definida pelo gestor (RF-041, RF-036).';
COMMENT ON COLUMN trilha.configuracao_check_in.gestor_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.configuracao_check_in.colaborador_id IS 'Dado pessoal';

CREATE TABLE trilha.check_in (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    configuracao_id uuid,
    ciclo_id uuid,
    gestor_id uuid NOT NULL,
    colaborador_id uuid NOT NULL,
    data_prevista date NOT NULL,
    data_realizada date,
    anotacoes text,
    CONSTRAINT pk_check_in PRIMARY KEY (id),
    CONSTRAINT ck_check_in_anotacoes_tam CHECK (char_length(anotacoes) <= 4000),
    CONSTRAINT ck_check_in_origem CHECK (num_nonnulls(configuracao_id, ciclo_id) = 1)
);
COMMENT ON TABLE trilha.check_in IS 'Check-in realizado ou previsto (RF-023, RF-041).';
COMMENT ON COLUMN trilha.check_in.gestor_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.check_in.colaborador_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.check_in.anotacoes IS 'Dado pessoal (R)';

CREATE TABLE trilha.check_in_meta (
    checkin_id uuid NOT NULL,
    meta_id uuid NOT NULL,
    CONSTRAINT pk_check_in_meta PRIMARY KEY (checkin_id, meta_id)
);
COMMENT ON TABLE trilha.check_in_meta IS 'Metas em andamento acompanhadas em um check-in periódico (RF-041).';

CREATE TABLE trilha.check_in_plano (
    checkin_id uuid NOT NULL,
    plano_id uuid NOT NULL,
    CONSTRAINT pk_check_in_plano PRIMARY KEY (checkin_id, plano_id)
);
COMMENT ON TABLE trilha.check_in_plano IS 'Planos de ação em andamento acompanhados em um check-in periódico (RF-041).';

CREATE TABLE trilha.plano_acao (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    feedback_id uuid NOT NULL,
    receptor_id uuid NOT NULL,
    emissor_id uuid,
    gestor_id uuid,
    data_final date NOT NULL,
    status varchar(40) NOT NULL,
    resultado_final varchar(40),
    conclusao text,
    CONSTRAINT pk_plano_acao PRIMARY KEY (id),
    CONSTRAINT uk_plano_acao_feedback_id UNIQUE (feedback_id),
    CONSTRAINT uk_plano_acao_feedback UNIQUE (feedback_id),
    CONSTRAINT ck_plano_acao_status CHECK (status IN ('AGUARDANDO_CONFIRMACAO', 'ABERTO', 'EM_ACOMPANHAMENTO', 'CONCLUIDO')),
    CONSTRAINT ck_plano_acao_resultado_final CHECK (resultado_final IN ('MELHOROU', 'NOVO_FEEDBACK')),
    CONSTRAINT ck_plano_acao_conclusao_tam CHECK (char_length(conclusao) <= 2000)
);
COMMENT ON TABLE trilha.plano_acao IS 'Plano criado a partir de um feedback construtivo (RF-042, RF-043).';
COMMENT ON COLUMN trilha.plano_acao.receptor_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.plano_acao.emissor_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.plano_acao.gestor_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.plano_acao.resultado_final IS 'Dado pessoal';
COMMENT ON COLUMN trilha.plano_acao.conclusao IS 'Dado pessoal (R)';

CREATE TABLE trilha.acao_plano (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    plano_id uuid NOT NULL,
    descricao text NOT NULL,
    responsavel_id uuid NOT NULL,
    meta_acao varchar(255) NOT NULL,
    prazo date NOT NULL,
    status varchar(40) NOT NULL,
    CONSTRAINT pk_acao_plano PRIMARY KEY (id),
    CONSTRAINT ck_acao_plano_descricao_tam CHECK (char_length(descricao) <= 1000),
    CONSTRAINT ck_acao_plano_status CHECK (status IN ('PENDENTE', 'EM_ANDAMENTO', 'CONCLUIDA'))
);
COMMENT ON TABLE trilha.acao_plano IS 'Ações de um plano (RF-042).';
COMMENT ON COLUMN trilha.acao_plano.descricao IS 'Dado pessoal (R)';
COMMENT ON COLUMN trilha.acao_plano.responsavel_id IS 'Dado pessoal';

CREATE TABLE trilha.ponto_monitoramento (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    plano_id uuid NOT NULL,
    data_prevista date NOT NULL,
    resultado text,
    data_registro date,
    CONSTRAINT pk_ponto_monitoramento PRIMARY KEY (id),
    CONSTRAINT ck_ponto_monitoramento_resultado_tam CHECK (char_length(resultado) <= 2000)
);
COMMENT ON TABLE trilha.ponto_monitoramento IS 'Ponto de verificação do plano (RF-042, RF-043).';
COMMENT ON COLUMN trilha.ponto_monitoramento.resultado IS 'Dado pessoal (R)';
