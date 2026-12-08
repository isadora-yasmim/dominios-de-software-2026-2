# UC-26 Gerenciar consentimentos

**Projeto:** Sistema Web de Feedback e Gestão de Competências
**Formato:** completo (Larman, cap. 6) · **Issue:** #95 · **Versão:** 1.1 · **Data:** 08/12/2026
**Responsável:** Verônica Ribeiro Oliveira Palmeira · **Revisora:** Ana Luísa Pereira dos Santos
**Prioridade:** Must · **Área:** Privacidade (LGPD) · [Diagrama](../Diagrama_Casos_de_Uso.md#46-privacidade-lgpd) · [Modelo e convenções](../Casos_de_Uso_Completos.md)


## Histórico de revisões

| Versão | Data | Descrição | Autora |
|---|---|---|---|
| 1.0 | 08/12/2026 | Versão inicial | Verônica Ribeiro Oliveira Palmeira |
| 1.1 | 08/12/2026 | Ajustes da revisão (#95): DS-05 retirada das decisões aplicadas, porque o tempo de sessão vale para todos os casos de uso e não é específico deste; DS-07 ligada à variação de uso por navegador (seção 10) | Verônica Ribeiro Oliveira Palmeira |

---

## 1. Escopo

Sistema Web de Feedback e Gestão de Competências.

## 2. Nível

Objetivo do usuário.

## 3. Ator principal

**Colaborador**, como titular de dados, para consentir ou revogar consentimento em funcionalidades opcionais.

## 4. Interessados e interesses

| Interessado | Interesse |
|---|---|
| **Colaborador (titular)** | Dar ou revogar consentimento de forma simples, sem perder acesso às funções obrigatórias do sistema |
| **Organização contratante (controladora)** | Demonstrar quando, para quê e em qual versão de termo o consentimento foi dado; respeitar revogação imediatamente |
| **Encarregado (DPO)** | Garantir transparência da base legal e coerência com o aviso de privacidade |
| **RH e gestores** | Não depender de consentimento para o tratamento principal de feedback e avaliação, conforme RN-012 |

## 5. Pré-condições

1. O Colaborador está autenticado (RF-003).
2. O aviso de privacidade e os termos de consentimento opcionais estão publicados (RF-053, RF-055).

## 6. Garantia de sucesso (pós-condições)

1. O consentimento escolhido ficou registrado com titular, finalidade opcional, data e versão do termo (RF-055).
2. Em caso de revogação, a funcionalidade opcional correspondente foi desativada para aquele titular.
3. O tratamento principal do sistema continua disponível, sem prejuízo ao colaborador (RN-012).
4. A operação foi registrada na trilha de auditoria (RNF-005).

## 7. Cenário de sucesso principal

1. O Colaborador pede para gerenciar consentimentos.
2. O Sistema mostra as funcionalidades opcionais com a descrição da finalidade, versão do termo e situação atual (consentido ou não).
3. O Colaborador escolhe consentir uma funcionalidade opcional.
4. O Sistema exibe o termo da versão vigente e pede confirmação explícita.
5. O Colaborador confirma.
6. O Sistema registra o consentimento com data/hora, versão do termo e finalidade.
7. O Sistema confirma o registro ao Colaborador e atualiza o status da funcionalidade.
8. O Sistema registra a operação na trilha de auditoria.

## 8. Extensões

**1a. O Colaborador chega por primeiro acesso (T-04).**

1. O Sistema abre os consentimentos opcionais após a leitura do aviso de privacidade.
2. O cenário continua no passo 2.

**3a. O Colaborador escolhe revogar consentimento já dado.**

1. O Sistema informa o efeito da revogação.
2. O Colaborador confirma.
3. O Sistema registra a revogação com data/hora e versão do termo originalmente aceito.
4. O Sistema desativa a funcionalidade opcional correspondente.
5. O cenário continua no passo 7.

**4a. O Colaborador cancela a ação.**

1. O Sistema não altera o consentimento.
2. O caso de uso termina.

**6a. O Sistema não consegue persistir o registro.**

1. O Sistema informa a falha e mantém o estado anterior.
2. O cenário volta ao passo 3.

## 9. Requisitos especiais

| Requisito | Como se aplica a este caso de uso |
|---|---|
| Consentimento opcional | O consentimento vale apenas para funções opcionais (RN-012) |
| Revogação simples | Revogar deve ser tão simples quanto consentir (RF-055) |
| Transparência | Termo, finalidade e versão exibidos em linguagem clara (RF-053, RNF-016) |
| Segurança | Sessão válida, HTTPS e trilha de auditoria para cada alteração (RNF-004, RNF-005, RNF-006) |
| Acessibilidade | Fluxo operável por teclado e leitor de tela (RNF-017 a RNF-023) |

## 10. Lista de variações de tecnologia e dados

1. Canal web em navegador, em computador ou celular (RNF-030, DS-07).
2. Persistência do consentimento com versionamento de termo (RF-055).
3. Notificação opcional de confirmação dentro do sistema.

## 11. Frequência de ocorrência

Baixa a média. Ocorre no primeiro acesso e quando o titular decide rever preferências de funcionalidades opcionais.

## 12. Decisões de especificação

| # | Questão | Decisão | Justificativa |
|---|---|---|---|
| UC26-D01 | Consentimento é exigido para usar o sistema? | Não. Só para funcionalidades opcionais | RN-012 proíbe condicionar o uso principal ao consentimento |
| UC26-D02 | Revogação afeta dados já tratados | Não retroage automaticamente; cessa novos usos opcionais e segue política legal vigente | Mantém coerência com LGPD e com RF-062/RN-011 |
| UC26-D03 | Como identificar a prova de consentimento | Guardar titular, finalidade, data/hora e versão do termo | RF-055 exige rastreabilidade do consentimento |

## 13. Rastreabilidade

| Tipo | Itens |
|---|---|
| Requisitos funcionais | RF-053, RF-055 |
| Requisitos não funcionais | RNF-004, RNF-005, RNF-006, RNF-016, RNF-017 a RNF-023, RNF-027, RNF-030, RNF-031 |
| Regras de negócio | RN-012, RN-013 |
| Entidades do modelo ER | `Consentimento`, `TermoConsentimento`, `RegistroAuditoria`, `Colaborador` |
| Casos de uso relacionados | UC-25 (origem de direitos), UC-27 (pedidos de titular), UC-28 (configuração de finalidades e termos) |
| Decisões aplicadas | DS-07, DS-10 (especificação suplementar) |
| Fontes | [Lista geral de requisitos](../../../analise/Lista_Geral_Requisitos.md), RF-053, RF-055, RN-012 |
