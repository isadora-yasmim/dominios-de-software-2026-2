# Seção 4.1 — Browser, servidor web, servidor de aplicação e HTTP

**Projeto:** Sistema Web de Feedback e Gestão de Competências (Trilha) · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Versão:** 1.0 · **Data:** 08/12/2026 · **Issue:** #84 · **Autora:** Verônica Ribeiro Oliveira Palmeira · **Revisor:** Davi Augusto Ferreira de Carvalho

| Item | Descrição |
|---|---|
| Tipo e natureza | Texto da seção 4 (ambiente operacional web), não é modelo do sistema |
| Propósito | Explicar o papel do browser, do servidor web (Nginx) e do servidor de aplicação (Spring Boot/Tomcat) e a estrutura do HTTP usada pela aplicação |
| Público-alvo | Docente/PO, equipe de desenvolvimento e integrantes do grupo |
| Uso no documento final | Seção 4.1 do PDF |
| Identificadores | Não define identificadores; cita ADR-02 a ADR-04 e requisitos da lista geral |

---

## 1. Objetivo e base

Esta seção explica o processamento de uma requisição web no ambiente definido pelas decisões arquiteturais: SPA React no browser, Nginx como servidor web e Java/Spring Boot com Tomcat embutido como servidor de aplicação ([ADR-02](../Decisoes_Arquiteturais.md), [ADR-03](../Decisoes_Arquiteturais.md) e [ADR-04](../Decisoes_Arquiteturais.md)). O conteúdo usa a semântica do HTTP definida pela RFC 9110, o cache pela RFC 9111 e o gerenciamento de estado por cookies pela RFC 6265.

## 2. Papéis dos componentes

| Componente | Responsabilidade nesta arquitetura | Não é responsabilidade dele |
|---|---|---|
| Browser | Executar React/TypeScript; montar formulário e estado visual; validar campos para feedback; enviar requisições a `/api/v1`; guardar o cookie de sessão; exibir respostas HTTP e estados de carregamento/erro | Decidir autorização ou persistir a fonte de verdade. Validações do browser podem ser contornadas |
| Servidor web — Nginx | Ser único ponto de entrada público; terminar TLS; redirecionar HTTP para HTTPS; servir a SPA em arquivos estáticos; aplicar cache; encaminhar `/api/` ao Tomcat; aplicar cabeçalhos de segurança e limitar tentativas de login | Executar regras de domínio ou acessar feedbacks diretamente no PostgreSQL |
| Servidor de aplicação — Spring Boot/Tomcat | Autenticar e manter sessão; aplicar RBAC e escopo; validar dados; executar casos de uso; gravar PostgreSQL; produzir respostas JSON/OpenAPI; aplicar autorização antes de devolver dados | Servir o bundle como seu único processo HTTP público ou fazer criptografia apenas no frontend |
| PostgreSQL | Persistir domínio, sessão, caixa de saída e trilha; aplicar separação por esquemas e papéis; executar as transações do negócio | Interpretar métodos HTTP ou enviar respostas ao browser |

**Processo de uma requisição.** O browser resolve o nome do sistema, abre uma conexão TLS 1.2 ou 1.3 com o Nginx e envia uma mensagem HTTP. O Nginx decide entre servir um arquivo estático ou encaminhar a API ao Spring Boot. Na API, o Spring Security verifica sessão, CSRF, perfil e escopo. Depois, o módulo executa a regra de negócio e uma transação no PostgreSQL, e cria uma resposta HTTP. O Nginx entrega essa resposta ao browser, que atualiza a SPA ou mostra um erro.

**Figura 1 — Processamento ponta a ponta de uma requisição HTTP.** A referência oficial no texto é “Figura 1”, e os elementos correspondem à stack dos ADR.

```mermaid
sequenceDiagram
    actor Usuario
    participant B as Browser — React/TypeScript
    participant N as Servidor web — Nginx
    participant A as Servidor de aplicação — Spring Boot/Tomcat
    participant P as PostgreSQL

    Usuario->>B: Preenche e envia feedback
    B->>N: POST /api/v1/feedbacks<br/>JSON + Cookie + X-XSRF-TOKEN
    N->>N: Valida HTTPS, cabeçalhos e limite de requisições
    N->>A: Encaminha POST /api/v1/feedbacks
    A->>A: Valida sessão, CSRF, perfil e escopo
    A->>P: Grava feedback e trilha na transação
    P-->>A: Confirma transação
    A-->>N: 201 Created + Location + JSON
    N-->>B: Resposta HTTPS
    B-->>Usuario: Confirma envio ou mostra erro

    Note over B,A: Todas as regras HTTP também podem ser chamadas pela API
    Note over N,A: TLS termina no Nginx; tráfego interno usa TLS
```

