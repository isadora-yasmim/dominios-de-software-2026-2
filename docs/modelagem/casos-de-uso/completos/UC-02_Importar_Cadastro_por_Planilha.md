# UC-02 Importar cadastro por planilha

**Projeto:** Sistema Web de Feedback e Gestão de Competências
**Formato:** completo (Larman, cap. 6) · **Issue:** #91 · **Versão:** 1.1 · **Data:** 08/12/2026
**Responsável:** Júlia de Souza Nascimento · **Revisora:** Verônica Ribeiro Oliveira Palmeira
**Prioridade:** Should · **Área:** Organização e parâmetros · [Diagrama](../Diagrama_Casos_de_Uso.md#41-organização-e-parâmetros) · [Modelo e convenções](../Casos_de_Uso_Completos.md)

## Histórico de revisões

| Versão | Data | Descrição | Autora |
|---|---|---|---|
| 1.0 | 08/12/2026 | Versão inicial | Júlia de Souza Nascimento |
| 1.1 | 08/12/2026 | Ajustes da revisão: matrícula repetida no arquivo (extensão 4c); extensão 4g retirada, com os perfis explicados na UC02-D03 | Júlia de Souza Nascimento |

---

## 1. Escopo

Sistema Web de Feedback e Gestão de Competências.

## 2. Nível

Objetivo do usuário. Estende o UC-01: é uma forma opcional de fazer o mesmo cadastro (diagrama, seção 5).

## 3. Ator principal

**RH ou Administrador**, o mesmo ator do UC-01. A importação substitui a integração com sistemas de RH, que ficou fora desta versão: "se você puder importar, ótimo, mas, se não, você vai cadastrar manualmente" (E01 §30; RF-004 e RNF-025, Won't).

## 4. Interessados e interesses

| Interessado | Interesse |
|---|---|
| **RH e Administrador** | Cadastrar a organização inteira de uma vez, a partir da planilha que já existe, sem digitar centenas de registros (RF-002). Saber antes de gravar o que está errado e em qual linha, para corrigir na planilha e importar de novo |
| **Colaboradores importados** | Ter os dados corretos, porque o cadastro define o gestor direto e quem vê os seus feedbacks (RNF-001). Não ter dados além dos necessários gravados só porque estavam na planilha (RN-013) |
| **Gestores** | Ter a equipe montada certa desde o primeiro dia |
| **Organização contratante** | Não corromper um cadastro que já está em uso. Saber quem importou o quê e quando (RNF-005). Usar um formato aberto, sem depender de um sistema específico (Especificação Suplementar, seção 13) |

## 5. Pré-condições

1. O Ator está autenticado com perfil RH ou Administrador, com o segundo fator ativo (RF-003, RNF-006).
2. O Ator tem um arquivo CSV com os dados da organização.

## 6. Garantia de sucesso (pós-condições)

1. Os cargos, as equipes e os colaboradores das linhas válidas estão gravados, com a hierarquia montada a partir das matrículas dos gestores (RF-001, RF-002).
2. Nenhuma linha com erro foi gravada, e nenhuma linha válida que dependia dela também (UC02-D01).
3. Colunas que o Sistema não prevê foram descartadas, e nenhum dado delas foi gravado (RN-013; UC02-D04).
4. A importação está registrada com o Ator, a data e hora, o nome do arquivo, o número de linhas importadas e com erro e a descrição dos erros (`ImportacaoCadastro`).
5. Os colaboradores novos receberam o convite de primeiro acesso (UC01-D02).
6. A importação está na trilha de auditoria (RNF-005).

## 7. Cenário de sucesso principal

O cenário descreve a carga inicial da organização na implantação do sistema.

1. O Ator pede para importar o cadastro por planilha.
2. O Sistema apresenta o leiaute do arquivo: as colunas, quais são obrigatórias, o formato de cada uma e um arquivo de exemplo para baixar (seção 10).
3. O Ator envia o arquivo.
4. O Sistema lê o arquivo e confere cada linha: campos obrigatórios, formatos, unicidade da matrícula e do e-mail, existência do gestor informado e ausência de ciclos na hierarquia (RF-001, RF-002).
5. O Sistema apresenta uma prévia, sem gravar nada: quantos cargos, equipes e colaboradores serão criados ou alterados, quantas linhas têm erro e, para cada erro, a linha, a coluna e a correção sugerida (RNF-021).
6. O Ator confere a prévia e confirma a importação.
7. O Sistema grava os cargos, depois as equipes e depois os colaboradores das linhas válidas, monta a hierarquia e registra a importação e a trilha de auditoria (RNF-005).
8. O Sistema envia o convite de primeiro acesso aos colaboradores novos (UC01-D02).
9. O Sistema apresenta o resultado: linhas importadas, linhas com erro e a opção de baixar o relatório dos erros.

## 8. Extensões

**3a. O arquivo não é um CSV legível: outro formato, outra codificação de caracteres ou arquivo vazio.**

1. O Sistema informa o problema e lembra o formato esperado: CSV, codificação UTF-8, cabeçalho na primeira linha (Especificação Suplementar, seção 13).
2. O cenário volta ao passo 3.

**4a. Falta no cabeçalho uma coluna obrigatória.**

1. O Sistema informa quais colunas faltam e não analisa as linhas.
2. O cenário volta ao passo 3.

**4b. O arquivo tem colunas que o Sistema não prevê, como estado civil ou salário.**

1. O Sistema informa quais colunas serão ignoradas e que os seus dados não serão gravados (RN-013; UC02-D04).
2. O cenário continua no passo 4, só com as colunas previstas.

**4c. Uma linha tem erro: campo obrigatório vazio, data ou e-mail inválido, e-mail repetido no arquivo ou em outro colaborador, ou matrícula repetida no arquivo.**

1. O Sistema marca a linha como rejeitada, com a coluna e o motivo. Quando a matrícula se repete no arquivo, o Sistema rejeita todas as linhas com essa matrícula e informa o número de cada uma, porque não há como saber qual delas está certa (UC02-D01).
2. Se outras linhas indicam como gestor a matrícula da linha rejeitada, o Sistema também as rejeita e informa a dependência (UC02-D01).
3. O cenário continua no passo 4, com a linha seguinte.

**4d. A matrícula de uma linha já existe no sistema.**

1. O Sistema trata a linha como alteração daquele colaborador e mostra, na prévia, os campos que vão mudar (UC02-D02).
2. O cenário continua no passo 4.

**4e. O gestor informado em uma linha não está no arquivo nem no sistema, ou cria um ciclo na hierarquia.**

1. O Sistema rejeita a linha e informa a matrícula do gestor e o problema (RF-001).
2. O cenário continua no passo 4.

**4f. A data de nascimento de uma linha indica menos de 18 anos.**

1. O Sistema aceita a linha e, na prévia, identifica o colaborador como menor (RN-016; UC-01, extensão 3c).
2. O cenário continua no passo 4.

**5a. Todas as linhas têm erro.**

1. O Sistema informa que nada pode ser importado e oferece o relatório dos erros.
2. O cenário volta ao passo 3.

**6a. O Ator prefere corrigir a planilha antes de importar.**

1. O Ator cancela a importação. O Sistema não grava nada e oferece o relatório dos erros.
2. O caso de uso termina.

**7a. O Sistema não consegue concluir a gravação.**

1. O Sistema desfaz tudo o que já tinha gravado nessa importação e informa que nada foi importado (UC02-D01).
2. O cenário volta ao passo 6.

**8a. O envio de algum convite falha.**

1. O Sistema mantém os cadastros, lista os colaboradores sem convite e permite reenviar (UC-01, extensão 9a).
2. O cenário continua no passo 9.

## 9. Requisitos especiais

| Requisito | Como se aplica a este caso de uso |
|---|---|
| Formato aberto | CSV no padrão RFC 4180, em UTF-8, com cabeçalho na primeira linha (Especificação Suplementar, seção 13) |
| Atomicidade | A gravação da importação é feita por inteiro ou desfeita por inteiro, para não deixar a hierarquia pela metade (UC02-D01) |
| Minimização de dados | Só as colunas do leiaute são gravadas (RN-013; LGPD, art. 6º, III) |
| Autenticação forte e auditoria | O Ator usa dois fatores (RNF-006). A importação e cada cadastro criado ou alterado vão para a trilha de auditoria (RNF-005) |
| Proteção contra erro | Prévia obrigatória antes de gravar, com erro, linha e sugestão de correção (RNF-015, RNF-021) |
| Idioma e acessibilidade | Mensagens e relatório de erros em português do Brasil (RNF-016). A prévia é uma tabela acessível (RNF-017, RNF-023) |

## 10. Lista de variações de tecnologia e dados

1. **Leiaute do arquivo.** Uma linha por colaborador. Cargos e equipes são criados a partir dos nomes que aparecem nas linhas, quando ainda não existem.

   | Coluna | Obrigatória | Formato | Atributo do modelo |
   |---|---|---|---|
   | `matricula` | Sim | Texto, até 30 caracteres | `Colaborador.matricula` |
   | `nome` | Sim | Texto, até 150 caracteres | `Colaborador.nome` |
   | `email` | Sim | E-mail válido | `Colaborador.email` |
   | `data_nascimento` | Sim | `AAAA-MM-DD` | `Colaborador.data_nascimento` |
   | `data_admissao` | Sim | `AAAA-MM-DD` | `Colaborador.data_admissao` |
   | `cargo` | Sim | Nome do cargo | `Cargo.nome` |
   | `equipe` | Sim | Nome da equipe | `Equipe.nome` |
   | `equipe_superior` | Não | Nome da equipe que agrupa a equipe | `Equipe.equipe_superior_id` |
   | `matricula_gestor` | Não | Matrícula do gestor direto; vazia no topo da hierarquia | `Colaborador.gestor_id` |
   | `gestor_da_equipe` | Não | `sim` se a pessoa é a gestora da equipe da linha | `Equipe.gestor_id` |

   Os tamanhos seguem o [dicionário de dados](../../../especificacao/Dicionario_de_Dados.md), seção 3.1.
2. **Tipo de linha:** cadastro novo ou alteração de um colaborador que já existe, identificado pela matrícula (UC02-D02).
3. **Uso:** carga inicial na implantação ou atualização periódica, a partir da planilha do RH.

## 11. Frequência de ocorrência

Uma vez na implantação, com a organização inteira: 500 colaboradores no cenário de referência (DS-01). Depois, eventual, quando o RH prefere atualizar vários cadastros de uma vez, como numa reestruturação de equipes.

## 12. Decisões de especificação

| # | Questão | Decisão | Justificativa |
|---|---|---|---|
| UC02-D01 | Uma linha com erro impede a importação do arquivo inteiro? | Não. São gravadas as linhas válidas, e as linhas com erro ficam de fora, junto com as que dependem delas, como os colaboradores cujo gestor foi rejeitado. A gravação das linhas aceitas é feita por inteiro ou desfeita por inteiro | O modelo guarda `linhas_importadas` e `linhas_com_erro` na mesma importação (`ImportacaoCadastro`), o que prevê importação parcial. Rejeitar os dependentes evita colaborador sem gestor por erro de outra linha. Desfazer tudo em caso de falha técnica evita hierarquia pela metade |
| UC02-D02 | O que acontece quando a matrícula já existe? | A linha altera o cadastro daquele colaborador, e a prévia mostra os campos que vão mudar | A matrícula é única (`Colaborador.matricula`, UK). Permitir a alteração deixa o RH usar a mesma planilha para atualizar o cadastro, e a prévia evita mudança sem querer |
| UC02-D03 | A planilha pode atribuir os perfis RH, Administrador, Diretoria e Encarregado? | Não. O leiaute não tem coluna de perfis: todo colaborador importado recebe o perfil Colaborador, e o perfil Gestor vem da coluna `gestor_da_equipe` (UC01-D03). Os demais perfis são atribuídos um a um, no UC-01. Uma coluna de perfis no arquivo é ignorada como qualquer outra fora do leiaute (extensão 4b) | Esses perfis dão acesso a dados de toda a organização e exigem dois fatores (RNF-006). Uma linha errada numa planilha grande daria esse acesso sem que ninguém perceba. A atribuição individual fica registrada na trilha de auditoria (RNF-005) |
| UC02-D04 | O que fazer com colunas que o Sistema não prevê? | São ignoradas, e a prévia lista quais foram | Planilhas de RH costumam ter dados como salário ou estado civil. Gravar esses dados violaria a minimização (RN-013; LGPD, art. 6º, III) |

## 13. Rastreabilidade

| Tipo | Itens |
|---|---|
| Requisitos funcionais | RF-002 (do diagrama); RF-001, RF-003, RF-004 (Won't) (relacionados) |
| Requisitos não funcionais | RNF-005, RNF-006, RNF-015, RNF-016, RNF-017, RNF-021, RNF-023, RNF-025 (Won't) |
| Regras de negócio | RN-013, RN-016 |
| Entidades do modelo ER | `ImportacaoCadastro`, `Colaborador`, `PerfilColaborador`, `Cargo`, `Equipe`, `RegistroAuditoria` |
| Casos de uso relacionados | UC-01 (estendido) |
| Decisões aplicadas | DS-01, DS-10 (especificação suplementar); M-02, M-07 (modelo ER); UC01-D02 |
| Fontes | [Entrevista 01](../../../elicitacao/entrevistas/Entrevista01_Adriana.md), §25 e §30; [Especificação Suplementar](../../../especificacao/Especificacao_Suplementar.md), seção 13; IETF, RFC 4180 (REF-19 da [lista de referências](../../../entrega/Referencias.md)) |
