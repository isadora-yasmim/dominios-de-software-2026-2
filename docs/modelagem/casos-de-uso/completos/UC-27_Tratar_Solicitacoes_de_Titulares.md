# UC-27 Tratar solicitações de titulares

**Projeto:** Sistema Web de Feedback e Gestão de Competências
**Formato:** completo (Larman, cap. 6) · **Issue:** #95 · **Versão:** 1.0 · **Data:** 08/12/2026
**Responsável:** Verônica Ribeiro Oliveira Palmeira
**Prioridade:** Should · **Área:** Privacidade (LGPD) · [Diagrama](../Diagrama_Casos_de_Uso.md#46-privacidade-lgpd) · [Modelo e convenções](../Casos_de_Uso_Completos.md)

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

1. Existe solicitação aberta na fila do titular (RF-061), criada por UC-25 ou por canal externo registrado.
2. O ator principal está autenticado com perfil encarregado ou RH (RF-003).

## 6. Garantia de sucesso (pós-condições)

1. A solicitação recebeu tratamento com responsável, histórico e resposta registrada.
2. O status final foi atualizado para concluída ou indeferida com justificativa.
3. O titular foi notificado.
4. A operação foi registrada na trilha de auditoria.

## 7. Cenário de sucesso principal

1. O Encarregado pede a fila de solicitações de titulares.
2. O Sistema lista solicitações com protocolo, tipo, data de abertura, prazo, status e responsável.
3. O Encarregado seleciona uma solicitação aberta.
4. O Sistema mostra o detalhe do pedido e o histórico de movimentações.
5. O Encarregado analisa o tipo de solicitação e coleta os dados necessários.
6. O Encarregado registra a resposta ao titular.
7. O Sistema salva a resposta, atualiza o status para concluída e registra data/hora de conclusão.
8. O Sistema notifica o titular de que há resposta disponível.
9. O Sistema registra a operação na trilha de auditoria.

## 8. Extensões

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

**6a. O Encarregado indefere total ou parcialmente o pedido.**

1. O Encarregado registra justificativa legal.
2. O Sistema marca status como indeferida e registra o fundamento.
3. O cenário continua no passo 8.

**8a. O envio da notificação falha.**

1. O Sistema mantém a resposta registrada.
2. O Sistema agenda nova tentativa pelo mecanismo de notificações (UC-31).
3. O caso de uso termina.

## 9. Requisitos especiais

| Requisito | Como se aplica a este caso de uso |
|---|---|
| Fila de solicitações | Exibe data, prazo, status, responsável, histórico e resposta (RF-061) |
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
| UC27-D02 | Como finalizar pedido parcialmente atendido | Status concluída parcial com justificativa explícita | Permite transparência ao titular e auditoria posterior |
| UC27-D03 | Como lidar com conflito entre acesso do titular e anonimato | Priorizar proteção do emissor em modalidades confidenciais/anônimas | Coerência com RF-056 e RN-004/RN-005 |

## 13. Rastreabilidade

| Tipo | Itens |
|---|---|
| Requisitos funcionais | RF-056, RF-057, RF-059, RF-060, RF-061 |
| Requisitos não funcionais | RNF-001, RNF-004, RNF-005, RNF-006, RNF-031 |
| Regras de negócio | RN-004, RN-005, RN-011, RN-012 |
| Entidades do modelo ER | `SolicitacaoTitular`, `RegistroAuditoria`, `Consentimento`, `BloqueioLegal`, `VinculoConfidencial` |
| Casos de uso relacionados | UC-25 (origem do pedido), UC-26 (consentimentos), UC-28 (política), UC-30 (retenção) |
| Decisões aplicadas | DS-05, DS-10 |
| Fontes | [Lista geral de requisitos](../../../analise/Lista_Geral_Requisitos.md), RF-056 a RF-061 |
