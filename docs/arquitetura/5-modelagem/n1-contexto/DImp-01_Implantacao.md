# Diagrama de implantação com atores

**Projeto:** Sistema Web de Feedback e Gestão de Competências (Trilha) · **Etapa:** 2ª Entrega – Arquitetura e Desenho Detalhado
**Versão:** 1.1 · **Data:** 08/12/2026 · **Issue:** #87 · **Autor:** Davi Augusto Ferreira de Carvalho · **Revisora:** Isadora Yasmim da Silva

| Item | Descrição |
|---|---|
| Tipo e natureza | Diagrama UML de implantação, descritivo, do ambiente de produção |
| Propósito | Mostrar onde cada parte do sistema roda, quem se relaciona com ele, por quais protocolos as partes se comunicam e onde o esquema de banco de dados é instalado |
| Público-alvo | Equipe de desenvolvimento e de operação, autores do DPac (#90), dos DCmp (#97, #98) e da seção 4 (#84 a #86) |
| Uso no documento final | Seção 5 – N1 (Contexto) |
| Identificadores | `DImp-01` |

---

## DImp-01 – Implantação do sistema com atores

| Campo | Valor |
|---|---|
| Identificador | `DImp-01` |
| Título | Implantação do sistema com atores |
| Nível C4 · seção do PDF | N1 – Contexto · seção 5 |
| Propósito | Mostrar nós, ambientes de execução, artefatos implantados, atores, sistemas externos e protocolos de comunicação do ambiente de produção |
| Público-alvo | Equipe de desenvolvimento e de operação; revisores do checklist de consistência |
| Autor | Davi Augusto Ferreira de Carvalho |
| Revisora | Isadora Yasmim da Silva |
| Referências | ADR-01, ADR-02, ADR-03, ADR-04, ADR-05, ADR-06, ADR-08, ADR-10, ADR-11, ADR-12, ADR-13, ADR-14; RF-002, RF-064; RNF-003, RNF-004, RNF-005, RNF-010, RNF-011, RNF-029, RNF-033; RN-009; UC-30, UC-31 |
| Fonte | [`DImp-01_Implantacao.puml`](DImp-01_Implantacao.puml) |
| Versão | 1.1 (08/12/2026) |

**Figura 1 – Implantação do sistema com atores (DImp-01).**

![DImp-01 – Implantação do sistema com atores](img/DImp-01_Implantacao.png)

Fonte: elaborado pelo grupo (2026), com base no ADR-03, ADR-04, ADR-05, ADR-06, ADR-11, ADR-13 e ADR-14.

### Descrição

O diagrama mostra o ambiente de **produção**. Os seis atores humanos do diagrama de casos de uso usam o sistema pelo navegador do próprio dispositivo, que baixa a SPA do servidor web e conversa com a API apenas por HTTPS. O **Nginx** é o único ponto de entrada público (ADR-03): termina o TLS, serve os arquivos da SPA e encaminha `/api/` às instâncias do servidor de aplicação.

O servidor de aplicação roda o **JAR Spring Boot** com Tomcat embutido (ADR-04), em pelo menos duas instâncias (ADR-14). O mesmo artefato contém a API REST e as rotinas agendadas que o ator **Relógio do sistema** dispara (UC-30 e UC-31, ADR-06). Ele empacota os nove pacotes com componentes detalhados em `DCmp-01` a `DCmp-09` ([DCmp do backend](../n3-componentes/DCmp_Backend.md)); não são serviços implantáveis separados.

O **esquema de banco de dados é instalado no servidor de banco**, no PostgreSQL 17 gerenciado pelo provedor, dividido nos esquemas `trilha`, `auditoria` e `confidencial` (ADR-05). A aplicação acessa o esquema `confidencial` com um papel de banco próprio, `app_confidencial`, usado só pelo componente de vínculo confidencial (ADR-10). As chaves de criptografia ficam no cofre de segredos, fora do banco e do código (ADR-11).

Os dois sistemas externos são os do ADR-13. O **serviço de e-mail** recebe as mensagens da caixa de saída por SMTP com TLS. O **canal de denúncias** não troca dados com o sistema: o navegador do usuário apenas abre o link configurado (RF-064, RN-009).

Ficam de fora do diagrama: os ambientes de desenvolvimento e homologação, que repetem a topologia sem dados reais (ADR-14, item 5), e o serviço de monitoramento, citado na nota. Os sistemas de RH e o provedor de identidade (SSO) também não aparecem, porque estão fora desta versão (ADR-13).

### Elementos

**Tabela 1 – Nós, ambientes de execução e artefatos do DImp-01.** Liga cada elemento à decisão que o justifica.

| Elemento | Tipo UML | Responsabilidade | Referências |
|---|---|---|---|
| Dispositivo do usuário | Nó «device» | Computador ou celular de quem usa o sistema | ADR-02 |
| Navegador | Ambiente de execução | Executa a SPA (Chrome, Edge, Firefox, Safari) | ADR-02 |
| SPA React + TypeScript | Artefato | Interface do sistema; não guarda conteúdo de feedback no navegador | ADR-02, ADR-08 |
| Servidor web | Nó (contêiner OCI) | Hospeda o Nginx | ADR-03, ADR-14 |
| Nginx | Ambiente de execução | TLS, arquivos da SPA, proxy reverso com balanceamento, cabeçalhos de segurança, limite de taxa no login | ADR-03 |
| Arquivos estáticos da SPA | Artefato | Resultado do *build* com Vite, servido com cache longo | ADR-02, ADR-03 |
| Configuração do Nginx | Artefato | Regras de TLS, proxy e registros de acesso sem corpo nos endpoints de resposta | ADR-03, ADR-10 |
| Servidor de aplicação | Nó (contêiner OCI), 2 ou mais instâncias | Hospeda a JVM | ADR-04, ADR-14 |
| JVM Java 21 + Tomcat embutido | Ambiente de execução | Executa o JAR | ADR-04 |
| API REST e rotinas agendadas | Artefato (JAR Spring Boot 3) | Regras de negócio, autenticação, sessão, auditoria e rotinas automáticas | ADR-01, ADR-04, ADR-06 |
| Servidor de banco | Nó (serviço gerenciado) | Hospeda o PostgreSQL, com criptografia de volume | ADR-05, ADR-11, ADR-14 |
| PostgreSQL 17 | Ambiente de execução | SGBD | ADR-05 |
| Esquema `trilha` | Banco de dados | Entidades do domínio, sessões HTTP e caixa de saída de e-mails | ADR-05, ADR-06, ADR-08 |
| Esquema `auditoria` | Banco de dados | Trilha de auditoria somente inclusão | ADR-05, ADR-12 |
| Esquema `confidencial` | Banco de dados, «confidencial» | `VinculoConfidencial`, acessível só pelo papel `app_confidencial` | ADR-05, ADR-10 |
| Cofre de segredos | Nó (serviço do provedor) | Guarda as chaves de criptografia | ADR-11 |
| Chaves `K_dados` e `K_vinculo` | Artefato, «confidencial» | Chaves AES-256-GCM entregues ao contêiner em tempo de execução; só o componente de vínculo confidencial recebe `K_vinculo` | ADR-11 |
| Armazenamento de backup | Nó (serviço do provedor) | Backups cifrados em outra zona da mesma região | ADR-14 |
| Serviço de e-mail | Nó, «externo» | Entrega as notificações por e-mail | ADR-06, ADR-13 |
| Canal de denúncias da organização | Nó, «externo» | Destino do atalho de denúncia; não troca dados com o sistema | ADR-13 |

**Tabela 2 – Ligações e protocolos.**

| De | Para | Protocolo | Observação |
|---|---|---|---|
| Atores humanos | Navegador | — | Colaborador, Gestor, Avaliador convidado, RH, Administrador e Encarregado de dados (DPO) |
| Navegador | Nginx | HTTPS (TLS 1.2 ou 1.3), porta 443 | A porta 80 só redireciona para HTTPS (ADR-03) |
| Navegador | Canal de denúncias | HTTPS | Link externo aberto pelo usuário (RF-064) |
| Nginx | JVM (servidor de aplicação) | HTTP com TLS na rede interna | Só o caminho `/api/`, com balanceamento entre as instâncias (ADR-03, ADR-11) |
| API (JAR) | Esquemas `trilha` e `auditoria` | SQL/TCP com TLS (JDBC) | Papel `app`; na auditoria, só `INSERT` e `SELECT` (ADR-05) |
| API (JAR) | Esquema `confidencial` | SQL/TCP com TLS (JDBC) | Papel `app_confidencial`, em *pool* de conexões próprio (ADR-05, ADR-10) |
| API (JAR) | Chaves no cofre | Dependência | Chaves entregues ao contêiner em tempo de execução (ADR-11) |
| API (JAR) | Serviço de e-mail | SMTP com TLS | Envio a partir da caixa de saída, sem conteúdo de feedback (ADR-06) |
| Relógio do sistema | API (JAR) | — | Dispara as rotinas agendadas, com trava no banco para rodar em uma só instância (ADR-06) |
| PostgreSQL | Armazenamento de backup | Serviço do provedor | Backup diário e recuperação a um ponto no tempo (PITR), cifrados (ADR-14) |

### Decisões e observações

- **Quantidade de elementos (7 ± 2).** Os elementos principais do diagrama são os **8 nós**: dispositivo do usuário, servidor web, servidor de aplicação, cofre de segredos, servidor de banco, armazenamento de backup, serviço de e-mail e canal de denúncias. Os 7 atores não entram nessa conta: são exigidos pela issue e vêm do DCdu, com os mesmos nomes.
- **Legibilidade.** O diagrama é desenhado de cima para baixo e com rótulos curtos, para caber numa página A4 sem reduzir a fonte. Os detalhes de cada ligação (portas, redirecionamento da porta 80, permissões de cada papel de banco) ficam na Tabela 2.
- **Nota.** A nota sobre o ambiente de produção e o monitoramento vale para o diagrama inteiro e por isso fica solta, sem ligação a um nó.
- **Uma linha por papel de banco.** As três ligações entre a API e o banco mostram a separação de acesso do ADR-05 e do ADR-10, que é aplicada pelo banco e não só pelo código.
- **Relógio do sistema ligado ao JAR.** As rotinas não têm nó próprio: rodam no agendador do Spring dentro do mesmo artefato (ADR-04, ADR-06). O ator foi mantido para que os atores do DImp sejam os mesmos do DCdu.
- **Monitoramento fora dos sistemas externos.** O ADR-13 define exatamente dois sistemas externos (e-mail e canal de denúncias). O monitoramento do ADR-14 é serviço de operação, sem troca de dados do domínio, e aparece só na nota.
- **Nome dos componentes (item j do checklist).** O JAR do DImp contém os módulos `organizacao`, `competencias`, `feedback`, `avaliacao`, `desenvolvimento`, `analise`, `privacidade`, `notificacao` e `compartilhado`, detalhados como `DCmp-01` a `DCmp-09` no [DCmp do backend](../n3-componentes/DCmp_Backend.md). São componentes internos do mesmo artefato, não unidades implantáveis separadas. O componente de vínculo confidencial é o único que usa o papel `app_confidencial`.

### Rastreabilidade

**Tabela 3 – Requisitos e decisões atendidos pelo DImp-01.**

| Requisito ou decisão | Onde aparece no diagrama |
|---|---|
| RNF-004 (TLS 1.2 ou superior) | Todas as ligações de rede usam TLS |
| RNF-003, ADR-10 (vínculo confidencial isolado) | Esquema `confidencial`, papel `app_confidencial` e chave `K_vinculo` |
| RNF-005, ADR-12 (auditoria inalterável) | Esquema `auditoria`, com papel restrito a `INSERT` e `SELECT` |
| RNF-010, RNF-029 (disponibilidade e escala) | Servidor de aplicação com 2 ou mais instâncias atrás do Nginx; nota de monitoramento |
| RNF-011 (backup e restauração) | Armazenamento de backup em outra zona |
| RNF-033 (transferência internacional) | Provedor de nuvem na região Brasil; só o serviço de e-mail pode estar fora |
| RF-064, RN-009 (canal de denúncias) | Canal de denúncias como sistema externo, só por link |
| ADR-06, UC-30, UC-31 (rotinas e e-mail) | Relógio do sistema ligado ao JAR; ligação SMTP com o serviço de e-mail |

**Tabela 4 – Itens do checklist de consistência (Apêndice 2 do enunciado) tratados aqui.**

| Item | Situação |
|---|---|
| b) Onde o esquema de banco de dados é instalado | Atendido: servidor de banco, PostgreSQL 17, esquemas `trilha`, `auditoria` e `confidencial` |
| j) Todo componente do DImp aparece em algum DCmp e vice-versa | Atendido para o backend: os nove módulos do JAR correspondem a DCmp-01 a DCmp-09; a SPA e seus pacotes são detalhados no DCmp do frontend (#98) |

---

## Referências

**Fontes internas do projeto**

- [Decisões arquiteturais e stack](../../Decisoes_Arquiteturais.md) (#80): ADR-01 a ADR-06 e ADR-10 a ADR-14.
- [Guia de padrões da arquitetura](../../Padroes.md) (#79).
- [RNF e mecanismos arquiteturais](../../3-rnf-mecanismos/README.md) (#83): a tabela da seção 5 lista os elementos esperados no DImp-01.
- Ambiente operacional web (#84 a #86): [browser, servidor e HTTP](../../4-ambiente-web/Browser_Servidor_HTTP.md), [ciclo da requisição](../../4-ambiente-web/Ciclo_Requisicao.md) e [sessão e estado](../../4-ambiente-web/Sessao_Estado.md), descritos sobre os nós deste diagrama.
- [Diagrama de casos de uso da 1ª etapa](../../../modelagem/casos-de-uso/Diagrama_Casos_de_Uso.md): atores.
- [Lista geral de requisitos](../../../analise/Lista_Geral_Requisitos.md).

**Uso de inteligência artificial**

- ANTHROPIC. Claude (modelo Claude Opus 5.5). Disponível em: https://claude.ai. Acesso em: 08 dez. 2026. Usado para redigir a primeira versão do DImp-01 e desta descrição a partir da issue #87 e das decisões arquiteturais (#80). Questão: Apêndice II, Seção II.6 ([Apêndice II](../../../entrega/apendices/Apendice_II_Prompts_IA.md)).

A lista consolidada do projeto está em [Referências](../../../entrega/Referencias.md).

---

## Histórico de revisões

| Versão | Data | Autor(a) | Alteração |
|---|---|---|---|
| 1.0 | 08/12/2026 | Davi Augusto Ferreira de Carvalho | Versão inicial (issue #87) |
| 1.1 | 08/12/2026 | Davi Augusto Ferreira de Carvalho | Ajustes da revisão do PR #126: layout de cima para baixo e rótulos curtos (legibilidade em A4), registro dos 7 ± 2 elementos e nota solta |
