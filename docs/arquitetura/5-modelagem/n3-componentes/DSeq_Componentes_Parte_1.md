# Diagramas de sequência entre componentes – parte 1: feedback e ciclo de avaliação

**Projeto:** Sistema Web de Feedback e Gestão de Competências (Trilha) · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Versão:** 1.1 · **Data:** 08/12/2026 · **Issue:** #100 e #106 · **Autor:** Davi Augusto Ferreira de Carvalho · **Revisora:** Verônica Ribeiro Oliveira Palmeira

| Item | Descrição |
|---|---|
| Tipo e natureza | Diagramas UML 2.5 de sequência entre componentes, descritivos |
| Propósito | Mostrar as mensagens trocadas entre os componentes da SPA (DCmp-11 a DCmp-19), da API (DCmp-01 a DCmp-09) e o serviço de e-mail externo em cada interação de feedback e do ciclo de avaliação, e conferir se cada mensagem usa uma interface que o DCmp declara |
| Público-alvo | Equipe de desenvolvimento, revisora, autora da parte 2 (#101) e autores do DCla (#103), dos DSeq de operações (#104), dos contratos (#105) e da matriz da arquitetura (#106) |
| Uso no documento final | Seção 5 – N3 (Componentes) |
| Identificadores | `DSeq-01` a `DSeq-12`. A faixa da parte 1 vai até `DSeq-14` (guia de padrões, Tabela 1); `DSeq-13` e `DSeq-14` ficam livres |

---

## Sumário

1. [Convenções](#1-convenções)
2. [Participantes](#2-participantes)
3. [DSeq-01 – Registrar fato observado](#dseq-01--registrar-fato-observado)
4. [DSeq-02 – Registrar e enviar feedback](#dseq-02--registrar-e-enviar-feedback)
5. [DSeq-03 – Solicitar feedback](#dseq-03--solicitar-feedback)
6. [DSeq-04 – Registrar réplica](#dseq-04--registrar-réplica)
7. [DSeq-05 – Agendar sessão de feedback com notificação](#dseq-05--agendar-sessão-de-feedback-com-notificação)
8. [DSeq-06 – Publicar lembretes e enviar e-mails](#dseq-06--publicar-lembretes-e-enviar-e-mails)
9. [DSeq-07 – Planejar e abrir ciclo de avaliação](#dseq-07--planejar-e-abrir-ciclo-de-avaliação)
10. [DSeq-08 – Responder avaliação nos modos identificado e confidencial](#dseq-08--responder-avaliação-nos-modos-identificado-e-confidencial)
11. [DSeq-09 – Responder avaliação no modo anônimo](#dseq-09--responder-avaliação-no-modo-anônimo)
12. [DSeq-10 – Acompanhar, encerrar e consolidar o ciclo](#dseq-10--acompanhar-encerrar-e-consolidar-o-ciclo)
13. [DSeq-11 – Liberar e consultar os resultados](#dseq-11--liberar-e-consultar-os-resultados)
14. [DSeq-12 – Consultar a identidade do emissor confidencial](#dseq-12--consultar-a-identidade-do-emissor-confidencial)
15. [Mensagens entre componentes e sistemas externos](#15-mensagens-entre-componentes-e-sistemas-externos)
16. [Classes do ECBD que aparecem nos DSeq](#16-classes-do-ecbd-que-aparecem-nos-dseq)
17. [Decisões e inconsistências encontradas](#17-decisões-e-inconsistências-encontradas)
18. [Referências](#18-referências)
19. [Histórico de revisões](#19-histórico-de-revisões)

---

## 1. Convenções

- **Recorte.** Cada DSeq segue o cenário principal do caso de uso e mostra só as extensões que mudam as mensagens entre componentes (por exemplo, o modo de identificação ou uma recusa). As extensões que só mudam a tela ficam no caso de uso.
- **Participantes.** São os componentes dos DCmp, com o número do diagrama de origem. Quando um componente é chamado por uma interface transversal declarada em `compartilhado` (DCmp-09), o nome da interface aparece entre « » abaixo do componente, por exemplo `AuditoriaService «Auditoria»`. As caixas separam a SPA, que roda no navegador, do JAR Spring Boot do DImp-01.
- **Sessão e CSRF.** O DSeq-01 mostra a passagem por `SegurancaSessaoCsrf` (DCmp-09), que valida a sessão e o *token* CSRF (ADR-08). Ela vale para todas as chamadas, e os demais diagramas trazem só uma nota, para não repetir as mesmas mensagens. Login, segundo fator e sessão expirada ficam na parte 2 (#101).
- **Chamadas HTTP e chamadas internas.** Entre `ClienteApi` e a API, a mensagem traz o método e o caminho REST sob `/api/v1`. Entre componentes do back-end, as chamadas são síncronas, na mesma JVM. Os nomes das operações e os caminhos são propostas para orientar o DCla (#103) e os contratos (#105), que fixam as assinaturas (D-01).
- **Transações.** Um quadro `group transação` marca o que é gravado de uma vez no esquema `trilha`. O vínculo confidencial usa outra conexão, com o papel `app_confidencial` (ADR-05).
- **Notificações.** "notificar" grava a `Notificacao` e a mensagem da caixa de saída na mesma transação da ação (ADR-06); "agendar" grava uma `Notificacao` com `agendada_para` no futuro. O envio por e-mail acontece depois, nas rotinas do DSeq-06.
- **Erros.** Os erros seguem o ADR-01 e o ADR-09: `422` para dado inválido, `404` para registro fora do escopo do usuário, `403` para perfil sem permissão, `409` para situação que não permite a ação, sempre no formato *Problem Details*.

---

## 2. Participantes

**Tabela 1 – Participantes dos DSeq-01 a DSeq-12.** Liga cada participante ao DCmp que o declara.

| Participante | DCmp | Pacote | DSeq |
|---|---|---|---|
| `FatosERelatos`, `FormularioFeedback`, `PedidoDeFeedback`, `FeedbacksRecebidosEEnviados`, `SessoesDeFeedback` | DCmp-15 | SPA, área `feedback` | 01 a 05 |
| `PlanejamentoDoCiclo`, `AcompanhamentoDoCiclo`, `RespostaDeAvaliacao` «confidencial», `Moderacao`, `ResultadoDoCiclo` | DCmp-16 | SPA, área `avaliacao` | 07 a 12 |
| `ClienteApi` | DCmp-11 | SPA, `nucleo` | 01 a 05, 07 a 12 |
| `Nginx` | DImp-01 | Servidor web | 09 |
| `SegurancaSessaoCsrf`, `AgendadorComTrava` | DCmp-09 | `compartilhado` | 01; 06 |
| `API de feedback`, `FeedbackService`, `Repositórios de feedback` | DCmp-03 | `feedback` | 01 a 05, 08 |
| `API de avaliação`, `AvaliacaoService`, `Repositórios de avaliação` | DCmp-04 | `avaliacao` | 02, 07 a 12 |
| `OrganizacaoService` | DCmp-01 | `organizacao` | 01 a 07, 12 |
| `CompetenciaService` | DCmp-02 | `competencias` | 07, 08 |
| `DesenvolvimentoService` | DCmp-05 | `desenvolvimento` | 07, 10 |
| `AuditoriaService` «Auditoria», `VinculoConfidencialService` «confidencial» | DCmp-07 | `privacidade` | todos, exceto 06 (só auditoria); 02, 04, 08, 12 |
| `NotificacaoService` «Notificador», `Repositório de notificações`, `AdaptadorSMTP` | DCmp-08 | `notificacao` | 02 a 07, 11 |
| Serviço de e-mail «externo» | DImp-01, ADR-13 | Sistema externo | 06 |

---

## DSeq-01 – Registrar fato observado

| Campo | Valor |
|---|---|
| Identificador | `DSeq-01` |
| Título | Registrar fato observado |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar o caminho completo de uma requisição, da tela ao repositório, com a validação de sessão e CSRF, a validação do fato e a auditoria |
| Público-alvo | Equipe de desenvolvimento |
| Autor | Davi Augusto Ferreira de Carvalho |
| Revisora | Verônica Ribeiro Oliveira Palmeira |
| Referências | UC-06; RF-011, RF-018, RN-001, RNF-005, RNF-021; ADR-08, ADR-09; DCmp-01, DCmp-03, DCmp-07, DCmp-09, DCmp-11, DCmp-15; T-42; PIhc-06 |
| Fonte | [`DSeq-01_Registrar_Fato.puml`](DSeq-01_Registrar_Fato.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 1 – Registrar fato observado (DSeq-01).**

![DSeq-01 – Registrar fato observado](img/DSeq-01_Registrar_Fato.png)

Fonte: elaborado pelo grupo (2026), com base no UC-06, no ADR-08 e nos DCmp-03 e DCmp-15.

### Descrição

O Emissor informa o colaborador observado, a data e a descrição. A requisição passa por `SegurancaSessaoCsrf`, que confere a sessão no servidor (1 h de inatividade e 24 h no total) e o *token* CSRF, antes de chegar à API. `FeedbackService` confere com `OrganizacaoService` que o observado é um colaborador ativo e rejeita data futura, o próprio Emissor como observado e descrição vazia (UC-06, extensões 3b a 3d). O fato é gravado visível só para o autor (RN-001) e a criação vai para a trilha de auditoria.

---

## DSeq-02 – Registrar e enviar feedback

| Campo | Valor |
|---|---|
| Identificador | `DSeq-02` |
| Título | Registrar e enviar feedback |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar o rascunho salvo a cada campo, a definição do modo de identificação pela hierarquia e a diferença entre o envio identificado e o confidencial |
| Público-alvo | Equipe de desenvolvimento |
| Autor | Davi Augusto Ferreira de Carvalho |
| Revisora | Verônica Ribeiro Oliveira Palmeira |
| Referências | UC-08; RF-011, RF-013, RF-016, RF-019, RF-021, RF-022, RN-002, RN-003, RN-004, RNF-012, RNF-015, RNF-024; UC08-D01, UC08-D04; ADR-06, ADR-10; DCmp-01, DCmp-03, DCmp-04, DCmp-07, DCmp-08, DCmp-15; T-08 a T-13; PIhc-08 |
| Fonte | [`DSeq-02_Registrar_Feedback.puml`](DSeq-02_Registrar_Feedback.puml) |
| Versão | 1.1 (08/12/2026) |

**Figura 2 – Registrar e enviar feedback (DSeq-02).**

![DSeq-02 – Registrar e enviar feedback](img/DSeq-02_Registrar_Feedback.png)

Fonte: elaborado pelo grupo (2026), com base no UC-08, no ADR-06, no ADR-10 e nos DCmp-03 e DCmp-15.

### Descrição

Ao criar o rascunho, `FeedbackService` pergunta a `OrganizacaoService` a direção do feedback e define o modo de identificação (RN-004, UC08-D04). Quando o receptor é uma equipe, busca os membros na data do feedback, gravados no envio como `MembroFeedbackEquipe` (M-09). No feedback formal, usa a interface `ConsultaCiclo`, implementada por `AvaliacaoService`, para listar os ciclos em que o receptor é avaliado. Depois, `FormularioFeedback` envia cada campo alterado (RNF-012). Antes da confirmação, a verificação confere os campos obrigatórios e a lista de termos ofensivos e devolve à tela quem verá o conteúdo e a identidade (RF-019).

No envio identificado, uma única transação marca o feedback como enviado, cria a versão 1, grava a auditoria com o Emissor e grava o aviso ao receptor. No envio confidencial, `VinculoConfidencialService` grava antes o vínculo, cifrado com `K_vinculo`, no esquema `confidencial`. Em seguida, o feedback é gravado com `emissor_id` nulo e a auditoria fica sem ator (D-04). O aviso ao receptor não leva conteúdo nem emissor (ADR-06, item 4).

---

## DSeq-03 – Solicitar feedback

| Campo | Valor |
|---|---|
| Identificador | `DSeq-03` |
| Título | Solicitar feedback |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar a criação da solicitação com o aviso do modo de cada destinatário e as duas respostas possíveis: atender pelo DSeq-02 ou recusar |
| Público-alvo | Equipe de desenvolvimento |
| Autor | Davi Augusto Ferreira de Carvalho |
| Revisora | Verônica Ribeiro Oliveira Palmeira |
| Referências | UC-09, UC-08; RF-019, RF-031, RN-004, RNF-005; UC09-D01, UC09-D02; DCmp-01, DCmp-03, DCmp-07, DCmp-08, DCmp-15; T-43; PIhc-09; DSeq-02 |
| Fonte | [`DSeq-03_Solicitar_Feedback.puml`](DSeq-03_Solicitar_Feedback.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 3 – Solicitar feedback (DSeq-03).**

![DSeq-03 – Solicitar feedback](img/DSeq-03_Solicitar_Feedback.png)

Fonte: elaborado pelo grupo (2026), com base no UC-09 e no DCmp-03.

### Descrição

A simulação calcula, sem gravar, o modo de identificação de cada destinatário e o aviso de destinatário único entre pares (UC-09, extensão 4b). Na confirmação, uma transação grava a `SolicitacaoFeedback`, os destinatários como `PENDENTE`, a auditoria e um aviso para cada destinatário. Quem atende segue o DSeq-02 a partir da solicitação; ao gravar, a mesma transação marca o destinatário como `ATENDIDA` e avisa o Solicitante. Quem recusa não precisa justificar (UC09-D01). O "sem resposta" depois do prazo é calculado pela data, sem gravação (UC09-D02).

---

## DSeq-04 – Registrar réplica

| Campo | Valor |
|---|---|
| Identificador | `DSeq-04` |
| Título | Registrar réplica |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar a autorização por escopo na leitura do feedback, o rascunho da réplica e o aviso ao emissor, inclusive quando o feedback é confidencial |
| Público-alvo | Equipe de desenvolvimento |
| Autor | Davi Augusto Ferreira de Carvalho |
| Revisora | Verônica Ribeiro Oliveira Palmeira |
| Referências | UC-10; RF-018, RF-020, RN-003, RNF-005, RNF-012; UC10-D01, UC10-D02, UC10-D03, UC10-D04; ADR-09, ADR-10; DCmp-01, DCmp-03, DCmp-07, DCmp-08, DCmp-15; T-25, T-26; PIhc-10 |
| Fonte | [`DSeq-04_Registrar_Replica.puml`](DSeq-04_Registrar_Replica.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 4 – Registrar réplica (DSeq-04).**

![DSeq-04 – Registrar réplica](img/DSeq-04_Registrar_Replica.png)

Fonte: elaborado pelo grupo (2026), com base no UC-10, no ADR-09, no ADR-10 e no DCmp-03.

### Descrição

`FeedbackService` consulta a relação do usuário com o receptor e devolve `404` a quem está fora do público do feedback (ADR-09). O feedback confidencial vem sem o emissor. A réplica guarda a data e a hora, e a versão vigente é deduzida pela data (UC10-D03); ela não é editada nem excluída (UC10-D04). No feedback confidencial, quem avisa o emissor é `VinculoConfidencialService`: ele lê o vínculo, registra a consulta na auditoria e chama `Notificador`, sem devolver a identidade ao módulo `feedback` (D-03).

---

## DSeq-05 – Agendar sessão de feedback com notificação

| Campo | Valor |
|---|---|
| Identificador | `DSeq-05` |
| Título | Agendar sessão de feedback com notificação |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar a sugestão de horários, a recusa de sessão para feedback confidencial e o comunicado e o lembrete gravados no agendamento |
| Público-alvo | Equipe de desenvolvimento |
| Autor | Davi Augusto Ferreira de Carvalho |
| Revisora | Verônica Ribeiro Oliveira Palmeira |
| Referências | UC-11, UC-31; RF-037, RF-038, RF-039, RNF-005; UC11-D01, UC11-D02; ADR-06, ADR-13; DCmp-01, DCmp-03, DCmp-07, DCmp-08, DCmp-15; T-46; PIhc-11; DSeq-06 |
| Fonte | [`DSeq-05_Agendar_Sessao.puml`](DSeq-05_Agendar_Sessao.puml) |
| Versão | 1.1 (08/12/2026) |

**Figura 5 – Agendar sessão de feedback com notificação (DSeq-05).**

![DSeq-05 – Agendar sessão de feedback com notificação](img/DSeq-05_Agendar_Sessao.png)

Fonte: elaborado pelo grupo (2026), com base no UC-11, no ADR-06 e nos DCmp-03 e DCmp-08.

### Descrição

As sugestões vêm só dos horários livres informados no próprio sistema (`DisponibilidadeAgenda`, UC11-D02), porque a agenda corporativa está fora desta versão (ADR-13). Feedback confidencial não pode ter sessão vinculada (UC11-D01). Na confirmação, a mesma transação grava a sessão, a auditoria, o comunicado a cada participante e o lembrete, como `Notificacao` com `agendada_para` antes do início (D-06). A publicação do lembrete e o envio dos e-mails ficam no DSeq-06.

---

## DSeq-06 – Publicar lembretes e enviar e-mails

| Campo | Valor |
|---|---|
| Identificador | `DSeq-06` |
| Título | Publicar lembretes e enviar e-mails pela caixa de saída |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar as duas rotinas automáticas de notificação, a trava entre instâncias e a única comunicação do back-end com um sistema externo |
| Público-alvo | Equipe de desenvolvimento e operação |
| Autor | Davi Augusto Ferreira de Carvalho |
| Revisora | Verônica Ribeiro Oliveira Palmeira |
| Referências | UC-31, UC-11; RF-037, RF-040, DS-10; ADR-06, ADR-11, ADR-13; DCmp-01, DCmp-07, DCmp-08, DCmp-09; DImp-01 |
| Fonte | [`DSeq-06_Enviar_Lembretes_e_Emails.puml`](DSeq-06_Enviar_Lembretes_e_Emails.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 6 – Publicar lembretes e enviar e-mails pela caixa de saída (DSeq-06).**

![DSeq-06 – Publicar lembretes e enviar e-mails pela caixa de saída](img/DSeq-06_Enviar_Lembretes_e_Emails.png)

Fonte: elaborado pelo grupo (2026), com base no UC-31, no ADR-06 e nos DCmp-08 e DCmp-09.

### Descrição

O Relógio do sistema dispara as rotinas no agendador do Spring. `AgendadorComTrava` obtém a trava da rotina na tabela `shedlock`, para que só uma instância a execute (ADR-06, item 3). A rotina 1 publica as notificações agendadas que venceram: se o destinatário mantém o lembrete ativo (RF-040), marca o envio e grava a mensagem na caixa de saída na mesma transação; se o desativou, exclui o lembrete (D-05). A rotina 2 lê as mensagens pendentes, busca o e-mail do destinatário em `OrganizacaoService` e entrega a mensagem por `AdaptadorSMTP` ao serviço de e-mail, por SMTP com TLS. A mensagem leva só o aviso e o link, sem conteúdo de feedback (ADR-06, item 4). Em caso de falha, a rotina conta a tentativa e marca uma nova; esgotadas as tentativas, a mensagem fica `FALHA_DEFINITIVA`, sem desfazer a ação que a gerou.

---

## DSeq-07 – Planejar e abrir ciclo de avaliação

| Campo | Valor |
|---|---|
| Identificador | `DSeq-07` |
| Título | Planejar e abrir ciclo de avaliação |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar o planejamento salvo por etapa e a abertura, que cria os convites, os indicadores e os check-ins e notifica avaliados e avaliadores |
| Público-alvo | Equipe de desenvolvimento |
| Autor | Davi Augusto Ferreira de Carvalho |
| Revisora | Verônica Ribeiro Oliveira Palmeira |
| Referências | UC-13; RF-005 a RF-007, RF-022 a RF-027, RN-004, RN-005, RNF-015; UC13-D03; ADR-06, ADR-09; DCmp-01, DCmp-02, DCmp-04, DCmp-05, DCmp-07, DCmp-08, DCmp-16; T-29 a T-34; PIhc-13 |
| Fonte | [`DSeq-07_Planejar_e_Abrir_Ciclo.puml`](DSeq-07_Planejar_e_Abrir_Ciclo.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 7 – Planejar e abrir ciclo de avaliação (DSeq-07).**

![DSeq-07 – Planejar e abrir ciclo de avaliação](img/DSeq-07_Planejar_e_Abrir_Ciclo.png)

Fonte: elaborado pelo grupo (2026), com base no UC-13 e nos DCmp-04 e DCmp-16.

### Descrição

O ciclo nasce `PLANEJADO`, com os avaliados confirmados como membros da equipe do Gestor. Cada etapa do assistente é salva, e a etapa de competências consulta `CompetenciaService`. Na revisão, `AvaliacaoService` confere se cada modalidade confidencial ou anônima tem participantes suficientes para o mínimo de respondentes (RN-005, UC-13, extensão 9b). A abertura grava tudo em uma transação: a situação `ABERTO`, um convite `PENDENTE` por avaliador e modalidade, os indicadores e a configuração dos check-ins em `DesenvolvimentoService`, a auditoria, os avisos de abertura e de convite e o lembrete antes do prazo.

---

## DSeq-08 – Responder avaliação nos modos identificado e confidencial

| Campo | Valor |
|---|---|
| Identificador | `DSeq-08` |
| Título | Responder avaliação nos modos identificado e confidencial |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar a consulta às evidências dentro das regras de visibilidade, o rascunho preso ao convite e a gravação da resposta com o vínculo confidencial separado |
| Público-alvo | Equipe de desenvolvimento e responsável pela privacidade |
| Autor | Davi Augusto Ferreira de Carvalho |
| Revisora | Verônica Ribeiro Oliveira Palmeira |
| Referências | UC-14; RF-009, RF-019, RF-022, RF-027, RF-028, RN-001, RN-004, RNF-003, RNF-012, RNF-015; UC14-D01, UC14-D03; DS-12; M-04; ADR-05, ADR-10, ADR-11; DCmp-02, DCmp-03, DCmp-04, DCmp-07, DCmp-16; T-14 a T-18; PIhc-14 |
| Fonte | [`DSeq-08_Responder_Avaliacao_Identificada_ou_Confidencial.puml`](DSeq-08_Responder_Avaliacao_Identificada_ou_Confidencial.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 8 – Responder avaliação nos modos identificado e confidencial (DSeq-08).**

![DSeq-08 – Responder avaliação nos modos identificado e confidencial](img/DSeq-08_Responder_Avaliacao_Identificada_ou_Confidencial.png)

Fonte: elaborado pelo grupo (2026), com base no UC-14, no ADR-10 e nos DCmp-04, DCmp-07 e DCmp-16.

### Descrição

Ao abrir o convite, `AvaliacaoService` busca o questionário em `CompetenciaService` e os fatos e feedbacks do período em `FeedbackService`, passando o avaliador como leitor, para que só venham os registros que ele já pode ver (UC14-D01). O rascunho fica preso ao convite e é apagado no envio. No modo identificado, a resposta guarda `avaliador_id`. No modo confidencial, a resposta não tem `avaliador_id` nem horário, só `data_envio`, e o vínculo vai para `VinculoConfidencialService`, único componente com o papel `app_confidencial` e a chave `K_vinculo` (ADR-10, item 1). A auditoria liga o Avaliador ao convite respondido, mas registra a criação da resposta sem ator (D-04).

---

## DSeq-09 – Responder avaliação no modo anônimo

| Campo | Valor |
|---|---|
| Identificador | `DSeq-09` |
| Título | Responder avaliação no modo anônimo |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar as duas transações separadas, o registro de acesso reduzido no Nginx e a auditoria sem ator na criação da resposta, como pede o ADR-10 |
| Público-alvo | Equipe de desenvolvimento, operação e responsável pela privacidade |
| Autor | Davi Augusto Ferreira de Carvalho |
| Revisora | Verônica Ribeiro Oliveira Palmeira |
| Referências | UC-14; RN-004, RNF-003, RNF-005; UC14-D02, UC14-D03; DS-12; ADR-03, ADR-10, ADR-12; DCmp-04, DCmp-07, DCmp-16; DImp-01; T-14 a T-18; PIhc-14; DSeq-08 |
| Fonte | [`DSeq-09_Responder_Avaliacao_Anonima.puml`](DSeq-09_Responder_Avaliacao_Anonima.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 9 – Responder avaliação no modo anônimo (DSeq-09).**

![DSeq-09 – Responder avaliação no modo anônimo](img/DSeq-09_Responder_Avaliacao_Anonima.png)

Fonte: elaborado pelo grupo (2026), com base no UC-14, no ADR-10 e no DCmp-04.

### Descrição

A abertura do convite e o rascunho são os mesmos do DSeq-08. Este diagrama mostra o Nginx porque ele também participa do anonimato: nos endpoints de resposta, registra o acesso sem o caminho completo, sem o corpo e sem a sessão (ADR-10, item 4). A transação 1 grava só o conteúdo, sem `avaliador_id`, sem horário e sem vínculo, e registra a criação na auditoria sem ator (ADR-10, item 5). A transação 2 marca o convite como `RESPONDIDO`, apaga o rascunho e registra na auditoria o convite respondido, ligado ao Avaliador (UC14-D03). A confirmação só volta à tela depois das duas (D-07).

---

## DSeq-10 – Acompanhar, encerrar e consolidar o ciclo

| Campo | Valor |
|---|---|
| Identificador | `DSeq-10` |
| Título | Acompanhar, encerrar e consolidar o ciclo |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar a participação sem revelar quem respondeu e o encerramento com a consolidação incluída (UC-16), em uma única transação que é desfeita em caso de falha |
| Público-alvo | Equipe de desenvolvimento |
| Autor | Davi Augusto Ferreira de Carvalho |
| Revisora | Verônica Ribeiro Oliveira Palmeira |
| Referências | UC-15, UC-16; RF-010, RF-029, RF-032, RF-033, RN-005, RN-008, RNF-007, RNF-012, RNF-015; UC15-D02, UC15-D03, UC16-D01, UC16-D02; M-08; ADR-10; DCmp-04, DCmp-05, DCmp-07, DCmp-16; T-28, T-35, T-36; PIhc-15, PIhc-16 |
| Fonte | [`DSeq-10_Encerrar_e_Consolidar_Ciclo.puml`](DSeq-10_Encerrar_e_Consolidar_Ciclo.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 10 – Acompanhar, encerrar e consolidar o ciclo (DSeq-10).**

![DSeq-10 – Acompanhar, encerrar e consolidar o ciclo](img/DSeq-10_Encerrar_e_Consolidar_Ciclo.png)

Fonte: elaborado pelo grupo (2026), com base no UC-15, no UC-16 e no DCmp-04.

### Descrição

A participação é contada pelos convites, por avaliado, modalidade e situação. Nas modalidades confidenciais e anônimas, quem respondeu aparece só como contagem (UC15-D03). O encerramento é pedido por uma pessoa, e não pelo Relógio do sistema (UC15-D02). Em uma transação, `AvaliacaoService` marca o ciclo `ENCERRADO`, expira os convites pendentes, lê as respostas, inclusive as ocultadas (UC16-D02), e lê em `DesenvolvimentoService` os valores observados nos check-ins. Com esses dados, calcula os resultados com os pesos, agrupa na categoria `AGREGADO` o que não atinge o mínimo de respondentes (RN-005, UC16-D01), compara a autoavaliação e grava o `ResultadoConsolidado`. Se algo falhar, a transação é desfeita, o ciclo continua aberto e ninguém é avisado (UC-15, extensão 8a).

---

## DSeq-11 – Liberar e consultar os resultados

| Campo | Valor |
|---|---|
| Identificador | `DSeq-11` |
| Título | Liberar e consultar os resultados do ciclo |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar a liberação explícita dos resultados e a consulta do avaliado, que recebe só o resultado consolidado |
| Público-alvo | Equipe de desenvolvimento |
| Autor | Davi Augusto Ferreira de Carvalho |
| Revisora | Verônica Ribeiro Oliveira Palmeira |
| Referências | UC-15, UC-22; RF-032, RF-033, RF-035, RN-005, RNF-005, RNF-020; UC15-D01; M-08; ADR-09, ADR-10; DCmp-04, DCmp-07, DCmp-08, DCmp-12, DCmp-16; T-19; PIhc-16 |
| Fonte | [`DSeq-11_Liberar_Resultados.puml`](DSeq-11_Liberar_Resultados.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 11 – Liberar e consultar os resultados do ciclo (DSeq-11).**

![DSeq-11 – Liberar e consultar os resultados do ciclo](img/DSeq-11_Liberar_Resultados.png)

Fonte: elaborado pelo grupo (2026), com base no UC-15, no ADR-10 e no DCmp-04.

### Descrição

A liberação só é aceita com o ciclo `ENCERRADO`. Ela grava `RESULTADOS_LIBERADOS` e `resultados_liberados_em`, registra a auditoria e avisa cada avaliado, e a partir daí nenhuma resposta pode mais ser ocultada (UC15-D01). Na consulta, o avaliado recebe `404` antes da liberação. Depois dela, recebe só o `ResultadoConsolidado`, com o número de respostas e a categoria `AGREGADO`. Nenhum endpoint devolve `ItemResposta` de modalidade não identificada (ADR-10, item 7). A moderação (UC-17), que acontece entre o DSeq-10 e o DSeq-11, não está na lista desta issue.

---

## DSeq-12 – Consultar a identidade do emissor confidencial

| Campo | Valor |
|---|---|
| Identificador | `DSeq-12` |
| Título | Consultar a identidade do emissor confidencial |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar a única leitura do vínculo confidencial por uma pessoa, com a auditoria gravada antes da leitura, como pedem o ADR-10 e o ADR-12 |
| Público-alvo | Equipe de desenvolvimento, responsável pela privacidade e revisores da matriz da arquitetura |
| Autor | Davi Augusto Ferreira de Carvalho |
| Revisora | Verônica Ribeiro Oliveira Palmeira |
| Referências | RN-004, RNF-001, RNF-003, RNF-005; DS-12; M-04; ADR-09, ADR-10, ADR-11, ADR-12; PC-02, PC-10; DCmp-01, DCmp-04, DCmp-07, DCmp-16 |
| Fonte | [`DSeq-12_Consultar_Identidade_Confidencial.puml`](DSeq-12_Consultar_Identidade_Confidencial.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 12 – Consultar a identidade do emissor confidencial (DSeq-12).**

![DSeq-12 – Consultar a identidade do emissor confidencial](img/DSeq-12_Consultar_Identidade_Confidencial.png)

Fonte: elaborado pelo grupo (2026), com base no ADR-10, no ADR-12 e nos DCmp-04 e DCmp-07.

### Descrição

O ADR-10, o ADR-12 e a seção 3 do PDF pedem um DSeq da consulta à identidade confidencial, e ele entra aqui porque o vínculo é gravado nos DSeq-02 e DSeq-08. O endpoint aceita só o perfil RH. `AvaliacaoService`, que conhece o avaliado da resposta, recusa a consulta quando não há vínculo (modos anônimo e identificado) e quando o usuário RH é o próprio avaliado (RN-004). `VinculoConfidencialService` confirma o perfil e grava `CONSULTA_IDENTIDADE` na auditoria com a justificativa. Só depois lê e decifra o vínculo. Se a auditoria não for gravada, a leitura não acontece. A tela mostra a identidade sem guardá-la no navegador (regra 3 do DCmp do front-end). Essa ação ainda não tem caso de uso nem tela (D-10).

---

## 15. Mensagens entre componentes e sistemas externos

Esta seção atende ao item i do checklist de consistência do Apêndice 2 do enunciado: cada mensagem entre componentes de pacotes diferentes, ou com um sistema externo, usa uma interface ou um protocolo que o DCmp ou o DImp-01 declara.

**Tabela 2 – Mensagens entre componentes nos DSeq-01 a DSeq-12.** Para cada ligação, mostra a interface usada, onde ela é declarada e a situação da conferência.

| De | Para | Interface ou protocolo | Declarada em | DSeq | Situação |
|---|---|---|---|---|---|
| Telas das áreas `feedback` e `avaliacao` | `ClienteApi` | `ClienteApi` | DCmp-11, DCmp-15, DCmp-16 | 01 a 05, 07 a 12 | Consistente |
| `ClienteApi` | API do módulo, via `SegurancaSessaoCsrf` | HTTPS, REST `/api/v1`, cookie `SESSION` e `X-XSRF-TOKEN` | DCmp-11, DCmp-09, ADR-08 | 01 a 05, 07 a 12 | Consistente |
| `ClienteApi` | `Nginx` | HTTPS (proxy reverso) | DImp-01, ADR-03 | 09 | Consistente; o Nginx só aparece no DSeq-09, onde o registro de acesso importa |
| API do módulo | Serviço do mesmo módulo | DTOs e comandos | DCmp-03, DCmp-04 | todos | Consistente |
| `FeedbackService` | `OrganizacaoService` | `OrganizacaoService` | DCmp-03 | 01 a 05 | Consistente |
| `FeedbackService` | `AvaliacaoService` | `ConsultaCiclo` | DCmp-03, DCmp-04, DCmp-09 | 02 | Consistente |
| `FeedbackService` | `VinculoConfidencialService` | `VinculoConfidencialService` | DCmp-03, DCmp-07 | 02, 04 | Consistente |
| `FeedbackService` | `AuditoriaService` | `Auditoria` | Diagrama do DCmp-03 | 01 a 05 | Ajuste proposto: falta a linha na tabela de interfaces do DCmp-03 (I-02) |
| `FeedbackService` | `NotificacaoService` | `Notificador` | DCmp-03, DCmp-08 | 02 a 05 | Consistente |
| `AvaliacaoService` | `OrganizacaoService`, `CompetenciaService`, `FeedbackService` | Serviços públicos | DCmp-04 | 07, 08 | Consistente |
| `AvaliacaoService` | `DesenvolvimentoService` | `DesenvolvimentoService` | DCmp-04 | 07, 10 | Consistente na criação de indicadores; ajuste proposto para a leitura das medições (I-03) |
| `AvaliacaoService` | `VinculoConfidencialService` | `VinculoConfidencialService` | DCmp-04, DCmp-07 | 08, 12 | Consistente ("grava ou consulta o vínculo") |
| `AvaliacaoService` | `AuditoriaService`, `NotificacaoService` | `Auditoria`, `Notificador` | DCmp-04 | 07 a 12 | Consistente |
| `VinculoConfidencialService` | `OrganizacaoService` | `OrganizacaoService` | DCmp-07 | 12 | Consistente |
| `VinculoConfidencialService` | `AuditoriaService` | `Auditoria` | DCmp-07 | 04, 12 | Consistente (mesmo pacote) |
| `VinculoConfidencialService` | `NotificacaoService` | `Notificador` | — | 04 | Ajuste proposto: o DCmp-07 não declara `Notificador` (I-01) |
| `AgendadorComTrava` | `NotificacaoService` | Rotina agendada com trava | DCmp-09, ADR-06 | 06 | Consistente |
| `NotificacaoService` | `OrganizacaoService`, `AuditoriaService` | `OrganizacaoService`, `Auditoria` | DCmp-08 | 06 | Consistente |
| `NotificacaoService` | `AdaptadorSMTP` | Chamada interna | DCmp-08 | 06 | Consistente |
| `AdaptadorSMTP` | Serviço de e-mail «externo» | SMTP com TLS | DCmp-08, DImp-01, ADR-13 | 06 | Consistente: é a única mensagem do back-end para fora do sistema |
| — | Canal de denúncias «externo» | Link HTTPS aberto pelo navegador | DCmp-01, ADR-13 | — | Não há mensagem nesta parte; o link aparece no login e no relato de colega, fora destes DSeq |

---

## 16. Classes do ECBD que aparecem nos DSeq

O item e do checklist pede que toda classe do ECBD apareça em algum DSeq, e a parte 2 (#101) faz a conferência final. A tabela abaixo é a contribuição desta parte.

**Tabela 3 – Classes do ECBD (DDC-03, DDC-04, DDC-05, DDC-07 e DDC-08) presentes nos DSeq-01 a DSeq-12.**

| Módulo | Classes que aparecem | DSeq | Classes do módulo que ficam para a parte 2 ou para outra interação |
|---|---|---|---|
| `feedback` (DDC-03) | `Fato`, `Feedback`, `VersaoFeedback`, `FeedbackFato`, `FeedbackCompetencia`, `MembroFeedbackEquipe`, `TermoOfensivo`, `Replica`, `SolicitacaoFeedback`, `DestinatarioSolicitacao`, `DisponibilidadeAgenda`, `SessaoFeedback`, `ParticipanteSessao` | 01 a 05 | `DestinatarioVisibilidade`, que aparece no DSeq-22 da parte 2 |
| `avaliacao` (DDC-04) | `CicloAvaliacao`, `AvaliadoCiclo`, `ObjetivoCiclo`, `CicloCompetencia`, `ModalidadeCiclo`, `ConviteAvaliacao`, `RespostaAvaliacao`, `ItemResposta`, `ResultadoConsolidado` | 07 a 12 | Nenhuma |
| `desenvolvimento` (DDC-05) | `Indicador`, `ConfiguracaoCheckIn`, `MedicaoIndicador` | 07, 10 | As demais, na parte 2 (UC-18 a UC-21) |
| `privacidade` (DDC-07) | `VinculoConfidencial`, `RegistroAuditoria` | 02, 04, 08, 09, 12; todos | As demais, na parte 2 (UC-25, UC-27, UC-30) |
| `notificacao` (DDC-08) | `Notificacao`, `PreferenciaNotificacao` | 02 a 07, 11 | Nenhuma |

---

## 17. Decisões e inconsistências encontradas

**Tabela 4 – Decisões tomadas nos DSeq-01 a DSeq-12.** Registra o que as fontes não definiam, com a justificativa.

| # | Decisão | Justificativa |
|---|---|---|
| D-01 | Os nomes das operações e os caminhos REST dos diagramas são propostas | O DCla (#103) e os contratos (#105) ainda não existem. Os nomes seguem os componentes do DCmp e as entidades do DDC, para que o DCla parta deles |
| D-02 | `SegurancaSessaoCsrf` aparece só no DSeq-01 | A validação é igual em todas as chamadas (ADR-08). Repeti-la em doze diagramas não acrescentaria nada |
| D-03 | No feedback confidencial, o aviso de réplica ao emissor (UC10-D02) é feito por `VinculoConfidencialService`, que lê o vínculo, registra a consulta na auditoria com ator "sistema" e chama `Notificador`, sem devolver o emissor ao módulo `feedback` | O ADR-10 (item 6) restringe a leitura do vínculo pelo usuário ao RH. Aqui nenhuma pessoa recebe a identidade, e a identidade não sai do componente confidencial. Exige o ajuste I-01 |
| D-04 | A criação de feedback confidencial e de resposta confidencial ou anônima é registrada na auditoria sem ator; no modo confidencial, o Avaliador fica ligado só ao convite respondido | Estende ao modo confidencial a regra do ADR-10 (item 5) e da UC14-D03. Com o ator na auditoria, a identidade estaria fora do vínculo, que é o único lugar previsto para ela (ADR-10, item 1) |
| D-05 | O lembrete de quem desativou aquele tipo de notificação é excluído na publicação, e não na criação | A preferência é lida no momento da publicação, então vale também a mudança feita depois do agendamento (RF-040). O lembrete não publicado não é registro oficial |
| D-06 | O lembrete da sessão é gravado no agendamento, como `Notificacao` com `agendada_para`, e não por uma rotina do módulo `feedback` que procura as sessões | O EOBD-08 já tem `agendada_para`. Uma só rotina de publicação (DSeq-06) atende a sessões, convites e prazos. Mudar a data ou cancelar a sessão (UC-11, extensão 9a) altera ou exclui o lembrete |
| D-07 | No modo anônimo, a transação do conteúdo vem antes da transação do convite. Se a segunda falhar, o serviço repete a marcação antes de confirmar ao Avaliador | Se a ordem fosse inversa, uma falha deixaria o convite respondido sem resposta, e a avaliação se perderia. A duplicidade por novo envio não pode ser detectada sem recriar o vínculo, e esse risco é aceito |
| D-08 | O vínculo confidencial é gravado antes da transação do feedback ou da resposta, na conexão do papel `app_confidencial` | São duas conexões (ADR-05). Se a transação principal falhar, o vínculo fica apontando para um registro inexistente e não revela nada; o contrário deixaria um registro confidencial sem vínculo |
| D-09 | O encerramento consolida os resultados na mesma requisição, sem rotina em segundo plano | Segue a UC15-D02 e a extensão 8a do UC-15, que desfaz o encerramento se a consolidação falhar. O volume previsto (500 colaboradores, DS-01) cabe na requisição |
| D-10 | A consulta à identidade confidencial entra pelo módulo `avaliacao`, que conhece o avaliado, e não pela API de privacidade | A recusa ao RH avaliado (RN-004) precisa do avaliado da resposta. Entrar por `avaliacao` usa a dependência que já existe (`avaliacao → privacidade`) e evita criar uma dependência `privacidade → avaliacao`, que fecharia um ciclo no DPac-02 |

**Tabela 5 – Inconsistências com outros artefatos.** Lista o que estes DSeq encontraram e o ajuste proposto a quem cuida do artefato.

| # | Inconsistência | Ajuste proposto | Artefato |
|---|---|---|---|
| I-01 | O DCmp-07 não declara `Notificador` como interface requerida de `privacidade`, mas o aviso de réplica no feedback confidencial (UC10-D02, D-03) e o aviso de resposta ocultada no modo confidencial (UC17-D01) precisam dela | Acrescentar `Notificador` às interfaces requeridas do DCmp-07, usada só por `VinculoConfidencialService` | DCmp-07 (#97) |
| I-02 | O diagrama do DCmp-03 tem a seta de `FeedbackService` para `Auditoria`, mas a tabela de interfaces não tem a linha correspondente | Acrescentar a linha `Requerida · Auditoria · AuditoriaService (privacidade)` | DCmp-03 (#97) |
| I-03 | O DCmp-04 descreve a interface requerida `DesenvolvimentoService` só como "cria indicadores e agenda check-ins", mas a consolidação lê os valores observados nos check-ins (UC-16, passo 2) | Acrescentar "e lê as medições dos indicadores do ciclo" ao contrato | DCmp-04 (#97) |
| I-04 | `TipoNotificacao` não tem os tipos de quatro avisos previstos nos casos de uso: pedido de feedback (UC-09), recusa do pedido (UC09-D01), réplica (UC10-D02) e resultados liberados (UC-15) | Acrescentar `SOLICITACAO_FEEDBACK`, `SOLICITACAO_RECUSADA`, `REPLICA_RECEBIDA` e `RESULTADOS_LIBERADOS` à enumeração e às restrições `CHECK` de `notificacao` e `preferencia_notificacao` | DDC-08 (#99), EOBD-08 (#102) |
| I-05 | O ADR-06 diz que as rotinas automáticas "encerram ciclos", mas o encerramento é feito por uma pessoa (UC15-D02) | Já registrada no DCdu e no UC-15. O DSeq-10 segue o UC-15 | ADR-06 (#80) |
| I-06 | A consulta à identidade confidencial pelo RH não tem caso de uso nem ação de tela | Já registrada na seção 2 da arquitetura (PC-02). Quando o caso de uso existir, a tela do DSeq-12 é ligada a ele | Casos de uso, DCmp-16 |
| I-07 | Risco residual: no modo anônimo, a trilha de auditoria registra a criação da resposta (sem ator) e o convite respondido (com ator) em instantes próximos, e a ordem e o horário dos registros podem ajudar a correlacioná-los | Avaliar se a criação da resposta anônima precisa ser registrada (a UC14-D03 exige só o registro do convite) ou se basta a data | ADR-10, ADR-12 (#80) |

---

## 18. Referências

- LARMAN, C. *Utilizando UML e Padrões: uma introdução à análise e ao projeto orientados a objetos e ao desenvolvimento iterativo*. 3. ed. Porto Alegre: Bookman, 2007. Cap. 15 (diagramas de interação).
- OMG. [Unified Modeling Language (UML), versão 2.5.1](https://www.omg.org/spec/UML/2.5.1). 2017. Diagramas de sequência.
- PLANTUML. [Guia de referência da linguagem](https://plantuml.com/guide).
- IETF. [RFC 9457](https://www.rfc-editor.org/rfc/rfc9457) – Problem Details for HTTP APIs. 2023.

**Fontes internas do projeto**

- [Guia de padrões da arquitetura](../../Padroes.md) (#79): Tabela 1 (faixa dos DSeq) e seção 4.
- [Decisões arquiteturais](../../Decisoes_Arquiteturais.md) (#80): ADR-03, ADR-05, ADR-06, ADR-08 a ADR-13.
- [DImp-01](../n1-contexto/DImp-01_Implantacao.md) (#87), [DCmp do back-end](DCmp_Backend.md) (#97), [DCmp do front-end](DCmp_Frontend.md) (#98) e [ECBD](DDC_Dicionarios_de_Classes.md) (#99).
- [EOBD](../n4-codigo/EOBD_Esquemas_Operacionais.md) (#102): tabelas `notificacao`, `caixa_saida_email` e `shedlock`.
- [Casos de uso completos](../../../modelagem/casos-de-uso/Casos_de_Uso_Completos.md): UC-06, UC-08 a UC-11, UC-13 a UC-16, UC-31.

**Uso de inteligência artificial**

- ANTHROPIC. Claude (modelo Claude Opus 5.5). Disponível em: https://claude.ai. Acesso em: 08 dez. 2026. Usado para redigir a primeira versão dos DSeq-01 a DSeq-12 e desta descrição a partir da issue #100, dos DCmp, do ECBD, do EOBD, dos casos de uso e das decisões arquiteturais. Questão: Apêndice II, Seção II.17 ([Apêndice II](../../../entrega/apendices/Apendice_II_Prompts_IA.md)).

A lista consolidada do projeto está em [Referências](../../../entrega/Referencias.md).

---

## 19. Histórico de revisões

| Versão | Data | Autor(a) | Alteração |
|---|---|---|---|
| 1.0 | 08/12/2026 | Davi Augusto Ferreira de Carvalho | Versão inicial dos DSeq-01 a DSeq-12 (issue #100) |
| 1.1 | 08/12/2026 | Davi Augusto Ferreira de Carvalho | Conferência da matriz da arquitetura (#106): `MembroFeedbackEquipe` e `TermoOfensivo` nomeados no DSeq-02 e `DisponibilidadeAgenda` no DSeq-05, para que toda classe do ECBD apareça em algum DSeq (item e); Tabela 3 atualizada |
