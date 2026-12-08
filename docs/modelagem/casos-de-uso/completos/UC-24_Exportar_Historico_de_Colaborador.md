# UC-24 Exportar histórico de colaborador

**Projeto:** Sistema Web de Feedback e Gestão de Competências · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Formato:** completo (Larman, cap. 6) · **Issue:** #94 · **Versão:** 1.0 · **Data:** 08/12/2026
**Responsável:** Ana Luísa Pereira dos Santos · **Revisora:** Verônica Ribeiro Oliveira Palmeira
**Prioridade:** Should · **Área:** Painéis e histórico · [Diagrama](../Diagrama_Casos_de_Uso.md#45-histórico-e-análise) · [Modelo e convenções](../Casos_de_Uso_Completos.md)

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

**RH**, que exporta o relatório de histórico de um colaborador (RF-051).

## 4. Interessados e interesses

| Interessado | Interesse |
|---|---|
| **RH** | Ter o histórico organizado para decisões como promoção (E01 §10) |
| **Colaborador** | Que o relatório só seja gerado por quem tem permissão e fique registrado (RNF-005) |
| **Organização contratante** | Resguardo jurídico (E01 §32) e uso dos dados só para a finalidade prevista (RN-013, RN-015) |

## 5. Pré-condições

1. O RH está autenticado (RF-003).
2. O colaborador tem histórico registrado.

## 6. Garantia de sucesso (pós-condições)

1. O relatório foi gerado com os dados que o RH pode ver (RNF-001).
2. A exportação ficou na trilha de auditoria com ação `EXPORTACAO` (RNF-005).
3. Identidade de emissor confidencial não aparece (RN-004).

## 7. Cenário de sucesso principal

1. O RH escolhe um colaborador e pede a exportação do histórico.
2. O Sistema pede o período e o conteúdo do relatório (RF-051).
3. O RH informa o período.
4. O Sistema mostra um resumo do que será exportado e avisa que a exportação será registrada.
5. O RH confirma.
6. O Sistema gera o relatório em ordem cronológica (RF-048) e registra a exportação na trilha de auditoria (RNF-005).
7. O Sistema entrega o relatório ao RH.

## 8. Extensões

**3a. O período não tem dados.**

1. O Sistema informa e sugere outro período.
2. O cenário volta ao passo 3.

**5a. O RH desiste.**

1. O Sistema não gera o relatório e não registra exportação.

**6a. O Sistema não consegue gerar o relatório.**

1. O Sistema informa o erro e não registra exportação concluída.
2. O cenário volta ao passo 5.

**6b. O histórico inclui feedback confidencial.**

1. O Sistema inclui o conteúdo sem a identidade do emissor (RN-004, RN-006).
2. O cenário continua no passo 7.

## 9. Requisitos especiais

| Requisito | Como se aplica |
|---|---|
| Visibilidade | Só o RH exporta (RNF-001) |
| Auditoria | Toda exportação registra quem, quando e de quem (RNF-005) |
| Finalidade | Dados só para desenvolvimento e gestão de pessoas (RN-013, RN-015) |
| Retenção | Só o que está dentro dos 5 anos de retenção (RN-011) |
| Desempenho | Até 3 s para iniciar a geração (RNF-008) |
| Acessibilidade | NBR 17225:2025 e WCAG 2.2 A e AA (RNF-017 a RNF-023) |

## 10. Lista de variações de tecnologia e dados

1. **Formato do relatório:** PDF ou planilha (UC24-D01).
2. **Conteúdo:** feedbacks, metas, planos e resultados do período.

## 11. Frequência de ocorrência

Eventual. A PO cita o histórico para promoção (E01 §10), sem frequência definida.

## 12. Decisões de especificação

| # | Questão | Decisão | Justificativa |
|---|---|---|---|
| UC24-D01 | Qual o formato do relatório? | PDF e planilha | RF-051 fala em relatório, sem formato. Decisão do grupo |
| UC24-D02 | O colaborador é avisado da exportação? | Não é avisado, mas pode ver o registro quando exercer seus direitos de titular (DPN-04) | RNF-005 pede trilha. Sem fonte sobre aviso. Decisão do grupo |

## 13. Rastreabilidade

| Tipo | Itens |
|---|---|
| Requisitos funcionais | RF-051; RF-003, RF-048 |
| Requisitos não funcionais | RNF-001, RNF-005, RNF-008, RNF-017 a RNF-023 |
| Regras de negócio | RN-004, RN-006, RN-011, RN-013, RN-015 |
| Entidades do modelo ER | `RegistroAuditoria`, `Feedback`, `Meta`, `PlanoAcao` |
| Casos de uso relacionados | UC-22, UC-23 |
| Decisões aplicadas | DPN-04 |
| Fontes | [Entrevista 01](../../../elicitacao/entrevistas/Entrevista01_Adriana.md), §10 e §32; [Processo AS-IS e dores](../../../elicitacao/bpmn/Processo_AS-IS_e_Dores.md) |
