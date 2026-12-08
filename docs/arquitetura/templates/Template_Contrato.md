# Contratos de operação

<!--
Template de contrato de operação – Guia de padrões (docs/arquitetura/Padroes.md, #79).
Formato: LARMAN, cap. 11, com o campo "Exceções" pedido pelo ADR-01 e pelo ADR-09 (#80).
Arquivo sugerido: docs/arquitetura/5-modelagem/n4-codigo/CTR_Contratos_de_Operacao.md
Cada CTR-0n corresponde ao DSeq-3n (diagrama de sequência da mesma operação, #104).
Substitua tudo o que está entre < > e apague este comentário.
-->

**Projeto:** Sistema Web de Feedback e Gestão de Competências (Trilha) · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Versão:** 1.0 · **Data:** <dd/mm/aaaa> · **Issue:** #105 · **Autor(a):** <Nome> · **Revisor(a):** <Nome>

| Item | Descrição |
|---|---|
| Tipo e natureza | Contratos de operação (Larman, cap. 11), documento textual e prescritivo |
| Propósito | Descrever, por pré e pós-condições, o efeito de cada operação de sistema sobre os objetos do domínio |
| Público-alvo | Equipe de desenvolvimento do back-end e revisores dos DSeq e do DCla |
| Uso no documento final | Seção 5 – N4 (Código) |
| Identificadores | `CTR-01` a `CTR-03` |

---

## <CTR-0n> – <Nome da operação em português>

| Campo | Valor |
|---|---|
| Identificador | <`CTR-01`> |
| Título | <Nome da operação em português> |
| Nível C4 · seção do PDF | N4 – Código · seção 5 |
| Propósito | <Que mudança de estado a operação provoca> |
| Público-alvo | Equipe de desenvolvimento do back-end |
| Autor(a) | <Nome completo> |
| Revisor(a) | <Nome completo> |
| Referências | <UC-xx (passo n), DSeq-3n, DCla-xx, RF-xxx, RN-xxx, ADR-xx> |
| Fonte | Este documento |
| Versão | 1.0 (<dd/mm/aaaa>) |

**Tabela 1 – Contrato <CTR-0n>.**

| Seção | Conteúdo |
|---|---|
| Operação | `<nomeOperacao>(<parametro>: <Tipo>, ...)` – método de `<ClasseService>` (DCla-xx) |
| Referências cruzadas | <UC-xx, passo n do fluxo principal; DSeq-3n; endpoint `<MÉTODO> /api/v1/<recurso>`> |
| Pré-condições | <Estado que precisa ser verdadeiro antes; por exemplo: o usuário tem sessão válida (ADR-08) e o perfil X (ADR-09)> |
| Pós-condições | Ver lista abaixo |
| Exceções | Ver Tabela 2 |

**Pós-condições** (no passado, descrevendo o estado depois da operação):

- **Criação de instância:** <uma instância `f` de `Feedback` e uma instância `v` de `VersaoFeedback` com `numero` = 1 foram criadas.>
- **Formação de associação:** <`f` foi associada ao `Colaborador` emissor e ao receptor (`Colaborador` ou `Equipe`); `v` foi associada a `f`.>
- **Modificação de atributo:** <`f.status` passou a `ENVIADO`; `f.enviado_em` passou a ser a data e hora atuais.>
- **Quebra de associação ou exclusão:** <se houver; senão, apague esta linha.>
- **Auditoria:** <registro criado na trilha de auditoria, conforme ADR-12; respeitar ADR-10 nos casos anônimos.>

**Tabela 2 – Exceções do <CTR-0n>.** Status HTTP conforme ADR-01 (*Problem Details*, RFC 9457) e ADR-09.

| Condição | Status HTTP | Efeito |
|---|---|---|
| Sessão ausente ou expirada | `401 Unauthorized` | Nenhuma alteração |
| Perfil sem permissão para a operação | `403 Forbidden` | Nenhuma alteração |
| Registro fora do escopo do usuário | `404 Not Found` | Nenhuma alteração; não confirma que o registro existe |
| <Regra de negócio violada (RN-xxx)> | <Status escolhido no DCla, por exemplo `422 Unprocessable Content`> | <Nenhuma alteração> |

---

## Histórico de revisões

| Versão | Data | Autor(a) | Alteração |
|---|---|---|---|
| 1.0 | <dd/mm/aaaa> | <Nome> | Versão inicial (issue #105) |
