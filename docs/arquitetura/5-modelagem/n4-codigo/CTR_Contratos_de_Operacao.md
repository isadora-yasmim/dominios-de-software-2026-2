# Contratos de operação

**Projeto:** Sistema Web de Feedback e Gestão de Competências (Trilha) · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Versão:** 1.0 · **Data:** 08/12/2026 · **Issue:** #105 · **Autora:** Verônica Ribeiro Oliveira Palmeira · **Revisora:** Isadora Yasmim da Silva

| Item | Descrição |
|---|---|
| Tipo e natureza | Contratos de operação (Larman, cap. 11), documento textual e prescritivo (nível de código) |
| Propósito | Descrever, por pré-condições e pós-condições, o efeito de cada operação dos DSeq-31 a DSeq-33 sobre os objetos do domínio: o que é criado, alterado e associado, quais exceções a operação lança e com que status HTTP |
| Público-alvo | Equipe de desenvolvimento do backend, autora dos DSeq de operações e dos DCla (#103, #104), autores da matriz da arquitetura (#106) e Docente/PO |
| Uso no documento final | Seção 5 – N4 (Código) |
| Identificadores | `CTR-01` a `CTR-03` (faixa do guia de padrões, Tabela 1). `CTR-0n` corresponde ao `DSeq-3n` |

---

## Sumário

1. [Convenções](#1-convenções)
2. [Operações contratadas](#2-operações-contratadas)
3. [CTR-01 – Registrar feedback](#ctr-01--registrar-feedback)
4. [CTR-02 – Responder avaliação](#ctr-02--responder-avaliação)
5. [CTR-03 – Consolidar resultados do ciclo](#ctr-03--consolidar-resultados-do-ciclo)
6. [Verificação de consistência](#6-verificação-de-consistência)
7. [Decisões e inconsistências encontradas](#7-decisões-e-inconsistências-encontradas)
8. [Referências](#8-referências)
9. [Histórico de revisões](#9-histórico-de-revisões)

---

## 1. Convenções

- **Formato.** Cada contrato segue o modelo do guia de padrões ([`Template_Contrato.md`](../../templates/Template_Contrato.md)), que parte do formato do Larman (cap. 11): operação, referências cruzadas, pré-condições e pós-condições. Atende também aos campos pedidos na issue #105: nome e assinatura, responsabilidades, referências cruzadas (casos de uso, componentes e atributos de qualidade), pré-condições, pós-condições, exceções e notas técnicas.
- **Operação contratada.** O contrato descreve a operação da classe de serviço, a mesma que entra como mensagem encontrada no DSeq-3n, com a assinatura do DCla. O endpoint REST que a chama aparece nas referências cruzadas (D-01).
- **Pré-condições.** Descrevem o estado do sistema que a operação supõe antes de começar. Quando a operação confere uma pré-condição e recusa a chamada, a recusa está na tabela de exceções do contrato, com a mensagem do DSeq onde ela aparece (D-02).
- **Pós-condições.** Estão no passado e descrevem o estado depois de uma execução bem-sucedida, nas categorias do Larman: criação de instância, formação de associação, modificação de atributo e exclusão. Os efeitos em outros componentes (auditoria e aviso) aparecem em categorias próprias, como pede o modelo do guia de padrões. Os nomes de classes e atributos são os dos DCla; entre parênteses, a tabela do EOBD que guarda a associação, quando ela não é uma coluna da própria classe.
- **Nomes das instâncias.** As pós-condições usam os nomes dos participantes dos DSeq (`f`, `c`, `m`, `r`, `ciclo`) e dão nome às demais instâncias criadas (`v`, `vc`, `ra`, `n`, `rc`).
- **Exceções.** As classes são as do DCla-20 (`RegistroNaoEncontradoException`, `ConflitoException`, `RegraNegocioException`), convertidas pelo `ManipuladorErros` em *Problem Details* (RFC 9457) com o status do ADR-01 e do ADR-09. A sessão expirada é recusada pelo Spring Security com 401, antes de a operação começar.
- **Modos de identificação.** "Identificado", "confidencial" e "anônimo" são os valores de `ModoIdentificacao` (RN-004, ADR-10). Nos contratos, "modo não identificado" quer dizer confidencial ou anônimo.

---

## 2. Operações contratadas

**Tabela 1 – Operações dos CTR-01 a CTR-03.** Liga cada contrato à operação, ao diagrama de sequência, ao caso de uso e ao endpoint.

| Contrato | Operação | Classe · DCla | DSeq de operação | DSeq entre componentes | Caso de uso | Endpoint |
|---|---|---|---|---|---|---|
| CTR-01 | `registrarFeedback` | `FeedbackService` · DCla-05 | DSeq-31 | DSeq-02 | UC-08 | `POST /api/v1/feedbacks/{id}/envio` |
| CTR-02 | `responderAvaliacao` | `AvaliacaoService` · DCla-08 | DSeq-32 | DSeq-08, DSeq-09 | UC-14 | `POST /api/v1/convites/{id}/resposta` |
| CTR-03 | `consolidarResultadosCiclo` | `AvaliacaoService`, `ConsolidadorResultados` · DCla-08 | DSeq-33 | DSeq-10 | UC-16 | Sem endpoint próprio: chamada por `encerrarCiclo` (`POST /api/v1/ciclos/{id}/encerramento`) |

---

## CTR-01 – Registrar feedback

| Campo | Valor |
|---|---|
| Identificador | `CTR-01` |
| Título | Registrar feedback |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Definir o estado do sistema depois que o Emissor envia um feedback: o rascunho passa a enviado, com a versão 1, os fatos e as competências, a identidade do emissor guardada conforme o modo de identificação, a auditoria e o aviso ao receptor |
| Público-alvo | Equipe de desenvolvimento do backend |
| Autora | Verônica Ribeiro Oliveira Palmeira |
| Revisora | Isadora Yasmim da Silva |
| Referências | UC-08; RF-011, RF-012, RF-013, RF-021, RF-022, RF-048; RN-002, RN-003, RN-004; RNF-001, RNF-002, RNF-003, RNF-004, RNF-005, RNF-008, RNF-012, RNF-021, RNF-024; UC08-D01, UC08-D04, UC08-D05; M-09; ADR-01, ADR-05, ADR-06, ADR-08, ADR-09, ADR-10, ADR-11, ADR-12; DCmp-01, DCmp-03, DCmp-04, DCmp-07, DCmp-08; DCla-05, DCla-06, DCla-07, DCla-17, DCla-18, DCla-19, DCla-20; DSeq-02, DSeq-31 |
| Fonte | Este documento |
| Versão | 1.0 (08/12/2026) |

**Tabela 2 – Contrato CTR-01.**

| Seção | Conteúdo |
|---|---|
| Operação | `registrarFeedback(id : UUID, req : FeedbackRequest, ator : UsuarioAutenticado) : Feedback` – método de `FeedbackService` (DCla-05) |
| Responsabilidades | Conferir que o rascunho existe e é do ator; recalcular pela hierarquia a direção e o modo de identificação; no feedback formal, conferir o ciclo; vincular os fatos e as competências; apontar termos ofensivos sem bloquear o envio; gravar a versão 1 do conteúdo; no modo confidencial, guardar o emissor só no vínculo confidencial; marcar o feedback como enviado; registrar a criação na auditoria; avisar o receptor |
| Referências cruzadas | **Caso de uso:** UC-08, passos 8 a 12 do cenário principal e extensões 1a, 3a, 3b, 3e, 5a, 9a, 9b e 11a. **Diagramas:** DSeq-31 (operação), DSeq-02 (interação entre componentes, bloco "Envio"). **Componentes:** `feedback` (DCmp-03), `organizacao` (DCmp-01), `avaliacao` pela interface `ConsultaCiclo` (DCmp-04), `privacidade` (DCmp-07), `notificacao` (DCmp-08). **Atributos de qualidade:** confidencialidade e público mínimo (RNF-001, RNF-002, RNF-003), segurança (RNF-004), auditoria (RNF-005), tempo de resposta (RNF-008), alerta de termos ofensivos (RNF-024). **Endpoint:** `POST /api/v1/feedbacks/{id}/envio` (`FeedbackController.registrarFeedback`) |
| Pré-condições | Ver lista abaixo |
| Pós-condições | Ver lista abaixo |
| Exceções | Ver Tabela 3 |
| Notas técnicas | Ver lista abaixo |

**Pré-condições:**

1. O ator tem sessão válida (ADR-08).
2. Existe `f : Feedback` com `f.id = id`, `f.status = RASCUNHO` e `f.emissorId = ator.id`, gravado por `salvarRascunho` (DSeq-02).
3. O receptor informado em `req` (exatamente um entre `receptorColaboradorId` e `receptorEquipeId`) está cadastrado e ativo (UC-08, pré-condição 2).
4. Os fatos de `req.fatoIds` existem, e cada relato de colega já foi confirmado pelo emissor (`podeEmbasarFeedback()`, RF-012).
5. Se `req.modalidade = FORMAL`, o ciclo `req.cicloId` está aberto e o receptor é avaliado nele (UC-08, pré-condição 3; RF-022).

**Pós-condições:**

- **Criação de instância:**
  - uma instância `v` de `VersaoFeedback` foi criada com `numero = 1`, o conteúdo de `req.conteudo`, `criadaEm` = data e hora do envio e `criadaPor = ator.id` no modo identificado, ou `criadaPor = null` no modo não identificado (RN-003; ADR-10, item 1);
  - no modo confidencial, uma instância `vc` de `VinculoConfidencial` foi criada no esquema `confidencial`, com `origem = FEEDBACK`, `referenciaId = f.id` e `emissorCifrado` = `ator.id` cifrado com a chave `K_vinculo` (RNF-003; ADR-05, ADR-10, ADR-11);
  - uma instância `ra` de `RegistroAuditoria` foi criada com `acao = CRIACAO`, `entidade = "Feedback"`, `entidadeId = f.id` e `atorId = ator.id` no modo identificado, ou `atorId = null` quando `f.emissorOculto()` (RNF-005; ADR-12; D-04 do DSeq de operações);
  - uma instância `n` de `Notificacao` foi criada para cada receptor, com `tipo = FEEDBACK_RECEBIDO`, `entidade = "Feedback"`, `entidadeId = f.id` e `lida = false`, sem o conteúdo do feedback (UC08-D01). No feedback para equipe, foi criada uma por membro de `f.membrosEquipeIds`.
- **Formação de associação:**
  - `f` foi associado a `v` (`versoes`);
  - `f` foi associado a cada `Fato` de `req.fatoIds` (`fatos`, tabela `feedback_fato`) (RN-002, RF-011);
  - `f` foi associado às competências de `req.competenciaIds` (`competenciaIds`, tabela `feedback_competencia`) (RF-021);
  - no feedback formal, `f.cicloId` passou a ser `req.cicloId` (RF-022);
  - no feedback para equipe, `f.membrosEquipeIds` passou a conter os membros da equipe na data do feedback (tabela `membro_feedback_equipe`) (M-09);
  - se `req.solicitacaoId` foi informado, a `SolicitacaoFeedback` correspondente foi marcada como atendida para o emissor (`marcarAtendida`, UC-08 extensão 1a).
- **Modificação de atributo:**
  - `f.status` passou de `RASCUNHO` para `ENVIADO`, e `f.enviadoEm` passou a ser a data e hora do envio;
  - `f.direcao` e `f.modoIdentificacao` passaram a ser os calculados pela hierarquia e pela equipe do receptor, e não os enviados pela tela: `GESTOR_COLABORADOR` e `OUTRA_AREA` → `IDENTIFICADO`; `PARES` e `ASCENDENTE` → `CONFIDENCIAL` (RN-004, UC08-D04; D-01 do DSeq de operações);
  - `f.receptorColaboradorId` ou `f.receptorEquipeId`, `f.tipo`, `f.modalidade` e `f.dataFeedback` passaram a ser os de `req`, com `dataFeedback` não posterior à data do envio (UC08-D05);
  - no modo não identificado, `f.emissorId` passou a `null` (RN-004; ADR-10, item 1);
  - `f.visibilidade` continuou `PUBLICO_MINIMO` (RNF-001).
- **Quebra de associação ou exclusão:** nenhuma. O rascunho deixou de existir porque o próprio `f` passou a `ENVIADO` (UC-08, pós-condição 8); nenhum registro foi apagado.

**Tabela 3 – Exceções do CTR-01.** Status HTTP conforme ADR-01 (*Problem Details*, RFC 9457) e ADR-09. A coluna "DSeq-31" indica a mensagem do diagrama.

| Condição | Exceção | HTTP | DSeq-31 | Efeito |
|---|---|---|---|---|
| Sessão ausente ou expirada | Recusa do Spring Security | `401 Unauthorized` | – | Nenhuma alteração; o rascunho continua salvo (RNF-012) |
| Rascunho inexistente ou de outro emissor | `RegistroNaoEncontradoException` | `404 Not Found` | 5 | Nenhuma alteração; a resposta não confirma que o registro existe (ADR-09) |
| Feedback já enviado (`status ≠ RASCUNHO`) | `ConflitoException` | `409 Conflict` | 22 (nota) | Nenhuma alteração |
| Ciclo não aberto ou receptor não avaliado nele | `RegraNegocioException` | `422 Unprocessable Content` | 13 | Nenhuma alteração |
| Relato de colega ainda não confirmado (UC-08, extensão 5a) | `ConflitoException` | `409 Conflict` | 17 | Nenhuma alteração |
| Falta fato, receptor, data, tipo ou modalidade, ou a data está no futuro (UC-08, extensões 9a e 3e) | `RegraNegocioException` | `422 Unprocessable Content` | 22 (nota) | Nenhuma alteração; a tela aponta cada campo com problema (RNF-021) |
| Falha ao gravar (UC-08, extensão 11a) | Exceção de persistência, convertida pelo `ManipuladorErros` | `500 Internal Server Error` | – | A transação é desfeita e o rascunho continua salvo. No modo confidencial, o vínculo gravado antes da transação permanece (D-02 do DSeq de operações; ver I-02) |

**Notas técnicas:**

1. **Transações.** `enviar`, `save`, o registro de auditoria e os avisos ficam numa única transação `@Transactional` no esquema `trilha`, inclusive a eventual linha da caixa de saída de e-mails (ADR-06). O vínculo confidencial é gravado antes, por outra conexão, com o papel `app_confidencial` (ADR-05), e por isso fica fora dessa transação.
2. **Ordem das verificações.** O escopo (404) é conferido antes de qualquer regra, para não revelar dados de um rascunho alheio. As regras de RN-002 ficam em `Feedback.enviar`, como restrições da entidade (DCla-06), para valerem em qualquer caminho de envio.
3. **Termos ofensivos.** `verificarTermosOfensivos` devolve alertas que vão em `FeedbackResponse.alertasTermoOfensivo`. Os alertas não alteram estado nem bloqueiam o envio (RNF-024).
4. **Saída.** A operação devolve `f`. O controlador monta o `FeedbackResponse` com o emissor só no modo identificado.
5. **Visibilidade dos fatos.** Os fatos vinculados passam a seguir a visibilidade do feedback pela associação `fatos` (UC-08, pós-condição 3); nenhum atributo de `Fato` muda.
6. **Desempenho.** O envio é confirmado em até 2 s no percentil 95 (RNF-008, DS-02). A operação faz uma leitura por fato e duas consultas de hierarquia, sem laço sobre dados de outros colaboradores.

---

## CTR-02 – Responder avaliação

| Campo | Valor |
|---|---|
| Identificador | `CTR-02` |
| Título | Responder avaliação |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Definir o estado do sistema depois que o Avaliador envia uma avaliação: a resposta gravada conforme o modo de identificação da modalidade, o convite marcado como respondido em registro separado e o rascunho apagado, sem dado que ligue a resposta ao Avaliador nos modos não identificados |
| Público-alvo | Equipe de desenvolvimento do backend |
| Autora | Verônica Ribeiro Oliveira Palmeira |
| Revisora | Isadora Yasmim da Silva |
| Referências | UC-14; RF-009, RF-019, RF-027, RF-029; RN-004, RN-005; RNF-003, RNF-005, RNF-009, RNF-012, RNF-021; UC14-D02, UC14-D03; DS-12; M-04; ADR-01, ADR-05, ADR-08, ADR-09, ADR-10, ADR-11, ADR-12; DCmp-02, DCmp-04, DCmp-07; DCla-03, DCla-08, DCla-09, DCla-10, DCla-17, DCla-19, DCla-20; DSeq-08, DSeq-09, DSeq-32 |
| Fonte | Este documento |
| Versão | 1.0 (08/12/2026) |

**Tabela 4 – Contrato CTR-02.**

| Seção | Conteúdo |
|---|---|
| Operação | `responderAvaliacao(conviteId : UUID, req : RespostaRequest, ator : UsuarioAutenticado) : void` – método de `AvaliacaoService` (DCla-08) |
| Responsabilidades | Conferir que o convite é do ator, está pendente e dentro do prazo; descobrir o modo de identificação pela modalidade; conferir as respostas com o questionário; criar a resposta e os itens sem o avaliador nos modos não identificados; no modo confidencial, guardar o avaliador só no vínculo; gravar o conteúdo e a marcação do convite em transações separadas; registrar as duas ações na auditoria sem ligá-las |
| Referências cruzadas | **Caso de uso:** UC-14, passos 8 a 12 do cenário principal e extensões 3a, 4b, 9a e 11a. **Diagramas:** DSeq-32 (operação), DSeq-08 (modos identificado e confidencial) e DSeq-09 (modo anônimo). **Componentes:** `avaliacao` (DCmp-04), `competencias` (DCmp-02), `privacidade` (DCmp-07). **Atributos de qualidade:** confidencialidade e anonimato (RNF-003, DS-12), auditoria (RNF-005), desempenho no pico do ciclo (RNF-009), rascunho automático (RNF-012). **Endpoint:** `POST /api/v1/convites/{id}/resposta` (`AvaliacaoController.responder`) |
| Pré-condições | Ver lista abaixo |
| Pós-condições | Ver lista abaixo |
| Exceções | Ver Tabela 5 |
| Notas técnicas | Ver lista abaixo |

**Pré-condições:**

1. O ator tem sessão válida (ADR-08).
2. Existe `c : ConviteAvaliacao` com `c.id = conviteId` e `c.avaliadorId = ator.id` (RF-027).
3. `c.status = PENDENTE` e a data atual não passa de `c.prazo` (`c.podeResponder(hoje)`).
4. `c` está associado a `m : ModalidadeCiclo`, que tem questionário, modo de identificação e mínimo de respondentes definidos (UC-14, pré-condição 2). Como `encerrarCiclo` expira os convites pendentes, o ciclo de `c` está aberto (D-09 do DSeq de operações).
5. `req.itens` responde a todas as perguntas obrigatórias do questionário de `m`, com valor do tipo de resposta de cada pergunta (RF-009).

**Pós-condições:**

- **Criação de instância:**
  - uma instância `r` de `RespostaAvaliacao` foi criada com `avaliadoId = c.avaliadoId`, `dataEnvio` = data do envio, sem horário, `ocultaPeloRh = false` e `avaliadorId = ator.id` no modo identificado, ou `avaliadorId = null` nos modos confidencial e anônimo (RN-004; ADR-10, itens 1 e 2);
  - para cada item de `req.itens`, uma instância de `ItemResposta` foi criada com `perguntaId` e o valor no atributo do tipo da pergunta (`valorNumerico`, `atingido` ou `valorTexto`) (RF-009);
  - no modo confidencial (`m.exigeVinculo()`), uma instância `vc` de `VinculoConfidencial` foi criada no esquema `confidencial`, com `origem = RESPOSTA`, `referenciaId = r.id` e `emissorCifrado` = `ator.id` cifrado com `K_vinculo` (RNF-003; ADR-05, ADR-11);
  - uma instância `ra1` de `RegistroAuditoria` foi criada com `acao = CRIACAO`, `entidade = "RespostaAvaliacao"`, `entidadeId = r.id` e `atorId = ator.id` só no modo identificado; nos demais, `atorId = null` (UC14-D03; D-04 do DSeq de operações);
  - uma instância `ra2` de `RegistroAuditoria` foi criada com `acao = ALTERACAO`, `entidade = "ConviteAvaliacao"`, `entidadeId = c.id` e `atorId = ator.id`, sem o identificador de `r` (ADR-10, item 5).
- **Formação de associação:**
  - `r` foi associada a `m` (`modalidadeCiclo`);
  - `r` foi associada aos seus itens (`itens`, composição);
  - nenhuma associação foi formada entre `c` e `r` (M-04, DS-12).
- **Modificação de atributo:**
  - `c.status` passou de `PENDENTE` para `RESPONDIDO` (RF-029);
  - `c.rascunhoCifrado` passou a `null`, ou seja, o rascunho foi apagado (UC-14, pós-condição 3).
- **Quebra de associação ou exclusão:** nenhuma, além do rascunho cifrado, que é um atributo de `c`.

**Tabela 5 – Exceções do CTR-02.** Status HTTP conforme ADR-01 e ADR-09. A coluna "DSeq-32" indica a mensagem do diagrama.

| Condição | Exceção | HTTP | DSeq-32 | Efeito |
|---|---|---|---|---|
| Sessão ausente ou expirada | Recusa do Spring Security | `401 Unauthorized` | – | Nenhuma alteração; o rascunho continua salvo (RNF-012) |
| Convite inexistente ou de outro avaliador | `RegistroNaoEncontradoException` | `404 Not Found` | 4 | Nenhuma alteração; a resposta não confirma que o convite existe (ADR-09) |
| Convite já respondido | `ConflitoException` | `409 Conflict` | 7 | Nenhuma alteração |
| Prazo vencido ou convite expirado (UC-14, extensão 3a) | `RegraNegocioException` | `422 Unprocessable Content` | 8 | Nenhuma alteração; o convite fica como não respondido (RF-029) |
| Resposta obrigatória em branco ou valor fora do tipo da pergunta (UC-14, extensão 9a) | `RegraNegocioException` | `422 Unprocessable Content` | nota após 14 | Nenhuma alteração; a tela aponta cada pergunta com problema (RNF-021) |
| Falha na transação 1, do conteúdo (UC-14, extensão 11a) | Exceção de persistência, convertida pelo `ManipuladorErros` | `500 Internal Server Error` | – | Nada é gravado no esquema `trilha`; o convite continua pendente e o rascunho, salvo. No modo confidencial, o vínculo gravado antes aponta para um `r.id` que não existe e não revela nada (D-02 do DSeq de operações) |
| Falha na transação 2, do convite | – | – | nota após 22 | A transação 2 é repetida antes de responder ao Avaliador (D-03 do DSeq de operações); a resposta da transação 1 continua gravada |

**Notas técnicas:**

1. **Duas transações.** O método não tem `@Transactional`: as duas transações usam `TransactionTemplate`, porque a anotação no método as uniria numa só (D-03 do DSeq de operações). A ordem, primeiro o conteúdo e depois o convite, evita perder uma avaliação já respondida; o risco de uma segunda resposta, se a repetição da transação 2 também falhar, foi aceito na D-07 dos DSeq entre componentes (#100).
2. **Modo de identificação.** Vem da modalidade, e não da requisição: identificado quando `not m.ehAnonima() and not m.exigeVinculo()`. Assim, o cliente não consegue enviar como identificada uma resposta de modalidade anônima, nem o contrário.
3. **Anonimato na auditoria.** `ra1` e `ra2` não têm dado comum além do horário de gravação. O risco residual de correlação pelo horário, no modo anônimo, está registrado na I-07 dos DSeq entre componentes (#100).
4. **Termos ofensivos.** O UC-14 (extensão 9b) prevê o alerta em texto livre, mas o `AvaliacaoService` ainda não tem a operação (I-03 do DSeq de operações). Quando ela existir, o alerta volta na resposta e não altera estado, como no CTR-01.
5. **Fora do contrato.** A edição de resposta enviada (UC-14, extensão 12a) e o salvamento do rascunho (`salvarRascunhoResposta`) são outras operações do `AvaliacaoService`.

---

## CTR-03 – Consolidar resultados do ciclo

| Campo | Valor |
|---|---|
| Identificador | `CTR-03` |
| Título | Consolidar resultados do ciclo |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Definir o estado do sistema depois da consolidação no encerramento do ciclo: os resultados por avaliado, modalidade, competência e indicador, com os pesos e o mínimo de respondentes aplicados, sem alterar as respostas e sem ler o vínculo confidencial |
| Público-alvo | Equipe de desenvolvimento do backend |
| Autora | Verônica Ribeiro Oliveira Palmeira |
| Revisora | Isadora Yasmim da Silva |
| Referências | UC-15, UC-16; RF-010, RF-023, RF-032, RF-033; RN-003, RN-005, RN-008, RN-010; RNF-007, RNF-008, RNF-009; UC16-D01, UC16-D02, UC16-D03; M-08; ADR-01, ADR-09, ADR-10; DCmp-01, DCmp-02, DCmp-04, DCmp-05; DCla-01, DCla-03, DCla-08, DCla-09, DCla-10, DCla-11, DCla-20; DSeq-10, DSeq-33 |
| Fonte | Este documento |
| Versão | 1.0 (08/12/2026) |

**Tabela 6 – Contrato CTR-03.**

| Seção | Conteúdo |
|---|---|
| Operação | `consolidarResultadosCiclo(cicloId : UUID) : List<ResultadoConsolidado>` – método de `AvaliacaoService`, que delega o cálculo a `ConsolidadorResultados.consolidar` (DCla-08) |
| Responsabilidades | Conferir que o ciclo existe e já foi encerrado; reunir as respostas e o questionário de cada modalidade, as medições dos indicadores e o mínimo de respondentes da organização; calcular o valor de cada competência e indicador com os pesos; aplicar o mínimo de respondentes, agrupando ou omitindo valores; gravar os resultados de uma vez |
| Referências cruzadas | **Casos de uso:** UC-16, passos 1 a 7 e extensões 3a, 6a e \*a; UC-15, passo 7 e extensão 8a. **Diagramas:** DSeq-33 (operação), DSeq-10 (encerrar e consolidar). **Componentes:** `avaliacao` (DCmp-04), `competencias` (DCmp-02), `desenvolvimento` (DCmp-05), `organizacao` (DCmp-01). **Atributos de qualidade:** transparência do cálculo (RNF-007), desempenho com 500 colaboradores (RNF-008, RNF-009), mínimo de respondentes como proteção do anonimato (RN-005). **Endpoint:** nenhum próprio; é chamada por `encerrarCiclo` (`POST /api/v1/ciclos/{id}/encerramento`) |
| Pré-condições | Ver lista abaixo |
| Pós-condições | Ver lista abaixo |
| Exceções | Ver Tabela 7 |
| Notas técnicas | Ver lista abaixo |

**Pré-condições:**

1. A operação é chamada por `encerrarCiclo`, na mesma transação, depois de `ciclo.encerrar()`. O ator de `encerrarCiclo` já foi autorizado como Gestor ou RH com o ciclo no seu escopo (UC-15; ADR-09); por isso a operação não recebe `ator`.
2. Existe `ciclo : CicloAvaliacao` com `ciclo.id = cicloId` e `ciclo.status = ENCERRADO` (UC-16, pré-condição 1).
3. Cada `ModalidadeCiclo` do ciclo tem questionário, peso e `minRespondentes ≥ 3`, e a `ConfiguracaoOrganizacao` tem `minRespondentes ≥ 3` (UC-16, pré-condição 2; RN-005, RN-010).
4. Ainda não existe `ResultadoConsolidado` do ciclo: a consolidação acontece uma única vez, no encerramento (ver I-03).

**Pós-condições:**

- **Criação de instância:**
  - para cada avaliado, cada modalidade e cada competência ou indicador com respostas ou medições, uma instância `rc` de `ResultadoConsolidado` foi criada com `avaliadoId`, `modalidade`, exatamente um entre `competenciaId` e `indicadorId`, `valor` = média ponderada pelos pesos da modalidade e das perguntas, `numRespostas` e `calculadoEm` = data e hora do cálculo (RF-010, RF-032, RNF-007; M-08);
  - nas modalidades confidenciais e anônimas com `numRespostas < m.minRespondentes`, não foi criada linha da modalidade: os valores foram somados numa linha com `modalidade = AGREGADO` do mesmo avaliado e da mesma competência ou indicador (RN-005; UC16-D01);
  - a linha `AGREGADO` com menos respostas que o `minRespondentes` da organização não foi criada (UC-16, extensão 3a);
  - não foi criada linha para indicador sem medição no ciclo (I-02 do DSeq de operações).
- **Formação de associação:** cada `rc` foi associado a `ciclo` (`ciclo`).
- **Modificação de atributo:** nenhuma. As respostas, os itens e os convites não foram alterados (RN-003); a mudança de `ciclo.status` para `ENCERRADO` é de `encerrar()`, antes desta operação.
- **Quebra de associação ou exclusão:** nenhuma.

**Tabela 7 – Exceções do CTR-03.** Status HTTP conforme ADR-01 e ADR-09. Como a operação roda dentro de `encerrarCiclo`, qualquer exceção desfaz também o encerramento.

| Condição | Exceção | HTTP | DSeq-33 | Efeito |
|---|---|---|---|---|
| Ciclo inexistente | `RegistroNaoEncontradoException` | `404 Not Found` | 4 | Nenhuma alteração |
| Ciclo ainda aberto (`encerrar()` não foi chamado) | `ConflitoException` | `409 Conflict` | 7 | Nenhuma alteração |
| Falha ao gravar os resultados (UC-16, extensão 6a) | Exceção de persistência, convertida pelo `ManipuladorErros` | `500 Internal Server Error` | 20 | Nenhum resultado parcial é gravado; o encerramento é desfeito e o ciclo continua aberto (UC-15, extensão 8a) |

**Notas técnicas:**

1. **Cálculo sem acesso a banco.** `ConsolidadorResultados` recebe tudo por parâmetro (`ciclo`, respostas, questionários, medições e mínimo) e devolve as linhas sem gravar nada (D-05 do DSeq de operações). O cálculo pode ser testado sem banco, e a gravação fica num único `saveAll`.
2. **Respostas usadas.** Entram todas as respostas das modalidades do ciclo, inclusive as ocultadas pelo RH (UC16-D02). Texto livre não entra no valor (UC16-D03).
3. **Confidencialidade.** A operação não lê o vínculo confidencial (ADR-10) e trabalha só com o conteúdo das respostas, que nos modos não identificados já não tem o avaliador. O avaliado passa a ver só os `ResultadoConsolidado` (ADR-10, item 7), depois da liberação (DSeq-11).
4. **Mínimos.** Cada modalidade usa o seu `minRespondentes`; a linha `AGREGADO` usa o da organização, porque junta modalidades com mínimos que podem ser diferentes (D-06 do DSeq de operações).
5. **Pesos e comparação.** Os pesos e a comparação entre autoavaliação e demais avaliadores (RF-033) não são gravados em `ResultadoConsolidado`: os pesos ficam em `ModalidadeCiclo` e nas perguntas, que não mudam depois do planejamento, e a comparação é calculada na leitura por `resultadoDoAvaliado` (D-07 do DSeq de operações; ver I-04).
6. **Saída.** A lista devolvida alimenta o resumo do encerramento (UC-16, passo 7), inclusive com as linhas omitidas e os indicadores sem valor.

---

## 6. Verificação de consistência

**Tabela 8 – Itens do checklist do Apêndice 2 do enunciado que envolvem os contratos.**

| Item | Situação |
|---|---|
| Toda operação do DCla aparece em DSeq e tem contrato | As três operações escolhidas na #104 (`registrarFeedback`, `responderAvaliacao` e `consolidarResultadosCiclo`) têm contrato. As demais operações dos DCla aparecem nos DSeq entre componentes (#100, #101) e não têm contrato, pois a #105 pede três exemplos |
| Pós-condições ↔ DSeq de operações | Cada pós-condição corresponde a uma mensagem do DSeq-3n ou à Tabela 5 do [DSeq de operações](DSeq_Operacoes_de_Classe.md), exceto as três do CTR-01 que o DSeq-31 não mostra (I-01) |
| Pós-condições ↔ casos de uso | As garantias de sucesso dos UC-08, UC-14 e UC-16 estão cobertas, exceto as pós-condições 3 e 4 do UC-16, tratadas por decisão do DSeq de operações (I-04) |
| Classes e atributos ↔ DCla e EOBD | Todos os nomes de classe, atributo e operação são dos DCla-05 a DCla-11 e DCla-17 a DCla-20; as tabelas citadas são do EOBD-03 |
| Exceções ↔ ADR-01 e ADR-09 | As exceções usam as classes do DCla-20 e os status do ADR-09; o 404 também cobre o registro fora do escopo |

---

## 7. Decisões e inconsistências encontradas

**Tabela 9 – Decisões tomadas nos CTR-01 a CTR-03.**

| # | Decisão | Justificativa |
|---|---|---|
| D-01 | O contrato é da operação do serviço, e não do endpoint REST | É a mesma operação que entra no DSeq-3n (D-08 do DSeq de operações) e tem a assinatura do DCla. O endpoint fica nas referências cruzadas, para a ligação com os DSeq entre componentes |
| D-02 | As pré-condições incluem o que a própria operação confere, e a tabela de exceções mostra o que acontece quando cada uma falha | No Larman, a pré-condição é uma suposição sobre o estado. Como a API é pública, a operação não pode confiar nessa suposição e confere o estado; manter a pré-condição e a exceção lado a lado mostra as duas coisas sem repetir texto |
| D-03 | Auditoria e avisos aparecem como criação de instância (`RegistroAuditoria`, `Notificacao`), e não como efeito à parte | São objetos do domínio dos módulos `privacidade` e `notificacao` (DCla-17, DCla-18), criados na mesma transação; descrevê-los como instâncias deixa claro o que o teste da operação deve conferir |
| D-04 | O CTR-03 não exige `ator` nem perfil | A operação só é chamada por `encerrarCiclo`, que já autorizou o ator (UC-15, ADR-09); repetir a verificação exigiria passar o ator só para isso |

**Tabela 10 – Inconsistências com outros artefatos.**

| # | Inconsistência | Ajuste proposto | Artefato |
|---|---|---|---|
| I-01 | O DSeq-31 não mostra três efeitos do envio que o UC-08 e o DSeq-02 exigem: a associação com as competências (`competenciaIds`, RF-021), a lista de membros da equipe na data (`membrosEquipeIds`, M-09) e a marcação da solicitação atendida (`SolicitacaoFeedback.marcarAtendida`, UC-08 extensão 1a) | Acrescentar ao DSeq-31 uma nota sobre `competenciaIds` e `membrosEquipeIds` e a chamada a `marcarAtendida` quando `req.solicitacaoId` vier preenchido. O CTR-01 já inclui os três efeitos | DSeq-31 (#104) |
| I-02 | No feedback confidencial, o vínculo usa `referenciaId = f.id`, que é o identificador do rascunho e não muda. Se a transação principal falhar e o Emissor reenviar, `gravarVinculo` tenta gravar de novo o par `{origem, referenciaId}`, que é único (DCla-17), e o reenvio falha | Tornar `gravarVinculo` idempotente: se já existe vínculo da mesma origem e referência com o mesmo emissor, não grava de novo. Na resposta de avaliação isso não ocorre, porque cada tentativa cria um `r.id` novo | DCla-17 (#103), DSeq-31 (#104) |
| I-03 | O DSeq-33 só confere `ciclo.estaAberto()`. Um ciclo `PLANEJADO` ou `RESULTADOS_LIBERADOS` também não está aberto, e uma chamada nesses estados geraria resultados sem encerramento ou em duplicidade | Conferir `ciclo.status = ENCERRADO` e lançar `ConflitoException` (409) nos demais estados. O CTR-03 já tem isso como pré-condição | DSeq-33 (#104) |
| I-04 | As pós-condições 3 e 4 do UC-16 dizem que a comparação entre autoavaliação e demais e os pesos usados "ficaram registrados" com o resultado, mas a D-07 do DSeq de operações decidiu não gravá-los em `ResultadoConsolidado` | Ajustar o texto do UC-16: a comparação é calculada na leitura e os pesos ficam no ciclo e no questionário, que não mudam depois do planejamento | UC-16 (#93) |

---

## 8. Referências

- LARMAN, C. *Utilizando UML e Padrões: uma introdução à análise e ao projeto orientados a objetos e ao desenvolvimento iterativo*. 3. ed. Porto Alegre: Bookman, 2007. Cap. 11 (contratos de operação), formato dos contratos e categorias das pós-condições.
- IETF. [RFC 9457](https://www.rfc-editor.org/rfc/rfc9457) – Problem Details for HTTP APIs. 2023. Formato das respostas de erro das exceções.

**Fontes internas do projeto**

- [Guia de padrões](../../Padroes.md) (#79) e [modelo de contrato](../../templates/Template_Contrato.md).
- [Decisões arquiteturais](../../Decisoes_Arquiteturais.md) (#80): ADR-01, ADR-05, ADR-06, ADR-08 a ADR-12.
- [Diagramas de classes do backend](DCla_Backend.md) (#103): DCla-01, DCla-03, DCla-05 a DCla-11, DCla-17 a DCla-20.
- [DSeq de operações de classe](DSeq_Operacoes_de_Classe.md) (#104): DSeq-31 a DSeq-33, Tabela 5 (insumos para os contratos), decisões D-01 a D-09 e inconsistências I-02 e I-03.
- [DSeq entre componentes, parte 1](../n3-componentes/DSeq_Componentes_Parte_1.md) (#100): DSeq-02, DSeq-08 a DSeq-10; decisão D-07 e inconsistência I-07.
- [Esquemas operacionais de banco de dados](EOBD_Esquemas_Operacionais.md) (#102): EOBD-03 e EOBD-04.
- Casos de uso completos [UC-08](../../../modelagem/casos-de-uso/completos/UC-08_Registrar_Feedback.md), [UC-14](../../../modelagem/casos-de-uso/completos/UC-14_Responder_Avaliacao.md), [UC-15](../../../modelagem/casos-de-uso/completos/UC-15_Acompanhar_e_Encerrar_Ciclo.md) e [UC-16](../../../modelagem/casos-de-uso/completos/UC-16_Consolidar_Resultados_do_Ciclo.md).

**Uso de inteligência artificial**

- ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para redigir a primeira versão dos contratos CTR-01 a CTR-03 a partir da issue #105, dos DSeq-31 a DSeq-33 (#104), dos DCla (#103), dos casos de uso UC-08, UC-14 e UC-16 e das decisões arquiteturais, e para revisar os PRs #140, #141 e #143. Questão: Apêndice II, Seção II.20 ([Apêndice II](../../../entrega/apendices/Apendice_II_Prompts_IA.md)).

A lista consolidada do projeto está em [Referências](../../../entrega/Referencias.md).

---

## 9. Histórico de revisões

| Versão | Data | Autor(a) | Alteração |
|---|---|---|---|
| 1.0 | 08/12/2026 | Verônica Ribeiro Oliveira Palmeira | Versão inicial: CTR-01 a CTR-03 (issue #105) |