**Legenda da Figura 1:** `B` representa o browser; `N`, o servidor web; `A`, o servidor de aplicação; `P`, o banco de dados. A resposta é construída pelo servidor de aplicação e transportada pelo Nginx até o browser.

## 3. Estrutura das mensagens HTTP

### 3.1 Requisição

Uma requisição HTTP contém uma linha inicial, cabeçalhos e, opcionalmente, corpo. Exemplo de envio de feedback:

```http
POST /api/v1/feedbacks HTTP/1.1
Host: feedback.empresa.example
Content-Type: application/json
Accept: application/json
Cookie: SESSION=<identificador-opaco>
X-XSRF-TOKEN: <token-csrf>
Content-Length: 142

{
  "colaboradorId": "550e8400-e29b-41d4-a716-446655440000",
  "tipo": "CONSTRUTIVO",
  "texto": "Entregar o relatório até sexta-feira",
  "visibilidade": "MINIMA"
}
```

- **Linha inicial:** método `POST`, alvo `/api/v1/feedbacks` e versão HTTP `1.1`.
- **Cabeçalhos:** metadados da conexão e da representação. `Host` identifica o sistema virtual; `Content-Type` declara o JSON; `Accept` informa o formato desejado; `Cookie` envia a sessão; `X-XSRF-TOKEN` prova a intenção da alteração.
- **Corpo:** representação enviada. Não aparece em métodos que não exigem recurso, como `GET` e `DELETE`.

### 3.2 Resposta

```http
HTTP/1.1 201 Created
Content-Type: application/json
Location: /api/v1/feedbacks/f7a1b23c
Cache-Control: no-store
Content-Length: 96

{
  "id": "f7a1b23c",
  "status": "ENVIADO",
  "confirmadoEm": "2026-12-08T13:40:00-03:00"
}
```

- **Linha inicial:** versão HTTP, código de status e frase explicativa.
- **Cabeçalhos:** formato, localização do novo recurso, política de cache e tamanho da representação.
- **Corpo:** dados ou detalhes do erro. Em respostas a `HEAD` e em alguns casos a `204`, não há corpo.

A RFC 9110 também exige que cabeçalhos e linhas tenham significado independentemente da forma visual da SPA; os mesmos status podem ser usados pela interface web e por um futuro aplicativo móvel.

## 4. Métodos HTTP e exemplos

| Método | Semântica | Exemplo no sistema | Status típico | Idempotência |
|---|---|---|---|---|
| `GET` | Lê uma representação, sem alterar o recurso | Buscar o histórico ou o painel consolidado | 200; 401; 403; 404 | Sim |
| `POST` | Cria recurso ou inicia uma operação controlada | Enviar feedback, criar ciclo, abrir solicitação LGPD | 201; 202; 400; 401; 403; 409 | Não garantida |
| `PUT` | Substitui integralmente uma representação | Redefinir questionário completo ou perfil | 200/204; 400; 404; 409 | Sim |
| `PATCH` | Aplica alteração parcial | Alterar uma competência ou o prazo de um ciclo | 200/204; 400; 404; 409 | Normalmente deve ser implementada como idempotente |
| `DELETE` | Solicita eliminação ou desativação conforme o modelo | Solicitar exclusão do titular ou desativar competência | 200/204; 401; 403; 404 | Sim |
| `HEAD` | Mesmo cabeçalho de `GET`, sem corpo | Verificar se o recurso existe ou se houve alteração | 200; 404 | Sim |
| `OPTIONS` | Descobre métodos e opções permitidas | Preflight CORS feito pelo browser | 204; 2xx | Sim |

Exemplos de endpoints:

