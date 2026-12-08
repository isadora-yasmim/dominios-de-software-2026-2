# UC-09 Solicitar feedback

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

**Colaborador, no papel de solicitante**: quem quer saber como está se saindo num tema e pede feedback a colegas fora do ciclo formal (RF-031). Os colegas respondem pelo UC-08 (diagrama, seção 5).

## 4. Interessados e interesses

| Interessado | Interesse |
|---|---|
| **Solicitante** | Receber feedback quando precisa, sem esperar o próximo ciclo formal. Escolher de quem quer ouvir e sobre o quê, com prazo (RF-031). A solicitação foi avaliada como "útil" nos dois questionários |
| **Colegas destinatários** | Saber o tema e o prazo antes de aceitar. Poder recusar sem constrangimento. Saber, antes de responder, se a sua identidade ficará visível para o solicitante (RF-019; UC08-D04) |
| **Gestor direto do solicitante** | Ver os feedbacks recebidos pelo colaborador, inclusive os dados a pedido dele (RNF-001) |
| **Organização contratante** | Estimular a cultura de feedback para além do gestor, sem criar um canal de avaliação paralelo ao ciclo formal |

## 5. Pré-condições

1. O Solicitante está autenticado (RF-003).
2. Os colegas destinatários estão cadastrados e ativos (UC-01).

## 6. Garantia de sucesso (pós-condições)

1. A solicitação está gravada com o solicitante, o tema, o prazo e pelo menos um destinatário, cada um com a situação pendente (RF-031; dicionário de dados, `SolicitacaoFeedback`, `DestinatarioSolicitacao`).
2. Cada destinatário foi avisado dentro do sistema e por e-mail (DS-10).
3. A solicitação aparece para cada destinatário como pendente, até ele responder pelo UC-08 ou recusar.
4. O registro está na trilha de auditoria (RNF-005).

## 7. Cenário de sucesso principal

O cenário descreve o caso mais comum: um colaborador pede feedback a três colegas sobre uma apresentação.

1. O Solicitante pede para solicitar feedback.
2. O Sistema pede o tema, o prazo de resposta e os colegas destinatários.
3. O Solicitante informa o tema, por exemplo "Minha apresentação do resultado do trimestre na reunião de 25/11", e o prazo.
4. O Solicitante escolhe os destinatários entre os colaboradores ativos.
5. O Sistema apresenta um resumo e informa como cada destinatário será identificado ao responder: entre pares, de forma confidencial; o gestor e colegas de outra área, de forma identificada (RN-004; UC08-D04).
6. O Solicitante confirma.
7. O Sistema grava a solicitação, avisa cada destinatário e registra a operação na trilha de auditoria (RF-031, RNF-005, DS-10).
8. O Sistema confirma o envio e mostra a situação de cada destinatário: pendente.
9. Um destinatário responde à solicitação pelo UC-08 (extensão 1a), e a situação dele passa a atendida.
10. O Sistema avisa o Solicitante de que há um novo feedback no seu histórico (UC08-D01).

## 8. Extensões

**\*a. O Solicitante quer acompanhar a solicitação.**

1. O Sistema apresenta, para cada destinatário, a situação: pendente, atendida ou recusada. Se o prazo terminou, as pendentes aparecem como "sem resposta" (UC09-D02).
2. O caso de uso termina.

**3a. O prazo informado não é posterior à data de hoje.**

1. O Sistema informa que o prazo deve ser uma data futura e sugere a correção (RNF-021).
2. O cenário volta ao passo 3.

**3b. O Solicitante escreve no tema dados sensíveis ou de terceiros.**

1. O Sistema orienta a descrever só o assunto sobre o qual quer o feedback, sem dados sensíveis, de saúde ou de terceiros (RF-018).
2. O cenário volta ao passo 3.

**4a. O Solicitante escolhe a si mesmo como destinatário.**

1. O Sistema informa que o destinatário deve ser outra pessoa (dicionário de dados, `DestinatarioSolicitacao.destinatario_id`).
2. O cenário volta ao passo 4.

**4b. O Solicitante escolhe um único destinatário entre pares.**

1. O Sistema avisa que, com um só destinatário, o Solicitante poderá deduzir quem respondeu, mesmo no modo confidencial (RF-019; UC08-D04).
2. O Solicitante acrescenta destinatários, e o cenário volta ao passo 4, **ou** mantém o destinatário, e o cenário continua no passo 5.

**6a. O Solicitante não confirma.**

1. O Sistema não grava a solicitação.
2. O cenário volta ao passo 3.

**9a. O destinatário recusa a solicitação.**

