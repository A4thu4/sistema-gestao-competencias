### 5.3 Nível 3: modelos de componentes e comportamentos

#### 5.3.1 Diagramas de Componentes (DCmp) e de Sequência entre componentes (DSeq)

Cada pacote do DPac (seção 5.2.1) tem um DCmp, uma tabela de responsabilidades e um DSeq para cada interação relevante entre componentes. Componente, aqui, é cada bean do Spring do protótipo: controllers da camada `web`, serviços da camada `servico` e repositórios Spring Data da camada `repositorio`. Os nomes são os do código em `prototipo/src/main/java/br/edu/pucgoias/sgc`. Na notação UML 2 (OMG, 2017), o círculo é uma interface oferecida e a seta tracejada indica uso de uma interface ou dependência de outro pacote. Nos DSeq, as mensagens trocadas entre componentes são chamadas de operações das interfaces; as interações entre classes do domínio ficam no nível 4 (seção 5.4.3). Os pacotes se comunicam de duas formas: por chamada direta a um serviço público de outro pacote (por exemplo, `CicloService`) e por interfaces que um pacote declara e outros implementam, descobertas pelo Spring em tempo de execução (`ContribuicaoPainel`, `ConsultaUsoQuestionario`, `FonteDadosPessoais`, `ParticipacaoEmCiclo` e `ResultadoAnterior`). Assim, o pacote que declara a interface não depende dos pacotes que a implementam. Os eventos `EventoAuditoria` e `CicloEncerradoEvento` são publicados pelo `ApplicationEventPublisher` do Spring e tratados por `@EventListener` (DA-08).

##### 5.3.1.1 Pacote `identidade`

Autor: Rikelmy Andrade · Revisor: Lorenzo Oliveira Maciel · Issue: #55 · Referências: OMG (2017); BROWN (C4 model); documentação do Spring Security; ANTHROPIC (2026), Apêndice B, Seção B.13

O pacote `identidade` autentica os usuários internos, aplica as regras de acesso por perfil e oferece aos outros pacotes a consulta de pessoas, cargos e equipes. A Figura 5.3.1-1 mostra os componentes e a Tabela 5.3.1-1 resume o papel de cada um. A página inicial é montada a partir dos cartões que cada pacote fornece pela interface `ContribuicaoPainel`, sem que `identidade` conheça os outros pacotes.

**Figura 5.3.1-1 — DCmp do pacote `identidade`**

![DCmp identidade](../diagramas/dcmp-identidade.png)

Fonte: elaborado pelos autores (2026).

**Tabela 5.3.1-1 — Componentes do pacote `identidade`**

| Componente | Responsabilidade | Interface oferecida | Usa |
|----------------------|------------------------------------|----------------------|--------------------|
| `SegurancaConfig` | Define a cadeia de filtros do Spring Security: rotas públicas, rotas por perfil (`RH`, `GESTOR`), formulário de login, saída e troca do id da sessão no login | `SecurityFilterChain`, `PasswordEncoder` | Spring Security |
| `AutenticacaoService` | Carrega o usuário pelo e-mail e devolve o `UsuarioAutenticado` usado em toda a sessão | `UserDetailsService` | `UsuarioRepository` |
| `UsuarioService` | Consulta pessoas, cargos, áreas, equipe direta e pares; corrige nome e anonimiza titular (LGPD) | `UsuarioService` (usado por todos os pacotes) | `UsuarioRepository`, `CargoRepository` |
| `LoginController` | Mostra a tela de login (`GET /login`) | — | — |
| `InicioController` | Monta a página inicial com os cartões de cada pacote (`GET /`) | — | `ContribuicaoPainel` |
| `PessoasController` | Lista as pessoas da organização para o RH (`GET /pessoas`) | — | `UsuarioService` |
| `UsuarioRepository`, `CargoRepository` | Acesso às tabelas `usuario` e `cargo` | Spring Data JPA | PostgreSQL |
| `ContribuicaoPainel` (interface) | Contrato dos cartões da página inicial, implementado por `PainelCompetencias`, `PainelCiclos`, `PainelAvaliacoes`, `PainelObservacoes`, `PainelResultados` e `PainelPrivacidade` | — | — |

Fonte: elaborado pelos autores (2026).

A Figura 5.3.1-2 mostra a autenticação (UC-10): o Spring Security recebe o formulário, pede o usuário ao `AutenticacaoService`, confere a senha com o `PasswordEncoder` e troca o id da sessão antes de redirecionar para a página inicial.

**Figura 5.3.1-2 — DSeq entre componentes: autenticar usuário (UC-10)**

![DSeq identidade autenticar](../diagramas/dseq-cmp-identidade-autenticar.png)

Fonte: elaborado pelos autores (2026).

##### 5.3.1.2 Pacote `competencias`

Autor: José Eduardo · Revisor: Rikelmy Andrade · Issue: #56 · Referências: OMG (2017); BROWN (C4 model); ANTHROPIC (2026), Apêndice B, Seção B.13

O pacote `competencias` mantém o catálogo de competências e os questionários (UC-01). Ele oferece aos pacotes `ciclos`, `avaliacoes` e `resultados` a leitura dos questionários publicados e do catálogo, e pergunta a eles, pela interface `ConsultaUsoQuestionario`, se um questionário já está em uso antes de permitir alterações. Os componentes estão na Figura 5.3.1-3 e na Tabela 5.3.1-2.

**Figura 5.3.1-3 — DCmp do pacote `competencias`**

![DCmp competencias](../diagramas/dcmp-competencias.png)

Fonte: elaborado pelos autores (2026).

**Tabela 5.3.1-2 — Componentes do pacote `competencias`**

| Componente | Responsabilidade | Interface oferecida | Usa |
|----------------------|------------------------------------|----------------------|--------------------|
| `CompetenciasController` | Telas do catálogo em `/competencias/catalogo`: listar, cadastrar, editar, desativar e reativar | — | `CompetenciaService` |
| `QuestionariosController` | Telas de questionários em `/competencias/questionarios`: criar em branco ou de modelo, copiar, editar, pré-visualizar por tipo de avaliador e publicar | — | `QuestionarioService`, `CompetenciaService`, `UsuarioService` |
| `CompetenciaService` | Regras do catálogo (nome único, desativação), competências padrão por cargo | `CompetenciaService` (usado por `resultados`) | `CompetenciaRepository`, `CargoCompetenciaRepository`, `QuestionarioRepository`, eventos de auditoria |
| `QuestionarioService` | Edição do questionário, escala, perguntas por tipo de avaliador, pendências e publicação; bloqueia a edição de questionário em uso | `QuestionarioService` (usado por `ciclos`, `avaliacoes`, `resultados`) | `QuestionarioRepository`, `CompetenciaRepository`, `CompetenciaService`, `UsuarioService`, `ConsultaUsoQuestionario`, eventos de auditoria |
| `PainelCompetencias` | Cartão da página inicial com rascunhos e publicados | `ContribuicaoPainel` | `QuestionarioService` |
| `ConsultaUsoQuestionario` (interface) | Pergunta se há respostas ou ciclos que usam o questionário; implementada por `UsoQuestionarioEmCiclos` (`ciclos`) e `UsoQuestionarioEmRespostas` (`avaliacoes`) | — | — |
| `CompetenciaRepository`, `CargoCompetenciaRepository`, `QuestionarioRepository` | Acesso às tabelas do pacote | Spring Data JPA | PostgreSQL |

