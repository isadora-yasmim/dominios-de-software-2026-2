-- Sistema Web de Feedback e Gestão de Competências (Trilha) · 2ª Entrega · EOBD (#102)
-- EOBD-07 – LGPD, auditoria e vínculo confidencial
-- PostgreSQL 17 (ADR-05). Migração do Flyway; não altere depois de aplicada, crie uma nova.

CREATE TABLE trilha.categoria_dado (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    nome varchar(100) NOT NULL,
    finalidade text NOT NULL,
    base_legal varchar(40) NOT NULL,
    prazo_retencao_meses integer NOT NULL,
    acao_fim_prazo varchar(40) NOT NULL,
    CONSTRAINT pk_categoria_dado PRIMARY KEY (id),
    CONSTRAINT uk_categoria_dado_nome UNIQUE (nome),
    CONSTRAINT ck_categoria_dado_finalidade_tam CHECK (char_length(finalidade) <= 1000),
    CONSTRAINT ck_categoria_dado_base_legal CHECK (base_legal IN ('EXECUCAO_CONTRATO', 'LEGITIMO_INTERESSE', 'OBRIGACAO_LEGAL', 'CONSENTIMENTO', 'EXERCICIO_DIREITOS')),
    CONSTRAINT ck_categoria_dado_prazo_retencao_meses CHECK (prazo_retencao_meses >= 1),
    CONSTRAINT ck_categoria_dado_acao_fim_prazo CHECK (acao_fim_prazo IN ('ELIMINAR', 'ANONIMIZAR'))
);
COMMENT ON TABLE trilha.categoria_dado IS 'Inventário das categorias de dados e da política de retenção (RF-054, RF-062).';

CREATE TABLE trilha.compartilhamento_dados (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    categoria_id uuid NOT NULL,
    entidade_destino varchar(150) NOT NULL,
    tipo_entidade varchar(40) NOT NULL,
    finalidade text NOT NULL,
    inclui_menores boolean NOT NULL DEFAULT false,
    justificativa_menores text,
    data_inicio date NOT NULL,
    data_fim date,
    CONSTRAINT pk_compartilhamento_dados PRIMARY KEY (id),
    CONSTRAINT ck_compartilhamento_dados_tipo_entidade CHECK (tipo_entidade IN ('PUBLICA', 'PRIVADA')),
    CONSTRAINT ck_compartilhamento_dados_finalidade_tam CHECK (char_length(finalidade) <= 1000),
    CONSTRAINT ck_compartilhamento_dados_justificativa_menores_tam CHECK (char_length(justificativa_menores) <= 1000),
    CONSTRAINT ck_compartilhamento_dados_periodo CHECK (data_fim IS NULL OR data_fim >= data_inicio)
);
COMMENT ON TABLE trilha.compartilhamento_dados IS 'Entidades com quem os dados são compartilhados (RF-060).';

CREATE TABLE trilha.bloqueio_legal (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    colaborador_id uuid NOT NULL,
    numero_processo varchar(25) NOT NULL,
    data_inicio date NOT NULL,
    data_fim date,
    CONSTRAINT pk_bloqueio_legal PRIMARY KEY (id),
    CONSTRAINT ck_bloqueio_legal_periodo CHECK (data_fim IS NULL OR data_fim >= data_inicio)
);
COMMENT ON TABLE trilha.bloqueio_legal IS 'Suspensão da eliminação por processo judicial (RF-062).';
COMMENT ON COLUMN trilha.bloqueio_legal.colaborador_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.bloqueio_legal.numero_processo IS 'Dado pessoal';

CREATE TABLE trilha.termo_consentimento (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    finalidade text NOT NULL,
    versao varchar(20) NOT NULL,
    texto text NOT NULL,
    vigente_desde date NOT NULL,
    CONSTRAINT pk_termo_consentimento PRIMARY KEY (id),
    CONSTRAINT uk_termo_consentimento_finalidade_versao UNIQUE (finalidade, versao),
    CONSTRAINT ck_termo_consentimento_finalidade_tam CHECK (char_length(finalidade) <= 1000),
    CONSTRAINT ck_termo_consentimento_texto_tam CHECK (char_length(texto) <= 20000)
);
COMMENT ON TABLE trilha.termo_consentimento IS 'Versão de um termo de consentimento para função opcional (RF-055).';

CREATE TABLE trilha.consentimento (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    colaborador_id uuid NOT NULL,
    termo_id uuid NOT NULL,
    concedido_em timestamptz NOT NULL,
    revogado_em timestamptz,
    CONSTRAINT pk_consentimento PRIMARY KEY (id)
);
COMMENT ON TABLE trilha.consentimento IS 'Registro de quem consentiu, quando e em qual versão (RF-055).';
COMMENT ON COLUMN trilha.consentimento.colaborador_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.consentimento.concedido_em IS 'Dado pessoal';
COMMENT ON COLUMN trilha.consentimento.revogado_em IS 'Dado pessoal';

CREATE TABLE trilha.solicitacao_titular (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    titular_id uuid NOT NULL,
    tipo varchar(40) NOT NULL,
    aberta_em timestamptz NOT NULL,
    prazo date NOT NULL,
    status varchar(40) NOT NULL,
    responsavel_id uuid,
    resposta text,
    respondida_em timestamptz,
    CONSTRAINT pk_solicitacao_titular PRIMARY KEY (id),
    CONSTRAINT ck_solicitacao_titular_tipo CHECK (tipo IN ('CONFIRMACAO_ACESSO', 'CORRECAO', 'ANONIMIZACAO_BLOQUEIO_ELIMINACAO', 'PORTABILIDADE', 'INFORMACAO_COMPARTILHAMENTO', 'REVOGACAO_CONSENTIMENTO')),
    CONSTRAINT ck_solicitacao_titular_status CHECK (status IN ('ABERTA', 'EM_ANALISE', 'ATENDIDA', 'NEGADA')),
    CONSTRAINT ck_solicitacao_titular_resposta_tam CHECK (char_length(resposta) <= 10000)
);
COMMENT ON TABLE trilha.solicitacao_titular IS 'Pedido do titular para exercer um direito da LGPD (RF-056 a RF-061).';
COMMENT ON COLUMN trilha.solicitacao_titular.titular_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.solicitacao_titular.tipo IS 'Dado pessoal';
COMMENT ON COLUMN trilha.solicitacao_titular.responsavel_id IS 'Dado pessoal';
COMMENT ON COLUMN trilha.solicitacao_titular.resposta IS 'Dado pessoal (R)';

CREATE TABLE trilha.incidente_seguranca (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    detectado_em timestamptz NOT NULL,
    descricao text NOT NULL,
    dados_afetados text NOT NULL,
    medidas_adotadas text NOT NULL,
    comunicado_anpd boolean NOT NULL DEFAULT false,
    guardar_ate date NOT NULL,
    CONSTRAINT pk_incidente_seguranca PRIMARY KEY (id),
    CONSTRAINT ck_incidente_seguranca_descricao_tam CHECK (char_length(descricao) <= 4000),
    CONSTRAINT ck_incidente_seguranca_dados_afetados_tam CHECK (char_length(dados_afetados) <= 2000),
    CONSTRAINT ck_incidente_seguranca_medidas_adotadas_tam CHECK (char_length(medidas_adotadas) <= 4000)
);
COMMENT ON TABLE trilha.incidente_seguranca IS 'Registro de incidente de segurança com dados pessoais (RF-063).';
COMMENT ON COLUMN trilha.incidente_seguranca.descricao IS 'Dado pessoal (R)';
COMMENT ON COLUMN trilha.incidente_seguranca.dados_afetados IS 'Dado pessoal (R)';

CREATE TABLE trilha.titular_afetado (
    incidente_id uuid NOT NULL,
    colaborador_id uuid NOT NULL,
    comunicado_em timestamptz,
    CONSTRAINT pk_titular_afetado PRIMARY KEY (incidente_id, colaborador_id)
);
COMMENT ON TABLE trilha.titular_afetado IS 'Titulares atingidos por um incidente (RF-063).';
COMMENT ON COLUMN trilha.titular_afetado.colaborador_id IS 'Dado pessoal';

CREATE TABLE auditoria.registro_auditoria (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    ator_id uuid,
    data_hora timestamptz NOT NULL,
    acao varchar(40) NOT NULL,
    entidade varchar(60) NOT NULL,
    entidade_id uuid NOT NULL,
    ip_origem varchar(45),
    detalhes text,
    hash_anterior varchar(64) NOT NULL,
    CONSTRAINT pk_registro_auditoria PRIMARY KEY (id),
    CONSTRAINT ck_registro_auditoria_acao CHECK (acao IN ('CONSULTA', 'CRIACAO', 'ALTERACAO', 'OCULTACAO', 'CONSULTA_IDENTIDADE', 'EXPORTACAO', 'ANONIMIZACAO', 'ELIMINACAO')),
    CONSTRAINT ck_registro_auditoria_detalhes_tam CHECK (char_length(detalhes) <= 4000),
    CONSTRAINT ck_registro_auditoria_ip CHECK (ator_id IS NULL OR ip_origem IS NOT NULL),
    CONSTRAINT ck_registro_auditoria_hash CHECK (hash_anterior ~ '^[0-9a-f]{64}$')
);
COMMENT ON TABLE auditoria.registro_auditoria IS 'Trilha de auditoria. Somente inclusão: sem alteração nem exclusão (RNF-005).';
COMMENT ON COLUMN auditoria.registro_auditoria.ator_id IS 'Dado pessoal';
COMMENT ON COLUMN auditoria.registro_auditoria.ip_origem IS 'Dado pessoal';
COMMENT ON COLUMN auditoria.registro_auditoria.detalhes IS 'Dado pessoal (R)';

CREATE TABLE confidencial.vinculo_confidencial (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    origem varchar(40) NOT NULL,
    referencia_id uuid NOT NULL,
    emissor_cifrado bytea NOT NULL,
    criado_em timestamptz NOT NULL,
    CONSTRAINT pk_vinculo_confidencial PRIMARY KEY (id),
    CONSTRAINT uk_vinculo_confidencial_referencia UNIQUE (origem, referencia_id),
    CONSTRAINT ck_vinculo_confidencial_origem CHECK (origem IN ('RESPOSTA', 'FEEDBACK'))
);
COMMENT ON TABLE confidencial.vinculo_confidencial IS 'Identidade do emissor no modo confidencial, guardada em esquema separado, com chave de criptografia própria (RNF-003, decisão M-04).';
COMMENT ON COLUMN confidencial.vinculo_confidencial.emissor_cifrado IS 'Dado pessoal (C); cifrado na aplicação (K_vinculo)';

-- A trilha de auditoria não pode ser alterada nem pelo papel dono das tabelas (ADR-05, ADR-12, RNF-005).
CREATE FUNCTION auditoria.bloquear_alteracao() RETURNS trigger
    LANGUAGE plpgsql AS $f$
BEGIN
    RAISE EXCEPTION 'A trilha de auditoria é somente de inclusão (RNF-005)';
END
$f$;

CREATE TRIGGER tg_registro_auditoria_somente_inclusao
    BEFORE UPDATE OR DELETE ON auditoria.registro_auditoria
    FOR EACH ROW EXECUTE FUNCTION auditoria.bloquear_alteracao();

CREATE TRIGGER tg_registro_auditoria_sem_truncate
    BEFORE TRUNCATE ON auditoria.registro_auditoria
    FOR EACH STATEMENT EXECUTE FUNCTION auditoria.bloquear_alteracao();
