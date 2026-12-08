# UC-29 Registrar incidente de segurança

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

**Encarregado (DPO)**.

## 4. Interessados e interesses

| Interessado | Interesse |
|---|---|
| **Encarregado (DPO)** | Registrar incidente, acompanhar medidas e identificar titulares potencialmente afetados |
| **Organização contratante** | Cumprir governança de incidentes, manter histórico e apoiar comunicação regulatória |
| **Titulares de dados** | Ser comunicados quando houver risco ou dano relevante |
| **RH e Administrador** | Apoiar identificação técnica e contenção sem perda de rastreabilidade |

## 5. Pré-condições

1. O Encarregado está autenticado com perfil autorizado (RF-003).
2. Há evento suspeito detectado por monitoramento, auditoria ou relato interno.

## 6. Garantia de sucesso (pós-condições)

1. O incidente foi registrado com data, descrição, categorias de dados afetadas e medidas adotadas (RF-063).
2. A lista de titulares potencialmente afetados foi gerada ou marcada como pendente de apuração.
3. O histórico de ações e responsáveis ficou salvo.
4. O registro foi mantido para retenção mínima aplicável e trilha de auditoria.

## 7. Cenário de sucesso principal

1. O Encarregado pede para registrar um incidente de segurança.
2. O Sistema solicita data/hora, descrição, origem, categorias de dados e status inicial.
3. O Encarregado informa os dados do incidente.
4. O Sistema registra o incidente com identificador único.
5. O Encarregado informa medidas imediatas de contenção.
6. O Sistema salva as medidas e abre histórico de acompanhamento.
7. O Encarregado pede a geração da lista de titulares potencialmente afetados.
8. O Sistema gera a lista a partir das categorias e dos registros relacionados.
9. O Sistema confirma o registro e guarda a trilha de auditoria.

## 8. Extensões

**3a. Informações ainda incompletas no momento do registro.**

1. O Encarregado registra incidente preliminar com status "em apuração".
2. O Sistema permite atualização posterior mantendo histórico.
3. O cenário continua no passo 5.

**7a. Não é possível determinar titulares na primeira análise.**

1. O Sistema marca a lista como pendente.
2. O Encarregado registra plano de investigação.
3. O caso de uso continua no passo 9.

**8a. A lista é muito extensa e exige processamento assíncrono.**

1. O Sistema aceita a solicitação e executa geração em segundo plano.
2. O Sistema notifica o Encarregado quando a lista estiver pronta.
3. O caso de uso termina.

## 9. Requisitos especiais

| Requisito | Como se aplica a este caso de uso |
|---|---|
| Registro de incidente | Data, dados e titulares afetados, medidas adotadas e histórico (RF-063) |
| Retenção do registro | Manter evidências por prazo mínimo definido na política aplicável |
| Segurança de acesso | Apenas perfil encarregado (ou equivalente designado) manipula incidentes |
| Trilha de auditoria | Toda abertura/atualização deve ser auditável (RNF-005) |
| LGPD | Apoia comunicação de incidente e gestão de risco do tratamento |

## 10. Lista de variações de tecnologia e dados

1. Origem do incidente: alerta automático, auditoria ou relato manual.
2. Lista de titulares afetados: síncrona ou assíncrona, conforme volume.
3. Notificações internas ao time responsável por resposta ao incidente.

## 11. Frequência de ocorrência

Baixa e eventual. Deve ser rara, mas precisa estar disponível e operacional continuamente.

## 12. Decisões de especificação

| # | Questão | Decisão | Justificativa |
|---|---|---|---|
| UC29-D01 | Pode registrar incidente com dados incompletos | Sim, como "em apuração" | Não atrasar contenção e rastreabilidade inicial |
| UC29-D02 | Quem fecha o incidente | Encarregado, após registrar medidas e conclusão | Centraliza responsabilidade e evidência |
| UC29-D03 | Como tratar geração de lista muito grande | Processamento assíncrono com notificação de conclusão | Evita timeout e perda de operação |

## 13. Rastreabilidade

| Tipo | Itens |
|---|---|
| Requisitos funcionais | RF-063 |
| Requisitos não funcionais | RNF-004, RNF-005, RNF-031, RNF-034 |
| Regras de negócio | RN-013 |
| Entidades do modelo ER | `IncidenteSeguranca`, `TitularAfetado`, `RegistroAuditoria`, `Notificacao` |
| Casos de uso relacionados | UC-27 (gestão de solicitações), UC-31 (notificações), UC-28 (política) |
| Decisões aplicadas | DS-10 |
| Fontes | [Lista geral de requisitos](../../../analise/Lista_Geral_Requisitos.md), RF-063 |
