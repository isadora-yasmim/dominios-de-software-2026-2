# UC-06 Registrar fato observado

**Projeto:** Sistema Web de Feedback e Gestão de Competências
**Formato:** completo (Larman, cap. 6) · **Issue:** #92 · **Versão:** 1.0 · **Data:** 08/12/2026
**Responsável:** Júlia de Souza Nascimento · **Revisor:** Davi Augusto Ferreira de Carvalho
**Prioridade:** Must · **Área:** Feedback do dia a dia · [Diagrama](../Diagrama_Casos_de_Uso.md#42-feedback-do-dia-a-dia) · [Modelo e convenções](../Casos_de_Uso_Completos.md)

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

**Colaborador, no papel de emissor**: quem observa um fato e quer guardá-lo para dar um feedback depois. Na maioria dos casos é o gestor, sobre alguém da sua equipe (RF-011; diagrama, seção 2). O Gestor herda este caso de uso e pode registrar o fato como relato de colega (UC-07).

## 4. Interessados e interesses

| Interessado | Interesse |
|---|---|
| **Emissor** | Anotar o fato no momento em que acontece, sem esquecer: "eu coleto fatos, registro os fatos, e depois eu posso linkar" (E01 §1). Substituir o "caderninho" usado hoje "pra não esquecer de chamar alguém pra conversar" (E02 §2). Registrar rápido, com poucos campos |
| **Colaborador observado** | Receber depois um feedback baseado em fatos e comportamentos observados, e não em opinião ou personalidade (RN-001; E01 §2). Não ter uma anotação que ainda não virou feedback exposta a outras pessoas (RF-011) |
| **Gestor direto do observado e RH** | Contar com feedbacks fundamentados, porque o fato é campo obrigatório de todo feedback (RN-002) |
| **Organização contratante** | Cumprir a LGPD: o texto livre não pode trazer dados sensíveis, de saúde ou de terceiros (RF-018, RN-013; LGPD, arts. 6º, III, e 11) |

## 5. Pré-condições

1. O Emissor está autenticado (RF-003).
2. O colaborador ou a equipe observados estão cadastrados e ativos (UC-01).

## 6. Garantia de sucesso (pós-condições)

1. O fato está gravado com autor, observado (colaborador ou equipe), data de ocorrência e descrição (RF-011; dicionário de dados, `Fato`).
2. O fato é visível só para quem o registrou, até ser vinculado a um feedback (RF-011).
3. O fato aparece para o Emissor como disponível ao registrar um feedback para o observado (UC-08, passo 4).
4. O registro está na trilha de auditoria (RNF-005).

## 7. Cenário de sucesso principal

O cenário descreve o caso mais comum: o gestor anota um fato sobre um colaborador da sua equipe.

1. O Emissor pede para registrar um fato.
2. O Sistema pede o colaborador observado, a data em que o fato ocorreu e a descrição, e orienta a descrever o que foi visto ou o resultado obtido, sem opinião, traços de personalidade, dados sensíveis, informações de saúde ou dados de terceiros, com um exemplo (RN-001, RF-018).
3. O Emissor informa o observado, a data e a descrição, por exemplo "Entregou o relatório mensal dois dias depois do prazo combinado na reunião de 3/11".
4. O Sistema grava o fato, informa que só o Emissor o vê até vinculá-lo a um feedback e registra a operação na trilha de auditoria (RF-011, RNF-005).
5. O Sistema oferece duas opções: registrar outro fato ou registrar um feedback com este fato agora.
6. O Emissor escolhe terminar. O fato fica guardado para um feedback futuro.

## 8. Extensões

**\*a. O Emissor quer alterar ou excluir um fato que ainda não foi vinculado a nenhum feedback.**

1. O Emissor escolhe o fato na sua lista de fatos registrados.
2. O Emissor altera a data ou a descrição, ou pede a exclusão.
3. O Sistema grava a alteração ou exclui o fato e registra a operação na trilha de auditoria (UC06-D01).
4. O caso de uso termina.

**\*b. O Emissor quer alterar ou excluir um fato já vinculado a um feedback.**

1. O Sistema informa que o fato faz parte de um feedback, que é registro oficial e não pode ser alterado nem excluído (RN-003; UC06-D01).
2. O caso de uso termina. Para corrigir o feedback, o Emissor usa a edição com versões (UC-08, extensão 12c).

**1a. O fato foi relatado ao Gestor por outro colaborador.**

1. Começa o UC-07 (ponto de extensão do diagrama).

**3a. O fato é sobre a equipe como um todo, e não sobre uma pessoa.**

1. O Emissor escolhe a equipe observada no lugar de um colaborador.
2. O Sistema grava o fato como fato da equipe, que só pode embasar um feedback para essa equipe (UC08-D02; dicionário de dados, `Fato.observado_equipe_id`).
3. O cenário continua no passo 4.

**3b. A data informada é posterior à data atual.**

1. O Sistema informa que um fato observado não pode ter data futura e sugere a correção (RNF-021).
2. O cenário volta ao passo 3.

**3c. O Emissor escolhe a si mesmo como observado.**

1. O Sistema informa que o fato registra o que o Emissor observou de outra pessoa ou equipe, e que a autoavaliação é feita nos ciclos de avaliação (UC-14; UC06-D02).
2. O cenário volta ao passo 3.

**3d. A descrição está vazia.**

1. O Sistema identifica o campo e pede a descrição (RNF-021).
2. O cenário volta ao passo 3.

**5a. O Emissor quer dar o feedback agora.**

1. Começa o UC-08, com o observado como receptor e o fato já escolhido (UC-08, passo 5).

## 9. Requisitos especiais

| Requisito | Como se aplica a este caso de uso |
|---|---|
| Privacidade do fato | Até o vínculo com um feedback, só o autor vê o fato. Nem o observado, nem o gestor dele, nem o RH (RF-011) |
| Rapidez de registro | Três campos, numa única tela, para anotar o fato no momento em que acontece (RNF-013, por analogia ao feedback informal; E02 §2) |
| Orientação sobre texto livre | Orientação de RN-001 e RF-018 junto ao campo de descrição |
| Segurança e auditoria | Descrição criptografada em trânsito e em repouso (RNF-004). Criação, alteração e exclusão na trilha de auditoria (RNF-005) |
| Idioma, acessibilidade e responsividade | Português do Brasil (RNF-016). ABNT NBR 17225:2025 e WCAG 2.2 A e AA (RNF-017 a RNF-023). Uso em computador e celular, inclusive para anotar fora da mesa de trabalho (RNF-027) |

## 10. Lista de variações de tecnologia e dados

1. **Observado:** um colaborador ou uma equipe (UC08-D02).
2. **Origem:** observação do próprio Emissor ou relato de um colega, pelo UC-07 (RF-012).
3. **Destino:** guardado para um feedback futuro ou usado imediatamente no UC-08.
4. **Uso por navegador** em computador ou celular (RNF-030, DS-07).

## 11. Frequência de ocorrência

Alta: é a anotação do dia a dia do gestor. Ocorre sempre que ele observa algo a corrigir ou a reconhecer, várias vezes por semana numa equipe ativa (E01 §1; E02 §2). Cada feedback tem pelo menos um fato (RN-002), então há pelo menos tantos fatos quanto feedbacks.

## 12. Decisões de especificação

| # | Questão | Decisão | Justificativa |
|---|---|---|---|
| UC06-D01 | O autor pode alterar ou excluir um fato? | Pode, enquanto o fato não estiver vinculado a um feedback. Depois do vínculo, não | Antes do vínculo, o fato é uma anotação privada do autor (RF-011), como o caderninho da E02 (E02 §2), e pode ter sido registrado com erro. Depois do vínculo, ele fundamenta um feedback, que é registro oficial e não pode ser apagado (RN-003; E01 §20) |
| UC06-D02 | O Emissor pode registrar um fato sobre si mesmo? | Não | O fato fundamenta um feedback de uma pessoa para outra (RF-011; E01 §1: "o feedback é uma pessoa que fornece informações para uma outra pessoa"). A reflexão sobre o próprio desempenho tem lugar na autoavaliação dos ciclos (RF-024, UC-14) |

## 13. Rastreabilidade

| Tipo | Itens |
|---|---|
| Requisitos funcionais | RF-011, RF-018 (do diagrama); RF-012, RF-024 (relacionados) |
| Requisitos não funcionais | RNF-004, RNF-005, RNF-013, RNF-016, RNF-017 a RNF-023, RNF-027, RNF-030 |
| Regras de negócio | RN-001, RN-002, RN-003, RN-013 |
| Entidades do modelo ER | `Fato`, `Colaborador`, `Equipe`, `FeedbackFato`, `RegistroAuditoria` |
| Casos de uso relacionados | UC-07 (relato de colega, extensão), UC-08 (feedback que usa o fato), UC-14 (autoavaliação) |
| Decisões aplicadas | DS-07 (especificação suplementar); UC08-D02 |
| Fontes | [Entrevista 01](../../../elicitacao/entrevistas/Entrevista01_Adriana.md), §1, §2 e §20; [Entrevista 02](../../../elicitacao/entrevistas/Entrevista02_Eliene.md), §2; [Processo AS-IS e dores](../../../elicitacao/bpmn/Processo_AS-IS_e_Dores.md) |
