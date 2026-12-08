-- Sistema Web de Feedback e Gestão de Competências (Trilha) · 2ª Entrega · EOBD (#102)
-- EOBD-04 – Ciclos de avaliação, respostas e anonimato
-- PostgreSQL 17 (ADR-05). Migração do Flyway; não altere depois de aplicada, crie uma nova.

CREATE TABLE trilha.ciclo_avaliacao (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    titulo varchar(150) NOT NULL,
    data_inicio date NOT NULL,
    data_fim date NOT NULL,
    status varchar(40) NOT NULL,
    criado_por uuid NOT NULL,
    resultados_liberados_em timestamptz,
    CONSTRAINT pk_ciclo_avaliacao PRIMARY KEY (id),
    CONSTRAINT ck_ciclo_avaliacao_status CHECK (status IN ('PLANEJADO', 'ABERTO', 'ENCERRADO', 'RESULTADOS_LIBERADOS')),
    CONSTRAINT ck_ciclo_avaliacao_periodo CHECK (data_fim IS NULL OR data_fim >= data_inicio)
);
COMMENT ON TABLE trilha.ciclo_avaliacao IS 'Período planejado de feedback formal (RF-022).';
COMMENT ON COLUMN trilha.ciclo_avaliacao.criado_por IS 'Dado pessoal';

CREATE TABLE trilha.avaliado_ciclo (
    ciclo_id uuid NOT NULL,
    avaliado_id uuid NOT NULL,
    equipe_id uuid,
    notificado_em timestamptz,
    CONSTRAINT pk_avaliado_ciclo PRIMARY KEY (ciclo_id, avaliado_id)
);
COMMENT ON TABLE trilha.avaliado_ciclo IS 'Quem é avaliado em cada ciclo (RF-022, RF-026).';
COMMENT ON COLUMN trilha.avaliado_ciclo.avaliado_id IS 'Dado pessoal';

CREATE TABLE trilha.ciclo_competencia (
    ciclo_id uuid NOT NULL,
    competencia_id uuid NOT NULL,
    CONSTRAINT pk_ciclo_competencia PRIMARY KEY (ciclo_id, competencia_id)
);
COMMENT ON TABLE trilha.ciclo_competencia IS 'Competências avaliadas no ciclo (RF-022).';

CREATE TABLE trilha.objetivo_ciclo (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    ciclo_id uuid NOT NULL,
    avaliado_id uuid NOT NULL,
    tipo varchar(40) NOT NULL,
    descricao text NOT NULL,
    CONSTRAINT pk_objetivo_ciclo PRIMARY KEY (id),
    CONSTRAINT ck_objetivo_ciclo_tipo CHECK (tipo IN ('COMPORTAMENTO', 'RESULTADO')),
    CONSTRAINT ck_objetivo_ciclo_descricao_tam CHECK (char_length(descricao) <= 2000)
);
COMMENT ON TABLE trilha.objetivo_ciclo IS 'Comportamento ou resultado esperado do avaliado no ciclo (RF-022, RF-023).';
COMMENT ON COLUMN trilha.objetivo_ciclo.avaliado_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.objetivo_ciclo.descricao IS 'Dado pessoal (R)';

CREATE TABLE trilha.modalidade_ciclo (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    ciclo_id uuid NOT NULL,
    modalidade varchar(40) NOT NULL,
    questionario_id uuid NOT NULL,
    modo_identificacao varchar(40) NOT NULL,
    peso numeric(12,3),
    min_respondentes integer NOT NULL,
    CONSTRAINT pk_modalidade_ciclo PRIMARY KEY (id),
    CONSTRAINT uk_modalidade_ciclo_modalidade UNIQUE (ciclo_id, modalidade),
    CONSTRAINT ck_modalidade_ciclo_modalidade CHECK (modalidade IN ('GESTOR_COLABORADOR', 'ASCENDENTE', 'PARES', 'EQUIPE', 'AUTOAVALIACAO', 'AVALIACAO_360')),
    CONSTRAINT ck_modalidade_ciclo_modo_identificacao CHECK (modo_identificacao IN ('IDENTIFICADO', 'CONFIDENCIAL', 'ANONIMO')),
    CONSTRAINT ck_modalidade_ciclo_peso CHECK (peso >= 0),
    CONSTRAINT ck_modalidade_ciclo_min_respondentes CHECK (min_respondentes >= 1)
);
COMMENT ON TABLE trilha.modalidade_ciclo IS 'Cada modalidade combinada no ciclo, com questionário e modo de identificação (RF-024, RF-030).';

CREATE TABLE trilha.convite_avaliacao (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    modalidade_ciclo_id uuid NOT NULL,
    avaliado_id uuid NOT NULL,
    avaliador_id uuid NOT NULL,
    status varchar(40) NOT NULL DEFAULT 'PENDENTE',
    prazo date NOT NULL,
    rascunho_cifrado bytea,
    CONSTRAINT pk_convite_avaliacao PRIMARY KEY (id),
    CONSTRAINT ck_convite_avaliacao_status CHECK (status IN ('PENDENTE', 'RESPONDIDO', 'EXPIRADO'))
);
COMMENT ON TABLE trilha.convite_avaliacao IS 'Quem foi convidado a avaliar quem, e se respondeu. Não tem ligação com a resposta (ER, seção 10).';
COMMENT ON COLUMN trilha.convite_avaliacao.avaliado_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.convite_avaliacao.avaliador_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.convite_avaliacao.rascunho_cifrado IS 'Dado pessoal (R); cifrado na aplicação (K_dados)';

CREATE TABLE trilha.resposta_avaliacao (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    modalidade_ciclo_id uuid NOT NULL,
    avaliado_id uuid NOT NULL,
    avaliador_id uuid,
    data_envio date NOT NULL,
    oculta_pelo_rh boolean NOT NULL DEFAULT false,
    motivo_ocultacao text,
    CONSTRAINT pk_resposta_avaliacao PRIMARY KEY (id),
    CONSTRAINT ck_resposta_avaliacao_motivo_ocultacao_tam CHECK (char_length(motivo_ocultacao) <= 1000),
    CONSTRAINT ck_resposta_avaliacao_ocultacao CHECK (NOT oculta_pelo_rh OR motivo_ocultacao IS NOT NULL)
);
COMMENT ON TABLE trilha.resposta_avaliacao IS 'Conteúdo de uma avaliação respondida (RF-027).';
COMMENT ON COLUMN trilha.resposta_avaliacao.avaliado_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.resposta_avaliacao.avaliador_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.resposta_avaliacao.motivo_ocultacao IS 'Dado pessoal (R)';

CREATE TABLE trilha.item_resposta (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    resposta_id uuid NOT NULL,
    pergunta_id uuid NOT NULL,
    valor_numerico numeric(12,3),
    atingido boolean,
    valor_texto text,
    CONSTRAINT pk_item_resposta PRIMARY KEY (id),
    CONSTRAINT ck_item_resposta_valor_texto_tam CHECK (char_length(valor_texto) <= 4000),
    CONSTRAINT ck_item_resposta_valor CHECK (num_nonnulls(valor_numerico, atingido, valor_texto) = 1)
);
COMMENT ON TABLE trilha.item_resposta IS 'Resposta a cada pergunta (RF-009, RF-027).';
COMMENT ON COLUMN trilha.item_resposta.valor_numerico IS 'Dado pessoal';
COMMENT ON COLUMN trilha.item_resposta.atingido IS 'Dado pessoal';
COMMENT ON COLUMN trilha.item_resposta.valor_texto IS 'Dado pessoal (R)';

CREATE TABLE trilha.resultado_consolidado (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    ciclo_id uuid NOT NULL,
    avaliado_id uuid NOT NULL,
    modalidade varchar(40) NOT NULL,
    competencia_id uuid,
    indicador_id uuid,
    valor numeric(12,3) NOT NULL,
    num_respostas integer NOT NULL,
    calculado_em timestamptz NOT NULL,
    CONSTRAINT pk_resultado_consolidado PRIMARY KEY (id),
    CONSTRAINT ck_resultado_consolidado_modalidade CHECK (modalidade IN ('GESTOR_COLABORADOR', 'ASCENDENTE', 'PARES', 'EQUIPE', 'AUTOAVALIACAO', 'AVALIACAO_360', 'AGREGADO')),
    CONSTRAINT ck_resultado_consolidado_num_respostas CHECK (num_respostas >= 1)
);
COMMENT ON TABLE trilha.resultado_consolidado IS 'Resultado calculado ao encerrar o ciclo e guardado (RF-032, decisão M-08).';
COMMENT ON COLUMN trilha.resultado_consolidado.avaliado_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.resultado_consolidado.valor IS 'Dado pessoal';
