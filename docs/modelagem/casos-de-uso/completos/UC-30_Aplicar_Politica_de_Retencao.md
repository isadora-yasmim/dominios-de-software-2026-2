# UC-30 Aplicar política de retenção

**Projeto:** Sistema Web de Feedback e Gestão de Competências
**Formato:** completo (Larman, cap. 6) · **Issue:** #95 · **Versão:** 1.1 · **Data:** 08/12/2026
**Responsável:** Verônica Ribeiro Oliveira Palmeira · **Revisora:** Ana Luísa Pereira dos Santos
**Prioridade:** Must · **Área:** Rotinas automáticas · [Diagrama](../Diagrama_Casos_de_Uso.md#47-rotinas-automáticas) · [Modelo e convenções](../Casos_de_Uso_Completos.md)


## Histórico de revisões

| Versão | Data | Descrição | Autora |
|---|---|---|---|
| 1.0 | 08/12/2026 | Versão inicial | Verônica Ribeiro Oliveira Palmeira |
| 1.1 | 08/12/2026 | Ajustes da revisão (#95): RNF-011 mantido só com a ligação da DS-09 (backups como categoria da política) e explicitado nos requisitos especiais; acrescentados RNF-032 (registros de acesso) e a guarda mínima do registro de incidente (RF-063) | Verônica Ribeiro Oliveira Palmeira |

---

## 1. Escopo

Sistema Web de Feedback e Gestão de Competências.

## 2. Nível

Objetivo do usuário.

## 3. Ator principal

**Relógio do sistema** (rotina automática agendada).

## 4. Interessados e interesses

| Interessado | Interesse |
|---|---|
| **Organização contratante** | Garantir cumprimento da política de retenção e redução de risco legal |
| **Titulares de dados** | Não manter dados pessoais além do prazo definido |
| **Encarregado (DPO)** | Poder auditar quando e como cada categoria foi eliminada/anonimizada |
| **Administrador** | Ajustar política sem alterar código e ter execução automática consistente |

## 5. Pré-condições

1. Política de retenção está configurada por categoria (UC-28; RF-062).
2. A rotina agendada está ativa e o sistema tem acesso ao banco de dados.

## 6. Garantia de sucesso (pós-condições)

1. Dados vencidos foram anonimizados ou eliminados conforme configuração da categoria.
2. Dados sob bloqueio legal/judicial foram preservados.
3. Foi gerado registro de execução com resumo da operação e eventuais falhas.
4. A trilha de auditoria recebeu os eventos relevantes.

## 7. Cenário de sucesso principal

1. No horário agendado, o Relógio do sistema dispara a rotina de retenção.
2. O Sistema lê a política de retenção por categoria.
3. O Sistema identifica os registros vencidos por categoria.
4. O Sistema verifica exceções de bloqueio legal.
5. O Sistema aplica a ação configurada: anonimização ou eliminação.
6. O Sistema registra estatísticas da execução (quantidade processada por categoria).
7. O Sistema grava o histórico da execução e a trilha de auditoria.
8. O Sistema encerra a rotina com status de sucesso.

## 8. Extensões

**4a. Existe bloqueio legal para parte dos registros vencidos.**

1. O Sistema ignora eliminação/anonimização desses registros.
2. O Sistema registra a quantidade bloqueada e o motivo.
3. O cenário continua no passo 5 para os demais registros.

**5a. Falha ao processar uma categoria específica.**

1. O Sistema registra erro da categoria.
2. O Sistema continua processando as categorias restantes.
3. O cenário continua no passo 6.

**8a. A execução termina com falhas parciais.**

1. O Sistema marca status "concluída com falhas".
2. O Sistema notifica o administrador e o encarregado.
3. O caso de uso termina.

## 9. Requisitos especiais

| Requisito | Como se aplica a este caso de uso |
|---|---|
| Política configurável | Retenção por categoria com prazo e ação automática (RF-062) |
| Prazo padrão de referência | Dados principais com padrão inicial de 5 anos, configurável (RN-011) |
| Exceção legal | Bloqueio judicial impede eliminação automática (RF-062) |
| Auditoria | Execução e resultados rastreáveis (RNF-005) |
| Segurança operacional | Rotina roda com credenciais técnicas controladas e sem expor conteúdo em logs |
| Cópias de segurança | Os backups são uma categoria da política de retenção: o dado eliminado deixa de existir nos backups quando termina o prazo de guarda deles (DS-09; RNF-011, RF-062) |
| Registros de acesso | Se o sistema for operado como serviço, a categoria de registros de acesso não é eliminada antes de 6 meses (RNF-032; `CategoriaDado.prazo_retencao_meses`) |
| Registros de incidente | O registro de incidente não é eliminado antes da sua data de guarda, de no mínimo 5 anos (RF-063; UC29-D04) |

## 10. Lista de variações de tecnologia e dados

1. Execução diária, semanal ou mensal conforme configuração operacional.
2. Ação por categoria: anonimizar ou eliminar.
3. Notificação pós-execução para equipe responsável.

## 11. Frequência de ocorrência

Alta e periódica. É rotina automática recorrente durante toda a vida do sistema.

## 12. Decisões de especificação

| # | Questão | Decisão | Justificativa |
|---|---|---|---|
| UC30-D01 | Falha em uma categoria deve abortar tudo | Não. Continua nas demais e registra falha parcial | Evita acumular passivo de categorias não relacionadas |
| UC30-D02 | Como tratar bloqueio judicial | Sempre preservar registro bloqueado | Exigência direta de RF-062 |
| UC30-D03 | Como evidenciar execução | Registrar estatísticas e status final por execução | Permite auditoria e governança de retenção |

## 13. Rastreabilidade

| Tipo | Itens |
|---|---|
| Requisitos funcionais | RF-062; RF-063 (guarda do registro de incidente) |
| Requisitos não funcionais | RNF-005, RNF-011 (backups, pela DS-09), RNF-031, RNF-032, RNF-034 |
| Regras de negócio | RN-011 |
| Entidades do modelo ER | `CategoriaDado`, `BloqueioLegal`, `RegistroAuditoria`, `ConfiguracaoOrganizacao`, `IncidenteSeguranca` |
| Casos de uso relacionados | UC-28 (configura política), UC-25/UC-27 (pedidos de titular), UC-29 (guarda do registro de incidente) |
| Decisões aplicadas | DS-09, DS-10 (especificação suplementar); UC29-D04 |
| Fontes | [Lista geral de requisitos](../../../analise/Lista_Geral_Requisitos.md), RF-062, RN-011 |