Fonte: elaborado pelos autores (2026).

A Figura 5.3.1-4 mostra a publicação do questionário: o serviço consulta o uso nos outros pacotes, calcula as pendências e só publica quando não há nenhuma. A Figura 5.3.1-5 mostra o salvamento no editor, que passa pela mesma verificação de uso.

**Figura 5.3.1-4 — DSeq entre componentes: publicar questionário (UC-01)**

![DSeq competencias publicar](../diagramas/dseq-cmp-competencias-publicar-questionario.png)

Fonte: elaborado pelos autores (2026).

**Figura 5.3.1-5 — DSeq entre componentes: salvar questionário no editor (UC-01)**

![DSeq competencias salvar](../diagramas/dseq-cmp-competencias-salvar-questionario.png)

Fonte: elaborado pelos autores (2026).

##### 5.3.1.3 Pacote `ciclos`

Autor: José Eduardo · Revisor: Gabriel Araújo Caetano · Issue: #57 · Referências: OMG (2017); BROWN (C4 model); documentação do Spring Boot (agendamento de tarefas); ANTHROPIC (2026), Apêndice B, Seção B.13

O pacote `ciclos` monta o ciclo de avaliação (avaliados, questionário por cargo e avaliadores), controla a abertura e o encerramento, envia convites e lembretes e mostra o andamento (UC-02 e UC-07). A `RotinaDosCiclos` roda periodicamente e abre ou encerra os ciclos nas datas marcadas. No encerramento, `CicloService` publica `CicloEncerradoEvento`, que dispara a consolidação no pacote `resultados`. Os componentes estão na Figura 5.3.1-6 e na Tabela 5.3.1-3.

**Figura 5.3.1-6 — DCmp do pacote `ciclos`**

![DCmp ciclos](../diagramas/dcmp-ciclos.png)

Fonte: elaborado pelos autores (2026).

**Tabela 5.3.1-3 — Componentes do pacote `ciclos`**

| Componente | Responsabilidade | Interface oferecida | Usa |
|----------------------|------------------------------------|----------------------|--------------------|
| `CiclosController` | Etapas da montagem em `/ciclos`: dados, avaliados, avaliadores, resumo, agendar, abrir ou encerrar antes da data, reenviar convites | — | `MontagemCicloService`, `CicloService`, `UsuarioService` |
| `AndamentoController` | Painel de andamento e lembrete manual em `/ciclos/andamento` | — | `AndamentoService` |
| `MontagemCicloService` | Cria e altera o ciclo em rascunho, sugere avaliadores, verifica pendências e agenda | — | `CicloService`, `ConviteService`, `QuestionarioService`, `UsuarioService`, repositórios |
| `CicloService` | Estado do ciclo e das designações; abre, encerra, libera resultado; consultas usadas pelos outros pacotes | `CicloService` (usado por `avaliacoes` e `resultados`), evento `CicloEncerradoEvento` | `ConviteService`, repositórios, eventos |
| `AndamentoService` | Percentual de respostas e pendências por avaliador, no escopo do RH (todos) ou do gestor (equipe direta) | — | `CicloService`, `ConviteService`, `UsuarioService`, repositórios |
| `ConviteService` | Envia convites e lembretes por e-mail, com o link do avaliador externo | — | `EmailService`, `UsuarioService`, `DesignacaoRepository`, `AvaliadorExternoRepository` |
| `RotinaDosCiclos` | Tarefa agendada (`@Scheduled`): abre e encerra nas datas e envia lembretes automáticos | — | `CicloService` |
| `UsoQuestionarioEmCiclos` | Informa os ciclos que usam um questionário | `ConsultaUsoQuestionario` | `CicloRepository` |
| `ParticipacaoEmCicloAberto` | Informa se a pessoa participa de ciclo aberto (exclusão de dados, UC-05) | `ParticipacaoEmCiclo` | `DesignacaoRepository` |
| `PainelCiclos` | Cartões de ciclos e pendências na página inicial | `ContribuicaoPainel` | `MontagemCicloService`, `AndamentoService` |
| `CicloRepository`, `DesignacaoRepository`, `AvaliadorExternoRepository` | Acesso às tabelas do pacote | Spring Data JPA | PostgreSQL |

Fonte: elaborado pelos autores (2026).

A Figura 5.3.1-7 mostra o agendamento: se não há pendências, o ciclo fica agendado e, quando a data de abertura é hoje, já abre e envia os convites. A Figura 5.3.1-8 mostra o encerramento pela rotina e o evento que leva à consolidação. A Figura 5.3.1-9 mostra o acompanhamento e o lembrete manual.

**Figura 5.3.1-7 — DSeq entre componentes: agendar e abrir ciclo (UC-02)**

![DSeq ciclos agendar](../diagramas/dseq-cmp-ciclos-agendar.png)

Fonte: elaborado pelos autores (2026).

**Figura 5.3.1-8 — DSeq entre componentes: encerrar ciclo e consolidar (UC-02, UC-04)**

![DSeq ciclos encerrar](../diagramas/dseq-cmp-ciclos-encerrar.png)

Fonte: elaborado pelos autores (2026).

**Figura 5.3.1-9 — DSeq entre componentes: acompanhar andamento e lembrar pendentes (UC-07)**

![DSeq ciclos lembrete](../diagramas/dseq-cmp-ciclos-lembrete.png)

Fonte: elaborado pelos autores (2026).

##### 5.3.1.4 Pacote `avaliacoes`

Autor: Gabriel Araújo Caetano · Revisor: José Eduardo · Issue: #58 · Referências: OMG (2017); BROWN (C4 model); BRASIL (2018), LGPD; ANTHROPIC (2026), Apêndice B, Seção B.13

