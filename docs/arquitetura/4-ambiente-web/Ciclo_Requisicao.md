# Seção 4.2 — Ciclo completo de uma requisição e formas de invocação

**Projeto:** Sistema Web de Feedback e Gestão de Competências (Trilha) · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Versão:** 1.0 · **Data:** 08/12/2026 · **Issue:** #85 · **Autora:** Verônica Ribeiro Oliveira Palmeira · **Revisor:** Davi Augusto Ferreira de Carvalho

| Item | Descrição |
|---|---|
| Tipo e natureza | Texto da seção 4 (ambiente operacional web), com diagramas de sequência ilustrativos; não é modelo do sistema |
| Propósito | Acompanhar o ciclo completo de uma requisição (DNS, TCP/TLS, Nginx, Spring Boot, PostgreSQL e renderização) e as formas de invocação da aplicação, usando o UC-08 como fio condutor |
| Público-alvo | Docente/PO, equipe de desenvolvimento e integrantes do grupo |
| Uso no documento final | Seção 4.2 do PDF |
| Identificadores | Não define identificadores; cita UC-08, UC-30, UC-31 e ADR-02 a ADR-14 |

---

## 1. Caso fio condutor: UC-08 Registrar feedback

Esta seção acompanha o caso mais frequente do sistema: um gestor informa o colaborador observado, escolhe o fato e o tipo do feedback, revisa os campos e envia o registro informal identificado ([UC-08 Registrar feedback](../../modelagem/casos-de-uso/completos/UC-08_Registrar_Feedback.md)). A sequência usa a stack definida em #80: browser com SPA React/TypeScript, Nginx, Java 21/Spring Boot 3/Tomcat, PostgreSQL e provedor de e-mail.

O resultado do ciclo é o feedback enviado, o rascunho removido, a trilha de auditoria registrada e uma notificação interna criada para o receptor. Cada etapa abaixo representa trabalho real do sistema e permite relacionar invocação, processamento e resultado.

## 2. DNS: resolução do nome

Antes da mensagem HTTP, o browser precisa transformar o nome do sistema em endereço IP:

1. A SPA usa uma URL HTTPS, por exemplo `https://feedback.empresa.example/formulario`.
2. O browser consulta cache local, resolver operacional e DNS recursivo.
3. A resposta DNS fornece o endereço do balanceador ou do nó do Nginx.
4. Falhas de resolução produzem erro no browser (`DNS_PROBE_*`, ERR_NAME_NOT_RESOLVED); nenhuma requisição chega ao servidor de aplicação.

O DNS não autentica o destino nem executa regras do sistema. TLS e o certificado verificam o nome na conexão HTTPS. Os registros da aplicação não devem depender do endereço IP do cliente, exceto pelo registro de acesso do Marco Civil previsto na arquitetura.

## 3. Conexão TCP e handshake TLS

Depois da resolução:

1. O browser abre TCP com o endereço resolvido na porta 443.
2. A negociação TCP completa o handshake de três vias (SYN, SYN-ACK, ACK).
3. O cliente inicia TLS. O Nginx oferece TLS 1.2 ou 1.3, valida o certificado e negocia os parâmetros criptográficos.
4. A aplicação só aceita HTTP sobre essa conexão segura. HTTP na porta 80 é redirecionado pelo Nginx para HTTPS, conforme ADR-03.

Uma falha TCP ou TLS impede o envio da requisição. Uma falha de certificado não deve ser contornada pelo software: o browser informa o problema ao usuário. Depois do handshake, o browser envia a mensagem HTTP criptografada.

## 4. Fluxo completo para enviar o feedback

**Figura 1 — Ciclo completo da requisição de envio do feedback.**

