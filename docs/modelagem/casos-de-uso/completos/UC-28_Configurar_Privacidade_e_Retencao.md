# UC-28 Configurar privacidade e retenção

**Projeto:** Sistema Web de Feedback e Gestão de Competências
**Formato:** completo (Larman, cap. 6) · **Issue:** #95 · **Versão:** 1.1 · **Data:** 08/12/2026
**Responsável:** Verônica Ribeiro Oliveira Palmeira · **Revisora:** Ana Luísa Pereira dos Santos
**Prioridade:** Must · **Área:** Privacidade (LGPD) · [Diagrama](../Diagrama_Casos_de_Uso.md#46-privacidade-lgpd) · [Modelo e convenções](../Casos_de_Uso_Completos.md)


## Histórico de revisões

| Versão | Data | Descrição | Autora |
|---|---|---|---|
| 1.0 | 08/12/2026 | Versão inicial | Verônica Ribeiro Oliveira Palmeira |
| 1.1 | 08/12/2026 | Ajustes da revisão (#95): DS-07 ligada à variação de uso por navegador (seção 10), com o RNF-030 na rastreabilidade | Verônica Ribeiro Oliveira Palmeira |

---

## 1. Escopo

Sistema Web de Feedback e Gestão de Competências.

## 2. Nível

Objetivo do usuário.

## 3. Ator principal

**Administrador**.

## 4. Interessados e interesses

| Interessado | Interesse |
|---|---|
| **Administrador** | Configurar categorias de dados, finalidades, bases legais e retenção sem intervenção de código |
| **Encarregado (DPO)** | Garantir coerência entre política aplicada, aviso de privacidade e atendimento ao titular |
| **Organização contratante** | Cumprir LGPD com política auditável de retenção e inventário de tratamento |
| **Titular de dados** | Saber por quanto tempo cada categoria de dado é mantida |

## 5. Pré-condições

1. O Administrador está autenticado com perfil autorizado (RF-003).
2. O sistema possui categorias de dados cadastráveis e política de retenção habilitada (RF-054, RF-062).

## 6. Garantia de sucesso (pós-condições)

1. As categorias de dados possuem finalidade e base legal registradas (RF-054).
2. A política de retenção por categoria está configurada com prazo e ação (eliminação ou anonimização) (RF-062).
3. Exceções de bloqueio judicial permanecem preservadas.
4. As configurações ficam disponíveis para exportação de inventário e para execução automática (UC-30).
5. Alterações ficam registradas na trilha de auditoria.

## 7. Cenário de sucesso principal

1. O Administrador pede para configurar privacidade e retenção.
2. O Sistema mostra as categorias de dados, finalidades, bases legais e prazos atuais.
3. O Administrador seleciona uma categoria.
4. O Administrador informa ou atualiza finalidade e base legal.
5. O Administrador define o prazo de retenção e a ação ao vencer o prazo (anonimizar ou eliminar).
6. O Sistema valida coerência mínima das configurações.
7. O Administrador confirma a atualização.
8. O Sistema salva as configurações e registra a alteração na trilha de auditoria.
9. O Sistema atualiza a configuração disponível para UC-30.

## 8. Extensões

**3a. O Administrador cria nova categoria de dado.**

1. O Sistema exige finalidade e base legal antes de permitir retenção.
2. O cenário continua no passo 5.

**5a. A categoria está sob regra de bloqueio judicial.**

1. O Sistema permite configurar retenção, mas marca que dados bloqueados não serão eliminados automaticamente.
2. O cenário continua no passo 6.

**6a. Prazo inválido ou ação não permitida.**

1. O Sistema informa o erro e sugere correção.
2. O cenário volta ao passo 5.

**7a. O Administrador cancela a alteração.**

1. O Sistema mantém a configuração anterior.
2. O caso de uso termina.

## 9. Requisitos especiais

| Requisito | Como se aplica a este caso de uso |
|---|---|
| Inventário de tratamento | Finalidade e base legal por categoria devem ser exportáveis (RF-054) |
| Retenção por categoria | Política configurável com ação automática ao vencimento (RF-062) |
| Prazo padrão de negócio | Considerar padrão de 5 anos como base inicial, podendo ajustar por política (RN-011) |
| Segurança e auditoria | Somente administrador autorizado altera a política; toda alteração é auditável (RNF-001, RNF-005) |
| Linguagem e transparência | Configuração deve refletir textos claros no aviso de privacidade (RF-053, RNF-016) |

## 10. Lista de variações de tecnologia e dados

1. Configuração via interface web administrativa (T-54), em navegador, em computador ou celular (RNF-030, DS-07).
2. Exportação de inventário em formato estruturado para apoio ao RIPD.
3. Aplicação automática posterior pelo UC-30.

## 11. Frequência de ocorrência

Baixa. Normalmente ocorre na implantação, em mudanças legais/políticas internas e em revisões periódicas de governança.

## 12. Decisões de especificação

| # | Questão | Decisão | Justificativa |
|---|---|---|---|
| UC28-D01 | Quem altera retenção | Apenas Administrador | RF-054 e RF-062 definem gestão administrativa centralizada |
| UC28-D02 | Como tratar bloqueio judicial | Bloqueio impede eliminação automática mesmo após prazo | Coerência com RF-062 |
| UC28-D03 | Como integrar com execução automática | Configuração salva deve alimentar UC-30 sem intervenção manual adicional | Evita divergência entre política definida e execução prática |

## 13. Rastreabilidade

| Tipo | Itens |
|---|---|
| Requisitos funcionais | RF-053, RF-054, RF-062 |
| Requisitos não funcionais | RNF-001, RNF-005, RNF-016, RNF-030, RNF-031, RNF-034 |
| Regras de negócio | RN-011, RN-012, RN-013 |
| Entidades do modelo ER | `CategoriaDado`, `CompartilhamentoDados`, `BloqueioLegal`, `ConfiguracaoOrganizacao`, `RegistroAuditoria` |
| Casos de uso relacionados | UC-25, UC-27, UC-30 |
| Decisões aplicadas | DS-07, DS-10 (especificação suplementar) |
| Fontes | [Lista geral de requisitos](../../../analise/Lista_Geral_Requisitos.md), RF-054, RF-062, RN-011 |
