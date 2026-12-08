# Seção 4.3 — Sessão e manutenção de estado na aplicação web

**Projeto:** Sistema Web de Feedback e Gestão de Competências (Trilha) · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Versão:** 1.0 · **Data:** 08/12/2026 · **Issue:** #86 · **Autora:** Verônica Ribeiro Oliveira Palmeira · **Revisora:** Isadora Yasmim da Silva

| Item | Descrição |
|---|---|
| Tipo e natureza | Texto da seção 4 (ambiente operacional web), não é modelo do sistema |
| Propósito | Explicar como a aplicação mantém estado sobre o HTTP (cookies, sessão no servidor, TOTP, expiração, revogação e CSRF) e por que a solução dos ADR foi escolhida |
| Público-alvo | Docente/PO, equipe de desenvolvimento e integrantes do grupo |
| Uso no documento final | Seção 4.3 do PDF |
| Identificadores | Não define identificadores; cita ADR-07 a ADR-12 e as telas T-01 a T-04 |

---

## 1. Por que o HTTP precisa de estado

O HTTP é um protocolo sem estado: cada requisição contém as informações necessárias para que o servidor a interprete, mas a especificação não associa sozinha uma requisição à anterior [RFC 9110]. Para o sistema de feedback, a SPA precisa manter o contexto do usuário entre login, carregamento do formulário, rascunho, envio e consulta do histórico.

Sem uma sessão, a API não poderia distinguir um colaborador de outro, verificar seus perfis, recuperar rascunhos ou impedir que o usuário alterasse registros fora do seu escopo. Estado deve ser guardado no mínimo necessário: usuário, perfis, momento da autenticação, último acesso, conclusão do segundo fator e identificadores técnicos para revogação. O conteúdo pessoal do feedback não deve ser incluído no registro da sessão.

**Figura 1 — Estados principais da sessão.**

```mermaid
stateDiagram-v2
    [*] --> Anonima
    Anonima --> CredenciaisValidas: senha aceita
    CredenciaisValidas --> Segundofator: perfil RH ou administrador
    CredenciaisValidas --> Autenticada: perfil colaborador/gestor sem 2FA
    Segundofator --> Autenticada: TOTP ou código de recuperação
    CredenciaisValidas --> Anonima: falha ou limite de tentativas
    Segundofator --> Anonima: falha ou limite de tentativas
    Autenticada --> Expirada: 1 h sem atividade
    Autenticada --> Expirada: 24 h de duração
    Autenticada --> Revogada: logout, desligamento ou troca de senha
    Expirada --> Anonima
    Revogada --> Anonima
```

**Legenda da Figura 1:** a sessão só se torna autenticada após o primeiro fator e, quando necessário, o segundo. Encerrar a sessão limpa o estado no servidor e exige nova autenticação.

## 2. Mecanismos de manutenção de estado

| Mecanismo | Onde fica o estado | Vantagens | Riscos e limitações | Uso nesta arquitetura |
|---|---|---|---|---|
| Cookie | Identificador no browser; dados no servidor ou em token assinado | Integração natural com o browser, suporte a atributos de segurança e revogação | Roubo do identificador, fixação de sessão, CSRF em origens não confiáveis | Cookie opaco escolhido para a versão web |
| Sessão no servidor | Dados no PostgreSQL ou memória; browser recebe identificador | Revogação imediata, limites de tempo centralizados e dados sensíveis fora do browser | Dependência de persistência; banco consultado por requisição; aplicação deve escalar sem memória local | Escolha oficial: Spring Session JDBC no PostgreSQL |
| JWT | Declarações podem ficar no token guardado no cliente | Dispensa consulta de parte do estado e facilita integrações distribuídas | Não é fácil revogar antes do vencimento; segredos/expiração mal configurados; payload não é criptografado por assinatura | Não usado como sessão web; rejeitado no ADR-08 |
| Armazenamento no cliente | `localStorage`, `sessionStorage`, estado React ou cookie legível por JavaScript | Persistência conveniente e acesso rápido | Exposição a XSS, indisponibilidade em modo privado, perda de controle do servidor | Apenas estado visual/rascunho protegido pela API; não guarda credenciais ou sessão |

