# DPN – Processos de negócio TO-BE

**Projeto:** Sistema Web de Feedback e Gestão de Competências (Trilha) · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Versão:** 1.0 · **Data:** 08/12/2026 · **Issue:** #88 · **Autora:** Ana Luísa Pereira dos Santos · **Revisor:** Davi Augusto Ferreira de Carvalho

| Item | Descrição |
|---|---|
| Tipo e natureza | Diagramas de processo de negócio em BPMN 2.0, com descrição. Mostram o processo com o sistema (TO-BE) e não são modelos de classes ou de dados |
| Propósito | Mostrar como o feedback, o ciclo de avaliação, o plano de ação e os direitos do titular passam a acontecer com o sistema, quem faz cada atividade e qual caso de uso a atende |
| Público-alvo | Docente/PO, equipe de desenvolvimento e quem precisa entender o uso do sistema antes de ler os níveis N2 a N4 |
| Uso no documento final | Seção 5 – N1 (contexto) |
| Identificadores | `DPN-01` a `DPN-04` |

---

## Sumário

1. [Como ler os diagramas](#1-como-ler-os-diagramas)
2. [DPN-01 – Feedback contínuo](#dpn-01--feedback-contínuo)
3. [DPN-02 – Ciclo de avaliação formal](#dpn-02--ciclo-de-avaliação-formal)
4. [DPN-03 – Plano de ação e metas](#dpn-03--plano-de-ação-e-metas)
5. [DPN-04 – Direitos do titular (LGPD)](#dpn-04--direitos-do-titular-lgpd)
6. [Do AS-IS ao TO-BE: dores tratadas](#6-do-as-is-ao-to-be-dores-tratadas)
7. [Referências](#7-referências)
8. [Histórico de revisões](#8-histórico-de-revisões)

---

## 1. Como ler os diagramas

Os quatro diagramas descrevem o processo **com o sistema**, e por isso são a continuação dos dois diagramas do processo atual (AS-IS) feitos na 1ª etapa ([Processo AS-IS e dores](../../../elicitacao/bpmn/Processo_AS-IS_e_Dores.md), #44). Eles usam a mesma notação e a mesma ferramenta (BPMN 2.0, no bpmn.io), para que o antes e o depois possam ser comparados.

- Cada **raia** é um ator ou o próprio sistema. Os atores são os do [diagrama de casos de uso](../../../modelagem/casos-de-uso/Diagrama_Casos_de_Uso.md) (#47): Colaborador, Gestor, Avaliador convidado, RH, Encarregado de dados (DPO) e o Sistema, que inclui o relógio.
- Cada **atividade** traz entre parênteses o caso de uso que a atende (`UC-nn`) e, quando a regra é importante, o requisito ou a regra de negócio (`RF-nnn`, `RN-nnn`).
- Círculo verde é o início, círculo vermelho é o fim e o losango com X é uma decisão.
- Atividade com fundo cinza acontece **fora do sistema**, como a conversa de feedback, que o sistema agenda e registra, mas não conduz.
- Atividade com fundo laranja trata dado **confidencial** (ADR-10), como na legenda dos demais diagramas ([guia de padrões](../../Padroes.md), seção 4.3).
- As atividades dos DPN seguem os casos de uso de nível de objetivo do usuário. Os detalhes de cada passo ficam nos [casos de uso completos](../../../modelagem/casos-de-uso/Casos_de_Uso_Completos.md) e nos níveis N2 a N4.

---

## DPN-01 – Feedback contínuo

| Campo | Valor |
|---|---|
| Identificador | `DPN-01` |
| Título | Feedback contínuo (fato observado, feedback, réplica e sessão) |
| Nível C4 · seção do PDF | N1 – Contexto · seção 5 |
| Propósito | Mostrar o caminho do feedback do dia a dia, do fato observado até a avaliação da sessão, e o ponto em que ele segue para o plano de ação |
| Público-alvo | Docente/PO e equipe de desenvolvimento |
| Autor(a) | Ana Luísa Pereira dos Santos |
| Revisor(a) | Davi Augusto Ferreira de Carvalho |
| Referências | UC-06, UC-08, UC-09, UC-10, UC-11, UC-12, UC-22, UC-31; RF-011, RF-013, RF-014, RF-019, RF-020, RF-031, RF-034, RF-037; RN-001, RN-003, RN-004 |
| Fonte | [`DPN-01_Feedback_Continuo.bpmn`](DPN-01_Feedback_Continuo.bpmn) |
| Versão | 1.0 (08/12/2026) |

**Figura 1 – Feedback contínuo (DPN-01).**

![DPN-01 – Feedback contínuo](img/DPN-01_Feedback_Continuo.png)

Fonte: elaborado pelo grupo (2026), com base nos casos de uso UC-06 a UC-12 e no processo AS-IS 1 (#44).

### Descrição

O processo começa de duas formas. O **emissor**, que pode ser um colaborador ou um gestor, observa um fato e o registra (UC-06). Ou o **receptor** pede feedback sobre um tema (UC-09). Nos dois casos o emissor registra o feedback (UC-08), que o sistema valida, guarda com versão e avisa o receptor (RN-001, RN-003).

O receptor lê o feedback (UC-22) e decide se quer replicar (UC-10). A réplica é opcional e não altera o texto do emissor (RF-020). Em seguida o emissor agenda a sessão (UC-11), o sistema envia o comunicado e o lembrete (UC-31) e a conversa acontece **fora do sistema**. Depois dela, emissor e receptor avaliam a sessão, cada um do seu lado e ao mesmo tempo (UC-12). Se o feedback é construtivo, o processo segue para o plano de ação (DPN-03). Se é positivo, termina.

### Atividades

**Tabela 1 – Atividades do DPN-01.** Lista cada atividade, quem a faz e o caso de uso que a atende.

| Atividade | Raia | Caso de uso | Requisitos |
|---|---|---|---|
| Registrar fato observado | Emissor | UC-06 | RF-011, RF-018, RN-001 |
| Solicitar feedback | Receptor | UC-09 | RF-031 |
| Registrar feedback | Emissor | UC-08 | RF-013 a RF-019, RF-021, RN-001, RN-004 |
| Validar, guardar versão e notificar o receptor | Sistema | UC-08 | RN-001, RN-003 |
| Ler o feedback recebido | Receptor | UC-22 | RF-048 |
| Registrar réplica | Receptor | UC-10 | RF-020 |
| Agendar sessão de feedback | Emissor | UC-11 | RF-037, RF-038 |
| Enviar comunicado e lembrete da sessão | Sistema | UC-11, UC-31 | RF-037, RF-040 |
| Conduzir a sessão de feedback | Emissor e receptor, fora do sistema | – | – |
| Avaliar a postura do receptor | Emissor | UC-12 | RF-034 |
| Avaliar se o feedback agregou valor | Receptor | UC-12 | RF-034 |

### Decisões e observações

- A raia **Emissor** vale para o colaborador e para o gestor, porque o Gestor herda o que o Colaborador faz no diagrama de casos de uso.
- A conversa de feedback é a única atividade fora do sistema. O sistema agenda, lembra e registra a avaliação (seção 3 do [diagrama de casos de uso](../../../modelagem/casos-de-uso/Diagrama_Casos_de_Uso.md)).
- As duas avaliações da sessão não dependem uma da outra, por isso saem da sessão em paralelo.
- A leitura do feedback pelo receptor foi ligada ao UC-22, porque é o painel e o histórico (RF-048) que o mostram. Nenhum caso de uso tem esse passo como objetivo próprio.

---

## DPN-02 – Ciclo de avaliação formal

| Campo | Valor |
|---|---|
| Identificador | `DPN-02` |
| Título | Ciclo de avaliação formal (planejar, responder, acompanhar, consolidar, moderar e liberar) |
| Nível C4 · seção do PDF | N1 – Contexto · seção 5 |
| Propósito | Mostrar como um ciclo de avaliação é planejado, respondido, acompanhado, consolidado e liberado ao avaliado |
| Público-alvo | Docente/PO e equipe de desenvolvimento |
| Autor(a) | Ana Luísa Pereira dos Santos |
| Revisor(a) | Davi Augusto Ferreira de Carvalho |
| Referências | UC-13, UC-14, UC-15, UC-16, UC-17, UC-18, UC-22, UC-31; RF-022 a RF-030, RF-032, RF-035, RF-040; RN-004, RN-005, RN-008 |
| Fonte | [`DPN-02_Ciclo_Avaliacao.bpmn`](DPN-02_Ciclo_Avaliacao.bpmn) |
| Versão | 1.0 (08/12/2026) |

**Figura 2 – Ciclo de avaliação formal (DPN-02).**

![DPN-02 – Ciclo de avaliação formal](img/DPN-02_Ciclo_Avaliacao.png)

Fonte: elaborado pelo grupo (2026), com base nos casos de uso UC-13 a UC-18 e no processo AS-IS 1 (#44).

### Descrição

O gestor ou o RH planeja o ciclo (UC-13): período, avaliados, objetivos, competências, indicadores, questionário, modalidades e modo de identificação. Ao abrir o ciclo, o sistema notifica os avaliados e os avaliadores e envia lembretes das avaliações pendentes (UC-31). A partir daí, duas coisas acontecem ao mesmo tempo: os avaliadores convidados respondem (UC-14) e o gestor registra os check-ins do ciclo (UC-18).

O gestor ou o RH acompanha quem já respondeu e quem não respondeu (UC-15, RF-029). Enquanto nem todos responderam e o prazo não venceu, o acompanhamento continua. Depois, o ciclo é encerrado e o sistema consolida os resultados, aplicando o número mínimo de respondentes (UC-16, RN-005). Se há resposta inadequada, o RH a oculta do avaliado antes da liberação (UC-17). O sistema libera os resultados e o avaliado os consulta no seu painel (UC-22).

### Atividades

**Tabela 2 – Atividades do DPN-02.** Lista cada atividade, quem a faz e o caso de uso que a atende.

| Atividade | Raia | Caso de uso | Requisitos |
|---|---|---|---|
| Planejar o ciclo de avaliação | Gestor ou RH | UC-13 | RF-010, RF-022 a RF-026, RF-030, RN-004 |
| Abrir o ciclo, notificar os participantes e enviar lembretes | Sistema | UC-13, UC-31 | RF-026, RF-040 |
| Responder à avaliação | Avaliador convidado | UC-14 | RF-019, RF-027, RF-028, RN-004 |
| Registrar check-ins do ciclo | Gestor ou RH | UC-18 | RF-023, RF-041 |
| Acompanhar quem respondeu e quem não respondeu | Gestor ou RH | UC-15 | RF-029 |
| Encerrar o ciclo | Gestor ou RH | UC-15 | RF-029 |
| Consolidar os resultados, com o mínimo de respondentes | Sistema | UC-16 | RF-032, RF-033, RN-005, RN-008 |
| Moderar a resposta inadequada | Gestor ou RH (quem modera é o RH) | UC-17 | RF-035, RN-003 |
| Liberar os resultados ao avaliado | Sistema | UC-15 | RF-035, RN-008 |
| Consultar os resultados no painel | Colaborador avaliado | UC-22 | RF-048, RF-049 |

### Decisões e observações

- **Liberação dos resultados.** Os casos de uso UC-16 e UC-17 dizem que a moderação acontece "antes de liberar os resultados", mas nenhum caso de uso descreve a liberação como objetivo próprio. No DPN-02, ela é um passo do sistema logo depois do encerramento (UC-15) e da moderação. Se os casos de uso completos do grupo 4.3 (#93) a detalharem, este diagrama é atualizado.
- A moderação é feita pelo **RH** (RF-035). A raia Gestor ou RH agrupa os dois, porque os dois planejam e acompanham o ciclo.
- Quem não respondeu no prazo é registrado e mostrado ao gestor e ao RH, **sem consequência automática** (RF-029). Por isso o diagrama só volta ao acompanhamento enquanto o prazo não vence.
- A atividade de responder está em laranja porque as respostas de pares e da equipe podem ser confidenciais ou anônimas (RN-004, ADR-10).

---

## DPN-03 – Plano de ação e metas

| Campo | Valor |
|---|---|
| Identificador | `DPN-03` |
| Título | Plano de ação e metas (feedback construtivo, plano, monitoramento e resultado) |
| Nível C4 · seção do PDF | N1 – Contexto · seção 5 |
| Propósito | Mostrar como um feedback construtivo vira um plano de ação acompanhado até o resultado, inclusive quando o feedback é confidencial |
| Público-alvo | Docente/PO e equipe de desenvolvimento |
| Autor(a) | Ana Luísa Pereira dos Santos |
| Revisor(a) | Davi Augusto Ferreira de Carvalho |
| Referências | UC-19, UC-20, UC-21, UC-31; RF-040, RF-042, RF-043, RF-046; RN-004, RN-006 |
| Fonte | [`DPN-03_Plano_Acao_Metas.bpmn`](DPN-03_Plano_Acao_Metas.bpmn) |
| Versão | 1.0 (08/12/2026) |

**Figura 3 – Plano de ação e metas (DPN-03).**

![DPN-03 – Plano de ação e metas](img/DPN-03_Plano_Acao_Metas.png)

Fonte: elaborado pelo grupo (2026), com base nos casos de uso UC-19 a UC-21, na RN-006 e no processo AS-IS 1 (#44).

### Descrição

O processo começa quando um feedback construtivo é registrado (fim do DPN-01). A primeira decisão é se o feedback é confidencial. Se **não** é, emissor e receptor criam o plano juntos (UC-19). Se **é**, o plano é criado pelo receptor com o seu gestor direto, sem revelar quem emitiu (RN-004, RN-006).

O receptor define metas de desenvolvimento ligadas ao plano (UC-21). O sistema agenda os pontos de monitoramento e envia lembretes (UC-31). A cada ponto, o resultado é registrado (UC-20). Quando chega a data final, o resultado final é registrado e a decisão é se houve melhora. Se houve, o plano está concluído. Se não, o processo volta ao DPN-01, com um novo feedback.

### Atividades

**Tabela 3 – Atividades do DPN-03.** Lista cada atividade, quem a faz e o caso de uso que a atende.

| Atividade | Raia | Caso de uso | Requisitos |
|---|---|---|---|
| Criar o plano com o receptor (feedback não confidencial) | Emissor | UC-19 | RF-042, RN-006 |
| Criar o plano com o receptor, sem revelar o emissor (feedback confidencial) | Gestor direto do receptor | UC-19 | RF-042, RN-004, RN-006 |
| Definir metas de desenvolvimento ligadas ao plano | Receptor | UC-21 | RF-046, RN-006 |
| Agendar os pontos de monitoramento e enviar lembretes | Sistema | UC-31 | RF-040 |
| Registrar o resultado do ponto de monitoramento | Gestor direto do receptor | UC-20 | RF-043 |
| Registrar o resultado final do plano | Gestor direto do receptor | UC-20 | RF-043 |

### Decisões e observações

- **Quem monitora.** No UC-20 o plano é acompanhado pelo colaborador e pelo gestor. O diagrama coloca o registro na raia do gestor direto, que está presente nos dois casos (confidencial ou não), e o receptor participa da conversa e das metas.
- No ramo confidencial, o emissor **não aparece** depois da decisão, para não revelar quem emitiu (UC19-D04 dos casos de uso completos). Por isso essa atividade está em laranja.
- A volta ao DPN-01 quando não há melhora é o que a RF-043 chama de "novo feedback", e fecha o ciclo do feedback que o processo atual não controla (dor D4).

---

## DPN-04 – Direitos do titular (LGPD)

| Campo | Valor |
|---|---|
| Identificador | `DPN-04` |
| Título | Direitos do titular, LGPD (pedido, fila do encarregado e resposta) |
| Nível C4 · seção do PDF | N1 – Contexto · seção 5 |
| Propósito | Mostrar como o colaborador exerce seus direitos de titular e como o pedido é tratado até a resposta |
| Público-alvo | Docente/PO, equipe de desenvolvimento e quem avalia a conformidade com a LGPD |
| Autor(a) | Ana Luísa Pereira dos Santos |
| Revisor(a) | Davi Augusto Ferreira de Carvalho |
| Referências | UC-25, UC-27; RF-053, RF-056 a RF-061; RN-011 |
| Fonte | [`DPN-04_Direitos_Titular.bpmn`](DPN-04_Direitos_Titular.bpmn) |
| Versão | 1.0 (08/12/2026) |

**Figura 4 – Direitos do titular (DPN-04).**

![DPN-04 – Direitos do titular](img/DPN-04_Direitos_Titular.png)

Fonte: elaborado pelo grupo (2026), com base nos casos de uso UC-25 e UC-27 e nos requisitos RF-056 a RF-061.

### Descrição

O colaborador, como titular dos dados, consulta o aviso de privacidade e registra o pedido: acesso, correção, exportação, anonimização, eliminação ou lista de compartilhamentos (UC-25). Se o pedido é de **acesso simples**, o sistema mostra os dados na hora e o processo termina (RF-056). Nos demais casos, o sistema registra o pedido na fila, com prazo e responsável (RF-061).

O encarregado de dados ou o RH analisa o pedido (UC-27) e decide se ele pode ser atendido. Se pode, o sistema corrige, exporta, anonimiza ou elimina os dados (RF-057 a RF-059). Se não pode, por exemplo por obrigação legal de guarda, a justificativa é registrada (RN-011). Nos dois casos, o encarregado registra a resposta, o sistema a envia e o titular a recebe.

### Atividades

**Tabela 4 – Atividades do DPN-04.** Lista cada atividade, quem a faz e o caso de uso que a atende.

| Atividade | Raia | Caso de uso | Requisitos |
|---|---|---|---|
| Consultar o aviso de privacidade | Colaborador (titular) | UC-25 | RF-053 |
| Registrar o pedido de direito | Colaborador (titular) | UC-25 | RF-056 a RF-060 |
| Mostrar os dados na hora | Sistema | UC-25 | RF-056 |
| Registrar na fila, com prazo e responsável | Sistema | UC-27 | RF-061 |
| Analisar o pedido | DPO ou RH | UC-27 | RF-061 |
| Corrigir, exportar, anonimizar ou eliminar os dados | Sistema | UC-25 | RF-057, RF-058, RF-059 |
| Registrar a justificativa da recusa | DPO ou RH | UC-27 | RF-059, RN-011 |
| Registrar a resposta ao titular | DPO ou RH | UC-27 | RF-061 |
| Enviar a resposta ao titular | Sistema | UC-27 | RF-061 |
| Receber a resposta | Colaborador (titular) | UC-25 | RF-056 |

### Decisões e observações

- **Acesso simples ou completo.** A RF-056 prevê acesso imediato e simplificado ou uma declaração completa em até 15 dias. O diagrama trata o primeiro como caminho direto e o segundo como pedido na fila.
- As atividades que tratam dados pessoais de titulares e a fila de pedidos estão em laranja (ADR-10), porque podem envolver dado confidencial. A resposta de acesso não revela a identidade de emissores confidenciais (RF-056).
- A recusa por conservação obrigatória do art. 16 da LGPD está prevista na RF-059 e na RN-011, e a decisão de recusar é sempre de uma pessoa (encarregado ou RH), nunca do sistema (RN-008).

---

## 6. Do AS-IS ao TO-BE: dores tratadas

**Tabela 5 – Dores do processo atual e processo TO-BE que as trata.** As dores D1 a D6 são as dos diagramas AS-IS ([Processo AS-IS e dores](../../../elicitacao/bpmn/Processo_AS-IS_e_Dores.md)).

| Dor | Descrição | Onde o TO-BE trata |
|---|---|---|
| D1 | Registro manual, informação se perde | DPN-01: fato (UC-06) e feedback (UC-08) registrados com versão e histórico |
| D2 | Planejar e acompanhar dá trabalho; agendas não coincidem | DPN-01: agendamento e lembrete (UC-11, UC-31). DPN-02: ciclo planejado e lembretes automáticos |
| D3 | Reação defensiva ao feedback | DPN-01: réplica do receptor (UC-10) e avaliação da sessão (UC-12) |
| D4 | Sem controle se a pessoa melhorou | DPN-03: plano de ação com monitoramento e resultado final (UC-19, UC-20) |
| D5 | Anonimato só pela discrição do gestor | DPN-02 e DPN-03: modos de identificação e plano sem revelar o emissor (RN-004) |
| D6 | Participação no 360° não garantida; sem formulário nem indicadores | DPN-02: acompanhamento de quem respondeu (UC-15) e lembretes (UC-31) |

O DPN-04 não tem dor correspondente no AS-IS, porque o processo atual não tratava direitos de titulares. Ele vem da LGPD (requisitos RF-053 a RF-065).

---

## 7. Referências

**Fontes internas do projeto**

- [Processo AS-IS de feedback e avaliação, com as dores](../../../elicitacao/bpmn/Processo_AS-IS_e_Dores.md) (#44).
- [Diagrama de casos de uso](../../../modelagem/casos-de-uso/Diagrama_Casos_de_Uso.md) (#47) e [casos de uso completos](../../../modelagem/casos-de-uso/Casos_de_Uso_Completos.md).
- [Lista Geral de Requisitos](../../../analise/Lista_Geral_Requisitos.md) (#45).
- [Decisões arquiteturais](../../Decisoes_Arquiteturais.md) (#80) e [guia de padrões](../../Padroes.md) (#79).

---

## 8. Histórico de revisões

| Versão | Data | Autor(a) | Alteração |
|---|---|---|---|
| 1.0 | 08/12/2026 | Ana Luísa Pereira dos Santos | Versão inicial: DPN-01 a DPN-04 (issue #88) |
