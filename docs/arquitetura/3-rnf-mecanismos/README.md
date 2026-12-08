# Seção 3 — Requisitos não funcionais e mecanismos arquiteturais

**Projeto:** Sistema Web de Feedback e Gestão de Competências  
**Disciplina:** Domínios de Software (2026/2) · 2ª Entrega: Arquitetura e Desenho Detalhado  
**Issue:** #83  
**Versão:** 1.0 · **Data:** 08/12/2026  
**Autora:** Verônica Ribeiro Oliveira Palmeira  
**Revisora:** Isadora Yasmim da Silva

## 1. Base e objetivo

Esta seção relaciona as características de qualidade da ISO/IEC 25010 aos mecanismos da arquitetura. Ela não repete todos os critérios da [Especificação Suplementar](../../especificacao/Especificacao_Suplementar.md); usa os RNF como base e explica **como** a decisão arquitetural os atende.

As decisões e a justificativa estão consolidadas em [Decisoes_Arquiteturais.md](../Decisoes_Arquiteturais.md). Os identificadores ADR-01 a ADR-14 são vinculados aos modelos da seção 5: DImp-01, os DCmp-01 a DCmp-19 e os DSeq-01 a DSeq-29.

## 2. RNF por característica e mecanismo adotado

| Característica ISO/IEC 25010 | RNF relevantes | Mecanismo arquitetural adotado | Racional | Rastreabilidade arquitetural |
|---|---|---|---|---|
| Adequação funcional | RNF-007 | Cálculo e consolidação centralizados no back-end; servidor filtra valores inválidos e aplica período e mínimo de respondentes; a SPA mostra período e quantidade de respostas junto ao resultado | Evita diferenças entre telas e garante que a interpretação não se faça sem o contexto dos dados | ADR-01; consolidação no DCmp-04 (`avaliacao`), painéis no DCmp-06 e no DCmp-18 e DSeq da consolidação |
| Eficiência de desempenho | RNF-008, RNF-009 | SPA estática em cache no Nginx; API REST em Spring Boot; duas instâncias da aplicação atrás do Nginx; escala horizontal apenas com infraestrutura; práticas assíncronas para notificações por caixa de saída | Arquivos estáticos com hash podem ser cacheados; duas instâncias toleram pico e falha; a caixa de saída não bloqueia uma operação de negócio pelo SMTP | ADR-03, ADR-04, ADR-06, ADR-14; DImp-01; DCmp-04 (consolidação) e DCmp-08 (caixa de saída); DSeq do envio e da consolidação |
| Compatibilidade | RNF-025, RNF-028, RNF-035 | API REST versionada em `/api/v1`, com contrato OpenAPI 3; nesta versão, CSV para importação/exportação; integração por API fica fora do escopo | O contrato desacopla web e futuro aplicativo móvel e permite interoperabilidade futura sem reescrever regras de negócio | ADR-01, ADR-13; DCmp-01 a DCmp-09 e DCmp-11 (cliente da API); DSeq das operações de API |
| Usabilidade e capacidade de interação | RNF-013 a RNF-023, RNF-027 | React + TypeScript/Vite; componentes reutilizáveis; HTML semântico, foco visível, contraste, rótulos e alternativas textuais; interface responsiva a partir de 320 px | React facilita bibliotecas acessíveis e componentes consistentes; validação no front-end melhora o uso, mas nunca substitui a validação e a autorização do back-end | ADR-02; DCmp-11 a DCmp-19; DSeq dos formulários e telas responsivas |
| Confiabilidade | RNF-010 a RNF-012 | Duas instâncias da aplicação; PostgreSQL gerenciado; monitoramento externo a cada minuto; backup diário com PITR; restauração testada antes de ciclos; rascunho persistido no servidor | Reduz indisponibilidade por falha de instância e permite recuperar dados e retomar um formulário após queda ou expiração | ADR-08, ADR-14; DImp-01; DCmp-03 e DCmp-04 (rascunho) e DCmp-09 (sessão); DSeq de sessão e rascunho |
| Segurança | RNF-001 a RNF-006 | HTTPS/TLS; RBAC por perfil e por escopo do registro; Spring Security e sessão no servidor; Argon2id e TOTP; CSRF; criptografia AES; vínculo confidencial em esquema próprio; auditoria encadeada por hash | A matriz de visibilidade deve ser aplicada na API, não apenas escondendo controles na SPA; cada barreira protege um risco distinto | ADR-07 a ADR-12; DImp-01; DCmp-01 (autenticação), DCmp-09 (sessão, CSRF e criptografia), DCmp-03, DCmp-04 e DCmp-07 (anonimato, vínculo confidencial e auditoria); DSeq de login, autorização e identidade confidencial |
| Manutenibilidade | RNF-026, RNF-028 | Back-end monolítico modular em camadas; módulos de domínio separados; parametrização na interface e no banco; API REST documentada em OpenAPI | Limita o impacto de mudanças e permite alterar perguntas, competências e regras por dados, sem novas versões | ADR-01, ADR-04; DPac-01; DCmp-01 a DCmp-09 |
| Flexibilidade / portabilidade | RNF-027 a RNF-029, RNF-035 | SPA responsiva; API independente da interface; SPA estática em contêiner; sessões compartilhadas no PostgreSQL; adição de instâncias sem mudança de código | Permite uso em navegadores e futura aplicação móvel, além de crescimento horizontal em instâncias e recursos | ADR-02, ADR-08, ADR-14; DImp-01; DCmp-11 a DCmp-19 |
| Protection / safety | RNF-024 | Validação textual antes do envio com lista parametrizável de termos ofensivos ou discriminatórios; alerta não bloqueante no componente da interface e confirmação explícita | Sinaliza risco psicológico sem retirar a decisão do emissor nem transformar o sistema em moderador absoluto | ADR-04/ADR-09 para encaminhamento da operação; DCmp-15 (alerta na tela), DCmp-03 (lista de termos) e DSeq de envio de feedback |

