# Sistema Web de Feedback e Gestão de Competências

Projeto da disciplina **Domínios de Software (2026/2)** · 1ª Etapa: Levantamento de Requisitos · 2ª Etapa: Arquitetura e Desenho Detalhado

**Kanban:** [Kanban Domínios de Software](https://github.com/users/isadora-yasmim/projects/3) · **Entregas:** 1ª etapa em 10/11/2026 · 2ª etapa em 08/12/2026

---

## Objetivo

Levantar e especificar os requisitos de um **sistema web de gestão de competências baseado em feedback**. O sistema terá versão futura para dispositivos móveis e deve estar em conformidade com a **LGPD** (Lei nº 13.709/2018).

O sistema deve permitir:

- **Diversas fontes de feedback:** chefe → colaborador, entre pares e avaliação 360°, sempre com base em dados coletados dos emissores.
- **Diferentes tipos de feedback:** formal, informal, positivo e construtivo.
- **Questionários:** perguntas que apoiam os emissores na avaliação e orientam os receptores sobre suas metas e competências.
- **Análise robusta:** indicadores, tendências e gráficos que mostram a evolução de cada colaborador.
- **Confidencialidade e anonimato:** proteção da identidade dos respondentes e das avaliações, para incentivar feedback honesto.
- **Acompanhamento:** planos de ação de melhoria e histórico completo dos feedbacks.
- **Planejamento de desenvolvimento:** definição de metas e acompanhamento das melhorias ao longo do tempo.

### Sistema análogo analisado

**15Five** – plataforma de feedback contínuo, avaliação 360° e desenvolvimento. Descrição em [`docs/elicitacao/sistema-analogo/Sistema_Analogo_15Five.md`](docs/elicitacao/sistema-analogo/Sistema_Analogo_15Five.md).

---

## 👥 Integrantes

| Nome | Papel no processo de requisitos | Contato |
|------|-------------------|---------|
| Ana Luísa Pereira dos Santos | Analista de Elicitação | ana_luisa23@discente.ufg.br |
| Davi Augusto Ferreira de Carvalho | Modelador de Sistemas | davi.augusto@discente.ufg.br |
| Isadora Yasmim da Silva | Gerente de Projeto | isadora23456@discente.ufg.br |
| Júlia de Souza Nascimento | Analista de Requisitos Líder | julianascimento@discente.ufg.br |
| Verônica Ribeiro Oliveira Palmeira | Analista de Qualidade e Documentação | veronica_palmeira@discente.ufg.br |

Os papéis estão definidos na seção 4 do [processo de requisitos](docs/planejamento/Processo_Requisitos.md). A Product Owner (PO) é a Profa. Adriana Silveira de Souza.

---

## Índice dos artefatos da 1ª etapa

A coluna **Item do enunciado** segue a lista de entregas da 1ª etapa. A conferência completa de cada item está na [revisão final](docs/entrega/Revisao_Final.md).

| # | Artefato | Item do enunciado | Local | Issue |
|---|----------|-------------------|-------|-------|
| **Planejamento** |||||
| 1 | Planejamento das atividades (Kanban) | Planejamento das atividades – estilo Kanban | [Project](https://github.com/users/isadora-yasmim/projects/3) | #30 |
| 2 | Definição do processo de requisitos | Definição do processo de requisitos | [`docs/planejamento/Processo_Requisitos.md`](docs/planejamento/Processo_Requisitos.md) | #31 |
| **Elicitação** |||||
| 3 | Pesquisa documental (LGPD, ISO/IEC 25010, normas trabalhistas e acessibilidade) | Busca de documentos (leis, regulamentações, padrões 25010) | [`docs/elicitacao/pesquisa-documental/`](docs/elicitacao/pesquisa-documental/) | #33 |
| 4 | Roteiro, termo de consentimento e entrevistas transcritas (2) | Entrega da entrevista transcrita | [`docs/elicitacao/entrevistas/`](docs/elicitacao/entrevistas/) | #34, #35, #36 |
| 5 | Questionários preenchidos (2) | Entrega do questionário preenchido | [`docs/elicitacao/questionarios/`](docs/elicitacao/questionarios/) | #37, #38, #39 |
| 6 | Descrição do sistema análogo (15Five) | Sistemas análogos: funcionalidades descritas | [`docs/elicitacao/sistema-analogo/Sistema_Analogo_15Five.md`](docs/elicitacao/sistema-analogo/Sistema_Analogo_15Five.md) | #32, #40 |
| 7 | Processo de negócio em BPMN (AS-IS e dores) | Processo de negócio de avaliação (principais dores) em BPMN | [`docs/elicitacao/bpmn/`](docs/elicitacao/bpmn/) | #44 |
| **Análise** |||||
| 8 | Síntese dos requisitos das entrevistas | Síntese dos Requisitos das Entrevistas | [`Sintese_Requisitos_Entrevistas.md`](docs/elicitacao/entrevistas/Sintese_Requisitos_Entrevistas.md) | #41 |
| 9 | Síntese dos requisitos dos questionários | Síntese dos Requisitos dos Questionários | [`Sintese.md`](docs/elicitacao/questionarios/Sintese.md) | #42 |
| 10 | Síntese dos requisitos do sistema análogo | Síntese dos Requisitos do Sistema análogo | [`Sintese_Requisitos_Sistema_Analogo.md`](docs/elicitacao/sistema-analogo/Sintese_Requisitos_Sistema_Analogo.md) | #43 |
| 11 | Lista de requisitos — geral | Lista de requisitos – Geral | [`docs/analise/Lista_Geral_Requisitos.md`](docs/analise/Lista_Geral_Requisitos.md) · [CSV](docs/analise/Lista_Geral_Requisitos.csv) | #45 |
| 12 | Matriz de rastreabilidade (horizontal e vertical) | Matriz de Rastreabilidade (horizontal e vertical) | [`docs/analise/Matriz_Rastreabilidade.md`](docs/analise/Matriz_Rastreabilidade.md) · [CSV](docs/analise/Matriz_Rastreabilidade.csv) | #49 |
| **Especificação** |||||
| 13 | Documento Visão (Larman, cap. 7) | Documento Visão – cap. 7 | [`docs/especificacao/Documento_Visao.md`](docs/especificacao/Documento_Visao.md) | #46 |
| 14 | Especificação suplementar: RNF segundo ISO/IEC 25010 (Larman, cap. 7) | Especificação suplementar (ISO/IEC 25010) – cap. 7 | [`docs/especificacao/Especificacao_Suplementar.md`](docs/especificacao/Especificacao_Suplementar.md) | #51 |
| 15 | Dicionário de dados e glossário (Larman, cap. 7) | Dicionário de dados (glossário) – cap. 7 | [`docs/especificacao/Dicionario_de_Dados.md`](docs/especificacao/Dicionario_de_Dados.md) | #53 |
| 16 | Especificação de requisitos (IEEE 830) | Especificação de Requisitos – IEEE 830 e/ou EOR | [`docs/especificacao/Especificacao_Requisitos_IEEE830.md`](docs/especificacao/Especificacao_Requisitos_IEEE830.md) | #54 |
| **Modelagem** |||||
| 17 | Diagrama de casos de uso (Larman, cap. 6) | Diagrama de casos de uso – cap. 6 | [`Diagrama_Casos_de_Uso.md`](docs/modelagem/casos-de-uso/Diagrama_Casos_de_Uso.md) | #47 |
| 18 | Casos de uso completos, 1 por integrante (Larman, cap. 6) | Casos de uso essenciais, 1 completo por integrante – cap. 6 | [`Casos_de_Uso_Completos.md`](docs/modelagem/casos-de-uso/Casos_de_Uso_Completos.md) | #48 |
| 19 | Modelo de domínio e entidade-relacionamento | Modelo Entidade Relacionamento / Modelo de domínio | [`Modelo_Dominio_ER.md`](docs/modelagem/modelo-dados/Modelo_Dominio_ER.md) | #52 |
| **Protótipos** |||||
| 20 | Protótipos das telas (Figma) | Protótipos das telas – Figma | [`docs/prototipacao/Prototipo.md`](docs/prototipacao/Prototipo.md) · [abrir no Figma](https://www.figma.com/design/yiyjqLFpIp838MAi9x0EW4/Dom%C3%ADnios-de-Software-2026-2?node-id=6-3) | #50 |
| **Entrega** |||||
| 21 | Revisão final e consolidação | Todos os artefatos armazenados em controle de versões | [`docs/entrega/Revisao_Final.md`](docs/entrega/Revisao_Final.md) | #55 |
| 22 | Apresentação final | Entrega e apresentação do trabalho | — | #56 |

---

## 2ª etapa: Arquitetura e Desenho Detalhado

A 2ª etapa entrega um **documento único em PDF** com a arquitetura do sistema em C4 adaptado (contexto, containers, componentes e código), apoiado nos artefatos da 1ª etapa. Os artefatos ficam em [`docs/arquitetura/`](docs/arquitetura/). Quem é autor e quem é revisor de cada item está na [tabela de autoria e revisão](docs/arquitetura/Autoria_e_Revisao.md).

| # | Artefato | Seção do PDF | Local | Issue |
|---|----------|--------------|-------|-------|
| **Planejamento e padrões** |||||
| 1 | Planejamento e tabela artefato × autor × revisor | Após os apêndices | [`Autoria_e_Revisao.md`](docs/arquitetura/Autoria_e_Revisao.md) | #78 |
| 2 | Guia de padrões da arquitetura | — | [`Padroes.md`](docs/arquitetura/Padroes.md) | #79 |
| 3 | Stack tecnológica e decisões arquiteturais | 3 | [`Decisoes_Arquiteturais.md`](docs/arquitetura/Decisoes_Arquiteturais.md) | #80 |
| **Seções textuais** |||||
| 4 | Introdução | 1 | [`Introducao.md`](docs/arquitetura/1-introducao/Introducao.md) | #81 |
| 5 | Stakeholders, preocupações e matriz | 2 | [`Stakeholders_e_Preocupacoes.md`](docs/arquitetura/2-stakeholders/Stakeholders_e_Preocupacoes.md) | #82 |
| 6 | Requisitos não funcionais (ISO/IEC 25010) e mecanismos arquiteturais | 3 | [`3-rnf-mecanismos/README.md`](docs/arquitetura/3-rnf-mecanismos/README.md) | #83 |
| 7 | Ambiente operacional web: papéis, HTTP, ciclo da requisição, sessão e estado | 4 | [`Browser_Servidor_HTTP.md`](docs/arquitetura/4-ambiente-web/Browser_Servidor_HTTP.md) · [`Ciclo_Requisicao.md`](docs/arquitetura/4-ambiente-web/Ciclo_Requisicao.md) · [`Sessao_Estado.md`](docs/arquitetura/4-ambiente-web/Sessao_Estado.md) | #84, #85, #86 |
| **N1 – Contexto** |||||
| 8 | DImp – diagrama de implantação com atores | 5 | [`DImp-01_Implantacao.md`](docs/arquitetura/5-modelagem/n1-contexto/DImp-01_Implantacao.md) | #87 |
| 9 | DPN – processos de negócio TO-BE | 5 | [`DPN_Processos_TO_BE.md`](docs/arquitetura/5-modelagem/n1-contexto/DPN_Processos_TO_BE.md) | #88 |
| 10 | DCdu – diagramas de casos de uso | 5 | [`DCdu_Casos_de_Uso.md`](docs/arquitetura/5-modelagem/n1-contexto/DCdu_Casos_de_Uso.md) | #89 |
| **N2 – Containers** |||||
| 11 | DPac – diagrama de pacotes | 5 | [`DPac_Pacotes.md`](docs/arquitetura/5-modelagem/n2-containers/DPac_Pacotes.md) | #90 |
| 12 | Casos de uso completos (UC-01 a UC-31) | 5 | [`docs/modelagem/casos-de-uso/completos/`](docs/modelagem/casos-de-uso/completos/) | #91 a #95 |
| 13 | PIhc – protótipo de IHC por caso de uso | 5 | [`PIhc_Prototipos_IHC.md`](docs/arquitetura/5-modelagem/n2-containers/PIhc_Prototipos_IHC.md) | #96 |
| **N3 – Componentes** |||||
| 14 | DCmp – diagramas de componentes do backend e do frontend | 5 | [`DCmp_Backend.md`](docs/arquitetura/5-modelagem/n3-componentes/DCmp_Backend.md) · [`DCmp_Frontend.md`](docs/arquitetura/5-modelagem/n3-componentes/DCmp_Frontend.md) | #97, #98 |
| 15 | ECBD – esquema conceitual de banco de dados (DCD/MER e DDC) | 5 | [`DCD_Diagramas_Conceituais.md`](docs/arquitetura/5-modelagem/n3-componentes/DCD_Diagramas_Conceituais.md) · [`DDC_Dicionarios_de_Classes.md`](docs/arquitetura/5-modelagem/n3-componentes/DDC_Dicionarios_de_Classes.md) | #99 |
| 16 | DSeq entre componentes | 5 | Parte 1 (DSeq-01 a DSeq-12): [`DSeq_Componentes_Parte_1.md`](docs/arquitetura/5-modelagem/n3-componentes/DSeq_Componentes_Parte_1.md) · Parte 2 (DSeq-15 a DSeq-29): [`DSeq_Componentes_Parte_2.md`](docs/arquitetura/5-modelagem/n3-componentes/DSeq_Componentes_Parte_2.md) | #100, #101 |
| **N4 – Código** |||||
| 17 | EOBD – esquema operacional de banco de dados | 5 | [`EOBD_Esquemas_Operacionais.md`](docs/arquitetura/5-modelagem/n4-codigo/EOBD_Esquemas_Operacionais.md) · scripts SQL em [`docs/arquitetura/eobd/`](docs/arquitetura/eobd/) | #102 |
| 18 | DCla – diagramas de classes por componente | 5 | [`DCla_Backend.md`](docs/arquitetura/5-modelagem/n4-codigo/DCla_Backend.md) · [`DCla_Frontend.md`](docs/arquitetura/5-modelagem/n4-codigo/DCla_Frontend.md) | #103 |
| 19 | DSeq de operações de classe (3) | 5 | [`DSeq_Operacoes_de_Classe.md`](docs/arquitetura/5-modelagem/n4-codigo/DSeq_Operacoes_de_Classe.md) | #104 |
| 20 | Contratos de operação (3) | 5 | [`CTR_Contratos_de_Operacao.md`](docs/arquitetura/5-modelagem/n4-codigo/CTR_Contratos_de_Operacao.md) (CTR-01 a CTR-03) | #105 |
| **Consolidação** |||||
| 21 | Matriz de rastreabilidade da arquitetura | 2 e apêndice | [`Matriz_Rastreabilidade_Arquitetura.md`](docs/arquitetura/2-stakeholders/Matriz_Rastreabilidade_Arquitetura.md) e [CSV](docs/arquitetura/2-stakeholders/Matriz_Rastreabilidade_Arquitetura.csv), gerados por `scripts/gerar_matriz_arquitetura.py` | #106 |
| 22 | Referências e apêndice de prompts de IA | Referências e apêndices | [`Referencias.md`](docs/entrega/Referencias.md) · [`Apendice_II_Prompts_IA.md`](docs/entrega/apendices/Apendice_II_Prompts_IA.md) | #107 |
| 23 | Apêndice de reuniões, comunicações e riscos | Apêndices | [`Apendice_III_Reunioes_e_Comunicacoes.md`](docs/entrega/apendices/Apendice_III_Reunioes_e_Comunicacoes.md) | #108 |
| 24 | Documento único em PDF | Todas | [Documento de Arquitetura e Desenho Detalhado (PDF, Google Drive)](https://drive.google.com/file/d/16YNr13RC24UsT86TwFCB-b2MP_RacHPU/view?usp=sharing) | #109 |
| 25 | Revisão final da arquitetura | — | Pendente (#110) | #110 |
| 26 | Apresentação final e avaliação 360º | — | — | #111 |

---

## Estrutura do repositório

As pastas de `docs/` seguem as etapas do índice acima. Cada documento fica junto dos arquivos que só ele usa: imagens em `img/`, fontes de diagramas (`.puml`, `.bpmn`) e planilhas (`.csv`).

```
docs/
├── planejamento/          Processo de requisitos
├── elicitacao/
│   ├── bpmn/              Processo AS-IS e dores (.bpmn + img/)
│   ├── entrevistas/       Transcrições, síntese e CSV de requisitos
│   │   └── roteiros/      Roteiros e termo de consentimento
│   ├── pesquisa-documental/
│   ├── questionarios/     Respostas, síntese e img/
│   └── sistema-analogo/   15Five, síntese, CSV e img/
├── analise/               Lista geral de requisitos e matriz de rastreabilidade (.md + .csv)
├── especificacao/         Documento Visão, especificação suplementar, dicionário de dados e IEEE 830
├── modelagem/
│   ├── casos-de-uso/      Diagrama (.puml + img/) e índice dos casos completos
│   │   └── completos/     Um arquivo por caso de uso (UC-nn)
│   └── modelo-dados/      Modelo de domínio e ER (img/)
├── prototipacao/          Protótipo e telas/
├── arquitetura/           2ª etapa: decisões arquiteturais e modelos C4
└── entrega/               Revisão final, referências consolidadas e apendices/
scripts/                   Utilitários (verificador de referências e matriz da arquitetura)
```

## Convenções

- **Identificação de requisitos:** `RF-001` (funcional), `RNF-001` (não funcional), `RN-001` (regra de negócio), `UC-01` (caso de uso).
- **Branches:** uma branch curta por issue, no formato `<nº-da-issue>-<descricao-curta>`, por exemplo `6-entrevista-1`. A branch sai sempre da `main` atualizada e é apagada depois do merge.
- **Pull Requests:** todo trabalho entra na `main` por PR, com pelo menos 1 aprovação de outro integrante. Na descrição do PR, use `Closes #<nº>` para a issue fechar e o card andar no Kanban sozinho.
- **Commits:** referenciem a issue, por exemplo `docs: transcrição da entrevista 1 (#6)`.
- **Arquivos binários** (.docx, .pdf, imagens): cada arquivo tem um único responsável por vez, porque o Git não mescla esses formatos. Prefira Markdown sempre que possível.
- **LGPD:** dados de entrevistados e respondentes (nome, função, telefone) só entram no repositório com consentimento registrado. Mantenha o repositório **privado** enquanto houver dados pessoais.

### Fluxo de trabalho

```bash
git checkout main && git pull
git checkout -b 6-entrevista-1
# ... edita os arquivos ...
git add . && git commit -m "docs: transcrição da entrevista 1 (#6)"
git push -u origin 6-entrevista-1
# abra o PR no GitHub com "Closes #6" na descrição
```

## Referências

A lista consolidada de todas as fontes citadas nos artefatos, com o registro do uso de IA, está em [`docs/entrega/Referencias.md`](docs/entrega/Referencias.md). Os prompts completos estão no [Apêndice II](docs/entrega/apendices/Apendice_II_Prompts_IA.md).

Para conferir se alguma referência citada nos documentos ainda falta na lista consolidada:

```bash
python3 scripts/verificar_referencias.py
```

Principais referências de método:

- LARMAN, C. *Utilizando UML e Padrões*. Caps. 6 e 7.
- ISO/IEC 25010 — Modelo de qualidade de produto de software.
- IEEE 830 — Práticas recomendadas para especificação de requisitos de software.
- Lei nº 13.709/2018 — Lei Geral de Proteção de Dados (LGPD).
