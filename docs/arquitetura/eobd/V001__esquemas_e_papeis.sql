-- Sistema Web de Feedback e Gestão de Competências (Trilha) · 2ª Entrega · EOBD (#102)
-- EOBD (esquemas e papéis)
-- PostgreSQL 17 (ADR-05). Migração do Flyway; não altere depois de aplicada, crie uma nova.

-- Papéis sem login: o login e a senha de cada um são criados na implantação e ficam no cofre de segredos (ADR-11).
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'app') THEN
        CREATE ROLE app NOLOGIN;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'app_confidencial') THEN
        CREATE ROLE app_confidencial NOLOGIN;
    END IF;
END
$$;

CREATE SCHEMA IF NOT EXISTS trilha;
CREATE SCHEMA IF NOT EXISTS confidencial;
CREATE SCHEMA IF NOT EXISTS auditoria;

COMMENT ON SCHEMA trilha IS 'Entidades do domínio, sessões HTTP, caixa de saída de e-mails e trava do agendador (ADR-05)';
COMMENT ON SCHEMA confidencial IS 'VinculoConfidencial, com papel e chave próprios (ADR-05, ADR-10, ADR-11)';
COMMENT ON SCHEMA auditoria IS 'RegistroAuditoria, somente inclusão (ADR-05, ADR-12)';
