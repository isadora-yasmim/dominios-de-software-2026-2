# UC-11 Agendar sessão de feedback

**Projeto:** Sistema Web de Feedback e Gestão de Competências
**Formato:** completo (Larman, cap. 6) · **Issue:** #92 · **Versão:** 1.0 · **Data:** 08/12/2026
**Responsável:** Júlia de Souza Nascimento · **Revisor:** Davi Augusto Ferreira de Carvalho
**Prioridade:** Should · **Área:** Feedback do dia a dia · [Diagrama](../Diagrama_Casos_de_Uso.md#42-feedback-do-dia-a-dia) · [Modelo e convenções](../Casos_de_Uso_Completos.md)

## Histórico de revisões

| Versão | Data | Descrição | Autora |
|---|---|---|---|
| 1.0 | 08/12/2026 | Versão inicial | Júlia de Souza Nascimento |

---

## 1. Escopo

Sistema Web de Feedback e Gestão de Competências.

## 2. Nível

Objetivo do usuário.

## 3. Ator principal

**Colaborador, no papel de emissor**: quem vai comunicar o feedback e marca a conversa com o receptor (RF-037). Na maioria dos casos é o gestor.

## 4. Interessados e interesses

| Interessado | Interesse |
|---|---|
| **Emissor** | Encontrar um horário em comum com o receptor, porque a falta de horário é a maior dificuldade de hoje: "eu já perdi uma oportunidade boa de conversar com alguém porque as agendas não coincidiram, e isso acaba fazendo a avaliação passar batido" (E02 §2). Não esquecer a sessão: a PO pede "comunicado de sessão" e "lembrete" (E01 §5; RF-037) |
| **Receptor e demais participantes** | Ser avisado com antecedência, saber o assunto e poder se preparar pela pauta (RF-039). Ter anotações pessoais que ninguém mais vê (RF-039) |
| **Gestor direto do receptor e RH** | Saber que o feedback foi comunicado, porque o processo só se completa com a conversa e a avaliação da sessão (UC-12; E01 §13) |
| **Organização contratante** | Não expor o conteúdo do feedback a quem não está no público mínimo, nem em convites e e-mails (RNF-001, RNF-002) |

## 5. Pré-condições

1. O Emissor está autenticado (RF-003).
2. Os participantes estão cadastrados e ativos (UC-01).

## 6. Garantia de sucesso (pós-condições)

1. A sessão está gravada como agendada, com organizador, data e hora futuras, assunto, participantes e, se houver, o feedback discutido e a pauta compartilhada (RF-037, RF-039; dicionário de dados, `SessaoFeedback`, `ParticipanteSessao`).
2. Os participantes receberam o comunicado da sessão dentro do sistema e por e-mail, sem o conteúdo do feedback (RF-037, DS-10; UC11-D03).
3. O lembrete antes da sessão está programado (RF-037; UC-31).
4. O registro está na trilha de auditoria (RNF-005).

## 7. Cenário de sucesso principal

O cenário descreve o caso mais comum: o gestor acabou de registrar um feedback construtivo e agenda a conversa com o colaborador.

1. O Emissor pede para agendar a sessão a partir de um feedback que ele enviou (UC-08, extensão 12b).
2. O Sistema preenche o receptor como participante, propõe um assunto genérico, como "Conversa de feedback", e pede a data, a hora e outros participantes, se houver (RF-037; UC11-D03).
3. O Emissor pede sugestões de horário.
4. O Sistema sugere horários dos próximos dias em que o Emissor e os participantes informaram estar livres (RF-038; UC11-D02).
5. O Emissor escolhe um dos horários e, se quiser, escreve a pauta compartilhada (RF-039).
6. O Sistema apresenta o resumo da sessão e informa o que os participantes vão receber no comunicado.
7. O Emissor confirma o agendamento.
8. O Sistema grava a sessão como agendada, envia o comunicado aos participantes, programa o lembrete e registra a operação na trilha de auditoria (RF-037, RNF-005, DS-10).
9. O Sistema confirma o agendamento ao Emissor.

## 8. Extensões

**\*a. Um participante quer escrever anotações privadas sobre a sessão.**

1. O participante abre a sessão e escreve as suas anotações.
2. O Sistema grava as anotações visíveis só para ele (RF-039; `ParticipanteSessao.anotacao_privada`).

**\*b. Um participante quer acrescentar um item à pauta compartilhada.**

1. O participante acrescenta o item.
2. O Sistema grava a pauta, que todos os participantes veem (RF-039).

**1a. O Emissor agenda uma sessão sem feedback vinculado, como uma conversa para combinar um plano de ação.**

1. O Emissor pede para agendar uma sessão e escolhe os participantes.
2. O cenário continua no passo 2, sem receptor pré-preenchido.

**1b. O feedback escolhido é confidencial.**

1. O Sistema informa que uma sessão do emissor com o receptor revelaria quem emitiu o feedback e não vincula a sessão a feedback confidencial (RN-004; UC11-D01).
2. O caso de uso termina. O plano de ação desse feedback é definido pelo receptor e pelo seu gestor direto, que podem agendar uma sessão sem feedback vinculado (RN-006; extensão 1a).

**4a. Os participantes não informaram horários livres, ou não há horário em comum nos próximos dias.**

1. O Sistema informa que não há sugestão de horário.
2. O Emissor informa a data e a hora diretamente.
3. O cenário continua no passo 5.

**5a. A data e a hora informadas já passaram.**

1. O Sistema informa que a sessão deve ser marcada para o futuro e sugere a correção (RNF-021).
2. O cenário volta ao passo 5.

**5b. O Emissor escreve na pauta o conteúdo do feedback ou dados sensíveis.**

1. O Sistema lembra que a pauta é vista por todos os participantes e orienta a não incluir dados sensíveis, de saúde ou de terceiros (RF-018; UC11-D03).
2. O cenário continua no passo 5.

**7a. O Emissor não confirma.**

1. O Sistema não grava a sessão.
2. O cenário volta ao passo 5.

**8a. O envio do e-mail falha para algum participante.**

1. O Sistema mantém a sessão, o aviso dentro do sistema e informa ao Emissor para quem o e-mail não saiu.
2. O cenário continua no passo 9.

**9a. Depois de agendada, o Emissor precisa mudar a data ou cancelar a sessão.**

1. O Emissor escolhe a sessão e informa a nova data e hora, ou pede o cancelamento.
2. O Sistema grava a mudança ou a situação cancelada, avisa os participantes e reprograma ou cancela o lembrete (RF-037).
3. O caso de uso termina.

**9b. A conversa aconteceu.**

1. O Emissor marca a sessão como realizada.
2. O Sistema grava a situação realizada e, se a sessão tem feedback vinculado, convida o emissor e o receptor a avaliá-la (UC-12).
3. O caso de uso termina.

## 9. Requisitos especiais

| Requisito | Como se aplica a este caso de uso |
|---|---|
| Visibilidade mínima | O comunicado, o lembrete e a pauta não trazem o conteúdo do feedback. Participantes fora do público mínimo não passam a ver o feedback por estarem na sessão (RNF-001, RNF-002; UC11-D03) |
| Confidencialidade do emissor | Sessão vinculada só a feedback identificado (RN-004; UC11-D01) |
| Privacidade das anotações | Anotação privada visível só ao próprio participante (RF-039) |
| Lembretes | Lembrete antes da sessão, que cada usuário pode desativar (RF-037, RF-040; UC-31) |
| Auditoria | Agendamento, mudança, cancelamento e realização na trilha de auditoria (RNF-005) |
| Idioma, acessibilidade e responsividade | Português do Brasil (RNF-016). ABNT NBR 17225:2025 e WCAG 2.2 A e AA (RNF-017 a RNF-023). Uso em computador e celular (RNF-027) |

## 10. Lista de variações de tecnologia e dados

1. **Origem:** a partir de um feedback identificado (UC-08, extensão 12b) ou sem feedback vinculado.
2. **Horário:** sugerido pelo Sistema a partir dos horários livres (RF-038, Could) ou informado pelo Emissor.
3. **Modo da conversa:** presencial ou remota. A conversa acontece fora do sistema (diagrama, seção 3).
4. **Comunicado e lembrete:** dentro do sistema e por e-mail (DS-10).
5. **Situação da sessão:** agendada, realizada ou cancelada.
6. **Uso por navegador** em computador ou celular (RNF-030, DS-07).

## 11. Frequência de ocorrência

Uma sessão para parte dos feedbacks: em geral os construtivos, que pedem conversa e plano de ação. Na E02, essas conversas são as mais frequentes e acontecem "quando eu e ela temos tempo, que geralmente é no final do expediente" (E02 §2). Os feedbacks positivos, mais informais, costumam dispensar a sessão (E02 §2).

## 12. Decisões de especificação

| # | Questão | Decisão | Justificativa |
|---|---|---|---|
| UC11-D01 | Uma sessão pode ser vinculada a um feedback confidencial? | Não | No feedback confidencial, a identidade do emissor fica oculta para o receptor (RN-004). Uma sessão entre os dois revelaria quem emitiu. Pela mesma razão, o plano de ação desse feedback é definido pelo receptor e pelo seu gestor direto, sem o emissor (RN-006; UC19-D04) |
| UC11-D02 | De onde vêm os horários sugeridos? | Dos horários livres que cada colaborador informa no sistema (`DisponibilidadeAgenda`). Sem esses dados, não há sugestão, e o Emissor informa o horário | A integração com agendas externas seria uma integração com sistema externo, fora desta versão (RF-004, RNF-025; ADR-13). O modelo já prevê os horários livres informados pelo colaborador para o RF-038 |
| UC11-D03 | O que o comunicado e a pauta podem conter? | O assunto, a data, a hora e os participantes. O conteúdo do feedback não vai no comunicado, no lembrete nem no e-mail, e o assunto proposto é genérico | Participantes como o RH ou um colega podem não estar no público mínimo do feedback (RNF-001), e o e-mail sai do ambiente protegido do sistema (RNF-004). O assunto é dado pessoal do receptor (dicionário de dados, `SessaoFeedback.assunto`) |

## 13. Rastreabilidade

| Tipo | Itens |
|---|---|
| Requisitos funcionais | RF-037, RF-038, RF-039 (do diagrama); RF-018, RF-040, RF-042 (relacionados) |
| Requisitos não funcionais | RNF-001, RNF-002, RNF-004, RNF-005, RNF-016, RNF-017 a RNF-023, RNF-021, RNF-027, RNF-030 |
| Regras de negócio | RN-004, RN-006 |
| Entidades do modelo ER | `SessaoFeedback`, `ParticipanteSessao`, `DisponibilidadeAgenda`, `Feedback`, `Notificacao`, `RegistroAuditoria` |
| Casos de uso relacionados | UC-08 (feedback comunicado, extensão 12b), UC-12 (avaliação da sessão), UC-19 (plano de ação), UC-31 (lembrete) |
| Decisões aplicadas | DS-07, DS-10 (especificação suplementar); ADR-13 (decisões arquiteturais); UC19-D04 |
| Fontes | [Entrevista 01](../../../elicitacao/entrevistas/Entrevista01_Adriana.md), §5 e §13; [Entrevista 02](../../../elicitacao/entrevistas/Entrevista02_Eliene.md), §2 e §8; [Processo AS-IS e dores](../../../elicitacao/bpmn/Processo_AS-IS_e_Dores.md) (D2 do AS-IS 2) |
