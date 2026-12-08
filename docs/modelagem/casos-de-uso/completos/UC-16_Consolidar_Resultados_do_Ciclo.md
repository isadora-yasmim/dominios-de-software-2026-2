# UC-16 Consolidar resultados do ciclo

**Projeto:** Sistema Web de Feedback e Gestão de Competências
**Formato:** completo (Larman, cap. 6) · **Issue:** #93 · **Versão:** 1.0 · **Data:** 08/12/2026
**Responsável:** Davi Augusto Ferreira de Carvalho
**Prioridade:** Should · **Área:** Ciclo de avaliação formal · [Diagrama](../Diagrama_Casos_de_Uso.md#43-ciclo-de-avaliação-formal) · [Modelo e convenções](../Casos_de_Uso_Completos.md)

---

## 1. Escopo

Sistema Web de Feedback e Gestão de Competências.

## 2. Nível

Subfunção. É incluído pelo UC-15 no encerramento do ciclo (diagrama, seção 5).

## 3. Ator principal

Não tem ator próprio: é executado pelo **Sistema** a pedido do Gestor ou do RH que encerra o ciclo no UC-15.

## 4. Interessados e interesses

| Interessado | Interesse |
|---|---|
| **Gestor e RH** | Ter os resultados prontos ao encerrar o ciclo, sem a semana de trabalho manual de hoje (RF-032; Q02). Ver os critérios e os dados usados em cada valor (RN-008) |
| **Avaliado** | Comparar a sua autoavaliação com a percepção dos demais avaliadores (RF-033; E01 §14). Saber em quantas respostas cada valor se baseia (RNF-007) |
| **Avaliador convidado** | Não ser identificado por exclusão: resultados de fontes confidenciais ou anônimas só aparecem agregados e com o mínimo de respondentes (RN-005) |
| **Diretoria** | Usar só valores agregados (RNF-001) |
| **Organização contratante** | Resultados que apoiam a decisão humana, sem decisão automática sobre o colaborador (RN-008; LGPD, art. 20) |

## 5. Pré-condições

1. O Gestor ou o RH confirmou o encerramento do ciclo no UC-15 (passo 7).
2. O ciclo tem as modalidades, as competências, os indicadores e o mínimo de respondentes definidos no UC-13 (RF-022, RF-023, RN-005).

## 6. Garantia de sucesso (pós-condições)

1. Para cada avaliado, foi guardado um `ResultadoConsolidado` por competência, por indicador e por modalidade, com o valor, o número de respostas e a data do cálculo (RF-032, RNF-007; M-08).
2. Nas modalidades confidenciais e anônimas com menos respondentes que o mínimo, o valor foi agrupado na categoria **agregado** ou omitido, nunca exibido sozinho (RN-005).
3. A comparação entre autoavaliação e avaliação dos demais foi calculada para cada competência (RF-033).
4. Os pesos usados, quando configurados, ficaram registrados junto com o resultado, para exibição dos critérios (RF-010, RN-008).
5. As respostas individuais continuam guardadas e não foram alteradas (RN-003).

## 7. Cenário de sucesso principal

1. O Sistema reúne as respostas enviadas do ciclo, por avaliado e por modalidade, incluindo as ocultadas pelo RH, que entram no cálculo (UC16-D02).
2. O Sistema calcula, para cada avaliado, o valor de cada competência e de cada indicador em cada modalidade, aplicando os pesos configurados no ciclo (RF-010, RF-032).
3. O Sistema conta as respostas de cada valor e, nas modalidades confidenciais e anônimas, compara com o mínimo de respondentes do ciclo (RN-005).
4. O Sistema agrupa na categoria agregado os valores de modalidades abaixo do mínimo (RN-005; UC16-D01).
5. O Sistema compara a autoavaliação com a média dos demais avaliadores em cada competência e marca onde as percepções convergem ou divergem (RF-033).
6. O Sistema guarda os resultados consolidados, com o número de respostas, os pesos usados e a data do cálculo (RNF-007, RN-008; M-08).
7. O Sistema devolve ao UC-15 o resumo da consolidação.

## 8. Extensões

**3a. Mesmo agrupadas, as respostas de uma modalidade não chegam ao mínimo.**

1. O Sistema omite o valor dessa modalidade e registra no resumo que ele não pode ser exibido (RN-005). O cenário continua no passo 5.

**5a. O avaliado não fez a autoavaliação.**

1. O Sistema não calcula a comparação para esse avaliado e registra o motivo no resumo. O cenário continua no passo 6.

**6a. A gravação dos resultados falha.**

1. O Sistema não guarda resultado parcial e informa a falha ao UC-15, que mantém o ciclo aberto (UC-15, extensão 8a).

**\*a. Um indicador do ciclo não recebeu valor observado em nenhum check-in.**

1. O Sistema guarda o indicador sem valor e o informa no resumo, sem tratá-lo como zero (RN-008).

## 9. Requisitos especiais

| Requisito | Como se aplica a este caso de uso |
|---|---|
| Mínimo de respondentes | Padrão de 3, configurável, nunca menor que 3 (RN-005, P-03) |
| Transparência do cálculo | Todo valor mostra período, número de respostas e critérios usados (RNF-007, RN-008) |
| Apoio, não decisão | O resultado não classifica o colaborador nem gera ação automática (RN-008) |
| Confidencialidade | O cálculo usa o conteúdo das respostas sem consultar o vínculo confidencial (ADR-10) |
| Desempenho | A consolidação do cenário de 500 colaboradores não atrasa as telas principais (RNF-008, RNF-009, DS-01) |

## 10. Lista de variações de tecnologia e dados

1. Tipos de resposta: **escala ordinal**, **valor numérico** e **atingido/não atingido** entram no cálculo; **texto livre** não entra no valor e é apresentado ao avaliado conforme o modo de identificação (RF-009; UC16-D03).
2. Indicadores com **valor esperado** e **valor observado** registrado nos check-ins (RF-023; UC-18).

## 11. Frequência de ocorrência

Uma vez por ciclo formal, no encerramento (UC-15).

## 12. Decisões de especificação

| # | Questão | Decisão | Justificativa |
|---|---|---|---|
| UC16-D01 | Para onde vão os valores abaixo do mínimo de respondentes? | Para a categoria `AGREGADO`, que junta as modalidades confidenciais e anônimas do avaliado; se nem assim chegar ao mínimo, o valor é omitido | RN-005 manda agrupar ou omitir; o modelo ER já prevê a modalidade `AGREGADO` em `ResultadoConsolidado` |
| UC16-D02 | Uma resposta ocultada pelo RH entra na consolidação? | Sim. A ocultação retira a resposta da visão do avaliado, não do cálculo | O RF-035 fala em ocultar "do avaliado" sem apagar (RN-003). Retirar do cálculo mudaria o resultado por decisão de uma pessoa sem critério registrado. Como a consolidação acontece antes da moderação (UC-15), a ocultação não exige recalcular |
| UC16-D03 | Respostas em texto livre entram no valor consolidado? | Não. Elas são apresentadas ao avaliado em lista, sem autor nas modalidades confidenciais e anônimas, e só se a modalidade atingir o mínimo de respondentes | Texto não tem valor numérico; o mínimo de RN-005 também protege o autor do texto |

## 13. Rastreabilidade

| Tipo | Itens |
|---|---|
| Requisitos funcionais | RF-010, RF-032, RF-033 (do diagrama); RF-009, RF-023, RF-035 (relacionados) |
| Requisitos não funcionais | RNF-001, RNF-007, RNF-008, RNF-009 |
| Regras de negócio | RN-003, RN-005, RN-008 |
| Entidades do modelo ER | `CicloAvaliacao`, `ModalidadeCiclo`, `RespostaAvaliacao`, `ItemResposta`, `Indicador`, `MedicaoIndicador`, `ResultadoConsolidado` |
| Casos de uso relacionados | UC-15 (inclui este caso), UC-14 (respostas), UC-17 (moderação depois da consolidação), UC-18 (valores observados), UC-22 (consulta dos resultados) |
| Modelos da arquitetura | DPN-02, DCdu-04; ADR-10 (item 7: a API do avaliado devolve só `ResultadoConsolidado`) |
| Decisões aplicadas | P-03 (lista geral); DS-01 (especificação suplementar); M-08 (modelo ER) |
| Fontes | [Entrevista 01](../../../elicitacao/entrevistas/Entrevista01_Adriana.md), §14 e §37; [Questionário 02](../../../elicitacao/questionarios/Questionario02_Vaneide.md) |

