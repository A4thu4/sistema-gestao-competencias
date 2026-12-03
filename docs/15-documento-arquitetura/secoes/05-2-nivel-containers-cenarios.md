### 5.2 Nível 2: modelos de containers e cenários

### 5.2 Nível 2: modelos de containers e cenários

#### 5.2.1 Diagrama de Pacotes (DPac)

Autor: Arthur Mamedes Borges · Revisor: José Eduardo · Issue: #53 · Referências: OMG (2017), UML 2.5.1; LARMAN (2007), cap. 13; ANTHROPIC (2026), Apêndice B, Seção B.12

O sistema é um monolito modular (`DA-01`): um único artefato, dividido em um pacote por módulo de negócio, mais o pacote `compartilhado`. A Figura 5.2-1 mostra os pacotes de `prototipo/src/main/java/br/edu/pucgoias/sgc` e as dependências entre eles, tiradas dos `import` do código. A seta cheia com `<<use>>` indica que um pacote chama o serviço público de outro. A seta tracejada com triângulo indica que o pacote implementa uma interface definida no outro, o que inverte a dependência (`DA-09`): por exemplo, `privacidade` define `FonteDadosPessoais`, e `avaliacoes` e `resultados` a implementam para entregar os dados da pessoa na cópia pedida pelo titular, sem que `privacidade` dependa deles.

**Figura 5.2-1 — Diagrama de Pacotes**

![Diagrama de Pacotes](../diagramas/dpac-pacotes.png)

Fonte: elaborado pelos autores (2026).

As dependências formam um grafo sem ciclos: `resultados` está no topo, `identidade` e `compartilhado` na base. Para a página inicial, que mostra cartões de vários módulos, a dependência também é invertida: `identidade` define a interface `ContribuicaoPainel`, e `competencias`, `ciclos`, `avaliacoes`, `resultados` e `privacidade` a implementam (`PainelCompetencias`, `PainelCiclos`, `PainelAvaliacoes`, `PainelObservacoes`, `PainelResultados` e `PainelPrivacidade`). Do mesmo modo, o encerramento do ciclo dispara a consolidação dos resultados por evento (`CicloEncerradoEvento`), sem que `ciclos` conheça `resultados`. A Tabela 5.2-1 resume cada pacote.

**Tabela 5.2-1 — Pacotes, responsabilidades e casos de uso**

| Pacote | Responsabilidade | Casos de uso | Dados persistentes | Depende de |
|----------------|--------------------------------|----------------|----------------|--------------------|
| `identidade` | Login, perfis (RH, gestor, colaborador), usuários, cargos e equipes; página inicial que reúne os cartões dos módulos | UC-10 | Sim (`usuario`, `cargo`) | `compartilhado` |
| `competencias` | Catálogo de competências, níveis da escala, questionários por cargo, editor e pré-visualização | UC-01 | Sim (`competencia`, `nivel_escala`, `questionario`, `pergunta` e associações) | `identidade`, `compartilhado` |
| `ciclos` | Ciclos e suas etapas, avaliados, designação de avaliadores e avaliadores externos, convites e lembretes, abertura e encerramento agendados, andamento | UC-02, UC-07 | Sim (`ciclo`, `ciclo_avaliado`, `ciclo_questionario`, `designacao`, `avaliador_externo`) | `competencias`, `identidade`, `compartilhado`; implementa interfaces de `competencias` e `privacidade` |
| `avaliacoes` | Preenchimento com rascunho e salvamento automático, envio anônimo, acesso do avaliador externo pelo link, observações do gestor, reabertura e moderação de comentários | UC-03, UC-08, UC-09 | Sim (`rascunho_resposta`, `avaliacao_enviada`, `resposta`, `observacao`) | `ciclos`, `competencias`, `identidade`, `compartilhado`; implementa interfaces de `competencias` e `privacidade` |
| `resultados` | Consolidação das médias no encerramento, liberação, painéis individual e de equipe, exportação em PDF e Excel, plano de desenvolvimento e lembrete trimestral | UC-04, UC-06 | Sim (`resultado_consolidado`, `meta_desenvolvimento`, `meta_atualizacao`) | `avaliacoes`, `ciclos`, `competencias`, `identidade`, `compartilhado`; implementa interface de `privacidade` |
| `privacidade` | Termo de consentimento e suas versões, aceite, barreira do termo no primeiro acesso, "Meus dados" e solicitações do titular | UC-05 | Sim (`termo_consentimento`, `aceite`, `solicitacao_titular`) | `identidade`, `compartilhado` |
| `compartilhado` | Exceções de negócio, tratamento de erros, log de auditoria e caixa de saída de e-mails | — | Sim (`registro_auditoria`, `email_enviado`) | nenhum |

