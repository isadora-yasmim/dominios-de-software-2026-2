# UC-03 Manter competências dos cargos

**Projeto:** Sistema Web de Feedback e Gestão de Competências
**Formato:** completo (Larman, cap. 6) · **Issue:** #91 · **Versão:** 1.1 · **Data:** 08/12/2026
**Responsável:** Júlia de Souza Nascimento · **Revisora:** Verônica Ribeiro Oliveira Palmeira
**Prioridade:** Must · **Área:** Organização e parâmetros · [Diagrama](../Diagrama_Casos_de_Uso.md#41-organização-e-parâmetros) · [Modelo e convenções](../Casos_de_Uso_Completos.md)

## Histórico de revisões

| Versão | Data | Descrição | Autora |
|---|---|---|---|
| 1.0 | 08/12/2026 | Versão inicial | Júlia de Souza Nascimento |
| 1.1 | 08/12/2026 | Ajustes da revisão: alteração do texto de uma competência restrita a correções de redação (extensão 1b, UC03-D03) | Júlia de Souza Nascimento |

---

## 1. Escopo

Sistema Web de Feedback e Gestão de Competências.

## 2. Nível

Objetivo do usuário.

## 3. Ator principal

**RH ou Administrador** (RF-005). A PO admitiu que o RH faça a personalização das competências (E01 §10), e o administrador parametriza o sistema sem alteração de código (RNF-026).

## 4. Interessados e interesses

| Interessado | Interesse |
|---|---|
| **RH e Administrador** | Definir uma vez o conjunto de competências de cada cargo e reaproveitá-lo em todos os feedbacks e ciclos: "isso é um conjunto de competências fixas para esse cargo" (E01 §9). Mudar as competências quando a organização muda, sem depender de programação (RNF-026) |
| **Gestor** | Partir das competências fixas do cargo para acompanhar a sua equipe e acrescentar as específicas no UC-04 (RF-006) |
| **Colaborador** | Saber, de forma clara, quais comportamentos são esperados no seu cargo. Ser avaliado por comportamentos observáveis, e não por traços de personalidade ou critérios discriminatórios (RN-001, RN-014) |
| **Organização contratante** | Ter critérios iguais para todos no mesmo cargo, porque o histórico pode ser um dos critérios de decisões como a promoção (RN-007; E01 §10). Não usar critérios proibidos (Constituição Federal, art. 7º, XXX e XXXI; Lei nº 9.029/1995) |

## 5. Pré-condições

1. O Ator está autenticado com perfil RH ou Administrador, com o segundo fator ativo (RF-003, RNF-006).
2. Os cargos estão cadastrados (UC-01).

## 6. Garantia de sucesso (pós-condições)

1. A competência está gravada com nome único e uma descrição dos comportamentos observáveis que a definem (RF-005, RN-001).
2. O cargo está associado às suas competências fixas, cada uma com peso, quando houver (RF-005, RF-010).
3. Os ciclos já abertos continuam com as competências que tinham na abertura, e a mudança no conjunto de competências do cargo vale para os ciclos e feedbacks seguintes (UC03-D01). O texto de uma competência já usada só recebe correções de redação (UC03-D03).
4. A operação está registrada na trilha de auditoria (RNF-005).

## 7. Cenário de sucesso principal

O cenário descreve o caso mais comum: o RH cadastra uma competência nova e a associa a um cargo.

1. O Ator pede para cadastrar uma competência.
2. O Sistema pede o nome e a descrição e orienta a descrever comportamentos observáveis, sem traços de personalidade, aspectos da vida privada ou critérios discriminatórios, com um exemplo (RN-001, RN-014).
3. O Ator informa o nome e a descrição, por exemplo "Comunicação: informa o andamento das tarefas nas reuniões da equipe e registra as decisões combinadas".
4. O Sistema confere se o nome é único e grava a competência como ativa.
5. O Ator escolhe o cargo ao qual a competência pertence.
6. O Sistema apresenta as competências fixas que o cargo já tem.
7. O Ator acrescenta a competência ao cargo e, se a organização usar pesos, informa o peso dela no cargo (RF-010).
8. O Sistema apresenta o conjunto de competências fixas do cargo como ficará e pede a confirmação.
9. O Ator confirma.
10. O Sistema grava a associação, registra a operação na trilha de auditoria e informa que a mudança vale para os próximos ciclos e feedbacks (RNF-005; UC03-D01).

## 8. Extensões

**1a. A competência já existe, e o Ator só quer associá-la a outro cargo.**

1. O Ator escolhe a competência na lista.
2. O cenário continua no passo 5.

**1b. O Ator quer alterar o nome ou a descrição de uma competência.**

1. O Sistema apresenta a competência, informa em quantos cargos, feedbacks e ciclos ela já foi usada e avisa que o texto alterado aparecerá em todos eles, inclusive no histórico. Por isso, a alteração serve só para corrigir a redação, sem mudar o comportamento esperado (UC03-D03).
2. Se o Ator quer mudar o sentido da competência, o Sistema orienta a cadastrar uma competência nova e a desativar a antiga pela extensão 1c, para que o histórico continue com o texto com que as pessoas foram avaliadas (UC03-D02, UC03-D03). O cenário continua no passo 2 do cenário principal.
3. Se é só uma correção, o Ator corrige o texto.
4. O Sistema grava a correção e registra na trilha de auditoria o texto anterior e o novo (RNF-005).
5. O caso de uso termina.

**1c. O Ator quer desativar uma competência.**

1. O Sistema informa os cargos que a usam e os ciclos abertos que a avaliam.
2. O Ator confirma.
3. O Sistema marca a competência como inativa, sem apagá-la. Ela deixa de aparecer para novos cargos, feedbacks e ciclos, e continua no histórico de quem já foi avaliado nela (UC03-D02).
4. O caso de uso termina.

**3a. O nome já pertence a outra competência.**

1. O Sistema informa a competência com o mesmo nome e oferece usá-la, como na extensão 1a.
2. O cenário volta ao passo 3.

**3b. A descrição fala de traço de personalidade ou de critério discriminatório, como "ser extrovertido" ou "ter até 30 anos".**

1. O Sistema não reconhece o conteúdo do texto. A orientação do passo 2 e a revisão do RH são o controle desta regra, como prevê o modelo ER (RN-001, RN-014; dicionário de dados, `Competencia.descricao`).
2. O cenário continua no passo 4.

**7a. O Ator quer remover uma competência do cargo.**

1. O Sistema informa que os colaboradores do cargo deixarão de tê-la como competência fixa nos próximos ciclos e feedbacks, e que o histórico não muda (UC03-D01).
2. O Ator confirma, e o cenário continua no passo 10.

**7b. O peso informado é negativo.**

1. O Sistema informa que o peso deve ser zero ou maior e sugere a correção (RNF-021).
2. O cenário volta ao passo 7.

**8a. O cargo fica sem nenhuma competência fixa.**

1. O Sistema avisa que os colaboradores desse cargo só terão as competências específicas atribuídas pelo gestor (UC-04).
2. O Ator confirma, e o cenário continua no passo 10, **ou** volta ao passo 7 para acrescentar outra competência.

**9a. O Ator não confirma.**

1. O Sistema não grava a associação. A competência cadastrada no passo 4 continua disponível.
2. O caso de uso termina.

## 9. Requisitos especiais

| Requisito | Como se aplica a este caso de uso |
|---|---|
| Parametrização | Competências e associações são mantidas pela própria organização, sem alteração de código (RNF-026) |
| Critérios não discriminatórios | Orientação permanente no formulário sobre RN-001 e RN-014. A revisão do conteúdo é do RH, e não de um filtro automático |
| Transparência dos pesos | Quando a organização usa pesos, eles aparecem junto com qualquer resultado calculado com eles (RN-008) |
| Autenticação forte e auditoria | Dois fatores para o Ator (RNF-006). Toda alteração vai para a trilha de auditoria (RNF-005) |
| Idioma, acessibilidade e responsividade | Português do Brasil (RNF-016). ABNT NBR 17225:2025 e WCAG 2.2 A e AA (RNF-017 a RNF-023). Uso em computador e celular (RNF-027) |

## 10. Lista de variações de tecnologia e dados

1. **Operação:** cadastrar, alterar ou desativar uma competência; associar ou remover uma competência de um cargo.
2. **Peso:** sem peso, quando a organização não usa pesos, ou com peso por competência no cargo (RF-010, Could).
3. **Uso por navegador** em computador ou celular (RNF-030, DS-07).

## 11. Frequência de ocorrência

Concentrada na implantação, quando cada cargo recebe o seu conjunto de competências. Depois, eventual: quando um cargo é criado ou quando a organização revê o que espera de um cargo, normalmente antes de planejar um novo ciclo (UC-13), que a PO citou como de 3 ou 4 meses (E01 §5).

## 12. Decisões de especificação

| # | Questão | Decisão | Justificativa |
|---|---|---|---|
| UC03-D01 | Uma mudança nas competências de um cargo altera os ciclos já abertos? | Não. O ciclo aberto mantém as competências da sua abertura, e a mudança vale para os ciclos e feedbacks seguintes | O modelo guarda as competências de cada ciclo em `CicloCompetencia`. Mudar o que está sendo avaliado no meio do ciclo invalidaria as respostas já dadas e os indicadores planejados (UC-13) |
| UC03-D02 | Uma competência pode ser excluída? | Não. Ela é desativada (`Competencia.ativa`) e continua nos feedbacks, ciclos e resultados que já a usaram | A competência é citada pelo histórico do colaborador (RF-048) e por registros que não podem ser apagados (RN-003). A exclusão deixaria esses registros sem sentido |
| UC03-D03 | O que pode ser alterado no nome e na descrição de uma competência já usada? | Só correções de redação que não mudam o comportamento esperado. Uma mudança de sentido exige cadastrar uma competência nova e desativar a antiga (UC03-D02) | O modelo não guarda versões do texto: `CicloCompetencia` liga o ciclo à `Competencia`, que tem um só `nome` e uma só `descricao`. Qualquer alteração aparece em todos os ciclos e históricos que usam a competência. Se o sentido mudasse, avaliações antigas pareceriam feitas sobre outro comportamento, e o histórico perderia o valor como critério de decisão (RN-007). A trilha de auditoria guarda o texto anterior (RNF-005) |

## 13. Rastreabilidade

| Tipo | Itens |
|---|---|
| Requisitos funcionais | RF-005 (do diagrama); RF-006, RF-010, RF-048 (relacionados) |
| Requisitos não funcionais | RNF-005, RNF-006, RNF-016, RNF-017 a RNF-023, RNF-026, RNF-027, RNF-030 |
| Regras de negócio | RN-001, RN-003, RN-007, RN-008, RN-014 |
| Entidades do modelo ER | `Competencia`, `CargoCompetencia`, `Cargo`, `CicloCompetencia`, `RegistroAuditoria` |
| Casos de uso relacionados | UC-01 (cargos), UC-04 (competências específicas), UC-05 (perguntas por competência), UC-13 (competências do ciclo) |
| Decisões aplicadas | DS-07 (especificação suplementar) |
| Fontes | [Entrevista 01](../../../elicitacao/entrevistas/Entrevista01_Adriana.md), §5, §9 e §10; [Dicionário de dados](../../../especificacao/Dicionario_de_Dados.md), seção 3.2 |
