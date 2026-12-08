# UC-15 Acompanhar e encerrar ciclo

**Projeto:** Sistema Web de Feedback e Gestão de Competências
**Formato:** completo (Larman, cap. 6) · **Issue:** #93 · **Versão:** 1.0 · **Data:** 08/12/2026
**Responsável:** Davi Augusto Ferreira de Carvalho
**Prioridade:** Should · **Área:** Ciclo de avaliação formal · [Diagrama](../Diagrama_Casos_de_Uso.md#43-ciclo-de-avaliação-formal) · [Modelo e convenções](../Casos_de_Uso_Completos.md)

---

## 1. Escopo

Sistema Web de Feedback e Gestão de Competências.

## 2. Nível

Objetivo do usuário.

## 3. Ator principal

**Gestor** que abriu o ciclo ou **RH** (diagrama, seção 4.3). O RH acompanha qualquer ciclo da organização; o Gestor, os ciclos da sua equipe (ADR-09).

## 4. Interessados e interesses

| Interessado | Interesse |
|---|---|
| **Gestor** | Saber quem já respondeu e quem não respondeu, porque hoje a participação no 360° não é garantida (RF-029; E01 §21; dor D6 do AS-IS 1). Encerrar o ciclo sem consolidar à mão, que hoje leva cerca de uma semana (RF-032; Q02) |
| **RH** | Acompanhar a participação de toda a organização e poder moderar uma resposta inadequada antes de liberar os resultados (RF-035) |
| **Avaliado** | Receber os resultados só depois de consolidados e, se houver, moderados; nunca ver respostas individuais de modalidades confidenciais ou anônimas (RN-005) |
| **Avaliador convidado** | Não ter sua identidade revelada pelo acompanhamento: quem não respondeu é visível, o conteúdo de quem respondeu não (DS-12) |
| **Organização contratante** | Nenhuma consequência automática para quem não respondeu, e decisão humana sobre o encerramento (RF-029, RN-008) |

## 5. Pré-condições

1. O Gestor ou o RH está autenticado (RF-003).
2. Há um ciclo **aberto**, planejado e aberto no UC-13.

## 6. Garantia de sucesso (pós-condições)

1. O ciclo está com situação **resultados liberados** e com a data e a hora da liberação (`resultados_liberados_em`).
2. Os resultados de cada avaliado foram consolidados pelo UC-16 e guardados, com o número de respostas de cada valor (RF-032, RNF-007; M-08).
3. Os convites ainda pendentes no encerramento ficaram como **expirados**, e quem não respondeu continua visível ao Gestor e ao RH, sem consequência automática (RF-029).
4. O encerramento e a liberação foram registrados na trilha de auditoria (RNF-005).
5. Cada avaliado foi notificado de que seus resultados estão disponíveis (UC-31; DS-10).

## 7. Cenário de sucesso principal

1. O Gestor pede para ver os ciclos em andamento.
2. O Sistema lista os ciclos abertos que o Gestor pode acompanhar, com o prazo de resposta e o percentual de convites respondidos de cada um.
3. O Gestor escolhe um ciclo.
4. O Sistema mostra, por avaliado e por modalidade, quantos convites foram respondidos e quem ainda não respondeu (RF-029). Não mostra quem respondeu nas modalidades confidenciais e anônimas, só a contagem (DS-12; UC15-D03).
5. O Gestor pede para encerrar o ciclo.
6. O Sistema informa quantos convites ainda estão pendentes, que eles ficarão como expirados e que as respostas não poderão mais ser enviadas ou alteradas, e pede a confirmação (RNF-015).
7. O Gestor confirma o encerramento.
8. O Sistema marca o ciclo como **encerrado**, marca os convites pendentes como expirados e consolida os resultados (inclui UC-16).
9. O Sistema mostra ao Gestor o resumo da consolidação: avaliados, modalidades e os valores agrupados por falta do mínimo de respondentes (RN-005, RNF-007).
10. O Gestor pede para liberar os resultados aos avaliados.
11. O Sistema pede a confirmação, informando que, depois da liberação, nenhuma resposta poderá mais ser ocultada (RF-035; UC15-D01).
12. O Gestor confirma.
13. O Sistema marca o ciclo como **resultados liberados**, registra a data e a hora, grava o encerramento e a liberação na trilha de auditoria e notifica cada avaliado (RNF-005; UC-31).

## 8. Extensões

**2a. Não há ciclo aberto que o Gestor possa acompanhar.**

1. O Sistema informa que não há ciclos em andamento. O caso de uso termina.

**4a. O prazo de resposta venceu e há convites pendentes.**

1. O Sistema destaca o ciclo como vencido e mostra os pendentes ao Gestor e ao RH (RF-029). Não encerra o ciclo sozinho (UC15-D02).
2. O Gestor pode prorrogar o prazo pelo UC-13 (extensão 16a) ou seguir para o passo 5.

**4b. O Gestor quer lembrar os pendentes.**

1. O Gestor pede um lembrete aos avaliadores que não responderam.
2. O Sistema envia o lembrete só a quem tem convite pendente e não desativou lembretes (RF-040; UC-31). O cenário continua no passo 4.

**5a. O prazo de resposta ainda não venceu.**

1. O Sistema avisa que o ciclo será encerrado antes do prazo e quantos convites ainda podem ser respondidos.
2. O Gestor confirma ou desiste. Se desistir, o cenário continua no passo 4.

**7a. O Gestor não confirma o encerramento.**

1. O ciclo continua aberto. O caso de uso termina.

**8a. A consolidação não pode ser concluída.**

1. O Sistema desfaz o encerramento, mantém o ciclo aberto, informa o problema e não notifica ninguém (RNF-012). O caso de uso termina.

**10a. Há resposta inadequada a moderar.**

1. Se o ator é o RH (extensão \*a ou 10b), ele modera a resposta (estende UC-17). O cenário continua no passo 10.
2. Se o ator é o Gestor, ele não modera, porque a moderação é do RH (RF-035). O cenário segue a extensão 10b.

**10b. Quem encerrou o ciclo foi o Gestor e o RH quer revisar as respostas antes da liberação.**

1. O Gestor deixa o ciclo encerrado, sem liberar. O ciclo aparece ao RH como **encerrado, aguardando liberação**.
2. O RH revisa e, quando quiser, libera os resultados, a partir do passo 10.

**12a. O Gestor não confirma a liberação.**

1. O ciclo fica encerrado, sem liberação, e pode ser liberado depois. O caso de uso termina.

**\*a. O RH acompanha o ciclo no lugar do Gestor.**

1. O RH faz os mesmos passos, para qualquer ciclo da organização (ADR-09).

## 9. Requisitos especiais

| Requisito | Como se aplica a este caso de uso |
|---|---|
| Separação entre participação e conteúdo | O acompanhamento mostra quem não respondeu, mas nas modalidades confidenciais e anônimas não mostra quem respondeu cada resposta, nem horário ou outro dado que ligue convite e resposta (DS-12) |
| Sem consequência automática | Quem não respondeu é só informado ao Gestor e ao RH (RF-029, RN-008) |
| Proteção contra erro | Confirmação antes do encerramento e da liberação, que não podem ser desfeitos pelo usuário (RNF-015) |
| Trilha de auditoria | Encerramento, expiração dos convites e liberação ficam registrados (RNF-005) |
| Desempenho | A consolidação no fim do ciclo atende ao cenário de 500 colaboradores sem atrasar as telas principais (RNF-008, RNF-009, DS-01) |
| Acessibilidade e responsividade | ABNT NBR 17225:2025 e WCAG 2.2 A e AA (RNF-017 a RNF-023). Uso em computador e celular (RNF-027) |

## 10. Lista de variações de tecnologia e dados

1. A notificação de resultados disponíveis e os lembretes aos pendentes saem **dentro do sistema e por e-mail** (DS-10).
2. Uso por **navegador** em computador ou celular (RNF-030, DS-07).

## 11. Frequência de ocorrência

Uma vez por ciclo formal para o encerramento e a liberação; o acompanhamento, várias vezes durante o prazo de resposta. A PO citou ciclos de 3 ou 4 meses (E01 §5).

## 12. Decisões de especificação

| # | Questão | Decisão | Justificativa |
|---|---|---|---|
| UC15-D01 | Onde fica a liberação dos resultados ao avaliado? | Neste caso de uso, depois do encerramento e da consolidação (UC-16) e, se houver, da moderação (UC-17). A liberação é um passo explícito, que muda a situação para `RESULTADOS_LIBERADOS` | Nenhum caso de uso descrevia a liberação, embora o RF-035 e o UC-17 falem em "antes da liberação" e o modelo ER já tenha a situação e a data (`resultados_liberados_em`). O DPN-02 (#88) tratava a liberação como passo do sistema à espera deste detalhamento |
| UC15-D02 | O sistema encerra o ciclo sozinho quando o prazo vence? | Não. O Sistema avisa e destaca o ciclo vencido, mas quem encerra é o Gestor ou o RH | Segue o diagrama de casos de uso (o Relógio do sistema só dispara UC-30 e UC-31), o DPN-02 e a RN-008. O texto do ADR-06, que fala em rotinas que "encerram ciclos", deve ser ajustado (DCdu, seção 5) |
| UC15-D03 | O acompanhamento mostra quem respondeu? | Mostra quem **não** respondeu (RF-029). Nas modalidades confidenciais e anônimas, quem respondeu aparece só como contagem | Quem não respondeu tem de ser conhecido (E01 §21). Mostrar quem respondeu e quando, junto com poucas respostas, permitiria deduzir o autor (DS-12, RN-005) |

## 13. Rastreabilidade

| Tipo | Itens |
|---|---|
| Requisitos funcionais | RF-029 (do diagrama); RF-026, RF-032, RF-035, RF-040 (relacionados) |
| Requisitos não funcionais | RNF-005, RNF-007, RNF-008, RNF-009, RNF-012, RNF-015, RNF-017 a RNF-023, RNF-027 |
| Regras de negócio | RN-005, RN-008 |
| Entidades do modelo ER | `CicloAvaliacao`, `AvaliadoCiclo`, `ModalidadeCiclo`, `ConviteAvaliacao`, `ResultadoConsolidado`, `RegistroAuditoria`, `Notificacao` |
| Casos de uso relacionados | UC-13 (planejamento e abertura, pré-condição), UC-14 (respostas), UC-16 (consolidação, incluída), UC-17 (moderação, extensão), UC-22 (consulta dos resultados pelo avaliado), UC-31 (lembretes e notificações) |
| Modelos da arquitetura | DPN-02, DCdu-04 |
| Decisões aplicadas | P-03, P-07 (lista geral); DS-01, DS-07, DS-10, DS-12 (especificação suplementar); M-08 (modelo ER); ADR-06, ADR-09 |
| Fontes | [Entrevista 01](../../../elicitacao/entrevistas/Entrevista01_Adriana.md), §5 e §21; [Questionário 02](../../../elicitacao/questionarios/Questionario02_Vaneide.md); [Processo AS-IS e dores](../../../elicitacao/bpmn/Processo_AS-IS_e_Dores.md) |

