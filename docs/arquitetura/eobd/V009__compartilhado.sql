-- Sistema Web de Feedback e Gestão de Competências (Trilha) · 2ª Entrega · EOBD (#102)
-- EOBD-09 – Tabelas técnicas
-- PostgreSQL 17 (ADR-05). Migração do Flyway; não altere depois de aplicada, crie uma nova.

CREATE TABLE trilha.spring_session (
    primary_id char(36) NOT NULL,
    session_id char(36) NOT NULL,
    creation_time bigint NOT NULL,
    last_access_time bigint NOT NULL,
    max_inactive_interval integer NOT NULL,
    expiry_time bigint NOT NULL,
    principal_name varchar(100),
    CONSTRAINT spring_session_pk PRIMARY KEY (primary_id),
    CONSTRAINT spring_session_ix1 UNIQUE (session_id)
);
COMMENT ON TABLE trilha.spring_session IS 'Sessões HTTP do Spring Session JDBC (ADR-08). A estrutura é a da biblioteca; os tamanhos acompanham o script da versão adotada.';
COMMENT ON COLUMN trilha.spring_session.principal_name IS 'Dado pessoal';

CREATE TABLE trilha.spring_session_attributes (
    session_primary_id char(36) NOT NULL,
    attribute_name varchar(200) NOT NULL,
    attribute_bytes bytea NOT NULL,
    CONSTRAINT spring_session_attributes_pk PRIMARY KEY (session_primary_id, attribute_name)
);
COMMENT ON TABLE trilha.spring_session_attributes IS 'Atributos de cada sessão (perfis, segundo fator concluído, token CSRF), serializados pela biblioteca.';

CREATE TABLE trilha.shedlock (
    name varchar(64) NOT NULL,
    lock_until timestamptz NOT NULL,
    locked_at timestamptz NOT NULL,
    locked_by varchar(255) NOT NULL,
    CONSTRAINT pk_shedlock PRIMARY KEY (name)
);
COMMENT ON TABLE trilha.shedlock IS 'Trava das rotinas agendadas no banco, para que só uma instância execute cada rotina (ADR-06, item 3). Estrutura da biblioteca ShedLock.';
