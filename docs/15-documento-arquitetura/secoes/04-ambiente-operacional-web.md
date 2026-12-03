## 4. Descrição do ambiente operacional Web

Esta seção descreve como o sistema funciona na Web, sempre com exemplos do próprio protótipo. Os softwares descritos
aqui são os mesmos nós do [Diagrama de Implantação](05-1-nivel-contexto.md#511-diagrama-de-implantação-dimp)
(seção 5.1.1). As justificativas das escolhas estão nas decisões `DA-NN` da
[seção 3.2](03-requisitos-nao-funcionais.md#32-racional-dos-mecanismos-arquiteturais-adotados).

### 4.1 Papel do browser, do servidor web e do servidor de aplicação

Autor: Gabriel Araújo Caetano · Revisor: Rikelmy Andrade · Issue: #61 · Referências: FIELDING; NOTTINGHAM; RESCHKE (2022); documentação do Spring Boot, do Spring Security e do Thymeleaf; ANTHROPIC (2026), Apêndice B, Seção B.11

Numa requisição do sistema participam quatro softwares, além dos serviços externos (Tabela 4.1). O **browser** é o
cliente: monta a requisição HTTP, guarda o cookie de sessão, interpreta o HTML, o CSS e o JavaScript recebidos e
mostra a tela. O **servidor web**, em papel de proxy reverso, recebe a conexão da internet, encerra o TLS e repassa a
requisição ao servidor de aplicação (`DA-07`). O **servidor de aplicação** é o Tomcat embutido no Spring Boot: recebe
a requisição, passa pelos filtros do Spring Security, entrega ao `DispatcherServlet`, que chama o controller certo,
e devolve o HTML montado pelo Thymeleaf ou um arquivo exportado. O **banco de dados** guarda todo o estado
persistente.

No protótipo, executado na máquina de cada integrante, não há proxy: o browser fala direto com o Tomcat em
`http://localhost:8080`, e o PostgreSQL roda em um contêiner Docker. O proxy reverso com HTTPS e o envio real de
e-mail só existem na implantação; no protótipo, os e-mails ficam gravados em uma caixa de saída consultada pelo RH
(`DA-12`), e o SSO não foi implementado.

**Tabela 4.1 — Softwares do ambiente operacional e suas responsabilidades**

| Software | Produto adotado | Responsabilidades na requisição |
|----------------|------------------------|------------------------------------------------------------|
| Browser | Chrome, Firefox, Edge, Safari (computador e celular) | Resolver o nome, abrir a conexão TLS, enviar a requisição com o cookie `JSESSIONID`, interpretar o HTML, baixar CSS, JavaScript e fontes (Bootstrap e Chart.js por CDN, `app.css` e os scripts do sistema), executar o salvamento automático da avaliação e desenhar os gráficos do painel. |
| Servidor web | Nginx como proxy reverso (implantação) | Receber as conexões na porta 443, negociar TLS 1.2 ou superior com o certificado da empresa, redirecionar HTTP para HTTPS, enviar o cabeçalho `Strict-Transport-Security` e repassar as requisições ao Tomcat, informando o protocolo original (`X-Forwarded-Proto`). |
| Servidor de aplicação | Tomcat embutido no Spring Boot 3.5 (Java 21), artefato `sgc.jar` | Manter as sessões; aplicar os filtros do Spring Security (autenticação, CSRF, perfis por URL); passar pela barreira do termo (`BarreiraDoTermo`); chamar controller, serviço e repositório; montar o HTML com o Thymeleaf; gerar PDF (OpenPDF) e Excel (Apache POI); executar as rotinas agendadas. |
| Banco de dados | PostgreSQL 16 | Guardar pessoas, competências, questionários, ciclos, rascunhos, respostas, resultados, termos e auditoria; garantir as restrições de integridade e as transações. Acesso pelo driver JDBC, só a partir do servidor de aplicação. |
| Serviços externos | Serviço de e-mail (SMTP), provedor de identidade (SSO) | Entregar convites, lembretes, avisos de resultado e links do avaliador externo; autenticar o usuário com a conta corporativa (`RF-32`, opcional). Fora do protótipo. |

Fonte: elaborado pelos autores (2026).

### 4.2 Protocolo HTTP

Autor: Gabriel Araújo Caetano · Revisor: Rikelmy Andrade · Issue: #61 · Referências: FIELDING; NOTTINGHAM; RESCHKE (2022); BARTH (2011); ANTHROPIC (2026), Apêndice B, Seção B.11

O HTTP é um protocolo de requisição e resposta sem estado (FIELDING; NOTTINGHAM; RESCHKE, 2022). A **requisição**
tem uma linha inicial com método, caminho e versão; cabeçalhos no formato `Nome: valor`; uma linha em branco; e um
corpo opcional. A **resposta** tem uma linha de status com versão, código e frase; cabeçalhos; uma linha em branco; e
o corpo, que no sistema é quase sempre HTML.

O Quadro 4.1 mostra o envio de uma avaliação (UC-03), no ponto em que o avaliador confirma o envio. O corpo leva o
token CSRF, as notas (`nota_<id da pergunta>`, com `NA` para "não tenho como avaliar") e os textos das perguntas
abertas (`texto_<id da pergunta>`). Como o envio deu certo, o servidor responde 302 e manda o browser buscar a lista
de avaliações (padrão *Post/Redirect/Get*, `DA-10`).

**Quadro 4.1 — Exemplo de requisição e resposta: envio de uma avaliação (UC-03)**

```http
POST /avaliacoes/42/enviar HTTP/1.1
Host: sgc.empresa.com.br
Cookie: JSESSIONID=9F2C51A7E0B44D3C8A61F0D2B7C3E915
Content-Type: application/x-www-form-urlencoded
Content-Length: 118

_csrf=Yk3xQ2...&nota_101=4&nota_102=5&nota_103=NA&texto_104=Comunica+bem+as+prioridades&confirmado=true

HTTP/1.1 302 Found
Location: /avaliacoes
Cache-Control: no-cache, no-store, max-age=0, must-revalidate
Strict-Transport-Security: max-age=31536000 ; includeSubDomains
X-Content-Type-Options: nosniff
X-Frame-Options: DENY
Content-Length: 0
```

Fonte: elaborado pelos autores (2026). O identificador da designação (42), os das perguntas e o valor do token são
ilustrativos; os nomes dos campos são os do formulário do protótipo.

Os cabeçalhos que mais importam no sistema são: `Host`, que diz o nome do servidor pedido; `Cookie` e `Set-Cookie`,
que levam e definem o identificador da sessão (seção 4.4); `Content-Type`, que diz o formato do corpo
(`application/x-www-form-urlencoded` nos formulários, `text/html` nas telas, `application/json` no salvamento
automático, `application/pdf` e o tipo do Excel nas exportações); `Location`, que diz para onde ir depois de um 302;
`Content-Disposition: attachment`, que faz o browser baixar o PDF ou o Excel em vez de abrir; e os cabeçalhos de
segurança que o Spring Security acrescenta por padrão (`Cache-Control: no-store` para páginas com dados pessoais,
`X-Content-Type-Options`, `X-Frame-Options` e, sob HTTPS, `Strict-Transport-Security`).

O sistema usa só `GET` e `POST`, os dois métodos que um formulário HTML envia sem JavaScript. Alterar e excluir
também são `POST`, em endereços que dizem a ação (por exemplo, `/competencias/{id}/desativar`). `PUT` e `DELETE`
entram quando houver a API REST para o aplicativo móvel (`DA-17`, `RNF-07`). A Tabela 4.2 resume os métodos e os
códigos de status que o protótipo devolve.

**Tabela 4.2 — Métodos e códigos de status usados pelo sistema**

| Método ou código | Quando o sistema usa | Exemplo |
|----------------|------------------------------------------|------------------------------------------|
| `GET` | Abrir uma tela, consultar dados ou baixar um arquivo. Não altera nada no servidor. | `GET /resultados/7/pessoas/15` abre o painel individual (UC-04); `GET /resultados/7/pessoas/15/pdf` baixa o PDF. |
| `POST` | Enviar formulário que altera dados: criar, salvar, enviar, publicar, desativar. Sempre com token CSRF. | `POST /ciclos/novo` cria o ciclo (UC-02); `POST /avaliacoes/42/resposta` salva uma resposta no salvamento automático. |
| `200 OK` | Tela, JSON ou arquivo devolvidos com sucesso; também a mesma tela com a mensagem de erro de validação. | Painel de resultados; `{"salvoEm":"14:32"}` no salvamento automático; formulário de envio com a lista de perguntas obrigatórias pendentes. |
| `302 Found` | Depois de um POST bem-sucedido (*Post/Redirect/Get*); depois do login e da saída; quando quem não está logado pede uma página protegida; quando o termo ainda não foi aceito. | `POST /avaliacoes/42/enviar` → `Location: /avaliacoes`; `GET /resultados` sem sessão → `Location: /login`; primeiro acesso → `Location: /privacidade/termo`. |
| `403 Forbidden` | Usuário logado sem permissão para a URL ou para o dado pedido (`RNF-03`, `DA-05`). A página não mostra nenhum dado; também é a resposta a um POST sem token CSRF válido. | Colaborador abre `/competencias`; gestor abre o painel de alguém fora da equipe direta. |
| `404 Not Found` | Registro inexistente (`NaoEncontradoException`) ou endereço que não existe. | `GET /ciclos/9999`. |
| `409 Conflict` | Regra de negócio impede a operação (`RegraDeNegocioException`). | Salvar resposta de avaliação já enviada ou de ciclo encerrado; o salvamento automático recebe `{"erro": "..."}`. |
| `500 Internal Server Error` | Falha inesperada no servidor. A transação é desfeita e o usuário vê uma página de erro sem detalhes técnicos. | Banco de dados fora do ar. |

Fonte: elaborado pelos autores (2026), com base no código do protótipo (`TratamentoDeErros`, `SegurancaConfig`,
`AvaliacoesController`).

O sistema não usa `401`: com login por formulário, o Spring Security responde ao acesso sem sessão com 302 para a
tela de login, e o usuário volta ao sistema depois de entrar.

### 4.3 Ciclo completo de uma requisição

Autor: Gabriel Araújo Caetano · Revisor: Rikelmy Andrade · Issue: #61 · Referências: FIELDING; NOTTINGHAM; RESCHKE (2022); documentação do Spring Security e do Thymeleaf; ANTHROPIC (2026), Apêndice B, Seção B.11

A Figura 4.1 segue o envio de uma avaliação (UC-03) do clique até a tela seguinte, em seis etapas. Para simplificar,
o diagrama desenha as respostas direto do controller para o browser; na prática, elas fazem o caminho inverso pelos
filtros, pelo Tomcat e pelo proxy.

**Figura 4.1 — Ciclo completo de uma requisição no sistema**

![Ciclo completo de uma requisição](../diagramas/dseq-ciclo-requisicao.png)

Fonte: elaborado pelos autores (2026).

1. **Resolução do nome.** O browser precisa do endereço IP do servidor. Ele consulta o próprio cache e, se não
   tiver, pergunta ao servidor DNS configurado, que devolve o IP do proxy reverso da empresa.
2. **Conexão.** O browser abre uma conexão TCP com o proxy na porta 443 e negocia o TLS 1.2 ou superior: confere o
   certificado do servidor e combina as chaves que cifram o resto da conversa (`RNF-04`, `DA-07`). Se a conexão
   já estiver aberta, ela é reaproveitada.
3. **Envio da requisição.** O browser manda o `POST /avaliacoes/{id}/enviar` do Quadro 4.1, com o cookie
   `JSESSIONID` e o corpo do formulário. O proxy encerra o TLS e repassa a requisição ao Tomcat em HTTP, dentro da
   rede interna.
4. **Processamento no servidor.** O Tomcat entrega a requisição à cadeia de filtros do Spring Security, que acha a
   sessão pelo cookie, confere que o usuário está autenticado, valida o token CSRF e aplica as regras por URL do
   `SegurancaConfig`. O `DispatcherServlet` passa pela `BarreiraDoTermo`, que confere o aceite do termo, e chama
   `AvaliacoesController.enviar`. O controller converte os parâmetros e chama o `RespostaService`, que confere se a
   designação é do usuário e se o ciclo está aberto, grava as respostas sem ligação com o avaliador, apaga o
   rascunho e marca a designação como enviada, tudo em uma transação no PostgreSQL (`DA-06`).
5. **Resposta.** Com o envio concluído, o controller devolve `302 Found` com `Location: /avaliacoes` e guarda a
   mensagem "Avaliação enviada" como atributo *flash* na sessão. O browser segue o endereço com um novo `GET`, que
   passa pelos mesmos filtros; o controller pede ao serviço a lista de avaliações do usuário, o Thymeleaf monta o
   HTML a partir do template `avaliacoes/lista.html`, e a resposta volta com `200 OK` e `Content-Type: text/html`.
6. **Renderização no cliente.** O browser interpreta o HTML e monta o DOM, pede os recursos que ele referencia
   (CSS e JavaScript do Bootstrap pela CDN, `app.css`, ícones e o logotipo; os que já estão em cache não são
   baixados de novo), aplica os estilos e mostra a lista com a mensagem de sucesso. Na tela de resultados (TL-04),
   esta etapa também executa o Chart.js, que desenha o gráfico de radar das médias por competência e o gráfico de linha da evolução entre ciclos com os dados que vieram no
   próprio HTML.

### 4.4 Mecanismos de sessão e de manutenção de estado

Autor: Lorenzo Oliveira Maciel · Revisor: Rikelmy Andrade · Issue: #67 · Referências: BARTH (2011); OWASP FOUNDATION (s. d.); FIELDING; NOTTINGHAM; RESCHKE (2022); documentação do Spring Security e do Spring Boot; ANTHROPIC (2026), Apêndice B, Seção B.11

O HTTP não guarda estado entre uma requisição e outra. O sistema mantém o estado de três formas: na **sessão no
servidor**, ligada ao browser por um cookie; no **banco de dados**, para tudo o que precisa sobreviver ao fim da
sessão; e no **endereço**, no caso do avaliador externo (Tabela 4.3).

**Sessão e cookie.** No login (`POST /login` com `email` e `senha`), o Spring Security confere a senha (BCrypt,
`DA-14`), cria a sessão (`HttpSession`) no Tomcat e guarda nela o usuário autenticado (`UsuarioAutenticado`, com
pessoa e perfis). A resposta traz `Set-Cookie: JSESSIONID=...; Path=/; HttpOnly; SameSite=Lax` e, em produção,
`Secure` (BARTH, 2011). A partir daí, o browser manda esse cookie em toda requisição, e o servidor reconhece o
usuário. `HttpOnly` impede que um script da página leia o cookie; `SameSite=Lax` impede que o browser o envie em
POSTs vindos de outros sites; `Secure` faz o cookie só trafegar por HTTPS (`DA-07`).

**Proteções da sessão.** No login, o identificador da sessão é trocado (`sessionFixation().changeSessionId()`),
para que um identificador conhecido antes do login não sirva depois dele. A sessão expira após 30 minutos sem uso
(`server.servlet.session.timeout`), e `POST /sair` a encerra. Todo formulário leva um token CSRF guardado na
sessão; o Thymeleaf o insere automaticamente nos formulários (`th:action`), e o salvamento automático o manda junto
no `fetch`. Requisição de alteração sem o token certo recebe 403.

**O que fica no banco.** A sessão guarda só quem é o usuário e as mensagens *flash* de uma tela para a seguinte.
O resto fica no banco, para não se perder com a expiração da sessão nem com a troca de dispositivo: o rascunho da
avaliação (salvo a cada resposta, `RF-14`), o aceite do termo, os ciclos, as respostas enviadas e os resultados. É
isso que permite começar a avaliação no computador e terminar no celular.

**Avaliador externo.** O avaliador externo não tem conta nem sessão de usuário (`RF-34`). O estado dele vem do token
de 43 caracteres no próprio endereço (`/externo/{token}`), que identifica a designação. As rotas `/externo/**` são
públicas no filtro, mas o token CSRF continua valendo nos formulários. O token deixa de funcionar depois do envio ou
do encerramento do ciclo (`DA-14`).

**SSO e aplicativo móvel (fora do protótipo).** No login corporativo (`RF-32`), o sistema redirecionaria o browser
ao provedor de identidade (302), o usuário se autenticaria lá, e o provedor o mandaria de volta ao sistema com um
código que o servidor troca pela identidade (OpenID Connect) ou com uma asserção assinada (SAML). Depois disso, a
sessão é a mesma do login com senha. Um aplicativo móvel não usaria cookie de sessão: receberia um token de acesso e
o mandaria no cabeçalho `Authorization` de cada chamada à API REST (`DA-17`).

**Tabela 4.3 — Onde o sistema guarda cada estado**

| Estado | Onde fica | Por quanto tempo | Requisito |
|------------------------------|-------------------------|-------------------------|--------------------|
| Usuário autenticado e perfil | Sessão no servidor (`HttpSession`), achada pelo cookie `JSESSIONID` | Até sair ou até 30 minutos sem uso | `RF-31`, `RF-33` |
| Token CSRF | Sessão no servidor e campo oculto `_csrf` de cada formulário | Enquanto durar a sessão | `RNF-04` |
| Mensagem de sucesso ou erro após um POST | Atributo *flash* na sessão | Só até a próxima requisição (o GET do redirecionamento) | `RNF-09` |
| Rascunho da avaliação | Banco de dados (`rascunho_resposta`) | Até o envio, quando vira resposta anônima; volta a existir se o RH reabrir a avaliação (UC-09) | `RF-14` |
| Acesso do avaliador externo | Token no link (`/externo/{token}`), ligado à designação no banco | Até o envio ou o encerramento do ciclo | `RF-34` |
| Aceite do termo de consentimento | Banco de dados, com data e hora | Permanente; nova versão do termo exige novo aceite | `RF-29` |
| Preferências de navegação (ciclo escolhido, página da lista) | Parâmetros do endereço (`/resultados?ciclo=7`) | Só naquela tela | `RNF-08` |

Fonte: elaborado pelos autores (2026).

### 4.5 Formas de invocação da aplicação e resultados de cada etapa

Autor: Lorenzo Oliveira Maciel · Revisor: Rikelmy Andrade · Issue: #67 · Referências: FIELDING; NOTTINGHAM; RESCHKE (2022); documentação do Spring Boot; ANTHROPIC (2026), Apêndice B, Seção B.11

O sistema é acionado de seis formas (Tabela 4.4). As cinco primeiras partem do browser e seguem o ciclo da seção
4.3; a última roda no próprio servidor, sem browser nem requisição HTTP.

**Tabela 4.4 — Formas de invocação e resultados gerados**

| Forma de invocação | Exemplo no sistema | Requisição gerada | Processamento no servidor | Resultado devolvido | Resultado no cliente |
|--------------|------------------|--------------|--------------------|--------------|--------------------|
| Digitar a URL ou usar um favorito | Abrir o endereço do sistema sem estar logado | `GET /` | Filtro vê que não há sessão autenticada e guarda o pedido | `302` para `/login`, depois `200` + HTML | Tela de login (TL-10); após entrar, a página inicial com os cartões do perfil |
| Navegação por link ou menu | Abrir "Resultados" e o painel de uma pessoa (UC-04) | `GET /resultados/7/pessoas/15` | Confere se o usuário pode ver aquela pessoa (`RNF-03`), lê as médias consolidadas, aplica o mínimo de 3, registra o acesso na auditoria | `200` + HTML, ou `403` sem dados | Painel TL-04 com gráficos desenhados pelo Chart.js |
| Envio de formulário | Criar um ciclo (UC-02); enviar uma avaliação (UC-03) | `POST /ciclos/novo`; `POST /avaliacoes/42/enviar` | Valida os dados e as regras, grava em uma transação, publica eventos de auditoria | `302` para a tela seguinte, ou `200` com a mesma tela e a mensagem de erro | Nova tela com mensagem de sucesso, ou o formulário com os campos a corrigir |
| Requisição assíncrona em JavaScript | Salvamento automático a cada resposta marcada (TL-03, `RF-14`) | `POST /avaliacoes/42/resposta` via `fetch`, com `Accept: application/json` | Confere a designação e o ciclo e grava a resposta no rascunho | `200` com `{"salvoEm":"14:32"}`, ou `409` com `{"erro": "..."}` | Indicador "Salvo às 14:32" sem recarregar a página; sem JavaScript, o botão "Salvar rascunho" faz o mesmo por POST comum |
| Link recebido por e-mail | Convite do ciclo; link individual do avaliador externo (`RF-34`) | `GET /avaliacoes/42` (com login); `GET /externo/{token}` (sem login) | Interno: autenticação e barreira do termo antes do formulário. Externo: acha a designação pelo token e confere se ainda vale | `200` + HTML do formulário, ou página que explica que o link não vale mais | Formulário de avaliação (TL-03) só com as perguntas da relação do avaliador |
| Arquivo para baixar | Exportar o painel individual ou o relatório da equipe (`RF-23`) | `GET /resultados/7/pessoas/15/pdf`; `GET /resultados/7/equipe/excel` | Confere o acesso, gera o arquivo com OpenPDF ou Apache POI, registra a exportação na auditoria | `200` com `Content-Type` do arquivo e `Content-Disposition: attachment` | Download do PDF ou da planilha |
| Tarefa agendada no servidor | Abertura e encerramento de ciclos, convites e lembretes (`RF-09`, `RF-12`); lembrete trimestral das metas (`RF-28`) | Nenhuma (sem browser) | `RotinaDosCiclos` a cada 5 minutos e `RotinaLembreteMetas` diariamente às 8h (`DA-11`); o encerramento dispara a consolidação (`DA-13`) | E-mails na caixa de saída (no protótipo) ou pelo SMTP; ciclos e resultados atualizados no banco | Nada imediato; o usuário vê o efeito ao receber o e-mail ou abrir o sistema |

Fonte: elaborado pelos autores (2026).
