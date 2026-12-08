# Casos de Uso Completos

**Projeto:** Sistema Web de Feedback e Gestão de Competências
**Disciplina:** Domínios de Software (2026/2) · 1ª Etapa: Levantamento de Requisitos
**Referência:** Larman, *Utilizando UML e Padrões*, cap. 6
**Issue:** #48 · **Data:** 17/11/2026
**Entrada:** [Diagrama de Casos de Uso](Diagrama_Casos_de_Uso.md) (#47) e [Lista Geral de Requisitos](../../analise/Lista_Geral_Requisitos.md) (#45), versão 1.1

---

## Sumário

1. [Objetivo](#1-objetivo)
2. [Distribuição entre os integrantes](#2-distribuição-entre-os-integrantes)
3. [Modelo do caso de uso completo](#3-modelo-do-caso-de-uso-completo)
4. [Convenções de escrita](#4-convenções-de-escrita)
5. [Demais casos de uso em formato resumido](#5-demais-casos-de-uso-em-formato-resumido)

---

## 1. Objetivo

O enunciado pede que o grupo descreva os casos de uso essenciais, com pelo menos um caso de uso completo por integrante (Larman, cap. 6). Esta página reúne as descrições completas e define o modelo que todos seguem. Cada caso de uso fica em um arquivo próprio, nesta mesma pasta.

O formato completo (*fully dressed*) é o mais detalhado dos três formatos de Larman (resumido, informal e completo). Ele mostra todos os passos, as variações e os requisitos que valem para o caso de uso. É usado nos casos de uso mais importantes ou de maior risco, como os sugeridos na seção 9 do diagrama de casos de uso.

---

## 2. Distribuição entre os integrantes

| Caso de uso | Integrante | Por que este caso | Arquivo | Situação |
|---|---|---|---|---|
| UC-25 Exercer direitos de titular | Verônica Ribeiro Oliveira Palmeira | Cobre a LGPD, que é restrição do enunciado. Verônica cuida da LGPD e dos RNF no processo (seção 4.1) | [UC-25_Exercer_Direitos_de_Titular.md](completos/UC-25_Exercer_Direitos_de_Titular.md) | Descrito |
| UC-14 Responder avaliação | Isadora Yasmim da Silva | Mostra o fluxo do avaliador e as regras de confidencialidade e anonimato, que Isadora modelou no modelo ER (#52, seção 10) | [UC-14_Responder_Avaliacao.md](completos/UC-14_Responder_Avaliacao.md) | Descrito |
| UC-15 Acompanhar e encerrar ciclo | Davi Augusto Ferreira de Carvalho | Fecha o ciclo formal: participação, encerramento e a liberação dos resultados, que nenhum caso descrevia (UC15-D01). Grupo 4.3 da 2ª etapa (#93) | [UC-15_Acompanhar_e_Encerrar_Ciclo.md](completos/UC-15_Acompanhar_e_Encerrar_Ciclo.md) | Descrito |
| UC-16 Consolidar resultados do ciclo | Davi Augusto Ferreira de Carvalho | Detalha o mínimo de respondentes (RN-005) e a comparação com a autoavaliação (RF-033). Grupo 4.3 da 2ª etapa (#93) | [UC-16_Consolidar_Resultados_do_Ciclo.md](completos/UC-16_Consolidar_Resultados_do_Ciclo.md) | Descrito |
| UC-17 Moderar resposta inadequada | Davi Augusto Ferreira de Carvalho | Ocultação sem exclusão (RN-003) e aviso ao emissor sem quebrar o anonimato (UC17-D01). Grupo 4.3 da 2ª etapa (#93) | [UC-17_Moderar_Resposta_Inadequada.md](completos/UC-17_Moderar_Resposta_Inadequada.md) | Descrito |
| UC-18 Registrar check-in | Davi Augusto Ferreira de Carvalho | Registro dos indicadores que tornam a avaliação objetiva (RF-023, RF-041). Grupo 4.3 da 2ª etapa (#93) | [UC-18_Registrar_Check-in.md](completos/UC-18_Registrar_Check-in.md) | Descrito |
| UC-19 Criar plano de ação | Ana Luísa Pereira dos Santos | Liga o feedback construtivo ao acompanhamento da melhora, a principal dor do processo atual (D4 nos dois diagramas AS-IS). Ana modelou o BPMN AS-IS (#44) | [UC-19_Criar_Plano_de_Acao.md](completos/UC-19_Criar_Plano_de_Acao.md) | Descrito |
| UC-08 Registrar feedback | Davi Augusto Ferreira de Carvalho | Núcleo do domínio: emissor, receptor, fatos, tipo e regras de visibilidade. Davi fez o diagrama de casos de uso (#47) e coordena os modelos (seção 4.1) | [UC-08_Registrar_Feedback.md](completos/UC-08_Registrar_Feedback.md) | Descrito |
| UC-13 Planejar ciclo de avaliação | Júlia de Souza Nascimento | Concentra o feedback formal: objetivos, indicadores, modalidades e modos de identificação. Júlia definiu o processo de requisitos (#31) e analisou o sistema análogo (#40), que tem ciclos de avaliação | [UC-13_Planejar_Ciclo_de_Avaliacao.md](completos/UC-13_Planejar_Ciclo_de_Avaliacao.md) | Descrito |
| UC-01 Manter colaboradores e estrutura | Júlia de Souza Nascimento | Base dos perfis de acesso e da hierarquia de quem é gestor de quem, usada por todos os outros casos de uso (RF-001, RF-003) | [UC-01_Manter_Colaboradores_e_Estrutura.md](completos/UC-01_Manter_Colaboradores_e_Estrutura.md) | Descrito |
| UC-02 Importar cadastro por planilha | Júlia de Souza Nascimento | Alternativa ao cadastro manual para carregar a organização de uma vez, com relatório de erros por linha (RF-002) | [UC-02_Importar_Cadastro_por_Planilha.md](completos/UC-02_Importar_Cadastro_por_Planilha.md) | Descrito |
| UC-03 Manter competências dos cargos | Júlia de Souza Nascimento | Conjunto fixo de competências de cada cargo, base dos questionários e dos feedbacks (RF-005, RN-014) | [UC-03_Manter_Competencias_dos_Cargos.md](completos/UC-03_Manter_Competencias_dos_Cargos.md) | Descrito |
| UC-04 Atribuir competências específicas | Júlia de Souza Nascimento | Competências além das do cargo, escolhidas pelo gestor para alguém da equipe (RF-006) | [UC-04_Atribuir_Competencias_Especificas.md](completos/UC-04_Atribuir_Competencias_Especificas.md) | Descrito |
| UC-05 Manter questionários de avaliação | Júlia de Souza Nascimento | Questionários com perguntas ligadas a competências e nova versão quando já usados em ciclo (RF-007 a RF-009) | [UC-05_Manter_Questionarios_de_Avaliacao.md](completos/UC-05_Manter_Questionarios_de_Avaliacao.md) | Descrito |
| UC-20 Acompanhar plano de ação | Ana Luísa Pereira dos Santos | Continua o UC-19: registra os pontos de monitoramento e o resultado final do plano, que é o controle de melhora que a PO diz não ter (E01 §6) | [UC-20_Acompanhar_Plano_de_Acao.md](completos/UC-20_Acompanhar_Plano_de_Acao.md) | Descrito |
| UC-21 Definir metas de desenvolvimento | Ana Luísa Pereira dos Santos | Metas individuais e de equipe com indicador e prazo (RF-046, RF-047), ligadas à regra de definição conjunta (RN-006) | [UC-21_Definir_Metas_de_Desenvolvimento.md](completos/UC-21_Definir_Metas_de_Desenvolvimento.md) | Descrito |
| UC-22 Consultar meu painel de desenvolvimento | Ana Luísa Pereira dos Santos | Painel do colaborador com evolução, metas e planos (RF-048, RF-049) | [UC-22_Consultar_Meu_Painel_de_Desenvolvimento.md](completos/UC-22_Consultar_Meu_Painel_de_Desenvolvimento.md) | Descrito |
| UC-23 Consultar painéis da equipe e da organização | Ana Luísa Pereira dos Santos | Visão de gestor e RH com agregação mínima de 3 respondentes (RN-005) | [UC-23_Consultar_Paineis_da_Equipe_e_da_Organizacao.md](completos/UC-23_Consultar_Paineis_da_Equipe_e_da_Organizacao.md) | Descrito |
| UC-24 Exportar histórico de colaborador | Ana Luísa Pereira dos Santos | Exportação pelo RH, com registro na trilha de auditoria (RF-051, RNF-005) | [UC-24_Exportar_Historico_de_Colaborador.md](completos/UC-24_Exportar_Historico_de_Colaborador.md) | Descrito |
| UC-06 Registrar fato observado | Júlia de Souza Nascimento | Base de todo feedback: o fato observado, visível só para quem registrou até ser vinculado (RF-011, RN-001) | [UC-06_Registrar_Fato_Observado.md](completos/UC-06_Registrar_Fato_Observado.md) | Descrito |
| UC-07 Registrar relato de colega | Júlia de Souza Nascimento | Relato de outro colaborador, com quem relatou oculto e confirmação pelo próprio gestor antes de embasar feedback (RF-012, P-06) | [UC-07_Registrar_Relato_de_Colega.md](completos/UC-07_Registrar_Relato_de_Colega.md) | Descrito |
| UC-09 Solicitar feedback | Júlia de Souza Nascimento | Pedido de feedback fora do ciclo formal, com tema e prazo (RF-031) | [UC-09_Solicitar_Feedback.md](completos/UC-09_Solicitar_Feedback.md) | Descrito |
| UC-10 Registrar réplica | Júlia de Souza Nascimento | Manifestação do receptor sobre o feedback, sem alterar o texto do emissor (RF-020, RN-003) | [UC-10_Registrar_Replica.md](completos/UC-10_Registrar_Replica.md) | Descrito |
| UC-11 Agendar sessão de feedback | Júlia de Souza Nascimento | Sessão com data, hora, participantes e pauta, com sugestão de horários livres (RF-037 a RF-039) | [UC-11_Agendar_Sessao_de_Feedback.md](completos/UC-11_Agendar_Sessao_de_Feedback.md) | Descrito |
| UC-12 Avaliar sessão de feedback | Júlia de Souza Nascimento | Avaliação da sessão pelo emissor e pelo receptor, para verificar se o processo de feedback funciona (RF-034) | [UC-12_Avaliar_Sessao_de_Feedback.md](completos/UC-12_Avaliar_Sessao_de_Feedback.md) | Descrito |
| UC-26 Gerenciar consentimentos | Verônica Ribeiro Oliveira Palmeira | Consolida a regra de consentimento opcional (RN-012) e o ciclo de registro/revogação exigido pela LGPD | [UC-26_Gerenciar_Consentimentos.md](completos/UC-26_Gerenciar_Consentimentos.md) | Descrito |
| UC-27 Tratar solicitações de titulares | Verônica Ribeiro Oliveira Palmeira | Detalha a fila operacional do encarregado e do RH para respostas de titulares (RF-061) | [UC-27_Tratar_Solicitacoes_de_Titulares.md](completos/UC-27_Tratar_Solicitacoes_de_Titulares.md) | Descrito |
| UC-28 Configurar privacidade e retenção | Verônica Ribeiro Oliveira Palmeira | Define governança de finalidade/base legal e política de retenção que alimenta as rotinas automáticas | [UC-28_Configurar_Privacidade_e_Retencao.md](completos/UC-28_Configurar_Privacidade_e_Retencao.md) | Descrito |
| UC-29 Registrar incidente de segurança | Verônica Ribeiro Oliveira Palmeira | Especifica resposta operacional a incidentes e identificação de titulares potencialmente afetados (RF-063) | [UC-29_Registrar_Incidente_de_Seguranca.md](completos/UC-29_Registrar_Incidente_de_Seguranca.md) | Descrito |
| UC-30 Aplicar política de retenção | Verônica Ribeiro Oliveira Palmeira | Formaliza a execução automática da retenção por categoria com exceções de bloqueio legal (RF-062) | [UC-30_Aplicar_Politica_de_Retencao.md](completos/UC-30_Aplicar_Politica_de_Retencao.md) | Descrito |
| UC-31 Enviar lembretes e notificações | Verônica Ribeiro Oliveira Palmeira | Formaliza a rotina automática de lembretes e notificações com respeito às preferências do usuário | [UC-31_Enviar_Lembretes_e_Notificacoes.md](completos/UC-31_Enviar_Lembretes_e_Notificacoes.md) | Descrito |

Os cinco casos sugeridos na seção 9 do diagrama estão descritos. Na 2ª etapa, as issues #91 a #95 acrescentam os demais casos de uso, por área do diagrama.

---

## 3. Modelo do caso de uso completo

Cada arquivo segue as seções abaixo, na mesma ordem. Os campos são os do modelo completo de Larman. A issue pede o mínimo (nome, ator principal, interessados, pré-condições, garantia de sucesso, cenário principal, extensões, requisitos especiais e frequência). Os outros campos, como escopo, nível e variações de tecnologia, também são de Larman e foram mantidos.

| # | Seção | O que escrever |
|---|---|---|
| — | **Cabeçalho** | ID e nome do diagrama, responsável, data e versão |
| 1 | **Escopo** | O sistema em projeto: "Sistema Web de Feedback e Gestão de Competências" |
| 2 | **Nível** | "Objetivo do usuário", como todos os casos do diagrama. "Subfunção" só para casos incluídos, como o UC-16 |
| 3 | **Ator principal** | O ator do diagrama que pede o serviço ao sistema para atingir seu objetivo |
| 4 | **Interessados e interesses** | Todos que têm algo a ganhar ou a perder com o caso de uso, mesmo sem usar o sistema, e o que cada um precisa. É daqui que saem as regras que o cenário tem de respeitar |
| 5 | **Pré-condições** | O que precisa ser verdade antes de começar e que o caso de uso **não** verifica |
| 6 | **Garantia de sucesso (pós-condições)** | O que fica verdadeiro ao final, com sucesso, e que atende aos interessados |
| 7 | **Cenário de sucesso principal** | O caminho típico, sem condições nem desvios, em passos numerados |
| 8 | **Extensões** | Todos os outros caminhos, de sucesso ou de falha, ligados ao passo em que acontecem |
| 9 | **Requisitos especiais** | Requisitos não funcionais, atributos de qualidade e restrições que valem para este caso de uso |
| 10 | **Lista de variações de tecnologia e dados** | Formas diferentes de entrada e saída de dados, como formatos de arquivo e canais |
| 11 | **Frequência de ocorrência** | Com que frequência o caso de uso acontece, com a fonte do valor |
| 12 | **Decisões de especificação** | Pontos que as fontes não definiam e que foram decididos ao descrever o caso, com a justificativa. Ocupa o lugar dos "problemas em aberto" de Larman, como na lista geral |
| 13 | **Rastreabilidade** | Requisitos atendidos, entidades do modelo ER, outros casos de uso relacionados e fontes |

---

## 4. Convenções de escrita

**Estilo essencial.** O caso de uso descreve **intenções e responsabilidades**, não a interface. Escreva "O Colaborador escolhe a avaliação", e não "clica no botão Responder". As telas ficam para os protótipos (#50).

**Passos.**

- Cada passo é uma frase com sujeito: "O Avaliador...", "O Sistema...". Alterne ator e sistema.
- Um passo mostra uma interação que faz o processo avançar. Não descreva o que acontece dentro do sistema, a não ser o que importa para os interessados, como gravar ou notificar.
- Cite o requisito entre parênteses quando o passo o atende, por exemplo (RF-019).

**Extensões.** Seguem a numeração de Larman:

- `3a.` é uma condição que pode ocorrer no passo 3. Uma segunda condição no mesmo passo é `3b.`
- A condição é escrita como algo que o sistema ou o ator consegue perceber: "O prazo do convite terminou".
- Os passos dentro da extensão são `3a1.`, `3a2.` e assim por diante.
- A extensão termina dizendo para onde o fluxo vai: "O cenário continua no passo 5" ou "O caso de uso termina".
- `*a.` é uma condição que pode ocorrer **a qualquer momento**.

**Identificadores.**

- Use os IDs e os nomes do [diagrama](Diagrama_Casos_de_Uso.md). Se um nome mudar, atualize também o arquivo `.puml`.
- Decisões de especificação recebem o ID `UCxx-Dnn`, por exemplo `UC25-D01`.
- Requisitos, regras e decisões são citados pelos IDs da lista geral (RF, RNF, RN, P-xx), da especificação suplementar (DS-xx) e do modelo ER (M-xx). Fontes usam as abreviações da lista geral, como E01 §11.

**Nada sem fonte.** Toda regra do caso de uso vem de um requisito, de uma regra de negócio, de um modelo já aprovado ou de uma lei citada na pesquisa documental. Se for preciso decidir algo que as fontes não definem, registre na seção 12 com a justificativa.

**Arquivo.** `UC-xx_Nome_Do_Caso.md`, nesta pasta. Copie um dos casos já descritos como ponto de partida.

---

## 5. Demais casos de uso em formato resumido

Os 31 casos de uso estão descritos em formato resumido, com o cenário principal em uma frase, na [seção 4 do diagrama de casos de uso](Diagrama_Casos_de_Uso.md#4-casos-de-uso), com ator principal, requisitos e prioridade.