## 3. Segurança detalhada dos dados de feedback

### 3.1 Mecanismos LGPD

| Necessidade LGPD | Mecanismo | Racional arquitetural | Referências |
|---|---|---|---|
| Retenção e eliminação | Política parametrizada de retenção do RF-062 e RN-011; exclusão de dados do domínio após o prazo; backups com prazo próprio configurado e jogados fora ao término da retenção; registros de auditoria nas condições estabelecidas por lei e pelo risco | Impede que dados sejam mantidos indefinidamente e garante que a política também alcance cópias operacionais | RNF-005, RNF-011, RNF-032, RF-062, RN-011, ADR-11, ADR-12, ADR-14; DImp-01 |
| Consentimento e transparência | Aviso de privacidade exibido no primeiro acesso e nas novas versões (RF-053); não é usada como regra de base jurídica uma caixa de consentimento para tratamento exigido pela relação de emprego; mecanismo de apresentação registra que o aviso foi lido sem alterar o vínculo com respostas | O projeto separa transparência de consentimento indiscriminado e exige informação clara sobre categorias, finalidade e encarregado | RN-012, RF-053, RF-055, ADR-07; DCmp-07 e DCmp-19; DSeq de primeiro acesso |
| Direitos do titular | Endpoints próprios para acesso, correção, portabilidade e eliminação; fila de solicitações; anexação de registros de atendimento à auditoria; exceções legais tratadas pelo fluxo de UC-25 | Evita que atendimentos de titular sejam feitos por manipulação direta no banco e mantém responsabilidade e rastreabilidade | RF-056 a RF-061, UC-25, ADR-09, ADR-12; DCmp-07 e DCmp-19, com a interface `DadosDoTitular` nos módulos com dados pessoais; DSeq de exercício de direitos |
| Localização e fornecedores | Implantação em região do Brasil; sem transferência internacional do banco; contratação estrangeira exige mecanismo do art. 33 da LGPD e transparência no aviso | Reduz a exposição jurídica e técnica antes de o fornecedor ser escolhido | RNF-033, RNF-034, ADR-06, ADR-14; DImp-01 |

### 3.2 Identificação, confidencialidade e anonimato

- **Feedback identificado:** a resposta guarda o emissor e pode mostrar seu nome ao público autorizado pelo modo da avaliação.
- **Modo confidencial:** o conteúdo não guarda `avaliador_id` ou `emissor_id`. O vínculo emissor–resposta fica em `VinculoConfidencial`, em esquema próprio (`app_confidencial`) e cifrado com `K_vinculo`. A consulta é restrita ao RH, proibida ao RH que seja avaliado e registrada na auditoria antes da devolução.
- **Modo anônimo:** o conteúdo não cria pseudônimo ou vínculo com o emissor. A marcação de convite como respondido fica em transação separada da gravação da resposta, sem horário ou identificador de sessão associado ao conteúdo. O cadastro de quem não respondeu guarda apenas participação em registro separado.
- **Exibição agregada:** resultados só são devolvidos quando o mínimo de respondentes é atendido; o padrão é três.
- **Registros técnicos:** o Nginx não registra corpo nem identificador de sessão em endpoints de resposta; logs técnicos são separados de trilhas de auditoria e guardados por 30 dias. O registro de acesso do Marco Civil guarda usuário, data, hora e IP por pelo menos seis meses, sem ligar IP ao conteúdo anônimo.

Essas regras refletem a separação entre convite, vínculo e resposta do modelo ER. O impacto completo aparece em ADR-10 e ADR-12 e deve ser mostrado no componente de vínculo confidencial dos DCmp, no DSeq de responder avaliação e no DSeq de consultar identidade confidencial.

