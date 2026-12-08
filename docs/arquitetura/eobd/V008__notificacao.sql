-- Sistema Web de Feedback e Gestão de Competências (Trilha) · 2ª Entrega · EOBD (#102)
-- EOBD-08 – Notificações, lembretes e caixa de saída
-- PostgreSQL 17 (ADR-05). Migração do Flyway; não altere depois de aplicada, crie uma nova.

CREATE TABLE trilha.notificacao (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    destinatario_id uuid NOT NULL,
    tipo varchar(40) NOT NULL,
    entidade varchar(60) NOT NULL,
    entidade_id uuid NOT NULL,
    agendada_para timestamptz NOT NULL,
    enviada_em timestamptz,
    lida boolean NOT NULL DEFAULT false,
    CONSTRAINT pk_notificacao PRIMARY KEY (id),
    CONSTRAINT ck_notificacao_tipo CHECK (tipo IN ('SESSAO_AGENDADA', 'LEMBRETE_SESSAO', 'AVALIACAO_PENDENTE', 'CHECKIN', 'PRAZO_PLANO', 'CICLO_ABERTO', 'RESPOSTA_OCULTADA', 'FEEDBACK_RECEBIDO', 'PLANO_PARA_CONFIRMAR')),
    CONSTRAINT ck_notificacao_envio CHECK (enviada_em IS NULL OR enviada_em >= agendada_para)
);
COMMENT ON TABLE trilha.notificacao IS 'Notificações e lembretes enviados ou agendados (RF-026, RF-037, RF-040).';
COMMENT ON COLUMN trilha.notificacao.destinatario_id IS 'Dado pessoal';

CREATE TABLE trilha.preferencia_notificacao (
    colaborador_id uuid NOT NULL,
    tipo varchar(40) NOT NULL,
    ativa boolean NOT NULL DEFAULT true,
    CONSTRAINT pk_preferencia_notificacao PRIMARY KEY (colaborador_id, tipo),
    CONSTRAINT ck_preferencia_notificacao_tipo CHECK (tipo IN ('SESSAO_AGENDADA', 'LEMBRETE_SESSAO', 'AVALIACAO_PENDENTE', 'CHECKIN', 'PRAZO_PLANO', 'CICLO_ABERTO', 'RESPOSTA_OCULTADA', 'FEEDBACK_RECEBIDO', 'PLANO_PARA_CONFIRMAR'))
);
COMMENT ON TABLE trilha.preferencia_notificacao IS 'Lembretes que cada usuário mantém ativos (RF-040).';
COMMENT ON COLUMN trilha.preferencia_notificacao.colaborador_id IS 'Dado pessoal';

CREATE TABLE trilha.caixa_saida_email (
    id uuid NOT NULL DEFAULT gen_random_uuid(),
    notificacao_id uuid,
    destinatario_id uuid NOT NULL,
    assunto varchar(150) NOT NULL,
    corpo text NOT NULL,
    situacao varchar(40) NOT NULL DEFAULT 'PENDENTE',
    tentativas integer NOT NULL DEFAULT 0,
    proxima_tentativa_em timestamptz NOT NULL DEFAULT now(),
    enviado_em timestamptz,
    ultimo_erro varchar(500),
    criado_em timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT pk_caixa_saida_email PRIMARY KEY (id),
    CONSTRAINT uk_caixa_saida_email_notificacao UNIQUE (notificacao_id),
    CONSTRAINT ck_caixa_saida_email_corpo_tam CHECK (char_length(corpo) <= 2000),
    CONSTRAINT ck_caixa_saida_email_situacao CHECK (situacao IN ('PENDENTE', 'ENVIADO', 'FALHA_DEFINITIVA')),
    CONSTRAINT ck_caixa_saida_email_tentativas CHECK (tentativas >= 0),
    CONSTRAINT ck_caixa_saida_email_envio CHECK ((situacao = 'ENVIADO') = (enviado_em IS NOT NULL))
);
COMMENT ON TABLE trilha.caixa_saida_email IS 'Caixa de saída transacional de e-mails (ADR-06). A ação de negócio grava a mensagem na mesma transação; uma rotina agendada envia por SMTP com TLS e marca o envio. O texto leva só o aviso e o link para o sistema, sem conteúdo de feedback nem identidade de emissor.';
COMMENT ON COLUMN trilha.caixa_saida_email.destinatario_id IS 'Dado pessoal';
