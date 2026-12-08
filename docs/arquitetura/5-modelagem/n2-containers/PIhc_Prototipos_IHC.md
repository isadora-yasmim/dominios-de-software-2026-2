# PIhc – Protótipos de IHC por caso de uso

**Projeto:** Sistema Web de Feedback e Gestão de Competências (Trilha) · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Versão:** 1.2 · **Data:** 08/12/2026 · **Issue:** #96 · **Autora:** Júlia de Souza Nascimento · **Revisora:** Ana Luísa Pereira dos Santos

| Item | Descrição |
|---|---|
| Tipo e natureza | Protótipos de interface (IHC) de alta fidelidade, feitos no Figma, um por caso de uso do DCdu |
| Propósito | Mostrar, para cada caso de uso, as telas com que o ator realiza o objetivo, e conferir se os dados das telas correspondem aos atributos do dicionário de dados |
| Público-alvo | Equipe de desenvolvimento (front-end), Docente/PO e autores do ECBD (#99) e dos DSeq (#100, #101, #104) |
| Uso no documento final | Seção 5 – N2 (Containers) |
| Identificadores | `PIhc-01` a `PIhc-31`, com o mesmo número do caso de uso; telas `T-01` a `T-64` |

---

## Sumário

1. [Como ler](#1-como-ler)
2. [Casos de uso e telas](#2-casos-de-uso-e-telas)
3. [Organização e parâmetros](#3-organização-e-parâmetros)
4. [Feedback do dia a dia](#4-feedback-do-dia-a-dia)
5. [Ciclo de avaliação formal](#5-ciclo-de-avaliação-formal)
6. [Plano de ação e metas](#6-plano-de-ação-e-metas)
7. [Histórico e análise](#7-histórico-e-análise)
8. [Privacidade (LGPD)](#8-privacidade-lgpd)
9. [Rotinas automáticas](#9-rotinas-automáticas)
10. [Consistência com o dicionário de dados](#10-consistência-com-o-dicionário-de-dados)
11. [Decisões e observações](#11-decisões-e-observações)
12. [Referências](#12-referências)
13. [Histórico de revisões](#13-histórico-de-revisões)

---

## 1. Como ler

Cada item `PIhc-xx` é o protótipo do caso de uso `UC-xx` do [DCdu](../n1-contexto/DCdu_Casos_de_Uso.md) e reúne as telas `T-xx` do [protótipo](../../../prototipacao/Prototipo.md) que realizam aquele caso de uso. As telas não são copiadas: o item mostra a tela principal como figura e liga as demais à imagem exportada em [`prototipacao/telas/`](../../../prototipacao/telas/) e ao nó de origem no Figma (guia de padrões, seções 1 e 5.1).

- O campo **Referências** lista o caso de uso, os requisitos do caso de uso no [diagrama de casos de uso](../../../modelagem/casos-de-uso/Diagrama_Casos_de_Uso.md) e as telas. Os requisitos de cada tela estão no [catálogo da matriz](../../../analise/Matriz_Rastreabilidade.md#41-catálogo-das-telas) e na anotação da tela no Figma.
- O campo **Fonte** leva ao quadro de cada tela no arquivo do Figma. A tela é a fonte; a imagem `T-xx.jpg` é a exportação dela.
- Uma tela pode servir a mais de um caso de uso (por exemplo, a T-13 encerra o UC-08 e oferece o UC-11 e o UC-19).
- As telas `T-55` a `T-64` foram criadas nesta issue: `T-55` a `T-62` para os seis casos de uso que não tinham tela na 1ª etapa (UC-07, UC-12, UC-18, UC-27, UC-29 e UC-30), `T-63` para o cadastro manual do UC-01 e `T-64` para a confirmação da meta no UC-21. A `T-64` fica na seção 08 da página Desktop do Figma, ao lado da `T-24`, e as demais na seção 17 e seguem o mesmo sistema visual (componentes e variáveis da página Componentes).

---

## 2. Casos de uso e telas

**Tabela 1 – Telas de cada caso de uso.** Mostra, para cada PIhc, o ator, a tela principal (a figura do item) e todas as telas que realizam o caso de uso. Telas criadas nesta issue em negrito.

| PIhc | Caso de uso | Ator principal | Tela principal | Telas |
|---|---|---|---|---|
| [PIhc-01](#pihc-01--manter-colaboradores-e-estrutura) | UC-01 Manter colaboradores e estrutura | RH, Administrador | T-63 | T-44, **T-63** |
| [PIhc-02](#pihc-02--importar-cadastro-por-planilha) | UC-02 Importar cadastro por planilha | RH, Administrador (pelo UC-01) | T-44 | T-44 |
| [PIhc-03](#pihc-03--manter-competências-dos-cargos) | UC-03 Manter competências dos cargos | RH, Administrador | T-52 | T-52 |
| [PIhc-04](#pihc-04--atribuir-competências-específicas) | UC-04 Atribuir competências específicas | Gestor | T-53 | T-53 |
| [PIhc-05](#pihc-05--manter-questionários-de-avaliação) | UC-05 Manter questionários de avaliação | RH, Gestor | T-37 | T-37 |
| [PIhc-06](#pihc-06--registrar-fato-observado) | UC-06 Registrar fato observado | Colaborador (emissor) | T-42 | T-42 |
| [PIhc-07](#pihc-07--registrar-relato-de-colega) | UC-07 Registrar relato de colega | Gestor | T-55 | **T-55**, **T-56** |
| [PIhc-08](#pihc-08--registrar-feedback) | UC-08 Registrar feedback | Colaborador (emissor) | T-08 | T-08, T-09, T-10, T-11, T-12, T-13, T-50, T-51 |
| [PIhc-09](#pihc-09--solicitar-feedback) | UC-09 Solicitar feedback | Colaborador | T-43 | T-06, T-43 |
| [PIhc-10](#pihc-10--registrar-réplica) | UC-10 Registrar réplica | Colaborador (receptor) | T-26 | T-26 |
| [PIhc-11](#pihc-11--agendar-sessão-de-feedback) | UC-11 Agendar sessão de feedback | Colaborador (emissor) | T-46 | T-13, T-46 |
| [PIhc-12](#pihc-12--avaliar-sessão-de-feedback) | UC-12 Avaliar sessão de feedback | Colaborador | T-57 | **T-57**, **T-58** |
| [PIhc-13](#pihc-13--planejar-ciclo-de-avaliação) | UC-13 Planejar ciclo de avaliação | Gestor, RH | T-29 | T-28, T-29, T-30, T-31, T-32, T-33, T-34 |
| [PIhc-14](#pihc-14--responder-avaliação) | UC-14 Responder avaliação | Avaliador convidado | T-15 | T-14, T-15, T-16, T-17, T-18 |
| [PIhc-15](#pihc-15--acompanhar-e-encerrar-ciclo) | UC-15 Acompanhar e encerrar ciclo | Gestor, RH | T-35 | T-28, T-35, T-36 |
| [PIhc-16](#pihc-16--consolidar-resultados-do-ciclo) | UC-16 Consolidar resultados do ciclo | (incluído em UC-15) | T-19 | T-19, T-36 |
| [PIhc-17](#pihc-17--moderar-resposta-inadequada) | UC-17 Moderar resposta inadequada | RH | T-38 | T-38 |
| [PIhc-18](#pihc-18--registrar-check-in) | UC-18 Registrar check-in | Gestor | T-59 | **T-59** |
| [PIhc-19](#pihc-19--criar-plano-de-ação) | UC-19 Criar plano de ação | Colaborador (emissor); gestor direto do receptor, se o feedback for confidencial | T-20 | T-13, T-20 |
| [PIhc-20](#pihc-20--acompanhar-plano-de-ação) | UC-20 Acompanhar plano de ação | Colaborador, Gestor | T-21 | T-21, T-22 |
| [PIhc-21](#pihc-21--definir-metas-de-desenvolvimento) | UC-21 Definir metas de desenvolvimento | Gestor, Colaborador | T-24 | T-23, T-24, **T-64** |
| [PIhc-22](#pihc-22--consultar-meu-painel-de-desenvolvimento) | UC-22 Consultar meu painel de desenvolvimento | Colaborador | T-05 | T-05, T-06, T-07, T-19, T-25, T-26, T-48, T-49 |
| [PIhc-23](#pihc-23--consultar-painéis-da-equipe-e-da-organização) | UC-23 Consultar painéis da equipe e da organização | Gestor, RH | T-39 | T-39, T-40 |
| [PIhc-24](#pihc-24--exportar-histórico-de-colaborador) | UC-24 Exportar histórico de colaborador | RH | T-27 | T-27 |
| [PIhc-25](#pihc-25--exercer-direitos-de-titular) | UC-25 Exercer direitos de titular | Colaborador | T-41 | T-04, T-41 |
| [PIhc-26](#pihc-26--gerenciar-consentimentos) | UC-26 Gerenciar consentimentos | Colaborador | T-04 | T-04, T-41 |
| [PIhc-27](#pihc-27--tratar-solicitações-de-titulares) | UC-27 Tratar solicitações de titulares | Encarregado (DPO), RH | T-60 | **T-60** |
| [PIhc-28](#pihc-28--configurar-privacidade-e-retenção) | UC-28 Configurar privacidade e retenção | Administrador | T-54 | T-54 |
| [PIhc-29](#pihc-29--registrar-incidente-de-segurança) | UC-29 Registrar incidente de segurança | Encarregado (DPO) | T-61 | **T-61** |
| [PIhc-30](#pihc-30--aplicar-política-de-retenção) | UC-30 Aplicar política de retenção | Relógio do sistema | T-62 | **T-62** |
| [PIhc-31](#pihc-31--enviar-lembretes-e-notificações) | UC-31 Enviar lembretes e notificações | Relógio do sistema | T-47 | T-47 |

Todos os 31 casos de uso têm protótipo. As telas `T-01`, `T-02`, `T-03` (login) e `T-45` (declaração de acessibilidade) não pertencem a um caso de uso: o login é pré-condição de todos, e a declaração é elemento fixo da interface (RF-065).

---

## 3. Organização e parâmetros

### PIhc-01 – Manter colaboradores e estrutura

| Campo | Valor |
|---|---|
| Identificador | `PIhc-01` |
| Título | Manter colaboradores e estrutura |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (RH, Administrador) realiza o UC-01 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-01; RF-001, RF-003; RN-013, RN-016; T-44, T-63 |
| Fonte | Figma: [T-44](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=33-7174), [T-63](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=256-11438) |
| Versão | 1.0 (08/12/2026) |

**Figura 1 – Adicionar pessoa (PIhc-01, T-63).**

![T-63 – Adicionar pessoa](../../../prototipacao/telas/T-63.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

A T-44 é o ponto de entrada: lista de pessoas, estrutura da organização e o botão **Adicionar pessoa**. A T-63 é o formulário do cenário principal: só os dados necessários à finalidade, cargo e equipe ativos, gestor direto sugerido pela equipe escolhida, perfis acumuláveis e convite de primeiro acesso enviado ao e-mail.

Outras telas: [T-44](../../../prototipacao/telas/T-44.jpg) Usuários e estrutura – importação de planilha.

### PIhc-02 – Importar cadastro por planilha

| Campo | Valor |
|---|---|
| Identificador | `PIhc-02` |
| Título | Importar cadastro por planilha |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (RH, Administrador (pelo UC-01)) realiza o UC-02 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-02; RF-002; T-44 |
| Fonte | Figma: [T-44](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=33-7174) |
| Versão | 1.0 (08/12/2026) |

**Figura 2 – Usuários e estrutura – importação de planilha (PIhc-02, T-44).**

![T-44 – Usuários e estrutura – importação de planilha](../../../prototipacao/telas/T-44.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

A T-44 mostra a pré-visualização do CSV antes de gravar: linhas válidas e com erro, o motivo de cada erro, o relatório de erros para baixar e a gravação só das linhas válidas.

### PIhc-03 – Manter competências dos cargos

| Campo | Valor |
|---|---|
| Identificador | `PIhc-03` |
| Título | Manter competências dos cargos |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (RH, Administrador) realiza o UC-03 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-03; RF-005; RN-014; T-52 |
| Fonte | Figma: [T-52](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=70-7763) |
| Versão | 1.0 (08/12/2026) |

**Figura 3 – Competências dos cargos (PIhc-03, T-52).**

![T-52 – Competências dos cargos](../../../prototipacao/telas/T-52.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

A T-52 lista as competências de cada cargo, com os comportamentos observáveis, o peso, o uso e a situação.

### PIhc-04 – Atribuir competências específicas

| Campo | Valor |
|---|---|
| Identificador | `PIhc-04` |
| Título | Atribuir competências específicas |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (Gestor) realiza o UC-04 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-04; RF-006; T-53 |
| Fonte | Figma: [T-53](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=70-8112) |
| Versão | 1.0 (08/12/2026) |

**Figura 4 – Competências específicas da equipe (PIhc-04, T-53).**

![T-53 – Competências específicas da equipe](../../../prototipacao/telas/T-53.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

A T-53 mostra as competências específicas que o gestor atribuiu a pessoas da sua equipe, com origem, vigência e justificativa.

### PIhc-05 – Manter questionários de avaliação

| Campo | Valor |
|---|---|
| Identificador | `PIhc-05` |
| Título | Manter questionários de avaliação |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (RH, Gestor) realiza o UC-05 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-05; RF-007, RF-008, RF-009; RN-001, RN-014; T-37 |
| Fonte | Figma: [T-37](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=29-6323) |
| Versão | 1.0 (08/12/2026) |

**Figura 5 – Competências e questionários (PIhc-05, T-37).**

![T-37 – Competências e questionários](../../../prototipacao/telas/T-37.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

A T-37 reúne os modelos de questionário e o editor de perguntas: enunciado, competência e tipo de resposta.

---

## 4. Feedback do dia a dia

### PIhc-06 – Registrar fato observado

| Campo | Valor |
|---|---|
| Identificador | `PIhc-06` |
| Título | Registrar fato observado |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (Colaborador (emissor)) realiza o UC-06 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-06; RF-011, RF-018; RN-001; T-42 |
| Fonte | Figma: [T-42](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=33-6745) |
| Versão | 1.0 (08/12/2026) |

**Figura 6 – Registrar fato (PIhc-06, T-42).**

![T-42 – Registrar fato](../../../prototipacao/telas/T-42.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

A T-42 é o formulário do fato: data, pessoa observada e descrição, com o aviso de que o fato fica visível só para quem o registrou até ser vinculado a um feedback.

### PIhc-07 – Registrar relato de colega

| Campo | Valor |
|---|---|
| Identificador | `PIhc-07` |
| Título | Registrar relato de colega |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (Gestor) realiza o UC-07 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-07; RF-012; T-55, T-56 |
| Fonte | Figma: [T-55](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=248-10323), [T-56](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=248-10630) |
| Versão | 1.0 (08/12/2026) |

**Figura 7 – Registrar relato de colega (PIhc-07, T-55).**

![T-55 – Registrar relato de colega](../../../prototipacao/telas/T-55.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

A T-55 é o registro do relato: quem relatou, colaborador relatado, data e descrição, com quem relatou oculto ao relatado e o atalho para o canal de denúncias (RN-009). A T-56 é a confirmação pela observação do próprio gestor, que libera o relato para embasar um feedback, e a exclusão enquanto ele não foi vinculado.

Outras telas: [T-56](../../../prototipacao/telas/T-56.jpg) Confirmar relato de colega.

### PIhc-08 – Registrar feedback

| Campo | Valor |
|---|---|
| Identificador | `PIhc-08` |
| Título | Registrar feedback |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (Colaborador (emissor)) realiza o UC-08 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-08; RF-013 a RF-019, RF-021; RN-001 a RN-004; T-08, T-09, T-10, T-11, T-12, T-13, T-50, T-51 |
| Fonte | Figma: [T-08](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=19-1226), [T-09](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=19-1620), [T-10](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=19-1939), [T-11](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=19-1972), [T-12](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=19-2522), [T-13](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=19-2867), [T-50](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=32-611), [T-51](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=32-646) |
| Versão | 1.0 (08/12/2026) |

**Figura 8 – Dar feedback – informal (PIhc-08, T-08).**

![T-08 – Dar feedback – informal](../../../prototipacao/telas/T-08.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

As telas seguem o fluxo do registro: preenchimento informal (T-08) e formal no ciclo (T-09), erro sem fato vinculado (T-10), confirmação com quem vai ler (T-11), alerta de termo ofensivo (T-12) e envio (T-13). T-50 e T-51 são o mesmo fluxo no celular.

Outras telas: [T-09](../../../prototipacao/telas/T-09.jpg) Dar feedback – formal (ciclo), [T-10](../../../prototipacao/telas/T-10.jpg) Dar feedback – erro: nenhum fato vinculado, [T-11](../../../prototipacao/telas/T-11.jpg) Dar feedback – confirmar envio, [T-12](../../../prototipacao/telas/T-12.jpg) Dar feedback – alerta de termo ofensivo, [T-13](../../../prototipacao/telas/T-13.jpg) Feedback enviado, [T-50](../../../prototipacao/telas/T-50.jpg) Dar feedback – celular (área visível), [T-51](../../../prototipacao/telas/T-51.jpg) Dar feedback – celular (página inteira).

### PIhc-09 – Solicitar feedback

| Campo | Valor |
|---|---|
| Identificador | `PIhc-09` |
| Título | Solicitar feedback |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (Colaborador) realiza o UC-09 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-09; RF-031; T-06, T-43 |
| Fonte | Figma: [T-06](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=15-763), [T-43](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=33-6918) |
| Versão | 1.0 (08/12/2026) |

**Figura 9 – Pedir feedback (PIhc-09, T-43).**

![T-43 – Pedir feedback](../../../prototipacao/telas/T-43.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

A T-43 é o pedido de feedback, com tema, prazo e destinatários. A T-06 mostra o atalho para pedir feedback no painel ainda vazio.

Outras telas: [T-06](../../../prototipacao/telas/T-06.jpg) Início – sem feedbacks (estado vazio).

### PIhc-10 – Registrar réplica

| Campo | Valor |
|---|---|
| Identificador | `PIhc-10` |
| Título | Registrar réplica |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (Colaborador (receptor)) realiza o UC-10 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-10; RF-020; T-26 |
| Fonte | Figma: [T-26](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=27-4373) |
| Versão | 1.0 (08/12/2026) |

**Figura 10 – Detalhe do feedback, com versões e réplica (PIhc-10, T-26).**

![T-26 – Detalhe do feedback, com versões e réplica](../../../prototipacao/telas/T-26.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

A T-26 mostra o feedback aberto, com as versões e a réplica do receptor, sem alterar o texto do emissor.

### PIhc-11 – Agendar sessão de feedback

| Campo | Valor |
|---|---|
| Identificador | `PIhc-11` |
| Título | Agendar sessão de feedback |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (Colaborador (emissor)) realiza o UC-11 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-11; RF-037, RF-038, RF-039; T-13, T-46 |
| Fonte | Figma: [T-13](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=19-2867), [T-46](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=40-7278) |
| Versão | 1.0 (08/12/2026) |

**Figura 11 – Agendar sessão de feedback (PIhc-11, T-46).**

![T-46 – Agendar sessão de feedback](../../../prototipacao/telas/T-46.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

A T-46 é o agendamento, com data, hora, horários livres sugeridos, participantes e pauta compartilhada. A T-13 oferece o agendamento logo depois do envio do feedback.

Outras telas: [T-13](../../../prototipacao/telas/T-13.jpg) Feedback enviado.

### PIhc-12 – Avaliar sessão de feedback

| Campo | Valor |
|---|---|
| Identificador | `PIhc-12` |
| Título | Avaliar sessão de feedback |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (Colaborador) realiza o UC-12 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-12; RF-034; T-57, T-58 |
| Fonte | Figma: [T-57](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=249-10614), [T-58](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=249-10837) |
| Versão | 1.0 (08/12/2026) |

**Figura 12 – Avaliar sessão de feedback – receptor (PIhc-12, T-57).**

![T-57 – Avaliar sessão de feedback – receptor](../../../prototipacao/telas/T-57.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

A T-57 é a avaliação do receptor (o feedback agregou valor?) e a T-58, a do emissor (postura colaborativa ou reativa). As duas são opcionais, mostram quem vai ver a resposta e avisam que ela não pode ser alterada. Na T-58, o emissor já vê a avaliação feita pelo receptor.

Outras telas: [T-58](../../../prototipacao/telas/T-58.jpg) Avaliar sessão de feedback – emissor.

---

## 5. Ciclo de avaliação formal

### PIhc-13 – Planejar ciclo de avaliação

| Campo | Valor |
|---|---|
| Identificador | `PIhc-13` |
| Título | Planejar ciclo de avaliação |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (Gestor, RH) realiza o UC-13 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-13; RF-010, RF-022 a RF-026, RF-030; RN-004; T-28, T-29, T-30, T-31, T-32, T-33, T-34 |
| Fonte | Figma: [T-28](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=28-4678), [T-29](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=28-4910), [T-30](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=28-5159), [T-31](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=28-5391), [T-32](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=28-5709), [T-33](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=28-5963), [T-34](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=28-6186) |
| Versão | 1.0 (08/12/2026) |

**Figura 13 – Planejar ciclo 1/6 – dados gerais (PIhc-13, T-29).**

![T-29 – Planejar ciclo 1/6 – dados gerais](../../../prototipacao/telas/T-29.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

A partir da lista de ciclos (T-28), o planejamento é um assistente de seis etapas (T-29 a T-34): dados gerais, objetivos e indicadores, competências e questionário, modalidades e privacidade, participantes e datas, revisão e abertura.

Outras telas: [T-28](../../../prototipacao/telas/T-28.jpg) Ciclos de avaliação, [T-30](../../../prototipacao/telas/T-30.jpg) Planejar ciclo 2/6 – objetivos e indicadores, [T-31](../../../prototipacao/telas/T-31.jpg) Planejar ciclo 3/6 – competências e questionário, [T-32](../../../prototipacao/telas/T-32.jpg) Planejar ciclo 4/6 – modalidades e privacidade, [T-33](../../../prototipacao/telas/T-33.jpg) Planejar ciclo 5/6 – participantes e datas, [T-34](../../../prototipacao/telas/T-34.jpg) Planejar ciclo 6/6 – revisão e abertura.

### PIhc-14 – Responder avaliação

| Campo | Valor |
|---|---|
| Identificador | `PIhc-14` |
| Título | Responder avaliação |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (Avaliador convidado) realiza o UC-14 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-14; RF-019, RF-027, RF-028; RN-001, RN-004; T-14, T-15, T-16, T-17, T-18 |
| Fonte | Figma: [T-14](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=20-2219), [T-15](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=20-2501), [T-16](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=20-2788), [T-17](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=20-2823), [T-18](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=20-3199) |
| Versão | 1.0 (08/12/2026) |

**Figura 14 – Responder avaliação – modo confidencial (PIhc-14, T-15).**

![T-15 – Responder avaliação – modo confidencial](../../../prototipacao/telas/T-15.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

A T-14 lista as avaliações pendentes. T-15 e T-16 são a resposta nos modos confidencial e anônimo, a T-17 confirma o envio e a T-18 mostra a lista depois do envio.

Outras telas: [T-14](../../../prototipacao/telas/T-14.jpg) Avaliações pendentes, [T-16](../../../prototipacao/telas/T-16.jpg) Responder avaliação – modo anônimo, [T-17](../../../prototipacao/telas/T-17.jpg) Responder avaliação – confirmar envio, [T-18](../../../prototipacao/telas/T-18.jpg) Avaliações – após o envio.

### PIhc-15 – Acompanhar e encerrar ciclo

| Campo | Valor |
|---|---|
| Identificador | `PIhc-15` |
| Título | Acompanhar e encerrar ciclo |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (Gestor, RH) realiza o UC-15 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-15; RF-029; T-28, T-35, T-36 |
| Fonte | Figma: [T-28](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=28-4678), [T-35](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=29-5771), [T-36](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=29-5802) |
| Versão | 1.0 (08/12/2026) |

**Figura 15 – Acompanhar ciclo (PIhc-15, T-35).**

![T-35 – Acompanhar ciclo](../../../prototipacao/telas/T-35.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

A partir da lista de ciclos (T-28), a T-35 mostra quem já respondeu e envia lembretes, e a T-36 confirma o encerramento.

Outras telas: [T-28](../../../prototipacao/telas/T-28.jpg) Ciclos de avaliação, [T-36](../../../prototipacao/telas/T-36.jpg) Encerrar ciclo – confirmação.

### PIhc-16 – Consolidar resultados do ciclo

| Campo | Valor |
|---|---|
| Identificador | `PIhc-16` |
| Título | Consolidar resultados do ciclo |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator ((incluído em UC-15)) realiza o UC-16 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-16; RF-010, RF-032, RF-033; RN-005, RN-008; T-19, T-36 |
| Fonte | Figma: [T-19](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=21-3248), [T-36](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=29-5802) |
| Versão | 1.0 (08/12/2026) |

**Figura 16 – Resultado do ciclo (PIhc-16, T-19).**

![T-19 – Resultado do ciclo](../../../prototipacao/telas/T-19.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

Caso de uso incluído no UC-15, sem interação própria: a confirmação da T-36 dispara a consolidação, e a T-19 mostra o resultado consolidado, com o mínimo de respondentes.

Outras telas: [T-36](../../../prototipacao/telas/T-36.jpg) Encerrar ciclo – confirmação.

### PIhc-17 – Moderar resposta inadequada

| Campo | Valor |
|---|---|
| Identificador | `PIhc-17` |
| Título | Moderar resposta inadequada |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (RH) realiza o UC-17 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-17; RF-035; RN-003; T-38 |
| Fonte | Figma: [T-38](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=29-6536) |
| Versão | 1.0 (08/12/2026) |

**Figura 17 – Moderação antes de liberar resultados (PIhc-17, T-38).**

![T-38 – Moderação antes de liberar resultados](../../../prototipacao/telas/T-38.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

A T-38 mostra as respostas sinalizadas antes da liberação dos resultados e pede a justificativa para ocultar uma resposta, sem apagá-la.

### PIhc-18 – Registrar check-in

| Campo | Valor |
|---|---|
| Identificador | `PIhc-18` |
| Título | Registrar check-in |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (Gestor) realiza o UC-18 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-18; RF-023, RF-036, RF-041; T-59 |
| Fonte | Figma: [T-59](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=250-10915) |
| Versão | 1.0 (08/12/2026) |

**Figura 18 – Registrar check-in (PIhc-18, T-59).**

![T-59 – Registrar check-in](../../../prototipacao/telas/T-59.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

A T-59 registra o check-in do ciclo: data realizada, valor observado de cada indicador (com fonte de evidência e valor esperado), metas e planos em andamento e anotações, além da frequência dos check-ins periódicos definida pelo gestor.

---

## 6. Plano de ação e metas

### PIhc-19 – Criar plano de ação

| Campo | Valor |
|---|---|
| Identificador | `PIhc-19` |
| Título | Criar plano de ação |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (Colaborador (emissor); gestor direto do receptor, se o feedback for confidencial) realiza o UC-19 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-19; RF-042; RN-006; T-13, T-20 |
| Fonte | Figma: [T-13](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=19-2867), [T-20](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=26-3721) |
| Versão | 1.0 (08/12/2026) |

**Figura 19 – Novo plano de ação (PIhc-19, T-20).**

![T-20 – Novo plano de ação](../../../prototipacao/telas/T-20.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

A T-20 é a criação do plano de ação, com ações, responsáveis e prazos. A T-13 oferece a criação logo depois do envio de um feedback construtivo.

Outras telas: [T-13](../../../prototipacao/telas/T-13.jpg) Feedback enviado.

### PIhc-20 – Acompanhar plano de ação

| Campo | Valor |
|---|---|
| Identificador | `PIhc-20` |
| Título | Acompanhar plano de ação |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (Colaborador, Gestor) realiza o UC-20 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-20; RF-043; T-21, T-22 |
| Fonte | Figma: [T-21](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=26-3925), [T-22](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=26-4094) |
| Versão | 1.0 (08/12/2026) |

**Figura 20 – Acompanhar plano de ação (PIhc-20, T-21).**

![T-21 – Acompanhar plano de ação](../../../prototipacao/telas/T-21.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

A T-21 é o acompanhamento das ações e dos pontos de monitoramento, e a T-22 registra a conclusão na data final.

Outras telas: [T-22](../../../prototipacao/telas/T-22.jpg) Plano de ação – data final.

### PIhc-21 – Definir metas de desenvolvimento

| Campo | Valor |
|---|---|
| Identificador | `PIhc-21` |
| Título | Definir metas de desenvolvimento |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (Colaborador, Gestor) realiza o UC-21 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-21; RF-046, RF-047; RN-006; T-23, T-24, T-64 |
| Fonte | Figma: [T-23](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=21-3497), [T-24](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=21-3674), [T-64](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=259-946) |
| Versão | 1.1 (08/12/2026) |

**Figura 21 – Nova meta (PIhc-21, T-24).**

![T-24 – Nova meta](../../../prototipacao/telas/T-24.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

A T-23 lista as metas e os planos de ação do colaborador. A T-24 é o cadastro da meta pelo gestor, com competência, indicador, valor esperado e prazo; a meta individual fica aguardando confirmação (UC-21, passo 6). A T-64 é a confirmação pelo colaborador: ele confere os dados, que não pode alterar, e confirma ou recusa a meta, com o motivo obrigatório para recusar (UC-21, passo 7 e extensão 7a; RN-006).

Outras telas: [T-23](../../../prototipacao/telas/T-23.jpg) Metas e planos de ação; [T-64](../../../prototipacao/telas/T-64.jpg) Confirmar meta.

---

## 7. Histórico e análise

### PIhc-22 – Consultar meu painel de desenvolvimento

| Campo | Valor |
|---|---|
| Identificador | `PIhc-22` |
| Título | Consultar meu painel de desenvolvimento |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (Colaborador) realiza o UC-22 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-22; RF-048, RF-049; RN-008; T-05, T-06, T-07, T-19, T-25, T-26, T-48, T-49 |
| Fonte | Figma: [T-05](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=15-599), [T-06](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=15-763), [T-07](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=15-826), [T-19](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=21-3248), [T-25](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=27-4185), [T-26](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=27-4373), [T-48](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=32-235), [T-49](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=32-270) |
| Versão | 1.0 (08/12/2026) |

**Figura 22 – Início – painel do colaborador (PIhc-22, T-05).**

![T-05 – Início – painel do colaborador](../../../prototipacao/telas/T-05.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

O painel (T-05) mostra a evolução por competência, com estado vazio (T-06) e alternativa em tabela para o gráfico (T-07). O histórico (T-25, T-26) e o resultado do ciclo (T-19) completam a consulta. T-48 e T-49 são o painel no celular.

Outras telas: [T-06](../../../prototipacao/telas/T-06.jpg) Início – sem feedbacks (estado vazio), [T-07](../../../prototipacao/telas/T-07.jpg) Evolução por competência – dados em tabela, [T-19](../../../prototipacao/telas/T-19.jpg) Resultado do ciclo, [T-25](../../../prototipacao/telas/T-25.jpg) Feedbacks recebidos e enviados, [T-26](../../../prototipacao/telas/T-26.jpg) Detalhe do feedback, com versões e réplica, [T-48](../../../prototipacao/telas/T-48.jpg) Início – celular (área visível), [T-49](../../../prototipacao/telas/T-49.jpg) Início – celular (página inteira).

### PIhc-23 – Consultar painéis da equipe e da organização

| Campo | Valor |
|---|---|
| Identificador | `PIhc-23` |
| Título | Consultar painéis da equipe e da organização |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (Gestor, RH) realiza o UC-23 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-23; RF-044, RF-045, RF-050, RF-052; RN-005, RN-007; T-39, T-40 |
| Fonte | Figma: [T-39](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=30-6481), [T-40](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=30-6779) |
| Versão | 1.0 (08/12/2026) |

**Figura 23 – Minha equipe – painel do gestor (PIhc-23, T-39).**

![T-39 – Minha equipe – painel do gestor](../../../prototipacao/telas/T-39.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

A T-39 é o painel do gestor e a T-40, o da organização, com indicadores consolidados e o mínimo de respondentes.

Outras telas: [T-40](../../../prototipacao/telas/T-40.jpg) Painel da organização.

### PIhc-24 – Exportar histórico de colaborador

| Campo | Valor |
|---|---|
| Identificador | `PIhc-24` |
| Título | Exportar histórico de colaborador |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (RH) realiza o UC-24 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-24; RF-051; T-27 |
| Fonte | Figma: [T-27](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=27-4742) |
| Versão | 1.0 (08/12/2026) |

**Figura 24 – Histórico do colaborador – visão do RH (PIhc-24, T-27).**

![T-27 – Histórico do colaborador – visão do RH](../../../prototipacao/telas/T-27.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

A T-27 mostra o histórico de um colaborador na visão do RH, com a exportação.

---

## 8. Privacidade (LGPD)

### PIhc-25 – Exercer direitos de titular

| Campo | Valor |
|---|---|
| Identificador | `PIhc-25` |
| Título | Exercer direitos de titular |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (Colaborador) realiza o UC-25 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-25; RF-053, RF-056 a RF-060; T-04, T-41 |
| Fonte | Figma: [T-04](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=14-367), [T-41](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=30-6990) |
| Versão | 1.0 (08/12/2026) |

**Figura 25 – Meus dados (direitos do titular) (PIhc-25, T-41).**

![T-41 – Meus dados (direitos do titular)](../../../prototipacao/telas/T-41.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

O aviso de privacidade do primeiro acesso (T-04) e a área Meus dados (T-41) reúnem os pedidos de acesso, correção, exportação, anonimização ou eliminação e a lista de compartilhamentos.

Outras telas: [T-04](../../../prototipacao/telas/T-04.jpg) Primeiro acesso – como tratamos seus dados.

### PIhc-26 – Gerenciar consentimentos

| Campo | Valor |
|---|---|
| Identificador | `PIhc-26` |
| Título | Gerenciar consentimentos |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (Colaborador) realiza o UC-26 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-26; RF-055; RN-012; T-04, T-41 |
| Fonte | Figma: [T-04](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=14-367), [T-41](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=30-6990) |
| Versão | 1.0 (08/12/2026) |

**Figura 26 – Primeiro acesso – como tratamos seus dados (PIhc-26, T-04).**

![T-04 – Primeiro acesso – como tratamos seus dados](../../../prototipacao/telas/T-04.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

A T-04 pede o consentimento das funções opcionais no primeiro acesso, e a T-41 permite revogá-lo depois. Recusar não bloqueia o uso do sistema.

Outras telas: [T-41](../../../prototipacao/telas/T-41.jpg) Meus dados (direitos do titular).

### PIhc-27 – Tratar solicitações de titulares

| Campo | Valor |
|---|---|
| Identificador | `PIhc-27` |
| Título | Tratar solicitações de titulares |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (Encarregado (DPO), RH) realiza o UC-27 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-27; RF-061; T-60 |
| Fonte | Figma: [T-60](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=250-11276) |
| Versão | 1.1 (08/12/2026) |

**Figura 27 – Solicitações de titulares (PIhc-27, T-60).**

![T-60 – Solicitações de titulares](../../../prototipacao/telas/T-60.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

A T-60 é a fila de solicitações, com protocolo, direito, prazo e status, e o detalhe do pedido selecionado: responsável, histórico e resposta ao titular, que nunca revela emissores confidenciais.

### PIhc-28 – Configurar privacidade e retenção

| Campo | Valor |
|---|---|
| Identificador | `PIhc-28` |
| Título | Configurar privacidade e retenção |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (Administrador) realiza o UC-28 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-28; RF-054, RF-062; RN-011; T-54 |
| Fonte | Figma: [T-54](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=70-8463) |
| Versão | 1.0 (08/12/2026) |

**Figura 28 – Retenção e finalidades (PIhc-28, T-54).**

![T-54 – Retenção e finalidades](../../../prototipacao/telas/T-54.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

A T-54 lista as categorias de dados com finalidade, base legal, prazo de guarda e ação ao fim do prazo, e dá acesso aos bloqueios judiciais.

### PIhc-29 – Registrar incidente de segurança

| Campo | Valor |
|---|---|
| Identificador | `PIhc-29` |
| Título | Registrar incidente de segurança |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (Encarregado (DPO)) realiza o UC-29 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-29; RF-063; T-61 |
| Fonte | Figma: [T-61](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=252-11219) |
| Versão | 1.0 (08/12/2026) |

**Figura 29 – Registrar incidente de segurança (PIhc-29, T-61).**

![T-61 – Registrar incidente de segurança](../../../prototipacao/telas/T-61.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

A T-61 é o registro do incidente (detecção, descrição, dados afetados e medidas adotadas), com os titulares afetados, a lista a comunicar, a comunicação à ANPD e o prazo de 3 dias úteis.

---

## 9. Rotinas automáticas

### PIhc-30 – Aplicar política de retenção

| Campo | Valor |
|---|---|
| Identificador | `PIhc-30` |
| Título | Aplicar política de retenção |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (Relógio do sistema) realiza o UC-30 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-30; RF-062; RN-011; T-62 |
| Fonte | Figma: [T-62](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=252-11496) |
| Versão | 1.1 (08/12/2026) |

**Figura 30 – Retenção – execuções da rotina (PIhc-30, T-62).**

![T-62 – Retenção – execuções da rotina](../../../prototipacao/telas/T-62.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

Rotina automática, sem interação. A frequência da rotina é configurável (UC-30, seção 10), e a tela não fixa um horário. A T-62 mostra ao administrador o resultado de cada execução: categoria, ação, registros tratados, registros suspensos por bloqueio judicial e resultado.

### PIhc-31 – Enviar lembretes e notificações

| Campo | Valor |
|---|---|
| Identificador | `PIhc-31` |
| Título | Enviar lembretes e notificações |
| Nível C4 · seção do PDF | N2 – Containers · seção 5 |
| Propósito | Mostrar a interface com que o ator (Relógio do sistema) realiza o UC-31 |
| Público-alvo | Equipe de desenvolvimento (front-end) e Docente/PO |
| Autora | Júlia de Souza Nascimento |
| Revisora | Ana Luísa Pereira dos Santos |
| Referências | UC-31; RF-026, RF-037, RF-040; T-47 |
| Fonte | Figma: [T-47](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=40-7462) |
| Versão | 1.0 (08/12/2026) |

**Figura 31 – Notificações (PIhc-31, T-47).**

![T-47 – Notificações](../../../prototipacao/telas/T-47.jpg)

Fonte: elaborado pelo grupo (2026), no Figma.

Rotina automática. A T-47 mostra ao usuário as notificações e os lembretes que a rotina enviou.

---
## 10. Consistência com o dicionário de dados

O DDC de cada pacote ainda está em elaboração no ECBD (#99). Por isso, a conferência usou o [dicionário de dados](../../../especificacao/Dicionario_de_Dados.md) da 1ª etapa (#53), que é a base do DDC. Foram conferidas as telas em que o ator informa ou consulta dados de uma entidade: cada campo da tela foi ligado ao atributo correspondente. Campos calculados (por exemplo, o uso de uma competência ou o valor atual de uma meta) contam como consistentes quando derivam de atributos existentes.

**Tabela 2 – Campos das telas × atributos do dicionário.** Mostra a ligação de cada campo com o atributo e o resultado da conferência. Os números da coluna Situação remetem à Tabela 3.

| Tela | Entidades | Campos da tela → atributos | Situação |
|---|---|---|---|
| T-63 | `Colaborador`, `PerfilColaborador` | Matrícula → `matricula`; Nome → `nome`; E-mail → `email`; Data de nascimento → `data_nascimento`; Data de admissão → `data_admissao`; Situação → `situacao`; Cargo → `cargo_id`; Equipe → `equipe_id`; Gestor direto → `gestor_id`; Perfis de acesso → `PerfilColaborador.perfil` | Consistente |
| T-44 | `ImportacaoCadastro`, `Colaborador` | Arquivo → `arquivo`; válidas e com erro → `linhas_importadas`, `linhas_com_erro`; motivo por linha → `log_erros`; Nome, E-mail, Gestor → `Colaborador` | Consistente |
| T-52 | `Competencia`, `CargoCompetencia` | Competência → `nome`; Comportamentos observáveis → `descricao`; Peso → `CargoCompetencia.peso`; Situação → `ativa`; Uso (calculado) | Consistente |
| T-53 | `CompetenciaAtribuida` | Competência → `competencia_id`; Vigência → `data_inicio`, `data_fim`; Justificativa → `justificativa`; Origem (calculada: cargo ou atribuída) | Consistente |
| T-37 | `Questionario`, `Pergunta` | Enunciado → `enunciado`; Competência → `competencia_id`; Tipo de resposta → `tipo_resposta` | Consistente |
| T-42 | `Fato` | Data do fato → `data_ocorrencia`; Pessoa observada → `observado_id`; Descrição → `descricao` | Consistente |
| T-55, T-56 | `Fato` | Tipo de registro → `eh_relato`; Quem relatou → `relator_id`; Colaborador relatado → `observado_id`; Data do fato → `data_ocorrencia`; Descrição e complemento → `descricao`; Observei pessoalmente → `confirmado_pelo_autor` | Consistente |
| T-08, T-09 | `Feedback`, `VersaoFeedback` | Aspecto positivo, problema, repercussão, reflexão → `aspecto_positivo`, `problema`, `repercussao`, `reflexao`; o que a pessoa fez, resultado → `acao_comportamento`, `resultados`; tipo e modo → `tipo`, `modo_identificacao` | Consistente |
| T-43 | `SolicitacaoFeedback`, `DestinatarioSolicitacao` | Tema → `tema`; Prazo → `prazo`; destinatários → `DestinatarioSolicitacao`; Mensagem → sem atributo | Divergência 1 |
| T-46 | `SessaoFeedback`, `ParticipanteSessao` | Assunto → `assunto`; Data e hora → `data_hora`; Participantes → `ParticipanteSessao`; Pauta compartilhada → `pauta_compartilhada` | Consistente (corrigida nesta issue, ver seção 11) |
| T-57, T-58 | `Feedback` | O feedback agregou valor → `agregou_valor`; Postura do receptor → `postura_receptor` | Consistente |
| T-29, T-30, T-33 | `CicloAvaliacao`, `ObjetivoCiclo`, `Indicador`, `CheckIn` | Nome do ciclo → `titulo`; Início e fim → `data_inicio`, `data_fim`; Objetivo → `ObjetivoCiclo.descricao`; Indicador, fonte de evidência, valor esperado → `Indicador`; Check-in 1 e 2 → `CheckIn.data_prevista`; Prazo de resposta → sem atributo | Divergência 2 |
| T-38 | `RespostaAvaliacao` | Justificativa → `motivo_ocultacao`; ocultar → `oculta_pelo_rh` | Consistente |
| T-59 | `CheckIn`, `MedicaoIndicador`, `CheckInMeta`, `CheckInPlano`, `ConfiguracaoCheckIn` | Data prevista e realizada → `data_prevista`, `data_realizada`; Valor observado → `MedicaoIndicador.valor_observado`; metas e planos → `CheckInMeta`, `CheckInPlano`; Anotações → `anotacoes`; frequência → `ConfiguracaoCheckIn.frequencia` | Consistente |
| T-20, T-22 | `PlanoAcao`, `AcaoPlano` | Data final → `data_final`; Ação, Responsável, Prazo, Status → `AcaoPlano`; Conclusão → `conclusao`; Título do plano → sem atributo | Divergência 3 |
| T-24 | `Meta`, `Indicador`, `MedicaoIndicador` | Descrição → `descricao`; Competência → `competencia_id`; Indicador e valor esperado → `Indicador`; Valor atual → última `MedicaoIndicador.valor_observado`; Prazo → `prazo` | Consistente |
| T-64 | `Meta` | Mesmos campos da T-24, só para leitura; Confirmar → `status` passa a `EM_ANDAMENTO`; Aguardando confirmação e Motivo, se não concordar → sem atributo | Divergência 9 |
| T-54 | `CategoriaDado`, `BloqueioLegal` | Categoria → `nome`; Finalidade → `finalidade`; Base legal → `base_legal`; Prazo de guarda → `prazo_retencao_meses`; Ao fim do prazo → `acao_fim_prazo` | Divergência 4 |
| T-60 | `SolicitacaoTitular` | Titular → `titular_id`; Direito → `tipo`; Aberta em → `aberta_em`; Prazo → `prazo`; Status → `status`; Responsável → `responsavel_id`; Resposta → `resposta`; Protocolo e Histórico → sem atributo | Divergências 5 e 6 |
| T-61 | `IncidenteSeguranca`, `TitularAfetado` | Detectado em → `detectado_em`; Descrição → `descricao`; Dados afetados → `dados_afetados`; Medidas adotadas → `medidas_adotadas`; ANPD comunicada → `comunicado_anpd`; Guardar até → `guardar_ate`; titulares → `TitularAfetado` | Consistente com o dicionário (ver divergência 7) |
| T-62 | `RegistroAuditoria`, `CategoriaDado` | Data e hora → `data_hora`; Ação → `acao` (`ANONIMIZACAO`, `ELIMINACAO`); Categoria → `CategoriaDado`; Registros tratados, Suspensos por bloqueio e Resultado → sem atributo | Divergência 8 |

**Tabela 3 – Divergências e encaminhamento.** Lista o que a tela mostra e o dicionário não tem, e onde cada ponto deve ser resolvido.

| # | Tela | Divergência | Encaminhamento |
|---|---|---|---|
| 1 | T-43 | O campo opcional Mensagem não tem atributo em `SolicitacaoFeedback` | ECBD (#99): incluir `mensagem` (texto opcional) em `SolicitacaoFeedback`, ou retirar o campo da tela |
| 2 | T-33 | O Prazo de resposta do ciclo não tem atributo próprio; `CicloAvaliacao` só tem `data_inicio` e `data_fim` | ECBD (#99): incluir `prazo_resposta` em `CicloAvaliacao` ou registrar que o prazo é a `data_fim` |
| 3 | T-20 | O Título do plano não tem atributo em `PlanoAcao` | ECBD (#99): incluir `titulo` em `PlanoAcao`, ou retirar o campo da tela |
| 4 | T-54, T-62 | A categoria Cadastro aparece com prazo "Não definido", mas `prazo_retencao_meses` é obrigatório | ECBD (#99): aceitar prazo vazio enquanto a categoria não é configurada (a rotina ignora a categoria e avisa, como na T-62), ou a T-54 passa a exigir o prazo ao salvar |
| 5 | T-60 | O protocolo (`SOL-2026-0215`), usado também nas telas de Meus dados no Figma e no UC-27, não tem atributo em `SolicitacaoTitular` | ECBD (#99): incluir `protocolo` (texto único, formato `SOL-aaaa-nnnn`) |
| 6 | T-60 | O histórico do pedido, exigido pelo RF-061, não tem entidade | ECBD (#99): criar a movimentação da solicitação (data, situação, nota) ou derivá-la da `RegistroAuditoria` com `entidade = SolicitacaoTitular` |
| 7 | T-61 | O UC-29 (#95) pede origem, situação inicial ("em apuração") e histórico do incidente, que o dicionário não tem. A T-61 segue o dicionário e o RF-063 | ECBD (#99) e UC-29 (#95): decidir se `IncidenteSeguranca` ganha `origem` e `status`. Se ganhar, a T-61 recebe os dois campos |
| 8 | T-62 | O resumo de cada execução da rotina (registros tratados, suspensos por bloqueio e resultado) não tem atributo. A `RegistroAuditoria` guarda cada eliminação ou anonimização, mas não os registros suspensos nem o resultado da execução | ECBD (#99): criar a execução da rotina de retenção (data e hora, categoria, ação, tratados, suspensos, resultado), que o UC-30 (#95) já pede ao registrar "estatísticas da execução" |
| 9 | T-64 | O UC-21 deixa a meta individual aguardando a confirmação do colaborador (UC21-D01), mas `StatusMeta` não tem esse valor, e o motivo da recusa (extensão 7a) não tem atributo | ECBD (#99): incluir `AGUARDANDO_CONFIRMACAO` em `StatusMeta` e o motivo da recusa em `Meta` (texto opcional, obrigatório quando recusada), como a UC21-D01 já antecipa |

---

## 11. Decisões e observações

1. **Telas da encarregada de dados.** Os casos UC-27 e UC-29 têm como ator o encarregado (DPO), que o protótipo ainda não tinha como usuário. Foi usada a encarregada já citada no aviso de privacidade das telas (Ana Ribeiro). Pelo RF-003, o encarregado tem acesso restrito à sua função; por isso o menu dele só tem Solicitações de titulares e Incidentes de segurança. Na página Componentes foram criadas as variantes `Menu lateral / Perfil=Encarregado` e `Cabeçalho / Usuário=Ana`.
2. **UC-30 sem interação.** O ator do UC-30 é o relógio do sistema. O protótipo mostra o efeito visível da rotina: a aba Execuções da rotina, na tela de retenção do administrador, que configura a política no UC-28. As colunas seguem o UC-30 (#95): quantidade processada por categoria, quantidade bloqueada e situação da execução. A tela não fixa horário, porque o UC-30 prevê execução diária, semanal ou mensal, conforme a configuração (seção 10 do UC-30); o texto da aba diz só que a rotina roda na frequência configurada.
3. **UC-12 em duas telas.** O emissor e o receptor respondem a perguntas diferentes (RF-034). Cada um tem sua tela (T-57 e T-58); as duas mostram quem vai ver a resposta (RNF-001) e avisam que ela não pode ser alterada (RNF-015).
4. **UC-18 com o check-in do ciclo.** A T-59 mostra o check-in do ciclo formal, com os indicadores (RF-023, Must). O check-in periódico (RF-041) aparece na mesma tela, pela frequência definida pelo gestor e pelas metas e planos acompanhados. Um check-in periódico sem ciclo usa a mesma tela sem a tabela de indicadores.
5. **Cadastro manual do UC-01.** A T-44 só mostrava o botão Adicionar pessoa. A T-63 desenha o formulário do cenário principal do UC-01, que é Must.
6. **Assunto na T-46.** A T-46 não tinha o campo Assunto, obrigatório em `SessaoFeedback` (RF-037). O campo foi incluído no Figma, a anotação da tela foi atualizada e a imagem foi exportada de novo. A orientação do campo segue o UC-11: o assunto aparece no convite, sem o conteúdo do feedback.
7. **Nomes dos status.** A T-60 usa os status do dicionário (aberta, em análise, atendida, negada), inclusive nos filtros da fila: Todas, Abertas, Em análise, Atendidas e Negadas. O UC-27 (#95) fala em "concluída" e "indeferida"; vale alinhar os nomes no UC-27 (#95) ou no DDC (#99).
8. **Metas definidas pelo gestor e confirmadas pelo colaborador.** O UC-21 tem o Gestor como ator principal e o Colaborador como ator de apoio, que confirma a meta individual (UC21-D01). Na 1ª etapa, a T-24 mostrava a colaboradora cadastrando a meta e o gestor confirmando, o inverso do UC-21. A T-24 passou a ser a visão do gestor (menu e cabeçalho de Rafael Lima, meta para Marina Costa), a T-23 deixou de ter o botão Nova meta na visão da colaboradora, e a T-64 foi criada para a confirmação. As anotações das três telas foram atualizadas no Figma.
9. **Quadros complementares no Figma.** O arquivo tem quadros que detalham estados de casos de uso já cobertos e não têm número `T-xx`: recuperação de senha (01d a 01g), avaliações enviadas e todas (05f, 05g), plano de ação com confirmação (07d, 07e), painel da organização por cargo (11c), fluxo de Meus dados (12a a 12l), canal de denúncias (13g), perfil e menu do usuário (16a a 16c) e avisos rápidos (seção 15). O PIhc cita só as telas exportadas, como pede o guia de padrões (seção 5.1). Se algum deles passar a ser citado, recebe o próximo número livre (`T-65` em diante), conforme a seção 9 da matriz.

---

## 12. Referências

**Fontes internas do projeto**

- [Protótipo de telas](../../../prototipacao/Prototipo.md) (#50, #96) e [arquivo do protótipo no Figma](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=6-3).
- [Matriz de rastreabilidade](../../../analise/Matriz_Rastreabilidade.md) (#49): catálogo das telas e telas por caso de uso.
- [Diagrama de casos de uso](../../../modelagem/casos-de-uso/Diagrama_Casos_de_Uso.md) (#47) e [DCdu](../n1-contexto/DCdu_Casos_de_Uso.md) (#89).
- [Casos de uso completos](../../../modelagem/casos-de-uso/Casos_de_Uso_Completos.md) (#48, #91 a #95).
- [Dicionário de dados](../../../especificacao/Dicionario_de_Dados.md) (#53).
- [Lista Geral de Requisitos](../../../analise/Lista_Geral_Requisitos.md) (#45).
- [Guia de padrões](../../Padroes.md) (#79) e [autoria e revisão](../../Autoria_e_Revisao.md) (#78).

**Uso de inteligência artificial**

- ANTHROPIC. Claude (modelo Claude Opus 5.5). Disponível em: https://claude.ai. Acesso em: 08 dez. 2026. Usado para revisar as telas do protótipo, apontando o que faltava nelas e os pontos dos casos de uso ainda não desenhados no Figma. Questão: Apêndice II, Seção II.12 ([Apêndice II](../../../entrega/apendices/Apendice_II_Prompts_IA.md)).

A lista consolidada do projeto está em [Referências](../../../entrega/Referencias.md).

---

## 13. Histórico de revisões

| Versão | Data | Autora | Alteração |
|---|---|---|---|
| 1.0 | 08/12/2026 | Júlia de Souza Nascimento | Versão inicial (issue #96): PIhc-01 a PIhc-31, telas T-55 a T-63, campo Assunto na T-46 e conferência com o dicionário de dados |
| 1.1 | 08/12/2026 | Júlia de Souza Nascimento | Ajustes da revisão: T-64 (confirmação da meta) e T-24 na visão do gestor no PIhc-21; T-62 sem horário fixo; filtros da T-60 com os status Atendida e Negada; divergência 9; referências ao UC-27, UC-29 e UC-30 pela issue #95 |
| 1.2 | 08/12/2026 | Júlia de Souza Nascimento | Registro do uso de IA na revisão das telas (REF-101, Apêndice II, Seção II.12) |
