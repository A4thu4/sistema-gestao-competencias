## Apêndices

### Apêndice A — Registros de reuniões e comunicações da equipe

Autor: Arthur Mamedes Borges · Revisor: Gabriel Araújo Caetano · Issue: #65 · Referências: ANTHROPIC (2026), Apêndice B, Seções B.15 e B.17

O enunciado usa estes registros na avaliação individual (interação com a equipe) e no registro de riscos (descumprimento de compromisso). A Tabela A.1 lista as reuniões e as comunicações com evidência verificável: o enunciado da Parte III e os pull requests, issues, comentários e milestones do repositório no GitHub. As conversas por mensagem do grupo da equipe não foram anexadas, para não expor telefones e outros dados pessoais.

**Tabela A.1 — Reuniões e comunicações da Parte III**

| Data | Canal | Participantes | Assunto | Decisões e encaminhamentos | Evidência |
|------------|-----------------|------------------------|-----------------------------|------------------------------------|-----------------|
| 16/11/2026 | Aula | Equipe e docente | Kickoff da Parte III | Apresentação do enunciado: documento único de arquitetura e desenho detalhado em PDF, entregue também impresso em 03/12; apresentação em 03 e 04/12; regras de autoria e revisão, uso de IA e registros da equipe | [Enunciado da Parte III](https://github.com/A4thu4/sistema-gestao-competencias/blob/main/docs/15-documento-arquitetura/enunciado-parte-iii.md) |
| 17/11/2026 | GitHub, PR #66 | Arthur Mamedes Borges | Estrutura inicial do Marco 5 (documento de arquitetura, projeto do banco e protótipo) | Estrutura integrada à `main` em 19/11 | [PR #66](https://github.com/A4thu4/sistema-gestao-competencias/pull/66) |
| 19/11/2026 | GitHub, PR #75, issues e milestones | Arthur Mamedes Borges | Alinhamento ao enunciado da Parte III e divisão de autoria e revisão | Itens IT-01 a IT-36 com autor e revisor; issues #50 a #65 atualizadas e #67 a #74 criadas; milestones 5.1 (23/11), 5.2 (29/11) e 5.3 (02/12) | [PR #75](https://github.com/A4thu4/sistema-gestao-competencias/pull/75) |
| 23/11/2026 | GitHub, PR #76 | Gabriel Araújo Caetano | Protótipo em código com os casos de uso UC-01 a UC-10 | Protótipo aberto para revisão da equipe, um pacote por responsável | [PR #76](https://github.com/A4thu4/sistema-gestao-competencias/pull/76) |
| 25/11/2026 | Grupo da turma | Turma e docente | Pedido para mostrar o sistema à docente | Revisão e melhorias do protótipo antes da demonstração | [Comentário na issue #63](https://github.com/A4thu4/sistema-gestao-competencias/issues/63#issuecomment-7169980775) |
| 25/11/2026 | GitHub, issue #63 | Gabriel Araújo Caetano | Revisão do protótipo, roteiro de demonstração e uso de IA | Cada responsável revisa no PR #76 o pacote da sua issue (#55 a #60) e registra o nome no README do protótipo | [Comentário na issue #63](https://github.com/A4thu4/sistema-gestao-competencias/issues/63#issuecomment-7169980775) |
| 30/11/2026 | GitHub, pull request da branch `docs/parte-3-redacao` | Gabriel Araújo Caetano | Rascunho completo dos 36 itens para a revisão cruzada | Cada autor revisa e ajusta o próprio item; cada revisor registra a revisão até 02/12 | [PR #77](https://github.com/A4thu4/sistema-gestao-competencias/pull/77) |
| 02/12/2026 | GitHub, branch `entrega/parte-3-completa` | Arthur Mamedes Borges | Consolidação das branches da Parte III e roteiro da revisão cruzada | Trabalho das branches `feat/prototipo-completo`, `docs/parte-3-realinhamento` e `docs/parte-3-redacao` em uma branch de entrega, com commits por item e responsável; revisão de cada item registrada em `docs/09-revisao/revisao-cruzada-parte3.md` | [Revisão cruzada da Parte III](https://github.com/A4thu4/sistema-gestao-competencias/blob/main/docs/09-revisao/revisao-cruzada-parte3.md) |
| 03/12/2026 | GitHub, PR #78 e #79, issues #50 a #74 | Arthur Mamedes Borges | Integração da entrega à `main` e fechamento dos cards da Parte III | Entrega integrada à `main`; PRs #75 a #77 fechados por terem sido incorporados no #78; issues #50 a #74 fechadas, com as pendências restantes registradas nos comentários | [PR #78](https://github.com/A4thu4/sistema-gestao-competencias/pull/78) |

Fonte: elaborado pelos autores (2026), a partir do histórico do repositório no GitHub.

**Tabela A.2 — Ocorrências de descumprimento de compromisso**

| Data | Integrante | Compromisso | O que ocorreu | Comunicação feita |
|-----------|------------------|--------------------|-------------------------------|--------------------|
| — | — | — | Nenhuma ocorrência registrada até o momento | — |

Fonte: elaborado pelos autores (2026).

Em 30/11/2026, as issues dos milestones 5.1 (prazo 23/11) e 5.2 (prazo 29/11) continuavam abertas no GitHub, embora o conteúdo já estivesse no rascunho do PR #77. O trabalho foi integrado à `main` em 03/12 (PR #78), e a equipe não registrou descumprimento de compromisso.

### Apêndice B — Prompts submetidos a ferramentas de IA

Autor: Arthur Mamedes Borges · Revisor: Gabriel Araújo Caetano · Issue: #65 · Referências: ANTHROPIC (2026), Apêndice B, Seções B.15 e B.17

Este apêndice traz o texto completo de cada prompt com mais de um parágrafo submetido a ferramentas de IA na Parte III, como pede o enunciado. As referências correspondentes estão na lista de [referências](06-referencias.md#uso-de-inteligência-artificial). A Tabela B.1 resume a ferramenta, a data e o item em que cada resultado foi usado; as Seções B.1 a B.17 trazem os textos. Os prompts B.1 a B.9 foram usados no protótipo em código e estão registrados em [uso-de-ia.md](../../17-prototipo/uso-de-ia.md); os prompts B.10 a B.15 foram usados na redação do rascunho deste documento; B.16 e B.17, na estrutura inicial e na versão de entrega. Endereços de máquinas internas foram omitidos; o restante está como foi enviado.

**Tabela B.1 — Prompts submetidos a ferramentas de IA**

| Seção | Título | Ferramenta | Data | Usado em |
|-------|--------|------------|------|----------|
| B.1 | Regras comuns de desenvolvimento do protótipo | Anthropic, Claude Code | 23/11/2026 | Todos os pacotes de `prototipo/` |
| B.2 | Pacote `ciclos` (UC-02, UC-07) | Anthropic, Claude Code | 23/11/2026 | `prototipo/`, pacote `ciclos` |
| B.3 | Pacote `resultados` (UC-04, UC-06) | Anthropic, Claude Code | 23/11/2026 | `prototipo/`, pacote `resultados` |
| B.4 | Pacote `avaliacoes`, parte 2 (UC-03, UC-08, UC-09) | Anthropic, Claude Code | 23/11/2026 | `prototipo/`, pacote `avaliacoes` |
| B.5 | Revisão do protótipo | Anthropic, Claude Code | 25/11/2026 | [Revisão de 25/11](../../17-prototipo/revisao-2026-11-25.md) |
| B.6 | Instruções dos agentes de desenvolvimento | Anthropic, Claude Code | 25/11/2026 | Melhorias do protótipo de 25/11 |
| B.7 | Melhorias de visual e textos | Anthropic, Claude Code | 25/11/2026 | Telas do protótipo (TL-01 a TL-10) |
| B.8 | Melhorias funcionais e dados de exemplo | Anthropic, Claude Code | 25/11/2026 | Dados de exemplo e regras do protótipo |
| B.9 | Segunda rodada: comentários de exemplo e autoavaliação | Anthropic, Claude Code | 25/11/2026 | Resultados do protótipo |
| B.10 | Regras comuns da redação da Parte III | Anthropic, Claude Code | 30/11/2026 | Todos os itens (IT-01 a IT-36) |
| B.11 | Frente A: seções 1 a 4 | Anthropic, Claude Code | 30/11/2026 | IT-02 a IT-07 |
| B.12 | Frente B: níveis 1 e 2 | Anthropic, Claude Code | 30/11/2026 | IT-08 a IT-21 |
| B.13 | Frente C: componentes e classes por pacote | Anthropic, Claude Code | 30/11/2026 | IT-22 a IT-27 |
| B.14 | Frente D: dados, operações e contratos | Anthropic, Claude Code | 30/11/2026 | IT-28 a IT-33 |
| B.15 | Frente E: capa, referências e apêndices | Anthropic, Claude Code | 30/11/2026 | IT-01, IT-34, IT-35 e IT-36 |
| B.16 | Estrutura do Marco 5 e alinhamento ao enunciado | Anthropic, Claude Code | 16 e 19/11/2026 | Estrutura do documento (PR #66 e PR #75) |
| B.17 | Consolidação da entrega e versão final | Anthropic, Claude Code | 02 e 03/12/2026 | Versões 0.4 e 1.0, Apêndice A e Seções B.16 e B.17 |

Fonte: elaborado pelos autores (2026).

#### B.1 Regras comuns de desenvolvimento do protótipo

Texto completo: [B1-brief-comum.md](../../17-prototipo/ia/B1-brief-comum.md).

<!-- incluir: ../../17-prototipo/ia/B1-brief-comum.md -->

#### B.2 Pacote `ciclos` (UC-02, UC-07)

Texto completo: [B2-brief-ciclos.md](../../17-prototipo/ia/B2-brief-ciclos.md).

<!-- incluir: ../../17-prototipo/ia/B2-brief-ciclos.md -->

#### B.3 Pacote `resultados` (UC-04, UC-06)

Texto completo: [B3-brief-resultados.md](../../17-prototipo/ia/B3-brief-resultados.md).

<!-- incluir: ../../17-prototipo/ia/B3-brief-resultados.md -->

#### B.4 Pacote `avaliacoes`, parte 2 (UC-03, UC-08, UC-09)

Texto completo: [B4-brief-avaliacoes.md](../../17-prototipo/ia/B4-brief-avaliacoes.md).

<!-- incluir: ../../17-prototipo/ia/B4-brief-avaliacoes.md -->

#### B.5 Revisão do protótipo

Texto completo: [B5-revisao.md](../../17-prototipo/ia/B5-revisao.md).

<!-- incluir: ../../17-prototipo/ia/B5-revisao.md -->

#### B.6 Instruções dos agentes de desenvolvimento

Texto completo: [B6-instrucoes-agentes.md](../../17-prototipo/ia/B6-instrucoes-agentes.md).

<!-- incluir: ../../17-prototipo/ia/B6-instrucoes-agentes.md -->

#### B.7 Melhorias de visual e textos

Texto completo: [B7-melhorias-visuais.md](../../17-prototipo/ia/B7-melhorias-visuais.md).

<!-- incluir: ../../17-prototipo/ia/B7-melhorias-visuais.md -->

#### B.8 Melhorias funcionais e dados de exemplo

Texto completo: [B8-melhorias-funcionais.md](../../17-prototipo/ia/B8-melhorias-funcionais.md).

<!-- incluir: ../../17-prototipo/ia/B8-melhorias-funcionais.md -->

#### B.9 Segunda rodada: comentários de exemplo e autoavaliação

Texto completo: [B9-segunda-rodada.md](../../17-prototipo/ia/B9-segunda-rodada.md).

<!-- incluir: ../../17-prototipo/ia/B9-segunda-rodada.md -->

#### B.10 Regras comuns da redação da Parte III

Texto completo: [B10-regras-comuns-redacao.md](../ia/B10-regras-comuns-redacao.md).

<!-- incluir: ../ia/B10-regras-comuns-redacao.md -->

#### B.11 Frente A: seções 1 a 4

Texto completo: [B11-frente-a-secoes-1-a-4.md](../ia/B11-frente-a-secoes-1-a-4.md).

<!-- incluir: ../ia/B11-frente-a-secoes-1-a-4.md -->

#### B.12 Frente B: níveis 1 e 2

Texto completo: [B12-frente-b-niveis-1-e-2.md](../ia/B12-frente-b-niveis-1-e-2.md).

<!-- incluir: ../ia/B12-frente-b-niveis-1-e-2.md -->

#### B.13 Frente C: componentes e classes por pacote

Texto completo: [B13-frente-c-componentes-e-classes.md](../ia/B13-frente-c-componentes-e-classes.md).

<!-- incluir: ../ia/B13-frente-c-componentes-e-classes.md -->

#### B.14 Frente D: dados, operações e contratos

Texto completo: [B14-frente-d-dados-operacoes-contratos.md](../ia/B14-frente-d-dados-operacoes-contratos.md).

<!-- incluir: ../ia/B14-frente-d-dados-operacoes-contratos.md -->

#### B.15 Frente E: capa, referências e apêndices

Texto completo: [B15-frente-e-capa-referencias-apendices.md](../ia/B15-frente-e-capa-referencias-apendices.md).

<!-- incluir: ../ia/B15-frente-e-capa-referencias-apendices.md -->

#### B.16 Estrutura do Marco 5 e alinhamento ao enunciado

Texto completo: [B16-estrutura-marco-5-e-alinhamento.md](../ia/B16-estrutura-marco-5-e-alinhamento.md).

<!-- incluir: ../ia/B16-estrutura-marco-5-e-alinhamento.md -->

#### B.17 Consolidação da entrega e versão final

Texto completo: [B17-consolidacao-e-versao-de-entrega.md](../ia/B17-consolidacao-e-versao-de-entrega.md).

<!-- incluir: ../ia/B17-consolidacao-e-versao-de-entrega.md -->

### Apêndice C — Rastreabilidade entre requisitos, casos de uso, arquitetura e código

Autor: Arthur Mamedes Borges · Revisor: Rikelmy Andrade · Issue: #64 · Referências: LARMAN (2007); ANTHROPIC (2026), Apêndice B, Seção B.15

Este apêndice estende a [matriz vertical do Marco 4](../../14-rastreabilidade/matriz-vertical.md) até o código do protótipo, para atender ao objetivo de rastreabilidade do enunciado. A Tabela C.1 liga cada requisito funcional ao caso de uso, à tela, ao pacote, aos componentes (controllers e serviços), à classe e operação que o implementam e às tabelas do banco. A Tabela C.2 faz o mesmo para os requisitos não funcionais, pela decisão de arquitetura `DA-NN` da [seção 3.2](03-requisitos-nao-funcionais.md#32-racional-dos-mecanismos-arquiteturais-adotados) e pelo mecanismo no código. Os nomes são os de `prototipo/src/main/java/br/edu/pucgoias/sgc` e das migrações em `prototipo/src/main/resources/db/migration`.

**Tabela C.1 — Requisito funcional × caso de uso × tela × pacote × componente × classe e operação × tabela**

| Requisito | Caso de uso | Tela | Pacote | Componente | Classe e operação | Tabela |
|-----------|-------------|------|--------|------------|-------------------|--------|
| `RF-01` | UC-01 | TL-01 | `competencias` | `CompetenciasController`, `CompetenciaService` | `CompetenciaService.cadastrar`, `alterar`, `desativar`, `reativar` | `competencia` |
| `RF-02` | UC-01 | TL-01 | `competencias` | `QuestionariosController`, `QuestionarioService`, `CompetenciaService` | `QuestionarioService.salvar` → `CompetenciaService.definirPadraoDoCargo`; `CompetenciaService.padraoDoCargo` | `cargo_competencia`, `cargo` |
| `RF-03` | UC-01 | TL-01 | `competencias` | `QuestionariosController`, `QuestionarioService` | `QuestionarioService.criarEmBranco`, `incluirCompetencia`, `salvar`, `publicar` | `questionario`, `questionario_competencia`, `pergunta` |
| `RF-04` | UC-01 | TL-01 | `competencias` | `QuestionariosController`, `QuestionarioService` | `QuestionarioService.salvar`; classe `NivelEscala` | `nivel_escala` |
| `RF-05` | UC-01 | TL-01 | `competencias` | `QuestionariosController`, `QuestionarioService` | `QuestionarioService.salvar`; enumeração `TipoPergunta` | `pergunta` |
| `RF-06` | UC-01, UC-03 | TL-01, TL-03 | `avaliacoes`, `resultados` | `RespostaService`, `ConsolidacaoService` | `RespostaInformada`; `CalculoConsolidacao` (item "não tenho como avaliar" fora da média) | `resposta` |
| `RF-07` | UC-01 | TL-01 | `competencias` | `QuestionariosController`, `QuestionarioService` | `QuestionarioService.modelos`, `criarDeModelo`, `anteriores`, `duplicar` | `questionario` |
| `RF-08` | UC-02 | TL-02 | `ciclos` | `CiclosController`, `MontagemCicloService` | `MontagemCicloService.criar`, `salvarAvaliados`, `retirarTipo` | `ciclo`, `ciclo_questionario`, `ciclo_avaliado` |
| `RF-09` | UC-02, UC-03 | TL-02, TL-03 | `ciclos` | `MontagemCicloService`, `CicloService`, `RotinaDosCiclos` | `MontagemCicloService.alterarDados`, `alterarEncerramento`; `CicloService.aceitaRespostas`, `encerrar`; `RotinaDosCiclos.executar` | `ciclo` |
| `RF-10` | UC-02 | TL-02 | `ciclos` | `CiclosController`, `MontagemCicloService` | `MontagemCicloService.refazerSugestao`, `incluirAvaliador`, `removerDesignacao` | `designacao` |
| `RF-11` | UC-03 | TL-03 | `avaliacoes`, `competencias` | `RespostaService`, `QuestionarioService` | `RespostaService.abrir` → `QuestionarioService.detalharPara` (perguntas da relação do avaliador) | `designacao`, `pergunta` |
| `RF-12` | UC-02, UC-07 | TL-02, TL-07 | `ciclos`, `compartilhado` | `ConviteService`, `AndamentoController`, `AndamentoService`, `RotinaDosCiclos`, `EmailService` | `ConviteService.enviarConvitesPendentes`, `lembrar`; `RotinaDosCiclos.executar` (lembretes automáticos); `AndamentoService.enviarLembrete` (lembrete pela tela); `EmailService.enviar` | `email_enviado` |
| `RF-13` | UC-07 | TL-07 | `ciclos` | `AndamentoController`, `AndamentoService` | `AndamentoService.andamento`, `ciclosParaAcompanhar` | `designacao` |
| `RF-14` | UC-03 | TL-03 | `avaliacoes` | `AvaliacoesController`, `RespostaService` | `RespostaService.salvar`, `salvarTodas` | `rascunho_resposta` |
| `RF-15` | UC-03 | TL-03 | `avaliacoes` | `AvaliacoesController`, `RespostaService` | `RespostaService.enviarAvaliacao` (`AvaliacaoComPendenciasException`) | `rascunho_resposta` |
| `RF-16` | UC-03, UC-09 | TL-03, TL-09 | `avaliacoes`, `ciclos` | `ModeracaoController`, `ModeracaoService`, `CicloService` | `ModeracaoService.reabrir` → `CicloService.reabrir` | `avaliacao_enviada`, `rascunho_resposta`, `registro_auditoria` |
| `RF-17` | UC-03, UC-08 | TL-03, TL-08 | `avaliacoes` | `ObservacoesController`, `ObservacaoService` | `ObservacaoService.registrar`, `alterar`, `excluir`, `observacoesDoPeriodo` | `observacao` |
| `RF-18` | UC-03 | TL-03 | `avaliacoes`, `resultados` | `RespostaService`, `ResultadoAnteriorDoAvaliado` | Interface `ResultadoAnterior`, implementada por `ResultadoAnteriorDoAvaliado` | `resultado_consolidado` |
| `RF-19` | UC-04 | TL-04 | `resultados`, `ciclos` | `ConsolidacaoService`, `CicloService` | `CicloService.encerrar` publica `CicloEncerradoEvento` → `ConsolidacaoService.aoEncerrar` → `consolidarResultados` (`CalculoConsolidacao`) | `resultado_consolidado` |
| `RF-20` | UC-04 | TL-04 | `resultados` | `ResultadosController`, `ResultadoService` | `ResultadoService.painel` (`PainelIndividual`, `DadosRadar`) | `resultado_consolidado` |
| `RF-21` | UC-04 | TL-04 | `resultados` | `ResultadosController`, `ResultadoService` | `ResultadoService.relatorioEquipe`, `relatorioArea` (`RelatorioEquipe`) | `resultado_consolidado` |
| `RF-22` | UC-04, UC-09 | TL-04, TL-09 | `avaliacoes` | `ModeracaoController`, `ModeracaoService`, `ConsultaRespostasService` | `ModeracaoService.ocultar`, `exibir`; `ConsultaRespostasService.comentariosVisiveis` | `resposta`, `registro_auditoria` |
| `RF-23` | UC-04 | TL-04 | `resultados` | `ResultadosController`, `ResultadoService`, `ExportacaoResultados` | `ResultadoService.exportarPainel`, `exportarRelatorio`; `ExportacaoResultados.painelPdf`, `painelExcel`, `relatorioPdf`, `relatorioExcel` | `resultado_consolidado` |
| `RF-24` | UC-04 | TL-04 | `resultados`, `ciclos` | `ResultadosController`, `ResultadoService`, `CicloService` | `ResultadoService.liberar` → `liberarCiclo` → `CicloService.liberarResultado`; `EmailService.enviar` | `ciclo`, `email_enviado` |
| `RF-25` | UC-03 | TL-03 | `avaliacoes`, `competencias` | `AvaliacoesController`, `RespostaService` | `RespostaService.abrir` (competências e descrição dos níveis no formulário) | `questionario`, `nivel_escala` |
| `RF-26` | UC-04 | TL-04 | `resultados` | `ResultadosController`, `ResultadoService` | `ResultadoService.painel` (`Evolucao`) | `resultado_consolidado` |
| `RF-27` | UC-06 | TL-06 | `resultados` | `PlanosController`, `PlanoService` | `PlanoService.plano`, `criarMeta` | `meta_desenvolvimento` |
| `RF-28` | UC-06 | TL-06 | `resultados` | `PlanosController`, `PlanoService`, `RotinaLembreteMetas` | `PlanoService.atualizarMeta`, `enviarLembretesTrimestrais`; `RotinaLembreteMetas.executar` | `meta_atualizacao`, `email_enviado` |
| `RF-29` | UC-05, UC-10 | TL-05, TL-10 | `privacidade` | `BarreiraDoTermo`, `TermoController`, `ConsentimentoService` | `BarreiraDoTermo.preHandle` → `ConsentimentoService.idTermoVigente`; `ConsentimentoService.aceitar` | `termo_consentimento`, `aceite` |
| `RF-30` | UC-05 | TL-05 | `privacidade` | `MeusDadosController`, `AtendimentoController`, `DadosPessoaisService`, `SolicitacaoService` | `DadosPessoaisService.gerarCopia`, `gerarPdf`; `SolicitacaoService.registrar`, `concluir` | `solicitacao_titular`, `aceite` |
| `RF-31` | UC-10 | TL-10 | `identidade` | `LoginController`, `SegurancaConfig`, `AutenticacaoService` | `AutenticacaoService.loadUserByUsername` (chamada pelo Spring Security no login) | `usuario` |
| `RF-32` | UC-10 | TL-10 | `identidade` | Fora do protótipo | SSO registrado como fora do escopo do protótipo no [README do protótipo](../../../prototipo/README.md#fora-do-escopo-do-protótipo) | — |
| `RF-33` | UC-10 | TL-10 | `identidade` | `SegurancaConfig`, `UsuarioService` | Enumeração `Perfil`; regras de acesso por rota em `SegurancaConfig` | `usuario` |
| `RF-34` | UC-02, UC-03 | TL-02, TL-03 | `ciclos`, `avaliacoes` | `CiclosController`, `MontagemCicloService`, `ExternoController`, `RespostaService` | `MontagemCicloService.incluirExterno`; `ConviteService.linkExterno`; `RespostaService.abrirExterno`, `enviarExterno` | `avaliador_externo`, `designacao` |

Fonte: elaborado pelos autores (2026), a partir da [matriz vertical do Marco 4](../../14-rastreabilidade/matriz-vertical.md) e do código do protótipo.

**Tabela C.2 — Requisito não funcional × decisão de arquitetura × mecanismo no código**

| Requisito | Decisão | Pacote | Mecanismo, classe e operação | Tabela |
|-----------|---------|--------|------------------------------|--------|
| `RNF-01` | DA-06 | `avaliacoes` | Resposta enviada sem avaliador: `AvaliacaoEnviada` com id aleatório; rascunho em `RascunhoResposta` até o envio; `Verificador` (HMAC da designação) só para a reabertura | `avaliacao_enviada`, `resposta`, `rascunho_resposta` |
| `RNF-02` | DA-06 | `resultados` | Mínimo de 3 respostas por grupo: `RegrasDeExibicao`, `NotaGrupo`, `CalculoConsolidacao` | `resultado_consolidado` |
| `RNF-03` | DA-05 | `identidade`, `resultados` | Regras por perfil em `SegurancaConfig`; equipe direta por `UsuarioService.ehGestorDireto` e `equipeDireta`; conferência no `ResultadoService` | `usuario` |
| `RNF-04` | DA-07 | `identidade` | Cookie de sessão `HttpOnly` e `SameSite` em `application.yml`; HTTPS no proxy reverso. Criptografia em repouso fora do protótipo | — |
| `RNF-05` | DA-08 | `compartilhado` | `EventoAuditoria` publicado pelos serviços e gravado por `AuditoriaService.registrar`; consulta em `AdministracaoController` | `registro_auditoria` |
| `RNF-06` | DA-14 | `privacidade`, `ciclos` | `DadosPessoaisService.dadosCadastrais`; avaliador externo só com nome e e-mail (`AvaliadorExterno`) | `usuario`, `avaliador_externo` |
| `RNF-07` | DA-03 | Todos | Layout responsivo com Bootstrap 5 em `templates/fragments/layout.html` | — |
| `RNF-08` | DA-03 | `avaliacoes` | Salvamento automático (`static/js/responder-avaliacao.js` → `RespostaService.salvar`) e pendências marcadas no formulário | `rascunho_resposta` |
| `RNF-09` | DA-03 | `privacidade` | Texto do termo em `TextoTermo` e `templates/privacidade/termo.html` | `termo_consentimento` |
| `RNF-10` | DA-03 | Todos | Cor primária na variável CSS `--sgc-primaria` e logotipo no layout | — |
| `RNF-11` | DA-13, DA-03 | Todos | Teste de carga fora do escopo do protótipo | — |
| `RNF-12` | DA-04 | `resultados` | `CalculoConsolidacao` com `BigDecimal` e ordem fixa; `ConsolidacaoService.recalcular` | `resultado_consolidado` |
| `RNF-13` | DA-01, DA-09 | `competencias` | Competências, questionários e escalas cadastrados pela interface (`CompetenciaService`, `QuestionarioService`) | `competencia`, `questionario`, `nivel_escala` |

Fonte: elaborado pelos autores (2026).
