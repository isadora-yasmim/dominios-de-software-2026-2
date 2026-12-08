# Diagramas de sequência de operações de classe

**Projeto:** Sistema Web de Feedback e Gestão de Competências (Trilha) · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Versão:** 1.1 · **Data:** 08/12/2026 · **Issue:** #104 · **Autora:** Isadora Yasmim da Silva · **Revisora:** Verônica Ribeiro Oliveira Palmeira

| Item | Descrição |
|---|---|
| Tipo e natureza | Diagramas UML 2.5 de sequência de operações de classe, descritivos (nível de código) |
| Propósito | Mostrar, para três operações com muita regra de negócio, as mensagens entre as classes do próprio componente (DCla) e as chamadas a outros componentes, com as exceções e os status HTTP, como base dos contratos CTR-01 a CTR-03 (#105) |
| Público-alvo | Equipe de desenvolvimento (backend), autora dos contratos (#105), autores da matriz da arquitetura (#106) e Docente/PO |
| Uso no documento final | Seção 5 – N4 (Código) |
| Identificadores | `DSeq-31` a `DSeq-33` (faixa do guia de padrões, Tabela 1). `DSeq-3n` corresponde ao `CTR-0n` |

---

## Sumário

1. [Convenções](#1-convenções)
2. [Operações escolhidas](#2-operações-escolhidas)
3. [DSeq-31 – Registrar feedback](#dseq-31--registrar-feedback)
4. [DSeq-32 – Responder avaliação](#dseq-32--responder-avaliação)
5. [DSeq-33 – Consolidar resultados do ciclo](#dseq-33--consolidar-resultados-do-ciclo)
6. [Insumos para os contratos](#6-insumos-para-os-contratos)
7. [Verificação de consistência](#7-verificação-de-consistência)
8. [Decisões e inconsistências encontradas](#8-decisões-e-inconsistências-encontradas)
9. [Referências](#9-referências)
10. [Histórico de revisões](#10-histórico-de-revisões)

---

## 1. Convenções

- **Diferença para os DSeq entre componentes.** Os DSeq-01 a DSeq-29 (N3, #100 e #101) mostram a interação inteira, da tela ao banco, entre componentes. Os DSeq-31 a DSeq-33 (N4) começam na operação de uma classe de serviço e mostram como ela é implementada pelas classes do componente.
- **Participantes.** São instâncias das classes dos DCla (`:Classe`, ou `nome : Classe` quando o objeto é citado em outras mensagens). A primeira caixa reúne as classes do próprio componente; a segunda, os serviços de outros componentes, com o DCla onde estão detalhados. Quando um serviço é chamado por uma interface de `compartilhado` (DCla-19), o nome da interface aparece entre « ». Cada diagrama tem 9 participantes (7 ± 2).
- **Entrada e saída.** A operação chega por uma mensagem encontrada (`[->`), vinda do controlador (`FeedbackController`, `AvaliacaoController`) ou, no DSeq-33, de `encerrarCiclo`. Uma nota diz qual endpoint REST chama a operação. Retornos e exceções voltam por `[<--`; o `ManipuladorErros` (DCla-20) converte a exceção em *Problem Details* com o status HTTP.
- **Mensagens.** Toda mensagem é uma operação do DCla: operação própria da classe, operação herdada de `JpaRepository` (`findById`, `findAllById`, `save`, `saveAll`) ou construtor (`new`). Cálculos sem operação no DCla ficam em nota.
- **Restrições.** As notas sobre uma entidade trazem as restrições do DCla, entre `{ }`, com o requisito de origem.
- **Transações.** Um quadro `group transação` marca o que é gravado de uma vez no esquema `trilha`. `VinculoConfidencialService` usa outra conexão, com o papel `app_confidencial` (ADR-05), e por isso fica fora do quadro.

---

## 2. Operações escolhidas

A issue sugere cinco operações. Foram escolhidas as três primeiras, que concentram as regras de anonimato e de confidencialidade (ADR-10), as regras de validação do feedback (RN-002, RN-004) e o mínimo de respondentes (RN-005). As alternativas `criarPlanoAcao` (UC-19) e `solicitarDireitoTitular` (UC-25) aparecem nos DSeq entre componentes da parte 2 (#101).

**Tabela 1 – Operações dos DSeq-31 a DSeq-33.** Liga cada diagrama à operação, ao caso de uso e ao contrato.

| DSeq | Operação | Classe · DCla | Caso de uso | DSeq entre componentes | Contrato |
|---|---|---|---|---|---|
| DSeq-31 | `registrarFeedback(id : UUID, req : FeedbackRequest, ator : UsuarioAutenticado) : Feedback` | `FeedbackService` · DCla-05 (domínio no DCla-06) | UC-08 | DSeq-02 | CTR-01 |
| DSeq-32 | `responderAvaliacao(conviteId : UUID, req : RespostaRequest, ator : UsuarioAutenticado) : void` | `AvaliacaoService` · DCla-08 (domínio nos DCla-09 e DCla-10) | UC-14 | DSeq-08, DSeq-09 | CTR-02 |
| DSeq-33 | `consolidarResultadosCiclo(cicloId : UUID) : List<ResultadoConsolidado>` | `AvaliacaoService`, `ConsolidadorResultados` · DCla-08 (domínio nos DCla-09 e DCla-10) | UC-16 | DSeq-10 | CTR-03 |

---

## DSeq-31 – Registrar feedback

| Campo | Valor |
|---|---|
| Identificador | `DSeq-31` |
| Título | Registrar feedback |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar como `FeedbackService.registrarFeedback` valida o rascunho, recalcula a direção e o modo de identificação, vincula os fatos e grava o feedback enviado sem o emissor nos modos não identificados |
| Público-alvo | Equipe de desenvolvimento e autora do CTR-01 |
| Autora | Isadora Yasmim da Silva |
| Revisora | Verônica Ribeiro Oliveira Palmeira |
| Referências | UC-08; RF-011, RF-012, RF-013, RF-021, RF-022, RF-048; RN-002, RN-003, RN-004; RNF-001, RNF-003, RNF-005, RNF-024; UC08-D01, UC08-D04, UC08-D05; ADR-05, ADR-06, ADR-09, ADR-10, ADR-11; DCla-01, DCla-05, DCla-06, DCla-08, DCla-17, DCla-18, DCla-19, DCla-20; DSeq-02; CTR-01 |
| Fonte | [`DSeq-31_Registrar_Feedback.puml`](DSeq-31_Registrar_Feedback.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 1 – Registrar feedback (DSeq-31).**

![DSeq-31 – Registrar feedback](img/DSeq-31_Registrar_Feedback.png)

Fonte: elaborado pelo grupo (2026), com base no UC-08, nos DCla-05 e DCla-06 e no ADR-10.

### Descrição

A operação recebe o identificador do rascunho e o conteúdo final do formulário (DSeq-02, passo de envio). `verificarEscopo` recusa com 404 o rascunho inexistente ou de outro emissor, sem revelar se ele existe (ADR-09). A direção é recalculada com `OrganizacaoService` (gestor direto nos dois sentidos e equipe do receptor), e não aceita a que a tela enviou, porque é a direção que define o modo de identificação (RN-004, UC08-D04); confiar na tela permitiria a um gestor enviar como confidencial (D-01). No feedback formal, `validarCicloFormal` (interface `ConsultaCiclo`) confere que o ciclo está aberto e que o receptor é avaliado nele.

Cada fato é vinculado por `Feedback.vincularFato`, que exige `podeEmbasarFeedback()`: um relato de colega só embasa o feedback depois de confirmado pelo emissor (RF-012). Os termos ofensivos geram alertas que voltam na resposta, sem bloquear o envio (RNF-024). `editar` grava o conteúdo com `autorId` nulo nos modos não identificados. No modo confidencial, o vínculo é gravado antes da transação principal (D-02). Dentro da transação, `enviar` aplica as restrições do DCla-06 (status, RN-002, data não futura e emissor oculto), o feedback é salvo, a criação vai para a auditoria sem ator quando o emissor é oculto (D-04) e cada receptor recebe o aviso `FEEDBACK_RECEBIDO`, sem conteúdo (UC08-D01). No feedback para equipe, há um aviso por membro em `membrosEquipeIds` (M-09).

**Tabela 2 – Exceções do DSeq-31.**

| Situação | Exceção | HTTP | Mensagem |
|---|---|---|---|
| Rascunho inexistente ou de outro emissor | `RegistroNaoEncontradoException` | 404 | 5 |
| Ciclo não aberto ou receptor não avaliado no ciclo | `RegraNegocioException` | 422 | 13 |
| Relato de colega não confirmado | `ConflitoException` | 409 | 17 |
| Feedback já enviado | `ConflitoException` | 409 | 22 (nota) |
| Falta fato, receptor, data, tipo ou modalidade, ou data futura | `RegraNegocioException` | 422 | 22 (nota) |

---

## DSeq-32 – Responder avaliação

| Campo | Valor |
|---|---|
| Identificador | `DSeq-32` |
| Título | Responder avaliação |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar como `AvaliacaoService.responderAvaliacao` valida o convite e o prazo, grava a resposta sem o avaliador nos modos não identificados e separa em duas transações o conteúdo e a marcação do convite |
| Público-alvo | Equipe de desenvolvimento e autora do CTR-02 |
| Autora | Isadora Yasmim da Silva |
| Revisora | Verônica Ribeiro Oliveira Palmeira |
| Referências | UC-14; RF-009, RF-019, RF-027, RF-029; RN-004; RNF-003, RNF-005, RNF-012; UC14-D02, UC14-D03; DS-12; M-04; ADR-05, ADR-09, ADR-10, ADR-11; DCla-03, DCla-08, DCla-09, DCla-10, DCla-17, DCla-19, DCla-20; DSeq-08, DSeq-09; CTR-02 |
| Fonte | [`DSeq-32_Responder_Avaliacao.puml`](DSeq-32_Responder_Avaliacao.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 2 – Responder avaliação (DSeq-32).**

![DSeq-32 – Responder avaliação](img/DSeq-32_Responder_Avaliacao.png)

Fonte: elaborado pelo grupo (2026), com base no UC-14, nos DCla-08 a DCla-10 e no ADR-10.

### Descrição

O convite de outro avaliador é tratado como inexistente (404, ADR-09). `podeResponder(hoje)` exige o convite `PENDENTE` e dentro do prazo; como `encerrarCiclo` expira os convites pendentes (DSeq-10), um convite pendente pertence a um ciclo aberto, e o ciclo não precisa ser lido (D-09). O modo de identificação vem da `ModalidadeCiclo` do convite (`ehAnonima`, `exigeVinculo`). As respostas são conferidas com o questionário da modalidade, obtido de `CompetenciaService` (RF-009, UC-14 extensão 9a).

A `RespostaAvaliacao` nasce com `avaliadorId` só no modo identificado e com a data do envio, sem horário (ADR-10, itens 1 e 2). Não há associação com o convite (M-04): a resposta aponta para a `ModalidadeCiclo` e para o avaliado. No modo confidencial, o vínculo é gravado antes (D-02). A transação 1 grava o conteúdo e a auditoria da criação, sem ator nos modos não identificados (D-04, UC14-D03). A transação 2 marca o convite como respondido, apaga o rascunho cifrado e audita a alteração do convite com o ator, sem o identificador da resposta (ADR-10, item 5). As duas transações usam `TransactionTemplate`, porque `@Transactional` no método as uniria numa só (D-03).

**Tabela 3 – Exceções do DSeq-32.**

| Situação | Exceção | HTTP | Mensagem |
|---|---|---|---|
| Convite inexistente ou de outro avaliador | `RegistroNaoEncontradoException` | 404 | 4 |
| Convite já respondido | `ConflitoException` | 409 | 7 |
| Prazo vencido ou convite expirado | `RegraNegocioException` | 422 | 8 |
| Resposta obrigatória em branco ou valor fora do tipo da pergunta | `RegraNegocioException` | 422 | nota após 14 |

---

## DSeq-33 – Consolidar resultados do ciclo

| Campo | Valor |
|---|---|
| Identificador | `DSeq-33` |
| Título | Consolidar resultados do ciclo |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | Mostrar como `AvaliacaoService.consolidarResultadosCiclo` reúne respostas, questionários e medições, delega o cálculo a `ConsolidadorResultados` e grava os resultados com o mínimo de respondentes |
| Público-alvo | Equipe de desenvolvimento e autora do CTR-03 |
| Autora | Isadora Yasmim da Silva |
| Revisora | Verônica Ribeiro Oliveira Palmeira |
| Referências | UC-16, UC-15; RF-010, RF-023, RF-032, RF-033; RN-003, RN-005, RN-008, RN-010; RNF-007; UC16-D01, UC16-D02, UC16-D03; M-08; ADR-10; DCla-01, DCla-03, DCla-08, DCla-09, DCla-10, DCla-11; DSeq-10; CTR-03 |
| Fonte | [`DSeq-33_Consolidar_Resultados_Ciclo.puml`](DSeq-33_Consolidar_Resultados_Ciclo.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 3 – Consolidar resultados do ciclo (DSeq-33).**

![DSeq-33 – Consolidar resultados do ciclo](img/DSeq-33_Consolidar_Resultados_Ciclo.png)

Fonte: elaborado pelo grupo (2026), com base no UC-16, nos DCla-08 a DCla-11 e no ADR-10.

### Descrição

A operação é chamada por `encerrarCiclo` depois de `ciclo.encerrar()`, na mesma transação. Se ela lançar exceção, o encerramento é desfeito e o ciclo continua aberto (UC-15, extensão 8a; decisão D-09 dos DSeq entre componentes). Por isso ela não recebe o `ator`: a autorização já foi feita em `encerrarCiclo`. Chamada com o ciclo ainda aberto, ela recusa com 409.

Para cada modalidade, são lidas as respostas, inclusive as ocultadas pelo RH (UC16-D02), e o questionário, com a competência e o peso de cada pergunta. Os valores observados dos indicadores vêm de `DesenvolvimentoService.medicoesDoCiclo` e o mínimo da organização, de `OrganizacaoService` (D-05, D-06). `ConsolidadorResultados`, sem acesso a banco, calcula o valor por avaliado, modalidade, competência e indicador com os pesos (`aplicarPesos`) e depois aplica o mínimo de respondentes (`agruparAbaixoDoMinimo`): nas modalidades confidenciais e anônimas abaixo do `minRespondentes` da modalidade, o valor vai para `AGREGADO`; se o agregado não chega ao mínimo, a linha é omitida (RN-005, UC16-D01). Os resultados são gravados de uma vez com `saveAll`. Nenhuma resposta é alterada (RN-003) e o vínculo confidencial não é lido (ADR-10).

**Tabela 4 – Exceções do DSeq-33.**

| Situação | Exceção | HTTP | Mensagem |
|---|---|---|---|
| Ciclo inexistente | `RegistroNaoEncontradoException` | 404 | 4 |
| Ciclo ainda aberto | `ConflitoException` | 409 | 7 |
| Falha ao gravar os resultados | exceção de persistência, convertida pelo `ManipuladorErros` | 500 | 20 |

---

## 6. Insumos para os contratos

A tabela resume o que cada diagrama cria, altera e associa, para orientar as pós-condições dos contratos (Larman, cap. 11). Os contratos estão em [Contratos de operação](CTR_Contratos_de_Operacao.md) (#105).

**Tabela 5 – Pré-condições e pós-condições observadas nos DSeq-31 a DSeq-33.**

| Contrato | Pré-condições | Instâncias criadas | Atributos alterados | Associações formadas |
|---|---|---|---|---|
| CTR-01 | Sessão válida; `Feedback` em `RASCUNHO` do emissor | `VersaoFeedback` 1; `VinculoConfidencial` (só confidencial); `RegistroAuditoria`; uma `Notificacao` por receptor | `Feedback.status = ENVIADO`, `enviadoEm`, `modoIdentificacao`, `direcao`; `emissorId = null` se não identificado | `Feedback`–`Fato` (`FeedbackFato`); `Feedback`–`VersaoFeedback`; `cicloId` no formal |
| CTR-02 | Sessão válida; `ConviteAvaliacao` `PENDENTE` do avaliador, dentro do prazo | `RespostaAvaliacao` e seus `ItemResposta`; `VinculoConfidencial` (só confidencial); dois `RegistroAuditoria` | `ConviteAvaliacao.status = RESPONDIDO`; `rascunhoCifrado = null` | `RespostaAvaliacao`–`ModalidadeCiclo`; `RespostaAvaliacao`–`ItemResposta`; nenhuma entre convite e resposta (M-04) |
| CTR-03 | `CicloAvaliacao` encerrado na mesma transação | Um `ResultadoConsolidado` por avaliado, modalidade (ou `AGREGADO`) e competência ou indicador | Nenhum (respostas inalteradas) | `ResultadoConsolidado`–`CicloAvaliacao` |

---

## 7. Verificação de consistência

**Tabela 6 – Itens do checklist do Apêndice 2 do enunciado que envolvem estes DSeq.**

| Item | Situação |
|---|---|
| Toda classe do MER aparece em algum DSeq | Aparecem aqui: `Feedback`, `VersaoFeedback`, `Fato`, `ConviteAvaliacao`, `RespostaAvaliacao`, `ItemResposta`, `ModalidadeCiclo`, `CicloAvaliacao`, `ResultadoConsolidado`, `VinculoConfidencial` (dentro de `VinculoConfidencialService`), `RegistroAuditoria` (dentro de `AuditoriaService`) e `Notificacao` (dentro de `NotificacaoService`). As demais ficam com os DSeq entre componentes (#100, #101) |
| Toda operação do DCla aparece em DSeq e tem contrato | As três operações têm contrato ([CTR-01 a CTR-03](CTR_Contratos_de_Operacao.md), #105). As operações chamadas aqui existem nos DCla; as duas que faltavam foram acrescentadas (D-05) |
| Sistemas externos do contexto ↔ sistemas externos dos DSeq | Nenhum sistema externo participa destas operações. O e-mail do aviso sai depois, pela caixa de saída (DSeq-06, ADR-06) |
| Componentes coerentes entre DCmp, DCla e DSeq | Os participantes são classes dos DCla-01, DCla-03, DCla-05, DCla-06, DCla-08 a DCla-11, DCla-17 e DCla-18, dos componentes dos DCmp-01 a DCmp-08 |

---

## 8. Decisões e inconsistências encontradas

**Tabela 7 – Decisões tomadas nos DSeq-31 a DSeq-33.**

| # | Decisão | Justificativa |
|---|---|---|
| D-01 | `registrarFeedback` recalcula a direção pela hierarquia e pela equipe, sem confiar na `direcao` enviada pela tela | O modo de identificação depende da direção (RN-004). Aceitar a direção da requisição permitiria a um gestor enviar como confidencial um feedback que deve ser identificado |
| D-02 | O vínculo confidencial é gravado antes da transação do conteúdo | Mesma decisão D-08 dos DSeq entre componentes (#100): se a transação falhar, o vínculo aponta para um registro inexistente e não revela nada; a ordem inversa deixaria conteúdo confidencial sem vínculo |
| D-03 | `responderAvaliacao` usa duas transações nos três modos: primeiro o conteúdo, depois o convite. Se a segunda falhar, ela é repetida antes de responder ao Avaliador | A nota do DCla-08 pede transações separadas sem restringir o modo, e um único caminho no código evita que um erro de configuração do modo junte as duas. A ordem segue a decisão D-07 dos DSeq entre componentes |
| D-04 | A criação de feedback confidencial e de resposta confidencial ou anônima vai para a auditoria sem ator | Mesma decisão D-04 dos DSeq entre componentes e UC14-D03; a identidade fica só no vínculo (ADR-10, item 1) |
| D-05 | Duas assinaturas foram acrescentadas aos DCla: `DesenvolvimentoService.medicoesDoCiclo(cicloId) : List<MedicaoResumo>` (DCla-11) e os parâmetros `questionarios` e `medicoes` em `ConsolidadorResultados.consolidar` (DCla-08) | Sem elas, a consolidação não teria como ler os valores observados dos indicadores (UC-16, passo 2) nem a competência e o peso das perguntas, e `ConsolidadorResultados` precisaria acessar o banco. A operação corresponde ao `consultarMedicoes` proposto no DSeq-10 e ao ajuste I-03 dos DSeq entre componentes |
| D-06 | O `minimo` passado ao consolidador é o `minRespondentes` da `ConfiguracaoOrganizacao` e vale para a categoria `AGREGADO`; cada modalidade usa o seu `minRespondentes` | O agregado junta modalidades com mínimos que podem ser diferentes; o mínimo da organização (RN-005, RN-010) é o critério comum e nunca é menor que 3 |
| D-07 | Os pesos e a comparação entre autoavaliação e demais (RF-033) não são gravados em `ResultadoConsolidado` | `ResultadoConsolidado` não tem esses atributos (DDC-04). Os pesos estão em `ModalidadeCiclo` e nas perguntas do questionário, que não mudam depois que o ciclo sai de `PLANEJADO`; a comparação sai das linhas `AUTOAVALIACAO` e das demais modalidades da mesma competência, na leitura (`resultadoDoAvaliado`) |
| D-08 | A operação de serviço é a mensagem de entrada; o controlador aparece só em nota | Mantém os diagramas em 9 participantes e coincide com a operação que o contrato descreve. O caminho HTTP completo está nos DSeq entre componentes |
| D-09 | `responderAvaliacao` não lê `CicloAvaliacao` para saber se o ciclo está aberto | `encerrarCiclo` marca os convites pendentes como `EXPIRADO` (DSeq-10); um convite `PENDENTE` só existe em ciclo aberto |

**Tabela 8 – Inconsistências com outros artefatos.**

| # | Inconsistência | Ajuste proposto | Artefato |
|---|---|---|---|
| I-01 | O DSeq-08 grava a resposta e marca o convite numa só transação nos modos identificado e confidencial, mas a nota do DCla-08 pede transações separadas (D-03) | Separar as duas transações também no DSeq-08, ou restringir a nota do DCla-08 ao modo anônimo | DSeq-08 (#100) |
| I-02 | A extensão \*a do UC-16 guarda o indicador "sem valor", mas `ResultadoConsolidado.valor` é obrigatório e `num_respostas` vale 1 ou mais (DDC-04, EOBD-04) | O DSeq-33 não grava linha para indicador sem medição e o informa no resumo do encerramento. Ajustar o texto do UC-16 ou tornar `valor` opcional no DDC e no EOBD | UC-16 (#93), DDC-04 (#99) |
| I-03 | O UC-14 (extensão 9b) prevê o alerta de termos ofensivos nas respostas de texto livre (RNF-024), mas `AvaliacaoService` não tem operação para isso | Acrescentar `verificarTermosOfensivos` ao `AvaliacaoService` ou expor a verificação do módulo `feedback` como interface | DCla-08 (#103) |
| I-04 | `QuestionarioResumo`, `MedicaoResumo` e `ColaboradorResumo` são usados nos DCla sem atributos | Os DSeq supõem que `QuestionarioResumo` traz as perguntas com competência, peso, tipo de resposta e obrigatoriedade, e que `ColaboradorResumo` traz a equipe. Detalhar os três `record` nos DCla-01, DCla-03 e DCla-11 | DCla (#103) |

---

## 9. Referências

- LARMAN, C. *Utilizando UML e Padrões: uma introdução à análise e ao projeto orientados a objetos e ao desenvolvimento iterativo*. 3. ed. Porto Alegre: Bookman, 2007. Cap. 11 (contratos de operação), usado na seção 6.
- OMG. [Unified Modeling Language (UML), versão 2.5.1](https://www.omg.org/spec/UML/2.5.1). 2017. Notação dos diagramas de sequência.
- PLANTUML. [Guia de referência da linguagem](https://plantuml.com/guide). Ferramenta dos diagramas.

**Fontes internas do projeto**

- [Diagramas de classes do backend](DCla_Backend.md) (#103): DCla-01, DCla-03, DCla-05, DCla-06, DCla-08 a DCla-11, DCla-17 a DCla-20.
- [Decisões arquiteturais](../../Decisoes_Arquiteturais.md) (#80): ADR-05, ADR-06, ADR-09, ADR-10 e ADR-11.
- Casos de uso completos [UC-08](../../../modelagem/casos-de-uso/completos/UC-08_Registrar_Feedback.md), [UC-14](../../../modelagem/casos-de-uso/completos/UC-14_Responder_Avaliacao.md) e [UC-16](../../../modelagem/casos-de-uso/completos/UC-16_Consolidar_Resultados_do_Ciclo.md).
- [Dicionários de classes](../n3-componentes/DDC_Dicionarios_de_Classes.md) (#99): DDC-03, DDC-04 e DDC-07.
- [DSeq entre componentes, parte 1](../n3-componentes/DSeq_Componentes_Parte_1.md) (#100): DSeq-02, DSeq-08, DSeq-09 e DSeq-10; decisões D-04, D-07, D-08 e D-09 e inconsistência I-03.

**Uso de inteligência artificial**

- ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para redigir a primeira versão dos DSeq-31 a DSeq-33 e desta descrição a partir da issue #104, dos DCla (#103), dos casos de uso UC-08, UC-14 e UC-16 e do ADR-10, e para acrescentar as assinaturas da decisão D-05 aos DCla-08 e DCla-11. Questão: Apêndice II, Seção II.19 ([Apêndice II](../../../entrega/apendices/Apendice_II_Prompts_IA.md)).

A lista consolidada do projeto está em [Referências](../../../entrega/Referencias.md).

---

## 10. Histórico de revisões

| Versão | Data | Autor(a) | Alteração |
|---|---|---|---|
| 1.0 | 08/12/2026 | Isadora Yasmim da Silva | Versão inicial: DSeq-31 a DSeq-33 (issue #104) |
| 1.1 | 08/12/2026 | Verônica Ribeiro Oliveira Palmeira | Link para os contratos CTR-01 a CTR-03 nas seções 6 e 7 (issue #105) |
