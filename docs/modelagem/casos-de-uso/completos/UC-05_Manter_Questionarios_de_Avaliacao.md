# UC-05 Manter questionários de avaliação

**Projeto:** Sistema Web de Feedback e Gestão de Competências
**Formato:** completo (Larman, cap. 6) · **Issue:** #91 · **Versão:** 1.1 · **Data:** 08/12/2026
**Responsável:** Júlia de Souza Nascimento · **Revisora:** Verônica Ribeiro Oliveira Palmeira
**Prioridade:** Must · **Área:** Organização e parâmetros · [Diagrama](../Diagrama_Casos_de_Uso.md#41-organização-e-parâmetros) · [Modelo e convenções](../Casos_de_Uso_Completos.md)

## Histórico de revisões

| Versão | Data | Descrição | Autora |
|---|---|---|---|
| 1.0 | 08/12/2026 | Versão inicial | Júlia de Souza Nascimento |
| 1.1 | 08/12/2026 | Ajustes da revisão: pré-condição com o Gestor e o segundo fator do RH; passo 6 sem o significado dos extremos | Júlia de Souza Nascimento |

---

## 1. Escopo

Sistema Web de Feedback e Gestão de Competências.

## 2. Nível

Objetivo do usuário.

## 3. Ator principal

**RH**, que cria os questionários e define o padrão da organização: o "formulário pré-pronto de avaliação do RH" (E01 §29; RF-007, RF-008). **Gestor**, que acrescenta ao padrão perguntas específicas para um colaborador da sua equipe (RF-008; extensão 1b).

## 4. Interessados e interesses

| Interessado | Interesse |
|---|---|
| **RH** | Montar um questionário uma vez e reaproveitá-lo em outros ciclos (RF-007). Mudar as perguntas quando a organização muda, sem programação: "eu posso pensar em perguntas fixas, por exemplo, como eu posso pensar em novas características de perguntas" (E01 §29; RNF-026) |
| **Gestor** | Acrescentar ao questionário padrão perguntas para um colaborador com metas próprias (RF-008; E01 §29) |
| **Avaliador convidado** (UC-14) | Responder a perguntas claras, com o tipo de resposta adequado a cada uma (RF-009), e concluir a avaliação de um colega em até 20 minutos (RNF-014) |
| **Colaborador avaliado** | Ser avaliado por comportamentos observáveis ligados às competências do cargo, e não por personalidade, opinião ou vida privada (RN-001, RN-014) |
| **Organização contratante** | Obter respostas em escala, que geram os números da análise com tendências e gráficos pedida pelo enunciado (RF-009). Não usar critérios discriminatórios (RN-014) |

## 5. Pré-condições

1. O Ator está autenticado com perfil RH, com o segundo fator ativo (RF-003, RNF-006), ou, na extensão 1b, com perfil Gestor.
2. As competências estão cadastradas (UC-03).

## 6. Garantia de sucesso (pós-condições)

1. O questionário está gravado com título, descrição e perguntas. Cada pergunta tem enunciado, tipo de resposta, ordem e indicação de obrigatória, e pode estar ligada a uma competência e a um cargo (RF-007, RF-009).
2. As perguntas de escala têm o menor e o maior valor definidos, com o menor abaixo do maior (RF-009).
3. Se foi marcado como modelo, o questionário pode ser usado em qualquer ciclo (RF-007). Se foi marcado como padrão, ele é o único padrão vigente da organização (RF-008).
4. Os ciclos que já usam uma versão anterior do questionário continuam com ela (UC05-D01).
5. A operação está registrada na trilha de auditoria (RNF-005).

## 7. Cenário de sucesso principal

O cenário descreve o caso mais comum: o RH cria um questionário modelo para a avaliação entre pares.

1. O RH pede para criar um questionário.
2. O Sistema pede o título e a descrição, com as orientações aos avaliadores.
3. O RH informa o título e a descrição.
4. O RH acrescenta uma pergunta: o enunciado, a competência avaliada, o cargo a que se restringe, se houver, o tipo de resposta e se a resposta é obrigatória (RF-007, RF-009).
5. O Sistema orienta a perguntar sobre comportamentos observáveis, sem tratar de personalidade, opinião, vida privada ou critério discriminatório, com um exemplo (RN-001, RN-014).
6. Se o tipo é escala ordinal, o RH informa o menor e o maior valor da escala (`Pergunta.escala_min` e `Pergunta.escala_max`).
7. O RH repete os passos 4 a 6 até completar as perguntas e define a ordem delas.
8. O Sistema apresenta o questionário como o avaliador o verá, com a quantidade de perguntas obrigatórias, e pergunta se ele será um modelo reutilizável (RF-007; UC05-D03).
9. O RH marca o questionário como modelo e confirma.
10. O Sistema grava o questionário na versão 1 e registra a operação na trilha de auditoria (RNF-005).

## 8. Extensões

**\*a. O RH quer remover uma pergunta.**

1. Se o questionário já foi usado, a remoção segue a extensão 1c e gera uma nova versão. As respostas já dadas à pergunta continuam guardadas.
2. Se nunca foi usado, o Sistema remove a pergunta.

**1a. O RH quer partir de um questionário que já existe.**

1. O RH escolhe um modelo.
2. O Sistema cria uma cópia, que guarda de qual modelo veio (`Questionario.questionario_origem_id`).
3. O cenário continua no passo 3, com as perguntas da cópia já preenchidas.

**1b. O Gestor quer acrescentar perguntas ao questionário padrão para um colaborador da sua equipe.**

1. O Gestor escolhe o colaborador entre os da sua equipe.
2. O Sistema apresenta o questionário padrão, sem permitir alterar as perguntas dele.
3. O Gestor acrescenta uma ou mais perguntas, como nos passos 4 a 6, e o Sistema as liga ao colaborador escolhido (RF-008; `Pergunta.colaborador_alvo_id`).
4. O Sistema grava as perguntas e registra a operação na trilha de auditoria. Elas aparecem só nas avaliações desse colaborador. O caso de uso termina.

**1c. O RH quer alterar um questionário que já foi usado em um ciclo.**

1. O Sistema informa os ciclos que usam o questionário e que a alteração vai gerar uma nova versão (UC05-D01).
2. O RH altera o questionário, como nos passos 3 a 7.
3. O Sistema grava a nova versão. Os ciclos que já usam a versão anterior não mudam. O caso de uso termina.

**1d. O RH quer alterar um questionário que nunca foi usado.**

1. O RH altera o questionário, como nos passos 3 a 7, e o Sistema grava as mudanças na mesma versão.
2. O caso de uso termina.

**4a. O RH não liga a pergunta a nenhuma competência.**

1. O Sistema aceita e avisa que as respostas dessa pergunta não entram na evolução por competência dos painéis (RF-049; UC05-D02).
2. O cenário continua no passo 5.

**4b. O tipo de resposta é valor numérico, atingido ou não atingido, ou texto livre.**

1. O Sistema não pede escala.
2. Se o tipo é texto livre, o Sistema acrescenta para o avaliador a orientação contra dados sensíveis (RF-018).
3. O cenário continua no passo 7.

**4c. A organização usa pesos nos resultados.**

1. O RH informa o peso de cada pergunta, zero ou maior (RF-010).
2. O cenário continua no passo 5.

**6a. O menor valor da escala não é menor que o maior.**

1. O Sistema identifica o problema e sugere a correção (RNF-021).
2. O cenário volta ao passo 6.

**8a. O questionário tem tantas perguntas obrigatórias que pode passar de 20 minutos por avaliado.**

1. O Sistema avisa que o RNF-014 pede que um avaliador conclua a avaliação de um colega em até 20 minutos e sugere rever as perguntas obrigatórias (UC05-D03).
2. O RH revisa as perguntas, e o cenário volta ao passo 7, **ou** mantém o questionário, e o cenário continua no passo 9.

**9a. O RH quer definir este questionário como padrão da organização.**

1. O Sistema informa qual é o padrão vigente, se houver, e que ele deixará de ser o padrão (RF-008).
2. O RH confirma, e o Sistema grava o novo padrão.
3. O cenário continua no passo 10.

**9b. O questionário é só para um ciclo, e não um modelo.**

1. O RH deixa a opção de modelo desmarcada.
2. O cenário continua no passo 10. O questionário fica disponível para ser escolhido no planejamento do ciclo (UC-13).

## 9. Requisitos especiais

| Requisito | Como se aplica a este caso de uso |
|---|---|
| Parametrização | Questionários, perguntas e tipos de resposta são mantidos pela organização, sem alteração de código (RNF-026) |
| Perguntas não discriminatórias | Orientação permanente sobre RN-001 e RN-014 no cadastro de cada pergunta. A revisão do conteúdo é do RH |
| Tempo de resposta do avaliador | Aviso quando o questionário pode passar de 20 minutos por avaliado (RNF-014) |
| Transparência dos pesos | Pesos das perguntas são exibidos junto com os resultados calculados com eles (RN-008) |
| Autenticação forte e auditoria | O RH usa dois fatores (RNF-006). Criação, alteração, nova versão e troca do padrão vão para a trilha de auditoria (RNF-005) |
| Idioma, acessibilidade e responsividade | Interface e modelos de perguntas em português do Brasil (RNF-016). ABNT NBR 17225:2025 e WCAG 2.2 A e AA (RNF-017 a RNF-023). Uso em computador e celular (RNF-027) |

## 10. Lista de variações de tecnologia e dados

1. **Tipo de resposta** de cada pergunta: escala ordinal, valor numérico, atingido ou não atingido, ou texto livre (RF-009; E01 §27).
2. **Uso do questionário:** modelo reutilizável, questionário de um só ciclo ou padrão da organização (RF-007, RF-008).
3. **Alcance da pergunta:** todos os avaliados, só um cargo ou só um colaborador, quando acrescentada pelo gestor (RF-008).
4. **Peso:** com ou sem peso por pergunta (RF-010, Could).
5. **Uso por navegador** em computador ou celular (RNF-030, DS-07).

## 11. Frequência de ocorrência

Concentrada antes de cada ciclo formal, que a PO citou como de 3 ou 4 meses (E01 §5): o RH revê os modelos e o padrão, e os gestores acrescentam perguntas para os seus colaboradores. Fora disso, é eventual.

## 12. Decisões de especificação

| # | Questão | Decisão | Justificativa |
|---|---|---|---|
| UC05-D01 | O que acontece ao alterar um questionário que já foi usado em um ciclo? | A alteração gera uma nova versão (`Questionario.versao`). Os ciclos que já usam a versão anterior continuam com ela | Mudar as perguntas de um ciclo em andamento invalidaria as respostas já dadas e a comparação entre avaliadores. O modelo já tem o número de versão no questionário |
| UC05-D02 | Toda pergunta precisa de uma competência? | Não. A competência é opcional, mas a pergunta sem competência não entra na evolução por competência | O modelo deixa `Pergunta.competencia_id` opcional, porque há perguntas gerais, como um comentário livre. O aviso evita que o RH deixe de ligar por esquecimento uma pergunta que deveria alimentar os painéis (RF-049) |
| UC05-D03 | Como atender ao RNF-014 já na montagem do questionário? | O Sistema mostra a quantidade de perguntas obrigatórias e avisa quando o questionário pode passar de 20 minutos por avaliado, sem impedir a gravação | O RNF-014 limita o tempo do avaliador, e esse tempo depende do tamanho do questionário. Um aviso deixa a decisão com o RH, que conhece o contexto da organização. O limite de 20 minutos vem dos questionários aplicados (Q01 e Q02) |

## 13. Rastreabilidade

| Tipo | Itens |
|---|---|
| Requisitos funcionais | RF-007, RF-008, RF-009 (do diagrama); RF-010, RF-018, RF-049 (relacionados) |
| Requisitos não funcionais | RNF-005, RNF-006, RNF-014, RNF-016, RNF-017 a RNF-023, RNF-026, RNF-027, RNF-030 |
| Regras de negócio | RN-001, RN-008, RN-014 |
| Entidades do modelo ER | `Questionario`, `Pergunta`, `Competencia`, `Cargo`, `Colaborador`, `RegistroAuditoria` |
| Casos de uso relacionados | UC-03 (competências), UC-13 (escolha do questionário no ciclo), UC-14 (resposta do avaliador) |
| Decisões aplicadas | DS-07 (especificação suplementar) |
| Fontes | [Entrevista 01](../../../elicitacao/entrevistas/Entrevista01_Adriana.md), §5, §27 e §29; [Síntese dos questionários](../../../elicitacao/questionarios/Sintese.md); [Dicionário de dados](../../../especificacao/Dicionario_de_Dados.md), seção 3.2 |