O pacote `avaliacoes` recebe as respostas dos avaliadores internos e externos (UC-03), as observações do gestor (UC-08) e a reabertura e moderação feitas pelo RH (UC-09). É o pacote que garante o anonimato (DA-06): enquanto o avaliador preenche, as respostas ficam em `rascunho_resposta`, ligadas à designação; no envio, viram uma `AvaliacaoEnviada` com id aleatório e sem avaliador, e o rascunho é apagado. O `Verificador` guarda só um HMAC da designação, que permite reabrir a avaliação sem revelar a autoria a quem consulta o banco. Para os outros pacotes, o `ConsultaRespostasService` entrega as respostas já sem autoria. Os componentes estão na Figura 5.3.1-10 e na Tabela 5.3.1-4.

**Figura 5.3.1-10 — DCmp do pacote `avaliacoes`**

![DCmp avaliacoes](../diagramas/dcmp-avaliacoes.png)

Fonte: elaborado pelos autores (2026).

**Tabela 5.3.1-4 — Componentes do pacote `avaliacoes`**

| Componente | Responsabilidade | Interface oferecida | Usa |
|----------------------|------------------------------------|----------------------|--------------------|
| `AvaliacoesController` | Lista e formulário do avaliador interno em `/avaliacoes`; salvamento automático por pergunta (JSON) e envio | — | `RespostaService` |
| `ExternoController` | Mesmo fluxo para o avaliador externo em `/externo/{token}`, sem login | — | `RespostaService` |
| `ObservacoesController` | Observações do gestor sobre a equipe em `/observacoes` | — | `ObservacaoService` |
| `ModeracaoController` | Reabertura de avaliação e moderação de comentários em `/moderacao` (RH) | — | `ModeracaoService` |
| `RespostaService` | Abre o formulário, salva o rascunho, confere obrigatórias e grava o envio anônimo | — | `CicloService`, `QuestionarioService`, `UsuarioService`, `ObservacaoService`, `ResultadoAnterior`, `Verificador`, repositórios |
| `ObservacaoService` | Registra, altera e exclui observações; só o gestor direto | — | `UsuarioService`, `CicloService`, `ObservacaoRepository`, eventos |
| `ModeracaoService` | Reabre avaliação enviada (devolve as respostas ao rascunho) e oculta ou exibe comentários | — | `CicloService`, `QuestionarioService`, `UsuarioService`, `EmailService`, `Verificador`, repositórios, eventos |
| `ConsultaRespostasService` | Entrega respostas e comentários visíveis sem autoria | `ConsultaRespostasService` (usado por `resultados`) | `AvaliacaoEnviadaRepository`, `RespostaRepository`, `QuestionarioService` |
| `Verificador` | Calcula `HMAC-SHA256(sgc.chave-verificador, designacaoId)` | — | — |
| `UsoQuestionarioEmRespostas` | Informa se um questionário já tem respostas | `ConsultaUsoQuestionario` | repositórios |
| `FonteObservacoes` | Observações sobre o titular na cópia de dados pessoais | `FonteDadosPessoais` | `ObservacaoService` |
| `PainelAvaliacoes`, `PainelObservacoes` | Cartões de avaliações pendentes e de observações | `ContribuicaoPainel` | `RespostaService`, `ObservacaoService` |
| `ResultadoAnterior` (interface) | Resultado do ciclo anterior mostrado ao chefe no formulário; implementada por `ResultadoAnteriorDoAvaliado` (`resultados`) | — | — |
| `RascunhoRespostaRepository`, `AvaliacaoEnviadaRepository`, `RespostaRepository`, `ObservacaoRepository` | Acesso às tabelas do pacote | Spring Data JPA | PostgreSQL |

Fonte: elaborado pelos autores (2026).

A Figura 5.3.1-11 mostra o salvamento automático de cada resposta. A Figura 5.3.1-12 mostra o envio, em uma única transação. A Figura 5.3.1-13 mostra a reabertura pelo RH, que localiza a avaliação pelo verificador. A Figura 5.3.1-14 mostra o registro de uma observação.

**Figura 5.3.1-11 — DSeq entre componentes: salvar resposta automaticamente (UC-03)**

![DSeq avaliacoes salvar](../diagramas/dseq-cmp-avaliacoes-salvar-resposta.png)

Fonte: elaborado pelos autores (2026).

**Figura 5.3.1-12 — DSeq entre componentes: enviar avaliação (UC-03)**

![DSeq avaliacoes enviar](../diagramas/dseq-cmp-avaliacoes-enviar.png)

Fonte: elaborado pelos autores (2026).

**Figura 5.3.1-13 — DSeq entre componentes: reabrir avaliação enviada (UC-09)**

![DSeq avaliacoes reabrir](../diagramas/dseq-cmp-avaliacoes-reabrir.png)

Fonte: elaborado pelos autores (2026).

**Figura 5.3.1-14 — DSeq entre componentes: registrar observação sobre a equipe (UC-08)**

![DSeq avaliacoes observacao](../diagramas/dseq-cmp-avaliacoes-observacao.png)

Fonte: elaborado pelos autores (2026).

##### 5.3.1.5 Pacote `resultados`

Autor: Lorenzo Oliveira Maciel · Revisor: Arthur Mamedes Borges · Issue: #59 · Referências: OMG (2017); BROWN (C4 model); ANTHROPIC (2026), Apêndice B, Seção B.13

O pacote `resultados` calcula as médias por competência e por grupo de avaliadores quando o ciclo encerra, libera o resultado para as pessoas, mostra o painel individual e o relatório da equipe, exporta em PDF e Excel (UC-04) e mantém o plano de desenvolvimento (UC-06). Os grupos anônimos (pares, subordinados e externos) só aparecem com pelo menos três respostas; chefe e autoavaliação não têm mínimo. Os componentes estão na Figura 5.3.1-15 e na Tabela 5.3.1-5.

**Figura 5.3.1-15 — DCmp do pacote `resultados`**

![DCmp resultados](../diagramas/dcmp-resultados.png)

Fonte: elaborado pelos autores (2026).

**Tabela 5.3.1-5 — Componentes do pacote `resultados`**

