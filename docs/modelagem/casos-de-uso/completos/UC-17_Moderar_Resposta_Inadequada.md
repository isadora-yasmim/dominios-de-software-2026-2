# UC-17 Moderar resposta inadequada

**Projeto:** Sistema Web de Feedback e Gestão de Competências
**Formato:** completo (Larman, cap. 6) · **Issue:** #93 · **Versão:** 1.0 · **Data:** 08/12/2026
**Responsável:** Davi Augusto Ferreira de Carvalho
**Prioridade:** Could · **Área:** Ciclo de avaliação formal · [Diagrama](../Diagrama_Casos_de_Uso.md#43-ciclo-de-avaliação-formal) · [Modelo e convenções](../Casos_de_Uso_Completos.md)

---

## 1. Escopo

Sistema Web de Feedback e Gestão de Competências.

## 2. Nível

Objetivo do usuário. Estende o UC-15, entre o encerramento e a liberação dos resultados (diagrama, seção 5).

## 3. Ator principal

**RH** (RF-035).

## 4. Interessados e interesses

| Interessado | Interesse |
|---|---|
| **RH** | Proteger o avaliado de conteúdo agressivo ou discriminatório sem apagar o registro (RF-035; E01 §20) |
| **Avaliado** | Não receber respostas grosseiras ou que tratem de traços de personalidade, e não de fatos (RN-001; E01 §20) |
| **Emissor da resposta** | Saber que a sua resposta foi ocultada, quando isso não quebra o seu anonimato (RF-035, RN-004) |
| **Organização contratante** | Manter o histórico oficial intacto (RN-003) e poder comprovar quem ocultou, quando e por quê (RNF-005) |

## 5. Pré-condições

1. O RH está autenticado com segundo fator (RF-003, RNF-006).
2. O ciclo está **encerrado** e os resultados ainda não foram liberados (UC-15, passo 10).
3. O RH não é avaliado no ciclo (RN-004).

## 6. Garantia de sucesso (pós-condições)

1. A resposta continua guardada, sem alteração, marcada como oculta para o avaliado, com o motivo (`oculta_pelo_rh`, `motivo_ocultacao`; RN-003).
2. A ocultação foi registrada na trilha de auditoria, com o RH, a data e a hora e o motivo (RNF-005).
3. O emissor foi avisado nas modalidades identificadas e confidenciais; nas anônimas, ninguém foi avisado (UC17-D01).
4. O resultado consolidado não mudou (UC16-D02).

## 7. Cenário de sucesso principal

1. O RH pede para revisar as respostas de um ciclo encerrado.
2. O Sistema mostra as respostas em texto livre do ciclo, por avaliado, sem a identidade dos emissores das modalidades confidenciais e anônimas (RN-004). Destaca as que contêm termos da lista de termos ofensivos (RNF-024, DS-13).
3. O RH escolhe uma resposta e pede para ocultá-la.
4. O Sistema pede o motivo e informa que a resposta não será apagada, só retirada da visão do avaliado (RN-003).
5. O RH informa o motivo e confirma.
6. O Sistema marca a resposta como oculta, grava o motivo e registra a ação na trilha de auditoria (RF-035, RNF-005).
7. O Sistema avisa o emissor de que a resposta foi ocultada, com o motivo, conforme o modo de identificação (UC17-D01).
8. O Sistema mostra a resposta como oculta na lista. O RH pode repetir os passos 3 a 7 para outras respostas. O cenário volta ao UC-15, passo 10.

## 8. Extensões

**2a. O ciclo não tem resposta em texto livre.**

1. O Sistema informa que não há o que moderar. O cenário volta ao UC-15, passo 10.

**3a. O RH quer desfazer uma ocultação.**

1. O RH escolhe uma resposta oculta e pede para mostrá-la de novo.
2. O Sistema retira a marca, mantém o histórico da ocultação na auditoria e avisa o emissor, como no passo 7. O cenário continua no passo 8.

**5a. O RH não informa o motivo.**

1. O Sistema não permite ocultar sem motivo (RNF-021). O cenário continua no passo 4.

**7a. A resposta é de modalidade confidencial.**

1. O Sistema obtém o emissor pelo serviço de vínculo confidencial e envia o aviso diretamente a ele, sem mostrar a identidade ao RH. A consulta é registrada na auditoria como envio de aviso, não como consulta de identidade pelo RH (ADR-10; UC17-D01).

**7b. A resposta é de modalidade anônima.**

1. O Sistema não envia aviso, porque não há como saber quem respondeu (RN-004; UC17-D01). O cenário continua no passo 8.

**\*a. Os resultados do ciclo já foram liberados.**

1. O Sistema não permite ocultar respostas (RF-035; UC15-D01). O caso de uso termina.

## 9. Requisitos especiais

| Requisito | Como se aplica a este caso de uso |
|---|---|
| Não exclusão | Ocultar não apaga nem altera a resposta (RN-003) |
| Trilha de auditoria | Toda ocultação e toda reversão ficam registradas, com motivo (RNF-005) |
| Anonimato | A tela de moderação não mostra o emissor das modalidades confidenciais e anônimas, e o aviso não revela a identidade ao RH (RN-004, RNF-003, ADR-10) |
| Autenticação forte | O RH usa segundo fator (RNF-006, ADR-07) |
| Apoio à moderação | Destaque dos termos da lista mantida pelo administrador (RNF-024, DS-13) |

## 10. Lista de variações de tecnologia e dados

1. O aviso ao emissor sai **dentro do sistema e por e-mail**, com o tipo de notificação `RESPOSTA_OCULTADA` (DS-10; modelo ER, seção 11). O e-mail não leva o conteúdo da resposta (ADR-06).

## 11. Frequência de ocorrência

Rara: só quando há resposta inadequada. Prioridade Could (P-07).

## 12. Decisões de especificação

| # | Questão | Decisão | Justificativa |
|---|---|---|---|
| UC17-D01 | Como avisar o emissor sem quebrar o anonimato? | Identificado: aviso direto. Confidencial: o aviso sai pelo serviço de vínculo confidencial, sem mostrar a identidade ao RH. Anônimo: sem aviso | O RF-035 e o P-07 pedem aviso ao emissor, mas no modo anônimo nenhum perfil pode chegar ao emissor (RN-004), e no confidencial só o RH pode consultá-lo, com auditoria (RNF-003). O aviso automático não expõe a identidade a ninguém |
| UC17-D02 | Só texto livre pode ser ocultado? | Sim. Respostas em escala ou número não são ocultadas | Uma nota não tem conteúdo ofensivo, e retirá-la mudaria o resultado; o problema que motivou o requisito é o texto grosseiro (E01 §20) |
| UC17-D03 | O RH pode moderar um ciclo em que é avaliado? | Não | Ele veria as respostas sobre si mesmo antes da liberação, o mesmo conflito que a RN-004 proíbe para a consulta de identidade |

## 13. Rastreabilidade

| Tipo | Itens |
|---|---|
| Requisitos funcionais | RF-035 (do diagrama) |
| Requisitos não funcionais | RNF-003, RNF-005, RNF-006, RNF-021, RNF-024 |
| Regras de negócio | RN-001, RN-003, RN-004 |
| Entidades do modelo ER | `RespostaAvaliacao` (`oculta_pelo_rh`, `motivo_ocultacao`), `VinculoConfidencial`, `RegistroAuditoria`, `Notificacao` |
| Casos de uso relacionados | UC-15 (estendido por este caso), UC-16 (consolidação, não muda), UC-14 (respostas), UC-31 (notificação) |
| Modelos da arquitetura | DPN-02, DCdu-04; ADR-10 |
| Decisões aplicadas | P-07 (lista geral); DS-10, DS-13 (especificação suplementar) |
| Fontes | [Entrevista 01](../../../elicitacao/entrevistas/Entrevista01_Adriana.md), §20; [Síntese do sistema análogo](../../../elicitacao/sistema-analogo/Sintese_Requisitos_Sistema_Analogo.md) (RA-13) |

