# UC-12 Avaliar sessão de feedback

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

**Colaborador**, em um de dois papéis depois da sessão: o **emissor**, que avalia a postura do receptor, e o **receptor**, que avalia se o feedback agregou valor (RF-034). Cada um faz a sua parte, de forma independente.

## 4. Interessados e interesses

| Interessado | Interesse |
|---|---|
| **Emissor** | Registrar como o receptor recebeu o feedback, "se foi uma postura colaborativa, se foi uma postura reativa" (E01 §13), para preparar as próximas conversas |
| **Receptor** | Dizer se o feedback "realmente agregou valor, eu consegui me desenvolver melhor" (E01 §13). Ter acesso ao que o emissor registrou sobre a sua postura, porque é um dado sobre ele (LGPD, arts. 6º, VI, e 18, II) |
| **RH** | Saber se o processo funciona: a avaliação serve "para a gente poder verificar se o processo de feedback está rodando, né? De forma adequada" (E01 §13). Ver os resultados agregados nos painéis (UC-23) |
| **Gestor direto do receptor** | Acompanhar como a sua equipe recebe e dá feedback (RNF-001) |
| **Organização contratante** | Usar a avaliação para melhorar o processo, e não para punir: a postura registrada não decide nada sobre o colaborador (RN-007, RN-008) |

## 5. Pré-condições

1. O Ator está autenticado (RF-003).
2. A sessão foi marcada como realizada e tem um feedback vinculado (UC-11, extensão 9b; UC12-D01).
3. O Ator é o emissor ou o receptor desse feedback.

## 6. Garantia de sucesso (pós-condições)

1. Se o Ator é o emissor, a postura do receptor está gravada no feedback: colaborativa ou reativa (RF-034; `Feedback.postura_receptor`).
2. Se o Ator é o receptor, a avaliação de que o feedback agregou valor, ou não, está gravada no feedback (RF-034; `Feedback.agregou_valor`).
3. As duas avaliações são vistas pelo público mínimo do feedback, inclusive pelo outro participante (RNF-001; UC12-D02).
4. O registro está na trilha de auditoria (RNF-005).

## 7. Cenário de sucesso principal

O cenário descreve o caso mais comum: o receptor avalia a sessão em que recebeu um feedback construtivo. A parte do emissor está na extensão 2a.

1. O Sistema convida o Ator a avaliar a sessão realizada, com um aviso dentro do sistema (UC-11, extensão 9b).
2. O Ator, no papel de receptor, abre a avaliação.
3. O Sistema apresenta o feedback discutido e a pergunta: o feedback agregou valor para o seu desenvolvimento? Informa que a resposta é opcional, que será vista pelo emissor, pelo seu gestor direto e pelo RH, e que serve para melhorar o processo de feedback (RF-034; UC12-D02, UC12-D03).
4. O Ator responde que o feedback agregou valor.
5. O Sistema pede a confirmação, lembrando que a resposta não poderá ser alterada depois (RNF-015; UC12-D04).
6. O Ator confirma.
7. O Sistema grava a avaliação e registra a operação na trilha de auditoria (RNF-005).
8. O Sistema agradece e mostra a sessão como avaliada pelo Ator.

## 8. Extensões

**\*a. O Ator não quer avaliar a sessão.**

1. O Ator ignora o convite ou o dispensa.
2. O Sistema não cobra a avaliação de novo nem a exige para nenhuma outra ação (UC12-D03).
3. O caso de uso termina.

**2a. O Ator é o emissor.**

1. O Sistema apresenta o feedback discutido e a pergunta: qual foi a postura do receptor na sessão, colaborativa ou reativa? Informa que a resposta é opcional e será vista pelo receptor, pelo gestor direto dele e pelo RH (RF-034; UC12-D02).
2. O Ator escolhe a postura.
3. O cenário continua no passo 5.

**3a. O feedback discutido é para uma equipe.**

1. O Sistema informa que a avaliação da sessão vale só para feedback individual nesta versão (UC12-D05).
2. O caso de uso termina.

**3b. O Ator já avaliou esta sessão.**

1. O Sistema mostra a avaliação já registrada, sem permitir alterá-la (UC12-D04).
2. O caso de uso termina.

**4a. O Ator, no papel de receptor, responde que o feedback não agregou valor.**

1. O Sistema grava a resposta e oferece registrar uma réplica sobre o feedback (UC-10).
2. O cenário continua no passo 5.

**6a. O Ator não confirma.**

1. O Sistema não grava a avaliação.
2. O cenário volta ao passo 4.

## 9. Requisitos especiais

