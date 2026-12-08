# DSeq entre componentes – Parte 2: autenticação, organização, planos, painéis e LGPD

**Projeto:** Sistema Web de Feedback e Gestão de Competências (Trilha) · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Versão:** 1.0 · **Data:** 08/12/2026 · **Issue:** #101 · **Autora:** Ana Luísa Pereira dos Santos · **Revisor:** Davi Augusto Ferreira de Carvalho

| Item | Descrição |
|---|---|
| Tipo e natureza | Diagramas UML de sequência entre os componentes do backend, descritivos (notação UML 2.5.1 e PlantUML, como na parte 1) |
| Propósito | Mostrar, passo a passo, quais componentes conversam, por quais interfaces e em que ordem, nos fluxos de acesso, organização, desenvolvimento, painéis e privacidade |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelo DSeq da parte 1 (#100), pelo DSeq de operações de classe (#104) e pelos DCla (#103) |
| Uso no documento final | Seção 5 – N3 (Componentes) |
| Identificadores | `DSeq-15` a `DSeq-29` (o guia de padrões reserva `DSeq-01` a `DSeq-14` à parte 1, #100, que usou `DSeq-01` a `DSeq-12`) |

## Sumário

- [DSeq-15 – Login: e-mail e senha](#dseq-15--login-e-mail-e-senha)
- [DSeq-16 – Login: segundo fator por código do aplicativo](#dseq-16--login-segundo-fator-por-código-do-aplicativo)
- [DSeq-17 – Login: código de recuperação](#dseq-17--login-código-de-recuperação)
- [DSeq-18 – Redefinição de senha por link](#dseq-18--redefinição-de-senha-por-link)
- [DSeq-19 – Cadastro manual de colaborador (UC-01)](#dseq-19--cadastro-manual-de-colaborador-uc-01)
- [DSeq-20 – Importação do cadastro por planilha (UC-02)](#dseq-20--importação-do-cadastro-por-planilha-uc-02)
- [DSeq-21 – Registro de check-in (UC-18)](#dseq-21--registro-de-check-in-uc-18)
- [DSeq-22 – Criação do plano de ação (UC-19)](#dseq-22--criação-do-plano-de-ação-uc-19)
- [DSeq-23 – Acompanhamento do plano de ação (UC-20)](#dseq-23--acompanhamento-do-plano-de-ação-uc-20)
- [DSeq-24 – Definição de meta de desenvolvimento (UC-21)](#dseq-24--definição-de-meta-de-desenvolvimento-uc-21)
- [DSeq-25 – Painel de desenvolvimento do colaborador (UC-22)](#dseq-25--painel-de-desenvolvimento-do-colaborador-uc-22)
- [DSeq-26 – Painéis da equipe e da organização (UC-23)](#dseq-26--painéis-da-equipe-e-da-organização-uc-23)
- [DSeq-27 – Exercício de direitos do titular (UC-25)](#dseq-27--exercício-de-direitos-do-titular-uc-25)
- [DSeq-28 – Tratamento das solicitações de titulares (UC-27)](#dseq-28--tratamento-das-solicitações-de-titulares-uc-27)
- [DSeq-29 – Aplicação da política de retenção (UC-30)](#dseq-29--aplicação-da-política-de-retenção-uc-30)
- [Cobertura das classes do ECBD](#cobertura-das-classes-do-ecbd)
- [Consistência com os outros artefatos](#consistência-com-os-outros-artefatos)
- [Referências](#referências)
- [Histórico de revisões](#histórico-de-revisões)

## Convenções e escopo

Cada diagrama usa como participantes os componentes dos DCmp-01 a DCmp-09 e, quando o fluxo é de uma pessoa, o ator correspondente. As chamadas entre módulos usam só as interfaces de serviço da camada de aplicação (regra 3 do DPac-02): nenhum diagrama acessa o repositório de outro módulo. Os nomes das operações seguem os DCla (#103) quando a operação existe lá (por exemplo `autenticar`, `verificarTotp`, `definirMeta`, `registrarCheckIn`, `tratarSolicitacao`, `aplicarPoliticaRetencao`); as demais (prévia da importação, rascunho, pedido de redefinição, resumo e exportação dos dados do titular) são propostas deste artefato, que os DCla e os contratos (#105) podem incorporar. Onde houver diferença, vale o DCla.

**Ponto de partida.** Ao contrário da parte 1, que começa na SPA (`ClienteApi` e telas), os diagramas desta parte começam na API do módulo (ou no ator, no caso das rotinas agendadas). A SPA e a passagem por `ClienteApi` são as mesmas da parte 1 e não se repetem aqui. Como na parte 1, a validação da sessão e do token CSRF por `SegurancaSessaoCsrf` (ADR-08) aparece só onde ela muda o resultado.

Todos os componentes estão no mesmo JAR do DImp-01. O único sistema externo é o serviço de e-mail (DSeq-18), por SMTP com TLS (ADR-13). Os estereótipos `«externo»` e `«confidencial»` aparecem só como texto no participante, com legenda no diagrama, e não mudam a cor, como manda o guia de padrões.

Os diagramas desta parte cobrem os fluxos dos UC-01, UC-02, UC-18 a UC-23, UC-25, UC-27 e UC-30 e o login (ADR-07, ADR-08). A parte 1 (#100, [`DSeq_Componentes_Parte_1.md`](DSeq_Componentes_Parte_1.md)) cobre feedback e ciclo de avaliação; a tabela de cobertura, no fim, mostra o que cada parte registra de cada classe do ECBD.

## DSeq – Diagramas desta parte

### DSeq-15 – Login: e-mail e senha

| Campo | Valor |
|---|---|
| Identificador | `DSeq-15` |
| Título | Login: e-mail e senha |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostra como o primeiro fator (e-mail e senha) é conferido, como as falhas e a espera crescente são controladas e quando a sessão é criada. |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Ana Luísa Pereira dos Santos |
| Revisor | Davi Augusto Ferreira de Carvalho |
| Referências | ADR-07, ADR-08; RF-003, RF-064; RNF-006, RNF-021, RNF-022; RN-009; T-01, T-03; DCmp-01, DCmp-09 |
| Fonte | [`DSeq-15_Login_Senha.puml`](DSeq-15_Login_Senha.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 1 – Login: e-mail e senha (DSeq-15).**

![DSeq-15 – Login: e-mail e senha](img/DSeq-15_Login_Senha.png)

Fonte: elaborado pelo grupo (2026).

#### Descrição

Mostra o login de um usuário, do pedido da tela até a criação da sessão. O diagrama separa três saídas: falha, segundo fator pendente e acesso concedido. Nas falhas a resposta é sempre a mesma mensagem, que não diz se o e-mail existe nem qual dado está errado (RN-009, ADR-07 item 3).

Fica de fora o conteúdo do segundo fator, mostrado no DSeq-16 (código do aplicativo) e no DSeq-17 (código de recuperação). A tela de login mostra o atalho para o canal de denúncias com a URL guardada em `ConfiguracaoOrganizacao`; o backend só entrega o valor e não chama o canal (DCmp-01).

#### Participantes

**Tabela 1 – Participantes do DSeq-15.** Atores e componentes que aparecem no diagrama, na ordem da figura.

| Participante | Tipo | Responsabilidade neste diagrama | Referências |
|---|---|---|---|
| Usuário | Ator | Pessoa que tenta entrar no sistema (qualquer perfil). | RF-003, RNF-006 |
| `API de organização` | Componente (DCmp-01) | Valida o formato HTTP, converte DTOs e delega autenticação e cadastros à aplicação. | DCmp-01 |
| `AuthService` | Componente de aplicação (DCmp-01) | Valida senha e segundo fator, controla falhas e espera, cria e eleva a sessão. | ADR-07, ADR-08 |
| `Repositórios de organização` | Componente de persistência (DCmp-01) | Lê e grava as entidades do módulo `organizacao` no esquema `trilha`. | DCmp-01 |
| `SegurancaSessaoCsrf` | Componente transversal (DCmp-09) | Cria e valida a sessão no servidor (Spring Session) e confere o token CSRF. | ADR-08 |

#### Classes do ECBD neste diagrama

**Tabela 2 – Classes do ECBD que aparecem no DSeq-15.** Serve para a conferência de cobertura (item e).

| Classe | Módulo | Como aparece |
|---|---|---|
| `Colaborador` | `organizacao` | Citada em: buscar Colaborador por e-mail (com PerfilColaborador) |
| `PerfilColaborador` | `organizacao` | Citada em: buscar Colaborador por e-mail (com PerfilColaborador) |
| `ConfiguracaoOrganizacao` | `organizacao` | Citada em: ler ConfiguracaoOrganizacao |

#### Decisões e observações

- A sessão nasce depois do primeiro fator, com `segundoFatorConcluido = falso`, como prevê o ADR-08 (item 2: a sessão guarda se o segundo fator foi concluído). Enquanto o valor for falso, a sessão só serve para a verificação do segundo fator.
- As falhas e a espera ficam no próprio `Colaborador` (`falhas_login_consecutivas`, `login_bloqueado_ate`), conforme o EOBD. O diagrama não mostra o cálculo da espera, que está no ADR-07 (30 s até 1 h).
- O ADR-07 não diz se a falha de um e-mail inexistente conta como tentativa. Como não há conta para contar, o diagrama não grava nada nesse caso.

#### Rastreabilidade

**Tabela 3 – Requisitos e decisões atendidos pelo DSeq-15.**

| Requisito ou decisão | Onde aparece no diagrama |
|---|---|
| ADR-07 (item 1) | Conferência do hash Argon2id no ramo final |
| ADR-07 (item 3), RNF-006 | Espera crescente gravada em `Colaborador` |
| ADR-08 | `SegurancaSessaoCsrf` cria a sessão com o indicador de segundo fator |
| RN-009, T-03 | Mensagem única nas duas falhas |
| RF-064 | Atalho para o canal de denúncias na tela de login |

---

### DSeq-16 – Login: segundo fator por código do aplicativo

| Campo | Valor |
|---|---|
| Identificador | `DSeq-16` |
| Título | Login: segundo fator por código do aplicativo |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostra a conferência do código TOTP de 6 dígitos, a espera crescente, a desativação do autenticador e a elevação da sessão. |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Ana Luísa Pereira dos Santos |
| Revisor | Davi Augusto Ferreira de Carvalho |
| Referências | ADR-07, ADR-08, ADR-11; RNF-006; T-02; DCmp-01, DCmp-09 |
| Fonte | [`DSeq-16_Login_Segundo_Fator.puml`](DSeq-16_Login_Segundo_Fator.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 2 – Login: segundo fator por código do aplicativo (DSeq-16).**

![DSeq-16 – Login: segundo fator por código do aplicativo](img/DSeq-16_Login_Segundo_Fator.png)

Fonte: elaborado pelo grupo (2026).

#### Descrição

Mostra a segunda etapa do login para quem tem o autenticador ativo. O código só é aceito dentro de uma sessão que o primeiro fator criou (DSeq-15). O segredo TOTP fica cifrado no `Colaborador` e é decifrado só no momento da conferência, com `K_dados` (ADR-11).

Quando o código está certo, a sessão ganha um novo identificador e passa a valer como autenticada (elevação de privilégio, ADR-08 item 1). Quando está errado, a falha soma na mesma contagem do primeiro fator.

#### Participantes

**Tabela 4 – Participantes do DSeq-16.** Atores e componentes que aparecem no diagrama, na ordem da figura.

| Participante | Tipo | Responsabilidade neste diagrama | Referências |
|---|---|---|---|
| Usuário | Ator | Pessoa que tenta entrar no sistema (qualquer perfil). | RF-003, RNF-006 |
| `API de organização` | Componente (DCmp-01) | Valida o formato HTTP, converte DTOs e delega autenticação e cadastros à aplicação. | DCmp-01 |
| `SegurancaSessaoCsrf` | Componente transversal (DCmp-09) | Cria e valida a sessão no servidor (Spring Session) e confere o token CSRF. | ADR-08 |
| `AuthService` | Componente de aplicação (DCmp-01) | Valida senha e segundo fator, controla falhas e espera, cria e eleva a sessão. | ADR-07, ADR-08 |
| `Repositórios de organização` | Componente de persistência (DCmp-01) | Lê e grava as entidades do módulo `organizacao` no esquema `trilha`. | DCmp-01 |
| `CriptografiaCampos` | Componente transversal (DCmp-09) | Cifra e decifra campos sensíveis com `K_dados`; não recebe K_vinculo. | ADR-11 |

#### Classes do ECBD neste diagrama

**Tabela 5 – Classes do ECBD que aparecem no DSeq-16.** Serve para a conferência de cobertura (item e).

| Classe | Módulo | Como aparece |
|---|---|---|
| `Colaborador` | `organizacao` | Citada em: sessão do Colaborador |

#### Decisões e observações

- O ADR-08 manda trocar o identificador da sessão a cada login e a cada elevação de privilégio. O diagrama aplica isso na conferência do segundo fator.
- O ADR-07 diz que o autenticador é desativado em 100 falhas e o ADR-08 diz que desativar o autenticador apaga todas as sessões. Os dois efeitos aparecem no bloco `opt`.
- Depois da desativação, RH e Administrador ficam sem o segundo fator obrigatório. O ADR-07 não diz como a conta volta a ter o autenticador; fica como ponto a decidir pelo grupo (sugestão: cadastrar de novo o autenticador pelo código de recuperação ou por ação do Administrador).

#### Rastreabilidade

**Tabela 6 – Requisitos e decisões atendidos pelo DSeq-16.**

| Requisito ou decisão | Onde aparece no diagrama |
|---|---|
| ADR-07 (item 2) | TOTP de 6 dígitos, janela de 30 s, segredo cifrado |
| ADR-07 (item 3), RNF-006 | Espera crescente e desativação em 100 falhas |
| ADR-08 (itens 1, 3 e 5) | Elevação da sessão, limites de 1 h e 24 h, apagar sessões |
| ADR-11 | `CriptografiaCampos` decifra o segredo com `K_dados` |

---

### DSeq-17 – Login: código de recuperação

| Campo | Valor |
|---|---|
| Identificador | `DSeq-17` |
| Título | Login: código de recuperação |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostra o uso de um dos 10 códigos de recuperação no lugar do código do aplicativo. |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Ana Luísa Pereira dos Santos |
| Revisor | Davi Augusto Ferreira de Carvalho |
| Referências | ADR-07, ADR-08; RNF-006; T-02; DCmp-01, DCmp-09 |
| Fonte | [`DSeq-17_Login_Codigo_Recuperacao.puml`](DSeq-17_Login_Codigo_Recuperacao.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 3 – Login: código de recuperação (DSeq-17).**

![DSeq-17 – Login: código de recuperação](img/DSeq-17_Login_Codigo_Recuperacao.png)

Fonte: elaborado pelo grupo (2026).

#### Descrição

Mostra a alternativa ao código do aplicativo para quem perdeu o acesso ao autenticador. O usuário informa um dos 10 códigos de recuperação gerados no cadastro do autenticador. Cada código vale uma vez e fica guardado como hash (ADR-07 item 2).

O resultado é o mesmo do DSeq-16: a sessão é elevada e passa a valer como autenticada. As falhas somam na mesma contagem, com a mesma espera.

#### Participantes

**Tabela 7 – Participantes do DSeq-17.** Atores e componentes que aparecem no diagrama, na ordem da figura.

| Participante | Tipo | Responsabilidade neste diagrama | Referências |
|---|---|---|---|
| Usuário | Ator | Pessoa que tenta entrar no sistema (qualquer perfil). | RF-003, RNF-006 |
| `API de organização` | Componente (DCmp-01) | Valida o formato HTTP, converte DTOs e delega autenticação e cadastros à aplicação. | DCmp-01 |
| `SegurancaSessaoCsrf` | Componente transversal (DCmp-09) | Cria e valida a sessão no servidor (Spring Session) e confere o token CSRF. | ADR-08 |
| `AuthService` | Componente de aplicação (DCmp-01) | Valida senha e segundo fator, controla falhas e espera, cria e eleva a sessão. | ADR-07, ADR-08 |
| `Repositórios de organização` | Componente de persistência (DCmp-01) | Lê e grava as entidades do módulo `organizacao` no esquema `trilha`. | DCmp-01 |

#### Classes do ECBD neste diagrama

**Tabela 8 – Classes do ECBD que aparecem no DSeq-17.** Serve para a conferência de cobertura (item e).

| Classe | Módulo | Como aparece |
|---|---|---|
| `Colaborador` | `organizacao` | Citada em: sessão do Colaborador com segundo fator pendente |

#### Decisões e observações

- O diagrama não mostra a geração dos 10 códigos nem o cadastro do autenticador, que são do fluxo de configuração do segundo fator e não estão nos casos de uso desta entrega.
- Os códigos ficam na tabela `codigo_recuperacao` do EOBD, ligada ao `Colaborador`; por isso o diagrama a trata como parte dos repositórios de organização.

#### Rastreabilidade

**Tabela 9 – Requisitos e decisões atendidos pelo DSeq-17.**

| Requisito ou decisão | Onde aparece no diagrama |
|---|---|
| ADR-07 (item 2) | Códigos de uso único guardados como hash |
| ADR-07 (item 3) | Mesma contagem e mesma espera de falhas |
| ADR-08 (item 1) | Sessão elevada com novo identificador |

---

### DSeq-18 – Redefinição de senha por link

| Campo | Valor |
|---|---|
| Identificador | `DSeq-18` |
| Título | Redefinição de senha por link |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostra o pedido do link de redefinição, o envio por e-mail pela caixa de saída e a troca da senha. |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Ana Luísa Pereira dos Santos |
| Revisor | Davi Augusto Ferreira de Carvalho |
| Referências | ADR-06, ADR-07, ADR-08, ADR-13; RF-040; RNF-006; DCmp-01, DCmp-08, DCmp-09 |
| Fonte | [`DSeq-18_Redefinicao_Senha.puml`](DSeq-18_Redefinicao_Senha.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 4 – Redefinição de senha por link (DSeq-18).**

![DSeq-18 – Redefinição de senha por link](img/DSeq-18_Redefinicao_Senha.png)

Fonte: elaborado pelo grupo (2026).

#### Descrição

Mostra o caminho completo da redefinição: o pedido do link, o envio por e-mail e a troca da senha. A resposta ao pedido é a mesma exista ou não o e-mail, para não revelar quem tem conta (ADR-07 item 3).

O envio não é feito dentro do pedido. O `NotificacaoService` grava a mensagem na caixa de saída na mesma transação do token, e uma rotina entrega depois pelo `AdaptadorSMTP`, conforme o padrão de caixa de saída do ADR-06. O corpo da mensagem leva só o link, sem dados de feedback (DCmp-08).

#### Participantes

**Tabela 10 – Participantes do DSeq-18.** Atores e componentes que aparecem no diagrama, na ordem da figura.

| Participante | Tipo | Responsabilidade neste diagrama | Referências |
|---|---|---|---|
| Usuário | Ator | Pessoa que tenta entrar no sistema (qualquer perfil). | RF-003, RNF-006 |
| `API de organização` | Componente (DCmp-01) | Valida o formato HTTP, converte DTOs e delega autenticação e cadastros à aplicação. | DCmp-01 |
| `AuthService` | Componente de aplicação (DCmp-01) | Valida senha e segundo fator, controla falhas e espera, cria e eleva a sessão. | ADR-07, ADR-08 |
| `Repositórios de organização` | Componente de persistência (DCmp-01) | Lê e grava as entidades do módulo `organizacao` no esquema `trilha`. | DCmp-01 |
| `NotificacaoService` | Componente de aplicação (DCmp-08) | Implementa `Notificador`: grava a notificação e a mensagem na caixa de saída, aplicando as preferências. | ADR-06, RF-040 |
| `AdaptadorSMTP` | Adaptador de saída (DCmp-08) | Entrega as mensagens da caixa de saída ao provedor por SMTP com TLS. | ADR-13 |
| `Serviço de e-mail` «externo» | Sistema externo | Provedor de e-mail contratado. | ADR-13 |
| `SegurancaSessaoCsrf` | Componente transversal (DCmp-09) | Cria e valida a sessão no servidor (Spring Session) e confere o token CSRF. | ADR-08 |

#### Classes do ECBD neste diagrama

**Tabela 11 – Classes do ECBD que aparecem no DSeq-18.** Serve para a conferência de cobertura (item e).

| Classe | Módulo | Como aparece |
|---|---|---|
| `Colaborador` | `organizacao` | Citada em: buscar Colaborador ATIVO por e-mail |

#### Decisões e observações

- Para RH e Administrador, o ADR-07 (item 4) exige o segundo fator ou um código de recuperação antes de trocar a senha. O diagrama indica a exigência com uma ação própria e remete aos DSeq-16 e DSeq-17, para não repetir os passos.
- O ADR-08 manda apagar todas as sessões ao trocar a senha; o último passo cumpre isso.
- O diagrama chama o contrato `Notificador` pelo `AuthService` e não pelo `OrganizacaoService`. As duas classes pertencem a `organizacao`; a escolha não muda a dependência entre módulos.
- O aviso com o link de redefinição é só e-mail, e `TipoNotificacao` não tem tipo para ele (ver a pendência de tipos de aviso no fim do documento).

#### Rastreabilidade

**Tabela 12 – Requisitos e decisões atendidos pelo DSeq-18.**

| Requisito ou decisão | Onde aparece no diagrama |
|---|---|
| ADR-07 (itens 1, 3 e 4) | Link de 1 h, resposta igual, regra para RH e Administrador |
| ADR-06 | Mensagem gravada na caixa de saída na mesma transação |
| ADR-08 (item 5) | Sessões apagadas depois da troca |
| ADR-13 | SMTP com TLS ao serviço de e-mail |

---

### DSeq-19 – Cadastro manual de colaborador (UC-01)

| Campo | Valor |
|---|---|
| Identificador | `DSeq-19` |
| Título | Cadastro manual de colaborador (UC-01) |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostra o cadastro de um colaborador por RH ou Administrador, com perfis, auditoria e convite de primeiro acesso. |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Ana Luísa Pereira dos Santos |
| Revisor | Davi Augusto Ferreira de Carvalho |
| Referências | UC-01; RF-001, RF-003; RN-013, RN-016; RNF-005; ADR-09, ADR-12; DCmp-01, DCmp-07, DCmp-08 |
| Fonte | [`DSeq-19_Cadastro_Colaborador.puml`](DSeq-19_Cadastro_Colaborador.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 5 – Cadastro manual de colaborador (UC-01) (DSeq-19).**

![DSeq-19 – Cadastro manual de colaborador (UC-01)](img/DSeq-19_Cadastro_Colaborador.png)

Fonte: elaborado pelo grupo (2026).

#### Descrição

Mostra o fluxo principal do UC-01: o RH ou Administrador confirma o cadastro, o sistema valida as regras e grava o colaborador com os perfis. O acesso é conferido na entrada (perfil e segundo fator) e de novo no serviço, como pede o ADR-09.

O convite de primeiro acesso é pedido pelo contrato `Notificador`; o envio por e-mail segue o mesmo caminho da caixa de saída do DSeq-18. Cargos e equipes são lidos, não alterados: o cadastro deles é a extensão 1a do UC-01 e não entra neste diagrama.

#### Participantes

**Tabela 13 – Participantes do DSeq-19.** Atores e componentes que aparecem no diagrama, na ordem da figura.

| Participante | Tipo | Responsabilidade neste diagrama | Referências |
|---|---|---|---|
| RH ou Administrador | Ator | Cadastra e importa colaboradores, com segundo fator ativo. | RF-001, RF-003, RNF-006 |
| `API de organização` | Componente (DCmp-01) | Valida o formato HTTP, converte DTOs e delega autenticação e cadastros à aplicação. | DCmp-01 |
| `SegurancaSessaoCsrf` | Componente transversal (DCmp-09) | Cria e valida a sessão no servidor (Spring Session) e confere o token CSRF. | ADR-08 |
| `OrganizacaoService` | Componente de aplicação (DCmp-01) | Mantém colaboradores, cargos, equipes, perfis e importações; consultado pelos outros módulos para escopo e perfis. | DCmp-01, ADR-09 |
| `Repositórios de organização` | Componente de persistência (DCmp-01) | Lê e grava as entidades do módulo `organizacao` no esquema `trilha`. | DCmp-01 |
| `AuditoriaService` | Componente de aplicação (DCmp-07) | Implementa a interface `Auditoria`; grava a trilha no esquema `auditoria` (INSERT e SELECT). | ADR-12, RNF-005 |
| `NotificacaoService` | Componente de aplicação (DCmp-08) | Implementa `Notificador`: grava a notificação e a mensagem na caixa de saída, aplicando as preferências. | ADR-06, RF-040 |

#### Classes do ECBD neste diagrama

**Tabela 14 – Classes do ECBD que aparecem no DSeq-19.** Serve para a conferência de cobertura (item e).

| Classe | Módulo | Como aparece |
|---|---|---|
| `Colaborador` | `organizacao` | Citada em: gravar Colaborador ATIVO (marca menor de 18 anos pela data de nascimento) |
| `PerfilColaborador` | `organizacao` | Citada em: gravar PerfilColaborador (COLABORADOR e os perfis escolhidos) |
| `Cargo` | `organizacao` | Citada em: ler Cargo e Equipe ativos |
| `Equipe` | `organizacao` | Citada em: ler Cargo e Equipe ativos |

#### Decisões e observações

- O cadastro grava sempre o perfil `COLABORADOR` e mais os perfis escolhidos (RF-003). Nenhum campo de dado sensível é gravado (RN-013).
- A auditoria usa a interface `Auditoria` implementada em `privacidade` (DCmp-01). A ação `CRIACAO` vem da enumeração `AcaoAuditoria` do DDC-07.
- O convite de primeiro acesso não tem tipo em `TipoNotificacao` (ver a pendência de tipos de aviso no fim do documento).

#### Rastreabilidade

**Tabela 15 – Requisitos e decisões atendidos pelo DSeq-19.**

| Requisito ou decisão | Onde aparece no diagrama |
|---|---|
| RF-001, RF-003 | Gravação de `Colaborador` e `PerfilColaborador` |
| RN-013, RN-016 | Sem dado sensível; marca de menor de 18 anos |
| RNF-005 | `Auditoria.registrar` na criação |
| ADR-09 | Perfil conferido em `SegurancaSessaoCsrf` e no serviço |

---

### DSeq-20 – Importação do cadastro por planilha (UC-02)

| Campo | Valor |
|---|---|
| Identificador | `DSeq-20` |
| Título | Importação do cadastro por planilha (UC-02) |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostra a leitura do CSV, a prévia sem gravação, a confirmação e o registro da importação. |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Ana Luísa Pereira dos Santos |
| Revisor | Davi Augusto Ferreira de Carvalho |
| Referências | UC-02; RF-001, RF-002; RN-013; RNF-005, RNF-021; ADR-09, ADR-12; DCmp-01, DCmp-07, DCmp-08 |
| Fonte | [`DSeq-20_Importacao_Planilha.puml`](DSeq-20_Importacao_Planilha.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 6 – Importação do cadastro por planilha (UC-02) (DSeq-20).**

![DSeq-20 – Importação do cadastro por planilha (UC-02)](img/DSeq-20_Importacao_Planilha.png)

Fonte: elaborado pelo grupo (2026).

#### Descrição

Mostra o UC-02 em dois momentos. No primeiro, o sistema lê o arquivo e devolve uma prévia, sem gravar nada. No segundo, depois da confirmação, grava na ordem cargos, equipes e colaboradores, monta a hierarquia e registra a importação.

Linhas com erro nunca são gravadas, e uma linha válida que depende de uma linha com erro também fica de fora (UC02-D01). As colunas que o sistema não prevê são descartadas (RN-013).

#### Participantes

**Tabela 16 – Participantes do DSeq-20.** Atores e componentes que aparecem no diagrama, na ordem da figura.

| Participante | Tipo | Responsabilidade neste diagrama | Referências |
|---|---|---|---|
| RH ou Administrador | Ator | Cadastra e importa colaboradores, com segundo fator ativo. | RF-001, RF-003, RNF-006 |
| `API de organização` | Componente (DCmp-01) | Valida o formato HTTP, converte DTOs e delega autenticação e cadastros à aplicação. | DCmp-01 |
| `SegurancaSessaoCsrf` | Componente transversal (DCmp-09) | Cria e valida a sessão no servidor (Spring Session) e confere o token CSRF. | ADR-08 |
| `OrganizacaoService` | Componente de aplicação (DCmp-01) | Mantém colaboradores, cargos, equipes, perfis e importações; consultado pelos outros módulos para escopo e perfis. | DCmp-01, ADR-09 |
| `Repositórios de organização` | Componente de persistência (DCmp-01) | Lê e grava as entidades do módulo `organizacao` no esquema `trilha`. | DCmp-01 |
| `AuditoriaService` | Componente de aplicação (DCmp-07) | Implementa a interface `Auditoria`; grava a trilha no esquema `auditoria` (INSERT e SELECT). | ADR-12, RNF-005 |
| `NotificacaoService` | Componente de aplicação (DCmp-08) | Implementa `Notificador`: grava a notificação e a mensagem na caixa de saída, aplicando as preferências. | ADR-06, RF-040 |

#### Classes do ECBD neste diagrama

**Tabela 17 – Classes do ECBD que aparecem no DSeq-20.** Serve para a conferência de cobertura (item e).

| Classe | Módulo | Como aparece |
|---|---|---|
| `ImportacaoCadastro` | `organizacao` | Citada em: gravar ImportacaoCadastro (ator, data e hora, arquivo, linhas importadas e com erro, erros) |
| `Cargo` | `organizacao` | Citada em: ler Cargo, Equipe e Colaborador existentes |
| `Equipe` | `organizacao` | Citada em: ler Cargo, Equipe e Colaborador existentes |
| `Colaborador` | `organizacao` | Citada em: ler Cargo, Equipe e Colaborador existentes |
| `PerfilColaborador` | `organizacao` | Citada em: gravar Cargo, depois Equipe, depois Colaborador e PerfilColaborador das linhas válidas |

#### Decisões e observações

- Entre a prévia e a confirmação nada fica gravado. O diagrama assume que a confirmação revalida o arquivo; se o arquivo é reenviado ou guardado temporariamente no servidor é decisão de implementação (DCla), e este diagrama vale para os dois jeitos.
- O UC-02 diz que a gravação grava só as linhas válidas. O diagrama não detalha se cada grupo (cargos, equipes, colaboradores) é uma transação; sugere-se uma única transação para a importação inteira, para não deixar hierarquia pela metade.
- O convite de primeiro acesso não tem tipo em `TipoNotificacao` (ver a pendência de tipos de aviso no fim do documento).

#### Rastreabilidade

**Tabela 18 – Requisitos e decisões atendidos pelo DSeq-20.**

| Requisito ou decisão | Onde aparece no diagrama |
|---|---|
| RF-001, RF-002 | Gravação de `Cargo`, `Equipe`, `Colaborador` e hierarquia |
| RN-013 | Colunas não previstas descartadas |
| RNF-021 | Prévia com linha, coluna e correção sugerida |
| RNF-005 | `ImportacaoCadastro` e `Auditoria.registrar` |

---

### DSeq-21 – Registro de check-in (UC-18)

| Campo | Valor |
|---|---|
| Identificador | `DSeq-21` |
| Título | Registro de check-in (UC-18) |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostra a configuração do check-in periódico, o registro com rascunho e as medições dos indicadores. |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Ana Luísa Pereira dos Santos |
| Revisor | Davi Augusto Ferreira de Carvalho |
| Referências | UC-18; RF-023, RF-036, RF-041; RN-003, RN-008; RNF-012, RNF-015; ADR-09; DCmp-05, DCmp-02, DCmp-08 |
| Fonte | [`DSeq-21_Registro_CheckIn.puml`](DSeq-21_Registro_CheckIn.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 7 – Registro de check-in (UC-18) (DSeq-21).**

![DSeq-21 – Registro de check-in (UC-18)](img/DSeq-21_Registro_CheckIn.png)

Fonte: elaborado pelo grupo (2026).

#### Descrição

Mostra o UC-18 inteiro: configuração do check-in periódico (opcional), lista dos check-ins previstos, preenchimento com rascunho salvo a cada campo e conclusão. Na conclusão, o serviço grava o check-in, liga-o às metas e aos planos em andamento e grava uma medição para cada indicador avaliado.

O módulo `desenvolvimento` consulta `organizacao` para o escopo da equipe e `competencias` para as perguntas. O aviso ao colaborador é pedido pelo contrato `Notificador` (D-06 do DPac-02).

#### Participantes

**Tabela 19 – Participantes do DSeq-21.** Atores e componentes que aparecem no diagrama, na ordem da figura.

| Participante | Tipo | Responsabilidade neste diagrama | Referências |
|---|---|---|---|
| Gestor | Ator | Conduz check-ins, planos e metas da sua equipe. | RF-003, RF-041, RF-042 |
| `API de desenvolvimento` | Componente (DCmp-05) | Recebe comandos e consultas de metas, check-ins e planos e os delega à aplicação. | DCmp-05 |
| `DesenvolvimentoService` | Componente de aplicação (DCmp-05) | Mantém metas, indicadores, medições, check-ins e planos de ação. | DCmp-05 |
| `OrganizacaoService` | Componente de aplicação (DCmp-01) | Mantém colaboradores, cargos, equipes, perfis e importações; consultado pelos outros módulos para escopo e perfis. | DCmp-01, ADR-09 |
| `CompetenciaService` | Componente de aplicação (DCmp-02) | Fornece competências, questionários e perguntas a outros módulos. | DCmp-02 |
| `Repositórios de desenvolvimento` | Componente de persistência (DCmp-05) | Lê e grava as entidades do módulo `desenvolvimento`. | DCmp-05 |
| `NotificacaoService` | Componente de aplicação (DCmp-08) | Implementa `Notificador`: grava a notificação e a mensagem na caixa de saída, aplicando as preferências. | ADR-06, RF-040 |

#### Classes do ECBD neste diagrama

**Tabela 20 – Classes do ECBD que aparecem no DSeq-21.** Serve para a conferência de cobertura (item e).

| Classe | Módulo | Como aparece |
|---|---|---|
| `ConfiguracaoCheckIn` | `desenvolvimento` | Citada em: gravar ConfiguracaoCheckIn (SEMANAL, QUINZENAL ou MENSAL) |
| `CheckIn` | `desenvolvimento` | Citada em: ler CheckIn previstos (de CicloAvaliacao ou de ConfiguracaoCheckIn) |
| `CheckInMeta` | `desenvolvimento` | Citada em: gravar CheckIn (data_realizada), CheckInMeta e CheckInPlano |
| `CheckInPlano` | `desenvolvimento` | Citada em: gravar CheckIn (data_realizada), CheckInMeta e CheckInPlano |
| `MedicaoIndicador` | `desenvolvimento` | Citada em: gravar MedicaoIndicador (valor, data e autor; sem valor não vira zero, RN-008) |
| `Indicador` | `desenvolvimento` | Citada em: ler Indicador, Meta e PlanoAcao em andamento do colaborador |
| `Meta` | `desenvolvimento` | Citada em: ler Indicador, Meta e PlanoAcao em andamento do colaborador |
| `PlanoAcao` | `desenvolvimento` | Citada em: ler Indicador, Meta e PlanoAcao em andamento do colaborador |
| `CicloAvaliacao` | `avaliacao` | Citada em: ler CheckIn previstos (de CicloAvaliacao ou de ConfiguracaoCheckIn) |
| `Questionario` | `competencias` | Citada em: escolhe o colaborador, a frequência e o Questionario |
| `Pergunta` | `competencias` | Citada em: CompetenciaService: Pergunta do Questionario do período (diferentes das anteriores) |
| `Notificacao` | `notificacao` | Citada em: Notificador: avisar o colaborador (Notificacao do tipo CHECKIN) |

#### Decisões e observações

- O UC18-D02 diz que, depois da consolidação do ciclo, os indicadores não aceitam valores. O DCmp-05 não tem dependência de `avaliacao` (o DPac-02 evita o ciclo de dependência), então o diagrama só mostra o resultado: o indicador já encerrado recusa a medição. Quem encerra os indicadores é a consolidação do ciclo, no DSeq-10 da parte 1; ali, a `avaliacao` deve pedir o encerramento a `desenvolvimento` pela interface `DesenvolvimentoService`, que ela já requer (DCmp-04). Pendência para o #100.
- O UC-18 não lista auditoria entre as garantias de sucesso; por isso o diagrama não chama `Auditoria`. Se o grupo quiser auditar o check-in, basta acrescentar a chamada depois da gravação.
- O rascunho segue o RNF-012: é enviado ao servidor a cada campo, sem guardar nada no navegador (ADR-08).

#### Rastreabilidade

**Tabela 21 – Requisitos e decisões atendidos pelo DSeq-21.**

| Requisito ou decisão | Onde aparece no diagrama |
|---|---|
| RF-041 | `ConfiguracaoCheckIn` e lista dos previstos |
| RF-023, RN-008 | `MedicaoIndicador`; ausência de valor não vira zero |
| RF-036 | Perguntas diferentes entre períodos, vindas de `competencias` |
| RNF-012, RNF-015 | Rascunho a cada campo e confirmação |
| UC-31 | Aviso ao colaborador pelo contrato `Notificador` |

---

### DSeq-22 – Criação do plano de ação (UC-19)

| Campo | Valor |
|---|---|
| Identificador | `DSeq-22` |
| Título | Criação do plano de ação (UC-19) |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostra o plano criado a partir de um feedback construtivo, a confirmação do receptor e a abertura para acompanhamento. |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Ana Luísa Pereira dos Santos |
| Revisor | Davi Augusto Ferreira de Carvalho |
| Referências | UC-19; RF-040, RF-042, RF-048; RN-006; RNF-001, RNF-015; ADR-09, ADR-10, ADR-12; DCmp-05, DCmp-03, DCmp-08 |
| Fonte | [`DSeq-22_Criacao_Plano_Acao.puml`](DSeq-22_Criacao_Plano_Acao.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 8 – Criação do plano de ação (UC-19) (DSeq-22).**

![DSeq-22 – Criação do plano de ação (UC-19)](img/DSeq-22_Criacao_Plano_Acao.png)

Fonte: elaborado pelo grupo (2026).

#### Descrição

Mostra o UC-19 em duas fases. Na primeira, o Gestor (emissor) monta o plano a partir de um feedback construtivo: ações, pontos de monitoramento e data final. O plano nasce `AGUARDANDO_CONFIRMACAO` e o receptor é avisado. Na segunda, o receptor confirma e o plano passa a `ABERTO`.

O módulo `desenvolvimento` não lê as tabelas de feedback: pede ao `FeedbackService`, que aplica as regras de visibilidade. Assim o plano só é visto por quem pode ver o feedback de origem (RNF-001).

#### Participantes

**Tabela 22 – Participantes do DSeq-22.** Atores e componentes que aparecem no diagrama, na ordem da figura.

| Participante | Tipo | Responsabilidade neste diagrama | Referências |
|---|---|---|---|
| Gestor | Ator | Conduz check-ins, planos e metas da sua equipe. | RF-003, RF-041, RF-042 |
| Receptor | Ator | Colaborador que recebeu o feedback e confirma o plano. | RN-006 |
| `API de desenvolvimento` | Componente (DCmp-05) | Recebe comandos e consultas de metas, check-ins e planos e os delega à aplicação. | DCmp-05 |
| `DesenvolvimentoService` | Componente de aplicação (DCmp-05) | Mantém metas, indicadores, medições, check-ins e planos de ação. | DCmp-05 |
| `FeedbackService` | Componente de aplicação (DCmp-03) | Fornece feedbacks, fatos e regras de visibilidade a outros módulos. | DCmp-03 |
| `Repositórios de desenvolvimento` | Componente de persistência (DCmp-05) | Lê e grava as entidades do módulo `desenvolvimento`. | DCmp-05 |
| `AuditoriaService` | Componente de aplicação (DCmp-07) | Implementa a interface `Auditoria`; grava a trilha no esquema `auditoria` (INSERT e SELECT). | ADR-12, RNF-005 |
| `NotificacaoService` | Componente de aplicação (DCmp-08) | Implementa `Notificador`: grava a notificação e a mensagem na caixa de saída, aplicando as preferências. | ADR-06, RF-040 |

#### Classes do ECBD neste diagrama

**Tabela 23 – Classes do ECBD que aparecem no DSeq-22.** Serve para a conferência de cobertura (item e).

| Classe | Módulo | Como aparece |
|---|---|---|
| `PlanoAcao` | `desenvolvimento` | Citada em: gravar PlanoAcao (AGUARDANDO_CONFIRMACAO), AcaoPlano e PontoMonitoramento |
| `AcaoPlano` | `desenvolvimento` | Citada em: gravar PlanoAcao (AGUARDANDO_CONFIRMACAO), AcaoPlano e PontoMonitoramento |
| `PontoMonitoramento` | `desenvolvimento` | Citada em: gravar PlanoAcao (AGUARDANDO_CONFIRMACAO), AcaoPlano e PontoMonitoramento |
| `Feedback` | `feedback` | Citada em: FeedbackService: obter o Feedback visível ao Gestor (DestinatarioVisibilidade) |
| `Fato` | `feedback` | Citada em: Feedback, Fato (FeedbackFato), FeedbackCompetencia e reflexão do receptor |
| `FeedbackFato` | `feedback` | Citada em: Feedback, Fato (FeedbackFato), FeedbackCompetencia e reflexão do receptor |
| `FeedbackCompetencia` | `feedback` | Citada em: Feedback, Fato (FeedbackFato), FeedbackCompetencia e reflexão do receptor |
| `DestinatarioVisibilidade` | `feedback` | Citada em: FeedbackService: obter o Feedback visível ao Gestor (DestinatarioVisibilidade) |
| `RegistroAuditoria` | `privacidade` | Citada em: Auditoria.registrar(CRIACAO, PlanoAcao) em RegistroAuditoria |

#### Decisões e observações

- No feedback confidencial, o plano é definido pelo receptor e pelo gestor direto, e o emissor fica nulo (UC19-D04, `PlanoAcao.gestor_id`). O diagrama não mostra o vínculo do emissor porque o `FeedbackService` não o entrega a `desenvolvimento` (ADR-10).
- O UC-19 não cita auditoria. O DCmp-05 exige `Auditoria` para alterações auditáveis; o diagrama registra a abertura do plano. Se o grupo preferir não auditar, a chamada pode sair sem mudar o restante.
- O lembrete dos pontos de monitoramento e da data final não é enviado neste fluxo: a rotina que o envia está no DSeq-23, no módulo dono do prazo (D-06 do DPac-02).
- O aviso ao Gestor sobre a confirmação do plano não tem tipo em `TipoNotificacao`; `PLANO_PARA_CONFIRMAR` existe só para o aviso ao receptor (ver a pendência de tipos de aviso).

#### Rastreabilidade

**Tabela 24 – Requisitos e decisões atendidos pelo DSeq-22.**

| Requisito ou decisão | Onde aparece no diagrama |
|---|---|
| RF-042 | `PlanoAcao`, `AcaoPlano` e `PontoMonitoramento` gravados |
| RN-006 | Plano aberto só depois da confirmação do receptor |
| RNF-001, ADR-09, ADR-10 | Visibilidade pelo `FeedbackService` |
| RF-040 | Avisos pelo contrato `Notificador` |

---

### DSeq-23 – Acompanhamento do plano de ação (UC-20)

| Campo | Valor |
|---|---|
| Identificador | `DSeq-23` |
| Título | Acompanhamento do plano de ação (UC-20) |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostra o lembrete de prazos pela rotina agendada, o registro dos pontos de monitoramento e o fechamento do plano. |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Ana Luísa Pereira dos Santos |
| Revisor | Davi Augusto Ferreira de Carvalho |
| Referências | UC-20; RF-040, RF-043, RF-045, RF-048; RNF-001, RNF-005, RNF-015; ADR-06; DCmp-05, DCmp-08, DCmp-09 |
| Fonte | [`DSeq-23_Acompanhamento_Plano_Acao.puml`](DSeq-23_Acompanhamento_Plano_Acao.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 9 – Acompanhamento do plano de ação (UC-20) (DSeq-23).**

![DSeq-23 – Acompanhamento do plano de ação (UC-20)](img/DSeq-23_Acompanhamento_Plano_Acao.png)

Fonte: elaborado pelo grupo (2026).

#### Descrição

Mostra o acompanhamento em três blocos: o lembrete automático dos prazos, o registro de cada ponto de monitoramento e o fechamento do plano na data final. O resultado final é `MELHOROU` ou `NOVO_FEEDBACK`, e o plano concluído passa a aparecer no histórico do receptor (RF-048) e na consulta dos planos que resultaram em melhora (RF-045).

O lembrete é pedido por `desenvolvimento`, que é o dono do prazo, e a `NotificacaoService` decide se envia, de acordo com a `PreferenciaNotificacao` de cada pessoa. A rotina roda com trava no banco para não disparar duas vezes quando há mais de uma instância (ADR-06).

#### Participantes

**Tabela 25 – Participantes do DSeq-23.** Atores e componentes que aparecem no diagrama, na ordem da figura.

| Participante | Tipo | Responsabilidade neste diagrama | Referências |
|---|---|---|---|
| Gestor | Ator | Conduz check-ins, planos e metas da sua equipe. | RF-003, RF-041, RF-042 |
| `AgendadorComTrava` | Componente transversal (DCmp-09) | Executa rotinas agendadas e obtém a trava no banco para uma só instância rodar. | ADR-06 |
| `API de desenvolvimento` | Componente (DCmp-05) | Recebe comandos e consultas de metas, check-ins e planos e os delega à aplicação. | DCmp-05 |
| `DesenvolvimentoService` | Componente de aplicação (DCmp-05) | Mantém metas, indicadores, medições, check-ins e planos de ação. | DCmp-05 |
| `Repositórios de desenvolvimento` | Componente de persistência (DCmp-05) | Lê e grava as entidades do módulo `desenvolvimento`. | DCmp-05 |
| `NotificacaoService` | Componente de aplicação (DCmp-08) | Implementa `Notificador`: grava a notificação e a mensagem na caixa de saída, aplicando as preferências. | ADR-06, RF-040 |
| `Repositório de notificações` | Componente de persistência (DCmp-08) | Lê e grava notificações, preferências e a caixa de saída. | DCmp-08 |
| `AuditoriaService` | Componente de aplicação (DCmp-07) | Implementa a interface `Auditoria`; grava a trilha no esquema `auditoria` (INSERT e SELECT). | ADR-12, RNF-005 |

#### Classes do ECBD neste diagrama

**Tabela 26 – Classes do ECBD que aparecem no DSeq-23.** Serve para a conferência de cobertura (item e).

| Classe | Módulo | Como aparece |
|---|---|---|
| `PontoMonitoramento` | `desenvolvimento` | Citada em: ler PontoMonitoramento e PlanoAcao com data próxima |
| `AcaoPlano` | `desenvolvimento` | Citada em: atualizar o status de cada AcaoPlano (PENDENTE, EM_ANDAMENTO ou CONCLUIDA) |
| `PlanoAcao` | `desenvolvimento` | Citada em: ler PontoMonitoramento e PlanoAcao com data próxima |
| `Notificacao` | `notificacao` | Citada em: gravar Notificacao e a mensagem na caixa de saída |
| `PreferenciaNotificacao` | `notificacao` | Citada em: ler PreferenciaNotificacao do destinatário |
| `RegistroAuditoria` | `privacidade` | Citada em: Auditoria.registrar(ALTERACAO, PlanoAcao) em RegistroAuditoria |

#### Decisões e observações

- O UC-20 diz que o sistema muda o plano para `EM_ACOMPANHAMENTO` ao gravar o primeiro ponto. O diagrama repete essa mudança a cada ponto sem efeito novo, porque o estado já é o mesmo.
- A conferência de que todos os pontos têm resultado antes de concluir não está escrita no UC-20 (que prevê o resultado final apenas na data final). Fica como regra proposta; se o grupo discordar, o ramo `alt` sai do diagrama.
- O UC-20 exige a trilha de auditoria apenas para a correção das ações (RNF-005); o diagrama audita também a conclusão, pois ela muda o histórico do receptor.
- O aviso ao receptor sobre o resultado do plano não tem tipo em `TipoNotificacao`; `PRAZO_PLANO` cobre só os lembretes (ver a pendência de tipos de aviso).

#### Rastreabilidade

**Tabela 27 – Requisitos e decisões atendidos pelo DSeq-23.**

| Requisito ou decisão | Onde aparece no diagrama |
|---|---|
| RF-043 | Pontos, andamento das ações e resultado final |
| RF-040 | Lembretes de prazo respeitando `PreferenciaNotificacao` |
| RF-045, RF-048 | Plano `CONCLUIDO` com `resultado_final` |
| ADR-06 | `AgendadorComTrava` e caixa de saída |
| RNF-005 | `Auditoria.registrar` nas alterações |

---

### DSeq-24 – Definição de meta de desenvolvimento (UC-21)

| Campo | Valor |
|---|---|
| Identificador | `DSeq-24` |
| Título | Definição de meta de desenvolvimento (UC-21) |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostra a meta individual ou de equipe, a confirmação do colaborador e a entrada da meta nos painéis. |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Ana Luísa Pereira dos Santos |
| Revisor | Davi Augusto Ferreira de Carvalho |
| Referências | UC-21; RF-040, RF-046, RF-047; RN-006; RNF-005, RNF-012; ADR-09; DCmp-05, DCmp-01, DCmp-02, DCmp-08 |
| Fonte | [`DSeq-24_Definicao_Meta.puml`](DSeq-24_Definicao_Meta.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 10 – Definição de meta de desenvolvimento (UC-21) (DSeq-24).**

![DSeq-24 – Definição de meta de desenvolvimento (UC-21)](img/DSeq-24_Definicao_Meta.png)

Fonte: elaborado pelo grupo (2026).

#### Descrição

Mostra o UC-21 com os dois escopos. A meta individual só vale depois da confirmação do colaborador (RN-006). A meta de equipe é definida só pelo Gestor e não precisa de confirmação individual (UC21-D02).

A meta liga uma competência a um indicador com valor esperado e prazo. O módulo `desenvolvimento` confere o escopo com `organizacao` e a competência com `competencias`, sem ler as tabelas desses módulos.

#### Participantes

**Tabela 28 – Participantes do DSeq-24.** Atores e componentes que aparecem no diagrama, na ordem da figura.

| Participante | Tipo | Responsabilidade neste diagrama | Referências |
|---|---|---|---|
| Gestor | Ator | Conduz check-ins, planos e metas da sua equipe. | RF-003, RF-041, RF-042 |
| Colaborador | Ator | Consulta o próprio painel e exerce direitos de titular. | RF-049, RF-056 |
| `API de desenvolvimento` | Componente (DCmp-05) | Recebe comandos e consultas de metas, check-ins e planos e os delega à aplicação. | DCmp-05 |
| `DesenvolvimentoService` | Componente de aplicação (DCmp-05) | Mantém metas, indicadores, medições, check-ins e planos de ação. | DCmp-05 |
| `OrganizacaoService` | Componente de aplicação (DCmp-01) | Mantém colaboradores, cargos, equipes, perfis e importações; consultado pelos outros módulos para escopo e perfis. | DCmp-01, ADR-09 |
| `CompetenciaService` | Componente de aplicação (DCmp-02) | Fornece competências, questionários e perguntas a outros módulos. | DCmp-02 |
| `Repositórios de desenvolvimento` | Componente de persistência (DCmp-05) | Lê e grava as entidades do módulo `desenvolvimento`. | DCmp-05 |
| `AuditoriaService` | Componente de aplicação (DCmp-07) | Implementa a interface `Auditoria`; grava a trilha no esquema `auditoria` (INSERT e SELECT). | ADR-12, RNF-005 |
| `NotificacaoService` | Componente de aplicação (DCmp-08) | Implementa `Notificador`: grava a notificação e a mensagem na caixa de saída, aplicando as preferências. | ADR-06, RF-040 |

#### Classes do ECBD neste diagrama

**Tabela 29 – Classes do ECBD que aparecem no DSeq-24.** Serve para a conferência de cobertura (item e).

| Classe | Módulo | Como aparece |
|---|---|---|
| `Meta` | `desenvolvimento` | Citada em: gravar Meta e Indicador (valor esperado e prazo) |
| `Indicador` | `desenvolvimento` | Citada em: gravar Meta e Indicador (valor esperado e prazo) |
| `Competencia` | `competencias` | Citada em: CompetenciaService: a Competencia existe e está ativa? |
| `Equipe` | `organizacao` | Citada em: OrganizacaoService: o colaborador ou a Equipe pertence ao Gestor? |

#### Decisões e observações

- O UC-21 fala em meta "aguardando confirmação", mas a enumeração `StatusMeta` do DDC-05 só tem `EM_ANDAMENTO`, `ATINGIDA`, `NAO_ATINGIDA` e `CANCELADA`. O diagrama mostra a confirmação como etapa e não escolhe como ela é guardada (novo valor da enumeração ou atributo de confirmação). Pendência para o ECBD e o DDC, a decidir pelo grupo.
- Metas de equipe ficam registradas por período (RF-047). O diagrama não mostra a apuração do resultado (`ATINGIDA` ou `NAO_ATINGIDA`), que está nos painéis e no fechamento do período.
- O aviso da nova meta não tem tipo em `TipoNotificacao` (ver a pendência de tipos de aviso no fim do documento).

#### Rastreabilidade

**Tabela 30 – Requisitos e decisões atendidos pelo DSeq-24.**

| Requisito ou decisão | Onde aparece no diagrama |
|---|---|
| RF-046 | Meta individual com competência, indicador, valor e prazo |
| RF-047 | Meta de equipe por período |
| RN-006 | Confirmação do colaborador |
| RNF-005 | `Auditoria.registrar` na criação |
| RF-040 | Aviso da nova meta pelo `Notificador` |

---

### DSeq-25 – Painel de desenvolvimento do colaborador (UC-22)

| Campo | Valor |
|---|---|
| Identificador | `DSeq-25` |
| Título | Painel de desenvolvimento do colaborador (UC-22) |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostra a montagem do painel individual a partir de cinco módulos, com o mínimo de três respondentes. |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Ana Luísa Pereira dos Santos |
| Revisor | Davi Augusto Ferreira de Carvalho |
| Referências | UC-22; RF-048, RF-049; RN-004, RN-005; RNF-001, RNF-007, RNF-020; ADR-09, ADR-10; DCmp-06 |
| Fonte | [`DSeq-25_Painel_Colaborador.puml`](DSeq-25_Painel_Colaborador.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 11 – Painel de desenvolvimento do colaborador (UC-22) (DSeq-25).**

![DSeq-25 – Painel de desenvolvimento do colaborador (UC-22)](img/DSeq-25_Painel_Colaborador.png)

Fonte: elaborado pelo grupo (2026).

#### Descrição

Mostra como o painel do colaborador é montado. O `AnaliseService` não tem banco próprio: pergunta a cada módulo de origem pela interface de serviço e junta as respostas. O colaborador só vê os próprios dados (RNF-001).

Os resultados de avaliação com menos de 3 respondentes não aparecem (RN-005), e a identidade de emissores confidenciais nunca chega ao painel (RN-004): essa regra é aplicada pelos módulos de origem, não pela análise.

#### Participantes

**Tabela 31 – Participantes do DSeq-25.** Atores e componentes que aparecem no diagrama, na ordem da figura.

| Participante | Tipo | Responsabilidade neste diagrama | Referências |
|---|---|---|---|
| Colaborador | Ator | Consulta o próprio painel e exerce direitos de titular. | RF-049, RF-056 |
| `API de análise` | Componente (DCmp-06) | Expõe as consultas de painéis; não escreve no domínio. | DCmp-06 |
| `SegurancaSessaoCsrf` | Componente transversal (DCmp-09) | Cria e valida a sessão no servidor (Spring Session) e confere o token CSRF. | ADR-08 |
| `AnaliseService` | Componente de aplicação (DCmp-06) | Monta painéis e históricos lendo os módulos de origem por suas interfaces. | DCmp-06 |
| `OrganizacaoService` | Componente de aplicação (DCmp-01) | Mantém colaboradores, cargos, equipes, perfis e importações; consultado pelos outros módulos para escopo e perfis. | DCmp-01, ADR-09 |
| `AvaliacaoService` | Componente de aplicação (DCmp-04) | Fornece ciclos e resultados consolidados a outros módulos. | DCmp-04 |
| `DesenvolvimentoService` | Componente de aplicação (DCmp-05) | Mantém metas, indicadores, medições, check-ins e planos de ação. | DCmp-05 |
| `FeedbackService` | Componente de aplicação (DCmp-03) | Fornece feedbacks, fatos e regras de visibilidade a outros módulos. | DCmp-03 |
| `CompetenciaService` | Componente de aplicação (DCmp-02) | Fornece competências, questionários e perguntas a outros módulos. | DCmp-02 |

#### Classes do ECBD neste diagrama

**Tabela 32 – Classes do ECBD que aparecem no DSeq-25.** Serve para a conferência de cobertura (item e).

| Classe | Módulo | Como aparece |
|---|---|---|
| `ResultadoConsolidado` | `avaliacao` | Citada em: AvaliacaoService: ResultadoConsolidado dos CicloAvaliacao com resultados liberados |
| `CicloAvaliacao` | `avaliacao` | Citada em: AvaliacaoService: ResultadoConsolidado dos CicloAvaliacao com resultados liberados |
| `Meta` | `desenvolvimento` | Citada em: DesenvolvimentoService: Meta, Indicador, MedicaoIndicador e PlanoAcao do período |
| `Indicador` | `desenvolvimento` | Citada em: DesenvolvimentoService: Meta, Indicador, MedicaoIndicador e PlanoAcao do período |
| `MedicaoIndicador` | `desenvolvimento` | Citada em: DesenvolvimentoService: Meta, Indicador, MedicaoIndicador e PlanoAcao do período |
| `PlanoAcao` | `desenvolvimento` | Citada em: DesenvolvimentoService: Meta, Indicador, MedicaoIndicador e PlanoAcao do período |
| `Feedback` | `feedback` | Citada em: FeedbackService: Feedback recebidos, sem identidade de emissor confidencial (RN-004) |
| `Competencia` | `competencias` | Citada em: CompetenciaService: Competencia, CargoCompetencia e CompetenciaAtribuida |
| `CargoCompetencia` | `competencias` | Citada em: CompetenciaService: Competencia, CargoCompetencia e CompetenciaAtribuida |
| `CompetenciaAtribuida` | `competencias` | Citada em: CompetenciaService: Competencia, CargoCompetencia e CompetenciaAtribuida |

#### Decisões e observações

- Os resultados só entram no painel depois da liberação do ciclo (`StatusCiclo` `RESULTADOS_LIBERADOS`, UC-22).
- O diagrama mostra uma chamada a cada módulo em sequência. A implementação pode consultar os módulos em paralelo, o que não muda as responsabilidades.
- O UC-22 não pede auditoria da consulta do próprio painel; por isso o diagrama não chama `Auditoria` (diferente do DSeq-26, que audita o acesso a dados individuais de outras pessoas).

#### Rastreabilidade

**Tabela 33 – Requisitos e decisões atendidos pelo DSeq-25.**

| Requisito ou decisão | Onde aparece no diagrama |
|---|---|
| RF-049, RF-048 | Painel e histórico do item |
| RN-004, RN-005 | Mínimo de 3 respondentes e identidade preservada |
| RNF-001, ADR-09 | Escopo do usuário resolvido por `organizacao` |
| RNF-007, RNF-020 | Período, número de respostas e texto alternativo |

---

### DSeq-26 – Painéis da equipe e da organização (UC-23)

| Campo | Valor |
|---|---|
| Identificador | `DSeq-26` |
| Título | Painéis da equipe e da organização (UC-23) |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostra o painel agregado do Gestor e do RH, o filtro por escopo e a auditoria do acesso a dados individuais. |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Ana Luísa Pereira dos Santos |
| Revisor | Davi Augusto Ferreira de Carvalho |
| Referências | UC-23; RF-044, RF-045, RF-050, RF-052; RN-004, RN-005, RN-006, RN-007; RNF-001, RNF-005; ADR-09, ADR-12; DCmp-06, DCmp-07 |
| Fonte | [`DSeq-26_Paineis_Equipe_Organizacao.puml`](DSeq-26_Paineis_Equipe_Organizacao.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 12 – Painéis da equipe e da organização (UC-23) (DSeq-26).**

![DSeq-26 – Painéis da equipe e da organização (UC-23)](img/DSeq-26_Paineis_Equipe_Organizacao.png)

Fonte: elaborado pelo grupo (2026).

#### Descrição

Mostra os painéis agregados do UC-23. O Gestor vê só a sua equipe e o RH vê a organização, com dados agregados por cargo e sem identificar pessoas. Todo agregado respeita o mínimo de 3 respondentes (RN-005).

Quando o usuário abre um colaborador ou um plano, o sistema confere a permissão de novo e registra o acesso na trilha de auditoria antes de devolver o detalhe (RNF-005).

#### Participantes

**Tabela 34 – Participantes do DSeq-26.** Atores e componentes que aparecem no diagrama, na ordem da figura.

| Participante | Tipo | Responsabilidade neste diagrama | Referências |
|---|---|---|---|
| Gestor ou RH | Ator | Consulta painéis da equipe (Gestor) ou da organização (RH). | RF-050, RF-052 |
| `API de análise` | Componente (DCmp-06) | Expõe as consultas de painéis; não escreve no domínio. | DCmp-06 |
| `SegurancaSessaoCsrf` | Componente transversal (DCmp-09) | Cria e valida a sessão no servidor (Spring Session) e confere o token CSRF. | ADR-08 |
| `AnaliseService` | Componente de aplicação (DCmp-06) | Monta painéis e históricos lendo os módulos de origem por suas interfaces. | DCmp-06 |
| `OrganizacaoService` | Componente de aplicação (DCmp-01) | Mantém colaboradores, cargos, equipes, perfis e importações; consultado pelos outros módulos para escopo e perfis. | DCmp-01, ADR-09 |
| `AvaliacaoService` | Componente de aplicação (DCmp-04) | Fornece ciclos e resultados consolidados a outros módulos. | DCmp-04 |
| `DesenvolvimentoService` | Componente de aplicação (DCmp-05) | Mantém metas, indicadores, medições, check-ins e planos de ação. | DCmp-05 |
| `AuditoriaService` | Componente de aplicação (DCmp-07) | Implementa a interface `Auditoria`; grava a trilha no esquema `auditoria` (INSERT e SELECT). | ADR-12, RNF-005 |

#### Classes do ECBD neste diagrama

**Tabela 35 – Classes do ECBD que aparecem no DSeq-26.** Serve para a conferência de cobertura (item e).

| Classe | Módulo | Como aparece |
|---|---|---|
| `Equipe` | `organizacao` | Citada em: OrganizacaoService: escopo (Equipe do Gestor ou toda a organização, por Cargo) |
| `Cargo` | `organizacao` | Citada em: OrganizacaoService: escopo (Equipe do Gestor ou toda a organização, por Cargo) |
| `ResultadoConsolidado` | `avaliacao` | Citada em: AvaliacaoService: ResultadoConsolidado do escopo |
| `Meta` | `desenvolvimento` | Citada em: DesenvolvimentoService: Meta atingidas ou não e PlanoAcao em andamento |
| `PlanoAcao` | `desenvolvimento` | Citada em: DesenvolvimentoService: Meta atingidas ou não e PlanoAcao em andamento |
| `RegistroAuditoria` | `privacidade` | Citada em: Auditoria.registrar(CONSULTA, dado individual) em RegistroAuditoria |

#### Decisões e observações

- O diagrama resolve o escopo em `organizacao` e deixa cada módulo de origem aplicar as suas regras de visibilidade. A recusa devolve 404, e não 403, para não revelar que o item existe, como define o ADR-09.
- O UC-23 cita que feedbacks e planos com resultado `MELHOROU` podem ser listados (RF-045). Essa listagem é a mesma consulta com um filtro e não ganhou diagrama próprio.
- O UC-23 pede "sem punição automática" (RN-007): o painel apresenta dados e não executa ação sobre pessoas.

#### Rastreabilidade

**Tabela 36 – Requisitos e decisões atendidos pelo DSeq-26.**

| Requisito ou decisão | Onde aparece no diagrama |
|---|---|
| RF-050, RF-052 | Painéis de equipe e de organização, por cargo |
| RN-005 | Mínimo de 3 respondentes |
| RNF-001, ADR-09 | Escopo e 404 para item fora do escopo |
| RNF-005, ADR-12 | `Auditoria.registrar` no acesso individual |

---

### DSeq-27 – Exercício de direitos do titular (UC-25)

| Campo | Valor |
|---|---|
| Identificador | `DSeq-27` |
| Título | Exercício de direitos do titular (UC-25) |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostra a consulta dos próprios dados, o registro do pedido da declaração completa e a exportação em JSON ou CSV. |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Ana Luísa Pereira dos Santos |
| Revisor | Davi Augusto Ferreira de Carvalho |
| Referências | UC-25, UC-26; RF-053, RF-054, RF-055, RF-056, RF-058, RF-061; RN-004, RN-005; RNF-005; ADR-10, ADR-12; DCmp-07, DCmp-08 |
| Fonte | [`DSeq-27_Direitos_Titular.puml`](DSeq-27_Direitos_Titular.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 13 – Exercício de direitos do titular (UC-25) (DSeq-27).**

![DSeq-27 – Exercício de direitos do titular (UC-25)](img/DSeq-27_Direitos_Titular.png)

Fonte: elaborado pelo grupo (2026).

#### Descrição

Mostra o UC-25 em três momentos: o resumo imediato dos dados por categoria, a abertura do pedido da declaração completa e a exportação em JSON ou CSV. O sistema responde na hora o que consegue responder sozinho; o que exige análise vira uma `SolicitacaoTitular` com protocolo e prazo de 15 dias.

O `PrivacidadeService` guarda o pedido e usa o contrato `DadosDoTitular`, que o `DadosDoTitularService` coordena com os módulos que têm dados da pessoa. Nenhum dado é alterado ou eliminado neste caso de uso; isso só ocorre depois da análise no UC-27 (DSeq-28).

#### Participantes

**Tabela 37 – Participantes do DSeq-27.** Atores e componentes que aparecem no diagrama, na ordem da figura.

| Participante | Tipo | Responsabilidade neste diagrama | Referências |
|---|---|---|---|
| Colaborador | Ator | Consulta o próprio painel e exerce direitos de titular. | RF-049, RF-056 |
| `API de privacidade` | Componente (DCmp-07) | Expõe os endpoints de privacidade e delega à aplicação. | DCmp-07 |
| `PrivacidadeService` | Componente de aplicação (DCmp-07) | Gerencia solicitações de titulares, consentimentos, retenção e incidentes. | DCmp-07 |
| `Repositórios de privacidade` | Componente de persistência (DCmp-07) | Acessam consentimentos, solicitações, categorias, incidentes e auditoria; nunca o esquema confidencial. | DCmp-07 |
| `DadosDoTitularService` | Componente de aplicação (DCmp-07) | Implementa `DadosDoTitular`: coordena resumo, exportação, anonimização e eliminação nos módulos. | DCmp-07 |
| `Módulos com DadosDoTitular` | Componentes de aplicação (DCmp-01 a DCmp-05 e DCmp-08) | `OrganizacaoService`, `CompetenciaService`, `FeedbackService`, `AvaliacaoService`, `DesenvolvimentoService` e `NotificacaoService`, que implementam `DadosDoTitular` (resumo, exportação, anonimização e eliminação). | DCmp-01 a DCmp-05, DCmp-08 |
| `AuditoriaService` | Componente de aplicação (DCmp-07) | Implementa a interface `Auditoria`; grava a trilha no esquema `auditoria` (INSERT e SELECT). | ADR-12, RNF-005 |
| `NotificacaoService` | Componente de aplicação (DCmp-08) | Implementa `Notificador`: grava a notificação e a mensagem na caixa de saída, aplicando as preferências. | ADR-06, RF-040 |

#### Classes do ECBD neste diagrama

**Tabela 38 – Classes do ECBD que aparecem no DSeq-27.** Serve para a conferência de cobertura (item e).

| Classe | Módulo | Como aparece |
|---|---|---|
| `CategoriaDado` | `privacidade` | Citada em: ler CategoriaDado, CompartilhamentoDados, TermoConsentimento e Consentimento |
| `CompartilhamentoDados` | `privacidade` | Citada em: ler CategoriaDado, CompartilhamentoDados, TermoConsentimento e Consentimento |
| `TermoConsentimento` | `privacidade` | Citada em: ler CategoriaDado, CompartilhamentoDados, TermoConsentimento e Consentimento |
| `Consentimento` | `privacidade` | Citada em: ler CategoriaDado, CompartilhamentoDados, TermoConsentimento e Consentimento |
| `SolicitacaoTitular` | `privacidade` | Citada em: gravar SolicitacaoTitular (protocolo, tipo, ABERTA, prazo de 15 dias) |
| `RegistroAuditoria` | `privacidade` | Citada em: Auditoria.registrar(CONSULTA, titular) em RegistroAuditoria |

#### Decisões e observações

- Os módulos que implementam `DadosDoTitular` (`organizacao`, `competencias`, `feedback`, `avaliacao`, `desenvolvimento` e `notificacao`, conforme os DCmp) aparecem juntos no participante `Módulos com DadosDoTitular`, para o diagrama ficar com 8 participantes. A chamada vai sempre pela interface `DadosDoTitular`: `privacidade` não depende diretamente de `avaliacao` nem dos outros módulos (D-10 da parte 1, DPac-02).
- A nota registra a regra mais importante do caso: a identidade de emissores confidenciais e anônimos não sai. O `VinculoConfidencial` só é lido ou apagado pelo `VinculoConfidencialService` (DSeq-29 e ADR-10) e por isso a classe é contada nos DSeq da parte 1 e no DSeq-29, e não neste.
- A passagem por `SegurancaSessaoCsrf` não é repetida aqui (ver Convenções).
- O UC-26 (consentimentos) e a extensão 3f (revogar consentimento) não têm diagrama próprio nesta entrega; os consentimentos aparecem aqui apenas na leitura.
- O aviso ao encarregado e ao RH sobre a nova solicitação não tem tipo em `TipoNotificacao` (ver a pendência de tipos de aviso).

#### Rastreabilidade

**Tabela 39 – Requisitos e decisões atendidos pelo DSeq-27.**

| Requisito ou decisão | Onde aparece no diagrama |
|---|---|
| RF-053, RF-054 | Leitura de `CategoriaDado` com finalidade, base legal e prazo |
| RF-056, RF-058 | Declaração completa e exportação em JSON ou CSV |
| RF-061 | `SolicitacaoTitular` na fila do encarregado |
| RN-004, RN-005, ADR-10 | Identidade do emissor fora de qualquer resposta |
| RNF-005, ADR-12 | `Auditoria.registrar` em consulta, abertura e exportação |

---

### DSeq-28 – Tratamento das solicitações de titulares (UC-27)

| Campo | Valor |
|---|---|
| Identificador | `DSeq-28` |
| Título | Tratamento das solicitações de titulares (UC-27) |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostra a fila, a análise, o atendimento com ação sobre os dados e os avisos de prazo. |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Ana Luísa Pereira dos Santos |
| Revisor | Davi Augusto Ferreira de Carvalho |
| Referências | UC-27; RF-056, RF-057, RF-061; RNF-005; ADR-06, ADR-12; DCmp-07, DCmp-08, DCmp-09 |
| Fonte | [`DSeq-28_Tratamento_Solicitacoes.puml`](DSeq-28_Tratamento_Solicitacoes.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 14 – Tratamento das solicitações de titulares (UC-27) (DSeq-28).**

![DSeq-28 – Tratamento das solicitações de titulares (UC-27)](img/DSeq-28_Tratamento_Solicitacoes.png)

Fonte: elaborado pelo grupo (2026).

#### Descrição

Mostra o UC-27 do ponto de vista do encarregado: a fila ordenada pelo prazo, a análise, a ação sobre os dados quando o pedido pede isso e a resposta ao titular. O status passa de `ABERTA` para `EM_ANALISE` e termina em `ATENDIDA` ou `NEGADA`, como no DDC-07.

O aviso de prazo é uma rotina do módulo `privacidade`, dono do prazo da solicitação (D-06 do DPac-02); ela usa a trava do `AgendadorComTrava`. A decisão sobre o pedido é sempre da pessoa: o sistema só avisa, registra e executa a ação que o encarregado escolheu.

#### Participantes

**Tabela 40 – Participantes do DSeq-28.** Atores e componentes que aparecem no diagrama, na ordem da figura.

| Participante | Tipo | Responsabilidade neste diagrama | Referências |
|---|---|---|---|
| Encarregado (DPO) ou RH | Ator | Trata a fila de solicitações de titulares. | RF-061 |
| `AgendadorComTrava` | Componente transversal (DCmp-09) | Executa rotinas agendadas e obtém a trava no banco para uma só instância rodar. | ADR-06 |
| `API de privacidade` | Componente (DCmp-07) | Expõe os endpoints de privacidade e delega à aplicação. | DCmp-07 |
| `SegurancaSessaoCsrf` | Componente transversal (DCmp-09) | Cria e valida a sessão no servidor (Spring Session) e confere o token CSRF. | ADR-08 |
| `PrivacidadeService` | Componente de aplicação (DCmp-07) | Gerencia solicitações de titulares, consentimentos, retenção e incidentes. | DCmp-07 |
| `Repositórios de privacidade` | Componente de persistência (DCmp-07) | Acessam consentimentos, solicitações, categorias, incidentes e auditoria; nunca o esquema confidencial. | DCmp-07 |
| `DadosDoTitularService` | Componente de aplicação (DCmp-07) | Implementa `DadosDoTitular`: coordena resumo, exportação, anonimização e eliminação nos módulos. | DCmp-07 |
| `AuditoriaService` | Componente de aplicação (DCmp-07) | Implementa a interface `Auditoria`; grava a trilha no esquema `auditoria` (INSERT e SELECT). | ADR-12, RNF-005 |
| `NotificacaoService` | Componente de aplicação (DCmp-08) | Implementa `Notificador`: grava a notificação e a mensagem na caixa de saída, aplicando as preferências. | ADR-06, RF-040 |

#### Classes do ECBD neste diagrama

**Tabela 41 – Classes do ECBD que aparecem no DSeq-28.** Serve para a conferência de cobertura (item e).

| Classe | Módulo | Como aparece |
|---|---|---|
| `SolicitacaoTitular` | `privacidade` | Citada em: ler SolicitacaoTitular que vencem em até 3 dias ou já venceram |
| `BloqueioLegal` | `privacidade` | Citada em: ler BloqueioLegal do titular |
| `RegistroAuditoria` | `privacidade` | Citada em: Auditoria.registrar(ANONIMIZACAO ou ELIMINACAO) em RegistroAuditoria |

#### Decisões e observações

- O UC27-D02 trata o atendimento parcial como `ATENDIDA`, com a explicação na resposta. O diagrama usa os dois status finais do DDC-07.
- O dado sob `BloqueioLegal` não é alterado nem eliminado (RF-062); o diagrama mostra a ação sendo recusada e o motivo gravado, e a resposta ao titular informa o que foi ou não feito.
- As ações `ANONIMIZACAO` e `ELIMINACAO` vêm da enumeração `AcaoAuditoria`; a correção de dado cadastral usa `ALTERACAO` no módulo dono do dado.
- Os avisos de prazo da solicitação e de resposta ao titular não têm tipo em `TipoNotificacao` (ver a pendência de tipos de aviso).

#### Rastreabilidade

**Tabela 42 – Requisitos e decisões atendidos pelo DSeq-28.**

| Requisito ou decisão | Onde aparece no diagrama |
|---|---|
| RF-061 | Fila e histórico de `SolicitacaoTitular` |
| RF-056 | Prazo de 15 dias e aviso de vencimento |
| RF-062 | `BloqueioLegal` preserva o dado |
| RNF-005, ADR-12 | `Auditoria.registrar` nas ações e na resposta |
| ADR-06, D-06 | Rotina de prazo no módulo dono, com trava |

---

### DSeq-29 – Aplicação da política de retenção (UC-30)

| Campo | Valor |
|---|---|
| Identificador | `DSeq-29` |
| Título | Aplicação da política de retenção (UC-30) |
| Nível C4 · seção do PDF | N3 – Componentes · seção 5 |
| Propósito | Mostra a rotina agendada que anonimiza ou elimina dados vencidos, preserva os bloqueados e registra a execução. |
| Público-alvo | Equipe de desenvolvimento e responsáveis pelos artefatos adjacentes |
| Autora | Ana Luísa Pereira dos Santos |
| Revisor | Davi Augusto Ferreira de Carvalho |
| Referências | UC-30, UC-28, UC-29; RF-062, RF-063; RNF-005, RNF-011, RNF-031, RNF-032; ADR-05, ADR-06, ADR-10, ADR-11, ADR-12; DCmp-07, DCmp-08, DCmp-09 |
| Fonte | [`DSeq-29_Politica_Retencao.puml`](DSeq-29_Politica_Retencao.puml) |
| Versão | 1.0 (08/12/2026) |

**Figura 15 – Aplicação da política de retenção (UC-30) (DSeq-29).**

![DSeq-29 – Aplicação da política de retenção (UC-30)](img/DSeq-29_Politica_Retencao.png)

Fonte: elaborado pelo grupo (2026).

#### Descrição

Mostra a rotina automática do UC-30. No horário agendado, uma única instância assume a trava e percorre as categorias de dados. Em cada categoria, o sistema separa o que venceu, preserva o que está sob bloqueio legal e aplica a ação configurada (anonimizar ou eliminar) por meio do contrato `DadosDoTitular`.

O registro de incidente de segurança não é eliminado antes da data de guarda, de no mínimo 5 anos (RF-063, UC29-D04). Se uma categoria falha, a rotina registra o erro e continua nas outras; no fim, grava o resumo e avisa o administrador e o encarregado se houve falha.

#### Participantes

**Tabela 43 – Participantes do DSeq-29.** Atores e componentes que aparecem no diagrama, na ordem da figura.

| Participante | Tipo | Responsabilidade neste diagrama | Referências |
|---|---|---|---|
| Relógio do sistema | Ator | Dispara as rotinas agendadas. | UC-30, UC-31 |
| `AgendadorComTrava` | Componente transversal (DCmp-09) | Executa rotinas agendadas e obtém a trava no banco para uma só instância rodar. | ADR-06 |
| `PrivacidadeService` | Componente de aplicação (DCmp-07) | Gerencia solicitações de titulares, consentimentos, retenção e incidentes. | DCmp-07 |
| `Repositórios de privacidade` | Componente de persistência (DCmp-07) | Acessam consentimentos, solicitações, categorias, incidentes e auditoria; nunca o esquema confidencial. | DCmp-07 |
| `DadosDoTitularService` | Componente de aplicação (DCmp-07) | Implementa `DadosDoTitular`: coordena resumo, exportação, anonimização e eliminação nos módulos. | DCmp-07 |
| `VinculoConfidencialService` «confidencial» | Componente confidencial (DCmp-07) | Única unidade que usa app_confidencial e K_vinculo. | ADR-10, ADR-11 |
| `AuditoriaService` | Componente de aplicação (DCmp-07) | Implementa a interface `Auditoria`; grava a trilha no esquema `auditoria` (INSERT e SELECT). | ADR-12, RNF-005 |
| `NotificacaoService` | Componente de aplicação (DCmp-08) | Implementa `Notificador`: grava a notificação e a mensagem na caixa de saída, aplicando as preferências. | ADR-06, RF-040 |

#### Classes do ECBD neste diagrama

**Tabela 44 – Classes do ECBD que aparecem no DSeq-29.** Serve para a conferência de cobertura (item e).

| Classe | Módulo | Como aparece |
|---|---|---|
| `CategoriaDado` | `privacidade` | Citada em: ler CategoriaDado (prazo e acao_fim_prazo: ELIMINAR ou ANONIMIZAR) |
| `BloqueioLegal` | `privacidade` | Citada em: ler BloqueioLegal ativos |
| `VinculoConfidencial` | `privacidade` | Citada em: eliminar o VinculoConfidencial dos registros processados |
| `IncidenteSeguranca` | `privacidade` | Citada em: manter IncidenteSeguranca e TitularAfetado até a data de guarda (mínimo de 5 anos) |
| `TitularAfetado` | `privacidade` | Citada em: manter IncidenteSeguranca e TitularAfetado até a data de guarda (mínimo de 5 anos) |
| `RegistroAuditoria` | `privacidade` | Citada em: Auditoria.registrar(ANONIMIZACAO e ELIMINACAO) em RegistroAuditoria |

#### Decisões e observações

- O vínculo confidencial só é lido ou apagado pelo `VinculoConfidencialService`, a única unidade que usa o papel `app_confidencial` e a chave `K_vinculo` (ADR-10, ADR-11). O diagrama assume que o vínculo é eliminado junto com o feedback ou a resposta a que pertence; o ADR-10 não escreve esse prazo, e a confirmação fica com o #100 e com a revisão do ADR-10.
- Não há tabela própria para o registro de execução no ECBD. O diagrama o grava no repositório de privacidade e na trilha de auditoria (`RegistroAuditoria`); o formato exato é decisão do EOBD e do DCla.
- Os backups também são uma categoria da política de retenção (DS-09, UC-30); o diagrama não mostra a remoção em backup por ela acontecer fora da aplicação.
- O aviso de falha da retenção não tem tipo em `TipoNotificacao` (ver a pendência de tipos de aviso).

#### Rastreabilidade

**Tabela 45 – Requisitos e decisões atendidos pelo DSeq-29.**

| Requisito ou decisão | Onde aparece no diagrama |
|---|---|
| RF-062 | `CategoriaDado`, `BloqueioLegal` e ação ao fim do prazo |
| RF-063 | `IncidenteSeguranca` e `TitularAfetado` mantidos pela guarda mínima |
| ADR-06 | `AgendadorComTrava` |
| ADR-10, ADR-11 | Somente `VinculoConfidencialService` toca o vínculo |
| RNF-005, ADR-12 | Resumo da execução e `Auditoria.registrar` |

---

## Cobertura das classes do ECBD

O item (e) da consistência pede que toda classe do ECBD apareça em algum DSeq. A tabela mostra, para as 56 classes, os diagramas desta parte em que cada uma aparece e, quando a classe também está na parte 1, a Tabela 3 da [parte 1](DSeq_Componentes_Parte_1.md#16-classes-do-ecbd-que-aparecem-nos-dseq).

**Tabela 46 – Cobertura das 56 classes do ECBD nas partes 1 e 2.**

| Módulo | Classe | DSeq desta parte | Parte 1 (Tabela 3) | Situação |
|---|---|---|---|---|
| `organizacao` | `Colaborador` | DSeq-15, DSeq-16, DSeq-17, DSeq-18, DSeq-19, DSeq-20 | - | Coberta |
| `organizacao` | `PerfilColaborador` | DSeq-15, DSeq-19, DSeq-20 | - | Coberta |
| `organizacao` | `Cargo` | DSeq-19, DSeq-20, DSeq-26 | - | Coberta |
| `organizacao` | `Equipe` | DSeq-19, DSeq-20, DSeq-24, DSeq-26 | - | Coberta |
| `organizacao` | `ImportacaoCadastro` | DSeq-20 | - | Coberta |
| `organizacao` | `ConfiguracaoOrganizacao` | DSeq-15 | - | Coberta |
| `competencias` | `Competencia` | DSeq-24, DSeq-25 | - | Coberta |
| `competencias` | `CargoCompetencia` | DSeq-25 | - | Coberta |
| `competencias` | `CompetenciaAtribuida` | DSeq-25 | - | Coberta |
| `competencias` | `Questionario` | DSeq-21 | - | Coberta |
| `competencias` | `Pergunta` | DSeq-21 | - | Coberta |
| `feedback` | `Fato` | DSeq-22 | sim | Coberta |
| `feedback` | `Feedback` | DSeq-22, DSeq-25 | sim | Coberta |
| `feedback` | `VersaoFeedback` | - | sim | Coberta |
| `feedback` | `FeedbackFato` | DSeq-22 | sim | Coberta |
| `feedback` | `FeedbackCompetencia` | DSeq-22 | sim | Coberta |
| `feedback` | `MembroFeedbackEquipe` | - | - | Sem DSeq nas duas partes |
| `feedback` | `DestinatarioVisibilidade` | DSeq-22 | - | Coberta |
| `feedback` | `DisponibilidadeAgenda` | - | sim | Coberta |
| `feedback` | `TermoOfensivo` | - | sim | Coberta |
| `feedback` | `Replica` | - | sim | Coberta |
| `feedback` | `SolicitacaoFeedback` | - | sim | Coberta |
| `feedback` | `DestinatarioSolicitacao` | - | sim | Coberta |
| `feedback` | `SessaoFeedback` | - | sim | Coberta |
| `feedback` | `ParticipanteSessao` | - | sim | Coberta |
| `avaliacao` | `CicloAvaliacao` | DSeq-21, DSeq-25 | sim | Coberta |
| `avaliacao` | `AvaliadoCiclo` | - | sim | Coberta |
| `avaliacao` | `CicloCompetencia` | - | sim | Coberta |
| `avaliacao` | `ObjetivoCiclo` | - | sim | Coberta |
| `avaliacao` | `ModalidadeCiclo` | - | sim | Coberta |
| `avaliacao` | `ConviteAvaliacao` | - | sim | Coberta |
| `avaliacao` | `RespostaAvaliacao` | - | sim | Coberta |
| `avaliacao` | `ItemResposta` | - | sim | Coberta |
| `avaliacao` | `ResultadoConsolidado` | DSeq-25, DSeq-26 | sim | Coberta |
| `desenvolvimento` | `Meta` | DSeq-21, DSeq-24, DSeq-25, DSeq-26 | - | Coberta |
| `desenvolvimento` | `Indicador` | DSeq-21, DSeq-24, DSeq-25 | sim | Coberta |
| `desenvolvimento` | `MedicaoIndicador` | DSeq-21, DSeq-25 | sim | Coberta |
| `desenvolvimento` | `ConfiguracaoCheckIn` | DSeq-21 | sim | Coberta |
| `desenvolvimento` | `CheckIn` | DSeq-21 | - | Coberta |
| `desenvolvimento` | `CheckInMeta` | DSeq-21 | - | Coberta |
| `desenvolvimento` | `CheckInPlano` | DSeq-21 | - | Coberta |
| `desenvolvimento` | `PlanoAcao` | DSeq-21, DSeq-22, DSeq-23, DSeq-25, DSeq-26 | - | Coberta |
| `desenvolvimento` | `AcaoPlano` | DSeq-22, DSeq-23 | - | Coberta |
| `desenvolvimento` | `PontoMonitoramento` | DSeq-22, DSeq-23 | - | Coberta |
| `privacidade` | `CategoriaDado` | DSeq-27, DSeq-29 | - | Coberta |
| `privacidade` | `CompartilhamentoDados` | DSeq-27 | - | Coberta |
| `privacidade` | `BloqueioLegal` | DSeq-28, DSeq-29 | - | Coberta |
| `privacidade` | `TermoConsentimento` | DSeq-27 | - | Coberta |
| `privacidade` | `Consentimento` | DSeq-27 | - | Coberta |
| `privacidade` | `SolicitacaoTitular` | DSeq-27, DSeq-28 | - | Coberta |
| `privacidade` | `IncidenteSeguranca` | DSeq-29 | - | Coberta |
| `privacidade` | `TitularAfetado` | DSeq-29 | - | Coberta |
| `privacidade` | `RegistroAuditoria` | DSeq-22, DSeq-23, DSeq-26, DSeq-27, DSeq-28, DSeq-29 | sim | Coberta |
| `privacidade` | `VinculoConfidencial` | DSeq-29 | sim | Coberta |
| `notificacao` | `Notificacao` | DSeq-21, DSeq-23 | sim | Coberta |
| `notificacao` | `PreferenciaNotificacao` | DSeq-23 | sim | Coberta |

Resumo: 55 das 56 classes aparecem em pelo menos um DSeq das duas partes. A que falta é `MembroFeedbackEquipe` (feedback para equipe, UC-08, extensão 3a): deve entrar no DSeq-02 da parte 1, como propôs a revisão. Das 56, 40 aparecem nesta parte.

## Consistência com os outros artefatos

**Tabela 47 – Verificações de consistência do DSeq desta parte.**

| Verificação | Tratamento |
|---|---|
| Participantes são componentes do DCmp | Todos os participantes vêm dos DCmp-01 a DCmp-09; os atores vêm dos casos de uso |
| Chamadas entre módulos usam interfaces | Só `OrganizacaoService`, `CompetenciaService`, `FeedbackService`, `AvaliacaoService`, `DesenvolvimentoService`, `Auditoria`, `Notificador` e `DadosDoTitular`, como nos DCmp |
| Sem dependência cíclica | `desenvolvimento` não chama `avaliacao`; o encerramento dos indicadores, na consolidação (DSeq-10 da parte 1), é pedido por `avaliacao` a `desenvolvimento` |
| Lembretes no módulo dono do prazo | `desenvolvimento` (DSeq-23) e `privacidade` (DSeq-28) disparam os seus lembretes (D-06 do DPac-02) |
| Vínculo confidencial isolado | Só `VinculoConfidencialService` aparece com acesso ao vínculo (DSeq-29); nos demais, a identidade nunca é devolvida (ADR-10) |
| Tabelas técnicas citadas existem no EOBD | `codigo_recuperacao`, `token_redefinicao_senha`, `caixa_saida_email`, `spring_session` e `shedlock` (EOBD) |
| Nomes dos arquivos e das imagens | `DSeq-nn_Titulo_Curto.puml` e `.png` em `img/`, com o mesmo nome |

### Pontos que dependem de decisão do grupo

- Como guardar a confirmação da meta (UC-21), já que `StatusMeta` não tem o valor "aguardando confirmação" (DSeq-24).
- Como a conta volta a ter o autenticador depois das 100 falhas (DSeq-16).
- Quem encerra os indicadores do ciclo depois da consolidação: a `avaliacao` deve pedir a `desenvolvimento` no DSeq-10 da parte 1 (#100), sem criar dependência de `desenvolvimento` para `avaliacao` (DSeq-21).
- Se o `VinculoConfidencial` é eliminado junto com o feedback ou a resposta vencidos (DSeq-29, ADR-10).
- Auditoria dos UC-18 e UC-19, que não a citam nas garantias de sucesso (DSeq-21 e DSeq-22).
- Incluir `MembroFeedbackEquipe` no DSeq-02 da parte 1, para toda classe do ECBD aparecer em algum DSeq.
- Tipos de aviso que faltam em `TipoNotificacao` (mesma natureza da I-04 da parte 1), mostrados na Tabela abaixo.

**Tabela 48 – Avisos dos DSeq-15 a DSeq-29 sem tipo em `TipoNotificacao`.** Os tipos são propostas para o DDC-08 e o EOBD-08.

| Aviso | DSeq | Tipo proposto |
|---|---|---|
| Link de redefinição de senha (só e-mail) | DSeq-18 | `REDEFINICAO_SENHA` |
| Convite de primeiro acesso (só e-mail) | DSeq-19, DSeq-20 | `CONVITE_PRIMEIRO_ACESSO` |
| Plano de ação confirmado, aviso ao Gestor | DSeq-22 | `PLANO_CONFIRMADO` |
| Resultado final do plano, aviso ao receptor | DSeq-23 | `PLANO_CONCLUIDO` |
| Nova meta, aviso ao colaborador | DSeq-24 | `NOVA_META` |
| Nova solicitação de titular, aviso ao encarregado e ao RH | DSeq-27 | `SOLICITACAO_TITULAR` |
| Prazo da solicitação e resposta ao titular | DSeq-28 | `PRAZO_SOLICITACAO`, `RESPOSTA_SOLICITACAO` |
| Retenção concluída com falhas | DSeq-29 | `RETENCAO_FALHA` |

Os avisos de check-in (`CHECKIN`), de plano para confirmar (`PLANO_PARA_CONFIRMAR`) e de prazo do plano (`PRAZO_PLANO`) já existem na enumeração.

## Referências

- LARMAN, C. *Utilizando UML e Padrões: uma introdução à análise e ao projeto orientados a objetos e ao desenvolvimento iterativo*. 3. ed. Porto Alegre: Bookman, 2007. Cap. 15 (diagramas de interação).
- OMG. [Unified Modeling Language (UML), versão 2.5.1](https://www.omg.org/spec/UML/2.5.1). 2017. Diagramas de sequência.
- PLANTUML. [Guia de referência da linguagem](https://plantuml.com/guide).

**Fontes internas do projeto**

- [Guia de padrões da arquitetura](../../Padroes.md) (#79).
- [Decisões arquiteturais e stack](../../Decisoes_Arquiteturais.md) (#80), ADR-06 a ADR-13.
- [DPac – Pacotes](../n2-containers/DPac_Pacotes.md) (#90), regras de dependência e D-06.
- [DCmp do backend](DCmp_Backend.md) (#97), [DCmp do front-end](DCmp_Frontend.md) (#98) e [DCla do backend](../n4-codigo/DCla_Backend.md) (#103), nomes das operações.
- [DDC – Dicionários de classes](DDC_Dicionarios_de_Classes.md) (#99).
- [EOBD – Esquemas operacionais](../n4-codigo/EOBD_Esquemas_Operacionais.md) (#102).
- [DSeq entre componentes – parte 1](DSeq_Componentes_Parte_1.md) (#100).

**Uso de inteligência artificial**

- ANTHROPIC. Claude Code (modelo Claude Sonnet 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para gerar os DSeq-15 a DSeq-29 e a descrição consolidada a partir da issue #101, dos casos de uso, do DCmp, do DDC, do EOBD e das decisões arquiteturais. Questão: Apêndice II, Seção II.20.

A lista consolidada do projeto está em [Referências](../../../entrega/Referencias.md) (REF-109).

## Histórico de revisões

| Versão | Data | Autora | Alteração |
|---|---|---|---|
| 1.0 | 08/12/2026 | Ana Luísa Pereira dos Santos | Versão inicial dos DSeq-15 a DSeq-29 (issue #101) |