1. O destinatário informa a recusa, sem precisar justificar.
2. O Sistema grava a situação recusada e avisa o Solicitante, sem conteúdo nem justificativa (UC09-D01).
3. O cenário continua no passo 9 para os demais destinatários.

**9b. O prazo termina sem que um destinatário responda.**

1. A solicitação deixa de aparecer como pendente para esse destinatário, que não pode mais respondê-la (UC09-D02).
2. Na situação vista pelo Solicitante, o destinatário aparece como "sem resposta".
3. O caso de uso termina para esse destinatário.

## 9. Requisitos especiais

| Requisito | Como se aplica a este caso de uso |
|---|---|
| Transparência da identificação | Antes de confirmar, o Solicitante sabe como cada destinatário será identificado, e cada destinatário sabe o mesmo antes de responder (RF-019) |
| Visibilidade mínima | O feedback de resposta segue o público mínimo do UC-08: solicitante, emissor, gestor direto do solicitante e RH (RNF-001, RNF-002) |
| Aviso | Aviso aos destinatários dentro do sistema e por e-mail, sem o conteúdo do tema no e-mail (DS-10; UC09-D03) |
| Auditoria | Criação, resposta e recusa na trilha de auditoria (RNF-005) |
| Idioma, acessibilidade e responsividade | Português do Brasil (RNF-016). ABNT NBR 17225:2025 e WCAG 2.2 A e AA (RNF-017 a RNF-023). Uso em computador e celular (RNF-027) |

## 10. Lista de variações de tecnologia e dados

1. **Destinatários:** um ou vários colegas, da mesma equipe, de outra área ou o próprio gestor.
2. **Modo de identificação da resposta:** confidencial entre pares e identificado para o gestor e para colegas de outra área (RN-004; UC08-D04).
3. **Situação de cada destinatário:** pendente, atendida, recusada ou, depois do prazo, sem resposta.
4. **Aviso:** dentro do sistema e por e-mail (DS-10).
5. **Uso por navegador** em computador ou celular (RNF-030, DS-07).

## 11. Frequência de ocorrência

Eventual, por iniciativa do colaborador, entre um ciclo formal e outro, que a PO citou como de 3 ou 4 meses (E01 §5). O recurso foi avaliado como "útil" nos dois questionários (RF-031), o que indica uso regular, mas bem menor que o do registro de feedback (UC-08).

## 12. Decisões de especificação

| # | Questão | Decisão | Justificativa |
|---|---|---|---|
| UC09-D01 | O destinatário pode recusar? Precisa justificar? | Pode recusar, sem justificativa. O Solicitante vê só que houve recusa | O modelo prevê a situação `RECUSADA` (`DestinatarioSolicitacao.status`). Exigir justificativa criaria um texto avaliativo fora do feedback, sem fatos (RN-001), e constrangeria quem recusa |
| UC09-D02 | O que acontece quando o prazo termina? | A solicitação fecha para quem não respondeu, que aparece como "sem resposta". A situação é calculada pela data, sem valor novo no modelo | O prazo é campo obrigatório da solicitação (RF-031), e sem efeito ele perderia o sentido. Calcular "sem resposta" a partir de `PENDENTE` e do prazo evita mudar a enumeração do modelo |
| UC09-D03 | O e-mail de aviso traz o tema da solicitação? | Não. O e-mail avisa que há uma solicitação de feedback e de quem é. O tema e o prazo aparecem dentro do sistema | O tema é dado pessoal do solicitante (dicionário de dados, `SolicitacaoFeedback.tema`). Fora do sistema, o e-mail não tem as proteções de acesso e de auditoria (RNF-004, RNF-005) |

## 13. Rastreabilidade

| Tipo | Itens |
|---|---|
| Requisitos funcionais | RF-031 (do diagrama); RF-018, RF-019 (relacionados) |
| Requisitos não funcionais | RNF-001, RNF-002, RNF-004, RNF-005, RNF-016, RNF-017 a RNF-023, RNF-021, RNF-027, RNF-030 |
| Regras de negócio | RN-001, RN-004 |
| Entidades do modelo ER | `SolicitacaoFeedback`, `DestinatarioSolicitacao`, `Feedback` (`solicitacao_id`), `Notificacao`, `RegistroAuditoria` |
| Casos de uso relacionados | UC-08 (resposta à solicitação, extensão 1a) |
| Decisões aplicadas | DS-07, DS-10 (especificação suplementar); UC08-D01, UC08-D04 |
| Fontes | [Síntese dos questionários](../../../elicitacao/questionarios/Sintese.md); [Entrevista 01](../../../elicitacao/entrevistas/Entrevista01_Adriana.md), §5; [Dicionário de dados](../../../especificacao/Dicionario_de_Dados.md), seção 3.3 |