```mermaid
sequenceDiagram
    actor Gestor as Emissor (gestor)
    participant DNS as Resolver/DNS
    participant B as Browser — React/TypeScript
    participant N as Nginx
    participant S as Spring Boot/Tomcat
    participant DB as PostgreSQL

    Gestor->>B: Acessa feedback.empresa.example
    B->>DNS: Consulta DNS do domínio
    DNS-->>B: IP do Nginx
    B->>N: TCP + TLS 1.2/1.3
    N-->>B: Conexão HTTPS estabelecida
    B->>N: GET /api/v1/feedbacks/formulario
    N->>S: Proxy GET /api/v1/feedbacks/formulario
    S->>DB: Consulta receptor, fatos e competências
    DB-->>S: Dados autorizados
    S-->>N: 200 OK + JSON
    N-->>B: 200 OK + JSON
    B-->>Gestor: Renderiza HTML/CSS e componentes React

    Gestor->>B: Preenche receptor, tipo, fatos e texto
    B->>S: PATCH /api/v1/feedbacks/{id}/rascunho
    S->>DB: Salva rascunho cifrado/privado
    DB-->>S: Rascunho persistido
    S-->>B: 204 No Content

    Gestor->>B: Confirma envio
    B->>N: POST /api/v1/feedbacks + Cookie + CSRF
    N->>S: Proxy POST /api/v1/feedbacks
    S->>S: Sessão, CSRF, RBAC e escopo
    S->>DB: Transação: Feedback + Fatos + Competências + Auditoria
    DB-->>S: Commit confirmado
    S-->>N: 201 Created + Location + JSON
    N-->>B: 201 Created
    B-->>Gestor: Feedback enviado; atualização assíncrona da interface
```

**Legenda da Figura 1:** `DNS` resolve o destino; `B` é o browser; `N` termina TLS e encaminha a API; `S` executa regras e autorização; `DB` persiste feedback e trilha. Cada seta é uma operação observável ou uma troca de mensagem.

### 4.1 Preparação da página

Ao carregar a SPA ou abrir o formulário, o browser pode resolver arquivos estáticos pelo Nginx:

- `GET /` devolve o HTML da SPA;
- `GET /assets/app.<hash>.js` devolve JavaScript, com cache longo por nome com hash;
- `GET /assets/app.<hash>.css` devolve CSS;
- chamadas assíncronas `fetch()` consultam `/api/v1/...` e recebem JSON.

HTML fornece a estrutura semântica, CSS define apresentação responsiva e JS executa componentes React, validações locais e chamadas assíncronas. A renderização não é uma transação do domínio: se o browser perder conteúdo antes do envio, o rascunho continua preservado no banco.

### 4.2 Requisição inicial da tela

O browser envia `GET /api/v1/feedbacks/formulario` com o cookie opaco da sessão. O Nginx:

1. encerra TLS;
2. aplica cabeçalhos de segurança;
3. encaminha a requisição ao Spring Boot;
4. não lê nem persiste o conteúdo do domínio.

No Spring Boot, o filtro de sessão verifica os limites de 1 hora de inatividade e 24 horas de duração. O Spring Security valida o perfil. A camada de aplicação consulta o receptor, fatos não vinculados e competências autorizados. O PostgreSQL devolve os dados, e a API responde `200 OK` com JSON. Status `401` significa sessão ausente/expirada; `403` significa perfil sem permissão; `404` pode indicar registro fora do escopo sem revelar sua existência.

### 4.3 Salvamento automático do rascunho

Cada campo preenchido pode disparar uma chamada assíncrona `PATCH /api/v1/feedbacks/{id}/rascunho`. O método parcial reduz o payload e atualiza somente o estado editado. O servidor salva o rascunho do usuário sem exigir os campos obrigatórios de envio. O browser pode perder a conexão ou fechar; ao voltar, o emisor recupera o rascunho.

A chamada retorna `204 No Content` em sucesso ou `400` com detalhes de campos quando a representação é inválida. O rascunho não substitui o feedback enviado: o envio será uma transação separada, coerente com RNF-012 e RNF-015.

### 4.4 Geração da resposta de envio

O browser envia:

```http
POST /api/v1/feedbacks HTTP/1.1
Host: feedback.empresa.example
Content-Type: application/json
Accept: application/problem+json, application/json
Cookie: SESSION=<identificador-opaco>
X-XSRF-TOKEN: <token-csrf>

{
  "rascunhoId": "8c9ea4b1",
  "receptorId": "550e8400-e29b-41d4-a716-446655440000",
  "tipo": "CONSTRUTIVO",
  "modalidade": "INFORMAL",
  "fatos": ["fato-123"],
  "texto": "O prazo não foi comunicado antes da entrega"
}
```

O Nginx encaminha a requisição. A aplicação:

1. verifica sessão, CSRF e autorização;
2. valida receptor, tipo, modalidade, fato e texto;
3. aplica o modo de identificação definido pela direção;
4. inicia uma transação no PostgreSQL;
5. grava `Feedback`, `VersaoFeedback`, vínculo com fatos/competências e `RegistroAuditoria`;
6. cria notificação interna sem incluir o conteúdo;
7. elimina o rascunho;
8. confirma o commit e gera `201 Created` com `Location: /api/v1/feedbacks/{id}`.

Se o banco confirmar um erro ou uma dependência falhar antes do commit, o feedback não é marcado como enviado e o rascunho permanece. Erros do cliente usam `400`, `401`, `403`, `404`, `409` ou `429`. Falhas internas usam `500`, `502`, `503` ou `504`, conforme a origem.

## 5. Renderização e conclusão no cliente

Ao receber `201 Created`, o browser:

- recebe o JSON e o cabeçalho `Location`;
- atualiza o estado React da confirmação;
- remove ou marca o rascunho como enviado;
- mostra uma mensagem acessível em português;
- pode consultar o histórico ou painel por novas chamadas assíncronas;
- não considera sucesso por receber apenas o HTML anterior.

A resposta de sucesso não significa que o receptor já viu o conteúdo. O aviso interno é criado na mesma arquitetura e pode ser entregue por tabela de notificações ou caixa de saída. O e-mail externo é opcional ou assíncrono e não é usado para confirmar o commit do feedback.

## 6. Formas de invocação da aplicação

| Forma | O que inicia | Caminho técnico | Resultado gerado |
|---|---|---|---|
| Navegação | Usuário abre página, menu ou histórico | DNS/TCP/TLS → Nginx → Spring Boot; rotas GET | HTML/JS/CSS da SPA ou representação JSON da tela |
| Formulário | Emissor registra ou edita feedback | Eventos React → PATCH rascunho → POST feedback | Rascunho persistido ou feedback enviado |
| API direta | SPA, futuro app móvel ou integração autorizada | HTTP para `/api/v1/...` com sessão/cookie ou token opaco futuro | JSON, CSV/arquivo ou status HTTP; regras iguais às da SPA |
| Agendamento do sistema | Relógio dispara UC-30 ou UC-31 | `@Scheduled` → serviço de aplicação → banco/SMTP | Dados vencidos eliminados/anonimizados ou lembrete criado/enviado |
| Caixa de saída | Finalização de uma ação grava mensagem na tabela | Rotina agendada lê pendências e envia SMTP/TLS | Mensagem entregue/reagendada e estado registrado |

### 6.1 Navegação e renderização

Navegar não é somente carregar HTML. A SPA inicia uma navegação interna, carrega dados por chamadas assíncronas e usa o estado React para combinar componentes, CSS e acessibilidade. Uma tela já carregada pode continuar ativa sem nova conexão DNS/TCP/TLS se reutilizar a sessão HTTP do browser.

### 6.2 Tarefa agendada UC-30

UC-30 aplica a política de retenção no horário definido pelo administrador. O agendador do Spring inicia a operação sem browser ou usuário. A aplicação identifica dados vencidos, aplica eliminação ou anonimização conforme RF-062/RN-011 e registra o processamento. O resultado é alteração no banco e auditoria conforme a política; não há página renderizada.

### 6.3 Tarefa agendada UC-31