- `GET /api/v1/feedbacks/{id}` retorna o feedback ao receptor, emissor ou gestor autorizado; fora do escopo, devolve `404` para não confirmar a existência do identificador.
- `POST /api/v1/feedbacks` cria o feedback e aplica a visibilidade mínima.
- `PUT /api/v1/ciclos/{id}/questionario` substitui o questionário completo.
- `PATCH /api/v1/ciclos/{id}` altera apenas prazo ou estado permitido.
- `DELETE /api/v1/titulares/{id}/dados` inicia o fluxo LGPD; não apaga direto tudo que tenha exceção legal.
- `OPTIONS /api/v1/feedbacks` permite ao browser consultar a configuração CORS antes de uma alteração de origem.

Na implementação, `GET` não altera dados; o número de respostas em painel é calculado pelo servidor. `POST` usado para enviar feedback não é reenviado pelo browser como nova criação após retry sem chave idempotente. Operações futuras críticas podem usar identificador de idempotência em cabeçalho, mas isto não substitui a regra de negócio.

## 5. Cabeçalhos relevantes

| Cabeçalho | Direção | Uso no sistema | Observação |
|---|---|---|---|
| `Host` | Requisição | Roteamento do nome do sistema no Nginx | Obrigatório em HTTP/1.1 |
| `Content-Type` | Requisição/resposta | Declara JSON, CSV ou arquivo | O servidor valida o valor, não confia apenas no frontend |
| `Accept` | Requisição | Solicita `application/json` | O servidor pode devolver `406` se não houver representação suportada |
| `Authorization` | Requisição | Futura sessão móvel por `Bearer <token-opaco>` | A versão web usa principalmente cookie opaco; o cabeçalho não é usado para guardar senha |
| `Cookie` | Requisição | Envia `SESSION=<id-opaco>` | Cookie com `HttpOnly`, `Secure` e `SameSite=Strict` |
| `Set-Cookie` | Resposta | Cria ou troca a sessão após login | Evita expor o identificador a JavaScript; também pode controlar `Path` e `Max-Age` |
| `Cache-Control` | Resposta | Dados pessoais usam `no-store`; arquivos estáticos com hash usam cache longo | A RFC 9111 define diretivas de cache; não cachear painel ou feedback como recurso público |
| `ETag`/`If-Match` | Requisição/resposta | Evolução para concorrência em edição de ciclo | Pode evitar perda de alteração em implementação futura |
| `Origin`/`Access-Control-*` | Requisição/resposta | Permitindo somente origem da SPA e métodos necessários | Preflight CORS usa `OPTIONS`; não usar `*` com credenciais |
| `X-XSRF-TOKEN` | Requisição | Protege alterações contra CSRF | O Spring Security verifica o token em `POST`, `PUT`, `PATCH` e `DELETE` |
| Cabeçalhos de segurança | Resposta | `HSTS`, `CSP`, `nosniff`, `Referrer-Policy`, `Permissions-Policy` | Aplicados pelo Nginx conforme ADR-03 |

**Cache.** Os arquivos React com nome com *hash* podem ser cacheados por longo prazo. `/api/v1/feedbacks`, `/api/v1/painel` e dados pessoais recebem `Cache-Control: no-store`, porque cache intermediário poderia expor conteúdo ao usuário errado.

**CORS.** Como browser e API estão sob o mesmo domínio através do Nginx, o cookie `SameSite=Strict` e o CORS simples atendem à primeira versão. Caso o futuro aplicativo móvel ou outra origem acesse a API, o servidor deve publicar uma lista explícita de origens, métodos e cabeçalhos; não deve retornar coringa combinado com credenciais.

## 6. Códigos de status usados pela aplicação

| Faixa | Uso no sistema | Exemplos |
|---|---|---|
| `2xx` | Operação concluída com sucesso | `200 OK` em leitura/atualização; `201 Created` ao criar feedback; `204 No Content` ao encerrar ciclo ou salvar rascunho sem corpo; `202 Accepted` em operações assíncronas futuras |
| `3xx` | Indica redirecionamento; fora de API, o Nginx leva HTTP para HTTPS | `301/308` redirecionam porta 80 para 443; não usar 3xx para mascarar erro de acesso |
| `4xx` | Erro do cliente ou autorização necessária | `400` JSON/campo inválido; `401` sessão ausente, expirada ou inválida; `403` perfil sem permissão; `404` registro fora do escopo; `409` estado incompatível; `422` representação sintática válida, mas semânticamente inválida; `429` excesso de tentativas de login |
| `5xx` | Falha do servidor ou dependência | `500` erro interno sem conteúdo sensível; `502` Nginx não alcança instância; `503` indisponibilidade planejada ou sem instâncias; `504` timeout de aplicação/dependência |