Fonte: elaborado pelos autores (2026), a partir do código do protótipo.

#### 5.2.2 Casos de uso e protótipos de IHC

O enunciado pede, para **cada** caso de uso do DCdu (Figura 5.1-4), a descrição completa (LARMAN, 2007, cap. 6) e o protótipo de IHC (PIhc). As descrições ficam em [`docs/11-casos-de-uso`](../../11-casos-de-uso) e são inseridas aqui pelo gerador do PDF.

Os protótipos de IHC são as telas do protótipo em código, capturadas em 25/11/2026 com a empresa de exemplo (a captura na largura de celular, em 30/11/2026) ([capturas do protótipo](../../17-prototipo/README.md#capturas)). As telas TL-01 a TL-05 foram desenhadas primeiro no Figma, no Marco 4 ([protótipos no Figma](../../12-prototipos/README.md)), e implementadas a partir desses desenhos. As capturas já incorporam os ajustes pedidos na revisão cruzada do Marco 4: colunas de pares, subordinados e externos na TL-04 (`P-11`; a coluna de externos aparece quando o ciclo tem avaliadores externos), direitos do titular, canal do encarregado e área "Meus dados" na TL-05 (`P-12`) e o gestor como usuário logado na TL-03 (`P-14`). As telas são responsivas (Bootstrap 5, `DA-03`); a Figura 5.2-5 mostra a TL-03 na largura de celular, o que fecha `P-13` (`RNF-07`).

##### UC-01 Gerenciar competências e questionários

Autor: José Eduardo · Revisor: Gabriel Araújo Caetano · Protótipo: Rikelmy Andrade (revisor: Arthur Mamedes Borges)

<!-- incluir: ../../11-casos-de-uso/UC-01-gerenciar-competencias-questionarios.md -->

**Figura 5.2-2 — PIhc TL-01 Gerenciar competências e questionários**

![TL-01](../../17-prototipo/telas/TL-01-gerenciar-competencias.png)

Fonte: elaborado pelos autores (2026), captura do protótipo em código.

##### UC-02 Criar ciclo de avaliação

Autor: José Eduardo · Revisor: Gabriel Araújo Caetano · Protótipo: Rikelmy Andrade (revisor: Arthur Mamedes Borges)

<!-- incluir: ../../11-casos-de-uso/UC-02-criar-ciclo-avaliacao.md -->

**Figura 5.2-3 — PIhc TL-02 Criar ciclo de avaliação**

![TL-02](../../17-prototipo/telas/TL-02-criar-ciclo.png)

Fonte: elaborado pelos autores (2026), captura do protótipo em código.

##### UC-03 Responder avaliação

Autor: Gabriel Araújo Caetano · Revisor: José Eduardo · Protótipo: Rikelmy Andrade (revisor: Arthur Mamedes Borges)

<!-- incluir: ../../11-casos-de-uso/UC-03-responder-avaliacao.md -->

**Figura 5.2-4 — PIhc TL-03 Responder avaliação**

![TL-03](../../17-prototipo/telas/TL-03-responder-avaliacao.png)

Fonte: elaborado pelos autores (2026), captura do protótipo em código.

**Figura 5.2-5 — PIhc TL-03 Responder avaliação na largura de celular**

![TL-03 no celular](../../17-prototipo/telas/TL-03-responder-avaliacao-celular.png)

Fonte: elaborado pelos autores (2026), captura do protótipo em código na largura de celular.

##### UC-04 Consultar resultados da avaliação

Autor: Lorenzo Oliveira Maciel · Revisor: Arthur Mamedes Borges · Protótipo: Rikelmy Andrade (revisor: Arthur Mamedes Borges)

<!-- incluir: ../../11-casos-de-uso/UC-04-consultar-resultados.md -->

**Figura 5.2-6 — PIhc TL-04 Consultar resultados**

![TL-04](../../17-prototipo/telas/TL-04-consultar-resultados.png)

Fonte: elaborado pelos autores (2026), captura do protótipo em código.

##### UC-05 Gerenciar consentimento e dados pessoais

Autor: Arthur Mamedes Borges · Revisor: Lorenzo Oliveira Maciel · Protótipo: Rikelmy Andrade (revisor: Arthur Mamedes Borges)

<!-- incluir: ../../11-casos-de-uso/UC-05-gerenciar-consentimento.md -->

**Figura 5.2-7 — PIhc TL-05 Gerenciar consentimento**

![TL-05](../../17-prototipo/telas/TL-05-gerenciar-consentimento.png)

Fonte: elaborado pelos autores (2026), captura do protótipo em código.

##### UC-06 Gerenciar plano de desenvolvimento

Autor: Lorenzo Oliveira Maciel · Revisor: Rikelmy Andrade · Issue: #69

<!-- incluir: ../../11-casos-de-uso/UC-06-gerenciar-plano-desenvolvimento.md -->

**Figura 5.2-8 — PIhc TL-06 Gerenciar plano de desenvolvimento**

![TL-06](../../17-prototipo/telas/TL-06-plano-desenvolvimento.png)

Fonte: elaborado pelos autores (2026), captura do protótipo em código.

##### UC-07 Acompanhar andamento do ciclo

Autor: José Eduardo · Revisor: Lorenzo Oliveira Maciel · Issue: #70

<!-- incluir: ../../11-casos-de-uso/UC-07-acompanhar-andamento-ciclo.md -->

**Figura 5.2-9 — PIhc TL-07 Acompanhar andamento do ciclo**

![TL-07](../../17-prototipo/telas/TL-07-andamento-ciclo.png)

Fonte: elaborado pelos autores (2026), captura do protótipo em código.

##### UC-08 Registrar observações sobre a equipe

Autor: Gabriel Araújo Caetano · Revisor: Arthur Mamedes Borges · Issue: #71

<!-- incluir: ../../11-casos-de-uso/UC-08-registrar-observacoes.md -->

**Figura 5.2-10 — PIhc TL-08 Registrar observações**

![TL-08](../../17-prototipo/telas/TL-08-observacoes.png)

Fonte: elaborado pelos autores (2026), captura do protótipo em código.

##### UC-09 Reabrir avaliação e moderar comentários

Autor: Arthur Mamedes Borges · Revisor: José Eduardo · Issue: #72

<!-- incluir: ../../11-casos-de-uso/UC-09-reabrir-avaliacao-moderar-comentarios.md -->

**Figura 5.2-11 — PIhc TL-09 Reabrir avaliação e moderar comentários**

![TL-09](../../17-prototipo/telas/TL-09-reabrir-moderar.png)

Fonte: elaborado pelos autores (2026), captura do protótipo em código.

##### UC-10 Autenticar-se

Autor: Rikelmy Andrade · Revisor: Gabriel Araújo Caetano · Issue: #73

<!-- incluir: ../../11-casos-de-uso/UC-10-autenticar-se.md -->

**Figura 5.2-12 — PIhc TL-10 Autenticar-se**

![TL-10](../../17-prototipo/telas/TL-10-autenticar-se.png)

Fonte: elaborado pelos autores (2026), captura do protótipo em código.
