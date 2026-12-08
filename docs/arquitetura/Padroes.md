# Guia de padrões da arquitetura

**Projeto:** Sistema Web de Feedback e Gestão de Competências (Trilha) · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Versão:** 1.4 · **Data:** 08/12/2026 · **Issue:** #79, #89, #82, #90 e #103 · **Autor:** Davi Augusto Ferreira de Carvalho · **Revisora:** Isadora Yasmim da Silva

| Item | Descrição |
|---|---|
| Tipo e natureza | Guia de padrões (documento normativo de uso interno), não é modelo do sistema |
| Propósito | Fixar, antes da modelagem, como cada item da arquitetura é identificado, descrito, desenhado e apresentado, para que o documento único seja consistente, rastreável e fácil de navegar |
| Público-alvo | Autores e revisores das issues #81 a #111 |
| Uso no documento final | Não entra no PDF. Orienta todos os artefatos das seções 1 a 5 e é a base do checklist de revisão (seção 9) |
| Identificadores | Define os prefixos `DImp`, `DPN`, `DCdu`, `DPac`, `PIhc`, `DCmp`, `DCD`, `DDC`, `DSeq`, `EOBD`, `DCla`, `CTR`, `PI` e `PC` (seção 2) |

---

## Sumário

1. [Estrutura de pastas e nomes de arquivos](#1-estrutura-de-pastas-e-nomes-de-arquivos)
2. [Identificadores](#2-identificadores)
3. [Cabeçalho padrão](#3-cabeçalho-padrão)
4. [Ferramenta, notação e estilo visual](#4-ferramenta-notação-e-estilo-visual)
5. [Imagens, figuras e tabelas](#5-imagens-figuras-e-tabelas)
6. [Citação entre artefatos](#6-citação-entre-artefatos)
7. [Modelos (templates)](#7-modelos-templates)
8. [Fluxo de trabalho](#8-fluxo-de-trabalho)
9. [Checklist de conformidade](#9-checklist-de-conformidade)
10. [Referências](#10-referências)
11. [Histórico de revisões](#11-histórico-de-revisões)

---

## 1. Estrutura de pastas e nomes de arquivos

As pastas seguem as seções 1 a 5 do enunciado, na mesma ordem do PDF. A seção 5 é dividida pelos quatro níveis do C4 adaptado. Os documentos transversais (planejamento, decisões, padrões e revisão) ficam na raiz de `docs/arquitetura/`.

```
docs/arquitetura/
├── Padroes.md                         # este guia (#79)
├── Autoria_e_Revisao.md               # planejamento e tabela autor × revisor (#78)
├── Decisoes_Arquiteturais.md          # ADR-01 a ADR-14 (#80)
├── Revisao_Final.md                   # revisão final da arquitetura (#110)
├── templates/
│   ├── estilo.puml                    # estilo comum, incluído por todos os .puml
│   ├── Template_Diagrama.puml         # esqueleto de diagrama
│   ├── Template_Diagrama.md           # descrição de diagrama
│   └── Template_Contrato.md           # contrato de operação
├── 1-introducao/                      # seção 1 (#81)
├── 2-stakeholders/                    # seção 2 (#82) e matriz da arquitetura (#106)
├── 3-rnf-mecanismos/                  # seção 3 (#83)
├── 4-ambiente-web/                    # seção 4 (#84, #85, #86)
└── 5-modelagem/                       # seção 5
    ├── n1-contexto/                   # DImp (#87), DPN (#88), DCdu (#89)
    │   └── img/
    ├── n2-containers/                 # DPac (#90), PIhc (#96)
    │   └── img/
    ├── n3-componentes/                # DCmp (#97, #98), ECBD (#99), DSeq entre componentes (#100, #101)
    │   └── img/
    └── n4-codigo/                     # EOBD (#102), DCla (#103), DSeq de operações (#104), CTR (#105)
        └── img/
```

Três artefatos continuam nas pastas da 1ª etapa, para não espalhar o mesmo tipo de arquivo em dois lugares:

| Artefato | Local | Motivo |
|---|---|---|
| Casos de uso completos (#91 a #95) | `docs/modelagem/casos-de-uso/completos/` | O [modelo dos casos de uso completos](../modelagem/casos-de-uso/Casos_de_Uso_Completos.md) define um arquivo por caso de uso nessa pasta, e os UC-08, UC-13, UC-14, UC-19 e UC-25 já estão lá |
| Telas usadas pelos PIhc (#96) | `docs/prototipacao/telas/` | As telas `T-xx` já foram exportadas do Figma para essa pasta; o PIhc referencia as telas, sem copiá-las |
| Referências e apêndices (#107, #108) | `docs/entrega/` | Pasta criada na issue #107 |

**Regras de nomes**

| Regra | Exemplo |
|---|---|
| Pastas em minúsculas, sem acento, com hífen (como na 1ª etapa) | `n3-componentes/` |
| Arquivos com um único item: `<ID>_<Titulo_Curto>` | `DImp-01_Implantacao.puml`, `DImp-01_Implantacao.md` |
| Arquivos com vários itens do mesmo tipo: `<Prefixo>_<Titulo_Curto>` | `DCdu_Casos_de_Uso.puml`, `DSeq_Componentes_Parte_1.md` |
| Título curto em `Palavras_Com_Inicial_Maiuscula`, sem acento nem espaço | `CTR-01_Registrar_Feedback.md` |
| Imagem gerada tem o mesmo nome do diagrama em `@startuml` e fica em `img/` | `img/DImp-01_Implantacao.png` |
| Textos das seções 1 a 4: nome do conteúdo | `4-ambiente-web/Ambiente_Operacional_Web.md` |

Pastas vazias levam um `.gitkeep`, como na 1ª etapa, para existirem no Git até receberem o primeiro arquivo.

---

## 2. Identificadores

Todo item da seção 5 tem um identificador único no formato **`<Prefixo>-<nn>`**, com dois dígitos (`DImp-01`). O identificador é a referência oficial do item em qualquer artefato, na matriz da arquitetura (#106) e no PDF.

**Tabela 1 – Prefixos, numeração e faixas reservadas.** As faixas evitam que dois autores trabalhando em paralelo usem o mesmo número.

| Prefixo | Item | Nível C4 | Numeração | Issue |
|---|---|---|---|---|
| `DImp` | Diagrama de implantação com atores | N1 | `DImp-01` | #87 |
| `DPN` | Diagrama de processo de negócio TO-BE | N1 | `DPN-01` a `DPN-04` | #88 |
| `DCdu` | Diagrama de casos de uso | N1 | `DCdu-01` visão geral; `DCdu-02` a `DCdu-08` as sete áreas, na ordem dos diagramas `UC_01` a `UC_07` da 1ª etapa | #89 |
| `UC` | Caso de uso completo | N2 | Mantém `UC-01` a `UC-31` da 1ª etapa, com o formato e a pasta da 1ª etapa | #91 a #95 |
| `DPac` | Diagrama de pacotes | N2 | `DPac-01`; vistas adicionais a partir de `DPac-02` | #90 |
| `PIhc` | Protótipo de IHC por caso de uso | N2 | Mesmo número do caso de uso: `PIhc-08` é o protótipo do `UC-08`; cita as telas pelo ID `T-xx` | #96 |
| `DCmp` | Diagrama de componentes | N3 | `DCmp-01` a `DCmp-09` back-end, com o número do pacote (Tabela 2); `DCmp-11` a `DCmp-19` front-end, na ordem do DPac-03: `nucleo`, `componentes` e as sete áreas | #97, #98 |
| `DCD` | Diagrama conceitual do ECBD (DCD/MER) de um pacote | N3 | `DCD-mm`, com `mm` = número do módulo (Tabela 2) | #99 |
| `DDC` | Dicionário de dados do ECBD de um pacote | N3 | `DDC-mm`, com `mm` = número do módulo (Tabela 2) | #99 |
| `DSeq` | Diagrama de sequência | N3 e N4 | `DSeq-01` a `DSeq-14` parte 1 (#100); `DSeq-15` a `DSeq-29` parte 2 (#101); `DSeq-31` a `DSeq-33` operações de classe (#104) | #100, #101, #104 |
| `EOBD` | Esquema operacional de banco de dados (tabelas, tipos e tamanhos) | N4 | `EOBD-mm`, com `mm` = número do módulo (Tabela 2) | #102 |
| `DCla` | Diagrama de classes de um componente | N4 | `DCla-01` a `DCla-20` back-end, sequencial na ordem dos módulos da Tabela 2 (um diagrama de API e aplicação e um ou dois de domínio por módulo, para manter 7 ± 2 elementos); `DCla-21` a `DCla-29` front-end, na ordem do DPac-03 | #103 |
| `CTR` | Contrato de operação (Larman, cap. 11) | N4 | `CTR-01` a `CTR-03`; `CTR-0n` corresponde a `DSeq-3n` | #105 |
| `PI` | Parte interessada (stakeholder) | Seção 2 | `PI-01` em diante | #82 |
| `PC` | Preocupação (concern) de parte interessada | Seção 2 | `PC-01` em diante | #82 |

**Tabela 2 – Número de cada módulo.** Usa a lista definitiva de módulos do [DPac-02](5-modelagem/n2-containers/DPac_Pacotes.md) (#90), que ajustou a proposta do ADR-01 (decisões D-01 a D-03 do DPac). O número vale para o DCmp do back-end (`DCmp-mm`), o DCD, o DDC e o EOBD do mesmo pacote.

| `mm` | Módulo | Área do modelo ER (#52) |
|---|---|---|
| 01 | `organizacao` | Seção 4 |
| 02 | `competencias` | Seção 5 |
| 03 | `feedback` | Seção 6 |
| 04 | `avaliacao` | Seção 7, exceto `VinculoConfidencial` |
| 05 | `desenvolvimento` | Seção 8, inclusive check-ins e indicadores |
| 06 | `analise` | Leitura das seções 6 a 8 (sem tabelas próprias; tem DCmp-06, mas não tem DCD, DDC nem EOBD) |
| 07 | `privacidade` | Seção 9 (LGPD e auditoria) e `VinculoConfidencial` (seção 7) |
| 08 | `notificacao` | Seção 9 (`Notificacao`, `PreferenciaNotificacao`) e tabela de saída de e-mails (ADR-06) |
| 09 | `compartilhado` | Nenhuma entidade do domínio; tabelas técnicas só no EOBD-09 |

Os pacotes do front-end não têm dados persistentes e usam os números `DCmp-11` a `DCmp-19`, na ordem do DPac-03: `nucleo` (11), `componentes` (12) e as áreas `acesso`, `administracao`, `feedback`, `avaliacao`, `desenvolvimento`, `paineis` e `privacidade` (13 a 19).

**Regras**

1. Um identificador nunca é reutilizado. Um item removido continua na tabela do seu arquivo com a situação `Retirado`.
2. Itens de vários diagramas no mesmo arquivo (por exemplo, os oito `DCdu`) recebem um identificador cada.
3. Os identificadores já existentes continuam valendo: `RF`, `RNF`, `RN`, `UC`, `T` (telas), `DS`, `M` (1ª etapa) e `ADR` (#80).
4. Itens que ainda não estão nesta tabela (por exemplo, um diagrama de atividades) recebem um prefixo novo, que é acrescentado aqui antes de ser usado.

---

## 3. Cabeçalho padrão

### 3.1 Cabeçalho do arquivo

Todo arquivo `.md` da 2ª etapa começa com o mesmo cabeçalho usado em #78 e #80: título, duas linhas de identificação e a tabela **Item × Descrição**.

```markdown
# <Título do documento>

**Projeto:** Sistema Web de Feedback e Gestão de Competências (Trilha) · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Versão:** 1.0 · **Data:** dd/mm/aaaa · **Issue:** #nn · **Autor(a):** Nome · **Revisor(a):** Nome

| Item | Descrição |
|---|---|
| Tipo e natureza | ... |
| Propósito | ... |
| Público-alvo | ... |
| Uso no documento final | Seção do PDF onde entra |
| Identificadores | Faixa de IDs deste arquivo |
```

### 3.2 Cabeçalho de cada item

Cada diagrama ou contrato abre com um título `### <ID> – <Título>` e uma tabela com os campos abaixo. O autor e o revisor são os da [tabela de autoria e revisão](Autoria_e_Revisao.md) (#78); pela regra 3 da seção 7 do enunciado, nunca são a mesma pessoa.

| Campo | Conteúdo |
|---|---|
| Identificador | `<Prefixo>-<nn>` (seção 2) |
| Título | Nome do item, igual ao do `###` |
| Nível C4 · seção do PDF | Por exemplo, `N1 – Contexto · seção 5` |
| Propósito | O que o item mostra e que pergunta ele responde |
| Público-alvo | Quem lê o item (por exemplo, equipe de desenvolvimento, PO, DBA) |
| Autor(a) | Nome completo |
| Revisor(a) | Nome completo |
| Referências | IDs de entrada e de itens relacionados: `RF`, `RNF`, `RN`, `UC`, `T`, `ADR` e itens da 2ª etapa |
| Fonte | Link para o arquivo-fonte (`.puml`, `.bpmn` ou nó do Figma) |
| Versão | Número e data da última alteração do item |

O campo **Referências** é a entrada da matriz de rastreabilidade da arquitetura (#106). Por isso, ele lista IDs, e não descrições.

---

## 4. Ferramenta, notação e estilo visual

### 4.1 Ferramenta e notação

Todos os diagramas são feitos em **PlantUML**, com notação **UML 2.5**, já usada no diagrama de casos de uso da 1ª etapa. O texto-fonte (`.puml`) é versionado no Git, o que permite revisar diagramas pelo *diff* do PR.

| Item | Diagrama UML no PlantUML |
|---|---|
| DImp | Implantação (`node`, `artifact`, `database`, `actor`) |
| DCdu | Casos de uso (`actor`, `usecase`, `rectangle`), em [`DCdu_Casos_de_Uso.puml`](5-modelagem/n1-contexto/DCdu_Casos_de_Uso.puml), que veio da 1ª etapa e já está no estilo deste guia |
| DPac | Pacotes (`package`) |
| DCmp | Componentes (`component`, interfaces fornecidas `()` e requeridas) |
| DCD e DCla | Classes (`class`, `enum`) |
| DSeq | Sequência, com `autonumber`; participantes com os nomes dos componentes do DCmp ou das classes do DCla |

**Exceções**, porque a ferramenta da notação exigida é outra:

| Item | Ferramenta | Motivo |
|---|---|---|
| DPN | BPMN 2.0 no [bpmn.io](https://demo.bpmn.io/); fonte `.bpmn` versionada | Mesma notação e editor dos processos AS-IS da 1ª etapa (#44), para que AS-IS e TO-BE sejam comparáveis |
| PIhc | Figma (arquivo da 1ª etapa, #50) | Protótipos de tela; a fonte é o link do nó no Figma e a imagem é a tela `T-xx` já exportada |
| DDC e EOBD | Tabelas Markdown | São dicionários e esquemas, não diagramas |

**Versão:** PlantUML 1.2026.10 ou superior, com Graphviz instalado (exigido pelos diagramas de implantação, componentes, pacotes e classes). Todos geram as imagens com o mesmo comando (seção 8).

### 4.2 Estilo comum

Todo `.puml` inclui o estilo comum logo depois de `@startuml`. Os arquivos ficam sempre um nível abaixo de `5-modelagem/`, então o caminho do `include` é o mesmo em todos:

```plantuml
@startuml DImp-01_Implantacao
!include ../../templates/estilo.puml
right footer DImp-01
...
@enduml
```

| Regra | Valor |
|---|---|
| Fonte | Arial, 13 pt (setas e rótulos: 12 pt; legenda: 11 pt) |
| Codificação | UTF-8. Rótulos em português com acentos; nomes de código (classes, pacotes, métodos) sem acento, como no ADR-01 |
| Título | Sem `title` no diagrama: o título fica na legenda da figura, no `.md` (seção 5). Na 1ª etapa os diagramas tinham `title`; agora ele sairia duplicado no PDF, acima da legenda da figura |
| Identificador | `right footer <ID>` no rodapé de toda imagem, para que ela continue rastreável quando for copiada para o PDF |
| Sombra | Desligada |
| Resolução | 150 dpi (definida em `estilo.puml`) |

### 4.3 Cores e legendas

As cores têm significado fixo. Ninguém usa outras cores sem acrescentá-las primeiro a esta tabela.

**Tabela 3 – Paleta dos diagramas.**

| Uso | Fundo | Borda | Como aplicar |
|---|---|---|---|
| Elemento do sistema | `#FFFFFF` | `#2F5597` | Padrão (sem estereótipo) |
| Sistema externo (e-mail, canal de denúncias, ADR-13) | `#F2F2F2` | `#7F7F7F` | Estereótipo `<<externo>>` |
| Elemento que guarda ou trata dado confidencial ou anônimo (ADR-10) | `#FBE5D6` | `#C55A11` | Estereótipo `<<confidencial>>` |
| Pacote ou agrupamento | `#FFFFFF` | `#9DA9BF` | Padrão de `package` |
| Nota | `#FFF2CC` | `#BF9000` | Padrão de `note` |
| Caso de uso de outra área, repetido só para mostrar uma relação (DCdu) | `#EEF2F8` | `#2F5597` | Cor no próprio caso de uso: `usecase "..." as UC08 #EEF2F8` |
| Setas | — | `#444444` | Padrão |

Todo diagrama que usa os estereótipos `<<externo>>` ou `<<confidencial>>`, ou qualquer símbolo que não seja UML padrão, tem uma **legenda** no canto inferior direito, no formato do [`Template_Diagrama.puml`](templates/Template_Diagrama.puml). Nos DSeq, os estereótipos aparecem só como texto, sem cor.

---

## 5. Imagens, figuras e tabelas

### 5.1 Formato das imagens

| Regra | Valor |
|---|---|
| Formato único dos diagramas | **PNG**, 150 dpi. Abre em qualquer editor usado para montar o PDF (#109) e é exibido pelo GitHub. Os diagramas da 1ª etapa tinham PNG e SVG; na 2ª etapa só o PNG é gerado |
| Local | Pasta `img/` ao lado do arquivo-fonte |
| Nome | O nome do diagrama em `@startuml`, igual a `<ID>_<Titulo_Curto>` |
| Geração | Sempre pelo comando da seção 8, nunca por captura de tela |
| Versionamento | A imagem é gerada de novo e entra no **mesmo commit** que altera o `.puml` |
| DPN | Exportado em PNG pelo bpmn.io, com o mesmo padrão de nome (como os AS-IS da 1ª etapa) |
| PIhc | Usa as telas `T-xx` em JPG de `docs/prototipacao/telas/`, como estão. Uma tela nova segue o padrão daquela pasta (exportação do Figma em JPG, nome `T-xx`) |

### 5.2 Figuras

A identificação fica acima da imagem e a fonte, abaixo, conforme a ABNT NBR 14724:

```markdown
**Figura 1 – Implantação do sistema com atores (DImp-01).**

![DImp-01 – Implantação do sistema com atores](img/DImp-01_Implantacao.png)

Fonte: elaborado pelo grupo (2026), com base no ADR-03, ADR-05 e ADR-14.
```

### 5.3 Tabelas

Mesmo formato usado em #80: título em negrito acima da tabela, seguido de uma frase que diz para que ela serve.

```markdown
**Tabela 1 – Elementos do DImp-01.** Lista os nós e o papel de cada um.
```

### 5.4 Numeração

1. No `.md`, figuras e tabelas são numeradas a partir de 1 **em cada arquivo**.
2. Na montagem do PDF (#109), a numeração passa a ser sequencial no documento inteiro.
3. Por isso, um arquivo nunca cita a figura de outro arquivo pelo número ("ver Figura 3"). A citação entre artefatos é sempre pelo identificador ("ver DCmp-01"), que não muda.

---

## 6. Citação entre artefatos

| Regra | Exemplo |
|---|---|
| Citar sempre pelo ID, em texto simples | "O componente de vínculo confidencial (DCmp-03, ADR-10)…" |
| Link para outro arquivo: caminho relativo | `[DImp-01](../n1-contexto/DImp-01_Implantacao.md)` |
| Link para a 1ª etapa: usar a estrutura atual de `docs/` (README, "Estrutura do repositório") | `[Lista Geral](../analise/Lista_Geral_Requisitos.md)` |
| Nomes de módulos, classes, entidades e esquemas em código | `feedback` (módulo, ADR-01), `FeedbackService` (classe), `Feedback` e `VersaoFeedback` (entidades do ER), `confidencial` (esquema, ADR-05) |
| Elemento novo, que não vem de requisito nem de ADR | Registrar a justificativa na seção "Decisões e observações" do item |

---

## 7. Modelos (templates)

| Arquivo | Uso |
|---|---|
| [`templates/estilo.puml`](templates/estilo.puml) | Estilo comum. Incluído por todos os diagramas; não é editado pelos autores |
| [`templates/Template_Diagrama.puml`](templates/Template_Diagrama.puml) | Ponto de partida de um diagrama: `include`, rodapé com ID e legenda |
| [`templates/Template_Diagrama.md`](templates/Template_Diagrama.md) | Descrição de um diagrama: cabeçalho do item, figura, descrição, elementos e rastreabilidade |
| [`templates/Template_Contrato.md`](templates/Template_Contrato.md) | Contrato de operação no formato do Larman (cap. 11), com as exceções do ADR-01 e do ADR-09 |

Para começar um item: copie o template para a pasta do nível, renomeie conforme a seção 1 e substitua os campos entre `< >`.

---

## 8. Fluxo de trabalho

O fluxo é o mesmo do README: uma branch por issue (`<nº>-<descricao-curta>`), commits que citam a issue, PR com `Closes #<nº>` e aprovação do revisor da [tabela de autoria](Autoria_e_Revisao.md) antes do merge.

**Gerar as imagens** (na raiz do repositório; o `-o img` grava cada PNG na pasta `img/` ao lado do seu `.puml`):

```bash
java -DPLANTUML_LIMIT_SIZE=8192 -jar plantuml.jar -charset UTF-8 -tpng -o img "docs/arquitetura/5-modelagem/**.puml"
```

O `PLANTUML_LIMIT_SIZE` evita que diagramas grandes sejam cortados com a resolução de 150 dpi. A pasta `templates/` fica de fora porque não está em `5-modelagem/`.

---

## 9. Checklist de conformidade

O revisor confere estes itens no PR, além do conteúdo e do checklist de consistência do Apêndice 2 do enunciado.

| # | Verificação |
|---|---|
| 1 | Arquivos na pasta do nível certo e com nome no padrão da seção 1 |
| 2 | Cada item tem identificador da faixa da Tabela 1, sem repetir número já usado |
| 3 | Cabeçalho do arquivo (3.1) e cabeçalho de cada item (3.2) completos; autor diferente do revisor |
| 4 | Campo **Referências** com IDs que existem (`RF`, `RNF`, `RN`, `UC`, `T`, `ADR` ou itens da 2ª etapa) |
| 5 | `.puml` com `!include ../../templates/estilo.puml`, sem `title` e com `right footer <ID>` |
| 6 | Só cores da Tabela 3; legenda presente quando há estereótipos ou cores |
| 7 | PNG em `img/` gerado pelo comando da seção 8 e atualizado no mesmo commit do `.puml` |
| 8 | Figuras e tabelas com identificação acima e, nas figuras, fonte abaixo |
| 9 | Nenhuma citação de figura de outro arquivo pelo número |
| 10 | Nomes de elementos coerentes com os itens vizinhos (DImp ↔ DPac ↔ DCmp ↔ DCla ↔ DSeq) e com o modelo ER (#52) |
| 11 | Referências do arquivo presentes em `docs/entrega/Referencias.md` e uso de IA registrado no Apêndice II: `python3 scripts/verificar_referencias.py <arquivo>` termina sem pendências |

---

## 10. Referências

- ABNT. *NBR 14724: Informação e documentação – Trabalhos acadêmicos – Apresentação*. Rio de Janeiro: ABNT, 2011. Identificação e fonte de ilustrações e tabelas.
- BROWN, S. [The C4 model for visualising software architecture](https://c4model.com/). Níveis de contexto, containers, componentes e código.
- LARMAN, C. *Utilizando UML e Padrões: uma introdução à análise e ao projeto orientados a objetos e ao desenvolvimento iterativo*. 3. ed. Porto Alegre: Bookman, 2007. Cap. 11 (contratos de operação).
- OMG. [Unified Modeling Language (UML), versão 2.5.1](https://www.omg.org/spec/UML/2.5.1). 2017.
- PLANTUML. [Guia de referência da linguagem](https://plantuml.com/guide).

**Fontes internas do projeto**

- [Planejamento e tabela de autoria e revisão](Autoria_e_Revisao.md) (#78).
- [Decisões arquiteturais e stack](Decisoes_Arquiteturais.md) (#80): ADR-01 (módulos e camadas), ADR-09, ADR-10 e ADR-13.
- Diagrama de casos de uso da 1ª etapa (#47): estilo visual de origem deste guia.

**Uso de inteligência artificial**

- ANTHROPIC. Claude (modelo Claude Opus 5.5). Disponível em: https://claude.ai. Acesso em: 07 dez. 2026. Usado para redigir a primeira versão deste guia a partir da issue #79 e dos artefatos das issues #78 e #80. Questão: Apêndice II, Seção II.5 ([Apêndice II](../entrega/apendices/Apendice_II_Prompts_IA.md)).
- ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para atualizar a Tabela 2 (número de cada módulo) e a numeração dos DCmp com os pacotes do DPac (#90). Questão: Apêndice II, Seção II.10 ([Apêndice II](../entrega/apendices/Apendice_II_Prompts_IA.md)).
- ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para revisar o PR #130 e trocar a citação da tabela de numeração do DPac pela ordem do DPac-03 na numeração dos DCmp do front-end (regra 3 da seção 5.4). Questão: Apêndice II, Seção II.11 ([Apêndice II](../entrega/apendices/Apendice_II_Prompts_IA.md)).
- ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para atualizar a faixa de identificadores dos DCla na Tabela 1, junto com os diagramas de classes DCla-01 a DCla-29 (#103). Questão: Apêndice II, Seção II.16 ([Apêndice II](../entrega/apendices/Apendice_II_Prompts_IA.md)).

A lista consolidada do projeto está em [Referências](../entrega/Referencias.md).

---

## 11. Histórico de revisões

| Versão | Data | Autor(a) | Alteração |
|---|---|---|---|
| 1.0 | 07/12/2026 | Davi Augusto Ferreira de Carvalho | Versão inicial: estrutura de pastas, identificadores, cabeçalho padrão, estilo PlantUML, regras de figuras e tabelas e templates (issue #79) |
| 1.1 | 08/12/2026 | Davi Augusto Ferreira de Carvalho | Tabela 3: cor de caso de uso de outra área (DCdu); seção 4.1: fonte do DCdu na pasta n1-contexto (issue #89) |
| 1.2 | 08/12/2026 | Davi Augusto Ferreira de Carvalho | Tabela 1 e cabeçalho: prefixos `PI` e `PC` da seção 2 (issue #82) |
| 1.3 | 08/12/2026 | Isadora Yasmim da Silva | Tabela 2 atualizada com os módulos definitivos do DPac (#90): `notificacao` (08) e `compartilhado` (09), check-in em `desenvolvimento` e `VinculoConfidencial` em `privacidade`; numeração dos DCmp ligada aos pacotes na Tabela 1, com os DCmp do front-end na ordem do DPac-03 |
| 1.4 | 08/12/2026 | Isadora Yasmim da Silva | Tabela 1: faixas dos DCla do back-end (`DCla-01` a `DCla-20`) e do front-end (`DCla-21` a `DCla-29`) (issue #103) |