UC-31 envia lembretes de sessões, avaliações pendentes, check-ins e planos. O agendador consulta o banco, respeita usuários que desativaram lembrete e cria mensagens na caixa de saída em uma transação. Outra rotina tenta o envio por SMTP/TLS, atualiza estado e agenda nova tentativa em caso de falha. O browser recebe o lembrete por uma consulta posterior ou uma mensagem externa; não é necessário manter uma conexão HTTP aberta.

## 7. Diagrama de sequência entre componentes

**Figura 2 — Representação arquitetural do ciclo completo.**

```mermaid
sequenceDiagram
    autonumber
    participant Cl as Cliente Browser
    participant N as Nginx
    participant A as Spring Boot
    participant DB as PostgreSQL
    participant M as Serviço de E-mail

    Cl->>N: DNS já resolvido; HTTPS
    N->>A: GET/POST/PATCH da API
    A->>A: Sessão, CSRF, RBAC, escopo
    alt Requisição válida
        A->>DB: Transação única
        DB-->>A: Commit/resultado
        A-->>N: 200/201/204
        N-->>Cl: JSON/HTTP
        Cl-->>Cl: Atualiza React/CSS/HTML
        opt Notificação externa
            A->>DB: Grava Outbox na transação
            M-->>A: SMTP/TLS assíncrono
        end
    else Erro do cliente
        A-->>N: 400/401/403/404/409/429
        N-->>Cl: Problem Details
        Cl-->>Cl: Mensagens acessíveis ao usuário
    else Erro do servidor
        A-->>N: 500/502/503/504
        N-->>Cl: Problem Details seguro
    end

    Note over A,DB: Rascunho salvo e feedback enviado são operações diferentes
    Note over Cl,M: E-mail não confirma nem substitui o commit do feedback
```

**Legenda da Figura 2:** os números seguem a ordem da sequência. A caixa `Outbox` é representada na transação do banco e enviada posteriormente pelo serviço de e-mail.

## 8. Resultados e verificabilidade

- DNS e TLS são verificáveis em ferramentas de rede e pelo fato de o browser conectar na porta 443.
- TCP, proxy e aplicação são verificados por logs separados que não devem registrar corpo de respostas anônimas.
- O envio é verificável pelo resultado `201`, pela presença do recurso em `/api/v1/feedbacks/{id}`, pela ausência do rascunho e pela trilha de auditoria.
- A falha é verificável por `400/401/403/404/409/429/500/502/503/504` e por ausência de commit no banco.
- A renderização é verificável em navegador desktop/celular, com teclado e leitor de tela, na responsividade exigida por RNF-027.
- UC-30 e UC-31 são verificáveis pelo agendador, pelos registros de execução e pela caixa de saída, sem depender de conexão ativa do usuário.

## 9. Referências

- MOCKAPETRIS, P. [RFC 1034 — Domain Names – Concepts and Facilities](https://www.rfc-editor.org/rfc/rfc1034). 1987.
- MOCKAPETRIS, P. [RFC 1035 — Domain Names – Implementation and Specification](https://www.rfc-editor.org/rfc/rfc1035). 1987.
- IETF. [RFC 9293 — Transmission Control Protocol](https://www.rfc-editor.org/rfc/rfc9293). 2022.
- RESCORLA, E. [RFC 8446 — The Transport Layer Security Protocol Version 1.3](https://www.rfc-editor.org/rfc/rfc8446). 2018.
- FIELDING, R. et al. [RFC 9110 — HTTP Semantics](https://www.rfc-editor.org/rfc/rfc9110). 2022.
- FIELDING, R.; RESCHKE, J. [RFC 9111 — HTTP Caching](https://www.rfc-editor.org/rfc/rfc9111). 2022.
- IETF. [RFC 9457 — Problem Details for HTTP APIs](https://www.rfc-editor.org/rfc/rfc9457). 2023.
- [UC-08 Registrar feedback](../../modelagem/casos-de-uso/completos/UC-08_Registrar_Feedback.md).
- [Decisões arquiteturais e stack tecnológica](../Decisoes_Arquiteturais.md), ADR-02 a ADR-12 e ADR-14.
