# UC-01 Manter colaboradores e estrutura

**Projeto:** Sistema Web de Feedback e Gestão de Competências
**Formato:** completo (Larman, cap. 6) · **Issue:** #91 · **Versão:** 1.1 · **Data:** 08/12/2026
**Responsável:** Júlia de Souza Nascimento · **Revisora:** Verônica Ribeiro Oliveira Palmeira
**Prioridade:** Must · **Área:** Organização e parâmetros · [Diagrama](../Diagrama_Casos_de_Uso.md#41-organização-e-parâmetros) · [Modelo e convenções](../Casos_de_Uso_Completos.md)

## Histórico de revisões

| Versão | Data | Descrição | Autora |
|---|---|---|---|
| 1.0 | 08/12/2026 | Versão inicial | Júlia de Souza Nascimento |
| 1.1 | 08/12/2026 | Ajustes da revisão: novo gestor direto dos subordinados no desligamento (extensão 1e); alcance do afastamento na UC01-D05 | Júlia de Souza Nascimento |

---

## 1. Escopo

Sistema Web de Feedback e Gestão de Competências.

## 2. Nível

Objetivo do usuário.

## 3. Ator principal

**RH ou Administrador**: quem mantém o cadastro da organização. A PO indicou "o RH. Ou alguém, algum administrador que desempenhe esse papel" (E01 §25). Os dois perfis podem manter os cadastros (RF-001, RF-003; diagrama, seção 2).

## 4. Interessados e interesses

| Interessado | Interesse |
|---|---|
| **RH e Administrador** | Cadastrar a organização uma vez e mantê-la atualizada sem retrabalho, à mão ou por planilha (UC-02; E01 §30). Representar a hierarquia real, com quantos níveis forem necessários, como professor → diretor → secretária (RF-001; E02 §1) |
| **Colaborador cadastrado** | Ter só os dados necessários coletados, sem dados sensíveis (RN-013). Receber o acesso com os perfis certos e nada além disso (RF-003). Não perder o histórico quando muda de cargo, de equipe ou de gestor (RF-048) |
| **Gestor** | Ver a sua equipe correta, porque a hierarquia define quem é o gestor direto e, com isso, quem vê os feedbacks de cada colaborador (RNF-001) |
| **Colaborador menor de 18 anos** (aprendiz) | Ser identificado no cadastro, para que os seus dados sejam tratados no seu melhor interesse e compartilhados só no estritamente necessário (RN-016; LGPD, art. 14) |
| **Organização contratante** | Ter um cadastro confiável, porque ele sustenta a visibilidade dos feedbacks (RNF-001), os ciclos de avaliação e a política de retenção, que conta o prazo a partir do desligamento (RN-011). Cumprir a LGPD: minimização dos dados (art. 6º, III) e trilha de auditoria (RNF-005) |

## 5. Pré-condições

1. O Ator está autenticado com perfil RH ou Administrador, com o segundo fator ativo (RF-003, RNF-006).
2. A organização está configurada na instalação (RN-010).

## 6. Garantia de sucesso (pós-condições)

1. O colaborador está gravado com matrícula e e-mail únicos, cargo, equipe, gestor direto e as datas exigidas, sem nenhum campo para dado sensível (RF-001, RN-013).
2. O colaborador tem pelo menos o perfil Colaborador, mais os perfis atribuídos pelo Ator (RF-003; modelo ER, M-01).
3. A hierarquia continua sem ciclos: ninguém é gestor de si mesmo, direta ou indiretamente (RF-001; modelo ER, M-02).
4. Se o colaborador tem menos de 18 anos, o Sistema o identifica como menor a partir da data de nascimento (RN-016; modelo ER, M-07).
5. O colaborador recebeu o convite de primeiro acesso no e-mail cadastrado (UC01-D02).
6. A operação está registrada na trilha de auditoria, com quem fez, quando e o que mudou (RNF-005).

## 7. Cenário de sucesso principal

O cenário descreve o caso mais comum: o RH cadastra um colaborador recém-admitido em uma equipe que já existe.

1. O Ator pede para cadastrar um colaborador.
2. O Sistema pede a matrícula, o nome, o e-mail, a data de nascimento, a data de admissão, o cargo, a equipe e os perfis de acesso, e informa para que cada dado é usado (RF-001, RF-003, RN-013).
3. O Ator informa os dados e escolhe o cargo e a equipe entre os ativos.
4. O Sistema sugere como gestor direto o gestor da equipe escolhida (UC01-D03).
5. O Ator confirma o gestor direto.
6. O Sistema confere os dados e apresenta um resumo do cadastro, com a posição do colaborador na hierarquia e os perfis que ele terá.
7. O Ator confirma o cadastro.
8. O Sistema grava o colaborador com a situação ativo e com o perfil Colaborador, além dos perfis escolhidos, e registra a criação na trilha de auditoria (RF-003, RNF-005).
9. O Sistema envia ao e-mail do colaborador o convite de primeiro acesso e confirma o cadastro ao Ator (UC01-D02).

## 8. Extensões

**\*a. A qualquer momento, o Ator prefere carregar vários colaboradores de uma planilha.**

1. Começa o UC-02 (ponto de extensão do diagrama).

**1a. O Ator quer cadastrar ou alterar um cargo.**

1. O Sistema pede o nome e a descrição das atribuições do cargo.
2. O Ator informa os dados.
3. O Sistema confere se o nome é único, grava o cargo como ativo e registra a operação na trilha de auditoria (RNF-005).
4. As competências fixas do cargo são definidas no UC-03. O caso de uso termina.

**1b. O Ator quer cadastrar ou alterar uma equipe.**

1. O Sistema pede o nome da equipe, o gestor responsável e, se houver, a equipe superior que a agrupa (RF-001).
2. O Ator informa os dados.
3. O Sistema confere que a equipe superior não forma ciclo e que o nome não se repete dentro da mesma equipe superior.
4. Se o gestor escolhido ainda não tem o perfil Gestor, o Sistema avisa que o perfil será concedido junto com a equipe (UC01-D03).
5. O Ator confirma, o Sistema grava a equipe e registra a operação na trilha de auditoria. O caso de uso termina.

**1c. O Ator quer desativar um cargo ou uma equipe.**

1. O Sistema informa quantos colaboradores ativos ainda estão no cargo ou na equipe.
2. Se houver colaboradores ativos, o Sistema não permite a desativação e pede que eles sejam transferidos antes. O caso de uso termina.
3. Se não houver, o Ator confirma, e o Sistema marca o cargo ou a equipe como inativo, sem apagar o registro, que continua no histórico (UC01-D01). O caso de uso termina.

**1d. O Ator quer alterar um colaborador já cadastrado.**

1. O Ator busca o colaborador pelo nome ou pela matrícula.
2. O Sistema apresenta os dados atuais.
3. O Ator altera os dados, como cargo, equipe, gestor direto ou perfis.
4. O cenário continua no passo 6. Se o gestor direto mudou, o resumo informa que o novo gestor passa a ver o histórico do colaborador e o anterior deixa de vê-lo, exceto o que ele mesmo emitiu (RNF-001; UC01-D04).

**1e. O colaborador se desliga da organização.**

1. O Ator busca o colaborador e informa a data de desligamento.
2. O Sistema informa que o colaborador perderá o acesso, que o histórico será mantido e que o prazo de retenção começa a contar nessa data (RN-011, RF-062).
3. Se o colaborador é gestor de uma equipe ativa, o Sistema pede um novo gestor para a equipe antes de continuar. Se ele é gestor direto de outros colaboradores, o Sistema lista esses subordinados e pede o novo gestor direto de cada um, sugerindo o novo gestor da equipe deles (UC01-D03). Sem isso, eles ficariam com um gestor direto desligado, e nenhum gestor ativo veria o seu histórico (RNF-001; UC01-D04).
4. O Ator confirma.
5. O Sistema grava a situação desligado, encerra as sessões ativas do colaborador e registra a operação na trilha de auditoria (RNF-005; UC01-D01). O caso de uso termina.

**1f. O colaborador fica temporariamente afastado.**

1. O Ator marca a situação afastado.
2. O Sistema mantém o cadastro e o histórico e, enquanto durar o afastamento, deixa de incluir o colaborador nos novos ciclos, tanto como avaliado quanto como avaliador (UC01-D05).
3. O caso de uso termina.

**3a. A matrícula ou o e-mail já pertencem a outro colaborador.**

1. O Sistema identifica o campo repetido e mostra a qual colaborador ele pertence (RNF-021).
2. O cenário volta ao passo 3.

**3b. O Ator procura um campo para um dado que o formulário não pede, como estado civil, religião ou condição de saúde.**

1. O formulário não tem esse campo, porque o cadastro coleta só o necessário à finalidade de feedback e desenvolvimento (RN-013, RN-014).
2. O cenário continua no passo 3.

**3c. A data de nascimento indica menos de 18 anos.**

1. O Sistema informa que o colaborador será identificado como menor, que os seus dados serão compartilhados só no estritamente necessário e que a condição muda sozinha quando ele completar 18 anos (RN-016; modelo ER, M-07).
2. O cenário continua no passo 4.

**3d. Uma data é inválida: data de nascimento futura, ou data de admissão posterior à data de desligamento.**

1. O Sistema identifica o campo com problema e sugere a correção (RNF-021).
2. O cenário volta ao passo 3.

**4a. A equipe escolhida não tem gestor, ou o colaborador deve responder a outra pessoa.**

1. O Ator escolhe o gestor direto entre os colaboradores ativos.
2. O cenário continua no passo 6.

**4b. O colaborador cadastrado está no topo da hierarquia.**

1. O Ator deixa o gestor direto em branco.
2. O cenário continua no passo 6.

**6a. O gestor escolhido criaria um ciclo na hierarquia: por exemplo, o colaborador seria gestor do seu próprio gestor.**

1. O Sistema informa o ciclo encontrado e não permite gravar (RF-001).
2. O cenário volta ao passo 5.

**6b. O Ator atribuiu o perfil RH ou Administrador.**

1. O Sistema informa que o colaborador terá de ativar o segundo fator no primeiro acesso (RNF-006).
2. O cenário continua no passo 7.

**7a. O Ator não confirma o cadastro.**

1. O Sistema não grava nada.
2. O cenário volta ao passo 3.

**9a. O envio do convite por e-mail falha.**

1. O Sistema mantém o cadastro, informa a falha ao Ator e permite reenviar o convite.
2. O caso de uso termina.

## 9. Requisitos especiais

| Requisito | Como se aplica a este caso de uso |
|---|---|
| Autenticação forte | O Ator usa dois fatores, porque RH e Administrador alteram dados de toda a organização (RNF-006) |
| Minimização de dados | O formulário não tem campos para dados sensíveis nem critérios discriminatórios (RN-013, RN-014; LGPD, arts. 6º, III, e 11) |
| Auditoria | Criação, alteração, desligamento e mudança de perfil vão para a trilha de auditoria (RNF-005) |
| Proteção contra erro | Os campos são validados com mensagem clara e há confirmação antes de gravar e de desligar (RNF-015, RNF-021) |
| Parametrização | Cargos e equipes são cadastrados pela própria organização, sem alteração de código (RNF-026) |
| Idioma, acessibilidade e responsividade | Português do Brasil (RNF-016). ABNT NBR 17225:2025 e WCAG 2.2 A e AA (RNF-017 a RNF-023). Uso em computador e celular (RNF-027) |

## 10. Lista de variações de tecnologia e dados

1. **Entrada do cadastro:** manual, por este caso de uso, ou por planilha CSV, pelo UC-02 (RF-002).
2. **Objeto cadastrado:** colaborador, cargo ou equipe.
3. **Situação do colaborador:** ativo, afastado ou desligado. A situação anonimizado só é atribuída pela política de retenção (UC-30) ou por pedido do titular (UC-25), nunca por este caso de uso.
4. **Perfis:** Colaborador (sempre), Gestor, RH, Administrador, Diretoria e Encarregado, acumuláveis (RF-003).
5. **Convite de primeiro acesso:** por e-mail (DS-10).
6. **Uso por navegador** em computador ou celular (RNF-030, DS-07).

## 11. Frequência de ocorrência

Concentrada na implantação, quando toda a organização é cadastrada de uma vez, de preferência pelo UC-02. Depois, ocorre a cada admissão, desligamento, mudança de cargo ou de equipe. O cenário de referência é de 500 colaboradores (DS-01), e a rede da E02 tem 330 pessoas (E02 §1). Com rotatividade normal, são poucos cadastros por semana.

## 12. Decisões de especificação

| # | Questão | Decisão | Justificativa |
|---|---|---|---|
| UC01-D01 | Um colaborador, cargo ou equipe pode ser excluído? | Não. O colaborador é desligado e o cargo ou a equipe são desativados. O registro continua, com a situação ou o indicador correspondente | O histórico de feedbacks é registro oficial e não pode ser apagado (RN-003). A política de retenção conta o prazo a partir do desligamento (RN-011), e a eliminação ou anonimização só acontece no UC-30 ou a pedido do titular (UC-25) |
| UC01-D02 | Como o colaborador recebe o primeiro acesso? | Por um convite enviado ao e-mail cadastrado, com um endereço de uso único para definir a senha. O Ator nunca vê nem define a senha | A senha é guardada só como resumo criptográfico (dicionário de dados, `Colaborador.senha_hash`; RNF-004). Se o Ator definisse a senha, ele poderia acessar a conta de outra pessoa. O canal segue a DS-10 |
| UC01-D03 | Como o perfil Gestor e o gestor direto se relacionam com a equipe? | Quem é definido como gestor de uma equipe recebe o perfil Gestor. Ao cadastrar um colaborador, o Sistema sugere como gestor direto o gestor da equipe, e o Ator pode trocar | O dicionário de dados exige que `Equipe.gestor_id` tenha o perfil `GESTOR`. A sugestão evita digitar de novo um dado já conhecido (RNF-021), e a troca atende hierarquias em que o colaborador responde a outra pessoa, como a secretária da E02 (E02 §1) |
| UC01-D04 | Quem vê o histórico do colaborador quando o gestor direto muda? | O gestor direto atual. O gestor anterior deixa de ver o histórico, exceto o conteúdo que ele mesmo emitiu | RNF-001 dá acesso ao "gestor direto do colaborador" e ao emissor "apenas o conteúdo que ele escreveu". Manter o acesso do gestor anterior ampliaria o público sem finalidade (LGPD, art. 6º, I e III) |
| UC01-D05 | O que muda para o colaborador afastado? | Ele mantém o acesso e o histórico, mas, enquanto estiver afastado, não é incluído nos ciclos planejados a partir de então: nem como avaliado (`AvaliadoCiclo`) nem como avaliador (`ConviteAvaliacao`) | A situação `AFASTADO` existe no modelo (`SituacaoColaborador`) sem regra de uso. Convidar quem está afastado geraria pendências que ele não pode cumprir e lembretes indevidos (UC-31). O acesso continua porque o vínculo continua |

## 13. Rastreabilidade

| Tipo | Itens |
|---|---|
| Requisitos funcionais | RF-001, RF-003 (do diagrama); RF-002, RF-048, RF-062 (relacionados) |
| Requisitos não funcionais | RNF-001, RNF-004, RNF-005, RNF-006, RNF-015, RNF-016, RNF-017 a RNF-023, RNF-026, RNF-027, RNF-030 |
| Regras de negócio | RN-003, RN-010, RN-011, RN-013, RN-014, RN-016 |
| Entidades do modelo ER | `Colaborador`, `PerfilColaborador`, `Cargo`, `Equipe`, `AvaliadoCiclo`, `ConviteAvaliacao`, `RegistroAuditoria` |
| Casos de uso relacionados | UC-02 (importação, extensão), UC-03 (competências do cargo), UC-25 (direitos do titular), UC-30 (política de retenção) |
| Decisões aplicadas | DS-01, DS-07, DS-10 (especificação suplementar); M-01, M-02, M-07 (modelo ER) |
| Fontes | [Entrevista 01](../../../elicitacao/entrevistas/Entrevista01_Adriana.md), §25 e §30; [Entrevista 02](../../../elicitacao/entrevistas/Entrevista02_Eliene.md), §1; [Dicionário de dados](../../../especificacao/Dicionario_de_Dados.md), seção 3.1 |