### 2.1 Cookie

RFC 6265 define cookies como mecanismo de estado associado ao domínio e ao caminho. Esta aplicação usa o nome lógico `SESSION` com um identificador aleatório e opaco; o browser não deve interpretar ou mostrar esse identificador.

O cookie é configurado como:

```http
Set-Cookie: SESSION=<identificador-aleatorio>; Path=/api; Secure; HttpOnly; SameSite=Strict
```

- `HttpOnly`: impede leitura por JavaScript e reduz o impacto de XSS.
- `Secure`: envia o cookie somente por HTTPS.
- `SameSite=Strict`: impede envio em navegação/artefato externo de origem cruzada.
- `Path=/api`: limita o caminho no qual o cookie é enviado.

### 2.2 Sessão no servidor

Após o login bem-sucedido, o Spring Session JDBC cria a sessão no PostgreSQL. Os dados incluem pelo menos:

- identificador aleatório da sessão;
- usuário autenticado;
- perfis vigentes;
- momento de criação;
- último acesso;
- conclusão do segundo fator;
- marcações necessárias à revogação.

A sessão não guarda texto de feedback nem dados pessoais além do necessário à autenticação e autorização. A conexão da API com o banco permite que a sessão funcione em duas ou mais instâncias sem depender da memória do Tomcat.

### 2.3 Tokens JWT

Um JWT assinado pode transportar identidade e perfis sem consulta ao banco. Porém, uma assinatura prova integridade, não criptografa o conteúdo. Um token armazenado em `localStorage` pode ser lido por qualquer script injetado na SPA, e um token expira apenas no horário codificado nele.

Por isso o ADR-08 rejeita JWT em `localStorage` e em cookie web desta versão. Mesmo um JWT em cookie continua difícil de revogar imediatamente em caso de desligamento, troca de senha ou suspeita de roubo. Para o futuro aplicativo móvel, a arquitetura prevê um **token opaco**, não um JWT: o valor identifica uma sessão guardada no PostgreSQL e pode ser revogado pelo servidor.

### 2.4 Armazenamento no cliente

A SPA pode manter estado visual do usuário, como aba selecionada, mensagens já exibidas e texto ainda não enviado. O rascunho não deve viver somente no `sessionStorage` ou `localStorage`, porque o RNF-012 exige recuperação após fechar o navegador e expiração da sessão. O projeto salva o rascunho no back-end e mantém no cliente apenas cópia temporária ou conteúdo não confirmado.

Dados sensíveis não devem ser duplicados em cache público. O cache da API usa `Cache-Control: no-store`, e o storage de desenvolvimento não recebe senha, cookie ou segredo TOTP.

## 3. Login com verificação em duas etapas

### 3.1 Tela T-01 — login

Na tela T-01, o usuário informa e-mail corporativo e senha. O campo aceita colar e gerenciador de senhas. O servidor calcula o hash Argon2id da senha e verifica sem revelar se o e-mail existe em mensagens de erro.

Se o primeiro fator falhar:

- o servidor aplica espera crescente entre 30 segundos e 1 hora;
- cada novo login bem-sucedido zera a contagem;
- após 100 falhas consecutivas, o autenticador é desativado até ser vinculado novamente por redefinição.

O limite por conta dificulta tentativa automatizada sem bloquear o sistema por tentativa contra terceiros.

### 3.2 Tela T-02 — verificação em duas etapas

Para perfil RH ou administrador, o login passa pela tela T-02:

1. O servidor cria uma etapa ainda não autenticada.
2. O usuário informa um código TOTP de 6 dígitos de aplicativo autenticador.
3. Em alternativa, o usuário usa um código de recuperação de uso único.
4. O segredo TOTP fica cifrado; os códigos de recuperação ficam em hash Argon2id ou mecanismo equivalente.
5. Ao sucesso, o servidor troca o identificador da sessão e eleva o estado para autenticado.

O segundo fator não substitui a autorização por perfil ou por escopo: depois da autenticação, cada endpoint volta a aplicar RBAC e a relação do usuário com o registro.