| Componente | Responsabilidade | Interface oferecida | Usa |
|----------------------|------------------------------------|----------------------|--------------------|
| `ResultadosController` | Lista, painel individual, relatório de equipe ou área, exportação, liberação e recálculo em `/resultados` | — | `ResultadoService`, `ConsolidacaoService` |
| `PlanosController` | Plano de desenvolvimento, metas, atualizações e lembrete em `/planos` | — | `PlanoService` |
| `ConsolidacaoService` | Escuta `CicloEncerradoEvento`, calcula e grava as médias do ciclo | — | `CicloService`, `QuestionarioService`, `ConsultaRespostasService`, `ResultadoConsolidadoRepository`, eventos |
| `ResultadoService` | Controle de acesso ao resultado, montagem do painel e do relatório, liberação com aviso por e-mail, auditoria de acesso e exportação | — | `CicloService`, `UsuarioService`, `CompetenciaService`, `ConsultaRespostasService`, `EmailService`, `ExportacaoResultados`, repositório, eventos |
| `PlanoService` | Metas do plano (só o gestor direto cria), atualizações de progresso e lembretes trimestrais | — | `ResultadoService`, `UsuarioService`, `CompetenciaService`, `CicloService`, `EmailService`, repositórios, eventos |
| `ExportacaoResultados` | Gera PDF (OpenPDF) e Excel (Apache POI) | — | — |
| `RotinaLembreteMetas` | Tarefa agendada que dispara os lembretes de revisão do plano | — | `PlanoService` |
| `ResultadoAnteriorDoAvaliado` | Resumo do ciclo anterior para o formulário do chefe | `ResultadoAnterior` | `ResultadoService`, `CicloService` |
| `FonteResultados`, `FontePlano` | Resultados e metas do titular na cópia de dados pessoais | `FonteDadosPessoais` | `ResultadoService`, `PlanoService` |
| `PainelResultados` | Cartões de resultados e metas | `ContribuicaoPainel` | `ResultadoService`, `PlanoService` |
| `ResultadoConsolidadoRepository`, `MetaDesenvolvimentoRepository`, `MetaAtualizacaoRepository` | Acesso às tabelas do pacote | Spring Data JPA | PostgreSQL |

Fonte: elaborado pelos autores (2026).

A Figura 5.3.1-16 mostra a consolidação a partir do evento de encerramento. A Figura 5.3.1-17 mostra a liberação dos resultados pelo RH. A Figura 5.3.1-18 mostra a consulta e a exportação do painel individual, com o controle de acesso no servidor. A Figura 5.3.1-19 mostra o registro de uma meta no plano.

**Figura 5.3.1-16 — DSeq entre componentes: consolidar resultados do ciclo (UC-04)**

![DSeq resultados consolidar](../diagramas/dseq-cmp-resultados-consolidar.png)

Fonte: elaborado pelos autores (2026).

**Figura 5.3.1-17 — DSeq entre componentes: liberar resultados do ciclo (UC-04)**

![DSeq resultados liberar](../diagramas/dseq-cmp-resultados-liberar.png)

Fonte: elaborado pelos autores (2026).

**Figura 5.3.1-18 — DSeq entre componentes: consultar e exportar o painel individual (UC-04)**

![DSeq resultados painel](../diagramas/dseq-cmp-resultados-painel.png)

Fonte: elaborado pelos autores (2026).

**Figura 5.3.1-19 — DSeq entre componentes: registrar meta no plano de desenvolvimento (UC-06)**

![DSeq resultados meta](../diagramas/dseq-cmp-resultados-meta.png)

Fonte: elaborado pelos autores (2026).

##### 5.3.1.6 Pacotes `privacidade` e `compartilhado`

Autor: Arthur Mamedes Borges · Revisor: Rikelmy Andrade · Issue: #60 · Referências: OMG (2017); BROWN (C4 model); BRASIL (2018), LGPD; documentação do Spring Framework (eventos de aplicação); ANTHROPIC (2026), Apêndice B, Seção B.13

O pacote `privacidade` trata do termo de consentimento e dos direitos do titular (UC-05): a `BarreiraDoTermo` intercepta toda requisição autenticada e só deixa seguir quem aceitou a versão vigente do termo; o titular consulta os próprios dados, baixa a cópia e abre solicitações de acesso, correção ou exclusão, que o RH atende. A cópia dos dados reúne o que cada pacote informa pela interface `FonteDadosPessoais`. O pacote `compartilhado` oferece o envio de e-mails, o log de auditoria e o tratamento de erros comum. No protótipo, o envio de e-mail é simulado: a mensagem é gravada na tabela `email_enviado` e o RH a consulta em `/emails`. Os componentes estão na Figura 5.3.1-20 e na Tabela 5.3.1-6.

**Figura 5.3.1-20 — DCmp dos pacotes `privacidade` e `compartilhado`**

![DCmp privacidade](../diagramas/dcmp-privacidade.png)

Fonte: elaborado pelos autores (2026).

**Tabela 5.3.1-6 — Componentes dos pacotes `privacidade` e `compartilhado`**

| Componente | Responsabilidade | Interface oferecida | Usa |
|----------------------|------------------------------------|----------------------|--------------------|
| `BarreiraDoTermo` e `PrivacidadeWebConfig` | Interceptor registrado em todas as rotas (exceto login, termo, externo e arquivos estáticos) que redireciona para o termo quem não aceitou a versão vigente | `HandlerInterceptor` | `ConsentimentoService` |
| `TermoController` | Mostra o termo e registra aceite ou recusa em `/privacidade/termo` | — | `ConsentimentoService` |
| `MeusDadosController` | Dados do titular, solicitações e cópia em tela ou PDF em `/privacidade/meus-dados` | — | `DadosPessoaisService`, `SolicitacaoService`, `ConsentimentoService` |
| `AtendimentoController` | Atendimento das solicitações e publicação de nova versão do termo pelo RH | — | `SolicitacaoService`, `ConsentimentoService` |
| `ConsentimentoService` | Termo vigente, aceites, recusas e versões | — | `TermoConsentimentoRepository`, `AceiteRepository`, `UsuarioService`, `EmailService`, eventos |
| `SolicitacaoService` | Registro com protocolo, atendimento com justificativa e efeitos (correção do nome, anonimização) | — | `SolicitacaoTitularRepository`, `UsuarioService`, `EmailService`, `ParticipacaoEmCiclo`, eventos |
| `DadosPessoaisService` | Monta a cópia dos dados pessoais e o PDF | — | `UsuarioService`, `ConsentimentoService`, `SolicitacaoService`, `FonteDadosPessoais` |
| `FonteDadosPessoais`, `ParticipacaoEmCiclo` (interfaces) | Contratos implementados por `avaliacoes`, `resultados` e `ciclos` | — | — |
| `PainelPrivacidade` | Cartão de solicitações em análise para o RH | `ContribuicaoPainel` | `SolicitacaoService` |
| `AuditoriaService` (`compartilhado`) | Escuta `EventoAuditoria` e grava o registro; consulta com filtro | `@EventListener` de `EventoAuditoria` | `RegistroAuditoriaRepository` |
| `EmailService` (`compartilhado`) | Envia (no protótipo, registra) e-mails | `EmailService` (usado por `ciclos`, `avaliacoes`, `resultados`, `privacidade`) | `EmailEnviadoRepository` |
| `AdministracaoController` (`compartilhado`) | Telas de auditoria e de e-mails enviados (RH) | — | `AuditoriaService`, `EmailService` |
| `TratamentoDeErros` (`compartilhado`) | Converte acesso negado, não encontrado e regra de negócio em páginas de erro com o código HTTP certo | `@ControllerAdvice` | — |

Fonte: elaborado pelos autores (2026).

