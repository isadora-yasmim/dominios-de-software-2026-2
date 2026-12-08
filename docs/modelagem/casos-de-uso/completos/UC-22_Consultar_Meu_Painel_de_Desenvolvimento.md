# UC-22 Consultar meu painel de desenvolvimento

**Projeto:** Sistema Web de Feedback e Gestão de Competências · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Formato:** completo (Larman, cap. 6) · **Issue:** #94 · **Versão:** 1.0 · **Data:** 08/12/2026
**Responsável:** Ana Luísa Pereira dos Santos · **Revisora:** Verônica Ribeiro Oliveira Palmeira
**Prioridade:** Must · **Área:** Painéis e histórico · [Diagrama](../Diagrama_Casos_de_Uso.md#45-histórico-e-análise) · [Modelo e convenções](../Casos_de_Uso_Completos.md)

## Histórico de revisões

| Versão | Data | Descrição | Autor |
|---|---|---|---|
| 1.0 | 08/12/2026 | Versão inicial (issue #94) | Ana Luísa Pereira dos Santos |

---

## 1. Escopo

Sistema Web de Feedback e Gestão de Competências.

## 2. Nível

Objetivo do usuário.

## 3. Ator principal

**Colaborador**, que consulta a própria evolução.

## 4. Interessados e interesses

| Interessado | Interesse |
|---|---|
| **Colaborador** | Ver a própria evolução, pontos fortes e a melhorar, metas, planos e comentários (RF-049) |
| **Gestor direto** | Que o colaborador acompanhe a própria evolução |
| **Organização contratante** | Dados mostrados só a quem pode vê-los (RNF-001) |

## 5. Pré-condições

1. O Colaborador está autenticado (RF-003).
2. Existe pelo menos um ciclo com resultados liberados ou algum feedback recebido.

## 6. Garantia de sucesso (pós-condições)

1. O Colaborador viu só os próprios dados (RNF-001).
2. Gráficos mostram período e número de respostas (RNF-007).
3. Resultados de avaliação com menos de 3 respondentes não foram mostrados (RN-005).
4. Identidade de emissor confidencial não foi revelada (RN-004).

## 7. Cenário de sucesso principal

1. O Colaborador abre o painel de desenvolvimento.
2. O Sistema mostra gráficos de evolução por competência, pontos fortes e a melhorar, metas e planos, e comentários (RF-049).
3. O Colaborador escolhe um período.
4. O Sistema atualiza os gráficos e mostra o período e o número de respostas (RNF-007).
5. O Colaborador abre um item, como uma meta, um plano ou um feedback.
6. O Sistema mostra o detalhe e o histórico do item (RF-048).

## 8. Extensões

**2a. O Colaborador ainda não tem dados.**

1. O Sistema explica o que aparece no painel e como os dados chegam (RNF-021).
2. O caso de uso termina.

**2b. Há menos de 3 respondentes em uma avaliação.**

1. O Sistema não mostra o resultado e informa o motivo (RN-005).
2. O cenário continua no passo 2.

**2c. O ciclo ainda não teve os resultados liberados.**

1. O Sistema não mostra os resultados desse ciclo (StatusCiclo `RESULTADOS_LIBERADOS`).
2. O cenário continua no passo 2.

**2d. Há feedback de equipe recebido.**

1. O Sistema mostra o item como **feedback em grupo** no histórico (M-09).
2. O cenário continua no passo 2.

**2e. O Colaborador usa leitor de tela.**

1. O Sistema oferece alternativa em texto para cada gráfico (RNF-020).
2. O cenário continua no passo 2.

**4a. O período escolhido não tem dados.**

1. O Sistema informa que não há dados e sugere outro período.
2. O cenário volta ao passo 3.

## 9. Requisitos especiais

| Requisito | Como se aplica |
|---|---|
| Visibilidade | Cada colaborador vê só o próprio painel (RNF-001) |
| Anonimato | Resultados de avaliação só com 3 ou mais respondentes (RN-005) |
| Gráficos | Período e número de respostas visíveis (RNF-007); alternativa em texto (RNF-020) |
| Desempenho | Tela principal em até 3 s (RNF-008) |
| Retenção | Histórico guardado por 5 anos (RN-011) |
| Acessibilidade e responsividade | NBR 17225:2025 e WCAG 2.2 A e AA (RNF-017 a RNF-023), computador e celular (RNF-027) |

## 10. Lista de variações de tecnologia e dados

1. **Período:** mês, bimestre, ciclo ou intervalo livre (UC22-D01).
2. **Gráficos:** com alternativa em texto ou tabela.

## 11. Frequência de ocorrência

Sob demanda do colaborador. As fontes não dizem a frequência esperada.

## 12. Decisões de especificação

| # | Questão | Decisão | Justificativa |
|---|---|---|---|
| UC22-D01 | Quais períodos o painel oferece? | Mês, bimestre, ciclo e intervalo livre | Metas bimestrais na secretaria (E02 §7) e ciclos no modelo ER. Decisão do grupo |
| UC22-D02 | O colaborador vê notas de outros? | Não. Só os próprios dados e médias agregadas | RNF-001 e RN-005 |

## 13. Rastreabilidade

| Tipo | Itens |
|---|---|
| Requisitos funcionais | RF-049; RF-003, RF-048 |
| Requisitos não funcionais | RNF-001, RNF-007, RNF-008, RNF-017 a RNF-023, RNF-020, RNF-027 |
| Regras de negócio | RN-004, RN-005, RN-011 |
| Entidades do modelo ER | `ResultadoConsolidado`, `Meta`, `PlanoAcao`, `Feedback` |
| Casos de uso relacionados | UC-21, UC-20, UC-23, UC-24 |
| Decisões aplicadas | M-08, M-09 |
| Fontes | [Entrevista 01](../../../elicitacao/entrevistas/Entrevista01_Adriana.md), §15; [Entrevista 02](../../../elicitacao/entrevistas/Entrevista02_Eliene.md), §7; [Processo AS-IS e dores](../../../elicitacao/bpmn/Processo_AS-IS_e_Dores.md) |
