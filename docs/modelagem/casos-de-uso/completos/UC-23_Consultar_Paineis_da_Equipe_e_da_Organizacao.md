# UC-23 Consultar painéis da equipe e da organização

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

**Gestor** (painel da equipe) e **RH** (painel da equipe e da organização).

## 4. Interessados e interesses

| Interessado | Interesse |
|---|---|
| **Gestor** | Ver planos, metas e evolução da equipe (RF-044, RF-050) |
| **RH** | Ver a organização, quais feedbacks e planos geraram melhora (RF-045) e problemas recorrentes por cargo (RF-052). A PO quer controle e histórico (E01 §10) |
| **Colaborador** | Que dados individuais não sejam expostos além do permitido (RNF-001) |
| **Organização contratante** | Decisões baseadas em dados agregados, sem punição automática (RN-007) |

## 5. Pré-condições

1. O usuário está autenticado (RF-003) e tem papel de Gestor ou RH.
2. Existem dados de ciclos, metas ou planos no escopo do usuário.

## 6. Garantia de sucesso (pós-condições)

1. O usuário viu só dados do seu escopo: a própria equipe (Gestor) ou a organização (RH) (RNF-001).
2. Dados agregados respeitam o mínimo de 3 respondentes (RN-005).
3. Feedbacks confidenciais não foram revelados fora do permitido (RN-004, RN-006).
4. O acesso a dados individuais ficou na trilha de auditoria (RNF-005).

## 7. Cenário de sucesso principal

1. O usuário abre o painel da equipe ou da organização.
2. O Sistema mostra metas atingidas ou não, planos em andamento e evolução por competência (RF-044, RF-050).
3. O usuário escolhe o período e filtros, como equipe, cargo ou competência.
4. O Sistema atualiza os dados e mostra período e número de respostas (RNF-007).
5. O usuário abre um colaborador ou um plano.
6. O Sistema mostra o detalhe, se o usuário tem permissão (RNF-001).

## 8. Extensões

**2a. O usuário é Gestor.**

1. O Sistema mostra só a equipe do Gestor.
2. O cenário continua no passo 3.

**2b. O RH quer saber o que gerou melhora.**

1. O Sistema lista feedbacks e planos com resultado **melhorou** (RF-045).
2. O cenário continua no passo 5.

**2c. O RH consulta problemas recorrentes por cargo (Could).**

1. O Sistema mostra dados agregados por cargo, sem identificar pessoas (RF-052, RN-005).
2. O cenário continua no passo 3.

**3a. O grupo escolhido tem menos de 3 respondentes.**

1. O Sistema não mostra o resultado e informa o motivo (RN-005).
2. O cenário volta ao passo 3.

**6a. O detalhe é confidencial e o usuário não tem permissão.**

1. O Sistema informa que o item não está disponível (RN-006).
2. O cenário volta ao passo 5.

**\*a. O usuário usa leitor de tela.**

1. O Sistema oferece alternativa em texto para cada gráfico (RNF-020).

## 9. Requisitos especiais

| Requisito | Como se aplica |
|---|---|
| Visibilidade | Gestor só vê a própria equipe, RH vê a organização (RNF-001) |
| Anonimato | Agregados com 3 ou mais respondentes (RN-005) |
| Auditoria | Acesso a dados individuais registrado (RNF-005) |
| Uso dos dados | Painel não gera consequência automática (RN-007, RN-008) |
| Desempenho | Até 3 s nas telas principais (RNF-008) |
| Acessibilidade e responsividade | NBR 17225:2025 e WCAG 2.2 A e AA (RNF-017 a RNF-023), computador e celular (RNF-027) |

## 10. Lista de variações de tecnologia e dados

1. **Escopo:** equipe, organização ou cargo.
2. **Filtros:** período, competência e cargo.

## 11. Frequência de ocorrência

Sob demanda. A PO fala em acompanhar a equipe e controlar o histórico (E01 §10), sem frequência definida.

## 12. Decisões de especificação

| # | Questão | Decisão | Justificativa |
|---|---|---|---|
| UC23-D01 | O Gestor vê gestores de outras equipes? | Não. Só a própria equipe | RNF-001. Decisão do grupo sobre o escopo |
| UC23-D02 | O RH vê feedbacks confidenciais? | Não pelos painéis. A identidade do emissor continua protegida | RN-004 e RN-006 |

## 13. Rastreabilidade

| Tipo | Itens |
|---|---|
| Requisitos funcionais | RF-044, RF-045, RF-050, RF-052; RF-003 |
| Requisitos não funcionais | RNF-001, RNF-005, RNF-007, RNF-008, RNF-017 a RNF-023, RNF-020, RNF-027 |
| Regras de negócio | RN-004, RN-005, RN-006, RN-007, RN-008 |
| Entidades do modelo ER | `ResultadoConsolidado`, `Meta`, `PlanoAcao`, `RegistroAuditoria` |
| Casos de uso relacionados | UC-20, UC-21, UC-22, UC-24 |
| Decisões aplicadas | M-08 |
| Fontes | [Entrevista 01](../../../elicitacao/entrevistas/Entrevista01_Adriana.md), §10 e §15; [Entrevista 02](../../../elicitacao/entrevistas/Entrevista02_Eliene.md), §6; [Processo AS-IS e dores](../../../elicitacao/bpmn/Processo_AS-IS_e_Dores.md) |
