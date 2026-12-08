# Diagramas de componentes do frontend

**Projeto:** Sistema Web de Feedback e Gestão de Competências (Trilha) · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Versão:** 1.1 · **Data:** 08/12/2026 · **Issue:** #98 · **Autora:** Júlia de Souza Nascimento · **Revisora:** Isadora Yasmim da Silva

| Item | Descrição |
|---|---|
| Tipo e natureza | Diagramas UML 2.5 de componentes da SPA (React + TypeScript), descritivos |
| Propósito | Detalhar os componentes de cada pacote do front-end, as interfaces que eles fornecem e usam, as interfaces consumidas da API do back-end e a ligação de cada componente com as telas do PIhc |
| Público-alvo | Equipe de desenvolvimento (front-end), revisora e autores dos DSeq (#100, #101) e da matriz da arquitetura (#106) |
| Uso no documento final | Seção 5 – N3 (Componentes) |
| Identificadores | `DCmp-11` a `DCmp-19` |

---

## Sumário

1. [Convenções e escopo](#convenções-e-escopo)
2. [DCmp-11 – Componentes do pacote `nucleo`](#dcmp-11--componentes-do-pacote-nucleo)
3. [DCmp-12 – Componentes do pacote `componentes`](#dcmp-12--componentes-do-pacote-componentes)
4. [DCmp-13 – Componentes da área `acesso`](#dcmp-13--componentes-da-área-acesso)
5. [DCmp-14 – Componentes da área `administracao`](#dcmp-14--componentes-da-área-administracao)
6. [DCmp-15 – Componentes da área `feedback`](#dcmp-15--componentes-da-área-feedback)
7. [DCmp-16 – Componentes da área `avaliacao`](#dcmp-16--componentes-da-área-avaliacao)
8. [DCmp-17 – Componentes da área `desenvolvimento`](#dcmp-17--componentes-da-área-desenvolvimento)
9. [DCmp-18 – Componentes da área `paineis`](#dcmp-18--componentes-da-área-paineis)
10. [DCmp-19 – Componentes da área `privacidade`](#dcmp-19--componentes-da-área-privacidade)
11. [Interfaces consumidas da API do back-end](#interfaces-consumidas-da-api-do-back-end)
12. [Ligação com as telas do PIhc](#ligação-com-as-telas-do-pihc)
13. [Consistência com DImp-01, DPac-03 e DCmp do back-end](#consistência-com-dimp-01-dpac-03-e-dcmp-do-back-end)
14. [Referências](#referências)
15. [Histórico de revisões](#histórico-de-revisões)

---

## Convenções e escopo

Cada diagrama detalha um pacote do DPac-03, com o número fixado no DPac-03 e na seção 2 do [guia de padrões](../../Padroes.md): `nucleo` (11), `componentes` (12) e as sete áreas `acesso`, `administracao`, `feedback`, `avaliacao`, `desenvolvimento`, `paineis` e `privacidade` (13 a 19). Todos os componentes pertencem ao artefato "SPA React + TypeScript" do DImp-01, servido pelo Nginx e executado no navegador.

A notação é a mesma do [DCmp do back-end](DCmp_Backend.md): a ligação sólida de uma interface a um componente indica que ele a fornece, e a seta tracejada indica que ele a usa. O rótulo de cada seta para `ClienteApi` diz qual API do back-end aquela tela usa, com o nome do componente de API do DCmp correspondente (por exemplo, "API de feedback", do DCmp-03).

Regras que valem para todos os diagramas, vindas da regra 7 do DPac e do ADR-02:

1. **Só o `nucleo` chama a API.** As áreas usam o `ClienteApi` do DCmp-11, nunca `fetch` direto. Por isso as áreas não têm seta para o back-end.
2. **Uma área não usa outra.** Quando uma tela leva a outra área (por exemplo, a T-13 oferece criar plano de ação), a navegação passa pela interface `Navegacao` do roteador.
3. **Nenhum pacote guarda dado persistente.** Os diagramas não têm banco de dados. O estado fica em memória, o rascunho é enviado à API a cada campo alterado (RNF-012), e o conteúdo de feedback e de avaliação não vai para o `localStorage` nem para o `sessionStorage` (ADR-02, ADR-08).
4. **A tela não decide acesso.** Rotas e menus escondidos por perfil servem só à usabilidade. O controle de acesso por perfil e por escopo continua na API (ADR-09).
5. **Todas as áreas usam `ComponentesVisuais` (DCmp-12)**, o que aparece como uma única dependência do pacote da área.

Cada área tem um componente `Rotas<Area>`, que registra as rotas da área no roteador e carrega as telas sob demanda, para que o navegador só baixe o código da área que o usuário abriu. Os componentes de tela levam no nome do diagrama as telas `T-xx` que implementam.

---

## DCmp-11 – Componentes do pacote `nucleo`

| Campo | Valor |
|---|---|
| Identificador | `DCmp-11` |
| Título | Componentes do pacote `nucleo` |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar o único ponto de ligação da SPA com a API, o estado da sessão em memória, o roteamento com guarda por perfil, o leiaute com menu por perfil e a central de notificações |
| Público-alvo | Equipe de desenvolvimento (front-end) e autores dos DSeq |
| Autora | Júlia de Souza Nascimento |
| Revisora | Isadora Yasmim da Silva |
| Referências | ADR-01, ADR-02, ADR-08, ADR-09; RF-003, RF-040; RNF-006, RNF-012, RNF-021, RNF-028; UC-31; T-47; PIhc-31; DPac-03, DImp-01, DCmp-01, DCmp-08, DCmp-09 |
| Fonte | [`DCmp-11_Nucleo.puml`](DCmp-11_Nucleo.puml) |
| Versão | 1.1 (08/12/2026) |

**Figura 1 – Componentes do pacote `nucleo` (DCmp-11).**

![DCmp-11 – Componentes do pacote nucleo](img/DCmp-11_Nucleo.png)

Fonte: elaborado pelo grupo (2026), com base no DPac-03 e no ADR-02, ADR-08 e ADR-09.

### Descrição

O `nucleo` é a base comum da SPA. O `ClienteApi` é a única saída para a rede: todas as áreas chamam a API por ele, com as funções e os tipos gerados do contrato OpenAPI 3 da API (ADR-01, ADR-02). A `SessaoUsuario` guarda, só em memória, quem está conectado e com quais perfis. O `Roteador` e o `LeiauteAplicacao` usam esses perfis para mostrar apenas as rotas e os itens de menu que fazem sentido para o usuário. A `CentralNotificacoes` mostra as notificações internas (T-47).

### Componentes

**Tabela 1 – Componentes do DCmp-11.**

| Componente | Responsabilidade | Telas (PIhc) |
|---|---|---|
| `ClienteApi` | Faz as chamadas HTTPS à API `/api/v1` com o cookie de sessão do mesmo domínio; envia o cabeçalho `X-XSRF-TOKEN` em `POST`, `PUT`, `PATCH` e `DELETE` (ADR-08); converte as respostas de erro no formato *Problem Details* em mensagens para a tela (RNF-021); ao receber `401`, publica um evento interno de sessão expirada, consumido pela `SessaoUsuario`, que limpa o estado e inicia o fluxo de login | — |
| `SessaoUsuario` | Guarda em memória o usuário, os perfis acumulados (RF-003) e se o segundo fator foi concluído, a partir da sessão consultada na API de organização (DCmp-01). Ao expirar a sessão (1 h de inatividade ou 24 h, RNF-006), limpa o estado e leva ao login guardando a rota de volta; o rascunho já está no servidor (RNF-012) | — |
| `Roteador` | Registra as rotas que cada área informa, carrega as telas sob demanda e aplica a guarda de rota por perfil, só por usabilidade (ADR-09) | — |
| `LeiauteAplicacao` | Cabeçalho, menu lateral por perfil (inclusive o do Encarregado (DPO)), área de conteúdo e links fixos para o aviso de privacidade (T-04, RF-053) e para a declaração de acessibilidade (T-45), que levam à rota pelo `Roteador` | Todas as telas autenticadas |
| `CentralNotificacoes` | Lista as notificações internas, com o contador de não lidas no cabeçalho, e marca como lidas pela API de notificação (DCmp-08) | T-47 (PIhc-31) |

### Interfaces

**Tabela 2 – Interfaces do DCmp-11.**

| Direção | Interface | Contrato | Fornecedor |
|---|---|---|---|
| Fornecida | `ClienteApi` | Um cliente tipado por módulo da API (organização, competências, feedback, avaliação, desenvolvimento, análise, privacidade e notificação), gerado do OpenAPI 3 | `ClienteApi` |
| Fornecida | `Sessao` | Consulta do usuário conectado, perfis e situação do segundo fator, só para leitura das telas; a própria `SessaoUsuario` carrega ou recarrega a sessão depois da autenticação | `SessaoUsuario` |
| Fornecida | `Navegacao` | Registro das rotas de uma área (com os perfis que as veem) e navegação entre áreas | `Roteador` |
| Requerida | API REST `/api/v1` (OpenAPI 3) | Endpoints dos componentes "API de ..." dos DCmp-01 a DCmp-08; sessão e CSRF validados por `SegurancaSessaoCsrf` (DCmp-09) | `trilha-api` (DImp-01) |
| Requerida | `ComponentesVisuais` | Componentes visuais do leiaute e da central de notificações | `componentes` (DCmp-12) |

### Decisões e observações

- **Tipos gerados do OpenAPI.** O ADR-02 cita essa possibilidade. Ela foi adotada para que uma mudança no contrato da API apareça como erro de compilação na SPA, e não como erro em produção (RNF-028).
- **Mensagens de erro.** O `ClienteApi` traduz o *Problem Details* (ADR-01) em mensagem e, quando há, em erro por campo, que o `CampoFormulario` (DCmp-12) mostra junto do campo (RNF-021).
- **Quantidade de elementos.** O diagrama tem dez elementos principais (cinco componentes e cinco interfaces), um acima do limite de 7 ± 2. As três interfaces fornecidas (`ClienteApi`, `Sessao` e `Navegacao`) são as que os DCmp-13 a DCmp-19 usam, e a API REST e os `ComponentesVisuais` são as dependências externas do pacote; por isso nenhuma foi retirada. Para não carregar a figura, o uso dos `ComponentesVisuais` aparece como uma única dependência do pacote, como nas áreas.
- **Rascunho.** Não há componente de rascunho no `nucleo`. Cada formulário que tem rascunho (feedback, resposta de avaliação, check-in) chama o endpoint de rascunho do seu módulo pelo `ClienteApi` a cada campo alterado, e mostra o `IndicadorSalvamento` (DCmp-12).

### Rastreabilidade

**Tabela 3 – Requisitos e decisões atendidos pelo DCmp-11.**

| Requisito ou decisão | Elemento do diagrama |
|---|---|
| RNF-028, RNF-035, ADR-01 (API independente da interface) | `ClienteApi`, única ligação com a API `/api/v1` |
| ADR-08, RNF-006 (sessão no servidor, CSRF e expiração) | `ClienteApi` (cookie e `X-XSRF-TOKEN`) e `SessaoUsuario` (estado em memória, `401`) |
| ADR-09, RF-003 (perfis acumulados; menu só por usabilidade) | `SessaoUsuario`, `Roteador` e `LeiauteAplicacao` |
| RF-040, UC-31 (notificações) | `CentralNotificacoes` (T-47) |

---

## DCmp-12 – Componentes do pacote `componentes`

| Campo | Valor |
|---|---|
| Identificador | `DCmp-12` |
| Título | Componentes do pacote `componentes` |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar os componentes visuais reutilizáveis, os mesmos da página Componentes do Figma, que todas as telas usam |
| Público-alvo | Equipe de desenvolvimento (front-end) |
| Autora | Júlia de Souza Nascimento |
| Revisora | Isadora Yasmim da Silva |
| Referências | ADR-02; RNF-012, RNF-015, RNF-016, RNF-017 a RNF-023, RNF-024, RNF-027; T-05, T-06, T-07, T-11, T-12, T-29 a T-34; DPac-03 |
| Fonte | [`DCmp-12_Componentes.puml`](DCmp-12_Componentes.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 2 – Componentes do pacote `componentes` (DCmp-12).**

![DCmp-12 – Componentes do pacote componentes](img/DCmp-12_Componentes.png)

Fonte: elaborado pelo grupo (2026), com base no DPac-03, no ADR-02 e na página Componentes do protótipo (#50).

### Descrição

O pacote reúne os componentes visuais do sistema visual do protótipo. Eles não chamam a API, não leem a sessão e não dependem de nenhum outro pacote: recebem os dados pelas propriedades e devolvem as ações do usuário por eventos. Assim, a acessibilidade (RNF-017 a RNF-023) é resolvida uma vez, no componente, e vale para todas as telas que o usam.

### Componentes

**Tabela 4 – Componentes do DCmp-12.**

| Componente | Responsabilidade | Exemplos de uso |
|---|---|---|
| `ElementosBasicos` | Botões, cartões, cabeçalho de página e ícones, com foco visível e área de toque adequada ao celular (RNF-018, RNF-027) | Todas as telas |
| `CampoFormulario` | Campos de texto, seleção, data e pessoa, com rótulo visível e mensagem de erro ligada ao campo (RNF-021, RNF-022) | T-08, T-29, T-63 |
| `MensagensEStatus` | Alertas e etiquetas de situação de sucesso, atenção, erro e informação, sempre com cor, ícone e texto (RNF-019); inclui o alerta não bloqueante de termo ofensivo (RNF-024) | T-12, T-21, T-60 |
| `DialogoConfirmacao` | Confirmação antes de ações que não podem ser desfeitas pelo usuário (RNF-015) | T-11, T-17, T-36 |
| `AssistenteEtapas` | Formulário em etapas numeradas, com a etapa atual anunciada ao leitor de tela | T-29 a T-34 |
| `GraficoComTabela` | Gráfico sempre acompanhado de resumo textual e da tabela equivalente (RNF-020) | T-05, T-07, T-39 |
| `EstadoVazio` | Mensagem e ação sugerida quando não há dados | T-06 |
| `IndicadorSalvamento` | Mostra "salvando" e "salvo" no rascunho enviado à API a cada campo (RNF-012) | T-08, T-15, T-59 |

### Interfaces

**Tabela 5 – Interfaces do DCmp-12.**

| Direção | Interface | Contrato | Fornecedor |
|---|---|---|---|
| Fornecida | `ComponentesVisuais` | Propriedades tipadas e eventos de cada componente; textos em português e datas e números formatados com `Intl` em `pt-BR` (RNF-016) | Pacote `componentes` |

### Decisões e observações

- **Agrupamento.** O diagrama mostra oito grupos, e não cada componente do Figma (por exemplo, botão primário e secundário ficam em `ElementosBasicos`), para respeitar o limite de 7 ± 2 elementos usado nos DPac.
- **Termo ofensivo.** O componente só mostra o alerta. A verificação do texto contra a lista de termos é feita pela API de feedback (DCmp-03), para que a lista mantida pelo administrador (DS-13) não seja enviada ao navegador.

### Rastreabilidade

**Tabela 6 – Requisitos e decisões atendidos pelo DCmp-12.**

| Requisito ou decisão | Elemento do diagrama |
|---|---|
| RNF-017 a RNF-023 (ABNT NBR 17225 e WCAG 2.2 A e AA) | Todos os componentes, em especial `CampoFormulario`, `MensagensEStatus` e `GraficoComTabela` |
| RNF-015 (proteção contra erro) | `DialogoConfirmacao` |
| RNF-012 (rascunho automático) | `IndicadorSalvamento` |
| RNF-024 (alerta de termo ofensivo) | `MensagensEStatus` |
| RNF-027 (responsividade) | `ElementosBasicos` e leiautes das telas T-48 a T-51 |

---

## DCmp-13 – Componentes da área `acesso`

| Campo | Valor |
|---|---|
| Identificador | `DCmp-13` |
| Título | Componentes da área `acesso` |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar os componentes do login, da verificação em duas etapas e da declaração de acessibilidade, e o link para o canal de denúncias |
| Público-alvo | Equipe de desenvolvimento (front-end) e autores dos DSeq de login |
| Autora | Júlia de Souza Nascimento |
| Revisora | Isadora Yasmim da Silva |
| Referências | ADR-07, ADR-08, ADR-13; RF-003, RF-064, RF-065, RN-009; RNF-006, RNF-021, RNF-022; T-01, T-02, T-03, T-45; DPac-03, DCmp-01, DCmp-11 |
| Fonte | [`DCmp-13_Acesso.puml`](DCmp-13_Acesso.puml) |
| Versão | 1.1 (08/12/2026) |

**Figura 3 – Componentes da área `acesso` (DCmp-13).**

![DCmp-13 – Componentes da área acesso](img/DCmp-13_Acesso.png)

Fonte: elaborado pelo grupo (2026), com base no DPac-03, no ADR-07 e no ADR-13.

### Descrição

A área tem as telas que vêm antes da sessão. O login e a verificação em duas etapas usam a autenticação da API de organização (`AuthService`, DCmp-01). Depois do segundo fator, a `SessaoUsuario` do `nucleo` carrega a sessão criada. O login mostra o atalho para o canal de denúncias, cuja URL é configurada pelo administrador e aberta pelo navegador, sem nenhuma chamada da SPA ou da API ao canal (ADR-13, DCmp-01).

### Componentes

**Tabela 7 – Componentes do DCmp-13.**

| Componente | Responsabilidade | Telas (PIhc) |
|---|---|---|
| `RotasAcesso` | Registra as rotas públicas (sem sessão) da área | — |
| `TelaLogin` | E-mail e senha, mensagem de erro sem revelar qual dado está errado e atalho para o canal de denúncias (RF-064, RN-009) | T-01, T-03 (pré-condição de todos os PIhc) |
| `VerificacaoDuasEtapas` | Código do segundo fator, obrigatório para RH e Administrador (RNF-006) | T-02 |
| `DeclaracaoAcessibilidade` | Declaração de acessibilidade, aberta também pelo rodapé do leiaute (RF-065) | T-45 |

### Interfaces

**Tabela 8 – Interfaces do DCmp-13.**

| Direção | Interface | Contrato | Fornecedor |
|---|---|---|---|
| Requerida | `ClienteApi` | API de organização: autenticação, segundo fator e URL configurada do canal de denúncias | `nucleo` (DCmp-11) |
| Requerida | `Navegacao` | Registro das rotas públicas e ida à rota de volta depois do login | `nucleo` (DCmp-11) |
| Requerida | `ComponentesVisuais` | Campos, mensagens e botões | `componentes` (DCmp-12) |

### Decisões e observações

- **Recuperação de senha.** O Figma tem quadros de recuperação de senha (01d a 01g) que não têm número `T-xx` (PIhc, divergência 9). Quando forem exportados, entram em `TelaLogin` ou em um componente próprio desta área.
- **Canal de denúncias.** Aparece aqui como sistema externo porque é o login que mostra o link. A T-55 (relato de colega, DCmp-15) também mostra o mesmo link, e a seta não foi repetida lá.

### Rastreabilidade

**Tabela 9 – Requisitos e decisões atendidos pelo DCmp-13.**

| Requisito ou decisão | Elemento do diagrama |
|---|---|
| RF-003, ADR-07 (autenticação) | `TelaLogin` e `VerificacaoDuasEtapas`, pela API de organização |
| RNF-006 (segundo fator para RH e Administrador) | `VerificacaoDuasEtapas` |
| RF-064, RN-009, ADR-13 (canal de denúncias só por link) | Ligação de `TelaLogin` com o canal de denúncias externo |
| RF-065 (declaração de acessibilidade) | `DeclaracaoAcessibilidade` |

---

## DCmp-14 – Componentes da área `administracao`

| Campo | Valor |
|---|---|
| Identificador | `DCmp-14` |
| Título | Componentes da área `administracao` |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar os componentes de cadastro de pessoas e estrutura, importação de planilha, competências e questionários |
| Público-alvo | Equipe de desenvolvimento (front-end) |
| Autora | Júlia de Souza Nascimento |
| Revisora | Isadora Yasmim da Silva |
| Referências | ADR-09; RF-001, RF-002, RF-003, RF-005 a RF-009; RN-013, RN-014, RN-016; UC-01 a UC-05; T-37, T-44, T-52, T-53, T-63; PIhc-01 a PIhc-05; DPac-03, DCmp-01, DCmp-02, DCmp-11 |
| Fonte | [`DCmp-14_Administracao.puml`](DCmp-14_Administracao.puml) |
| Versão | 1.1 (08/12/2026) |

**Figura 4 – Componentes da área `administracao` (DCmp-14).**

![DCmp-14 – Componentes da área administracao](img/DCmp-14_Administracao.png)

Fonte: elaborado pelo grupo (2026), com base no DPac-03 e no PIhc.

### Descrição

A área reúne as telas de configuração usadas por RH, Administrador e Gestor. As telas de pessoas e estrutura usam a API de organização (DCmp-01), e as de competências e questionários, a API de competências (DCmp-02), como prevê o DPac-03.

### Componentes

**Tabela 10 – Componentes do DCmp-14.**

| Componente | Responsabilidade | Telas (PIhc) |
|---|---|---|
| `RotasAdministracao` | Registra as rotas da área, visíveis para RH e Administrador; na T-53 a rota é usada pelo Gestor e na T-37 pelos perfis RH e Gestor (RF-008) | — |
| `UsuariosEEstrutura` | Lista de pessoas e estrutura, cadastro manual e importação de planilha CSV com o relatório de linhas rejeitadas | T-44, T-63 (PIhc-01, PIhc-02) |
| `CompetenciasDosCargos` | Competências e níveis esperados de cada cargo | T-52 (PIhc-03) |
| `CompetenciasDaEquipe` | Competências específicas atribuídas pelo gestor à sua equipe | T-53 (PIhc-04) |
| `Questionarios` | Questionários e perguntas usados nos ciclos de avaliação | T-37 (PIhc-05) |

### Interfaces

**Tabela 11 – Interfaces do DCmp-14.**

| Direção | Interface | Contrato | Fornecedor |
|---|---|---|---|
| Requerida | `ClienteApi` | API de organização (pessoas, estrutura e importação) e API de competências (competências e questionários) | `nucleo` (DCmp-11) |
| Requerida | `Navegacao` | Registro das rotas por perfil | `nucleo` (DCmp-11) |
| Requerida | `ComponentesVisuais` | Campos, tabelas, mensagens e diálogos | `componentes` (DCmp-12) |

### Decisões e observações

- **Arquivo da importação.** A planilha é enviada à API e validada lá (RF-002). A tela não interpreta o CSV, porque a SPA não contém regra que a API não aplique (ADR-02).

### Rastreabilidade

**Tabela 12 – Requisitos e decisões atendidos pelo DCmp-14.**

| Requisito ou decisão | Elemento do diagrama |
|---|---|
| RF-001, RF-002, RF-003 (pessoas, importação e perfis) | `UsuariosEEstrutura` |
| RF-005, RF-006 (competências do cargo e da equipe) | `CompetenciasDosCargos` e `CompetenciasDaEquipe` |
| RF-007 a RF-009 (questionários) | `Questionarios` |

---

## DCmp-15 – Componentes da área `feedback`

| Campo | Valor |
|---|---|
| Identificador | `DCmp-15` |
| Título | Componentes da área `feedback` |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar os componentes de registro de fatos e relatos, do feedback formal e informal, do pedido de feedback, do histórico com réplica e das sessões de feedback |
| Público-alvo | Equipe de desenvolvimento (front-end) e autores dos DSeq do feedback |
| Autora | Júlia de Souza Nascimento |
| Revisora | Isadora Yasmim da Silva |
| Referências | ADR-02, ADR-10; RF-011 a RF-021, RF-031, RF-034, RF-037 a RF-039, RF-048, RF-064; RN-001 a RN-004, RN-009; RNF-012, RNF-013, RNF-015, RNF-024, RNF-027; UC-06 a UC-12, UC-22; T-08 a T-13, T-25, T-26, T-42, T-43, T-46, T-50, T-51, T-55 a T-58; PIhc-06 a PIhc-12, PIhc-22; DPac-03, DCmp-03, DCmp-06, DCmp-11 |
| Fonte | [`DCmp-15_Feedback.puml`](DCmp-15_Feedback.puml) |
| Versão | 1.1 (08/12/2026) |

**Figura 5 – Componentes da área `feedback` (DCmp-15).**

![DCmp-15 – Componentes da área feedback](img/DCmp-15_Feedback.png)

Fonte: elaborado pelo grupo (2026), com base no DPac-03 e no PIhc.

### Descrição

É a área com mais telas. Quase todas usam a API de feedback (DCmp-03). A exceção é a lista de feedbacks recebidos e enviados, que é parte do painel do colaborador (UC-22) e por isso lê o histórico pela API de análise (DCmp-06), como prevê o DPac-03; a réplica, nessa mesma tela, é gravada pela API de feedback.

No feedback formal (T-09), a lista de ciclos e objetivos vem da própria API de feedback, que a obtém de `avaliacao` pela interface `ConsultaCiclo` (D-07 do DPac). A tela não chama a API de avaliação.

### Componentes

**Tabela 13 – Componentes do DCmp-15.**

| Componente | Responsabilidade | Telas (PIhc) |
|---|---|---|
| `RotasFeedback` | Registra as rotas da área | — |
| `FatosERelatos` | Registro do fato observado pelo próprio colaborador e do relato de colega pelo gestor, com a confirmação do relato; o relato mostra o atalho para o canal de denúncias (RF-064) | T-42, T-55, T-56 (PIhc-06, PIhc-07) |
| `FormularioFeedback` | Feedback informal e formal, no computador e no celular: fato obrigatório, competências, visibilidade, rascunho a cada campo, alerta de termo ofensivo e confirmação do envio; depois do envio (T-13), leva pela `Navegacao` ao plano de ação (T-20), passando o feedback de origem | T-08 a T-13, T-50, T-51 (PIhc-08) |
| `PedidoDeFeedback` | Pedido de feedback fora do ciclo, com tema e prazo | T-43 (PIhc-09) |
| `FeedbacksRecebidosEEnviados` | Lista e detalhe do feedback, com as versões e a réplica do receptor | T-25, T-26 (PIhc-10, PIhc-22) |
| `SessoesDeFeedback` | Agendamento da sessão e avaliação da sessão pelo receptor e pelo emissor | T-46, T-57, T-58 (PIhc-11, PIhc-12) |

### Interfaces

**Tabela 14 – Interfaces do DCmp-15.**

| Direção | Interface | Contrato | Fornecedor |
|---|---|---|---|
| Requerida | `ClienteApi` | API de feedback (fatos, relatos, feedbacks, rascunho, ciclos elegíveis, verificação de termos, pedidos, réplica e sessões) e API de análise (histórico de feedbacks) | `nucleo` (DCmp-11) |
| Requerida | `Navegacao` | Registro das rotas e ida à área `desenvolvimento` a partir da T-13 | `nucleo` (DCmp-11) |
| Requerida | `ComponentesVisuais` | Campos, alerta de termo ofensivo, diálogo de confirmação e indicador de salvamento | `componentes` (DCmp-12) |

### Decisões e observações

- **Telas T-55 a T-58.** O DPac-03 foi escrito antes do PIhc e lista as 54 telas da 1ª etapa. As telas do relato de colega (T-55, T-56, UC-07) e da avaliação da sessão (T-57, T-58, UC-12) entram nesta área porque os seus casos de uso são do módulo `feedback`.
- **Identidade no feedback confidencial.** A tela não recebe a identidade do emissor de um feedback confidencial, nem a guarda: o vínculo fica no back-end (ADR-10, regra 6 do DPac). Por isso nenhum componente desta área tem o estereótipo `<<confidencial>>`.

### Rastreabilidade

**Tabela 15 – Requisitos e decisões atendidos pelo DCmp-15.**

| Requisito ou decisão | Elemento do diagrama |
|---|---|
| RF-011, RF-012, RN-001 (fato observado e relato) | `FatosERelatos` |
| RF-013 a RF-019, RF-021, RN-002 (registro do feedback) | `FormularioFeedback` |
| RNF-012 (rascunho a cada campo) | `FormularioFeedback`, pela API de feedback |
| RNF-024 (alerta de termo ofensivo) | `FormularioFeedback`, verificação pela API de feedback |
| RF-020, RN-003 (réplica sem alterar o texto do emissor) | `FeedbacksRecebidosEEnviados` |
| RF-031 (pedido de feedback) | `PedidoDeFeedback` |
| RF-034, RF-037 a RF-039 (sessões) | `SessoesDeFeedback` |

---

## DCmp-16 – Componentes da área `avaliacao`

| Campo | Valor |
|---|---|
| Identificador | `DCmp-16` |
| Título | Componentes da área `avaliacao` |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar os componentes do planejamento, do acompanhamento e do encerramento do ciclo, da resposta à avaliação, da moderação e do resultado do ciclo |
| Público-alvo | Equipe de desenvolvimento (front-end) e autores dos DSeq do ciclo formal |
| Autora | Júlia de Souza Nascimento |
| Revisora | Isadora Yasmim da Silva |
| Referências | ADR-02, ADR-10; RF-019, RF-022 a RF-030, RF-032, RF-033, RF-035, RF-040; RN-003, RN-004, RN-005, RN-007, RN-008; RNF-005, RNF-007, RNF-012, RNF-014, RNF-015; UC-13 a UC-17, UC-22; T-14 a T-19, T-28 a T-36, T-38; PIhc-13 a PIhc-17; DPac-03, DCmp-04, DCmp-11 |
| Fonte | [`DCmp-16_Avaliacao.puml`](DCmp-16_Avaliacao.puml) |
| Versão | 1.1 (08/12/2026) |

**Figura 6 – Componentes da área `avaliacao` (DCmp-16).**

![DCmp-16 – Componentes da área avaliacao](img/DCmp-16_Avaliacao.png)

Fonte: elaborado pelo grupo (2026), com base no DPac-03, no ADR-10 e no PIhc.

### Descrição

Todas as telas usam a API de avaliação (DCmp-04). O planejamento usa o `AssistenteEtapas` (DCmp-12) nas seis etapas da T-29 à T-34. A resposta à avaliação é o ponto mais sensível da SPA: nos modos confidencial e anônimo, a tela mostra ao avaliador como a sua identidade será tratada (RF-019, RN-004) e não guarda a resposta no navegador.

### Componentes

**Tabela 16 – Componentes do DCmp-16.**

| Componente | Responsabilidade | Telas (PIhc) |
|---|---|---|
| `RotasAvaliacao` | Registra as rotas da área por perfil (Gestor e RH para planejar e acompanhar; RH para moderar, T-38; avaliador convidado para responder; avaliado para ver o resultado, T-19) | — |
| `PlanejamentoDoCiclo` | Assistente de seis etapas: dados gerais, objetivos e indicadores, competências e questionário, modalidades e privacidade, participantes e datas, revisão e abertura | T-29 a T-34 (PIhc-13) |
| `AcompanhamentoDoCiclo` | Lista de ciclos, participação por avaliado sem mostrar quem respondeu nas modalidades confidenciais e anônimas, lembrete aos pendentes e encerramento com confirmação | T-28, T-35, T-36 (PIhc-13, PIhc-15, PIhc-16) |
| `RespostaDeAvaliacao` «confidencial» | Avaliações pendentes, resposta nos modos confidencial e anônimo com rascunho, confirmação e envio | T-14 a T-18 (PIhc-14) |
| `Moderacao` | Respostas em texto livre sem o emissor, com destaque de termos, ocultação com motivo antes da liberação | T-38 (PIhc-17) |
| `ResultadoDoCiclo` | Resultado consolidado com número de respostas, mínimo de respondentes e comparação com a autoavaliação | T-19 (PIhc-16, PIhc-22) |

### Interfaces

**Tabela 17 – Interfaces do DCmp-16.**

| Direção | Interface | Contrato | Fornecedor |
|---|---|---|---|
| Requerida | `ClienteApi` | API de avaliação (ciclos, convites, rascunho e envio das respostas, participação, encerramento, moderação e resultado consolidado) | `nucleo` (DCmp-11) |
| Requerida | `Navegacao` | Registro das rotas por perfil | `nucleo` (DCmp-11) |
| Requerida | `ComponentesVisuais` | Assistente de etapas, gráficos com tabela, diálogos de confirmação e indicador de salvamento | `componentes` (DCmp-12) |

### Decisões e observações

- **`RespostaDeAvaliacao` com estereótipo `<<confidencial>>`.** A paleta do guia de padrões usa essa cor para o elemento que trata conteúdo confidencial ou anônimo (ADR-10). Na SPA, esse é o componente que trata o texto da resposta antes do envio. A marca lembra que ele não pode registrar o conteúdo em log do navegador, guardá-lo em `localStorage` ou enviá-lo a outro endpoint além do da própria resposta.
- **Resultado do ciclo.** A T-19 fica nesta área, conforme o DPac-03, embora o avaliado chegue a ela pelo painel (UC-22). A tela recebe só o `ResultadoConsolidado`, nunca as respostas individuais (ADR-10, item 7).

### Rastreabilidade

**Tabela 18 – Requisitos e decisões atendidos pelo DCmp-16.**

| Requisito ou decisão | Elemento do diagrama |
|---|---|
| RF-022 a RF-026, RF-030 (planejamento do ciclo) | `PlanejamentoDoCiclo` |
| RF-027, RF-028, RF-019, RN-004 (resposta e modo de identificação) | `RespostaDeAvaliacao` |
| RF-029, RF-040 (acompanhamento e lembretes) | `AcompanhamentoDoCiclo` |
| RF-035, RN-003, RNF-005 (moderação sem apagar) | `Moderacao` |
| RF-032, RF-033, RN-005, RNF-007 (resultado consolidado) | `ResultadoDoCiclo` |

---

## DCmp-17 – Componentes da área `desenvolvimento`

| Campo | Valor |
|---|---|
| Identificador | `DCmp-17` |
| Título | Componentes da área `desenvolvimento` |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar os componentes de planos de ação, metas e check-ins |
| Público-alvo | Equipe de desenvolvimento (front-end) |
| Autora | Júlia de Souza Nascimento |
| Revisora | Isadora Yasmim da Silva |
| Referências | RF-023, RF-036, RF-041 a RF-043, RF-046, RF-047; RN-006; RNF-012; UC-18 a UC-21; T-20 a T-24, T-59, T-64; PIhc-18 a PIhc-21; DPac-03, DCmp-05, DCmp-11 |
| Fonte | [`DCmp-17_Desenvolvimento.puml`](DCmp-17_Desenvolvimento.puml) |
| Versão | 1.1 (08/12/2026) |

**Figura 7 – Componentes da área `desenvolvimento` (DCmp-17).**

![DCmp-17 – Componentes da área desenvolvimento](img/DCmp-17_Desenvolvimento.png)

Fonte: elaborado pelo grupo (2026), com base no DPac-03 e no PIhc.

### Descrição

Todas as telas usam a API de desenvolvimento (DCmp-05). O plano de ação pode ser aberto a partir da T-13, na área `feedback`, que chega aqui pela `Navegacao` levando só o identificador do feedback de origem.

### Componentes

**Tabela 19 – Componentes do DCmp-17.**

| Componente | Responsabilidade | Telas (PIhc) |
|---|---|---|
| `RotasDesenvolvimento` | Registra as rotas da área e recebe a navegação vinda da T-13 | — |
| `PlanosDeAcao` | Criação do plano a partir de um feedback, acompanhamento das ações e mudança da data final | T-20, T-21, T-22 (PIhc-19, PIhc-20) |
| `Metas` | Metas e planos do colaborador, nova meta pelo gestor e confirmação da meta pelo colaborador | T-23, T-24, T-64 (PIhc-21) |
| `CheckIns` | Registro do check-in pelo gestor, com valores observados dos indicadores, rascunho e conclusão | T-59 (PIhc-18) |

### Interfaces

**Tabela 20 – Interfaces do DCmp-17.**

| Direção | Interface | Contrato | Fornecedor |
|---|---|---|---|
| Requerida | `ClienteApi` | API de desenvolvimento (planos, ações, metas, confirmação, check-ins e rascunho) | `nucleo` (DCmp-11) |
| Requerida | `Navegacao` | Registro das rotas e recebimento da navegação vinda da área `feedback` | `nucleo` (DCmp-11) |
| Requerida | `ComponentesVisuais` | Campos, status, diálogos e indicador de salvamento | `componentes` (DCmp-12) |

### Decisões e observações

- **Telas T-59 e T-64.** Entram nesta área porque o UC-18 e o UC-21 são do módulo `desenvolvimento` (D-02 do DPac), como o próprio DPac prevê para o UC-18.

### Rastreabilidade

**Tabela 21 – Requisitos e decisões atendidos pelo DCmp-17.**

| Requisito ou decisão | Elemento do diagrama |
|---|---|
| RF-042, RF-043, RN-006 (plano de ação) | `PlanosDeAcao` |
| RF-046, RF-047 (metas e confirmação) | `Metas` |
| RF-023, RF-036, RF-041 (check-ins e indicadores) | `CheckIns` |
| RNF-012 (rascunho) | `CheckIns`, pela API de desenvolvimento |

---

## DCmp-18 – Componentes da área `paineis`

| Campo | Valor |
|---|---|
| Identificador | `DCmp-18` |
| Título | Componentes da área `paineis` |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar os componentes do painel do colaborador, dos painéis da equipe e da organização e do histórico na visão do RH |
| Público-alvo | Equipe de desenvolvimento (front-end) |
| Autora | Júlia de Souza Nascimento |
| Revisora | Isadora Yasmim da Silva |
| Referências | ADR-09; RF-044, RF-048 a RF-051; RN-005; RNF-005, RNF-007, RNF-020, RNF-027; UC-22 a UC-24; T-05, T-06, T-07, T-27, T-39, T-40, T-48, T-49; PIhc-22 a PIhc-24; DPac-03, DCmp-06, DCmp-11 |
| Fonte | [`DCmp-18_Paineis.puml`](DCmp-18_Paineis.puml) |
| Versão | 1.1 (08/12/2026) |

**Figura 8 – Componentes da área `paineis` (DCmp-18).**

![DCmp-18 – Componentes da área paineis](img/DCmp-18_Paineis.png)

Fonte: elaborado pelo grupo (2026), com base no DPac-03 e no PIhc.

### Descrição

Todas as telas são de leitura e usam a API de análise (DCmp-06), que é somente leitura no back-end. Os gráficos usam o `GraficoComTabela` (DCmp-12), sempre com a tabela equivalente (RNF-020, T-07). Os valores chegam já agregados e com o número de respostas; a tela não calcula médias nem aplica o mínimo de respondentes (RN-005, RNF-007).

### Componentes

**Tabela 22 – Componentes do DCmp-18.**

| Componente | Responsabilidade | Telas (PIhc) |
|---|---|---|
| `RotasPaineis` | Registra as rotas por perfil e leva ao pedido de feedback a partir do estado vazio (T-06) | — |
| `PainelDoColaborador` | Evolução por competência, metas e planos, estado vazio e versão para celular | T-05, T-06, T-07, T-48, T-49 (PIhc-22) |
| `PaineisDaEquipeEOrganizacao` | Indicadores consolidados da equipe (Gestor) e da organização (RH), com mínimo de respondentes | T-39, T-40 (PIhc-23) |
| `HistoricoDoColaborador` | Histórico de um colaborador na visão do RH e exportação | T-27 (PIhc-24) |

### Interfaces

**Tabela 23 – Interfaces do DCmp-18.**

| Direção | Interface | Contrato | Fornecedor |
|---|---|---|---|
| Requerida | `ClienteApi` | API de análise (painéis, histórico e exportação) | `nucleo` (DCmp-11) |
| Requerida | `Navegacao` | Registro das rotas e ida à área `feedback` a partir da T-06 | `nucleo` (DCmp-11) |
| Requerida | `ComponentesVisuais` | Gráficos com tabela, cartões e estado vazio | `componentes` (DCmp-12) |

### Decisões e observações

- **Exportação.** O arquivo do histórico é gerado pela API, que grava a exportação na trilha de auditoria (RF-051, RNF-005). A tela só pede e baixa o arquivo.

### Rastreabilidade

**Tabela 24 – Requisitos e decisões atendidos pelo DCmp-18.**

| Requisito ou decisão | Elemento do diagrama |
|---|---|
| RF-048, RF-049, RNF-027 (painel do colaborador, inclusive no celular) | `PainelDoColaborador` |
| RF-044, RF-050, RN-005 (painéis da equipe e da organização) | `PaineisDaEquipeEOrganizacao` |
| RF-051, RNF-005 (histórico e exportação auditada) | `HistoricoDoColaborador` |
| RNF-007, RNF-020 (transparência e tabela equivalente) | Uso do `GraficoComTabela` em todos os componentes |

---

## DCmp-19 – Componentes da área `privacidade`

| Campo | Valor |
|---|---|
| Identificador | `DCmp-19` |
| Título | Componentes da área `privacidade` |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostrar os componentes do aviso de privacidade, dos direitos do titular, das solicitações de titulares, dos incidentes de segurança e da retenção |
| Público-alvo | Equipe de desenvolvimento (front-end) e autora da LGPD no processo |
| Autora | Júlia de Souza Nascimento |
| Revisora | Isadora Yasmim da Silva |
| Referências | ADR-12; RF-053 a RF-063; RN-011, RN-012; RNF-005; UC-25 a UC-30; T-04, T-41, T-54, T-60, T-61, T-62; PIhc-25 a PIhc-30; DPac-03, DCmp-07, DCmp-11 |
| Fonte | [`DCmp-19_Privacidade.puml`](DCmp-19_Privacidade.puml) |
| Versão | 1.1 (08/12/2026) |

**Figura 9 – Componentes da área `privacidade` (DCmp-19).**

![DCmp-19 – Componentes da área privacidade](img/DCmp-19_Privacidade.png)

Fonte: elaborado pelo grupo (2026), com base no DPac-03 e no PIhc.

### Descrição

Todas as telas usam a API de privacidade (DCmp-07). A área serve a colaborador, RH, Encarregado (DPO) e Administrador: o colaborador usa o aviso e seus dados; RH e Encarregado (DPO) usam a fila de solicitações; o Encarregado (DPO) registra incidentes; o Administrador consulta retenção, finalidades e execuções.

### Componentes

**Tabela 25 – Componentes do DCmp-19.**

| Componente | Responsabilidade | Telas (PIhc) |
|---|---|---|
| `RotasPrivacidade` | Registra as rotas por perfil; o `Roteador` leva à T-04 no primeiro acesso e quando há nova versão do aviso; mantém T-60 para RH e Encarregado (DPO), T-61 para Encarregado (DPO) e T-62 para Administrador | — |
| `AvisoPrimeiroAcesso` | Aviso de como os dados são tratados e registro da ciência do colaborador | T-04 (PIhc-25, PIhc-26) |
| `MeusDados` | Direitos do titular (acesso, correção, portabilidade, eliminação) e consentimentos | T-41 (PIhc-25, PIhc-26) |
| `SolicitacoesDeTitulares` | Fila de solicitações, com os status do dicionário de dados e o atendimento pelo Encarregado (DPO) | T-60 (PIhc-27) |
| `IncidentesDeSeguranca` | Registro do incidente de segurança e dos titulares afetados | T-61 (PIhc-29) |
| `RetencaoEFinalidades` | Prazos de retenção e finalidades por categoria de dado e execuções da rotina de retenção | T-54, T-62 (PIhc-28, PIhc-30) |

### Interfaces

**Tabela 26 – Interfaces do DCmp-19.**

| Direção | Interface | Contrato | Fornecedor |
|---|---|---|---|
| Requerida | `ClienteApi` | API de privacidade (aviso, direitos, consentimentos, solicitações, incidentes, retenção e execuções) | `nucleo` (DCmp-11) |
| Requerida | `Navegacao` | Registro das rotas por perfil | `nucleo` (DCmp-11) |
| Requerida | `ComponentesVisuais` | Campos, status, mensagens e diálogos | `componentes` (DCmp-12) |

### Decisões e observações

- **Telas T-60 a T-62.** Entram nesta área porque o UC-27, o UC-29 e o UC-30 são do módulo `privacidade`, como o DPac prevê para o UC-27 e o UC-29. O UC-30 é uma rotina do Relógio do sistema; a T-62 só mostra ao Administrador as execuções já feitas.
- **Identidade de quem avaliou.** Nenhuma tela desta área consulta o vínculo confidencial. A consulta de identidade pelo RH entra pelo módulo que conhece o avaliado (regra 6 do DPac) e não tem tela no protótipo atual.

### Rastreabilidade

**Tabela 27 – Requisitos e decisões atendidos pelo DCmp-19.**

| Requisito ou decisão | Elemento do diagrama |
|---|---|
| RF-053, RF-055, RN-012 (aviso e ciência) | `AvisoPrimeiroAcesso` |
| RF-056 a RF-060 (direitos do titular e consentimentos) | `MeusDados` |
| RF-061, RNF-005 (atendimento das solicitações) | `SolicitacoesDeTitulares` |
| RF-063 (incidente de segurança) | `IncidentesDeSeguranca` |
| RF-054, RF-062, RN-011 (retenção) | `RetencaoEFinalidades` |

---

## Interfaces consumidas da API do back-end

A SPA usa a API por um único caminho: o `ClienteApi` do DCmp-11. A tabela abaixo mostra, para cada área, quais componentes "API de ..." do [DCmp do back-end](DCmp_Backend.md) ela usa. O nome do módulo da API é o mesmo da tabela de módulos do DPac-03.

**Tabela 28 – APIs do back-end usadas por cada pacote do front-end.** Serve para conferir as ligações entre os DCmp do front-end e do back-end e para os DSeq entre componentes.

| Pacote do front-end | API usada (componente do back-end) | Para quê |
|---|---|---|
| `nucleo` (DCmp-11) | API de organização (DCmp-01); API de notificação (DCmp-08) | Sessão atual e perfis; notificações da T-47 |
| `acesso` (DCmp-13) | API de organização (DCmp-01) | Autenticação, segundo fator e URL do canal de denúncias |
| `administracao` (DCmp-14) | API de organização (DCmp-01); API de competências (DCmp-02) | Pessoas, estrutura e importação; competências e questionários |
| `feedback` (DCmp-15) | API de feedback (DCmp-03); API de análise (DCmp-06) | Fatos, relatos, feedbacks, pedidos, réplica e sessões; histórico de feedbacks |
| `avaliacao` (DCmp-16) | API de avaliação (DCmp-04) | Ciclos, respostas, acompanhamento, moderação e resultado |
| `desenvolvimento` (DCmp-17) | API de desenvolvimento (DCmp-05) | Planos, metas e check-ins |
| `paineis` (DCmp-18) | API de análise (DCmp-06) | Painéis, histórico e exportação |
| `privacidade` (DCmp-19) | API de privacidade (DCmp-07) | Aviso, direitos, solicitações, incidentes e retenção |
| `componentes` (DCmp-12) | Nenhuma | — |

O `compartilhado` (DCmp-09) não tem API própria, mas valida toda chamada: sessão, CSRF e formato dos erros (`SegurancaSessaoCsrf` e `TratamentoErros`).

---

## Ligação com as telas do PIhc

Cada uma das 64 telas do [PIhc](../n2-containers/PIhc_Prototipos_IHC.md) é implementada por um único componente do front-end.

**Tabela 29 – Telas, componentes e PIhc.** Liga cada tela `T-xx` ao componente que a implementa e ao PIhc em que aparece.

| Telas | Componente | DCmp | PIhc |
|---|---|---|---|
| T-01, T-03 | `TelaLogin` | DCmp-13 | Pré-condição de todos |
| T-02 | `VerificacaoDuasEtapas` | DCmp-13 | Pré-condição de todos |
| T-04 | `AvisoPrimeiroAcesso` | DCmp-19 | PIhc-25, PIhc-26 |
| T-05, T-06, T-07, T-48, T-49 | `PainelDoColaborador` | DCmp-18 | PIhc-22 (T-06 também no PIhc-09) |
| T-08 a T-13, T-50, T-51 | `FormularioFeedback` | DCmp-15 | PIhc-08 (T-13 também no PIhc-11 e PIhc-19) |
| T-14 a T-18 | `RespostaDeAvaliacao` | DCmp-16 | PIhc-14 |
| T-19 | `ResultadoDoCiclo` | DCmp-16 | PIhc-16, PIhc-22 |
| T-20, T-21, T-22 | `PlanosDeAcao` | DCmp-17 | PIhc-19, PIhc-20 |
| T-23, T-24, T-64 | `Metas` | DCmp-17 | PIhc-21 |
| T-25, T-26 | `FeedbacksRecebidosEEnviados` | DCmp-15 | PIhc-10, PIhc-22 |
| T-27 | `HistoricoDoColaborador` | DCmp-18 | PIhc-24 |
| T-28, T-35, T-36 | `AcompanhamentoDoCiclo` | DCmp-16 | PIhc-13, PIhc-15, PIhc-16 |
| T-29 a T-34 | `PlanejamentoDoCiclo` | DCmp-16 | PIhc-13 |
| T-37 | `Questionarios` | DCmp-14 | PIhc-05 |
| T-38 | `Moderacao` | DCmp-16 | PIhc-17 |
| T-39, T-40 | `PaineisDaEquipeEOrganizacao` | DCmp-18 | PIhc-23 |
| T-41 | `MeusDados` | DCmp-19 | PIhc-25, PIhc-26 |
| T-42, T-55, T-56 | `FatosERelatos` | DCmp-15 | PIhc-06, PIhc-07 |
| T-43 | `PedidoDeFeedback` | DCmp-15 | PIhc-09 |
| T-44, T-63 | `UsuariosEEstrutura` | DCmp-14 | PIhc-01, PIhc-02 |
| T-45 | `DeclaracaoAcessibilidade` | DCmp-13 | Elemento fixo da interface (RF-065) |
| T-46, T-57, T-58 | `SessoesDeFeedback` | DCmp-15 | PIhc-11, PIhc-12 |
| T-47 | `CentralNotificacoes` | DCmp-11 | PIhc-31 |
| T-52 | `CompetenciasDosCargos` | DCmp-14 | PIhc-03 |
| T-53 | `CompetenciasDaEquipe` | DCmp-14 | PIhc-04 |
| T-54, T-62 | `RetencaoEFinalidades` | DCmp-19 | PIhc-28, PIhc-30 |
| T-59 | `CheckIns` | DCmp-17 | PIhc-18 |
| T-60 | `SolicitacoesDeTitulares` | DCmp-19 | PIhc-27 |
| T-61 | `IncidentesDeSeguranca` | DCmp-19 | PIhc-29 |

---

## Consistência com DImp-01, DPac-03 e DCmp do back-end

**Tabela 30 – Verificações de consistência.** Registra como os DCmp do front-end se ligam aos itens vizinhos (checklist do guia de padrões, item 10, e item j do Apêndice 2 do enunciado).

| Verificação | Tratamento |
|---|---|
| Um DCmp por pacote do front-end (DPac-03) | DCmp-11 (`nucleo`), DCmp-12 (`componentes`) e DCmp-13 a DCmp-19 (as sete áreas, na ordem do DPac-03) |
| Implantação (DImp-01) | Todos os componentes pertencem ao artefato "SPA React + TypeScript", servido pelo Nginx e executado no navegador |
| Dependências (regra 7 do DPac) | Áreas usam `nucleo` e `componentes`; `nucleo` usa `componentes`; nenhuma área usa outra; só o `ClienteApi` chama a API |
| Persistência (DPac-03) | Nenhum componente acessa banco ou guarda dado persistente no navegador |
| Ligação com o back-end | Os rótulos "API de ..." usam os nomes dos componentes de API dos DCmp-01 a DCmp-08 (Tabela 28) |
| Sistemas externos (ADR-13) | Só o canal de denúncias, por link aberto pelo navegador (DCmp-13). O serviço de e-mail não tem ligação com a SPA |
| Telas (PIhc) | As 64 telas estão ligadas a um único componente (Tabela 29), inclusive as T-55 a T-64, criadas depois da primeira versão do DPac-03 |

---

## Referências

- OMG. [Unified Modeling Language (UML), versão 2.5.1](https://www.omg.org/spec/UML/2.5.1). 2017. Notação dos diagramas de componentes.
- OpenAPI Initiative. [OpenAPI Specification](https://spec.openapis.org/oas/latest.html). Contrato da API de onde vêm os tipos do `ClienteApi`.

**Fontes internas do projeto**

- [Guia de padrões da arquitetura](../../Padroes.md) (#79): numeração dos DCmp e estilo dos diagramas.
- [Decisões arquiteturais e stack](../../Decisoes_Arquiteturais.md) (#80): ADR-01, ADR-02, ADR-07 a ADR-10 e ADR-13.
- [DImp-01 – Implantação](../n1-contexto/DImp-01_Implantacao.md) (#87): artefato da SPA.
- [DPac-03 – Pacotes do front-end](../n2-containers/DPac_Pacotes.md) (#90): pacotes, Tabela 4, Tabela 5 e regra de dependência 7.
- [PIhc-01 a PIhc-31](../n2-containers/PIhc_Prototipos_IHC.md) (#96) e [protótipo de telas](../../../prototipacao/Prototipo.md) (#50): telas T-01 a T-64.
- [DCmp do back-end](DCmp_Backend.md) (#97): componentes de API dos DCmp-01 a DCmp-08.

**Uso de inteligência artificial**

- ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para redigir a primeira versão dos DCmp-11 a DCmp-19 (`.puml`) e desta descrição a partir da issue #98, do DPac-03, do DCmp do back-end, do PIhc e das decisões arquiteturais. Questão: Apêndice II, Seção II.15 ([Apêndice II](../../../entrega/apendices/Apendice_II_Prompts_IA.md)).

A lista consolidada do projeto está em [Referências](../../../entrega/Referencias.md).

---

## Histórico de revisões

| Versão | Data | Autora | Alteração |
|---|---|---|---|
| 1.0 | 08/12/2026 | Júlia de Souza Nascimento | Versão inicial dos DCmp-11 a DCmp-19 (issue #98) |
| 1.1 | 08/12/2026 | Júlia de Souza Nascimento | Correções da revisão do PR #138: interfaces fornecidas de volta ao DCmp-11 e links fixos do leiaute pelo `Roteador`; `Sessao` só para leitura (DCmp-13); seta `carrega sob demanda` nas áreas; perfis no DCmp-14, DCmp-16 e DCmp-19; navegação ao plano de ação pelo `FormularioFeedback`; grafia "Encarregado (DPO)"; imagens geradas de novo |
