# UC-31 Enviar lembretes e notificações

**Projeto:** Sistema Web de Feedback e Gestão de Competências
**Formato:** completo (Larman, cap. 6) · **Issue:** #95 · **Versão:** 1.1 · **Data:** 08/12/2026
**Responsável:** Verônica Ribeiro Oliveira Palmeira · **Revisora:** Ana Luísa Pereira dos Santos
**Prioridade:** Should · **Área:** Rotinas automáticas · [Diagrama](../Diagrama_Casos_de_Uso.md#47-rotinas-automáticas) · [Modelo e convenções](../Casos_de_Uso_Completos.md)


## Histórico de revisões

| Versão | Data | Descrição | Autora |
|---|---|---|---|
| 1.0 | 08/12/2026 | Versão inicial | Verônica Ribeiro Oliveira Palmeira |
| 1.1 | 08/12/2026 | Ajustes da revisão (#95): histórico de revisões e revisora no cabeçalho | Verônica Ribeiro Oliveira Palmeira |

---

## 1. Escopo

Sistema Web de Feedback e Gestão de Competências.

## 2. Nível

Objetivo do usuário.

## 3. Ator principal

**Relógio do sistema** (rotina automática agendada).

## 4. Interessados e interesses

| Interessado | Interesse |
|---|---|
| **Colaborador/gestor/avaliador** | Receber lembretes de atividades pendentes no momento certo |
| **Administrador** | Configurar periodicidade e canais sem alterar código |
| **Organização contratante** | Aumentar taxa de resposta de ciclos, sessões e planos |
| **Usuário que desativou lembretes** | Ter preferência respeitada |

## 5. Pré-condições

1. Há eventos elegíveis para lembrete/notificação (RF-026, RF-037, RF-040).
2. Preferências de notificação do usuário estão cadastradas.
3. Rotina agendada está ativa.

## 6. Garantia de sucesso (pós-condições)

1. Lembretes elegíveis foram gerados para usuários permitidos.
2. Preferências de desativação foram respeitadas.
3. Mensagens foram entregues internamente e enviadas por e-mail quando configurado.
4. Falhas de envio ficaram registradas para reprocessamento.

## 7. Cenário de sucesso principal

1. No horário agendado, o Relógio do sistema dispara a rotina de lembretes.
2. O Sistema consulta eventos pendentes: sessões, avaliações, check-ins e prazos de planos.
3. O Sistema filtra destinatários conforme preferências de notificação.
4. O Sistema cria notificações internas para cada destinatário elegível.
5. O Sistema grava mensagens na caixa de saída para envio por e-mail, quando aplicável.
6. O Sistema tenta envio das mensagens pendentes.
7. O Sistema marca cada mensagem como enviada.
8. O Sistema registra resumo da execução e encerra a rotina.

## 8. Extensões

**3a. Usuário desativou lembretes opcionais.**

1. O Sistema não cria lembrete opcional para esse usuário.
2. O cenário continua no passo 4 para os demais.

**6a. Falha de comunicação com serviço de e-mail.**

1. O Sistema mantém a notificação interna.
2. O Sistema marca a mensagem externa como pendente para nova tentativa.
3. O cenário continua no passo 7.

**6b. Volume de envio excede janela de execução.**

1. O Sistema conclui o lote corrente.
2. O Sistema agenda continuação automática.
3. O caso de uso termina.

## 9. Requisitos especiais

| Requisito | Como se aplica a este caso de uso |
|---|---|
| Lembretes de ciclo e check-ins | Cobrir avaliações pendentes e prazos previstos (RF-026) |
| Lembretes de sessões | Cobrir sessões de feedback planejadas (RF-037) |
| Lembretes de planos | Cobrir prazos de plano de ação (RF-040) |
| Preferências do usuário | Respeitar desativação de lembretes quando permitido |
| Confiabilidade operacional | Falhas de envio não perdem evento; devem ser reprocessáveis |

## 10. Lista de variações de tecnologia e dados

1. Canais: notificação interna e e-mail.
2. Frequência da rotina: configurável.
3. Processamento em lote com reenvio de falhas.

## 11. Frequência de ocorrência

Alta e recorrente. Ocorre diariamente ou em múltiplas janelas por dia, conforme configuração da organização.

## 12. Decisões de especificação

| # | Questão | Decisão | Justificativa |
|---|---|---|---|
| UC31-D01 | Se o e-mail falhar, perde lembrete? | Não. Mantém notificação interna e reenvio pendente | Evita perda funcional por falha externa |
| UC31-D02 | Preferência do usuário pode bloquear tudo? | Bloqueia apenas lembretes opcionais; obrigatórios seguem política da organização | Equilibra usabilidade e necessidade operacional |
| UC31-D03 | Como processar alto volume | Envio em lotes com continuação automática | Preserva estabilidade e evita timeout |

## 13. Rastreabilidade

| Tipo | Itens |
|---|---|
| Requisitos funcionais | RF-026, RF-037, RF-040 |
| Requisitos não funcionais | RNF-008, RNF-010, RNF-031 |
| Regras de negócio | RN-013 |
| Entidades do modelo ER | `Notificacao`, `PreferenciaNotificacao`, `SessaoFeedback`, `CicloAvaliacao`, `PlanoAcao` |
| Casos de uso relacionados | UC-11, UC-13, UC-14, UC-19, UC-20 |
| Decisões aplicadas | DS-10 |
| Fontes | [Lista geral de requisitos](../../../analise/Lista_Geral_Requisitos.md), RF-026, RF-037, RF-040 |