## 4. Aparição nos modelos

| Modelo | Elementos previstos para os mecanismos | Mecanismos cobertos |
|---|---|---|
| DImp-01 | Navegador; Nginx; duas instâncias da aplicação em contêineres OCI; PostgreSQL gerenciado; cofre de segredos; serviço de e-mail; canal de denúncias | TLS, disponibilidade, escalabilidade, backups, criptografia, separação da infraestrutura e sistemas externos |
| DCmp-01 a DCmp-09 | Autenticação/sessão, RBAC/escopo, vínculo confidencial, auditoria, caixa de saída, agendador e módulos do back-end | RBAC, criptografia de campos, anonimato, logs, backup/rotinas e manutenibilidade |
| DCmp-11 a DCmp-19 | SPA React, telas de login, formulários, painéis, histórico e privacidade | Responsividade, acessibilidade, rascunho, alertas de segurança e conservação de contexto do usuário |
| DSeq-01 a DSeq-29 | Sequências de componentes para login e segundo fator, acesso por perfil, resposta, consulta ao vínculo, auditoria e consolidação | Estado da sessão, autorização, separação das transações anônimas, auditoria e desempenho ponta a ponta |
| DSeq-31 a DSeq-33 | Operações de classe e contratos associados | Pré-condições de autorização, erros 401/403/404 e exceções da API |

Os modelos são artefatos distintos das issues #87, #97, #100 e #104. Esta seção define os requisitos que eles devem representar; não substitui os diagramas.

## 5. Decisões arquiteturais relacionadas

- **ADR-01:** SPA + API REST e monólito modular em camadas.
- **ADR-02:** React + TypeScript para o cliente.
- **ADR-03:** Nginx como TLS, cache estático e proxy reverso.
- **ADR-04:** Java 21 + Spring Boot 3.
- **ADR-05:** PostgreSQL 17 com esquemas e papéis separados.
- **ADR-06:** SMTP com caixa de saída e agendador.
- **ADR-07:** senha com Argon2id e TOTP para perfis de alto privilégio.
- **ADR-08:** sessão no servidor e cookie opaco.
- **ADR-09:** RBAC combinado com escopo do registro.
- **ADR-10:** desvinculação de avaliador e resposta.
- **ADR-11:** TLS, AES-256-GCM e gestão de chaves.
- **ADR-12:** trilha de auditoria encadeada por hash e logs de acesso.
- **ADR-13:** sistemas externos dentro e fora desta versão.
- **ADR-14:** contêineres OCI, região no Brasil e política de backup.

## 6. Relação com a Especificação Suplementar

Esta seção cobre as nove características solicitadas pela issue, inclusive *safety*: adequação funcional, desempenho, compatibilidade, usabilidade/capacidade de interação, confiabilidade, segurança, manutenibilidade, flexibilidade/portabilidade e proteção. O detalhamento de critérios de aceitação permanece na Especificação Suplementar: cada RNF citado nesta seção deve ser verificado pelo seu método próprio (teste, inspeção, análise ou demonstração).

## 7. Referências

- **Especificação Suplementar:** [Especificacao_Suplementar.md](../../especificacao/Especificacao_Suplementar.md), especialmente as seções 3 a 12.
- **Decisões arquiteturais:** [Decisoes_Arquiteturais.md](../Decisoes_Arquiteturais.md), ADR-01 a ADR-14.
- **Modelo de domínio:** [Modelo_Dominio_ER.md](../../modelagem/modelo-dados/Modelo_Dominio_ER.md).
- **Padrões dos modelos:** [Padroes.md](../Padroes.md).
- ISO/IEC 25010:2023 — Modelos de qualidade de produto e software.
- Lei nº 13.709/2018 — LGPD.
- Marco Civil da Internet, Lei nº 12.965/2014.
- OWASP. [Session Management Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Session_Management_Cheat_Sheet.html).
- OWASP. [Password Storage Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Password_Storage_Cheat_Sheet.html).
- [Diagramas de pacotes](../5-modelagem/n2-containers/DPac_Pacotes.md) (#90), seção "Pacotes que geram DCmp e ECBD": numeração dos DCmp por pacote.
- ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para alinhar as citações de DCmp deste documento à numeração dos pacotes do DPac (#90). Questão: Apêndice II, Seção II.10 ([Apêndice II](../../entrega/apendices/Apendice_II_Prompts_IA.md)).
- ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para revisar o PR #130 e citar a numeração dos DCmp pela seção do DPac, e não pelo número da tabela. Questão: Apêndice II, Seção II.11 ([Apêndice II](../../entrega/apendices/Apendice_II_Prompts_IA.md)).
