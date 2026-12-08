# UC-04 Atribuir competências específicas

**Projeto:** Sistema Web de Feedback e Gestão de Competências
**Formato:** completo (Larman, cap. 6) · **Issue:** #91 · **Versão:** 1.0 · **Data:** 08/12/2026
**Responsável:** Júlia de Souza Nascimento · **Revisora:** Verônica Ribeiro Oliveira Palmeira
**Prioridade:** Must · **Área:** Organização e parâmetros · [Diagrama](../Diagrama_Casos_de_Uso.md#41-organização-e-parâmetros) · [Modelo e convenções](../Casos_de_Uso_Completos.md)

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

**Gestor**: quem acompanha o desenvolvimento dos colaboradores da sua equipe. "Quem tem geralmente o maior poder é o gestor, né? Porque o feedback é dado do gestor para os seus colaboradores" (E01 §10; RF-006).

## 4. Interessados e interesses

| Interessado | Interesse |
|---|---|
| **Gestor** | Pedir a um colaborador, ou a um grupo, uma competência além das fixas do cargo: "além disso, eu acho que ela tem que melhorar a parte de modelagem dela. Então, eu posso fazer algumas especificidades para ela. Tá? Como eu posso fazer para o grupo também" (E01 §9). Fazer isso rápido, porque acompanhar cada um "dá trabalho" (E01 §9) |
| **Colaborador** | Saber quais competências específicas o gestor espera dele e por quê, para poder se desenvolver nelas. O enunciado pede orientar o receptor sobre as suas "competências específicas" (RF-006) |
| **RH** | Manter o catálogo de competências único, sem que cada gestor crie a sua versão de uma mesma competência (RF-005) |
| **Organização contratante** | Coletar só o necessário: a justificativa da atribuição não pode trazer dados sensíveis (RN-013, RF-018). Manter os critérios iguais para todos no mesmo cargo, que vêm das competências fixas (RN-007) |

## 5. Pré-condições

1. O Gestor está autenticado (RF-003).
2. O Gestor tem pelo menos um colaborador ativo na sua equipe (UC-01).
3. A competência desejada está cadastrada e ativa (UC-03).

## 6. Garantia de sucesso (pós-condições)

1. Cada colaborador escolhido tem a competência atribuída, com quem atribuiu, a data de início e, se houver, a data de fim e a justificativa. A atribuição a um grupo gerou uma atribuição por membro (RF-006; dicionário de dados, `CompetenciaAtribuida`).
2. A competência atribuída aparece junto com as fixas do cargo nos feedbacks e ciclos do colaborador durante a vigência (RF-021; UC04-D02).
3. O colaborador foi avisado dentro do sistema e vê a competência no seu painel (UC04-D01).
4. A operação está registrada na trilha de auditoria (RNF-005).

## 7. Cenário de sucesso principal

O cenário descreve o caso mais comum: o gestor atribui uma competência a um colaborador da sua equipe.

1. O Gestor pede para atribuir competências específicas.
2. O Sistema apresenta os colaboradores ativos da equipe do Gestor.
3. O Gestor escolhe o colaborador.
4. O Sistema apresenta as competências fixas do cargo do colaborador e as específicas já atribuídas e vigentes, e lista as demais competências ativas do catálogo.
5. O Gestor escolhe uma ou mais competências e informa a data de início, a data de fim, se houver, e o motivo da atribuição.
6. O Sistema orienta a descrever o motivo com fatos e comportamentos observáveis, sem dados sensíveis, de saúde ou de terceiros (RF-018).
7. O Gestor confirma a atribuição.
8. O Sistema grava a atribuição, registra a operação na trilha de auditoria e avisa o colaborador dentro do sistema (RNF-005; UC04-D01).
9. O Sistema confirma a atribuição ao Gestor.

## 8. Extensões

**\*a. O Gestor quer encerrar uma atribuição antes do prazo.**

1. O Gestor escolhe a atribuição e informa a data de fim.
2. O Sistema grava a data de fim, mantém o registro e avisa o colaborador. A competência continua no histórico dos feedbacks que a trataram (RF-048).
3. O caso de uso termina.

**3a. O Gestor quer atribuir a mesma competência a um grupo.**

1. O Gestor escolhe vários colaboradores da equipe ou a equipe inteira.
2. O Sistema apresenta os colaboradores que serão incluídos.
3. O cenário continua no passo 4, com as competências comuns ao grupo. No passo 8, o Sistema grava uma atribuição para cada membro e avisa cada um (dicionário de dados, `CompetenciaAtribuida`).

**3b. O colaborador procurado não é da equipe do Gestor.**

1. O colaborador não aparece na lista, porque o Gestor só atribui competências à própria equipe (RF-006; dicionário de dados, `CompetenciaAtribuida.colaborador_id`).
2. O cenário volta ao passo 3.

**4a. A competência de que o Gestor precisa não existe no catálogo.**

1. O Sistema informa que competências novas são cadastradas pelo RH ou pelo Administrador e oferece enviar a sugestão ao RH, com o nome e a descrição proposta (UC04-D03).
2. O caso de uso termina. A atribuição é feita depois que o RH cadastrar a competência no UC-03.

**5a. A competência escolhida já é fixa do cargo do colaborador.**

1. O Sistema informa que ela já faz parte do cargo e não a atribui de novo.
2. O cenário volta ao passo 5.

**5b. A competência já está atribuída e vigente para o colaborador.**

1. O Sistema apresenta a atribuição existente e oferece alterar a data de fim.
2. O cenário volta ao passo 5.

**5c. A data de fim é anterior à data de início.**

1. O Sistema identifica o problema e sugere a correção (RNF-021).
2. O cenário volta ao passo 5.

**7a. O Gestor não confirma.**

1. O Sistema não grava nada.
2. O caso de uso termina.

## 9. Requisitos especiais

| Requisito | Como se aplica a este caso de uso |
|---|---|
| Escopo do gestor | O Gestor só vê e só atribui competências à própria equipe (RNF-001; ADR-09) |
| Orientação sobre texto livre | O motivo da atribuição tem a orientação do RF-018 |
| Rapidez | A atribuição a um grupo é feita de uma só vez, sem repetir o processo para cada pessoa (RNF-021: não pedir de novo informação já fornecida) |
| Auditoria | Atribuição, alteração e encerramento vão para a trilha de auditoria (RNF-005) |
| Idioma, acessibilidade e responsividade | Português do Brasil (RNF-016). ABNT NBR 17225:2025 e WCAG 2.2 A e AA (RNF-017 a RNF-023). Uso em computador e celular (RNF-027) |

## 10. Lista de variações de tecnologia e dados

1. **Destinatário:** um colaborador, um grupo de colaboradores ou a equipe inteira (RF-006).
2. **Vigência:** com data de fim, para uma competência a desenvolver num período, ou sem data de fim.
3. **Aviso ao colaborador:** dentro do sistema (DS-10).
4. **Uso por navegador** em computador ou celular (RNF-030, DS-07).

## 11. Frequência de ocorrência

Eventual. Ocorre quando o gestor percebe que um colaborador ou um grupo precisa de uma competência além das do cargo, em geral ao planejar um ciclo (UC-13) ou depois de um feedback construtivo. A PO ressaltou que acompanhar cada colaborador "dá trabalho" e que muitas vezes o gerente não tem esse tempo (E01 §9), o que indica uso pontual, e não rotineiro.

## 12. Decisões de especificação

| # | Questão | Decisão | Justificativa |
|---|---|---|---|
| UC04-D01 | O colaborador é avisado da competência específica? | Sim, por aviso dentro do sistema, com a competência, a vigência e o motivo. A competência aparece no painel dele (UC-22) | O enunciado pede orientar o receptor sobre as suas competências específicas (RF-006). Sem aviso, o colaborador seria avaliado num ponto que não sabia que era esperado dele |
| UC04-D02 | A competência específica entra nos feedbacks e ciclos? | Sim. Durante a vigência, ela aparece com as fixas do cargo na escolha das competências do feedback (RF-021) e no planejamento do ciclo (UC-13) | O dicionário de dados aceita em `FeedbackCompetencia` uma "competência fixa do cargo ou atribuída ao receptor". É assim que o gestor acompanha a competência que pediu |
| UC04-D03 | O gestor pode criar uma competência nova ao atribuir? | Não. Ele envia uma sugestão ao RH, que cadastra no UC-03 | O RF-005 dá o cadastro de competências ao RH e ao administrador. Um catálogo único evita duas competências iguais com nomes diferentes, o que quebraria a evolução por competência nos painéis (RF-049) |

## 13. Rastreabilidade

| Tipo | Itens |
|---|---|
| Requisitos funcionais | RF-006 (do diagrama); RF-005, RF-018, RF-021, RF-048, RF-049 (relacionados) |
| Requisitos não funcionais | RNF-001, RNF-005, RNF-016, RNF-017 a RNF-023, RNF-027, RNF-030 |
| Regras de negócio | RN-007, RN-013 |
| Entidades do modelo ER | `CompetenciaAtribuida`, `Competencia`, `CargoCompetencia`, `Colaborador`, `Notificacao`, `RegistroAuditoria` |
| Casos de uso relacionados | UC-03 (catálogo de competências), UC-08 (competências do feedback), UC-13 (competências do ciclo), UC-22 (painel do colaborador) |
| Decisões aplicadas | DS-07, DS-10 (especificação suplementar); ADR-09 (decisões arquiteturais) |
| Fontes | [Entrevista 01](../../../elicitacao/entrevistas/Entrevista01_Adriana.md), §9 e §10; [Dicionário de dados](../../../especificacao/Dicionario_de_Dados.md), seção 3.2 |