| Requisito | Como se aplica a este caso de uso |
|---|---|
| Opcional e sem consequência | A avaliação não é obrigatória e não decide nada sobre o colaborador. Os números servem para avaliar o processo de feedback (RN-007, RN-008) |
| Transparência | Cada avaliação é vista pelo público mínimo do feedback, inclusive pela pessoa avaliada (RNF-001; UC12-D02) |
| Agregação nos painéis | No painel da organização, as avaliações aparecem agregadas, com o período e o número de respostas (RNF-007; UC-23) |
| Auditoria | Registro na trilha de auditoria (RNF-005) |
| Idioma, acessibilidade e responsividade | Português do Brasil (RNF-016). ABNT NBR 17225:2025 e WCAG 2.2 A e AA (RNF-017 a RNF-023). Uso em computador e celular (RNF-027) |

## 10. Lista de variações de tecnologia e dados

1. **Papel do Ator:** emissor, que avalia a postura do receptor (colaborativa ou reativa), ou receptor, que avalia se o feedback agregou valor (sim ou não) (RF-034).
2. **Convite:** aviso dentro do sistema quando a sessão é marcada como realizada (DS-10).
3. **Uso por navegador** em computador ou celular (RNF-030, DS-07).

## 11. Frequência de ocorrência

Até duas avaliações por sessão realizada, uma do emissor e uma do receptor. Acompanha a frequência do UC-11, que é menor que a dos feedbacks, porque nem todo feedback tem sessão agendada no sistema.

## 12. Decisões de especificação

| # | Questão | Decisão | Justificativa |
|---|---|---|---|
| UC12-D01 | Uma sessão sem feedback vinculado pode ser avaliada? | Não | O RF-034 avalia a postura do receptor e o valor de um feedback. Os dois atributos ficam no `Feedback` (`postura_receptor`, `agregou_valor`), e uma sessão sem feedback não tem onde gravá-los nem o que avaliar |
| UC12-D02 | O receptor vê a postura que o emissor registrou sobre ele? E o emissor vê se o feedback agregou valor? | Sim, os dois. As avaliações seguem o público mínimo do feedback | A postura é dado pessoal do receptor (dicionário de dados), e o titular tem direito de acesso e de saber como os seus dados são tratados (LGPD, arts. 6º, VI, e 18, II). Para o emissor, saber se agregou valor é a devolutiva que ajuda a melhorar o próprio feedback, objetivo da avaliação segundo a PO (E01 §13) |
| UC12-D03 | A avaliação é obrigatória? | Não. É convidada uma vez, sem cobrança e sem bloquear outra ação | O RF-034 diz "permitir". Exigir a resposta geraria respostas apressadas, o que tira o valor do indicador do processo que a PO quer acompanhar (E01 §13) |
| UC12-D04 | A avaliação pode ser alterada depois de gravada? | Não | Se a postura registrada pudesse mudar depois que o receptor a viu, a avaliação viraria negociação entre os dois. Uma resposta fixa mantém o indicador do processo confiável |
| UC12-D05 | Como avaliar a sessão de um feedback para equipe? | Nesta versão, a avaliação da sessão vale só para feedback individual. **Impacto no ECBD (#99):** para permitir em feedback para equipe, `agregou_valor` precisaria ficar por membro, por exemplo em `MembroFeedbackEquipe` | O modelo guarda um único `agregou_valor` por feedback, e numa equipe cada membro pode ter uma opinião diferente. Gravar só a de um membro distorceria o indicador. A mudança fica registrada para a modelagem da 2ª etapa |

## 13. Rastreabilidade

| Tipo | Itens |
|---|---|
| Requisitos funcionais | RF-034 (do diagrama); RF-020, RF-037 (relacionados) |
| Requisitos não funcionais | RNF-001, RNF-005, RNF-007, RNF-015, RNF-016, RNF-017 a RNF-023, RNF-027, RNF-030 |
| Regras de negócio | RN-007, RN-008 |
| Entidades do modelo ER | `Feedback` (`postura_receptor`, `agregou_valor`), `SessaoFeedback`, `MembroFeedbackEquipe`, `Notificacao`, `RegistroAuditoria` |
| Casos de uso relacionados | UC-10 (réplica), UC-11 (sessão realizada), UC-23 (painéis da organização) |
| Decisões aplicadas | DS-07, DS-10 (especificação suplementar); M-09 (modelo ER) |
| Fontes | [Entrevista 01](../../../elicitacao/entrevistas/Entrevista01_Adriana.md), §13; [Pesquisa documental](../../../elicitacao/pesquisa-documental/Pesquisa_Documental.md) (LGPD, arts. 6º e 18) |
