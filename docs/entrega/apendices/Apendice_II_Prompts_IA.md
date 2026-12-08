# Apêndice II – Prompts de inteligência artificial

**Projeto:** Sistema Web de Feedback e Gestão de Competências · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Versão:** 1.17 · **Issue:** #107 · **Autora:** Isadora Yasmim da Silva · **Revisora:** Ana Luísa Pereira dos Santos

| Item | Descrição |
|---|---|
| Tipo e natureza | Apêndice documental (registro de uso de IA), não é modelo do sistema |
| Propósito | Guardar o prompt completo de cada uso de IA citado nas [referências](../Referencias.md), como pede a seção 8 do enunciado |
| Público-alvo | Docente/PO e integrantes do grupo |
| Uso no documento final | Apêndice II do PDF (issue #109). Cada seção é citada na referência correspondente como "Questão: Apêndice II, Seção II.n" |

---

## Como ler este apêndice

- Cada seção corresponde a uma sessão de trabalho com a ferramenta e a uma referência da [seção 8 das referências](../Referencias.md#8-uso-de-inteligência-artificial).
- Os prompts estão **literais**, na ordem de envio, com a grafia original (inclusive erros de digitação). Foram copiados do registro local da sessão do Claude Code, e não reescritos de memória.
- Não foram incluídos os avisos automáticos que a extensão do editor anexa às mensagens (arquivo aberto ou trecho selecionado), porque não foram digitados pela integrante.
- O resultado de cada sessão foi revisado pela autora do artefato e é revisado por outro integrante no pull request da issue.
- Um comentário invisível `<!-- sessao: ... -->` guarda o identificador da sessão. O verificador de referências usa essa marca para saber se uma sessão que alterou documentos já foi registrada aqui.

---

## II.1 Modelo de domínio e entidade-relacionamento (#52)
<!-- sessao: 03f8d5cf-5b55-4aad-84ce-a3c42c3d0df1 -->

| Campo | Valor |
|---|---|
| Referência | REF-90 |
| Ferramenta | ANTHROPIC. Claude Code, modelo Claude Opus 5.5. https://claude.com/claude-code |
| Data de acesso | 17 nov. 2026 |
| Integrante | Isadora Yasmim da Silva |
| Artefato | [Modelo de domínio e ER](../../modelagem/modelo-dados/Modelo_Dominio_ER.md), versão 1.0 |
| O que a IA fez | Redigiu o modelo e os diagramas em Mermaid a partir da issue e dos artefatos da 1ª etapa. As decisões M-07, M-08 e M-09 foram tomadas pela equipe e informadas nas mensagens 2 e 3 |

**Mensagem 1**

```text
faça a issue 52, use o mermeid pra gerar o diagrama
```

**Mensagem 2** (resposta a perguntas da ferramenta)

```text
Se coletamos a data de nascimento ou só marcamos "menor de idade": coletamos a data de nascimento
Se o resultado consolidado do ciclo é guardado ao encerrar ou calculado a cada consulta: guardado
```

**Mensagem 3**

```text
vamos manter no perfil junto, mas sinalizado que foi em grupo
```

**Mensagem 4**

```text
ótimo, mas você colocou co autoria em tudo, pode tirar, você não pode aparecer como colaborador no github
```

---

## II.2 Planejamento da 2ª etapa e tabela de autoria e revisão (#78)
<!-- sessao: 16e7c2e6-c3ca-4fdb-977f-79c1e1a79ad8 -->

| Campo | Valor |
|---|---|
| Referência | REF-91 |
| Ferramenta | ANTHROPIC. Claude Code, modelo Claude Opus 5.5. https://claude.com/claude-code |
| Data de acesso | 19 nov. 2026 |
| Integrante | Isadora Yasmim da Silva |
| Artefato | Planejamento da 2ª etapa e tabela de autoria e revisão (`docs/arquitetura/Autoria_e_Revisao.md`, PR #114) e seção da 2ª etapa no README |
| O que a IA fez | Redigiu o planejamento e a distribuição de autores e revisores a partir da issue; as mensagens seguintes trazem as decisões do grupo e pedidos de gestão do repositório (PR em rascunho, cartões do Kanban) |

**Mensagem 1**

```text
faça a issue 78
```

**Mensagem 2**

```text
sobre as pendencias: 1- ainda vamos fazer, 2- confirmada, pode colocar nas issues os respectivos revisores, 3- já enviei o convite, mas a professora ainda não aceitou(por isso estamos mantendo o repositorio publico), 4- ainda vamos criar o discord
```

**Mensagem 3**

```text
criei o servidor no discord, o convite pra professora vai ficar pendente até ela compartilhar o usuário dela
```

**Mensagem 4**

```text
crie a pr e deixe como draft, além disso colocque o card em doing
```

**Mensagem 5**

```text
pronto
```

**Mensagem 6**

```text
você comitou o claudelocal.md? ele deve permanecer somente local, não deve estr no repositorio remoto
```

**Mensagem 7**

```text
mova os cards das issue 79, 80, 107 e 108 para coluna a fazer
```

---

## II.3 Decisões arquiteturais e stack tecnológica (#80)
<!-- sessao: 83fa3ce0-f32f-4293-936d-81fbb0bce5c8 -->

| Campo | Valor |
|---|---|
| Referência | REF-92 |
| Ferramenta | ANTHROPIC. Claude Code, modelo Claude Opus 5.5. https://claude.com/claude-code |
| Data de acesso | 22 nov. 2026 |
| Integrante | Isadora Yasmim da Silva |
| Artefato | Decisões arquiteturais ([`docs/arquitetura/Decisoes_Arquiteturais.md`](../../arquitetura/Decisoes_Arquiteturais.md)), versão 1.0 |
| O que a IA fez | Redigiu a primeira versão do documento (stack e ADR-01 a ADR-14) a partir da issue e dos artefatos da 1ª etapa. A escolha das tecnologias foi proposta pela ferramenta e está marcada no documento para confirmação do grupo na revisão |

**Mensagem 1**

```text
implemente a issue 80
```

**Mensagem 2** (resposta à pergunta "Quer que eu faça o push e abra o PR com `Closes #80`, indicando a Verônica como revisora?")

```text
sim
```

---

## II.4 Referências consolidadas, Apêndice II e verificador de referências (#107)
<!-- sessao: ffda9879-0202-4deb-9c6a-35677e947342 -->

| Campo | Valor |
|---|---|
| Referência | REF-93 |
| Ferramenta | ANTHROPIC. Claude Code, modelo Claude Opus 5.5. https://claude.com/claude-code |
| Data de acesso | 22 nov. 2026 |
| Integrante | Isadora Yasmim da Silva |
| Artefato | [Referências](../Referencias.md), este apêndice e [`scripts/verificar_referencias.py`](../../../scripts/verificar_referencias.py) |
| O que a IA fez | Reuniu as referências que já estavam nas seções de referências dos artefatos, sem acrescentar fontes novas; transcreveu os prompts das sessões anteriores a partir dos registros locais; escreveu o script que aponta referências e prompts ainda não registrados. Depois, a pedido da integrante (mensagem 2), reorganizou as pastas de `docs/` por etapa e corrigiu os links entre os documentos |

**Mensagem 1**

```text
implemente a issue 107, não invente nenhuma referencia, como o trabalho ainda está sendo contruido coloque as que já temos e arrume uma forma de toda vez que uma nova referencia for usada o claude code adicionar ela automaticamente nas referencias
```

**Mensagem 2**

```text
voce colocou na pasta arquitetura, nao faz sentido, coloque em outro lugar, além disso aproveite e organize a estrutura de pastas do repositório para ficar mais organizado, pois alguns alquivps estáo muito soltos
```

---

## II.5 Guia de padrões da arquitetura (#79)
<!-- sessao: session_01WnN31k5FLom81C8SBsUho2 -->

| Campo | Valor |
|---|---|
| Referência | REF-94 |
| Ferramenta | ANTHROPIC. Claude, modelo Claude Opus 5.5. https://claude.ai |
| Data de acesso | 07 dez. 2026 |
| Integrante | Davi Augusto Ferreira de Carvalho |
| Artefato | Guia de padrões (`docs/arquitetura/Padroes.md`), templates em `docs/arquitetura/templates/` e estrutura de pastas da arquitetura |
| O que a IA fez | Analisou a issue e as branches #78, #80 e #107 e redigiu o guia, o estilo PlantUML e os templates. Depois conferiu e ajustou o guia ao que já existe no repositório (mensagem 2) e o adaptou ao merge dos PRs #115 e #116, trazendo as referências e esta seção para o PR do #79 (mensagem 3) |

**Mensagem 1**

```text
Analise o status do repositorio para fazer a seguinte issue: https://github.com/isadora-yasmim/dominios-de-software-2026-2/issues/79
Siga os padrões arquiteturais e academicos do projeto
```

**Mensagem 2**

```text
Verifique se os padrões e templates estão todos de acordos com os documentos/diagramas/etc ja previamente no repositorio
```

**Mensagem 3**

```text
A main recebeu um novo merge, verifique se há algo novo há se adaptar
```

---

## II.6 Diagrama de implantação com atores (#87)
<!-- sessao: session_01WnN31k5FLom81C8SBsUho2 -->

| Campo | Valor |
|---|---|
| Referência | REF-95 |
| Ferramenta | ANTHROPIC. Claude, modelo Claude Opus 5.5. https://claude.ai |
| Data de acesso | 07 e 08 dez. 2026 |
| Integrante | Davi Augusto Ferreira de Carvalho |
| Artefato | DImp-01 (`docs/arquitetura/5-modelagem/n1-contexto/DImp-01_Implantacao.puml` e `.md`) e cor de artefato confidencial em `docs/arquitetura/templates/estilo.puml` |
| O que a IA fez | Levantou as issues do integrante que já podiam ser feitas (mensagens 1 e 2) e redigiu o DImp-01 e sua descrição a partir da issue #87 e dos ADR-03 a ADR-06 e ADR-10 a ADR-14 (mensagem 3). Depois, redigiu a descrição do PR no formato dos PRs do grupo (mensagem 4) e conferiu o DImp-01 com as seções 3 e 4 (#83 a #86), acrescentando os vínculos com elas e o caminho do DImp-01 no README (mensagem 5). Preparou uma versão do `.puml` com o estilo embutido para gerar o PNG no site do PlantUML (mensagem 6) e aplicou os ajustes pedidos na revisão do PR #126: layout compacto, registro dos 7 ± 2 elementos e nota solta (mensagem 7). A imagem PNG foi gerada pelo integrante no PlantUML, a partir do `.puml` |

**Mensagem 1**

```text
Veja quais das issues atrelada a mim estão disponiveis para ser feita
```

**Mensagem 2**

```text
Analise novamente o repositorio para ver o estado e ver qual issue está mais propensa a ser feita
```

**Mensagem 3**

```text
Começe a 87
```

**Mensagem 4**

```text
Faça o PR mais parecido com os outros prs dos meus colegas
```

**Mensagem 5**

```text
Analise o estado atual e veja se os arquivos da issue 87 estao condizentes
```

**Mensagem 6**

```text
nao estou conseguindo baixar, é nescessario fazer esse comando?
```

**Mensagem 7**

```text
Antes de começar os comitts dessa, a isadora pediu mudanças na pr https://github.com/isadora-yasmim/dominios-de-software-2026-2/pull/126, verifique elas
```

---

## II.7 Diagramas de casos de uso (#89)
<!-- sessao: session_01WnN31k5FLom81C8SBsUho2 -->

| Campo | Valor |
|---|---|
| Referência | REF-96 |
| Ferramenta | ANTHROPIC. Claude, modelo Claude Opus 5.5. https://claude.ai |
| Data de acesso | 08 dez. 2026 |
| Integrante | Davi Augusto Ferreira de Carvalho |
| Artefato | DCdu-01 a DCdu-08 (`docs/arquitetura/5-modelagem/n1-contexto/DCdu_Casos_de_Uso.puml` e `.md`), com ajustes no diagrama de casos de uso da 1ª etapa, no guia de padrões, na revisão final da 1ª etapa e no README |
| O que a IA fez | Verificou o que a issue pedia e o que já estava feito, comparou os casos de uso com as decisões arquiteturais e com o DImp-01 (mensagem 1), moveu e adaptou o `.puml` ao guia de padrões e redigiu a descrição dos DCdu (mensagem 2). As imagens PNG foram geradas pelo integrante no PlantUML, a partir do `.puml` |

**Mensagem 1**

```text
Analise se está tudo certo para fazer a issue 89
```

**Mensagem 2**

```text
Pode começar, e instalei o plantuml em C:\Program Files\plantuml, testei o comando java -jar plantuml-1.2026.10.jar -testdot e deu certo
```

---

## II.8 Seção 2 – Partes interessadas e preocupações (#82)
<!-- sessao: session_01WnN31k5FLom81C8SBsUho2 -->

| Campo | Valor |
|---|---|
| Referência | REF-97 |
| Ferramenta | ANTHROPIC. Claude, modelo Claude Opus 5.5. https://claude.ai |
| Data de acesso | 08 dez. 2026 |
| Integrante | Davi Augusto Ferreira de Carvalho |
| Artefato | Seção 2 (`docs/arquitetura/2-stakeholders/Stakeholders_e_Preocupacoes.md`) e prefixos `PI` e `PC` no guia de padrões |
| O que a IA fez | Verificou as entradas da issue no repositório (mensagem 1) e redigiu a seção: partes interessadas, preocupações e matriz parte interessada × preocupação × requisito × modelo, a partir do Documento Visão, da Lista Geral e das decisões arquiteturais (mensagem 2). Depois, aplicou os ajustes pedidos na revisão do PR #128 (mensagem 3) |

**Mensagem 1**

```text
Verifique se está tudo correto para começar a issue https://github.com/isadora-yasmim/dominios-de-software-2026-2/issues/82
```

**Mensagem 2**

```text
Pode começar agora
```

**Mensagem 3**

```text
Analise as mudanças pedidas em https://github.com/isadora-yasmim/dominios-de-software-2026-2/pull/128
```

---

## II.9 Casos de uso completos UC-15 a UC-18 (#93)
<!-- sessao: session_01WnN31k5FLom81C8SBsUho2 -->

| Campo | Valor |
|---|---|
| Referência | REF-98 |
| Ferramenta | ANTHROPIC. Claude, modelo Claude Opus 5.5. https://claude.ai |
| Data de acesso | 08 dez. 2026 |
| Integrante | Davi Augusto Ferreira de Carvalho |
| Artefato | `docs/modelagem/casos-de-uso/completos/UC-15` a `UC-18` e as linhas correspondentes em `Casos_de_Uso_Completos.md` |
| O que a IA fez | Verificou as entradas da issue e propôs três decisões de especificação (mensagem 1): liberação dos resultados no UC-15, encerramento só por pessoa e aviso ao emissor conforme o modo de identificação. O integrante concordou com as três, e a IA redigiu os quatro casos de uso no modelo do grupo (mensagem 2). Depois, atualizou a branch com a `main` e resolveu os conflitos nas referências, no Apêndice II e no índice dos casos de uso (mensagem 3). Por fim, aplicou os ajustes pedidos na revisão do PR #135: novo merge com a `main` mantendo todas as linhas do índice, passo 1 do UC-16 e extensão 10a do UC-15 (mensagem 4) |

**Mensagem 1**

```text
Veja se está tudo em ordem para começar a https://github.com/isadora-yasmim/dominios-de-software-2026-2/issues/93
```

**Mensagem 2**

```text
Concordo com as tres, pode começar
```

**Mensagem 3**

```text
Atualize para eu abrir a pr
```

**Mensagem 4**

```text
Veja as mudanças que minha colega pediu no pr https://github.com/isadora-yasmim/dominios-de-software-2026-2/pull/135
```

---

## II.10 Diagramas de pacotes (#90)
<!-- sessao: adc1d86b-9ae6-4405-8d32-30368fd43de5 -->

| Campo | Valor |
|---|---|
| Referência | REF-99 |
| Ferramenta | ANTHROPIC. Claude Code, modelo Claude Opus 5.5. https://claude.com/claude-code |
| Data de acesso | 08 dez. 2026 |
| Integrante | Isadora Yasmim da Silva |
| Artefato | DPac-01 a DPac-03 (`docs/arquitetura/5-modelagem/n2-containers/DPac-0n_*.puml`, imagens em `img/` e `DPac_Pacotes.md`); Tabela 1 e Tabela 2 do guia de padrões (`docs/arquitetura/Padroes.md`); citações de DCmp em `docs/arquitetura/3-rnf-mecanismos/README.md`, `docs/arquitetura/4-ambiente-web/Browser_Servidor_HTTP.md` e `Sessao_Estado.md` |
| O que a IA fez | Atualizou a `main` local, criou a branch da issue e redigiu os três diagramas de pacotes e sua descrição a partir da issue #90, dos ADR-01 a ADR-13, do modelo ER, dos casos de uso e do protótipo. Propôs a lista definitiva de módulos (com notificações em módulo próprio, check-ins em `desenvolvimento` e vínculo confidencial em `privacidade`, para evitar ciclos), as regras de dependência e a numeração dos pacotes usada pelos DCmp, ECBD e EOBD, e atualizou a Tabela 2 do guia de padrões (mensagem 1). Depois, alinhou à nova numeração as citações de DCmp das seções 3 e 4 e corrigiu, na issue #97, a lista de sistemas externos conforme o ADR-13 (mensagem 2). Por fim, gerou as imagens com o PlantUML 1.2026.10, baixado pela integrante, como pede a seção 4.1 do guia de padrões (mensagem 3), e fez o commit e abriu o PR da issue (mensagem 4) |

**Mensagem 1**

```text
implemente a issue 90, mas antes atualize a main local
```

**Mensagem 2** (resposta aos pontos de atenção apontados ao fim da mensagem 1: versão do PlantUML, números de DCmp nas seções 3 e 4 e sistema externo "calendário" na issue #97)

```text
vamos corrigir esses pontos de atenção primeiro
```

**Mensagem 3**

```text
já baixei o jar, pode gerar as imagens
```

**Mensagem 4** (resposta à pergunta "Quer que eu faça o commit, o push e abra o PR com `Closes #90`?")

```text
sim, pode fazer o commit e abrir o PR
```

---

## II.11 Revisão do PR dos diagramas de pacotes (#90, PR #130)
<!-- sessao: f2243633-7ded-4d56-be8a-e18aae4dd4d6 -->

| Campo | Valor |
|---|---|
| Referência | REF-100 |
| Ferramenta | ANTHROPIC. Claude Code, modelo Claude Opus 5.5. https://claude.com/claude-code |
| Data de acesso | 08 dez. 2026 |
| Integrante | Isadora Yasmim da Silva |
| Artefato | DPac-01 a DPac-03 (`docs/arquitetura/5-modelagem/n2-containers/`: `.puml`, imagens em `img/` e `DPac_Pacotes.md`); `docs/arquitetura/Padroes.md`; ADR-01 em `docs/arquitetura/Decisoes_Arquiteturais.md`; citações do DPac em `docs/arquitetura/3-rnf-mecanismos/README.md`, `docs/arquitetura/4-ambiente-web/Browser_Servidor_HTTP.md` e `Sessao_Estado.md` |
| O que a IA fez | Revisou o PR #130, conferindo os DPac com o modelo ER, o protótipo, os casos de uso, o ADR-01, o guia de padrões e o DImp-01, e apontou os problemas encontrados (mensagem 1). Depois, aplicou as correções na branch: interface `ConsultaCiclo` para o feedback formal (D-07), `analise` entre os módulos usados pela área `feedback` do front-end, citações entre arquivos pelo identificador ou pela seção (regra 3 da seção 5.4 do guia de padrões), DCD-08 e DDC-08 na D-05, nota no ADR-01 apontando para o DPac-02, seta `notificacao → compartilhado` e legenda no DPac-02 e posição da seta da API no DPac-01 e no DPac-03, com as imagens geradas de novo no PlantUML (mensagem 2) |

**Mensagem 1**

```text
revise a pr 130
```

**Mensagem 2**

```text
pode corrigir os itens na branch
```

---

## II.12 Protótipos de IHC por caso de uso (#96)

| Campo | Valor |
|---|---|
| Referência | REF-101 |
| Ferramenta | ANTHROPIC. Claude, modelo Claude Opus 5.5. https://claude.ai |
| Data de acesso | 08 dez. 2026 |
| Integrante | Júlia de Souza Nascimento |
| Artefato | Telas do protótipo no Figma (`docs/prototipacao/telas/`) usadas no [PIhc-01 a PIhc-31](../../arquitetura/5-modelagem/n2-containers/PIhc_Prototipos_IHC.md) |
| O que a IA fez | Revisou as telas feitas pela integrante, apontando o que faltava nelas e os pontos dos casos de uso que ainda não tinham sido desenhados no Figma. As telas foram desenhadas e ajustadas pela integrante no Figma |

**Mensagem 1** (grafia corrigida pela integrante)

```text
Revise se as telas que eu fiz estão faltando algo e se teve algum ponto que eu esqueci de desenhar no Figma.
```

---

## II.13 ECBD – diagramas conceituais e dicionários de classes (#99)
<!-- sessao: session_01AMqANZHeFXSFPFoo2iLFPZ -->

| Campo | Valor |
|---|---|
| Referência | REF-102 |
| Ferramenta | ANTHROPIC. Claude Code, modelo Claude Opus 5.5. https://claude.com/claude-code |
| Data de acesso | 08 dez. 2026 |
| Integrante | Ana Luísa Pereira dos Santos |
| Artefato | DCD-01 a DCD-08 e DDC-01 a DDC-08 (`docs/arquitetura/5-modelagem/n3-componentes/`: `DCD_Diagramas_Conceituais.puml` e `.md`, imagens em `img/` e `DDC_Dicionarios_de_Classes.md`); caminho do ECBD no `README.md` |
| O que a IA fez | Leu o guia de padrões, o DPac, o modelo ER e o dicionário de dados e gerou, por programa, os sete diagramas conceituais (um por módulo com dados persistentes) e os sete dicionários de classes a partir do ER e do dicionário, sem alterar classes nem atributos. Conferiu que as 56 classes e os atributos do DCD e do DDC são os mesmos, verificou que as imagens do ER já estavam na versão 1.2 e listou as pendências do modelo apontadas por outros artefatos, sem aplicá-las |

**Mensagem 1**

```text
temos q fazer essa nossa: ECBD – Esquema conceitual de banco de dados (DCD/MER + DDC) #99
Open
Open
[ECBD – Esquema conceitual de banco de dados (DCD/MER + DDC)](https://github.com/isadora-yasmim/dominios-de-software-2026-2/issues/99#top)
#99
Description
[isadora-yasmim](https://github.com/isadora-yasmim)
opened [3w ago](https://github.com/isadora-yasmim/dominios-de-software-2026-2/issues/99#issue-6475080702)
Owner
Base: [Modelo_Dominio_ER.md](https://github.com/isadora-yasmim/dominios-de-software-2026-2/blob/main/docs/modelagem/modelo-dados/Modelo_Dominio_ER.md) e [Dicionario_de_Dados.md](https://github.com/isadora-yasmim/dominios-de-software-2026-2/blob/main/docs/Dicionario_de_Dados.md). Um ECBD para cada pacote com dados persistentes em [#90](https://github.com/isadora-yasmim/dominios-de-software-2026-2/issues/90).

* DCD sem operações ou MER, por área (organização, competências, feedbacks, ciclos, metas/planos, LGPD)
DDC: descrição de cada classe de dados e de seus atributos
Toda classe do DCD/MER está no DDC e vice-versa (consistência, item a)
Regerar as imagens da pasta `img/` (ainda na versão 1.0 do modelo)
Manter o tratamento do anonimato (seção 10 do modelo ER)

Artefato: ECBD (DCD/MER + DDC)
Autor(a): Ana Luísa Pereira dos Santos · Revisor(a): Isadora Yasmim da Silva (regra 3 do enunciado: a mesma pessoa não pode ser autora e revisora do mesmo item)
Branch: `<nº-da-issue>-<descricao-curta>` · PR com `Closes #<nº>` e aprovação de outro integrante.
```

---

## II.14 EOBD – esquemas operacionais de banco de dados (#102)
<!-- sessao: session_01AMqANZHeFXSFPFoo2iLFPZ -->

| Campo | Valor |
|---|---|
| Referência | REF-103 |
| Ferramenta | ANTHROPIC. Claude Code, modelo Claude Opus 5.5. https://claude.com/claude-code |
| Data de acesso | 08 dez. 2026 |
| Integrante | Ana Luísa Pereira dos Santos |
| Artefato | EOBD-01 a EOBD-05, EOBD-07 a EOBD-09 (`docs/arquitetura/5-modelagem/n4-codigo/EOBD_Esquemas_Operacionais.md`) e scripts SQL em `docs/arquitetura/eobd/`; caminho do EOBD no `README.md` |
| O que a IA fez | Leu o ADR-05 e os demais ADR, o DPac, o DDC e o dicionário de dados e gerou, por programa, as tabelas do PostgreSQL (tipos, chaves, índices e restrições) e os 12 scripts SQL a partir do DDC, sem alterar classes nem atributos. Acrescentou as tabelas técnicas pedidas pelos ADR (sessões, trava das rotinas, caixa de saída de e-mails e códigos de recuperação), descreveu o tratamento físico do anonimato e aplicou os scripts num banco PostgreSQL local para conferir a sintaxe, as permissões e os casos de restrição. Depois, aplicou os ajustes pedidos na revisão (mensagem 2): chaves adiáveis entre colaborador e equipe, mínimo de respondentes a partir de 3, regra de horário da disponibilidade, restrição única duplicada, índices redundantes e condição do período do ciclo |

**Mensagem 1**

```text
EOBD – Esquema operacional de banco de dados
 #102

Open

Open
EOBD – Esquema operacional de banco de dados
#102
Description
@isadora-yasmim
isadora-yasmim
opened 3w ago
Owner
Para cada ECBD de #99.


Tabelas com atributos, tipos e tamanhos no SGBD escolhido em Definir a stack tecnológica e registrar as decisões arquiteturais #80

Chaves primárias, estrangeiras, índices e restrições (NOT NULL, UNIQUE, CHECK)

Tratamento físico do anonimato e de dados pessoais (criptografia, separação de tabelas)

(Opcional) script DDL em docs/arquitetura/eobd/
Artefato: EOBD

Autor(a): Ana Luísa Pereira dos Santos · Revisor(a): Verônica Ribeiro Oliveira Palmeira (regra 3 do enunciado: a mesma pessoa não pode ser autora e revisora do mesmo item)

Branch: <nº-da-issue>-<descricao-curta> · PR com Closes #<nº> e aprovação de outro integrante.

vamos fazer essa agr
```

**Mensagem 2** (revisão do PR do EOBD, colada pela integrante)

```text
tivemos esses comentarios: Oi, Ana! Revisei o EOBD e os 12 scripts. O trabalho está muito bom: o tratamento físico do anonimato está bem justificado, e as decisões D-04, D-13 e D-14 deixam claro o que ainda depende do grupo. Apliquei os scripts num banco vazio e eles rodaram sem erro, com 62 tabelas e 113 chaves estrangeiras, como diz o documento. Mesmo assim, encontrei alguns pontos para corrigir antes do merge:
1. Não dá para cadastrar o primeiro colaborador nem a primeira equipe (bloqueante)
`colaborador.equipe_id` é `NOT NULL` com FK para `equipe`, e `equipe.gestor_id` é `NOT NULL` com FK para `colaborador`. Como as FKs do `V010` não são adiáveis, a primeira linha de cada tabela sempre fica sem a outra para referenciar. Testei as três formas e todas falham:

* inserir a equipe primeiro: viola `fk_equipe_gestor_id`;
* inserir o colaborador primeiro: viola `fk_colaborador_equipe_id`;
* inserir os dois na mesma transação: viola `fk_equipe_gestor_id` do mesmo jeito.

Colocar as FKs no `V010` só resolve a criação das tabelas, não a inclusão dos dados. Com isso, o UC-01 e a importação do UC-02 não funcionam num banco novo. Sugestão: declarar `fk_equipe_gestor_id` (ou `fk_colaborador_equipe_id`) como `DEFERRABLE INITIALLY DEFERRED`, para as duas linhas entrarem na mesma transação, e explicar isso na D-06.
2. `modalidade_ciclo.min_respondentes` aceita 1 (anonimato)
O `V005` tem `CHECK (min_respondentes >= 1)`, mas o DDC-04 diz que o valor "herda o valor da organização (RN-005). Não pode ser menor que ele", e `configuracao_organizacao.min_respondentes` nunca é menor que 3. Hoje o banco aceita uma modalidade `ANONIMO` ou `CONFIDENCIAL` com mínimo 1, e é exatamente esse mínimo que a própria seção de anonimato aponta como a proteção que resta (parágrafo "Risco que continua"). Sugestão: `CHECK (min_respondentes >= 3)` e ajustar a linha do mecanismo 7 na Tabela 89.
3. `disponibilidade_agenda` sem a regra `inicio < fim`
O DDC-03 tem "Anterior a `fim`" e "Posterior a `inicio`", e a D-07 diz que as regras que o banco consegue garantir viraram `CHECK`. Essa ficou de fora: inseri um horário com `fim` antes de `inicio` e o banco aceitou. Sugestão: `CONSTRAINT ck_disponibilidade_agenda_periodo CHECK (fim > inicio)`, também na tabela de restrições do EOBD-03.
4. `UNIQUE` duplicada em `plano_acao`
O `V006` declara a mesma restrição duas vezes: `uk_plano_acao_feedback_id UNIQUE (feedback_id)` e `uk_plano_acao_feedback UNIQUE (feedback_id)`. O documento lista só a `uk_plano_acao_feedback`. Basta remover a `uk_plano_acao_feedback_id` do script.
5. Ajustes menores

* Índices redundantes no `V011`: `ix_convite_avaliacao_avaliador_id` repete a coluna do índice parcial `ix_convite_avaliacao_avaliador_id_parcial`, e `ix_notificacao_destinatario_id` repete a do `ix_notificacao_destinatario_id_parcial`. Se o índice completo for para a FK, dá para manter só ele e tirar o parcial, ou explicar na tabela de índices por que os dois ficam.
* `ck_ciclo_avaliacao_periodo`: a condição `data_fim IS NULL OR ...` não tem efeito, porque `data_fim` é `NOT NULL`. Pode ficar só `data_fim >= data_inicio`.

Depois dessas correções, principalmente a 1 e a 2, aprovo. Qualquer dúvida, me chama!
```

---

## II.15 Diagramas de componentes do frontend (#98)

| Campo | Valor |
|---|---|
| Referência | REF-104 |
| Ferramenta | ANTHROPIC. Claude Code, modelo Claude Opus 5.5. https://claude.com/claude-code |
| Data de acesso | 08 dez. 2026 |
| Integrante | Júlia de Souza Nascimento |
| Artefato | DCmp-11 a DCmp-19 e `DCmp_Frontend.md` em `docs/arquitetura/5-modelagem/n3-componentes/` |
| O que a IA fez | Explicou a primeira versão dos nove diagramas de componentes do frontend e da descrição consolidada, e aplicou os ajustes pedidos na revisão da PR #138. |

---

## II.16 Diagramas de classes dos componentes (#103)
<!-- sessao: 631eae52-24ca-4bd2-806d-d6047998c3e3 -->

| Campo | Valor |
|---|---|
| Referência | REF-105 |
| Ferramenta | ANTHROPIC. Claude Code, modelo Claude Opus 5.5. https://claude.com/claude-code |
| Data de acesso | 08 dez. 2026 |
| Integrante | Isadora Yasmim da Silva |
| Artefato | DCla-01 a DCla-29 (`docs/arquitetura/5-modelagem/n4-codigo/DCla_Backend.puml`, `DCla_Frontend.puml`, imagens em `img/`, `DCla_Backend.md` e `DCla_Frontend.md`); Tabela 1 do guia de padrões (`docs/arquitetura/Padroes.md`) |
| O que a IA fez | Atualizou a `main` local, criou a branch da issue e leu a issue #103, os DCmp (#97, #98), o DCD e o DDC (#99), o EOBD (#102), o DPac (#90) e as decisões arquiteturais (#80). Redigiu os 29 diagramas de classes em PlantUML (20 do backend, divididos em API e aplicação e domínio para manter 7 ± 2 elementos, e 9 do frontend), com atributos, operações, visibilidade, multiplicidades e restrições de integridade em nota (entre elas a RN-004/RN-006 no plano de ação), as descrições com a correspondência entre as 62 tabelas do EOBD e as classes, e as operações candidatas aos DSeq (#104) e contratos (#105). Gerou as imagens com o PlantUML 1.2026.10 e atualizou a faixa dos DCla no guia de padrões (mensagem 1). Depois, fez o commit e abriu o PR da issue (mensagem 2) |

**Mensagem 1**

```text
implemente a issue 103
```

**Mensagem 2** (resposta à pergunta "Quer que eu faça o commit e abra o PR com `Closes #103`?")

```text
sim, pode fazer o commit e abrir o PR
```

---

## II.17 Diagramas de sequência entre componentes – parte 1 (#100)
<!-- sessao: session_01WnN31k5FLom81C8SBsUho2 -->

| Campo | Valor |
|---|---|
| Referência | REF-106 |
| Ferramenta | ANTHROPIC. Claude, modelo Claude Opus 5.5. https://claude.ai |
| Data de acesso | 08 dez. 2026 |
| Integrante | Davi Augusto Ferreira de Carvalho |
| Artefato | `DSeq-01` a `DSeq-12` (`.puml`) e `DSeq_Componentes_Parte_1.md` em `docs/arquitetura/5-modelagem/n3-componentes/`; uso da REF-106 nas referências |
| O que a IA fez | Leu a issue, o guia de padrões, os DCmp do back-end e do front-end, o ECBD, o EOBD, os casos de uso UC-06 a UC-16 e UC-31 e as decisões arquiteturais. Redigiu os doze diagramas de sequência, a tabela de mensagens entre componentes, a tabela de classes do ECBD e as decisões e inconsistências encontradas (mensagem 1). As imagens foram geradas pelo integrante com o comando do guia de padrões. Depois, verificou o PR #141: refez o commit sobre a `main` reescrita e trocou a revisora para Verônica Ribeiro Oliveira Palmeira, como ela pediu na revisão, inclusive na tabela de autoria (mensagem 2). Por fim, renumerou o registro para REF-106 e II.17, como combinado com o PR #140, e verificou se era preciso refazer o histórico local por causa da reescrita da `main` (mensagens 3 e 4) |

**Mensagem 1**

```text
Faça a issue https://github.com/isadora-yasmim/dominios-de-software-2026-2/issues/100
```

**Mensagem 2**

```text
Verifique o estado da https://github.com/isadora-yasmim/dominios-de-software-2026-2/pull/141
```

**Mensagem 3**

```text
Ela colocou outro comentario, verifique se foi corrigido Mais uma correção, além do nome da revisora: esta PR e a [#140](https://github.com/isadora-yasmim/dominios-de-software-2026-2/pull/140) (DCla, [#103](https://github.com/isadora-yasmim/dominios-de-software-2026-2/issues/103)) usavam a mesma numeração. Combinamos lá que a [#140](https://github.com/isadora-yasmim/dominios-de-software-2026-2/pull/140) fica com a REF-105, a seção II.16 e as versões 1.10 do `Referencias.md` e 1.12 do `Apendice_II_Prompts_IA.md`. A Isa já deixou a REF-106 e a II.17 reservadas para esta PR.
Então, aqui, por favor:

* `Referencias.md`: REF-105 → REF-106, e a linha do histórico passa para a versão 1.11;
* `Apendice_II_Prompts_IA.md`: seção II.16 → II.17, e a linha do histórico passa para a versão 1.13;
* trocar as menções a REF-105 e II.16 no `DSeq_Componentes_Parte_1.md` (seção 18) e na descrição da PR.

Depois do merge da [#140](https://github.com/isadora-yasmim/dominios-de-software-2026-2/pull/140) vai dar conflito nesses dois arquivos. Na resolução, é só manter as duas entradas, cada uma com o seu número.
```

**Mensagem 4**

```text
outra coisa, minha colega recomendou dar git reset --hard para corrigir um erro que ela tinha cometido (fez o claude aparecer como colaborador), veja se precisa fazer isso aqui tambem
```

---

## II.18 Revisão e correção do PR dos diagramas de classes (#103, PR #140)
<!-- sessao: dc496c7d-91d9-432d-b35b-91fbf364b8a6 -->

| Campo | Valor |
|---|---|
| Referência | REF-107 |
| Ferramenta | ANTHROPIC. Claude Code, modelo Claude Opus 5.5. https://claude.com/claude-code |
| Data de acesso | 08 dez. 2026 |
| Integrante | Isadora Yasmim da Silva |
| Artefato | DCla-05, DCla-06, DCla-10 e DCla-13 (`docs/arquitetura/5-modelagem/n4-codigo/DCla_Backend.puml`, `DCla_Backend.md` e imagens em `img/`) |
| O que a IA fez | Revisou o PR #140: conferiu as 62 tabelas do EOBD com a Tabela 12, os nomes dos DTOs entre frontend e backend e as imagens geradas de novo com o PlantUML 1.2026.10, e apontou os problemas encontrados (mensagem 1). Depois, estendeu ao modo anônimo a restrição de emissor oculto do `Feedback` (DCla-06) e do plano de ação (DCla-13, `FeedbackResumo.emissorOculto`), ajustou a nota e o texto do DCla-05, gerou de novo as imagens dos DCla-05, DCla-06, DCla-10 (que estava desatualizada) e DCla-13, mesclou a `main` reescrita na branch mantendo o conteúdo do PR e manteve a numeração combinada com a revisora (REF-105 e II.16 neste PR; REF-106 e II.17 no PR #141) (mensagem 2) |

**Mensagem 1**

```text
revise a pr 140
```

**Mensagem 2**

```text
corrija os pontos maiores e o que a veronica pediu, além disso resolva os conflitos que está dando com a main
```

---

## II.19 Diagramas de sequência de operações de classe (#104)
<!-- sessao: eb42af56-ebfe-40f6-a5de-bef1c760cf3c -->

| Campo | Valor |
|---|---|
| Referência | REF-108 |
| Ferramenta | ANTHROPIC. Claude Code, modelo Claude Opus 5.5. https://claude.com/claude-code |
| Data de acesso | 08 dez. 2026 |
| Integrante | Isadora Yasmim da Silva |
| Artefato | DSeq-31 a DSeq-33 (`docs/arquitetura/5-modelagem/n4-codigo/DSeq-31_Registrar_Feedback.puml`, `DSeq-32_Responder_Avaliacao.puml`, `DSeq-33_Consolidar_Resultados_Ciclo.puml`, imagens em `img/` e `DSeq_Operacoes_de_Classe.md`); DCla-08 e DCla-11 (`DCla_Backend.puml`, `DCla_Backend.md` e imagens) |
| O que a IA fez | Leu a issue #104, os DCla do backend (#103), os casos de uso UC-08, UC-14 e UC-16, o ADR-10, o DDC (#99) e os DSeq entre componentes do PR #141 (#100), criou a branch da issue a partir da `origin/main` e redigiu os três diagramas de sequência das operações `registrarFeedback`, `responderAvaliacao` e `consolidarResultadosCiclo` em PlantUML, com as classes do componente, as chamadas a outros componentes, as transações e as exceções com o status HTTP, e a descrição com os insumos para os contratos (#105), as decisões D-01 a D-09 e as inconsistências I-01 a I-04. Acrescentou ao DCla-11 a operação `medicoesDoCiclo` e ao DCla-08 os parâmetros `questionarios` e `medicoes` de `ConsolidadorResultados.consolidar`, e gerou as imagens com o PlantUML 1.2026.10 (mensagem 1). Depois, registrou a mensagem 2 nesta seção, fez o commit e abriu o PR da issue (mensagem 2). Por fim, aplicou a revisão da Verônica no PR #143: mesclou a `main` com o PR #141, resolveu os conflitos em `Referencias.md` (REF-01, REF-26 e REF-55 com as duas listas de "Usada em"; versão 1.12) e no Apêndice II (versão 1.14) e ligou a citação dos DSeq entre componentes ao arquivo já mesclado (mensagem 3). Depois, respondeu no PR #143 o comentário da revisora, dizendo como cada ponto foi atendido (mensagem 4) |

**Mensagem 1**

```text
implemente a issue 104
```

**Mensagem 2** (resposta à pergunta "Quer que eu faça o commit e abra o PR com `Closes #104`, com a Verônica como revisora?")

```text
sim, pode fazer o commit e abrir o PR
```

**Mensagem 3**

```text
arrume o que a veronica pediu e os conflitos
```

**Mensagem 4**

```text
sim, responda o comentário da veronica
```

---

## II.20 Contratos de operação e revisão dos PRs #140, #141 e #143 (#105)
<!-- sessao: e53f411d-797b-441f-aa0d-3f2f781162e7 -->

| Campo | Valor |
|---|---|
| Referência | REF-109 |
| Ferramenta | ANTHROPIC. Claude Code, modelo Claude Opus 5.5. https://claude.com/claude-code |
| Data de acesso | 08 dez. 2026 |
| Integrante | Verônica Ribeiro Oliveira Palmeira |
| Artefato | CTR-01 a CTR-03 (`docs/arquitetura/5-modelagem/n4-codigo/CTR_Contratos_de_Operacao.md`); comentários de revisão nos PRs #140, #141 e #143 |
| O que a IA fez | Revisou o PR #141 (DSeq entre componentes, parte 1) e, a pedido, comentou no PR o nome da revisora que faltava trocar (mensagens 1 e 2). Revisou o PR #140 (DCla), apontou que ele e o PR #141 usavam a mesma REF-105 e a mesma seção II.16 e comentou a renumeração proposta (mensagem 3); conferiu a correção da autora e comentou no PR #141 a renumeração para REF-106 e II.17 (mensagens 4 e 5); conferiu a correção do PR #141 (mensagem 6). Revisou o PR #143 (DSeq de operações), apontou o conflito de versões no histórico das referências e do Apêndice II e conferiu a correção (mensagens 7 e 8). Por fim, leu a issue #105, o modelo de contrato do guia de padrões, os DSeq-31 a DSeq-33, os DCla, o EOBD, os casos de uso UC-08, UC-14 a UC-16 e as decisões arquiteturais, criou a branch da issue a partir da `origin/main` e redigiu os três contratos, com responsabilidades, referências cruzadas, pré e pós-condições, exceções com status HTTP, notas técnicas, decisões D-01 a D-04 e inconsistências I-01 a I-04; atualizou a REF-01 e a REF-23 e registrou esta seção (mensagens 9 e 10). Os comentários nos PRs foram publicados na conta da integrante, depois de cada pedido dela |

**Mensagem 1**

```text
revisa a PR:https://github.com/isadora-yasmim/dominios-de-software-2026-2/pull/141 ,se n estiver ok coloque um comentário falando as correções como se fosse eu, n se coloque como coautor ok,  se estiver ok reponda falando isso mas ainda n de merge, seja rápido
```

**Mensagem 2**

```text
comenta
```

**Mensagem 3**

```text
agora corrija essa: https://github.com/isadora-yasmim/dominios-de-software-2026-2/pull/140
```

**Mensagem 4**

```text
a Isa arrumou ve se esta de acordo com o comentario la do git
```

**Mensagem 5** (resposta à pergunta "Posto na PR #141 um comentário pedindo ao Davi para mudar a numeração para REF-106, II.17 e versões 1.11/1.13?")

```text
posta
```

**Mensagem 6**

```text
ve se a do Davi agr ta ok
```

**Mensagem 7**

```text
https://github.com/isadora-yasmim/dominios-de-software-2026-2/pull/143 agora revise esse
```

**Mensagem 8**

```text
ve se a da Isa pod emergear
```

**Mensagem 9** (os dois textos colados não chegaram à ferramenta, que pediu o número da issue)

```text
Agora faça a minha: [Pasted text #1 +4 lines] que é: [Pasted text #2 +14 lines]. abra uma brach faça as mudanças e abra PR, coloque somente eu como    
  autora, nada de se colocar como coautor  , faça direito
```

**Mensagem 10** (o texto colado é a descrição da issue #105)

```text
é a: Contratos de operação – 3 exemplos
Verônica
Libera: #106 que é: 

Contratos de operação (Larman, cap. 11) – 3 exemplos
 #105

Open
Description
@isadora-yasmim
isadora-yasmim
opened 3w ago
Owner
Um contrato para cada operação dos DSeq de #104, no formato do exemplo do anexo do enunciado.


Contrato 1

Contrato 2

Contrato 3
Cada contrato: nome e assinatura, responsabilidades, referências cruzadas (casos de uso, componentes, atributos de qualidade), pré-condições, pós-condições (instâncias criadas/alteradas, associações formadas, atributos modificados), exceções e notas técnicas.

Artefato: CTR-01 a CTR-03

Autor(a): Verônica Ribeiro Oliveira Palmeira · Revisor(a): Isadora Yasmim da Silva (regra 3 do enunciado: a mesma pessoa não pode ser autora e revisora do mesmo item)

Branch: <nº-da-issue>-<descricao-curta> · PR com Closes #<nº> e aprovação de outro integrante.
```

---

## II.21 DSeq entre componentes, parte 2 (#101)
<!-- sessao: session_01AMqANZHeFXSFPFoo2iLFPZ -->

| Campo | Valor |
|---|---|
| Referência | REF-110 |
| Ferramenta | ANTHROPIC. Claude Code, modelo Claude Sonnet 5.5. https://claude.com/claude-code |
| Data de acesso | 08 dez. 2026 |
| Integrante | Ana Luísa Pereira dos Santos |
| Artefato | DSeq-15 a DSeq-29 e `DSeq_Componentes_Parte_2.md` em `docs/arquitetura/5-modelagem/n3-componentes/`; linha 16 do `README.md` |
| O que a IA fez | Leu o guia de padrões, os DCmp, o DDC, o EOBD, os ADR-06 a ADR-13 e os casos de uso UC-01, UC-02, UC-18 a UC-23, UC-25, UC-27 e UC-30. Propôs os 15 diagramas de sequência entre componentes (login em quatro diagramas, organização, desenvolvimento, painéis e privacidade), escreveu o código PlantUML, gerou as imagens e a descrição consolidada e montou a tabela de cobertura das classes do ECBD. Apontou na descrição as pendências que dependem do grupo. Depois, aplicou os ajustes das duas revisões (mensagens 2 e 3): branch refeita sobre a main, REF-110 e Seção II.20 no lugar dos números do #104, DSeq-27 com 8 participantes e chamadas pela interface `DadosDoTitular`, nomes das operações conforme os DCla, legenda em todos os diagramas, tipos de aviso que faltam em `TipoNotificacao`, cobertura das classes e referências da notação |

**Mensagem 1**

```text
DSeq entre componentes – Autenticação, organização, planos, painéis e LGPD
 #101

Login com verificação em duas etapas;
Cadastro e importação por planilha (UC-01, UC-02);
Criar e acompanhar plano de ação, metas e check-in (UC-18 a UC-21);
Consultar painéis (UC-22, UC-23);
Pedido de titular e aplicação da política de retenção (UC-25, UC-27, UC-30);
Toda classe do ECBD aparece em algum DSeq (consistência, item e) – conferir junto com DSeq entre componentes – Feedback e ciclo de avaliação #100.

Artefato: DSeq entre componentes – parte 2.
Autor(a): Ana Luísa Pereira dos Santos · Revisor(a): Davi Augusto Ferreira de Carvalho

vamos fazer essa
```

**Mensagem 2** (revisão do Davi, colada pela integrante)

```text
tivemos esse comentario: Os 15 DSeq estão bons: imagens geradas, componentes e interfaces batem com os DCmp, e o login segue o ADR-07. Antes de aprovar: (1) a branch tem o histórico antigo da main, inclusive o commit [54a9def](https://github.com/isadora-yasmim/dominios-de-software-2026-2/commit/54a9def29bcba51cbb35bbccde08db82a0eab9c7) com o Claude como autor, que voltaria no merge; dá para recriar a branch a partir da origin/main e trazer só os arquivos da [#101](https://github.com/isadora-yasmim/dominios-de-software-2026-2/issues/101) (git checkout -b 101-dseq-parte2-v2 origin/main e git checkout 101-dseq-parte2 -- <arquivos da [#101](https://github.com/isadora-yasmim/dominios-de-software-2026-2/issues/101)>); (2) com o [#141](https://github.com/isadora-yasmim/dominios-de-software-2026-2/pull/141) na main, as versões do histórico batem com as minhas: Referencias passa para 1.12 e Apendice II para 1.14 (REF-108 e II.19 estão livres); (3) README linha 16: incluir o link da parte 1; (4) MembroFeedbackEquipe não aparece em nenhum DSeq das duas partes, e as outras 15 marcadas 'a conferir' estão na Tabela 3 da parte 1; posso acrescentar a MembroFeedbackEquipe no DSeq-02 se preferir; (5) vários avisos usam tipos que TipoNotificacao não tem (convite de primeiro acesso, nova meta, solicitação de titular, falha da retenção), como a I-04 da parte 1; (6) a Tabela 47 cita o encerramento dos indicadores no DSeq-21, mas ele não aparece lá, e o lugar natural é a consolidação no DSeq-10; (7) sugiro explicar nas convenções que a parte 2 começa na API, sem ClienteApi e telas, ao contrário da parte 1; (8) falta no .md o item de uso de IA com a REF-108 e a Seção II.19.


a julia recriou o main pra tirar  o claude dos commits, ai ela falou que precisa rodar precisa rodar git fetch e git reset --hard origin/main na main local

mas n entendi mto bem, me explique em dtalhes
```

**Mensagem 3** (revisão da PR, colada pela integrante)

```text
temos que arrumar esses poontos: Os diagramas estão bons, mas o PR precisa de ajustes antes do merge. O principal é o item 1, que apaga o registro de uso de IA do [#104](https://github.com/isadora-yasmim/dominios-de-software-2026-2/issues/104), já mesclado na `main`.
Bloqueante
1. O PR sobrescreve a REF-108 e a Seção II.19 do [#104](https://github.com/isadora-yasmim/dominios-de-software-2026-2/issues/104). A branch parte da `main` que já tem o [#143](https://github.com/isadora-yasmim/dominios-de-software-2026-2/pull/143), mas o commit reaproveitou os mesmos números em vez de usar os próximos livres:

* `Referencias.md`: a REF-108 original (DSeq-31 a DSeq-33, [#104](https://github.com/isadora-yasmim/dominios-de-software-2026-2/issues/104)) foi apagada; os DSeq de operações saíram da coluna "Usada em" da REF-01, REF-26 e REF-55; a linha 1.12 do histórico foi trocada.
* `Apendice_II_Prompts_IA.md`: a Seção II.19 do [#104](https://github.com/isadora-yasmim/dominios-de-software-2026-2/issues/104) (4 prompts e a marca de sessão) foi substituída inteira, e a linha 1.14 do histórico também foi trocada.
* A nova linha da REF-108 ficou dentro da tabela de histórico de revisões, e não na seção 8.
* Os IDs `REF-nn` não podem ser reaproveitados. O `verificar_referencias.py` passa porque não detecta esse caso.

Correção: restaurar os dois arquivos a partir da `main` e acrescentar as entradas da parte 2 como REF-110 e Seção II.20 (Referências v1.13; Apêndice II v1.15). Depois, trocar "REF-108" e "Seção II.19" no `DSeq_Componentes_Parte_2.md`.
Importantes
2. O DSeq-27 tem 12 participantes, acima do limite de 5 a 9 (7 ± 2). A imagem fica com 3820 px de largura. Sugestão: dividir em consulta e exportação, ou juntar os módulos num participante só, "Módulos com dados do titular (`DadosDoTitular`)". O DSeq-24, o DSeq-25 e o DSeq-28 estão no limite de 9.
3. As chamadas do DSeq-27 não mostram a interface. As setas saem de `DadosDoTitularService` direto para `FeedbackService`, `AvaliacaoService` e `DesenvolvimentoService`, sem o rótulo `DadosDoTitular:`. Assim parece existir uma dependência `privacidade → avaliacao`, o ciclo que a D-10 da parte 1 e o DPac-02 evitam, e isso contradiz a Tabela 47. Além disso, `CompetenciaService` e `NotificacaoService` também implementam `DadosDoTitular` (DCmp) e não aparecem na exportação.
4. Cobertura apoiada só em nota. A Tabela 46 dá `VinculoConfidencial` como coberto pelo DSeq-27, mas ali a classe só aparece numa nota, não numa mensagem. Vale conferir os outros casos com o mesmo critério.
Menores

5. O documento diz "UML 2.5" e usa PlantUML, mas não cita a REF-01 (cap. 15), a REF-26 nem a REF-55, como a parte 1 faz. A parte 2 também deveria entrar na coluna "Usada em" delas.
6. O cabeçalho diz que a parte 1 usa "DSeq-01 a DSeq-12", mas o `Padroes.md` reserva DSeq-01 a DSeq-14.
7. As convenções dizem que as assinaturas "ficam para os DCla ([#103](https://github.com/isadora-yasmim/dominios-de-software-2026-2/issues/103))", mas os DCla já estão na `main`. Vale conferir os nomes das operações ou ajustar o texto.
8. Só o DSeq-18 e o DSeq-29 têm `legend`, e nenhum tem `title`. A parte 1 põe legenda nos diagramas dela, e a regra pede título e legenda em cada modelo.
9. A descrição do PR tem "Closes [#101](https://github.com/isadora-yasmim/dominios-de-software-2026-2/issues/101)" duas vezes e um texto provisório que não foi preenchido: "#[número da PR antiga]".
10. A Seção do Apêndice II registra só uma mensagem. Se os "ajustes da revisão" também foram feitos com IA, os prompts entram na mesma seção. Faltou ainda o `---` antes do histórico.

O que está bom

* Os 15 `.puml` compilam sem erro no PlantUML.
* A tabela de cobertura bate com a Tabela 3 da parte 1. As pendências de `MembroFeedbackEquipe` e dos tipos que faltam em `TipoNotificacao` estão bem registradas.
* Os pontos de LGPD e anonimato (o vínculo nunca é devolvido, mensagem única no login) estão bem tratados.
```

---

## II.22 Matriz de rastreabilidade da arquitetura (#106)
<!-- sessao: session_01WnN31k5FLom81C8SBsUho2 -->

| Campo | Valor |
|---|---|
| Referência | REF-111 |
| Ferramenta | ANTHROPIC. Claude, modelo Claude Opus 5.5. https://claude.ai |
| Data de acesso | 08 dez. 2026 |
| Integrante | Davi Augusto Ferreira de Carvalho |
| Artefato | `Matriz_Rastreabilidade_Arquitetura.md` e `.csv` em `docs/arquitetura/2-stakeholders/`; `scripts/gerar_matriz_arquitetura.py`; ligação na matriz da 1ª etapa e no README; DSeq-02 e DSeq-05 (versão 1.1) e Tabela 3 de `DSeq_Componentes_Parte_1.md` |
| O que a IA fez | Leu a issue, a matriz da 1ª etapa, os casos de uso completos, o PIhc, os DCmp, o ECBD, os DCla, o EOBD, os DSeq das partes 1 e 2 e de operações, os contratos e as decisões arquiteturais. Escreveu o script que monta a cadeia requisito → UC → PIhc → DCmp → DCla → EOBD → DSeq → CTR e gera as tabelas e o CSV, redigiu a descrição com a navegação entre os modelos, conferiu os itens a a j do checklist de consistência e nomeou nos DSeq-02 e DSeq-05 as três classes do ECBD que não apareciam em nenhum diagrama (mensagem 1). Depois do merge da #105, ligou os contratos na coluna CTR, preencheu o item g e renumerou o registro para REF-111 e II.22 (mensagem 2). As imagens dos DSeq-02 e DSeq-05 foram geradas pelo integrante com o comando do guia de padrões |

**Mensagem 1**

```text
Começe a fazer a https://github.com/isadora-yasmim/dominios-de-software-2026-2/issues/106, vamos atualizar quando a 105 tiver feita
```

**Mensagem 2**

```text
A #105 foi mergeada, verifique como fica
```

---

## Histórico de revisões

| Versão | Data | Autor(a) | Alteração |
|---|---|---|---|
| 1.0 | 22/11/2026 | Isadora Yasmim da Silva | Versão inicial com as seções II.1 a II.4 (issue #107) |
| 1.1 | 07/12/2026 | Davi Augusto Ferreira de Carvalho | Seção II.5: guia de padrões da arquitetura (issue #79) |
| 1.2 | 08/12/2026 | Davi Augusto Ferreira de Carvalho | Seção II.6: diagrama de implantação com atores (issue #87) |
| 1.3 | 08/12/2026 | Davi Augusto Ferreira de Carvalho | Seção II.7: diagramas de casos de uso (issue #89) |
| 1.4 | 08/12/2026 | Davi Augusto Ferreira de Carvalho | Seção II.8: partes interessadas e preocupações (issue #82) |
| 1.5 | 08/12/2026 | Davi Augusto Ferreira de Carvalho | Seção II.9: casos de uso completos UC-15 a UC-18 (issue #93) |
| 1.6 | 08/12/2026 | Isadora Yasmim da Silva | Seções II.10 (diagramas de pacotes, issue #90) e II.11 (revisão do PR #130) |
| 1.7 | 08/12/2026 | Júlia de Souza Nascimento | Seção II.12: protótipos de IHC por caso de uso (issue #96) |
| 1.8 | 08/12/2026 | Davi Augusto Ferreira de Carvalho | Seção II.9: mensagem 4, ajustes da revisão do PR #135 |
| 1.9 | 08/12/2026 | Ana Luísa Pereira dos Santos | Seção II.13: ECBD, diagramas conceituais e dicionários de classes (issue #99) |
| 1.10 | 08/12/2026 | Ana Luísa Pereira dos Santos | Seção II.14: EOBD, esquemas operacionais de banco de dados (issue #102) |
| 1.11 | 08/12/2026 | Júlia de Souza Nascimento | Seção II.15: diagramas de componentes do frontend (issue #98) |
| 1.12 | 08/12/2026 | Isadora Yasmim da Silva | Seções II.16 e II.18: diagramas de classes dos componentes e revisão do PR #140 (issue #103) |
| 1.13 | 08/12/2026 | Davi Augusto Ferreira de Carvalho | Seção II.17: diagramas de sequência entre componentes, parte 1, e ajustes da revisão do PR #141 (issue #100) |
| 1.14 | 08/12/2026 | Isadora Yasmim da Silva | Seção II.19: diagramas de sequência de operações de classe (issue #104) |
| 1.15 | 08/12/2026 | Verônica Ribeiro Oliveira Palmeira | Seção II.20: contratos de operação (issue #105) e revisão dos PRs #140, #141 e #143; versão do cabeçalho alinhada ao histórico |
| 1.16 | 08/12/2026 | Ana Luísa Pereira dos Santos | Seção II.21: DSeq entre componentes, parte 2 (issue #101) |
| 1.17 | 08/12/2026 | Davi Augusto Ferreira de Carvalho | Seção II.22: matriz de rastreabilidade da arquitetura (issue #106) |
