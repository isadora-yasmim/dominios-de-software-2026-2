# UC-21 Definir metas de desenvolvimento

**Projeto:** Sistema Web de Feedback e Gestão de Competências · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Formato:** completo (Larman, cap. 6) · **Issue:** #94 · **Versão:** 1.0 · **Data:** 08/12/2026
**Responsável:** Ana Luísa Pereira dos Santos · **Revisora:** Verônica Ribeiro Oliveira Palmeira
**Prioridade:** Must · **Área:** Plano de ação e metas · [Diagrama](../Diagrama_Casos_de_Uso.md#44-plano-de-ação-e-metas) · [Modelo e convenções](../Casos_de_Uso_Completos.md)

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

**Gestor**, que define a meta com o colaborador (RN-006). O **Colaborador** é ator de apoio: confirma a meta individual. Metas de equipe são definidas só pelo Gestor.

## 4. Interessados e interesses

| Interessado | Interesse |
|---|---|
| **Gestor** | Ter metas claras e mensuráveis para acompanhar a evolução de cada pessoa e da equipe. Na secretaria as metas são bimestrais e hoje não há registro (E02 §7) |
| **Colaborador** | Saber o que se espera dele e poder concordar com a meta, já que ela é definida em conjunto (RN-006) |
| **RH** | Ver metas e resultados por pessoa e por equipe (RF-044, RF-050) |
| **Organização contratante** | Evolução medida por indicadores, não só por percepção (E01 §15) |

## 5. Pré-condições

1. O Gestor está autenticado (RF-003).
2. O colaborador (ou a equipe) pertence ao Gestor.
3. Existe pelo menos uma competência cadastrada para ligar à meta.

## 6. Garantia de sucesso (pós-condições)

1. A meta ficou registrada com descrição, competência, indicador, valor esperado e prazo (RF-046).
2. Metas individuais só valem depois da confirmação do colaborador (RN-006; UC21-D01).
3. Metas de equipe ficaram registradas por período (RF-047).
4. A criação ficou na trilha de auditoria (RNF-005).
5. O colaborador foi avisado da nova meta (RF-040, DS-10).

## 7. Cenário de sucesso principal

1. O Gestor escolhe definir uma meta para um colaborador.
2. O Sistema pede descrição, competência, indicador, valor esperado e prazo (RF-046).
3. O Gestor informa os dados.
4. O Sistema valida os dados e mostra um resumo da meta.
5. O Gestor confirma o registro.
6. O Sistema grava a meta como **aguardando confirmação** e avisa o colaborador.
7. O Colaborador confirma a meta.
8. O Sistema passa a meta para **em andamento** e a inclui no painel do colaborador (UC-22) e na equipe (UC-23).

## 8. Extensões

**\*a. A qualquer momento, o Gestor interrompe o registro.**

1. O Sistema guarda o que foi preenchido como rascunho (RNF-012).
2. O cenário continua no passo em que parou quando o Gestor voltar.

**1a. O Gestor define uma meta de equipe.**

1. O Sistema pede descrição, indicador, valor esperado e o período (RF-047).
2. O cenário continua no passo 4. Metas de equipe não exigem confirmação individual (UC21-D02).

**3a. Dados obrigatórios ausentes ou prazo no passado.**

1. O Sistema indica o campo e como corrigir (RNF-021).
2. O cenário volta ao passo 3.

**7a. O Colaborador não concorda com a meta.**

1. O Colaborador recusa e escreve o motivo.
2. O Sistema avisa o Gestor, e os dois ajustam a meta. O cenário volta ao passo 3 (RN-006).

**7b. O Colaborador não responde no prazo.**

1. O Sistema lembra o Colaborador e o Gestor (RF-040, UC-31). A meta continua aguardando confirmação.

**8a. Chega o prazo da meta.**

1. O Gestor registra se a meta foi **atingida** ou **não atingida** (RF-046, RF-047).
2. O Sistema grava o resultado e o inclui no histórico (RF-048).

**8c. O progresso da meta muda durante o período.**

1. O Gestor ou o Colaborador registra o progresso em relação ao valor esperado (RF-046).
2. O Sistema grava a medição do indicador com a data e atualiza o painel (UC-22, UC-23).

**8b. O Gestor cancela a meta antes do prazo.**

1. O Sistema pede o motivo e a confirmação do Gestor (RNF-015).
2. O Sistema marca a meta como **cancelada** e registra na trilha de auditoria (RNF-005).

## 9. Requisitos especiais

| Requisito | Como se aplica |
|---|---|
| Definição conjunta | Metas individuais dependem da confirmação do colaborador (RN-006) |
| Desenvolvimento, não punição | Meta não atingida não gera consequência automática (RN-007) |
| Trilha de auditoria | Criação, alteração e cancelamento ficam registrados (RNF-005) |
| Nada se perde | Rascunho preservado (RNF-012) |
| Proteção contra erro | Confirmação antes de cancelar e mensagens com sugestão de correção (RNF-015, RNF-021) |
| Acessibilidade e responsividade | NBR 17225:2025 e WCAG 2.2 A e AA (RNF-017 a RNF-023), computador e celular (RNF-027) |

## 10. Lista de variações de tecnologia e dados

1. **Tipo de meta:** individual (RF-046) ou de equipe (RF-047).
2. **Indicador:** definido por meta, com valor esperado e medições ao longo do tempo (E01 §15).
3. **Avisos:** dentro do sistema e por e-mail (DS-10).

## 11. Frequência de ocorrência

Por colaborador, a cada novo ciclo de metas. Na secretaria as metas são bimestrais (E02 §7). As fontes não dizem a frequência na empresa da PO.

## 12. Decisões de especificação

| # | Questão | Decisão | Justificativa |
|---|---|---|---|
| UC21-D01 | A meta individual precisa de confirmação do colaborador? | Sim. Fica aguardando confirmação até o colaborador aceitar | RN-006 diz que plano e metas são definidos em conjunto. Decisão do grupo, sem fonte direta sobre o fluxo. Pode exigir novo status no modelo ER |
| UC21-D02 | Meta de equipe precisa de confirmação? | Não. É registrada pelo Gestor e fica visível para a equipe | RF-047 fala de metas da equipe por período, sem confirmação. Decisão do grupo |
| UC21-D03 | Quem define o resultado da meta? | O Gestor, no prazo, como atingida ou não atingida | Valores de `StatusMeta` no modelo ER |

## 13. Rastreabilidade

| Tipo | Itens |
|---|---|
| Requisitos funcionais | RF-046 e RF-047 (do diagrama); RF-003, RF-040, RF-044, RF-048, RF-050 |
| Requisitos não funcionais | RNF-005, RNF-012, RNF-015, RNF-017 a RNF-023, RNF-021, RNF-027 |
| Regras de negócio | RN-006, RN-007 |
| Entidades do modelo ER | `Meta`, `Indicador`, `MedicaoIndicador`, `Notificacao`, `RegistroAuditoria` |
| Casos de uso relacionados | UC-22, UC-23 (painéis), UC-31 (lembretes), UC-20 (plano) |
| Decisões aplicadas | DS-10 |
| Fontes | [Entrevista 01](../../../elicitacao/entrevistas/Entrevista01_Adriana.md), §15; [Entrevista 02](../../../elicitacao/entrevistas/Entrevista02_Eliene.md), §7; [Processo AS-IS e dores](../../../elicitacao/bpmn/Processo_AS-IS_e_Dores.md) |
