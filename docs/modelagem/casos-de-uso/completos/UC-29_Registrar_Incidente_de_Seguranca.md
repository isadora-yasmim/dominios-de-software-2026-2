# UC-29 Registrar incidente de segurança

**Projeto:** Sistema Web de Feedback e Gestão de Competências
**Formato:** completo (Larman, cap. 6) · **Issue:** #95 · **Versão:** 1.1 · **Data:** 08/12/2026
**Responsável:** Verônica Ribeiro Oliveira Palmeira · **Revisora:** Ana Luísa Pereira dos Santos
**Prioridade:** Should · **Área:** Privacidade (LGPD) · [Diagrama](../Diagrama_Casos_de_Uso.md#46-privacidade-lgpd) · [Modelo e convenções](../Casos_de_Uso_Completos.md)


## Histórico de revisões

| Versão | Data | Descrição | Autora |
|---|---|---|---|
| 1.0 | 08/12/2026 | Versão inicial | Verônica Ribeiro Oliveira Palmeira |
| 1.1 | 08/12/2026 | Ajustes da revisão (#95): alerta de eventos suspeitos (extensões 1a e 1b, UC29-D05) e guarda do registro por no mínimo 5 anos (RF-063; UC29-D04), no lugar de "prazo mínimo aplicável" | Verônica Ribeiro Oliveira Palmeira |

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
2. Há evento suspeito, alertado pelo próprio Sistema (extensão 1a), encontrado na trilha de auditoria ou relatado internamente (RF-063).

## 6. Garantia de sucesso (pós-condições)

1. O incidente foi registrado com data, descrição, categorias de dados afetadas e medidas adotadas (RF-063).
2. A lista de titulares potencialmente afetados foi gerada ou marcada como pendente de apuração.
3. O histórico de ações e responsáveis ficou salvo.
4. O registro tem data de guarda de no mínimo 5 anos após a detecção, e a política de retenção não o elimina antes dela (RF-063; `IncidenteSeguranca.guardar_ate`).
5. A operação está registrada na trilha de auditoria (RNF-005).

## 7. Cenário de sucesso principal

1. O Encarregado pede para registrar um incidente de segurança.
2. O Sistema solicita data/hora, descrição, origem, categorias de dados e status inicial.
3. O Encarregado informa os dados do incidente.
4. O Sistema registra o incidente com identificador único e define a guarda do registro até 5 anos após a data de detecção, no mínimo (RF-063; UC29-D04).
5. O Encarregado informa medidas imediatas de contenção.
6. O Sistema salva as medidas e abre histórico de acompanhamento.
7. O Encarregado pede a geração da lista de titulares potencialmente afetados.
8. O Sistema gera a lista a partir das categorias e dos registros relacionados.
9. O Sistema confirma o registro e guarda a trilha de auditoria.

## 8. Extensões

**1a. O registro parte de um alerta de evento suspeito emitido pelo Sistema.**

1. O Sistema alerta o Encarregado sobre um evento suspeito, como o bloqueio de um autenticador por falhas de login seguidas (DS-06) ou uma consulta à identidade de emissor confidencial (RNF-005), pelo mecanismo de notificações (UC-31; UC29-D05).
2. O Encarregado abre o alerta e pede para registrar o incidente.
3. O Sistema preenche a data e hora e a origem a partir do alerta.
4. O cenário continua no passo 3.

**1b. O Encarregado conclui que o alerta não é um incidente.**

1. O Encarregado registra o motivo do descarte.
2. O Sistema guarda o alerta e o motivo na trilha de auditoria (RNF-005). O caso de uso termina.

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
| Alerta de eventos suspeitos | O Sistema alerta o Encarregado sobre eventos suspeitos, que podem originar o registro (RF-063; UC29-D05) |
| Retenção do registro | O registro do incidente é guardado por no mínimo 5 anos após a detecção (RF-063; `IncidenteSeguranca.guardar_ate`) |
| Segurança de acesso | Apenas perfil encarregado (ou equivalente designado) manipula incidentes |
| Trilha de auditoria | Toda abertura/atualização deve ser auditável (RNF-005) |
| LGPD | Apoia a comunicação à ANPD e aos titulares em até 3 dias úteis, que é dever do controlador (LGPD, art. 48; Res. CD/ANPD nº 15/2024), com a lista de titulares a comunicar (RF-063) |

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
| UC29-D04 | Por quanto tempo o registro do incidente é guardado | No mínimo 5 anos após a detecção. O Sistema calcula a data de guarda no registro, e a política de retenção (UC-30) não elimina o registro antes dela | Prazo mínimo do RF-063, gravado em `IncidenteSeguranca.guardar_ate` (dicionário de dados) |
| UC29-D05 | Quais eventos geram alerta | Bloqueio de autenticador por falhas de login seguidas (DS-06) e consulta à identidade de emissor confidencial, que já são registrados na trilha de auditoria (RNF-005, RNF-006). O alerta não abre incidente sozinho: o Encarregado decide se registra ou descarta | O RF-063 pede alertar eventos suspeitos. Os dois eventos já têm registro definido nos requisitos, e a decisão do Encarregado evita incidentes falsos |

## 13. Rastreabilidade

| Tipo | Itens |
|---|---|
| Requisitos funcionais | RF-063 |
| Requisitos não funcionais | RNF-004, RNF-005, RNF-006, RNF-031, RNF-034 |
| Regras de negócio | RN-013 |
| Entidades do modelo ER | `IncidenteSeguranca`, `TitularAfetado`, `RegistroAuditoria`, `Notificacao` |
| Casos de uso relacionados | UC-27 (gestão de solicitações), UC-31 (notificações), UC-28 (política), UC-30 (retenção, que respeita a guarda mínima) |
| Decisões aplicadas | DS-06, DS-10 (especificação suplementar) |
| Fontes | [Lista geral de requisitos](../../../analise/Lista_Geral_Requisitos.md), RF-063; [Dicionário de dados](../../../especificacao/Dicionario_de_Dados.md), `IncidenteSeguranca` |