A Figura 5.3.1-21 mostra a barreira do termo e o aceite. A Figura 5.3.1-22 mostra o atendimento de uma solicitação do titular. A Figura 5.3.1-23 mostra a geração da cópia dos dados a partir das fontes dos outros pacotes. A Figura 5.3.1-24 mostra a publicação de eventos para o log de auditoria (DA-08), usada por todos os pacotes: como o `AuditoriaService` participa da mesma transação de quem publicou, uma operação desfeita não deixa registro de auditoria.

**Figura 5.3.1-21 — DSeq entre componentes: exigir e registrar o aceite do termo (UC-05)**

![DSeq privacidade termo](../diagramas/dseq-cmp-privacidade-termo.png)

Fonte: elaborado pelos autores (2026).

**Figura 5.3.1-22 — DSeq entre componentes: atender solicitação do titular (UC-05)**

![DSeq privacidade solicitacao](../diagramas/dseq-cmp-privacidade-solicitacao.png)

Fonte: elaborado pelos autores (2026).

**Figura 5.3.1-23 — DSeq entre componentes: gerar cópia dos dados pessoais (UC-05)**

![DSeq privacidade copia](../diagramas/dseq-cmp-privacidade-copia-dados.png)

Fonte: elaborado pelos autores (2026).

**Figura 5.3.1-24 — DSeq entre componentes: registrar evento no log de auditoria (DA-08)**

![DSeq compartilhado auditoria](../diagramas/dseq-cmp-compartilhado-auditoria.png)

Fonte: elaborado pelos autores (2026).

#### 5.3.2 Esquema Conceitual de Banco de Dados (ECBD)

