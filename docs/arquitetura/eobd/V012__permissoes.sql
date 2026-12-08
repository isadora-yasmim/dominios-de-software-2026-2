-- Sistema Web de Feedback e Gestão de Competências (Trilha) · 2ª Entrega · EOBD (#102)
-- EOBD (permissões por papel, ADR-05)
-- PostgreSQL 17 (ADR-05). Migração do Flyway; não altere depois de aplicada, crie uma nova.

REVOKE ALL ON SCHEMA trilha, confidencial, auditoria FROM PUBLIC;

-- app: lê e grava o domínio
GRANT USAGE ON SCHEMA trilha TO app;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA trilha TO app;
ALTER DEFAULT PRIVILEGES IN SCHEMA trilha GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO app;

-- app: só inclui e consulta a auditoria; UPDATE, DELETE e TRUNCATE revogados (a trigger bloqueia também o dono)
GRANT USAGE ON SCHEMA auditoria TO app;
GRANT SELECT, INSERT ON auditoria.registro_auditoria TO app;
REVOKE UPDATE, DELETE, TRUNCATE ON auditoria.registro_auditoria FROM app, PUBLIC;

-- app_confidencial: único papel que acessa o vínculo confidencial, com leitura e inclusão
GRANT USAGE ON SCHEMA confidencial TO app_confidencial;
GRANT SELECT, INSERT ON confidencial.vinculo_confidencial TO app_confidencial;
-- O papel app não recebe nenhum privilégio no esquema confidencial.
