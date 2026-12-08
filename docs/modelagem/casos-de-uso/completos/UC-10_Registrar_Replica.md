# UC-10 Registrar réplica

**Projeto:** Sistema Web de Feedback e Gestão de Competências
**Formato:** completo (Larman, cap. 6) · **Issue:** #92 · **Versão:** 1.0 · **Data:** 08/12/2026
**Responsável:** Júlia de Souza Nascimento · **Revisor:** Davi Augusto Ferreira de Carvalho
**Prioridade:** Should · **Área:** Feedback do dia a dia · [Diagrama](../Diagrama_Casos_de_Uso.md#42-feedback-do-dia-a-dia) · [Modelo e convenções](../Casos_de_Uso_Completos.md)

## Histórico de revisões

| Versão | Data | Descrição | Autora |
|---|---|---|---|
| 1.0 | 08/12/2026 | Versão inicial | Júlia de Souza Nascimento |

---

## 1. Escopo

Sistema Web de Feedback e Gestão de Competências.

## 2. Nível

Objetivo do usuário.

## 3. Ator principal

**Colaborador, no papel de receptor**: quem recebeu um feedback e quer registrar a sua manifestação sobre ele (RF-020). Num feedback para equipe, cada membro da equipe na data do feedback é receptor (M-09).

## 4. Interessados e interesses

| Interessado | Interesse |
|---|---|
| **Receptor** | Registrar a sua versão, um esclarecimento ou um contexto que o emissor não conhecia, sem alterar o que o emissor escreveu (RF-020). Exercer o direito de se manifestar sobre um dado que trata dele (LGPD, arts. 6º, V, e 18, III) |
| **Emissor** | Saber que houve réplica, para retomar a conversa se for preciso. Ter o seu texto preservado, porque o feedback é registro oficial (RN-003) |
| **Gestor direto do receptor e RH** | Ver o feedback e a réplica juntos, para entender as duas visões antes de decidir um plano de ação ou um novo feedback (RNF-001) |
| **Organização contratante** | Evitar que a discordância vire "bateção de boca" (E02 §2): a réplica dá um lugar registrado e respeitoso para o receptor discordar. Manter a trilha de auditoria (RNF-005) |

## 5. Pré-condições

1. O Receptor está autenticado (RF-003).
2. O feedback foi enviado e o Receptor é o seu receptor ou membro da equipe receptora na data do feedback (UC-08; M-09).

## 6. Garantia de sucesso (pós-condições)

1. A réplica está gravada, ligada ao feedback, com o autor, a data e hora e o texto (RF-020; dicionário de dados, `Replica`).
2. O conteúdo do feedback e as suas versões não mudaram (RF-020, RN-003).
3. A réplica é visível ao mesmo público do feedback: receptor, emissor, gestor direto do receptor e RH (RNF-001; UC10-D01).
4. O emissor foi avisado dentro do sistema, sem que a sua identidade fosse revelada ao Receptor quando o feedback é confidencial (UC10-D02).
5. O registro está na trilha de auditoria (RNF-005).

## 7. Cenário de sucesso principal

O cenário descreve o caso mais comum: o colaborador recebe um feedback construtivo e registra um esclarecimento.

1. O Receptor abre um feedback recebido no seu histórico (UC-22).
2. O Sistema apresenta o feedback na versão vigente, com os fatos vinculados e as réplicas já registradas, e oferece registrar uma réplica.
3. O Receptor pede para registrar uma réplica.
4. O Sistema informa que a réplica não altera o texto do emissor, que será vista pelo mesmo público do feedback e que não poderá ser apagada, e orienta a descrever fatos, sem dados sensíveis, de saúde ou de terceiros (RF-018, RF-020).
5. O Receptor escreve a réplica.
6. O Sistema salva o texto como rascunho enquanto o Receptor escreve (RNF-012).
7. O Receptor pede para enviar a réplica.
8. O Sistema pede a confirmação, lembrando quem poderá ler a réplica (RNF-015).
9. O Receptor confirma.
10. O Sistema grava a réplica, registra a operação na trilha de auditoria e avisa o emissor de que há uma réplica (RNF-005; UC10-D02).
11. O Sistema mostra o feedback com a nova réplica, abaixo do texto do emissor.

## 8. Extensões

**\*a. A qualquer momento, o Receptor interrompe a escrita ou a sessão expira.**

1. O Sistema mantém o rascunho (RNF-012). A sessão expira após 1 h sem atividade (RNF-006, DS-05).
2. Quando o Receptor volta, o cenário continua no passo 5.

**2a. O feedback foi editado pelo emissor depois de recebido.**

1. O Sistema indica que o feedback foi editado e permite ver as versões anteriores (UC08-D03).
2. O cenário continua no passo 3. A réplica registra a versão vigente na data em que foi escrita (UC10-D03).

**2b. O Receptor já registrou uma réplica e quer complementá-la ou corrigi-la.**

1. O Sistema informa que uma réplica enviada não é editada nem excluída e que o complemento é registrado como nova réplica (UC10-D04).
2. O cenário continua no passo 3.

**5a. O texto da réplica está vazio.**

1. O Sistema identifica o campo e pede o texto (RNF-021).
2. O cenário volta ao passo 5.

**8a. O texto tem termo da lista de termos ofensivos ou discriminatórios (Could).**

1. O Sistema destaca o trecho e sugere a revisão, sem bloquear o envio (RNF-024, DS-13).
2. O Receptor revisa, e o cenário volta ao passo 5, **ou** mantém o texto, e o cenário continua no passo 9.

**9a. O Receptor não confirma.**

1. O Sistema mantém o rascunho.
2. O cenário volta ao passo 5.

**10a. O Sistema não consegue gravar a réplica.**

1. O Sistema informa que a réplica não foi enviada e mantém o rascunho.
2. O cenário volta ao passo 7.

**11a. O Receptor discorda do feedback e quer conversar com o emissor.**

1. O Receptor pede ao emissor uma sessão de feedback, se o feedback for identificado. O agendamento é feito pelo emissor no UC-11.
2. O caso de uso termina.

## 9. Requisitos especiais

| Requisito | Como se aplica a este caso de uso |
|---|---|
| Integridade do feedback | A réplica nunca altera o conteúdo nem as versões do feedback (RF-020, RN-003) |
| Visibilidade | A réplica segue o público do feedback, sem ampliá-lo (RNF-001, RNF-002) |
| Confidencialidade do emissor | No feedback confidencial, o aviso ao emissor é entregue sem expor ao Receptor quem ele é (RNF-003; UC10-D02) |
| Rascunho automático | Nada do que foi escrito se perde com queda de conexão ou sessão expirada (RNF-012) |
| Segurança e auditoria | Texto criptografado em trânsito e em repouso (RNF-004). Registro na trilha de auditoria (RNF-005) |
| Idioma, acessibilidade e responsividade | Português do Brasil (RNF-016). ABNT NBR 17225:2025 e WCAG 2.2 A e AA (RNF-017 a RNF-023). Uso em computador e celular (RNF-027) |

## 10. Lista de variações de tecnologia e dados

1. **Feedback replicado:** individual ou para equipe. No feedback para equipe, cada membro registra a sua réplica (M-09).
2. **Modo de identificação do feedback:** identificado ou confidencial. O fluxo do Receptor é o mesmo; muda só a entrega do aviso ao emissor (UC10-D02).
3. **Quantidade:** uma ou mais réplicas por feedback, em ordem cronológica (UC10-D04).
4. **Uso por navegador** em computador ou celular (RNF-030, DS-07).

## 11. Frequência de ocorrência

Baixa. A réplica é uma minoria dos feedbacks recebidos: na E02, "de um modo geral todo mundo reconhece que precisa melhorar" (E02 §4), e a discordância aparece quando "a pessoa que está recebendo fica querendo se justificar, ou não concorda" (E02 §2).

## 12. Decisões de especificação

| # | Questão | Decisão | Justificativa |
|---|---|---|---|
| UC10-D01 | Quem vê a réplica? | O mesmo público do feedback: receptor, emissor, gestor direto do receptor e RH. Se o emissor ampliou a visibilidade do feedback, a réplica acompanha | A réplica só tem sentido ao lado do feedback que ela comenta. Um público diferente deixaria alguém lendo o feedback sem a manifestação do receptor, ou o contrário (RNF-001, RNF-002) |
| UC10-D02 | O emissor é avisado da réplica? E no feedback confidencial? | Sim, por aviso dentro do sistema. No feedback confidencial, o Sistema localiza o emissor pelo vínculo confidencial, e o aviso não aparece para o Receptor nem revela o emissor | Sem aviso, o emissor não saberia que há uma manifestação a considerar. O vínculo confidencial é guardado separado e acessado de forma restrita (RNF-003; modelo ER, seção 10), e a consulta para entregar o aviso vai para a trilha de auditoria (RNF-005) |
| UC10-D03 | A réplica fica ligada a uma versão do feedback? | A réplica guarda a data e hora, e a versão vigente naquele momento é deduzida pela data das versões. Não é preciso um campo novo no modelo | O feedback editado mostra que foi editado e mantém as versões (RN-003, UC08-D03). Comparar a data da réplica com a data de cada versão (`VersaoFeedback.criada_em`) mostra a que texto o receptor respondeu |
| UC10-D04 | A réplica pode ser editada ou excluída? | Não. Um complemento é uma nova réplica | O feedback é registro oficial e não pode ser apagado (RN-003). Se a réplica pudesse mudar, o emissor e o RH poderiam ter lido uma manifestação que deixou de existir |

## 13. Rastreabilidade

| Tipo | Itens |
|---|---|
| Requisitos funcionais | RF-020 (do diagrama); RF-018, RF-048 (relacionados) |
| Requisitos não funcionais | RNF-001, RNF-002, RNF-003, RNF-004, RNF-005, RNF-006, RNF-012, RNF-015, RNF-016, RNF-017 a RNF-023, RNF-021, RNF-024, RNF-027, RNF-030 |
| Regras de negócio | RN-003, RN-004 |
| Entidades do modelo ER | `Replica`, `Feedback`, `VersaoFeedback`, `MembroFeedbackEquipe`, `VinculoConfidencial`, `Notificacao`, `RegistroAuditoria` |
| Casos de uso relacionados | UC-08 (feedback replicado), UC-11 (sessão de feedback), UC-22 (histórico do receptor) |
| Decisões aplicadas | DS-05, DS-07, DS-13 (especificação suplementar); M-03, M-09 (modelo ER); UC08-D03 |
| Fontes | [Entrevista 02](../../../elicitacao/entrevistas/Entrevista02_Eliene.md), §2 e §4; [Pesquisa documental](../../../elicitacao/pesquisa-documental/Pesquisa_Documental.md) (LGPD, arts. 6º, V, e 18, III) |
