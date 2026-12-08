# <Título do documento>

<!--
Template de descrição de diagrama – Guia de padrões (docs/arquitetura/Padroes.md, #79).
Copie para docs/arquitetura/5-modelagem/<nivel>/ com o nome <ID>_<Titulo_Curto>.md
(ou <Prefixo>_<Titulo_Curto>.md se o arquivo tiver vários itens).
Substitua tudo o que está entre < > e apague este comentário.
Para vários diagramas no mesmo arquivo, repita a seção "<ID> – <Título>" para cada um.
-->

**Projeto:** Sistema Web de Feedback e Gestão de Competências (Trilha) · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Versão:** 1.0 · **Data:** <dd/mm/aaaa> · **Issue:** #<nº> · **Autor(a):** <Nome> · **Revisor(a):** <Nome>

| Item | Descrição |
|---|---|
| Tipo e natureza | <Por exemplo: diagrama UML de implantação, descritivo> |
| Propósito | <Que pergunta sobre o sistema este documento responde> |
| Público-alvo | <Quem lê: equipe de desenvolvimento, DBA, PO...> |
| Uso no documento final | Seção 5 – <N1, N2, N3 ou N4> |
| Identificadores | <`XXX-01` a `XXX-nn`> |

---

## <ID> – <Título do item>

| Campo | Valor |
|---|---|
| Identificador | <`XXX-01`> |
| Título | <Título do item> |
| Nível C4 · seção do PDF | <N1 – Contexto> · seção 5 |
| Propósito | <O que o diagrama mostra> |
| Público-alvo | <Quem lê o diagrama> |
| Autor(a) | <Nome completo> |
| Revisor(a) | <Nome completo> |
| Referências | <RF-xxx, RNF-xxx, RN-xxx, UC-xx, T-xx, ADR-xx, itens da 2ª etapa> |
| Fonte | [`<ID>_<Titulo_Curto>.puml`](<ID>_<Titulo_Curto>.puml) |
| Versão | 1.0 (<dd/mm/aaaa>) |

**Figura 1 – <Título do item> (<ID>).**

![<ID> – <Título do item>](img/<ID>_<Titulo_Curto>.png)

Fonte: elaborado pelo grupo (2026)<, com base em ADR-xx>.

### Descrição

<Um ou dois parágrafos: o que o diagrama mostra, como ler, qual é o recorte (o que ficou de fora e por quê).>

### Elementos

**Tabela 1 – Elementos do <ID>.** <Para que a tabela serve, em uma frase.>

| Elemento | Tipo | Responsabilidade | Referências |
|---|---|---|---|
| <Nome do elemento> | <node, componente, classe...> | <O que faz> | <ADR-xx, RF-xxx> |

### Decisões e observações

- <Decisão tomada neste diagrama que não vem de requisito nem de ADR, com a justificativa.>
- <Inconsistência encontrada com outro artefato e como foi resolvida (citar pelo ID).>

### Rastreabilidade

**Tabela 2 – Requisitos e decisões atendidos pelo <ID>.**

| Requisito ou decisão | Onde aparece no diagrama |
|---|---|
| <RNF-xxx> | <Elemento ou ligação> |

---

## Histórico de revisões

| Versão | Data | Autor(a) | Alteração |
|---|---|---|---|
| 1.0 | <dd/mm/aaaa> | <Nome> | Versão inicial (issue #<nº>) |
