-- Sistema Web de Feedback e Gestão de Competências (Trilha) · 2ª Entrega · EOBD (#102)
-- EOBD-03 – Fatos, feedbacks e sessões
-- PostgreSQL 17 (ADR-05). Migração do Flyway; não altere depois de aplicada, crie uma nova.

CREATE TABLE trilha.fato (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    autor_id uuid NOT NULL,
    observado_id uuid,
    observado_equipe_id uuid,
    data_ocorrencia date NOT NULL,
    descricao text NOT NULL,
    eh_relato boolean NOT NULL,
    relator_id uuid,
    confirmado_pelo_autor boolean NOT NULL DEFAULT false,
    registrado_em timestamptz NOT NULL,
    CONSTRAINT pk_fato PRIMARY KEY (id),
    CONSTRAINT ck_fato_descricao_tam CHECK (char_length(descricao) <= 2000),
    CONSTRAINT ck_fato_observado CHECK (num_nonnulls(observado_id, observado_equipe_id) = 1),
    CONSTRAINT ck_fato_relato CHECK (NOT eh_relato OR relator_id IS NOT NULL)
);
COMMENT ON TABLE trilha.fato IS 'Comportamento ou resultado observado, que fundamenta um feedback (RF-011, RF-012).';
COMMENT ON COLUMN trilha.fato.autor_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.fato.observado_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.fato.data_ocorrencia IS 'Dado pessoal';
COMMENT ON COLUMN trilha.fato.descricao IS 'Dado pessoal (R)';
COMMENT ON COLUMN trilha.fato.relator_id IS 'Dado pessoal (C)';

CREATE TABLE trilha.feedback (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    emissor_id uuid,
    receptor_colaborador_id uuid,
    receptor_equipe_id uuid,
    tipo varchar(40) NOT NULL,
    modalidade varchar(40) NOT NULL,
    direcao varchar(40) NOT NULL,
    peso numeric(12,3),
    modo_identificacao varchar(40) NOT NULL,
    visibilidade varchar(40) NOT NULL DEFAULT 'PUBLICO_MINIMO',
    ciclo_id uuid,
    solicitacao_id uuid,
    data_feedback date NOT NULL,
    postura_receptor varchar(40),
    agregou_valor boolean,
    status varchar(40) NOT NULL,
    enviado_em timestamptz,
    CONSTRAINT pk_feedback PRIMARY KEY (id),
    CONSTRAINT ck_feedback_tipo CHECK (tipo IN ('POSITIVO', 'CONSTRUTIVO')),
    CONSTRAINT ck_feedback_modalidade CHECK (modalidade IN ('FORMAL', 'INFORMAL')),
    CONSTRAINT ck_feedback_direcao CHECK (direcao IN ('GESTOR_COLABORADOR', 'ASCENDENTE', 'PARES', 'EQUIPE', 'AUTOAVALIACAO', 'OUTRA_AREA')),
    CONSTRAINT ck_feedback_peso CHECK (peso >= 0),
    CONSTRAINT ck_feedback_modo_identificacao CHECK (modo_identificacao IN ('IDENTIFICADO', 'CONFIDENCIAL', 'ANONIMO')),
    CONSTRAINT ck_feedback_visibilidade CHECK (visibilidade IN ('PUBLICO_MINIMO', 'AMPLIADA')),
    CONSTRAINT ck_feedback_postura_receptor CHECK (postura_receptor IN ('COLABORATIVA', 'REATIVA')),
    CONSTRAINT ck_feedback_status CHECK (status IN ('RASCUNHO', 'ENVIADO')),
    CONSTRAINT ck_feedback_receptor CHECK (num_nonnulls(receptor_colaborador_id, receptor_equipe_id) = 1),
    CONSTRAINT ck_feedback_ciclo_formal CHECK ((modalidade = 'FORMAL') = (ciclo_id IS NOT NULL))
);
COMMENT ON TABLE trilha.feedback IS 'Cabeçalho do feedback. O conteúdo fica em `VersaoFeedback` (RN-003).';
COMMENT ON COLUMN trilha.feedback.emissor_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.feedback.receptor_colaborador_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.feedback.tipo IS 'Dado pessoal';
COMMENT ON COLUMN trilha.feedback.postura_receptor IS 'Dado pessoal';
COMMENT ON COLUMN trilha.feedback.agregou_valor IS 'Dado pessoal';

CREATE TABLE trilha.versao_feedback (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    feedback_id uuid NOT NULL,
    numero integer NOT NULL,
    descricao text NOT NULL,
    acao_comportamento text,
    resultados text,
    repercussao text,
    aspecto_positivo text,
    problema text,
    reflexao text,
    criada_em timestamptz NOT NULL,
    criada_por uuid,
    CONSTRAINT pk_versao_feedback PRIMARY KEY (id),
    CONSTRAINT uk_versao_feedback_numero UNIQUE (feedback_id, numero),
    CONSTRAINT ck_versao_feedback_numero CHECK (numero >= 1),
    CONSTRAINT ck_versao_feedback_descricao_tam CHECK (char_length(descricao) <= 4000),
    CONSTRAINT ck_versao_feedback_acao_comportamento_tam CHECK (char_length(acao_comportamento) <= 2000),
    CONSTRAINT ck_versao_feedback_resultados_tam CHECK (char_length(resultados) <= 2000),
    CONSTRAINT ck_versao_feedback_repercussao_tam CHECK (char_length(repercussao) <= 2000),
    CONSTRAINT ck_versao_feedback_aspecto_positivo_tam CHECK (char_length(aspecto_positivo) <= 2000),
    CONSTRAINT ck_versao_feedback_problema_tam CHECK (char_length(problema) <= 2000),
    CONSTRAINT ck_versao_feedback_reflexao_tam CHECK (char_length(reflexao) <= 2000)
);
COMMENT ON TABLE trilha.versao_feedback IS 'Conteúdo do feedback. Cada edição cria uma versão; a vigente é a de maior `numero` (RN-003, decisão M-03).';
COMMENT ON COLUMN trilha.versao_feedback.descricao IS 'Dado pessoal (R)';
COMMENT ON COLUMN trilha.versao_feedback.acao_comportamento IS 'Dado pessoal (R)';
COMMENT ON COLUMN trilha.versao_feedback.resultados IS 'Dado pessoal (R)';
COMMENT ON COLUMN trilha.versao_feedback.repercussao IS 'Dado pessoal (R)';
COMMENT ON COLUMN trilha.versao_feedback.aspecto_positivo IS 'Dado pessoal (R)';
COMMENT ON COLUMN trilha.versao_feedback.problema IS 'Dado pessoal (R)';
COMMENT ON COLUMN trilha.versao_feedback.reflexao IS 'Dado pessoal (R)';
COMMENT ON COLUMN trilha.versao_feedback.criada_por IS 'Dado pessoal';

CREATE TABLE trilha.feedback_fato (
    feedback_id uuid NOT NULL,
    fato_id uuid NOT NULL,
    CONSTRAINT pk_feedback_fato PRIMARY KEY (feedback_id, fato_id)
);
COMMENT ON TABLE trilha.feedback_fato IS 'Fatos que embasam cada feedback (RN-002).';

CREATE TABLE trilha.feedback_competencia (
    feedback_id uuid NOT NULL,
    competencia_id uuid NOT NULL,
    CONSTRAINT pk_feedback_competencia PRIMARY KEY (feedback_id, competencia_id)
);
COMMENT ON TABLE trilha.feedback_competencia IS 'Competências tratadas em cada feedback (RF-021).';

CREATE TABLE trilha.membro_feedback_equipe (
    feedback_id uuid NOT NULL,
    colaborador_id uuid NOT NULL,
    CONSTRAINT pk_membro_feedback_equipe PRIMARY KEY (feedback_id, colaborador_id)
);
COMMENT ON TABLE trilha.membro_feedback_equipe IS 'Membros da equipe na data de um feedback em grupo (decisão M-09).';
COMMENT ON COLUMN trilha.membro_feedback_equipe.colaborador_id IS 'Dado pessoal';

CREATE TABLE trilha.destinatario_visibilidade (
    feedback_id uuid NOT NULL,
    colaborador_id uuid NOT NULL,
    ampliada_em timestamptz NOT NULL,
    CONSTRAINT pk_destinatario_visibilidade PRIMARY KEY (feedback_id, colaborador_id)
);
COMMENT ON TABLE trilha.destinatario_visibilidade IS 'Pessoas a quem o emissor ampliou a visibilidade de um feedback (RNF-002).';
COMMENT ON COLUMN trilha.destinatario_visibilidade.colaborador_id IS 'Dado pessoal';

CREATE TABLE trilha.disponibilidade_agenda (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    colaborador_id uuid NOT NULL,
    inicio timestamptz NOT NULL,
    fim timestamptz NOT NULL,
    CONSTRAINT pk_disponibilidade_agenda PRIMARY KEY (id),
    CONSTRAINT ck_disponibilidade_agenda_periodo CHECK (fim > inicio)
);
COMMENT ON TABLE trilha.disponibilidade_agenda IS 'Horários livres informados pelo colaborador, usados para sugerir o horário da sessão (RF-038).';
COMMENT ON COLUMN trilha.disponibilidade_agenda.colaborador_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.disponibilidade_agenda.inicio IS 'Dado pessoal';
COMMENT ON COLUMN trilha.disponibilidade_agenda.fim IS 'Dado pessoal';

CREATE TABLE trilha.termo_ofensivo (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    termo varchar(100) NOT NULL,
    ativo boolean NOT NULL,
    cadastrado_por uuid NOT NULL,
    CONSTRAINT pk_termo_ofensivo PRIMARY KEY (id),
    CONSTRAINT uk_termo_ofensivo_termo UNIQUE (termo)
);
COMMENT ON TABLE trilha.termo_ofensivo IS 'Lista de termos que o sistema sinaliza ao emissor antes do envio (RNF-024, decisão DS-13).';
COMMENT ON COLUMN trilha.termo_ofensivo.cadastrado_por IS 'Dado pessoal';

CREATE TABLE trilha.replica (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    feedback_id uuid NOT NULL,
    autor_id uuid NOT NULL,
    texto text NOT NULL,
    registrada_em timestamptz NOT NULL,
    CONSTRAINT pk_replica PRIMARY KEY (id),
    CONSTRAINT ck_replica_texto_tam CHECK (char_length(texto) <= 2000)
);
COMMENT ON TABLE trilha.replica IS 'Manifestação do receptor sobre um feedback (RF-020).';
COMMENT ON COLUMN trilha.replica.autor_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.replica.texto IS 'Dado pessoal (R)';

CREATE TABLE trilha.solicitacao_feedback (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    solicitante_id uuid NOT NULL,
    tema varchar(150) NOT NULL,
    prazo date NOT NULL,
    criada_em timestamptz NOT NULL,
    CONSTRAINT pk_solicitacao_feedback PRIMARY KEY (id)
);
COMMENT ON TABLE trilha.solicitacao_feedback IS 'Pedido de feedback fora do ciclo formal (RF-031).';
COMMENT ON COLUMN trilha.solicitacao_feedback.solicitante_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.solicitacao_feedback.tema IS 'Dado pessoal (R)';

CREATE TABLE trilha.destinatario_solicitacao (
    solicitacao_id uuid NOT NULL,
    destinatario_id uuid NOT NULL,
    status varchar(40) NOT NULL DEFAULT 'PENDENTE',
    CONSTRAINT pk_destinatario_solicitacao PRIMARY KEY (solicitacao_id, destinatario_id),
    CONSTRAINT ck_destinatario_solicitacao_status CHECK (status IN ('PENDENTE', 'ATENDIDA', 'RECUSADA'))
);
COMMENT ON TABLE trilha.destinatario_solicitacao IS 'Colegas a quem a solicitação foi enviada.';
COMMENT ON COLUMN trilha.destinatario_solicitacao.destinatario_id IS 'Dado pessoal';

CREATE TABLE trilha.sessao_feedback (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    feedback_id uuid,
    organizador_id uuid NOT NULL,
    data_hora timestamptz NOT NULL,
    assunto varchar(150) NOT NULL,
    pauta_compartilhada text,
    status varchar(40) NOT NULL,
    CONSTRAINT pk_sessao_feedback PRIMARY KEY (id),
    CONSTRAINT ck_sessao_feedback_pauta_compartilhada_tam CHECK (char_length(pauta_compartilhada) <= 4000),
    CONSTRAINT ck_sessao_feedback_status CHECK (status IN ('AGENDADA', 'REALIZADA', 'CANCELADA'))
);
COMMENT ON TABLE trilha.sessao_feedback IS 'Sessão de feedback agendada (RF-037 a RF-039).';
COMMENT ON COLUMN trilha.sessao_feedback.organizador_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.sessao_feedback.assunto IS 'Dado pessoal (R)';
COMMENT ON COLUMN trilha.sessao_feedback.pauta_compartilhada IS 'Dado pessoal (R)';

CREATE TABLE trilha.participante_sessao (
    sessao_id uuid NOT NULL,
    colaborador_id uuid NOT NULL,
    anotacao_privada text,
    CONSTRAINT pk_participante_sessao PRIMARY KEY (sessao_id, colaborador_id),
    CONSTRAINT ck_participante_sessao_anotacao_privada_tam CHECK (char_length(anotacao_privada) <= 4000)
);
COMMENT ON TABLE trilha.participante_sessao IS 'Participantes de cada sessão e suas anotações privadas (RF-039).';
COMMENT ON COLUMN trilha.participante_sessao.colaborador_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.participante_sessao.anotacao_privada IS 'Dado pessoal (R)';