### 3.3 Tela T-03 — erro de login

A tela T-03 usa mensagem clara e acessível: não deve informar se o e-mail está cadastrado. Ela indica erro e próxima ação sem revelar detalhes técnicos. WCAG 3.3.1 e 3.3.3 exigem descrição do erro e sugestão de correção, enquanto o backend continua ocultando dados de segurança.

### 3.4 Tela T-04 — primeiro acesso

Depois da autenticação, o sistema pode mostrar T-04 uma vez por versão do aviso de privacidade. A tela explica como os dados são tratados e oferece os direitos do titular. Essa apresentação não substitui uma base jurídica e não cria consentimento automático; ela é transparência sobre o tratamento da relação de trabalho, conforme LGPD e ADR-07.

O registro de que o aviso foi exibido deve guardar apenas o necessário à obrigação de transparência. Ele não pode ser vinculado ao conteúdo de uma resposta anônima nem permitir reidentificação pelo log.

## 4. Ciclo de vida da sessão

| Evento | Tratamento no servidor | Resultado para o cliente |
|---|---|---|
| Login | Valida credenciais; exige TOTP quando necessário; cria sessão no PostgreSQL | `Set-Cookie: SESSION` opaco; troca o identificador |
| Requisição | Busca sessão por identificador; compara último acesso e duração | Continua a operação ou recebe `401` |
| Inatividade de 1 h | Remove ou invalida sessão | SPA volta ao login e pode recuperar o rascunho |
| Duração de 24 h | Remove ou invalida sessão | Login novo; duração não pode ser estendida indefinidamente |
| Elevação de privilégio | Troca o identificador da sessão | Nova sessão com segundo fator concluído |
| Logout | Apaga sessão no banco | Cookie pode ser removido pelo `Set-Cookie` |
| Desligamento/troca de senha | Revoga todas as sessões do usuário | Requisições seguintes recebem `401` |
| Falha de banco | Não cria sessão autenticada e não aceita identidade implícita | Erro seguro; usuário não recebe dados parciais |

A sessão deve ser renovada após autenticação e elevação de privilégio para impedir fixação de sessão. Revogar todas as sessões significa apagar ou invalidar os registros no Spring Session JDBC, não apenas esconder o botão de logout na SPA.

## 5. Proteção contra CSRF e captura

1. `HttpOnly` impede leitura do cookie por JavaScript.
2. `Secure` exige HTTPS, e o Nginx aceita somente TLS 1.2/1.3.
3. `SameSite=Strict` reduz o envio automático em requisições externas.
4. `POST`, `PUT`, `PATCH` e `DELETE` incluem `X-XSRF-TOKEN` no cabeçalho, conferido pelo Spring Security.
5. O backend valida origem/destino e não aceita identidade apenas por perfil escondido na SPA.
6. Os dados da sessão são centralizados e revogáveis; o browser não recebe perfis em campo editável.
7. A CSP e os cabeçalhos aplicados pelo Nginx reduzem a superfície de XSS.

O CSRF não rouba a sessão diretamente: ele tenta induzir o browser a executar uma operação usando o cookie já autenticado. O cookie `SameSite=Strict` e o token são barreiras complementares. O backend continua aplicando autorização por perfil e escopo, porque o cookie sozinho não prova legitimidade da ação.

## 6. LGPD e privacidade da sessão

- **Minimização:** a sessão guarda identificadores e fatos técnicos necessários à autenticação, não o conteúdo de feedback.
- **Controle de acesso:** perfis e escopo são aplicados no servidor; a interface não altera autorização.
- **Expiração e revogação:** 1 hora de inatividade e 24 horas de duração reduzem exposição; desligamento e redefinição de senha revogam sessões.
- **Rascunhos:** ficam no servidor e são visíveis ao autor, de acordo com RNF-012 e RNF-002.
- **Registro de acesso:** login, logout e expiração podem guardar usuário, data, hora e IP por seis meses se o sistema operar como SaaS, sem ligar esses dados ao conteúdo anônimo.
- **Cookies:** a apresentação deve informar a finalidade técnica da sessão no aviso de privacidade. A sessão não deve usar cookie para rastreamento publicitário ou perfilar o colaborador.
- **Anonimato:** o identificador da sessão não pode aparecer junto ao conteúdo ou ao vínculo da resposta anônima nos logs exigidos pelo ADR-10.
- **Retenção:** registros técnicos ficam pelo prazo definido na política; auditoria e registros legais seguem seus prazos próprios.