Erros da API seguem `application/problem+json`, conforme RFC 9457, sem revelar identificadores existentes em chamadas não autorizadas. O formato contém tipo, título, status e instância operacional; detalhes seguros podem indicar quais campos corrigir.

## 7. Segurança, desempenho e verificabilidade

- **TLS:** o Nginx aceita somente TLS 1.2 e 1.3. HTTP sem criptografia é redirecionado, como exige RNF-004.
- **Autorização:** sessão, CSRF, perfil RBAC e escopo são verificadas no back-end. A SPA só esconde menus por usabilidade, conforme ADR-09.
- **Desempenho:** cache estático reduz conteúdo entregue pelo aplicativo; a consolidação é no back-end; mais instâncias são acrescentadas sem reescrever API, atendendo RNF-008, RNF-009 e RNF-029.
- **LGPD e anonimato:** respostas anônimas usam duas transações; o vínculo confidencial é consultado por serviço próprio; a auditoria não associa resposta anônima ao usuário. O DImp-01, os DCmp e os DSeq devem representar esses componentes.
- **Erros:** respostas `401`, `403`, `404` e `429` têm comportamento previsível e não vazam detalhes técnicos ou pessoais.

## 8. Rastreabilidade

| Elemento desta seção | Arquitetura/Requisitos | Modelo previsto |
|---|---|---|
| Nginx, TLS e proxy | ADR-03; RNF-004, RNF-008, RNF-029 | DImp-01; DSeq de requisição HTTP |
| React no browser | ADR-02; RNF-016 a RNF-023, RNF-027 | DCmp-11 a DCmp-19 |
| Spring Boot/Tomcat | ADR-04; RNF-001, RNF-006, RNF-028 | DCmp-01 a DCmp-09; DSeq de componentes |
| Sessão/cookie/CSRF | ADR-08; RNF-006, RNF-012 | DCmp-01 (autenticação) e DCmp-09 (sessão e CSRF); DSeq de login e envio |
| RBAC e escopo | ADR-09; RNF-001, RNF-002 | DCmp-09 (perfil) e DCmp-01 a DCmp-08 (escopo); DSeq de acesso; CTR de operações |
| Anonimato/confidencialidade | ADR-10, ADR-12; RNF-003, RNF-005 | DCmp-03, DCmp-04 e DCmp-07; DSeq de resposta e consulta de identidade |
| API REST | ADR-01; RNF-028 | DCmp-01 a DCmp-09; DSeq das operações |

## 9. Referências

- FIELDING, R. et al. [RFC 9110 — HTTP Semantics](https://www.rfc-editor.org/rfc/rfc9110). 2022. Métodos, cabeçalhos, status e semântica HTTP.
- FIELDING, R.; RESCHKE, J. [RFC 9111 — HTTP Caching](https://www.rfc-editor.org/rfc/rfc9111). 2022. Diretivas de cache.
- IETF. [RFC 6265 — HTTP State Management Mechanism](https://www.rfc-editor.org/rfc/rfc6265). 2011. Cookies.
- IETF. [RFC 9457 — Problem Details for HTTP APIs](https://www.rfc-editor.org/rfc/rfc9457). 2023. Respostas de erro padronizadas.
- WHATWG. [Fetch Standard](https://fetch.spec.whatwg.org/) — CORS e processamento de requisições feitas pelo browser.
- [Decisões arquiteturais e stack tecnológica](../Decisoes_Arquiteturais.md), ADR-02 a ADR-12 e ADR-14.
- [Diagramas de pacotes](../5-modelagem/n2-containers/DPac_Pacotes.md) (#90), seção "Pacotes que geram DCmp e ECBD": numeração dos DCmp por pacote.
- ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para alinhar as citações de DCmp deste documento à numeração dos pacotes do DPac (#90). Questão: Apêndice II, Seção II.10 ([Apêndice II](../../entrega/apendices/Apendice_II_Prompts_IA.md)).
- ANTHROPIC. Claude Code (modelo Claude Opus 5.5). Disponível em: https://claude.com/claude-code. Acesso em: 08 dez. 2026. Usado para revisar o PR #130 e citar a numeração dos DCmp pela seção do DPac, e não pelo número da tabela. Questão: Apêndice II, Seção II.11 ([Apêndice II](../../entrega/apendices/Apendice_II_Prompts_IA.md)).
