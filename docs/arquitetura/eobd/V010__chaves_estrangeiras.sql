-- Sistema Web de Feedback e Gestão de Competências (Trilha) · 2ª Entrega · EOBD (#102)
-- EOBD (chaves estrangeiras)
-- PostgreSQL 17 (ADR-05). Migração do Flyway; não altere depois de aplicada, crie uma nova.

-- Todas as chaves estrangeiras ficam aqui, depois das tabelas, porque há referências cíclicas entre módulos (por exemplo, Colaborador e Equipe).
ALTER TABLE trilha.colaborador ADD CONSTRAINT fk_colaborador_cargo_id FOREIGN KEY (cargo_id)
    REFERENCES trilha.cargo (id) ON DELETE RESTRICT;
ALTER TABLE trilha.colaborador ADD CONSTRAINT fk_colaborador_equipe_id FOREIGN KEY (equipe_id)
    REFERENCES trilha.equipe (id) ON DELETE NO ACTION DEFERRABLE INITIALLY DEFERRED;
ALTER TABLE trilha.colaborador ADD CONSTRAINT fk_colaborador_gestor_id FOREIGN KEY (gestor_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.perfil_colaborador ADD CONSTRAINT fk_perfil_colaborador_colaborador_id FOREIGN KEY (colaborador_id)
    REFERENCES trilha.colaborador (id) ON DELETE CASCADE;
ALTER TABLE trilha.equipe ADD CONSTRAINT fk_equipe_gestor_id FOREIGN KEY (gestor_id)
    REFERENCES trilha.colaborador (id) ON DELETE NO ACTION DEFERRABLE INITIALLY DEFERRED;
ALTER TABLE trilha.equipe ADD CONSTRAINT fk_equipe_equipe_superior_id FOREIGN KEY (equipe_superior_id)
    REFERENCES trilha.equipe (id) ON DELETE RESTRICT;
ALTER TABLE trilha.importacao_cadastro ADD CONSTRAINT fk_importacao_cadastro_executada_por FOREIGN KEY (executada_por)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.cargo_competencia ADD CONSTRAINT fk_cargo_competencia_cargo_id FOREIGN KEY (cargo_id)
    REFERENCES trilha.cargo (id) ON DELETE RESTRICT;
ALTER TABLE trilha.cargo_competencia ADD CONSTRAINT fk_cargo_competencia_competencia_id FOREIGN KEY (competencia_id)
    REFERENCES trilha.competencia (id) ON DELETE RESTRICT;
ALTER TABLE trilha.competencia_atribuida ADD CONSTRAINT fk_competencia_atribuida_colaborador_id FOREIGN KEY (colaborador_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.competencia_atribuida ADD CONSTRAINT fk_competencia_atribuida_competencia_id FOREIGN KEY (competencia_id)
    REFERENCES trilha.competencia (id) ON DELETE RESTRICT;
ALTER TABLE trilha.competencia_atribuida ADD CONSTRAINT fk_competencia_atribuida_atribuida_por FOREIGN KEY (atribuida_por)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.questionario ADD CONSTRAINT fk_questionario_questionario_origem_id FOREIGN KEY (questionario_origem_id)
    REFERENCES trilha.questionario (id) ON DELETE RESTRICT;
ALTER TABLE trilha.questionario ADD CONSTRAINT fk_questionario_criado_por FOREIGN KEY (criado_por)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.pergunta ADD CONSTRAINT fk_pergunta_questionario_id FOREIGN KEY (questionario_id)
    REFERENCES trilha.questionario (id) ON DELETE CASCADE;
ALTER TABLE trilha.pergunta ADD CONSTRAINT fk_pergunta_competencia_id FOREIGN KEY (competencia_id)
    REFERENCES trilha.competencia (id) ON DELETE RESTRICT;
ALTER TABLE trilha.pergunta ADD CONSTRAINT fk_pergunta_cargo_id FOREIGN KEY (cargo_id)
    REFERENCES trilha.cargo (id) ON DELETE RESTRICT;
ALTER TABLE trilha.pergunta ADD CONSTRAINT fk_pergunta_colaborador_alvo_id FOREIGN KEY (colaborador_alvo_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.fato ADD CONSTRAINT fk_fato_autor_id FOREIGN KEY (autor_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.fato ADD CONSTRAINT fk_fato_observado_id FOREIGN KEY (observado_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.fato ADD CONSTRAINT fk_fato_observado_equipe_id FOREIGN KEY (observado_equipe_id)
    REFERENCES trilha.equipe (id) ON DELETE RESTRICT;
ALTER TABLE trilha.fato ADD CONSTRAINT fk_fato_relator_id FOREIGN KEY (relator_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.feedback ADD CONSTRAINT fk_feedback_emissor_id FOREIGN KEY (emissor_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.feedback ADD CONSTRAINT fk_feedback_receptor_colaborador_id FOREIGN KEY (receptor_colaborador_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.feedback ADD CONSTRAINT fk_feedback_receptor_equipe_id FOREIGN KEY (receptor_equipe_id)
    REFERENCES trilha.equipe (id) ON DELETE RESTRICT;
ALTER TABLE trilha.feedback ADD CONSTRAINT fk_feedback_ciclo_id FOREIGN KEY (ciclo_id)
    REFERENCES trilha.ciclo_avaliacao (id) ON DELETE RESTRICT;
ALTER TABLE trilha.feedback ADD CONSTRAINT fk_feedback_solicitacao_id FOREIGN KEY (solicitacao_id)
    REFERENCES trilha.solicitacao_feedback (id) ON DELETE RESTRICT;
ALTER TABLE trilha.versao_feedback ADD CONSTRAINT fk_versao_feedback_feedback_id FOREIGN KEY (feedback_id)
    REFERENCES trilha.feedback (id) ON DELETE CASCADE;
ALTER TABLE trilha.versao_feedback ADD CONSTRAINT fk_versao_feedback_criada_por FOREIGN KEY (criada_por)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.feedback_fato ADD CONSTRAINT fk_feedback_fato_feedback_id FOREIGN KEY (feedback_id)
    REFERENCES trilha.feedback (id) ON DELETE CASCADE;
ALTER TABLE trilha.feedback_fato ADD CONSTRAINT fk_feedback_fato_fato_id FOREIGN KEY (fato_id)
    REFERENCES trilha.fato (id) ON DELETE RESTRICT;
ALTER TABLE trilha.feedback_competencia ADD CONSTRAINT fk_feedback_competencia_feedback_id FOREIGN KEY (feedback_id)
    REFERENCES trilha.feedback (id) ON DELETE CASCADE;
ALTER TABLE trilha.feedback_competencia ADD CONSTRAINT fk_feedback_competencia_competencia_id FOREIGN KEY (competencia_id)
    REFERENCES trilha.competencia (id) ON DELETE RESTRICT;
ALTER TABLE trilha.membro_feedback_equipe ADD CONSTRAINT fk_membro_feedback_equipe_feedback_id FOREIGN KEY (feedback_id)
    REFERENCES trilha.feedback (id) ON DELETE CASCADE;
ALTER TABLE trilha.membro_feedback_equipe ADD CONSTRAINT fk_membro_feedback_equipe_colaborador_id FOREIGN KEY (colaborador_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.destinatario_visibilidade ADD CONSTRAINT fk_destinatario_visibilidade_feedback_id FOREIGN KEY (feedback_id)
    REFERENCES trilha.feedback (id) ON DELETE CASCADE;
ALTER TABLE trilha.destinatario_visibilidade ADD CONSTRAINT fk_destinatario_visibilidade_colaborador_id FOREIGN KEY (colaborador_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.disponibilidade_agenda ADD CONSTRAINT fk_disponibilidade_agenda_colaborador_id FOREIGN KEY (colaborador_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.termo_ofensivo ADD CONSTRAINT fk_termo_ofensivo_cadastrado_por FOREIGN KEY (cadastrado_por)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.replica ADD CONSTRAINT fk_replica_feedback_id FOREIGN KEY (feedback_id)
    REFERENCES trilha.feedback (id) ON DELETE CASCADE;
ALTER TABLE trilha.replica ADD CONSTRAINT fk_replica_autor_id FOREIGN KEY (autor_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.solicitacao_feedback ADD CONSTRAINT fk_solicitacao_feedback_solicitante_id FOREIGN KEY (solicitante_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.destinatario_solicitacao ADD CONSTRAINT fk_destinatario_solicitacao_solicitacao_id FOREIGN KEY (solicitacao_id)
    REFERENCES trilha.solicitacao_feedback (id) ON DELETE CASCADE;
ALTER TABLE trilha.destinatario_solicitacao ADD CONSTRAINT fk_destinatario_solicitacao_destinatario_id FOREIGN KEY (destinatario_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.sessao_feedback ADD CONSTRAINT fk_sessao_feedback_feedback_id FOREIGN KEY (feedback_id)
    REFERENCES trilha.feedback (id) ON DELETE RESTRICT;
ALTER TABLE trilha.sessao_feedback ADD CONSTRAINT fk_sessao_feedback_organizador_id FOREIGN KEY (organizador_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.participante_sessao ADD CONSTRAINT fk_participante_sessao_sessao_id FOREIGN KEY (sessao_id)
    REFERENCES trilha.sessao_feedback (id) ON DELETE CASCADE;
ALTER TABLE trilha.participante_sessao ADD CONSTRAINT fk_participante_sessao_colaborador_id FOREIGN KEY (colaborador_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.ciclo_avaliacao ADD CONSTRAINT fk_ciclo_avaliacao_criado_por FOREIGN KEY (criado_por)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.avaliado_ciclo ADD CONSTRAINT fk_avaliado_ciclo_ciclo_id FOREIGN KEY (ciclo_id)
    REFERENCES trilha.ciclo_avaliacao (id) ON DELETE CASCADE;
ALTER TABLE trilha.avaliado_ciclo ADD CONSTRAINT fk_avaliado_ciclo_avaliado_id FOREIGN KEY (avaliado_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.avaliado_ciclo ADD CONSTRAINT fk_avaliado_ciclo_equipe_id FOREIGN KEY (equipe_id)
    REFERENCES trilha.equipe (id) ON DELETE RESTRICT;
ALTER TABLE trilha.ciclo_competencia ADD CONSTRAINT fk_ciclo_competencia_ciclo_id FOREIGN KEY (ciclo_id)
    REFERENCES trilha.ciclo_avaliacao (id) ON DELETE CASCADE;
ALTER TABLE trilha.ciclo_competencia ADD CONSTRAINT fk_ciclo_competencia_competencia_id FOREIGN KEY (competencia_id)
    REFERENCES trilha.competencia (id) ON DELETE RESTRICT;
ALTER TABLE trilha.modalidade_ciclo ADD CONSTRAINT fk_modalidade_ciclo_ciclo_id FOREIGN KEY (ciclo_id)
    REFERENCES trilha.ciclo_avaliacao (id) ON DELETE CASCADE;
ALTER TABLE trilha.modalidade_ciclo ADD CONSTRAINT fk_modalidade_ciclo_questionario_id FOREIGN KEY (questionario_id)
    REFERENCES trilha.questionario (id) ON DELETE RESTRICT;
ALTER TABLE trilha.objetivo_ciclo ADD CONSTRAINT fk_objetivo_ciclo_ciclo_id FOREIGN KEY (ciclo_id)
    REFERENCES trilha.ciclo_avaliacao (id) ON DELETE CASCADE;
ALTER TABLE trilha.objetivo_ciclo ADD CONSTRAINT fk_objetivo_ciclo_avaliado_id FOREIGN KEY (avaliado_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.convite_avaliacao ADD CONSTRAINT fk_convite_avaliacao_modalidade_ciclo_id FOREIGN KEY (modalidade_ciclo_id)
    REFERENCES trilha.modalidade_ciclo (id) ON DELETE RESTRICT;
ALTER TABLE trilha.convite_avaliacao ADD CONSTRAINT fk_convite_avaliacao_avaliado_id FOREIGN KEY (avaliado_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.convite_avaliacao ADD CONSTRAINT fk_convite_avaliacao_avaliador_id FOREIGN KEY (avaliador_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.resposta_avaliacao ADD CONSTRAINT fk_resposta_avaliacao_modalidade_ciclo_id FOREIGN KEY (modalidade_ciclo_id)
    REFERENCES trilha.modalidade_ciclo (id) ON DELETE RESTRICT;
ALTER TABLE trilha.resposta_avaliacao ADD CONSTRAINT fk_resposta_avaliacao_avaliado_id FOREIGN KEY (avaliado_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.resposta_avaliacao ADD CONSTRAINT fk_resposta_avaliacao_avaliador_id FOREIGN KEY (avaliador_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.item_resposta ADD CONSTRAINT fk_item_resposta_resposta_id FOREIGN KEY (resposta_id)
    REFERENCES trilha.resposta_avaliacao (id) ON DELETE CASCADE;
ALTER TABLE trilha.item_resposta ADD CONSTRAINT fk_item_resposta_pergunta_id FOREIGN KEY (pergunta_id)
    REFERENCES trilha.pergunta (id) ON DELETE RESTRICT;
ALTER TABLE trilha.resultado_consolidado ADD CONSTRAINT fk_resultado_consolidado_ciclo_id FOREIGN KEY (ciclo_id)
    REFERENCES trilha.ciclo_avaliacao (id) ON DELETE RESTRICT;
ALTER TABLE trilha.resultado_consolidado ADD CONSTRAINT fk_resultado_consolidado_avaliado_id FOREIGN KEY (avaliado_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.resultado_consolidado ADD CONSTRAINT fk_resultado_consolidado_competencia_id FOREIGN KEY (competencia_id)
    REFERENCES trilha.competencia (id) ON DELETE RESTRICT;
ALTER TABLE trilha.resultado_consolidado ADD CONSTRAINT fk_resultado_consolidado_indicador_id FOREIGN KEY (indicador_id)
    REFERENCES trilha.indicador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.meta ADD CONSTRAINT fk_meta_colaborador_id FOREIGN KEY (colaborador_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.meta ADD CONSTRAINT fk_meta_equipe_id FOREIGN KEY (equipe_id)
    REFERENCES trilha.equipe (id) ON DELETE RESTRICT;
ALTER TABLE trilha.meta ADD CONSTRAINT fk_meta_competencia_id FOREIGN KEY (competencia_id)
    REFERENCES trilha.competencia (id) ON DELETE RESTRICT;
ALTER TABLE trilha.meta ADD CONSTRAINT fk_meta_criada_por FOREIGN KEY (criada_por)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.indicador ADD CONSTRAINT fk_indicador_objetivo_id FOREIGN KEY (objetivo_id)
    REFERENCES trilha.objetivo_ciclo (id) ON DELETE RESTRICT;
ALTER TABLE trilha.indicador ADD CONSTRAINT fk_indicador_meta_id FOREIGN KEY (meta_id)
    REFERENCES trilha.meta (id) ON DELETE RESTRICT;
ALTER TABLE trilha.medicao_indicador ADD CONSTRAINT fk_medicao_indicador_indicador_id FOREIGN KEY (indicador_id)
    REFERENCES trilha.indicador (id) ON DELETE CASCADE;
ALTER TABLE trilha.medicao_indicador ADD CONSTRAINT fk_medicao_indicador_checkin_id FOREIGN KEY (checkin_id)
    REFERENCES trilha.check_in (id) ON DELETE RESTRICT;
ALTER TABLE trilha.medicao_indicador ADD CONSTRAINT fk_medicao_indicador_registrada_por FOREIGN KEY (registrada_por)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.configuracao_check_in ADD CONSTRAINT fk_configuracao_check_in_gestor_id FOREIGN KEY (gestor_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.configuracao_check_in ADD CONSTRAINT fk_configuracao_check_in_colaborador_id FOREIGN KEY (colaborador_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.configuracao_check_in ADD CONSTRAINT fk_configuracao_check_in_questionario_id FOREIGN KEY (questionario_id)
    REFERENCES trilha.questionario (id) ON DELETE RESTRICT;
ALTER TABLE trilha.check_in ADD CONSTRAINT fk_check_in_configuracao_id FOREIGN KEY (configuracao_id)
    REFERENCES trilha.configuracao_check_in (id) ON DELETE RESTRICT;
ALTER TABLE trilha.check_in ADD CONSTRAINT fk_check_in_ciclo_id FOREIGN KEY (ciclo_id)
    REFERENCES trilha.ciclo_avaliacao (id) ON DELETE RESTRICT;
ALTER TABLE trilha.check_in ADD CONSTRAINT fk_check_in_gestor_id FOREIGN KEY (gestor_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.check_in ADD CONSTRAINT fk_check_in_colaborador_id FOREIGN KEY (colaborador_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.check_in_meta ADD CONSTRAINT fk_check_in_meta_checkin_id FOREIGN KEY (checkin_id)
    REFERENCES trilha.check_in (id) ON DELETE CASCADE;
ALTER TABLE trilha.check_in_meta ADD CONSTRAINT fk_check_in_meta_meta_id FOREIGN KEY (meta_id)
    REFERENCES trilha.meta (id) ON DELETE RESTRICT;
ALTER TABLE trilha.check_in_plano ADD CONSTRAINT fk_check_in_plano_checkin_id FOREIGN KEY (checkin_id)
    REFERENCES trilha.check_in (id) ON DELETE CASCADE;
ALTER TABLE trilha.check_in_plano ADD CONSTRAINT fk_check_in_plano_plano_id FOREIGN KEY (plano_id)
    REFERENCES trilha.plano_acao (id) ON DELETE RESTRICT;
ALTER TABLE trilha.plano_acao ADD CONSTRAINT fk_plano_acao_feedback_id FOREIGN KEY (feedback_id)
    REFERENCES trilha.feedback (id) ON DELETE RESTRICT;
ALTER TABLE trilha.plano_acao ADD CONSTRAINT fk_plano_acao_receptor_id FOREIGN KEY (receptor_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.plano_acao ADD CONSTRAINT fk_plano_acao_emissor_id FOREIGN KEY (emissor_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.plano_acao ADD CONSTRAINT fk_plano_acao_gestor_id FOREIGN KEY (gestor_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.acao_plano ADD CONSTRAINT fk_acao_plano_plano_id FOREIGN KEY (plano_id)
    REFERENCES trilha.plano_acao (id) ON DELETE CASCADE;
ALTER TABLE trilha.acao_plano ADD CONSTRAINT fk_acao_plano_responsavel_id FOREIGN KEY (responsavel_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.ponto_monitoramento ADD CONSTRAINT fk_ponto_monitoramento_plano_id FOREIGN KEY (plano_id)
    REFERENCES trilha.plano_acao (id) ON DELETE CASCADE;
ALTER TABLE trilha.compartilhamento_dados ADD CONSTRAINT fk_compartilhamento_dados_categoria_id FOREIGN KEY (categoria_id)
    REFERENCES trilha.categoria_dado (id) ON DELETE RESTRICT;
ALTER TABLE trilha.bloqueio_legal ADD CONSTRAINT fk_bloqueio_legal_colaborador_id FOREIGN KEY (colaborador_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.consentimento ADD CONSTRAINT fk_consentimento_colaborador_id FOREIGN KEY (colaborador_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.consentimento ADD CONSTRAINT fk_consentimento_termo_id FOREIGN KEY (termo_id)
    REFERENCES trilha.termo_consentimento (id) ON DELETE RESTRICT;
ALTER TABLE trilha.solicitacao_titular ADD CONSTRAINT fk_solicitacao_titular_titular_id FOREIGN KEY (titular_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.solicitacao_titular ADD CONSTRAINT fk_solicitacao_titular_responsavel_id FOREIGN KEY (responsavel_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.titular_afetado ADD CONSTRAINT fk_titular_afetado_incidente_id FOREIGN KEY (incidente_id)
    REFERENCES trilha.incidente_seguranca (id) ON DELETE CASCADE;
ALTER TABLE trilha.titular_afetado ADD CONSTRAINT fk_titular_afetado_colaborador_id FOREIGN KEY (colaborador_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE auditoria.registro_auditoria ADD CONSTRAINT fk_registro_auditoria_ator_id FOREIGN KEY (ator_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.notificacao ADD CONSTRAINT fk_notificacao_destinatario_id FOREIGN KEY (destinatario_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.preferencia_notificacao ADD CONSTRAINT fk_preferencia_notificacao_colaborador_id FOREIGN KEY (colaborador_id)
    REFERENCES trilha.colaborador (id) ON DELETE CASCADE;
ALTER TABLE trilha.codigo_recuperacao ADD CONSTRAINT fk_codigo_recuperacao_colaborador_id FOREIGN KEY (colaborador_id)
    REFERENCES trilha.colaborador (id) ON DELETE CASCADE;
ALTER TABLE trilha.token_redefinicao_senha ADD CONSTRAINT fk_token_redefinicao_senha_colaborador_id FOREIGN KEY (colaborador_id)
    REFERENCES trilha.colaborador (id) ON DELETE CASCADE;
ALTER TABLE trilha.caixa_saida_email ADD CONSTRAINT fk_caixa_saida_email_notificacao_id FOREIGN KEY (notificacao_id)
    REFERENCES trilha.notificacao (id) ON DELETE CASCADE;
ALTER TABLE trilha.caixa_saida_email ADD CONSTRAINT fk_caixa_saida_email_destinatario_id FOREIGN KEY (destinatario_id)
    REFERENCES trilha.colaborador (id) ON DELETE RESTRICT;
ALTER TABLE trilha.spring_session_attributes ADD CONSTRAINT fk_spring_session_attributes_session_primary_id FOREIGN KEY (session_primary_id)
    REFERENCES trilha.spring_session (primary_id) ON DELETE CASCADE;
