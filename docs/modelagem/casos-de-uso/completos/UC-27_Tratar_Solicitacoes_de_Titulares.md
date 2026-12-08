# UC-27 Tratar solicitações de titulares

**Projeto:** Sistema Web de Feedback e Gestão de Competências
**Formato:** completo (Larman, cap. 6) · **Issue:** #95 · **Versão:** 1.1 · **Data:** 08/12/2026
**Responsável:** Verônica Ribeiro Oliveira Palmeira · **Revisora:** Ana Luísa Pereira dos Santos
**Prioridade:** Should · **Área:** Privacidade (LGPD) · [Diagrama](../Diagrama_Casos_de_Uso.md#46-privacidade-lgpd) · [Modelo e convenções](../Casos_de_Uso_Completos.md)

## Histórico de revisões

| Versão | Data | Descrição | Autora |
|---|---|---|---|
| 1.0 | 08/12/2026 | Versão inicial | Verônica Ribeiro Oliveira Palmeira |
| 1.1 | 08/12/2026 | Ajustes da revisão (#95): status alinhados ao modelo ER (`ABERTA`, `EM_ANALISE`, `ATENDIDA`, `NEGADA`), com atendimento parcial como `ATENDIDA` (UC27-D02); prazo de 15 dias da declaração completa e avisos de vencimento (extensões \*a e 4a, UC27-D04); DS-05 retirada das decisões aplicadas | Verônica Ribeiro Oliveira Palmeira |

---

## 1. Escopo

Sistema Web de Feedback e Gestão de Competências.

## 2. Nível

Objetivo do usuário.

## 3. Ator principal

**Encarregado (DPO)** ou **RH**, quando a organização não tiver encarregado dedicado.

## 4. Interessados e interesses

| Interessado | Interesse |
|---|---|
| **Titular de dados** | Receber resposta no prazo legal, com clareza e sem exposição indevida de terceiros |
| **Encarregado (DPO)** | Controlar fila de pedidos, prazo, responsável, histórico e resposta final (RF-061) |
| **RH** | Operar a fila quando designado, mantendo rastreabilidade |
| **Organização contratante** | Comprovar atendimento e justificar recusas legais, quando aplicável |
| **Emissores confidenciais/anônimos** | Não ter identidade revelada em respostas de acesso do titular |

## 5. Pré-condições

1. Existe solicitação com status `ABERTA` na fila de solicitações de titulares (RF-061), criada pelo UC-25 ou por canal externo registrado, com prazo de resposta definido na abertura (RF-056; `SolicitacaoTitular.prazo`).
2. O ator principal está autenticado com perfil encarregado ou RH (RF-003).

## 6. Garantia de sucesso (pós-condições)

1. A solicitação recebeu tratamento com responsável, histórico e resposta registrada (RF-061).
2. O status final é `ATENDIDA` ou `NEGADA`, com a resposta e a data e hora da resposta gravadas (`SolicitacaoTitular.status`, `resposta`, `respondida_em`).
3. A resposta foi dada dentro do prazo da solicitação ou, se o prazo venceu, o atraso ficou registrado no histórico (UC27-D04).
4. O titular foi notificado.
5. A operação foi registrada na trilha de auditoria (RNF-005).

## 7. Cenário de sucesso principal

1. O Encarregado pede a fila de solicitações de titulares.
2. O Sistema lista as solicitações com protocolo, tipo, data de abertura, prazo, status e responsável, ordenadas pelo prazo mais próximo e com destaque para as que vencem em até 3 dias ou já venceram (UC27-D04).
3. O Encarregado seleciona uma solicitação aberta.
4. O Sistema mostra o detalhe do pedido, o prazo restante e o histórico de movimentações, registra o Encarregado como responsável e muda o status para `EM_ANALISE`.
5. O Encarregado analisa o tipo de solicitação e coleta os dados necessários.
6. O Encarregado registra a resposta ao titular.
7. O Sistema salva a resposta, atualiza o status para `ATENDIDA` e registra a data e hora da resposta.
8. O Sistema notifica o titular de que há resposta disponível.
9. O Sistema registra a operação na trilha de auditoria.

## 8. Extensões

**\*a. A qualquer momento, o prazo de uma solicitação ainda sem resposta fica a 3 dias ou menos de vencer, ou vence.**

1. O Sistema destaca a solicitação na fila e avisa o responsável, ou o Encarregado e o RH se não houver responsável, pelo mecanismo de notificações (UC-31; DS-10).
2. Se o prazo venceu, o Sistema registra o atraso no histórico da solicitação, sem mudar o prazo original (UC27-D04).
3. O tratamento continua no passo em que estava.

**4a. A solicitação pede a declaração completa (origem, critérios e finalidade), e não o acesso imediato (RF-056).**

1. O Sistema lembra que o prazo legal é de 15 dias a partir da abertura e mostra quantos dias restam (RF-056; LGPD, art. 19, II).
2. O cenário continua no passo 5.

**5a. A solicitação é de correção cadastral (RF-057).**

1. O Encarregado confirma o dado correto.
2. O Sistema aplica a correção no cadastro autorizado.
3. O cenário continua no passo 6.

**5b. A solicitação é de anonimização, bloqueio ou eliminação (RF-059).**

1. O Sistema verifica hipóteses de conservação legal e bloqueio judicial.
2. O Encarregado define a ação aplicável por categoria de dado.
3. O cenário continua no passo 6.

**5c. A solicitação envolve feedback confidencial ou anônimo.**

1. O Sistema restringe exibição da identidade do emissor conforme RN-004 e RN-005.
2. O Encarregado responde sem violar a confidencialidade.
3. O cenário continua no passo 6.

**6a. O Encarregado indefere o pedido.**

1. O Encarregado registra a resposta com a justificativa legal.
2. O Sistema marca o status como `NEGADA` e registra o fundamento e a data e hora da resposta.
3. O cenário continua no passo 8.

**6b. O Encarregado atende o pedido só em parte.**

1. O Encarregado registra, na mesma resposta, o que foi atendido e o que não foi, com a justificativa legal da parte não atendida (UC27-D02).
2. O cenário continua no passo 7.

**8a. O envio da notificação falha.**

1. O Sistema mantém a resposta registrada.
2. O Sistema agenda nova tentativa pelo mecanismo de notificações (UC-31).
3. O caso de uso termina.

## 9. Requisitos especiais

| Requisito | Como se aplica a este caso de uso |
|---|---|
| Fila de solicitações | Exibe data, prazo, status, responsável, histórico e resposta (RF-061) |
| Prazo de resposta | 15 dias para a declaração completa (RF-056; LGPD, art. 19, II). Os demais prazos são definidos pela organização (ERS-D10). Aviso ao responsável a 3 dias do vencimento e no vencimento (UC27-D04) |
| Proteção de terceiros | Resposta não pode revelar emissor confidencial ou anônimo (RF-056, RN-004, RN-005) |
| Rastreabilidade | Toda decisão precisa de histórico e trilha de auditoria (RNF-005) |
| Segurança | Acesso restrito a DPO/RH por sessão autenticada e autorização de perfil (RNF-001, RNF-006) |
| LGPD | Atendimento em conformidade com arts. 18 e 19, com justificativa quando houver limitação legal |

## 10. Lista de variações de tecnologia e dados

1. Solicitação originada no próprio sistema ou inserida na fila por atendimento externo.
2. Resposta ao titular por notificação interna e, quando configurado, por e-mail.
3. Exportação de evidências para auditoria interna.

## 11. Frequência de ocorrência

Baixa a média. Depende de demanda dos titulares; tende a aumentar em períodos de revisão de privacidade.

## 12. Decisões de especificação

| # | Questão | Decisão | Justificativa |
|---|---|---|---|
| UC27-D01 | Quem pode tratar pedidos | Encarregado ou RH designado | RF-061 define ambos como operadores da fila |
| UC27-D02 | Como finalizar pedido parcialmente atendido | Status `ATENDIDA`, com a resposta separando o que foi atendido do que não foi e a justificativa legal da parte não atendida. `NEGADA` fica para a recusa total | Mantém os status do modelo ER (`ABERTA`, `EM_ANALISE`, `ATENDIDA`, `NEGADA`), sem criar um status novo. A resposta obrigatória (`SolicitacaoTitular.resposta`) já dá ao titular e à auditoria o detalhe da parte não atendida |
| UC27-D03 | Como lidar com conflito entre acesso do titular e anonimato | Priorizar proteção do emissor em modalidades confidenciais/anônimas | Coerência com RF-056 e RN-004/RN-005 |
| UC27-D04 | Como acompanhar o prazo da solicitação | O prazo é gravado na abertura: 15 dias para a declaração completa (RF-056) e, para os demais tipos, o prazo configurado pela organização (ERS-D10). A fila ordena pelo prazo, avisa o responsável a 3 dias do vencimento e no vencimento, e registra o atraso no histórico sem alterar o prazo original | O campo `SolicitacaoTitular.prazo` é obrigatório no modelo ER. Manter o prazo original e registrar o atraso permite à organização comprovar o cumprimento ou o descumprimento do prazo legal (LGPD, art. 19) |

## 13. Rastreabilidade

| Tipo | Itens |
|---|---|
| Requisitos funcionais | RF-056, RF-057, RF-059, RF-060, RF-061 |
| Requisitos não funcionais | RNF-001, RNF-004, RNF-005, RNF-006, RNF-031 |
| Regras de negócio | RN-004, RN-005, RN-011, RN-012 |
| Entidades do modelo ER | `SolicitacaoTitular`, `RegistroAuditoria`, `Consentimento`, `BloqueioLegal`, `VinculoConfidencial` |
| Casos de uso relacionados | UC-25 (origem do pedido), UC-26 (consentimentos), UC-28 (política), UC-30 (retenção), UC-31 (avisos de prazo) |
| Decisões aplicadas | DS-10 (especificação suplementar); ERS-D10 (especificação IEEE 830) |
| Fontes | [Lista geral de requisitos](../../../analise/Lista_Geral_Requisitos.md), RF-056 a RF-061; [Dicionário de dados](../../../especificacao/Dicionario_de_Dados.md), `SolicitacaoTitular`; [Especificação IEEE 830](../../../especificacao/Especificacao_Requisitos_IEEE830.md), ERS-D10 |