O enunciado pede um ECBD para cada pacote com dados persistentes. Todos os pacotes de domínio guardam dados, então o ECBD abaixo cobre `identidade`, `competencias`, `ciclos`, `avaliacoes`, `resultados`, `privacidade` e `compartilhado`, com um DCD e um DDC. O ponto de partida foram as entidades e as regras de dados da [seção 3.4 da ERS](../../13-especificacao-requisitos/ers-ieee830.md#34-requisitos-lógicos-de-banco-de-dados); cada classe foi conferida com as entidades do protótipo (`prototipo/src/main/java/br/edu/pucgoias/sgc/<pacote>/dominio`), de modo que classes e atributos têm os nomes do código.

A decisão que mais marca o modelo é a regra 4 da ERS: a autoria das respostas de pares, subordinados e externos não pode ser recuperada por nenhum perfil (`RNF-01`, `DA-06`). Por isso a avaliação enviada (`AvaliacaoEnviada`) não tem associação com a designação nem com o avaliador, e a designação (`Designacao`) guarda só o andamento.

##### 5.3.2.1 Diagrama de Classes de Dados (DCD)

Autor: José Eduardo · Revisor: Rikelmy Andrade · Issue: #54 · Referências: LARMAN (2007), cap. 9; OMG (2017), UML 2.5.1; ERS, seção 3.4; ANTHROPIC (2026), Apêndice B, Seção B.14

O DCD mostra classes, atributos e associações com multiplicidade, sem operações. Os tipos dos atributos são conceituais (Texto, Inteiro, Data, DataHora, Lógico, Decimal e as enumerações do domínio); os tipos físicos ficam no EOBD (5.4.1). Para caber legível em uma página, o diagrama foi dividido em quatro figuras. A Figura 5.3.2-1 traz os pacotes `identidade`, `competencias` e `ciclos`, que formam a estrutura da avaliação: cargos e pessoas, o catálogo de competências e os questionários, e os ciclos com suas designações. As associações `avaliados` e `questionarioPorCargo` de `Ciclo` correspondem aos mapas de mesmo nome na classe Java e às tabelas associativas `ciclo_avaliado` e `ciclo_questionario`.

**Figura 5.3.2-1 — DCD dos pacotes `identidade`, `competencias` e `ciclos`**

![DCD dos pacotes identidade, competencias e ciclos](../diagramas/dcd-dados-1-estrutura-ciclos.png)

Fonte: elaborado pelos autores (2026).

A Figura 5.3.2-2 mostra o pacote `avaliacoes`. Enquanto o avaliador preenche, cada resposta fica em `RascunhoResposta`, ligada à designação, para o salvamento automático (`RF-14`). No envio, as respostas passam para `AvaliacaoEnviada` e `Resposta`, e o rascunho é apagado. A avaliação enviada guarda só ciclo, avaliado, relação e questionário. O comentário de pergunta aberta é um atributo de `Resposta`, que o RH pode ocultar (`RF-22`). Classes de outros pacotes aparecem em cinza, só com o nome.

**Figura 5.3.2-2 — DCD do pacote `avaliacoes`**

![DCD do pacote avaliacoes](../diagramas/dcd-dados-2-avaliacoes.png)

Fonte: elaborado pelos autores (2026).

A Figura 5.3.2-3 mostra o pacote `resultados`: o resultado consolidado, com uma linha por avaliado, competência e grupo de avaliadores no ciclo, e o plano de desenvolvimento, com metas e o histórico de atualizações de cada meta.

**Figura 5.3.2-3 — DCD do pacote `resultados`**

![DCD do pacote resultados](../diagramas/dcd-dados-3-resultados.png)

Fonte: elaborado pelos autores (2026).

A Figura 5.3.2-4 mostra os pacotes `privacidade` (termo de consentimento, aceite e solicitações do titular) e `compartilhado` (registro de auditoria e caixa de saída de e-mails). O registro de auditoria guarda o e-mail de quem agiu como texto, sem associação com `Usuario`, para continuar legível depois de uma exclusão de dados pedida pelo titular.

**Figura 5.3.2-4 — DCD dos pacotes `privacidade` e `compartilhado`**

![DCD dos pacotes privacidade e compartilhado](../diagramas/dcd-dados-4-privacidade-compartilhado.png)

Fonte: elaborado pelos autores (2026).

##### 5.3.2.2 Dicionário de Dados Conceituais (DDC)

Autor: Rikelmy Andrade · Revisor: José Eduardo · Issue: #62 · Referências: ERS, seção 3.4; [lista de requisitos](../../08-requisitos/lista-requisitos.md); BRASIL (2018), LGPD; ANTHROPIC (2026), Apêndice B, Seção B.14

O DDC descreve cada classe do DCD, na ordem dos pacotes, nas Tabelas 5.3.2-1 a 5.3.2-22. Para cada atributo, informa o significado, o domínio de valores, se é obrigatório e a regra ou o requisito de origem. Associações aparecem como atributos quando a multiplicidade ou a regra importa para o entendimento. Tipos físicos e tamanhos ficam no EOBD (5.4.1).

**Tabela 5.3.2-1 — Classe `Cargo` (pacote `identidade`)**

Função ocupada por pessoas da empresa; define o conjunto padrão de competências e o questionário usado no ciclo.

| Atributo | Descrição | Domínio de valores | Obrigatório | Regra ou requisito |
|----------|-----------|--------------------|-------------|--------------------|
| `nome` | Nome do cargo | Texto até 80 caracteres, único | Sim | ERS 3.4 |

Fonte: elaborado pelos autores (2026).

**Tabela 5.3.2-2 — Classe `Usuario` (pacote `identidade`)**

Pessoa com acesso ao sistema. A equipe de um gestor são os usuários que apontam para ele como gestor.

| Atributo | Descrição | Domínio de valores | Obrigatório | Regra ou requisito |
|----------|-----------|--------------------|-------------|--------------------|
| `nome` | Nome completo | Texto até 120 caracteres | Sim | RNF-06 |
| `email` | E-mail de login e de contato | E-mail válido, único | Sim | RF-31 |
| `senhaHash` | Senha guardada só como hash | Hash BCrypt | Sim | RF-31 |
| `perfil` | Perfil de acesso | RH, GESTOR ou COLABORADOR | Sim | RF-33, RNF-03 |
| `cargo` | Cargo atual | Um Cargo | Sim | ERS 3.4 |
| `gestor` | Gestor direto | Um Usuario diferente do próprio | Não | RF-10 |
| `area` | Área da empresa | Texto até 80 caracteres | Sim | RF-21 |
| `ativo` | Pode entrar e ser avaliado | Verdadeiro ou falso | Sim | UC-10 |
| `criadoEm` | Momento do cadastro | Data e hora | Sim | — |

Fonte: elaborado pelos autores (2026).

**Tabela 5.3.2-3 — Classe `Competencia` (pacote `competencias`)**

Conhecimento, habilidade ou atitude avaliada. Desativada, nunca apagada.

| Atributo | Descrição | Domínio de valores | Obrigatório | Regra ou requisito |
|----------|-----------|--------------------|-------------|--------------------|
| `nome` | Nome da competência | Texto até 100 caracteres, único | Sim | RF-01 |
| `descricao` | Descrição mostrada ao avaliador | Texto até 500 caracteres | Sim | RF-01 |
| `tipo` | Natureza da competência | TECNICA ou COMPORTAMENTAL | Sim | RF-01 |
| `ativa` | Disponível para novos questionários | Verdadeiro ou falso | Sim | ERS 3.4, regra 1 |

Fonte: elaborado pelos autores (2026).

**Tabela 5.3.2-4 — Classe `Questionario` (pacote `competencias`)**

Instrumento de avaliação de um cargo, ou modelo pronto. Com respostas, não muda: copia-se.

| Atributo | Descrição | Domínio de valores | Obrigatório | Regra ou requisito |
|----------|-----------|--------------------|-------------|--------------------|
| `nome` | Nome do questionário | Texto até 120 caracteres | Sim | RF-03 |
| `cargo` | Cargo a que se destina | Um Cargo; obrigatório para publicar, exceto modelo | Não | RF-02 |
| `escalaMax` | Nota máxima da escala | 5 ou 10 | Sim | RF-04 |
| `situacao` | Estado de edição | RASCUNHO ou PUBLICADO | Sim | UC-01 |
| `modelo` | É um modelo pronto | Verdadeiro ou falso | Sim | RF-07 |
| `origem` | Questionário de que foi copiado | Um Questionario | Não | RF-07; ERS 3.4, regra 2 |
| `criadoEm` | Momento da criação | Data e hora | Sim | — |
| `publicadoEm` | Momento da publicação | Data e hora | Não | UC-01 |

Fonte: elaborado pelos autores (2026).

**Tabela 5.3.2-5 — Classe `CompetenciaNoQuestionario` (pacote `competencias`)**

Classe de associação entre Questionario e Competencia.

| Atributo | Descrição | Domínio de valores | Obrigatório | Regra ou requisito |
|----------|-----------|--------------------|-------------|--------------------|
| `ordem` | Posição da competência no questionário | Inteiro positivo | Sim | RF-03 |

Fonte: elaborado pelos autores (2026).

**Tabela 5.3.2-6 — Classe `Pergunta` (pacote `competencias`)**

Item de um questionário, ligado a uma competência.

| Atributo | Descrição | Domínio de valores | Obrigatório | Regra ou requisito |
|----------|-----------|--------------------|-------------|--------------------|
| `texto` | Enunciado | Texto até 500 caracteres | Sim | RF-03 |
| `tipo` | Forma de resposta | ESCALA ou ABERTA | Sim | RF-05 |
| `obrigatoria` | Precisa de resposta para o envio | Verdadeiro ou falso | Sim | RF-15 |
| `ordem` | Posição dentro da competência | Inteiro positivo | Sim | RF-03 |
| `paraChefe`, `paraAuto`, `paraPar`, `paraSubordinado`, `paraExterno` | Relações para as quais a pergunta aparece | Verdadeiro ou falso, um por relação | Sim | RF-11, RF-34 |

Fonte: elaborado pelos autores (2026).

**Tabela 5.3.2-7 — Classe `NivelEscala` (pacote `competencias`)**

Significado de cada valor da escala de um questionário.

| Atributo | Descrição | Domínio de valores | Obrigatório | Regra ou requisito |
|----------|-----------|--------------------|-------------|--------------------|
| `valor` | Valor da escala | 1 até escalaMax, único no questionário | Sim | RF-04 |
| `descricao` | O que o valor significa | Texto até 200 caracteres | Sim | RF-25 |

Fonte: elaborado pelos autores (2026).

**Tabela 5.3.2-8 — Classe `Ciclo` (pacote `ciclos`)**

Período de avaliação com tipos, pessoas avaliadas, questionário de cada cargo e designações.

| Atributo | Descrição | Domínio de valores | Obrigatório | Regra ou requisito |
|----------|-----------|--------------------|-------------|--------------------|
| `nome` | Nome do ciclo | Texto até 120 caracteres | Sim | RF-08 |
| `tipoChefe`, `tipoAuto`, `tipoPares`, `tipoSubordinados` | Tipos de avaliação do ciclo | Verdadeiro ou falso; ao menos um verdadeiro | Sim | RF-08 |
| `dataAbertura` | Início das respostas | Data, não anterior a hoje ao agendar | Sim | RF-09 |
| `dataEncerramento` | Fim das respostas | Data posterior à abertura | Sim | RF-09 |
| `situacao` | Etapa do ciclo | RASCUNHO, AGENDADO, ABERTO ou ENCERRADO | Sim | UC-02, UC-07 |
| `resultadoLiberado` | Resultado visível aos colaboradores | Verdadeiro ou falso | Sim | RF-24 |
| `liberadoEm`, `abertoEm`, `encerradoEm` | Momentos das mudanças de etapa | Data e hora | Não | RNF-05 |
| `criadoEm` | Momento da criação | Data e hora | Sim | — |
| `avaliados` | Pessoas avaliadas e o cargo de cada uma na escolha | Pares Usuario e Cargo | Sim | RF-10 |
| `questionarioPorCargo` | Questionário publicado de cada cargo avaliado | Pares Cargo e Questionario publicado | Sim | RF-02, UC-02 |

Fonte: elaborado pelos autores (2026).

**Tabela 5.3.2-9 — Classe `AvaliadorExterno` (pacote `ciclos`)**

Pessoa de fora da empresa convidada para um ciclo. Só nome e e-mail.

| Atributo | Descrição | Domínio de valores | Obrigatório | Regra ou requisito |
|----------|-----------|--------------------|-------------|--------------------|
| `nome` | Nome | Texto até 120 caracteres | Sim | RF-34, RNF-06 |
| `email` | E-mail que recebe o link | E-mail válido | Sim | RF-34 |

Fonte: elaborado pelos autores (2026).

**Tabela 5.3.2-10 — Classe `Designacao` (pacote `ciclos`)**

Quem avalia quem no ciclo, e em que relação. Guarda só o andamento; não liga à resposta enviada.

| Atributo | Descrição | Domínio de valores | Obrigatório | Regra ou requisito |
|----------|-----------|--------------------|-------------|--------------------|
| `avaliado` | Pessoa avaliada | Um Usuario | Sim | RF-10 |
| `avaliador` ou `avaliadorExterno` | Quem avalia | Um Usuario ou um AvaliadorExterno, nunca os dois | Sim | RF-10, RF-34 |
| `relacao` | Relação do avaliador com o avaliado | CHEFE, AUTO, PAR, SUBORDINADO ou EXTERNO | Sim | RF-11 |
| `situacao` | Andamento da avaliação | NAO_INICIADA, EM_PREENCHIMENTO ou ENVIADA | Sim | RF-13, RF-16 |
| `token` | Chave do link individual do externo | Texto aleatório, único | Não | RF-34 |
| `conviteEnviadoEm` | Momento do convite | Data e hora | Não | RF-12 |
| `ultimoLembreteEm` | Momento do último lembrete | Data e hora | Não | RF-12 |

Fonte: elaborado pelos autores (2026).

**Tabela 5.3.2-11 — Classe `RascunhoResposta` (pacote `avaliacoes`)**

Resposta ainda em preenchimento, salva automaticamente e apagada no envio.

| Atributo | Descrição | Domínio de valores | Obrigatório | Regra ou requisito |
|----------|-----------|--------------------|-------------|--------------------|
| `nota` | Nota dada | 1 até a escala do questionário | Não | RF-04, RF-14 |
| `naoAvalia` | "Não tenho como avaliar" | Verdadeiro ou falso; exclui a nota | Sim | RF-06 |
| `texto` | Resposta da pergunta aberta | Texto até 2000 caracteres | Não | RF-05 |
| `atualizadoEm` | Último salvamento | Data e hora | Sim | RF-14 |

Fonte: elaborado pelos autores (2026).

**Tabela 5.3.2-12 — Classe `AvaliacaoEnviada` (pacote `avaliacoes`)**

Avaliação concluída. Não guarda designação, avaliador nem data, para que a autoria não possa ser recuperada.

| Atributo | Descrição | Domínio de valores | Obrigatório | Regra ou requisito |
|----------|-----------|--------------------|-------------|--------------------|
| `id` | Identificador | UUID aleatório | Sim | RNF-01, DA-06 |
| `ciclo`, `avaliado`, `questionario` | Contexto da avaliação | Ciclo, Usuario e Questionario | Sim | RF-19 |
| `relacao` | Grupo do avaliador | CHEFE, AUTO, PAR, SUBORDINADO ou EXTERNO | Sim | RF-20 |
| `verificador` | HMAC da designação, só para reabertura | 64 caracteres hexadecimais, único; nunca exibido | Sim | RF-16, UC-09 |

Fonte: elaborado pelos autores (2026).

**Tabela 5.3.2-13 — Classe `Resposta` (pacote `avaliacoes`)**

Resposta a uma pergunta numa avaliação enviada. O comentário de pergunta aberta pode ser ocultado pelo RH.

| Atributo | Descrição | Domínio de valores | Obrigatório | Regra ou requisito |
|----------|-----------|--------------------|-------------|--------------------|
| `nota` | Nota dada | 1 a 10, dentro da escala | Não | RF-04 |
| `naoAvalia` | "Não tenho como avaliar" | Verdadeiro ou falso; exclui a nota | Sim | RF-06 |
| `texto` | Comentário | Texto até 2000 caracteres | Não | RF-05, RF-22 |
| `comentarioOculto` | Comentário retirado dos resultados | Verdadeiro ou falso | Sim | RF-22 |
| `motivoOcultacao` | Motivo da moderação | Texto até 300 caracteres | Não | RF-22, RNF-05 |

Fonte: elaborado pelos autores (2026).

**Tabela 5.3.2-14 — Classe `Observacao` (pacote `avaliacoes`)**

Fato registrado pelo gestor sobre um colaborador da equipe ao longo do período.

| Atributo | Descrição | Domínio de valores | Obrigatório | Regra ou requisito |
|----------|-----------|--------------------|-------------|--------------------|
| `gestor`, `colaborador` | Quem registrou e sobre quem | Usuario gestor e Usuario da equipe direta | Sim | RF-17, RNF-03 |
| `tipo` | Natureza do fato | POSITIVO ou MELHORIA | Sim | RF-17 |
| `descricao` | Fato observado | Texto até 1000 caracteres | Sim | RF-17 |
| `dataFato` | Quando ocorreu | Data | Sim | RF-17 |
| `criadaEm` | Momento do registro | Data e hora | Sim | — |

Fonte: elaborado pelos autores (2026).

**Tabela 5.3.2-15 — Classe `ResultadoConsolidado` (pacote `resultados`)**

Média de um avaliado numa competência, por grupo de avaliadores, num ciclo. Derivado das respostas.

| Atributo | Descrição | Domínio de valores | Obrigatório | Regra ou requisito |
|----------|-----------|--------------------|-------------|--------------------|
| `ciclo`, `avaliado`, `competencia` | Chave do resultado | Combinação única com o grupo | Sim | RF-19 |
| `grupo` | Grupo de avaliadores | CHEFE, AUTO, PAR, SUBORDINADO ou EXTERNO | Sim | RF-20 |
| `media` | Média aritmética das notas | Decimal com 2 casas | Não | RF-19, RNF-12 |
| `numRespostas` | Avaliações do grupo com nota | Inteiro; grupos de pares, subordinados e externos só aparecem com 3 ou mais | Sim | RNF-02; ERS 3.4, regra 5 |
| `escalaMax` | Escala usada | 5 ou 10 | Sim | RF-26; ERS 3.4, regra 9 |

Fonte: elaborado pelos autores (2026).

**Tabela 5.3.2-16 — Classe `MetaDesenvolvimento` (pacote `resultados`)**

Meta do plano de desenvolvimento de um colaborador.

| Atributo | Descrição | Domínio de valores | Obrigatório | Regra ou requisito |
|----------|-----------|--------------------|-------------|--------------------|
| `colaborador`, `gestor` | Dono do plano e quem acompanha | Usuario e seu gestor | Sim | RF-27 |
| `ciclo` | Ciclo que originou a meta | Um Ciclo | Não | RF-27 |
| `competencia` | Competência a desenvolver | Uma Competencia | Sim | RF-27 |
| `descricao` | Objetivo | Texto até 300 caracteres | Sim | RF-27 |
| `acoes` | Ações planejadas | Texto até 1000 caracteres | Sim | RF-27 |
| `prazo` | Data limite | Data | Sim | RF-27 |
| `situacao` | Andamento | NAO_INICIADA, EM_ANDAMENTO, CONCLUIDA ou CANCELADA | Sim | RF-28 |
| `criadaEm` | Momento da criação | Data e hora | Sim | — |
| `ultimoLembreteEm` | Último lembrete trimestral | Data e hora | Não | RF-28 |

Fonte: elaborado pelos autores (2026).

**Tabela 5.3.2-17 — Classe `MetaAtualizacao` (pacote `resultados`)**

Registro de progresso de uma meta, com data.

| Atributo | Descrição | Domínio de valores | Obrigatório | Regra ou requisito |
|----------|-----------|--------------------|-------------|--------------------|
| `autor` | Quem registrou | Usuario colaborador ou gestor | Sim | RF-28 |
| `situacao` | Situação após a atualização | NAO_INICIADA, EM_ANDAMENTO, CONCLUIDA ou CANCELADA | Sim | RF-28 |
| `progresso` | Descrição do progresso | Texto até 1000 caracteres | Sim | RF-28 |
| `criadaEm` | Momento do registro | Data e hora | Sim | RF-28 |

Fonte: elaborado pelos autores (2026).

**Tabela 5.3.2-18 — Classe `TermoConsentimento` (pacote `privacidade`)**

Versão do termo de consentimento para o tratamento de dados.

| Atributo | Descrição | Domínio de valores | Obrigatório | Regra ou requisito |
|----------|-----------|--------------------|-------------|--------------------|
| `versao` | Identificação da versão | Texto até 20 caracteres, único | Sim | RF-29 |
| `texto` | Texto integral | Texto livre | Sim | RF-29, LGPD |
| `resumoMudancas` | O que mudou na versão | Texto até 1000 caracteres | Não | UC-05 |
| `vigenteDesde` | Início da vigência | Data e hora | Sim | RF-29 |

Fonte: elaborado pelos autores (2026).

**Tabela 5.3.2-19 — Classe `Aceite` (pacote `privacidade`)**

Aceite de uma versão do termo por um usuário.

| Atributo | Descrição | Domínio de valores | Obrigatório | Regra ou requisito |
|----------|-----------|--------------------|-------------|--------------------|
| `usuario`, `termo` | Quem aceitou e qual versão | Par único Usuario e TermoConsentimento | Sim | RF-29 |
| `aceitoEm` | Momento do aceite | Data e hora | Sim | RF-29; ERS 3.4, regra 7 |

Fonte: elaborado pelos autores (2026).

**Tabela 5.3.2-20 — Classe `SolicitacaoTitular` (pacote `privacidade`)**

Pedido do titular de dados (LGPD, art. 18).

| Atributo | Descrição | Domínio de valores | Obrigatório | Regra ou requisito |
|----------|-----------|--------------------|-------------|--------------------|
| `protocolo` | Número do pedido | Texto até 20 caracteres, único | Sim | RF-30 |
| `tipo` | Direito exercido | ACESSO, CORRECAO ou EXCLUSAO | Sim | RF-30 |
| `descricao` | Texto do pedido | Texto até 1000 caracteres | Sim | RF-30 |
| `dadoIncorreto`, `valorCorreto` | Dado a corrigir e valor certo | Texto até 200 caracteres | Não | RF-30 |
| `situacao` | Andamento | EM_ANALISE, ATENDIDA, ATENDIDA_PARCIAL ou NEGADA | Sim | RF-30 |
| `justificativa` | Resposta do RH | Texto até 1000 caracteres | Não | RF-30 |
| `criadaEm`, `concluidaEm` | Abertura e conclusão | Data e hora | Sim | RF-30 |
| `concluidaPor` | RH que concluiu | Um Usuario do RH | Não | RNF-05 |

Fonte: elaborado pelos autores (2026).

**Tabela 5.3.2-21 — Classe `RegistroAuditoria` (pacote `compartilhado`)**

Registro de uma ação sensível. Sem associação com Usuario, para continuar legível após exclusão de dados.

| Atributo | Descrição | Domínio de valores | Obrigatório | Regra ou requisito |
|----------|-----------|--------------------|-------------|--------------------|
| `usuario` | E-mail de quem agiu | Texto até 160 caracteres | Sim | RNF-05 |
| `acao` | Código da ação | Texto até 60 caracteres, como CICLO_AGENDADO | Sim | RNF-05 |
| `detalhe` | O que foi afetado | Texto até 500 caracteres | Não | RNF-05 |
| `motivo` | Motivo informado | Texto até 500 caracteres | Não | RF-16, RF-22 |
| `ocorridoEm` | Momento da ação | Data e hora | Sim | RNF-05 |

Fonte: elaborado pelos autores (2026).

**Tabela 5.3.2-22 — Classe `EmailEnviado` (pacote `compartilhado`)**

Mensagem gerada pelo sistema. O protótipo grava aqui em vez de enviar e-mail real.

| Atributo | Descrição | Domínio de valores | Obrigatório | Regra ou requisito |
|----------|-----------|--------------------|-------------|--------------------|
| `para` | Destinatário | E-mail | Sim | RF-12, RF-24 |
| `assunto` | Assunto | Texto até 200 caracteres | Sim | RF-12 |
| `corpo` | Corpo da mensagem | Texto até 4000 caracteres | Sim | RF-12 |
| `tipo` | Finalidade | Texto, como CONVITE ou LEMBRETE | Sim | RF-12 |
| `criadoEm` | Momento do envio | Data e hora | Sim | — |

Fonte: elaborado pelos autores (2026).
