# UC-20 Acompanhar plano de ação

**Projeto:** Sistema Web de Feedback e Gestão de Competências · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Formato:** completo (Larman, cap. 6) · **Issue:** #94 · **Versão:** 1.0 · **Data:** 08/12/2026
**Responsável:** Ana Luísa Pereira dos Santos · **Revisora:** Verônica Ribeiro Oliveira Palmeira
**Prioridade:** Must · **Área:** Plano de ação e metas · [Diagrama](../Diagrama_Casos_de_Uso.md#44-plano-de-ação-e-metas) · [Modelo e convenções](../Casos_de_Uso_Completos.md)

## Histórico de revisões

| Versão | Data | Descrição | Autor |
|---|---|---|---|
| 1.0 | 08/12/2026 | Versão inicial (issue #94) | Ana Luísa Pereira dos Santos |

---

## 1. Escopo

Sistema Web de Feedback e Gestão de Competências.

## 2. Nível

Objetivo do usuário. Continua o UC-19 Criar plano de ação: o plano criado e confirmado no UC-19 é acompanhado aqui até o resultado final.

## 3. Ator principal

**Gestor**, que conduz o acompanhamento do plano. O diagrama de casos de uso liga o UC-20 ao Colaborador e ao Gestor (seção 4.4), e o Gestor herda tudo o que o Colaborador faz. Quem conduz é o **emissor** do feedback de origem, que na maior parte dos casos é o gestor direto do receptor (E01 §4; E02 §4). Se o feedback de origem é confidencial, quem conduz é o **gestor direto do receptor** (RN-006; UC19-D04). O **receptor** participa como ator de apoio, porque atualiza o andamento das ações pelas quais é responsável.

## 4. Interessados e interesses

| Interessado | Interesse |
|---|---|
| **Gestor (condutor do plano)** | Verificar se as ações estão "no caminho certo", corrigi-las quando não estão e saber, na data final, se a pessoa melhorou. Hoje "eu não tenho controle se houve uma melhora" (E01 §6; dor D4 do AS-IS 1), e na secretaria o acompanhamento depende da memória (E02 §4; dor D4 do AS-IS 2) |
| **Receptor** | Ter ações e prazos claros e ver o seu progresso reconhecido. Ver o plano como apoio ao desenvolvimento, e não como punição (RN-007) |
| **Emissor** (quando não é o condutor) | Saber se o feedback que deu gerou mudança |
| **Gestor direto do receptor** | Acompanhar os planos de ação da sua equipe (RF-044) |
| **RH** | Acompanhar os planos da organização (RF-044) e saber quais feedbacks e planos resultaram em melhora, "se eu quiser saber quais são os feedbacks que tiveram um bom desempenho" (RF-045; E01 §4) |
| **Organização contratante** | Histórico confiável do que foi combinado e do resultado (RF-048). Dados tratados só para a finalidade de desenvolvimento (RN-013, RN-015) |

## 5. Pré-condições

1. O Gestor está autenticado (RF-003).
2. Existe um plano de ação **aberto**, isto é, criado no UC-19 e confirmado pelo receptor (UC19-D01), com ações, pontos de monitoramento e data final.
3. O Gestor é o condutor do plano: o emissor do feedback de origem ou, se esse feedback é confidencial, o gestor direto do receptor.

## 6. Garantia de sucesso (pós-condições)

1. O resultado de cada ponto de monitoramento realizado foi registrado, com a data do registro (RF-043).
2. O andamento de cada ação e as correções feitas nas ações estão registrados e aparecem no histórico do plano (RF-043, RNF-005).
3. Na data final, o resultado foi registrado: o receptor **melhorou**, ou é necessário um **novo feedback** (RF-043; E01 §4).
4. O plano concluído aparece no histórico do receptor (RF-048) e na consulta de feedbacks e planos que resultaram em melhora (RF-045).
5. O receptor foi avisado do resultado final.
6. Os dados do plano só são vistos por quem pode ver o feedback de origem (RNF-001).

## 7. Cenário de sucesso principal

1. O Gestor consulta os planos de ação sob sua condução e escolhe um plano aberto.
2. O Sistema apresenta o plano: feedback de origem, ações com responsável, meta, prazo e andamento, pontos de monitoramento com data prevista e resultado, e a data final (RF-042, RF-043).
3. Chega a data de um ponto de monitoramento, e o Gestor verifica com o receptor se as ações estão no caminho certo (E01 §4).
4. O Gestor registra o resultado do ponto de monitoramento (RF-043).
5. O Gestor e o receptor atualizam o andamento de cada ação, como pendente, em andamento ou concluída (RF-043).
6. O Sistema grava o ponto de monitoramento com a data do registro e passa o plano para **em acompanhamento** (RF-043).
7. Os passos 3 a 6 se repetem para cada ponto de monitoramento do plano.
8. Chega a data final, e o Sistema lembra o Gestor e o receptor (RF-040, UC-31).
9. O Gestor, com base nos pontos de monitoramento, verifica se a pessoa melhorou e registra o resultado final como **melhorou**, com uma conclusão por escrito (RF-043).
10. O Sistema pede a confirmação do Gestor, porque o encerramento do plano muda o histórico do receptor (RNF-015).
11. O Gestor confirma.
12. O Sistema grava o resultado final, passa o plano para **concluído**, registra a conclusão no histórico do receptor e avisa o receptor (RF-043, RF-048).

## 8. Extensões

**\*a. A qualquer momento, o Gestor interrompe o registro ou a sessão expira.**

1. O Sistema guarda o que foi preenchido como rascunho, visível só para o Gestor (RNF-012, RNF-002).
2. Quando o Gestor volta ao plano, o cenário continua no passo em que parou.

**1a. O plano ainda está aguardando a confirmação do receptor.**

1. O Sistema informa que o plano só pode ser acompanhado depois da confirmação (UC19-D01) e mostra a situação.
2. O caso de uso termina.

**1b. O plano já está concluído.**

1. O Sistema apresenta o plano com o resultado final e o histórico dos pontos de monitoramento.
2. O caso de uso termina.

**1c. O feedback de origem é confidencial.**

1. O Sistema mostra o plano ao gestor direto do receptor, no lugar do emissor, e não mostra a identidade do emissor (RN-004, RN-006; UC19-D04).
2. O cenário continua no passo 2, com o gestor direto como condutor.

**1d. O Gestor tem planos de ação de vários colaboradores em andamento.**

1. O Sistema ordena a lista pelo próximo ponto de monitoramento e destaca os planos com ponto atrasado (RF-044).
2. O cenário continua no passo 1.

**3a. O ponto de monitoramento já passou e ainda não foi registrado.**

1. O Sistema lembra o Gestor e o receptor do ponto atrasado (RF-040, UC-31).
2. O Gestor pode registrar o resultado depois. O Sistema guarda a data prevista e a data do registro (UC20-D01).
3. O cenário continua no passo 4.

**4a. As ações não estão no caminho certo.**

1. O Gestor registra o resultado do ponto, indicando o que não está funcionando.
2. O Gestor e o receptor combinam a correção, e o Gestor ajusta as ações: altera a descrição, o responsável, a meta ou o prazo de uma ação, ou acrescenta uma ação (RF-043; E01 §4; UC20-D02).
3. O Sistema grava o ajuste e o registra na trilha de auditoria (RNF-005).
4. O cenário continua no passo 6.

**4b. Um texto contém termo da lista de termos ofensivos ou discriminatórios mantida pelo administrador (Could).**

1. O Sistema destaca o trecho e sugere a revisão, sem bloquear o registro (RNF-024, DS-13).
2. O Gestor revisa o texto, e o cenário volta ao passo 4, **ou** mantém o texto, e o cenário continua no passo 5.

**5a. O receptor é responsável por uma ação e atualiza o andamento por conta própria, fora do ponto de monitoramento.**

1. O Sistema grava o novo andamento e avisa o Gestor (UC20-D03).
2. O caso de uso termina para essa atualização. O Gestor vê a mudança no próximo ponto.

**9a. Na data final, a pessoa não melhorou.**

1. O Gestor registra o resultado final como **novo feedback**, com a conclusão (RF-043; E01 §4).
2. O cenário continua no passo 10.
3. Depois do passo 12, o Sistema oferece ao Gestor registrar um novo feedback (UC-08). Um novo plano nasce do novo feedback, no UC-19.

**9b. A data final passou e o resultado final não foi registrado.**

1. O Sistema lembra o Gestor e o receptor (RF-040, UC-31) e mantém o plano em acompanhamento.
2. O cenário continua no passo 9 quando o Gestor registrar o resultado.

**9c. O Gestor tenta registrar o resultado final antes de qualquer ponto de monitoramento.**

1. O Sistema informa que o plano precisa ter pelo menos um ponto de monitoramento registrado e sugere registrá-lo (RNF-021).
2. O cenário volta ao passo 3.

**11a. O Gestor desiste de encerrar o plano.**

1. O Sistema mantém o plano em acompanhamento, com o rascunho do resultado final (RNF-012).
2. O cenário continua no passo 9 quando o Gestor voltar.

**12a. O Sistema não consegue gravar o resultado final.**

1. O Sistema informa que o resultado não foi registrado e mantém o plano em acompanhamento.
2. O cenário volta ao passo 10.

## 9. Requisitos especiais

| Requisito | Como se aplica a este caso de uso |
|---|---|
| Visibilidade | O plano tem o mesmo público do feedback de origem: receptor, emissor, gestor direto do receptor e RH (RNF-001). O emissor confidencial não aparece para o receptor (RN-004) |
| Desenvolvimento, não punição | O resultado do plano não gera consequência automática sobre o receptor. Se o histórico for usado em decisões sobre pessoas, os critérios precisam ser documentados e iguais para todos no mesmo cargo (RN-007, RN-008) |
| Trilha de auditoria | Ajustes nas ações e o encerramento do plano ficam registrados: quem, quando e o quê (RNF-005) |
| Lembretes | Pontos de monitoramento e data final geram lembretes, que cada usuário pode desativar (RF-040) |
| Conteúdo dos textos | Os resultados descrevem comportamentos e resultados observáveis, sem dados sensíveis nem de saúde (RN-001, RN-013, RN-015; RF-018) |
| Nada se perde | O registro incompleto fica como rascunho (RNF-012) |
| Proteção contra erro | Confirmação antes de encerrar o plano e erros indicados com sugestão de correção (RNF-015, RNF-021) |
| Desempenho | A tela do plano abre em até 3 s, no percentil 95 (RNF-008; DS-02) |
| Acessibilidade e responsividade | ABNT NBR 17225:2025 e WCAG 2.2 A e AA (RNF-017 a RNF-023). Uso em computador e celular (RNF-027) |

## 10. Lista de variações de tecnologia e dados

1. **Momento do registro:** durante a sessão de acompanhamento ou depois dela (E01 §4).
2. **Avisos e lembretes:** dentro do sistema e por e-mail (RF-040, DS-10).
3. **Check-in periódico:** o plano em andamento também pode ser acompanhado em um check-in periódico entre gestor e colaborador (RF-041, UC-18).
4. **Uso:** por navegador em computador ou celular (RNF-027, RNF-030).

## 11. Frequência de ocorrência

Uma vez a cada ponto de monitoramento do plano, que a PO descreve como "alguns pontos de monitoramento" (E01 §4), e uma vez ao fim do plano, na data final. As fontes não definem o número de pontos nem o intervalo entre eles. Hoje o acompanhamento não existe como controle: a PO diz que não sabe se houve melhora (E01 §6), e a secretária faz de forma informal (E02 §4).

## 12. Decisões de especificação

| # | Questão | Decisão | Justificativa |
|---|---|---|---|
| UC20-D01 | O que acontece quando o ponto de monitoramento passa sem registro? | O Sistema lembra o Gestor e o receptor e permite o registro tardio, guardando a data prevista e a data do registro | A PO diz que o monitoramento verifica se as ações "estão no caminho certo" (E01 §4), e o modelo ER guarda as duas datas em `PontoMonitoramento`. Bloquear o registro tardio faria o plano perder informação |
| UC20-D02 | O que o Gestor pode ajustar quando as ações não estão no caminho certo? | As ações do plano (descrição, responsável, meta e prazo) e a inclusão de novas ações. Os pontos de monitoramento e a data final não mudam neste caso de uso | RF-043 pede "ajustar as ações" e a PO diz "a gente pode fazer alguma modificação na ação" (E01 §4). Nenhuma fonte pede mudar a data final. O responsável continua limitado ao emissor e ao receptor (UC19-D02) |
| UC20-D03 | Quem atualiza o andamento de uma ação? | O responsável pela ação (o receptor ou o emissor) e o Gestor. O resultado do ponto de monitoramento e o resultado final são do condutor do plano | O modelo ER guarda o andamento em `AcaoPlano.status` e o responsável em `AcaoPlano.responsavel_id`. O resultado do plano é uma avaliação, que a PO descreve como feita por quem conduz o feedback (E01 §4) |
| UC20-D04 | O resultado final pode ter outros valores além de "melhorou" e "novo feedback"? | Não. Só há esses dois valores | A PO diz: "se ela melhorou, ali se encerra o feedback, senão a gente pode ter uma nova ocorrência de feedback" (E01 §4). O modelo ER guarda `MELHOROU` ou `NOVO_FEEDBACK` em `PlanoAcao.resultado_final` |

## 13. Rastreabilidade

| Tipo | Itens |
|---|---|
| Requisitos funcionais | RF-043 (do diagrama); RF-003, RF-040, RF-041, RF-042, RF-044, RF-045, RF-048 (relacionados) |
| Requisitos não funcionais | RNF-001, RNF-002, RNF-005, RNF-008, RNF-012, RNF-015, RNF-017 a RNF-023, RNF-024, RNF-027, RNF-030 |
| Regras de negócio | RN-001, RN-004, RN-006, RN-007, RN-008, RN-013, RN-015 |
| Entidades do modelo ER | `PlanoAcao`, `AcaoPlano`, `PontoMonitoramento`, `CheckInPlano`, `Feedback`, `Notificacao`, `RegistroAuditoria` |
| Casos de uso relacionados | UC-19 (criação do plano, caso que antecede); UC-08 (novo feedback); UC-18 (check-in); UC-22 e UC-23 (painéis); UC-31 (lembretes) |
| Decisões aplicadas | DS-02, DS-10, DS-13 (especificação suplementar); UC19-D01, UC19-D02, UC19-D04 (UC-19) |
| Fontes | [Entrevista 01](../../../elicitacao/entrevistas/Entrevista01_Adriana.md), §4 e §6; [Entrevista 02](../../../elicitacao/entrevistas/Entrevista02_Eliene.md), §4; [Processo AS-IS e dores](../../../elicitacao/bpmn/Processo_AS-IS_e_Dores.md) |