## 7. Coerência com ADR e seção 3

| Mecanismo desta seção | ADR | RNF e seção 3 |
|---|---|---|
| Senha, TOTP e recuperação | ADR-07 | RNF-006, RNF-021 e RNF-022; autenticação acessível e resistente |
| Cookie opaco e sessão PostgreSQL | ADR-08 | RNF-006, RNF-012 e RNF-029; sessão revogável e escalável |
| RBAC e escopo | ADR-09 | RNF-001 e RNF-002; controle aplicado na API |
| Criptografia do segredo TOTP e códigos em hash | ADR-11 | RNF-004; dados sensíveis em repouso |
| Anonimato e logs | ADR-10 e ADR-12 | RNF-003 e RNF-005; sessão separada da resposta |
| Duas instâncias da API | ADR-14 | RNF-010 e RNF-029; estado não preso à memória do Nginx/Tomcat |

Portanto, a sessão é coerente com a seção 3: é apenas um elemento da cadeia de segurança, não substitui criptografia, RBAC, auditoria ou desvinculação avaliador–resposta.

## 8. Rastreabilidade de implementação

- **DImp-01:** cookie chega ao navegador pela borda HTTPS; sessão reside no PostgreSQL gerenciado.
- **DCmp-01 e DCmp-09:** autenticação (`organizacao`) e sessão e CSRF (`compartilhado`), conforme o DPac (#90).
- **DCmp-11, DCmp-13 e DCmp-19:** chamadas assíncronas da SPA (`nucleo`), telas T-01 a T-03 (`acesso`) e T-04 (`privacidade`).
- **DSeq:** login, segundo fator, expiração, logout e revogação de sessões.
- **EOBD/DCla:** atributos da sessão, senha, TOTP e contagem de falhas.
- **CTR:** pré-condições que exigem sessão válida e perfil autorizado.

## 9. Referências

- FIELDING, R. et al. [RFC 9110 — HTTP Semantics](https://www.rfc-editor.org/rfc/rfc9110). 2022.
- IETF. [RFC 6265 — HTTP State Management Mechanism](https://www.rfc-editor.org/rfc/rfc6265). 2011.
- IETF. [RFC 6238 — TOTP: Time-Based One-Time Password Algorithm](https://www.rfc-editor.org/rfc/rfc6238). 2011.
- NIST. [SP 800-63B-4 — Digital Identity Guidelines](https://pages.nist.gov/800-63-4/sp800-63b.html). 2025.
- OWASP. [Session Management Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Session_Management_Cheat_Sheet.html).
- OWASP. [Cross-Site Request Forgery Prevention Cheat Sheet](https://cheatsheetseries.owasp.org/cheatsheets/Cross-Site_Request_Forgery_Prevention_Cheat_Sheet.html).
- [Decisões arquiteturais e stack tecnológica](../Decisoes_Arquiteturais.md), ADR-07 a ADR-12.
- [Protótipo](../../prototipacao/Prototipo.md), telas T-01 a T-04.
- [Diagramas de pacotes](../5-modelagem/n2-containers/DPac_Pacotes.md) (#90), seção "Pacotes que geram DCmp e ECBD": numeração dos DCmp por pacote.
- ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para alinhar as citações de DCmp deste documento à numeração dos pacotes do DPac (#90). Questão: Apêndice II, Seção II.10 ([Apêndice II](../../entrega/apendices/Apendice_II_Prompts_IA.md)).
- ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para revisar o PR #130 e citar a numeração dos DCmp pela seção do DPac, e não pelo número da tabela. Questão: Apêndice II, Seção II.11 ([Apêndice II](../../entrega/apendices/Apendice_II_Prompts_IA.md)).
