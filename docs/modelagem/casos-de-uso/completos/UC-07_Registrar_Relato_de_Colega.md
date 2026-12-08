# UC-07 Registrar relato de colega

**Projeto:** Sistema Web de Feedback e Gestão de Competências
**Formato:** completo (Larman, cap. 6) · **Issue:** #92 · **Versão:** 1.0 · **Data:** 08/12/2026
**Responsável:** Júlia de Souza Nascimento · **Revisor:** Davi Augusto Ferreira de Carvalho
**Prioridade:** Could · **Área:** Feedback do dia a dia · [Diagrama](../Diagrama_Casos_de_Uso.md#42-feedback-do-dia-a-dia) · [Modelo e convenções](../Casos_de_Uso_Completos.md)

## Histórico de revisões

| Versão | Data | Descrição | Autora |
|---|---|---|---|
| 1.0 | 08/12/2026 | Versão inicial | Júlia de Souza Nascimento |

---

## 1. Escopo

Sistema Web de Feedback e Gestão de Competências.

## 2. Nível

Objetivo do usuário. Estende o UC-06: é uma variação do registro de fato, só para o gestor e com a regra de confirmação (diagrama, seção 5).

## 3. Ator principal

**Gestor**: quem recebe de um colaborador o relato de um fato sobre outra pessoa. Na E02, "o que mais acontece é gente de uma equipe vir me avisar de alguma coisa e pedir pra eu conversar com determinada pessoa" (E02 §3; RF-012).

## 4. Interessados e interesses

| Interessado | Interesse |
|---|---|
| **Gestor** | Não perder o relato recebido, para verificá-lo e, se confirmado, dar o feedback. Separar o que ele viu do que ouviu: "eu sempre procuro ver por mim mesma antes de falar com a pessoa" (E02 §4) |
| **Colaborador que relatou** (relator) | Não ter a identidade revelada ao colaborador relatado: "eu não falo quem foi que reclamou" (E02 §3; RF-012) |
| **Colaborador relatado** | Receber feedback só sobre fatos que o próprio gestor confirmou, e não sobre um "ouvi dizer" (RN-001; RF-012). Não ser alvo de um canal de denúncia disfarçado (RN-009) |
| **Organização contratante** | Manter o sistema como ferramenta de feedback, e não de reclamações: "não é um software de reclamações, é um software de feedbacks" (E01 §32; RN-009). Proteger o dado do relator, que é pessoal e confidencial (dicionário de dados, `Fato.relator_id`) |

## 5. Pré-condições

1. O Gestor está autenticado (RF-003).
2. O relator e o colaborador relatado estão cadastrados e ativos (UC-01).

## 6. Garantia de sucesso (pós-condições)

1. O fato está gravado como relato, com o relator, o colaborador relatado, a data de ocorrência e a descrição, e marcado como ainda não confirmado (RF-012; dicionário de dados, `Fato`).
2. O relato é visível só para o Gestor que o registrou, e o relator nunca é exibido ao relatado (RF-011, RF-012; UC07-D01).
3. O relato só poderá embasar um feedback depois que o Gestor registrar que o confirmou por observação própria (RF-012; P-06).
4. O registro está na trilha de auditoria (RNF-005).

## 7. Cenário de sucesso principal

O cenário descreve o caso mais comum: um colaborador relata ao gestor um fato sobre um colega da mesma equipe, e o gestor anota para verificar.

1. No registro de fato (UC-06, passo 1), o Gestor indica que o fato é um relato de colega.
2. O Sistema pede o relator, o colaborador relatado, a data em que o fato ocorreu e a descrição, e informa que o relator nunca será mostrado ao relatado e que o relato só embasa um feedback depois de confirmado por observação própria do Gestor (RF-012).
3. O Gestor informa o relator, o relatado, a data e a descrição do que foi relatado.
4. O Sistema orienta a descrever o fato relatado, sem opinião do relator nem dados sensíveis (RN-001, RF-018).
5. O Gestor confirma o registro.
6. O Sistema grava o fato como relato não confirmado, visível só para o Gestor, e registra a operação na trilha de auditoria (RF-012, RNF-005).
7. Dias depois, o Gestor observa pessoalmente o comportamento relatado e pede para confirmar o relato.
8. O Sistema pede que o Gestor declare que verificou o fato por observação própria e permite complementar a descrição com o que ele viu.
9. O Gestor declara a verificação e complementa a descrição.
10. O Sistema marca o relato como confirmado e informa que ele já pode embasar um feedback para o relatado (UC-08, passo 5).

## 8. Extensões

**\*a. O Gestor desiste de verificar o relato.**

1. O Gestor exclui o relato, que ainda não foi vinculado a nenhum feedback (UC06-D01).
2. O Sistema exclui o relato e registra a exclusão na trilha de auditoria. O caso de uso termina.

**3a. O relatado não é da equipe do Gestor.**

1. O Sistema informa que o relato deve ser levado ao gestor direto do relatado, que é quem conversa com ele (UC07-D02).
2. O cenário volta ao passo 3.

**3b. O relator e o relatado são a mesma pessoa.**

1. O Sistema informa que, nesse caso, o fato não é um relato de colega e oferece o registro de fato comum (UC-06).
2. O cenário volta ao passo 3.

**3c. O relato descreve uma irregularidade, como assédio ou fraude, e não um comportamento de trabalho a desenvolver.**

1. O Sistema lembra que não é canal de denúncia e apresenta o atalho para o canal de denúncias da organização (RN-009, RF-064).
2. O Gestor encaminha o caso pelo canal da organização, e o caso de uso termina, **ou** registra o comportamento de trabalho observado, e o cenário volta ao passo 3.

**3d. A data informada é posterior à data atual.**

1. O Sistema informa que o fato não pode ter data futura e sugere a correção (RNF-021).
2. O cenário volta ao passo 3.

**7a. O Gestor tenta usar o relato num feedback antes de confirmá-lo.**

1. O Sistema informa que o relato ainda não foi confirmado (UC-08, extensão 5a).
2. O Gestor confirma o relato, e o cenário continua no passo 8, **ou** escolhe outro fato no UC-08.

**9a. O Gestor observou algo diferente do relatado.**

1. O Gestor não confirma o relato.
2. O Gestor registra o que de fato observou como fato comum (UC-06), e o relato continua não confirmado, sem poder embasar feedback.
3. O caso de uso termina.

## 9. Requisitos especiais

| Requisito | Como se aplica a este caso de uso |
|---|---|
| Sigilo do relator | O relator é guardado separado da descrição exibida e nunca aparece para o relatado, nem no feedback, nem na réplica, nem no histórico (RF-012). Toda consulta ao relator vai para a trilha de auditoria (RNF-005) |
| Confirmação obrigatória | O vínculo de um relato não confirmado a um feedback é recusado pelo Sistema, e não só desaconselhado (RF-012; dicionário de dados, `FeedbackFato`) |
| Não é canal de denúncia | Atalho para o canal da organização quando o relato é uma irregularidade (RN-009, RF-064) |
| Segurança | Conteúdo criptografado em trânsito e em repouso (RNF-004) |
| Idioma, acessibilidade e responsividade | Português do Brasil (RNF-016). ABNT NBR 17225:2025 e WCAG 2.2 A e AA (RNF-017 a RNF-023). Uso em computador e celular (RNF-027) |

## 10. Lista de variações de tecnologia e dados

1. **Situação do relato:** não confirmado ou confirmado pelo Gestor. Se o Gestor desiste de verificar, o relato é excluído (extensão \*a).
2. **Observado:** um colaborador da equipe do Gestor. Relatos sobre a equipe como um todo seguem o UC-06, extensão 3a.
3. **Uso por navegador** em computador ou celular (RNF-030, DS-07).

## 11. Frequência de ocorrência

Ocasional. Na E02, receber relatos de colegas é a forma mais comum de feedback entre equipes, mas é "menos frequente" que o feedback dado pela gestora (E02 §3). A prioridade é Could, porque a fonte é única (RF-012).

## 12. Decisões de especificação

| # | Questão | Decisão | Justificativa |
|---|---|---|---|
| UC07-D01 | Quem vê o relator? | Só o Gestor que registrou o relato. Nem o relatado, nem os demais leitores do feedback, que veem apenas o fato confirmado | RF-012 exige que o receptor não veja quem relatou, e a prática da E02 é não contar a ninguém (E02 §3). Depois de confirmado, o fato vale pela observação do próprio Gestor, e o relator deixa de ser necessário para entender o feedback (LGPD, art. 6º, III) |
| UC07-D02 | O Gestor pode registrar relato sobre alguém de fora da sua equipe? | Não. O relato é registrado pelo gestor direto do relatado | Na E02, quem recebe o relato pede ao gestor "pra eu conversar com determinada pessoa" (E02 §3): o relato serve para o gestor do relatado verificar e conversar. A confirmação por observação própria (RF-012) depende de o Gestor acompanhar o trabalho do relatado |

## 13. Rastreabilidade

| Tipo | Itens |
|---|---|
| Requisitos funcionais | RF-012 (do diagrama); RF-011, RF-018, RF-064 (relacionados) |
| Requisitos não funcionais | RNF-004, RNF-005, RNF-016, RNF-017 a RNF-023, RNF-027, RNF-030 |
| Regras de negócio | RN-001, RN-009 |
| Entidades do modelo ER | `Fato` (`eh_relato`, `relator_id`, `confirmado_pelo_autor`), `FeedbackFato`, `Colaborador`, `RegistroAuditoria` |
| Casos de uso relacionados | UC-06 (estendido), UC-08 (feedback que usa o relato confirmado) |
| Decisões aplicadas | P-06 (lista geral); DS-07 (especificação suplementar); UC06-D01 |
| Fontes | [Entrevista 01](../../../elicitacao/entrevistas/Entrevista01_Adriana.md), §32; [Entrevista 02](../../../elicitacao/entrevistas/Entrevista02_Eliene.md), §3 e §4; [Processo AS-IS e dores](../../../elicitacao/bpmn/Processo_AS-IS_e_Dores.md) (D5 do AS-IS 2) |
