# UC-18 Registrar check-in

**Projeto:** Sistema Web de Feedback e Gestão de Competências
**Formato:** completo (Larman, cap. 6) · **Issue:** #93 · **Versão:** 1.0 · **Data:** 08/12/2026
**Responsável:** Davi Augusto Ferreira de Carvalho
**Prioridade:** Must · **Área:** Ciclo de avaliação formal · [Diagrama](../Diagrama_Casos_de_Uso.md#43-ciclo-de-avaliação-formal) · [Modelo e convenções](../Casos_de_Uso_Completos.md)

---

## 1. Escopo

Sistema Web de Feedback e Gestão de Competências.

## 2. Nível

Objetivo do usuário.

## 3. Ator principal

**Gestor** (diagrama, seção 4.3).

## 4. Interessados e interesses

| Interessado | Interesse |
|---|---|
| **Gestor** | Registrar o andamento dos objetivos com indicadores, para reduzir a subjetividade da avaliação (RF-023; E01 §5, §29). Escolher para quem os check-ins periódicos valem (RF-041, P-09) |
| **Colaborador** | Ter o acompanhamento ligado às suas metas e planos, com valores que ele também pode ver (RF-041, RF-048) |
| **RH** | Ter dados objetivos no fim do ciclo, que entram na consolidação (UC-16) |
| **Organização contratante** | Avaliação por critérios objetivos (dor D6 do AS-IS 2) |

## 5. Pré-condições

1. O Gestor está autenticado (RF-003).
2. Há um check-in previsto: de um ciclo formal aberto, com datas definidas no UC-13 (RF-022), ou periódico, configurado pelo Gestor para um colaborador da sua equipe (RF-041).

## 6. Garantia de sucesso (pós-condições)

1. O check-in foi gravado com a data em que aconteceu, o colaborador e as respostas às perguntas (RF-041).
2. Cada indicador avaliado recebeu um valor observado, com data e autor (`MedicaoIndicador`; RF-023).
3. O check-in ficou ligado às metas e aos planos de ação em andamento do colaborador (RF-041).
4. O colaborador foi avisado de que o check-in foi registrado (UC-31).

## 7. Cenário de sucesso principal

1. O Gestor pede para ver os check-ins previstos.
2. O Sistema lista os check-ins previstos da sua equipe, de ciclos formais e periódicos, com a data prevista e o colaborador.
3. O Gestor escolhe um check-in.
4. O Sistema mostra os objetivos e indicadores do ciclo, com o valor esperado, a fonte de evidência e os valores já observados, as metas e os planos de ação em andamento do colaborador e as perguntas do check-in (RF-023, RF-041, RF-036).
5. O Gestor registra o valor observado de cada indicador e responde às perguntas, com base no que conversou com o colaborador (RN-001).
6. O Sistema salva o preenchimento como rascunho enquanto o Gestor registra (RNF-012).
7. O Gestor pede para concluir o check-in.
8. O Sistema confere os campos e pede a confirmação (RNF-015).
9. O Gestor confirma.
10. O Sistema grava o check-in com a data em que foi realizado, grava os valores observados e avisa o colaborador (RF-023, RF-041; UC-31).

## 8. Extensões

**2a. O Gestor quer configurar check-ins periódicos para um colaborador.**

1. O Gestor escolhe o colaborador da sua equipe, a frequência (semanal, quinzenal ou mensal) e o questionário.
2. O Sistema grava a configuração e passa a prever os check-ins desse colaborador (RF-041, P-09). O cenário continua no passo 2.

**2b. O Gestor quer desativar os check-ins periódicos de um colaborador.**

1. O Sistema desativa a configuração, sem apagar os check-ins já registrados (RN-003). O cenário continua no passo 2.

**4a. A organização usa perguntas alternadas.**

1. O Sistema apresenta as perguntas do período, diferentes das do check-in anterior (RF-036).

**5a. Um indicador não tem valor observado neste check-in.**

1. O Gestor deixa o indicador sem valor. O Sistema registra a ausência, sem tratá-la como zero (RN-008).

**5b. O check-in aconteceu em outra data.**

1. O Gestor informa a data em que o check-in aconteceu, dentro do período do ciclo ou da configuração. O cenário continua no passo 5.

**\*a. O ciclo formal do check-in foi encerrado.**

1. O Sistema não aceita mais valores para os indicadores desse ciclo, porque a consolidação já foi feita (UC-16; UC18-D02). O caso de uso termina.

## 9. Requisitos especiais

| Requisito | Como se aplica a este caso de uso |
|---|---|
| Visibilidade | O check-in é identificado: o colaborador e o gestor veem os valores registrados; outros perfis seguem RNF-001 |
| Rascunho automático | Nada se perde com queda de conexão ou sessão expirada (RNF-012) |
| Proteção contra erro | Confirmação antes de concluir e mensagens claras de erro (RNF-015, RNF-021) |
| Acessibilidade e responsividade | ABNT NBR 17225:2025 e WCAG 2.2 A e AA (RNF-017 a RNF-023). Uso em computador e celular (RNF-027) |

## 10. Lista de variações de tecnologia e dados

1. Tipos de valor observado: **escala ordinal**, **valor numérico**, **atingido/não atingido** ou **texto livre**, conforme o tipo do indicador (RF-009, RF-023).
2. Check-ins **de ciclo formal** (datas do UC-13) e **periódicos** (frequência do RF-041).
3. Lembretes de check-in previsto chegam **dentro do sistema e por e-mail** (RF-040, DS-10; UC-31).

## 11. Frequência de ocorrência

Por colaborador, na frequência configurada (semanal, quinzenal ou mensal) e nas datas de check-in de cada ciclo formal.

## 12. Decisões de especificação

| # | Questão | Decisão | Justificativa |
|---|---|---|---|
| UC18-D01 | Quem registra o check-in? | O Gestor. O colaborador participa da conversa e vê o registro, mas não registra os valores | O diagrama liga o UC-18 só ao Gestor; o RF-041 descreve check-ins "entre gestor e colaborador" |
| UC18-D02 | Pode haver check-in de ciclo depois do encerramento? | Não para os indicadores do ciclo. Check-ins periódicos continuam valendo | Os valores entram na consolidação feita no encerramento (UC-16, M-08) |

## 13. Rastreabilidade

| Tipo | Itens |
|---|---|
| Requisitos funcionais | RF-023, RF-036, RF-041 (do diagrama); RF-009, RF-022, RF-040, RF-048 (relacionados) |
| Requisitos não funcionais | RNF-001, RNF-012, RNF-015, RNF-017 a RNF-023, RNF-027 |
| Regras de negócio | RN-001, RN-003, RN-008 |
| Entidades do modelo ER | `CheckIn`, `ConfiguracaoCheckIn`, `Indicador`, `MedicaoIndicador`, `Meta`, `PlanoAcao`, `CicloAvaliacao` |
| Casos de uso relacionados | UC-13 (datas dos check-ins do ciclo), UC-16 (valores na consolidação), UC-20 e UC-21 (planos e metas ligados), UC-31 (lembretes) |
| Modelos da arquitetura | DPN-02, DCdu-04 |
| Decisões aplicadas | P-09 (lista geral); DS-10 (especificação suplementar) |
| Fontes | [Entrevista 01](../../../elicitacao/entrevistas/Entrevista01_Adriana.md), §5, §21 e §29; [Síntese do sistema análogo](../../../elicitacao/sistema-analogo/Sintese_Requisitos_Sistema_Analogo.md) (RA-01) |

