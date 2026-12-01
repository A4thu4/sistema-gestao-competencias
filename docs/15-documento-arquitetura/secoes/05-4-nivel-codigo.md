### 5.4 Nível 4: modelos de código

#### 5.4.1 Esquema Operacional de Banco de Dados (EOBD)

Autor: Rikelmy Andrade · Revisor: José Eduardo · Issue: #62 · Referências: documentação do PostgreSQL 16; ERS, seção 3.4; ANTHROPIC (2026), Apêndice B, Seção B.14

O EOBD é o esquema físico do PostgreSQL 16, criado pelas migrações Flyway em `prototipo/src/main/resources/db/migration/` (`V1_1` a `V6_1`). As Tabelas 5.4.1-1 a 5.4.1-25 descrevem as 25 tabelas, na ordem das migrações, e foram geradas a partir desses arquivos, de modo que tipos, tamanhos, nulidade, chaves, padrões e restrições são os mesmos do banco.

**Mapeamento do DCD.** Cada classe do DCD virou uma tabela com o nome em `snake_case` e no singular. Cada associação para um virou uma chave estrangeira `<papel>_id` (por exemplo, `designacao.avaliador_id`); as composições usam `on delete cascade`. As associações muitos para muitos viraram tabelas associativas com chave primária composta: `cargo_competencia`, `questionario_competencia`, `ciclo_questionario` e `ciclo_avaliado`. As enumerações viraram `varchar` com `check`. Chaves primárias são `bigint generated always as identity`, exceto em `avaliacao_enviada`, cuja chave é um `uuid` aleatório gerado pela aplicação, para que a ordem dos identificadores não revele a ordem dos envios (`RNF-01`, `DA-06`). Datas e horas usam `timestamp with time zone`.

**Normalização.** O esquema está na 3ª forma normal, com três redundâncias mantidas de propósito, todas de valor histórico: `resultado_consolidado.escala_max` repete a escala do questionário para comparar ciclos com escalas diferentes (ERS 3.4, regra 9); `avaliacao_enviada.questionario_id` registra o questionário de fato respondido; e `meta_desenvolvimento.gestor_id` guarda o gestor que acompanhou a meta, mesmo que o gestor da pessoa mude depois.

**Tamanhos.** Para os tipos de tamanho fixo, a coluna "Tamanho" traz o espaço de armazenamento no PostgreSQL (por exemplo, 8 bytes para `bigint` e `timestamptz`); para `varchar`, o número máximo de caracteres; para `numeric`, a precisão e a escala.

**Tabela 5.4.1-1 — Tabela `cargo`**

Cargos da empresa. Pacote: `identidade`. Migração: `V1_1`.

| Coluna | Tipo | Tamanho | Nulo | Chave | Padrão | Descrição |
|--------|------|---------|------|-------|--------|-----------|
| `id` | `bigint` | 8 bytes | Não | PK | identity | Identificador gerado pelo banco |
| `nome` | `varchar` | 80 caracteres | Não | UK | — | Nome do cargo, único |

Fonte: elaborado pelos autores (2026), a partir de `prototipo/src/main/resources/db/migration/V1_1__cria_cargo_usuario.sql`.

**Tabela 5.4.1-2 — Tabela `usuario`**

Pessoas com acesso ao sistema, com perfil, cargo, gestor direto e área. Pacote: `identidade`. Migração: `V1_1`.

| Coluna | Tipo | Tamanho | Nulo | Chave | Padrão | Descrição |
|--------|------|---------|------|-------|--------|-----------|
| `id` | `bigint` | 8 bytes | Não | PK | identity | Identificador gerado pelo banco |
| `nome` | `varchar` | 120 caracteres | Não | — | — | Nome completo |
| `email` | `varchar` | 160 caracteres | Não | UK | — | E-mail de login e de contato, único |
| `senha_hash` | `varchar` | 100 caracteres | Não | — | — | Hash BCrypt da senha |
| `perfil` | `varchar` | 20 caracteres | Não | — | — | Perfil de acesso: RH, GESTOR ou COLABORADOR (`check`) |
| `cargo_id` | `bigint` | 8 bytes | Não | FK → `cargo` | — | Cargo atual |
| `gestor_id` | `bigint` | 8 bytes | Sim | FK → `usuario` | — | Gestor direto; nulo para quem não tem gestor |
| `area` | `varchar` | 80 caracteres | Não | — | — | Área da empresa, usada nos relatórios |
| `ativo` | `boolean` | 1 byte | Não | — | `true` | Indica se o usuário pode entrar e ser avaliado |
| `criado_em` | `timestamptz` | 8 bytes | Não | — | `now()` | Data e hora do cadastro |

Restrições: `check (gestor_id is null or gestor_id <> id)`.

Índices: `ix_usuario_gestor` em `(gestor_id)`; `ix_usuario_cargo` em `(cargo_id)`.

Fonte: elaborado pelos autores (2026), a partir de `prototipo/src/main/resources/db/migration/V1_1__cria_cargo_usuario.sql`.

**Tabela 5.4.1-3 — Tabela `competencia`**

Catálogo de competências técnicas e comportamentais. Pacote: `competencias`. Migração: `V2_1`.

| Coluna | Tipo | Tamanho | Nulo | Chave | Padrão | Descrição |
|--------|------|---------|------|-------|--------|-----------|
| `id` | `bigint` | 8 bytes | Não | PK | identity | Identificador gerado pelo banco |
| `nome` | `varchar` | 100 caracteres | Não | UK | — | Nome da competência, único |
| `descricao` | `varchar` | 500 caracteres | Não | — | — | Descrição mostrada ao avaliador |
| `tipo` | `varchar` | 20 caracteres | Não | — | — | TECNICA ou COMPORTAMENTAL (`check`) |
| `ativa` | `boolean` | 1 byte | Não | — | `true` | Falso quando desativada; nunca é apagada (ERS 3.4, regra 1) |

Fonte: elaborado pelos autores (2026), a partir de `prototipo/src/main/resources/db/migration/V2_1__cria_competencia_questionario.sql`.

**Tabela 5.4.1-4 — Tabela `cargo_competencia`**

Associativa: conjunto padrão de competências de cada cargo (RF-02). Pacote: `competencias`. Migração: `V2_1`.

| Coluna | Tipo | Tamanho | Nulo | Chave | Padrão | Descrição |
|--------|------|---------|------|-------|--------|-----------|
| `cargo_id` | `bigint` | 8 bytes | Não | PK, FK → `cargo` | — | Cargo |
| `competencia_id` | `bigint` | 8 bytes | Não | PK, FK → `competencia` | — | Competência padrão do cargo |

Fonte: elaborado pelos autores (2026), a partir de `prototipo/src/main/resources/db/migration/V2_1__cria_competencia_questionario.sql`.

**Tabela 5.4.1-5 — Tabela `questionario`**

Questionários de avaliação e modelos prontos (RF-07). Pacote: `competencias`. Migração: `V2_1`.

| Coluna | Tipo | Tamanho | Nulo | Chave | Padrão | Descrição |
|--------|------|---------|------|-------|--------|-----------|
| `id` | `bigint` | 8 bytes | Não | PK | identity | Identificador gerado pelo banco |
| `nome` | `varchar` | 120 caracteres | Não | — | — | Nome do questionário |
| `cargo_id` | `bigint` | 8 bytes | Sim | FK → `cargo` | — | Cargo a que se destina; nulo em modelo ou rascunho |
| `escala_max` | `smallint` | 2 bytes | Não | — | — | Nota máxima da escala: 5 ou 10 (`check`) |
| `situacao` | `varchar` | 20 caracteres | Não | — | — | RASCUNHO ou PUBLICADO (`check`) |
| `modelo` | `boolean` | 1 byte | Não | — | `false` | Verdadeiro para modelo pronto (RF-07) |
| `origem_id` | `bigint` | 8 bytes | Sim | FK → `questionario` | — | Questionário de que este foi copiado |
| `criado_em` | `timestamptz` | 8 bytes | Não | — | `now()` | Data e hora da criação |
| `publicado_em` | `timestamptz` | 8 bytes | Sim | — | — | Data e hora da publicação |

Restrições: `check (modelo or cargo_id is not null or situacao = 'RASCUNHO')`.

Fonte: elaborado pelos autores (2026), a partir de `prototipo/src/main/resources/db/migration/V2_1__cria_competencia_questionario.sql`.

**Tabela 5.4.1-6 — Tabela `questionario_competencia`**

Associativa: competências de um questionário, com a ordem de exibição. Pacote: `competencias`. Migração: `V2_1`.

| Coluna | Tipo | Tamanho | Nulo | Chave | Padrão | Descrição |
|--------|------|---------|------|-------|--------|-----------|
| `questionario_id` | `bigint` | 8 bytes | Não | PK, FK → `questionario` (cascade) | — | Questionário |
| `competencia_id` | `bigint` | 8 bytes | Não | PK, FK → `competencia` | — | Competência avaliada no questionário |
| `ordem` | `smallint` | 2 bytes | Não | — | — | Ordem de exibição da competência |

Fonte: elaborado pelos autores (2026), a partir de `prototipo/src/main/resources/db/migration/V2_1__cria_competencia_questionario.sql`.

**Tabela 5.4.1-7 — Tabela `pergunta`**

Perguntas de escala ou abertas de um questionário (RF-03, RF-05, RF-11). Pacote: `competencias`. Migração: `V2_1`.

| Coluna | Tipo | Tamanho | Nulo | Chave | Padrão | Descrição |
|--------|------|---------|------|-------|--------|-----------|
| `id` | `bigint` | 8 bytes | Não | PK | identity | Identificador gerado pelo banco |
| `questionario_id` | `bigint` | 8 bytes | Não | FK → `questionario` (cascade) | — | Questionário a que a pergunta pertence |
| `competencia_id` | `bigint` | 8 bytes | Não | FK → `competencia` | — | Competência que a pergunta mede |
| `texto` | `varchar` | 500 caracteres | Não | — | — | Enunciado da pergunta |
| `tipo` | `varchar` | 10 caracteres | Não | — | — | ESCALA ou ABERTA (`check`) |
| `obrigatoria` | `boolean` | 1 byte | Não | — | `true` | Se precisa de resposta para o envio (RF-15) |
| `ordem` | `smallint` | 2 bytes | Não | — | — | Ordem dentro da competência |
| `para_chefe` | `boolean` | 1 byte | Não | — | `true` | Aparece para o chefe (RF-11) |
| `para_auto` | `boolean` | 1 byte | Não | — | `true` | Aparece na autoavaliação |
| `para_par` | `boolean` | 1 byte | Não | — | `true` | Aparece para os pares |
| `para_subordinado` | `boolean` | 1 byte | Não | — | `true` | Aparece para os subordinados |
| `para_externo` | `boolean` | 1 byte | Não | — | `true` | Aparece para os avaliadores externos |

Índices: `ix_pergunta_questionario` em `(questionario_id)`.

Fonte: elaborado pelos autores (2026), a partir de `prototipo/src/main/resources/db/migration/V2_1__cria_competencia_questionario.sql`.

**Tabela 5.4.1-8 — Tabela `nivel_escala`**

Descrição de cada nível da escala de um questionário (RF-04, RF-25). Pacote: `competencias`. Migração: `V2_1`.

| Coluna | Tipo | Tamanho | Nulo | Chave | Padrão | Descrição |
|--------|------|---------|------|-------|--------|-----------|
| `id` | `bigint` | 8 bytes | Não | PK | identity | Identificador gerado pelo banco |
| `questionario_id` | `bigint` | 8 bytes | Não | FK → `questionario` (cascade) | — | Questionário |
| `valor` | `smallint` | 2 bytes | Não | — | — | Valor do nível; único por questionário |
| `descricao` | `varchar` | 200 caracteres | Não | — | — | O que o nível significa (RF-25) |

Unicidade: `(questionario_id, valor)`.

Fonte: elaborado pelos autores (2026), a partir de `prototipo/src/main/resources/db/migration/V2_1__cria_competencia_questionario.sql`.

**Tabela 5.4.1-9 — Tabela `ciclo`**

Ciclos de avaliação, com tipos, período, situação e liberação do resultado. Pacote: `ciclos`. Migração: `V3_1`.

| Coluna | Tipo | Tamanho | Nulo | Chave | Padrão | Descrição |
|--------|------|---------|------|-------|--------|-----------|
| `id` | `bigint` | 8 bytes | Não | PK | identity | Identificador gerado pelo banco |
| `nome` | `varchar` | 120 caracteres | Não | — | — | Nome do ciclo |
| `tipo_chefe` | `boolean` | 1 byte | Não | — | `false` | Inclui a avaliação do chefe |
| `tipo_auto` | `boolean` | 1 byte | Não | — | `false` | Inclui a autoavaliação |
| `tipo_pares` | `boolean` | 1 byte | Não | — | `false` | Inclui a avaliação por pares |
| `tipo_subordinados` | `boolean` | 1 byte | Não | — | `false` | Inclui subordinados avaliando o líder (360º) |
| `data_abertura` | `date` | 4 bytes | Não | — | — | Data de abertura |
| `data_encerramento` | `date` | 4 bytes | Não | — | — | Data de encerramento, posterior à abertura |
| `situacao` | `varchar` | 20 caracteres | Não | — | — | RASCUNHO, AGENDADO, ABERTO ou ENCERRADO (`check`) |
| `resultado_liberado` | `boolean` | 1 byte | Não | — | `false` | Resultado liberado aos colaboradores (RF-24) |
| `liberado_em` | `timestamptz` | 8 bytes | Sim | — | — | Data e hora da liberação |
| `aberto_em` | `timestamptz` | 8 bytes | Sim | — | — | Data e hora em que o ciclo abriu |
| `encerrado_em` | `timestamptz` | 8 bytes | Sim | — | — | Data e hora em que o ciclo encerrou |
| `criado_em` | `timestamptz` | 8 bytes | Não | — | `now()` | Data e hora da criação |

Restrições: `check (data_encerramento > data_abertura)`.

Fonte: elaborado pelos autores (2026), a partir de `prototipo/src/main/resources/db/migration/V3_1__cria_ciclo_designacao.sql`.

**Tabela 5.4.1-10 — Tabela `ciclo_questionario`**

Associativa: questionário publicado usado para cada cargo avaliado no ciclo. Pacote: `ciclos`. Migração: `V3_1`.

| Coluna | Tipo | Tamanho | Nulo | Chave | Padrão | Descrição |
|--------|------|---------|------|-------|--------|-----------|
| `ciclo_id` | `bigint` | 8 bytes | Não | PK, FK → `ciclo` (cascade) | — | Ciclo |
| `cargo_id` | `bigint` | 8 bytes | Não | PK, FK → `cargo` | — | Cargo avaliado no ciclo |
| `questionario_id` | `bigint` | 8 bytes | Não | FK → `questionario` | — | Questionário publicado usado para o cargo |

Fonte: elaborado pelos autores (2026), a partir de `prototipo/src/main/resources/db/migration/V3_1__cria_ciclo_designacao.sql`.

**Tabela 5.4.1-11 — Tabela `avaliador_externo`**

Avaliadores externos convidados para um ciclo (RF-34, RNF-06). Pacote: `ciclos`. Migração: `V3_1`.

| Coluna | Tipo | Tamanho | Nulo | Chave | Padrão | Descrição |
|--------|------|---------|------|-------|--------|-----------|
| `id` | `bigint` | 8 bytes | Não | PK | identity | Identificador gerado pelo banco |
| `ciclo_id` | `bigint` | 8 bytes | Não | FK → `ciclo` (cascade) | — | Ciclo para o qual foi convidado |
| `nome` | `varchar` | 120 caracteres | Não | — | — | Nome do avaliador externo |
| `email` | `varchar` | 160 caracteres | Não | — | — | E-mail que recebe o link individual |

Fonte: elaborado pelos autores (2026), a partir de `prototipo/src/main/resources/db/migration/V3_1__cria_ciclo_designacao.sql`.

**Tabela 5.4.1-12 — Tabela `designacao`**

Quem avalia quem no ciclo e em que relação; guarda só o andamento (RF-13, RNF-01). Pacote: `ciclos`. Migração: `V3_1`.

| Coluna | Tipo | Tamanho | Nulo | Chave | Padrão | Descrição |
|--------|------|---------|------|-------|--------|-----------|
| `id` | `bigint` | 8 bytes | Não | PK | identity | Identificador gerado pelo banco |
| `ciclo_id` | `bigint` | 8 bytes | Não | FK → `ciclo` (cascade) | — | Ciclo |
| `avaliado_id` | `bigint` | 8 bytes | Não | FK → `usuario` | — | Pessoa avaliada |
| `avaliador_id` | `bigint` | 8 bytes | Sim | FK → `usuario` | — | Avaliador interno; nulo para externo |
| `avaliador_externo_id` | `bigint` | 8 bytes | Sim | FK → `avaliador_externo` (cascade) | — | Avaliador externo; nulo para interno |
| `relacao` | `varchar` | 15 caracteres | Não | — | — | CHEFE, AUTO, PAR, SUBORDINADO ou EXTERNO (`check`) |
| `situacao` | `varchar` | 20 caracteres | Não | — | `'NAO_INICIADA'` | NAO_INICIADA, EM_PREENCHIMENTO ou ENVIADA (`check`) |
| `token` | `varchar` | 64 caracteres | Sim | UK | — | Token do link individual do externo, único |
| `convite_enviado_em` | `timestamptz` | 8 bytes | Sim | — | — | Quando o convite foi enviado |
| `ultimo_lembrete_em` | `timestamptz` | 8 bytes | Sim | — | — | Último lembrete enviado (RF-12) |

Restrições: `check ((avaliador_id is not null) <> (avaliador_externo_id is not null))`; `check ((relacao = 'EXTERNO') = (avaliador_externo_id is not null))`; `check (relacao <> 'AUTO' or avaliador_id = avaliado_id)`; `check (relacao = 'AUTO' or avaliador_id is null or avaliador_id <> avaliado_id)`.

Índices: `ix_designacao_ciclo` em `(ciclo_id)`; `ix_designacao_avaliador` em `(avaliador_id)`; `ux_designacao_interna` (único) em `(ciclo_id, avaliado_id, avaliador_id, relacao)` `where avaliador_id is not null`.

Fonte: elaborado pelos autores (2026), a partir de `prototipo/src/main/resources/db/migration/V3_1__cria_ciclo_designacao.sql`.

**Tabela 5.4.1-13 — Tabela `ciclo_avaliado`**

Associativa: pessoas avaliadas no ciclo e o cargo de cada uma no momento da escolha. Pacote: `ciclos`. Migração: `V3_2`.

| Coluna | Tipo | Tamanho | Nulo | Chave | Padrão | Descrição |
|--------|------|---------|------|-------|--------|-----------|
| `ciclo_id` | `bigint` | 8 bytes | Não | PK, FK → `ciclo` (cascade) | — | Ciclo |
| `avaliado_id` | `bigint` | 8 bytes | Não | PK, FK → `usuario` | — | Pessoa avaliada |
| `cargo_id` | `bigint` | 8 bytes | Não | FK → `cargo` | — | Cargo da pessoa quando foi incluída no ciclo |

Fonte: elaborado pelos autores (2026), a partir de `prototipo/src/main/resources/db/migration/V3_2__cria_ciclo_avaliado.sql`.

**Tabela 5.4.1-14 — Tabela `rascunho_resposta`**

Respostas em preenchimento, ligadas à designação, para o salvamento automático (RF-14). Pacote: `avaliacoes`. Migração: `V4_1`.

| Coluna | Tipo | Tamanho | Nulo | Chave | Padrão | Descrição |
|--------|------|---------|------|-------|--------|-----------|
| `id` | `bigint` | 8 bytes | Não | PK | identity | Identificador gerado pelo banco |
| `designacao_id` | `bigint` | 8 bytes | Não | FK → `designacao` (cascade) | — | Designação em preenchimento |
| `pergunta_id` | `bigint` | 8 bytes | Não | FK → `pergunta` | — | Pergunta respondida |
| `nota` | `smallint` | 2 bytes | Sim | — | — | Nota dada |
| `nao_avalia` | `boolean` | 1 byte | Não | — | `false` | "Não tenho como avaliar" (RF-06) |
| `texto` | `varchar` | 2000 caracteres | Sim | — | — | Resposta da pergunta aberta |
| `atualizado_em` | `timestamptz` | 8 bytes | Não | — | `now()` | Último salvamento automático |

Unicidade: `(designacao_id, pergunta_id)`.

Fonte: elaborado pelos autores (2026), a partir de `prototipo/src/main/resources/db/migration/V4_1__cria_avaliacao_resposta.sql`.

**Tabela 5.4.1-15 — Tabela `avaliacao_enviada`**

Avaliação enviada, sem designação, sem avaliador e sem data (RNF-01, DA-06). Pacote: `avaliacoes`. Migração: `V4_1`.

| Coluna | Tipo | Tamanho | Nulo | Chave | Padrão | Descrição |
|--------|------|---------|------|-------|--------|-----------|
| `id` | `uuid` | 16 bytes | Não | PK | — | UUID aleatório, sem ordem que revele o envio |
| `ciclo_id` | `bigint` | 8 bytes | Não | FK → `ciclo` | — | Ciclo |
| `avaliado_id` | `bigint` | 8 bytes | Não | FK → `usuario` | — | Pessoa avaliada |
| `relacao` | `varchar` | 15 caracteres | Não | — | — | Relação do avaliador com o avaliado (`check`) |
| `questionario_id` | `bigint` | 8 bytes | Não | FK → `questionario` | — | Questionário respondido |
| `verificador` | `varchar` | 64 caracteres | Não | UK | — | HMAC-SHA256 da designação, só para a reabertura (UC-09) |

Índices: `ix_avaliacao_enviada_ciclo_avaliado` em `(ciclo_id, avaliado_id)`.

Fonte: elaborado pelos autores (2026), a partir de `prototipo/src/main/resources/db/migration/V4_1__cria_avaliacao_resposta.sql`.

**Tabela 5.4.1-16 — Tabela `resposta`**

Respostas de uma avaliação enviada, com a moderação de comentários (RF-22). Pacote: `avaliacoes`. Migração: `V4_1`.

| Coluna | Tipo | Tamanho | Nulo | Chave | Padrão | Descrição |
|--------|------|---------|------|-------|--------|-----------|
| `id` | `bigint` | 8 bytes | Não | PK | identity | Identificador gerado pelo banco |
| `avaliacao_enviada_id` | `uuid` | 16 bytes | Não | FK → `avaliacao_enviada` (cascade) | — | Avaliação enviada |
| `pergunta_id` | `bigint` | 8 bytes | Não | FK → `pergunta` | — | Pergunta respondida |
| `nota` | `smallint` | 2 bytes | Sim | — | — | Nota de 1 a 10, conforme a escala |
| `nao_avalia` | `boolean` | 1 byte | Não | — | `false` | "Não tenho como avaliar"; exclui nota |
| `texto` | `varchar` | 2000 caracteres | Sim | — | — | Comentário da pergunta aberta |
| `comentario_oculto` | `boolean` | 1 byte | Não | — | `false` | Comentário ocultado pelo RH (RF-22) |
| `motivo_ocultacao` | `varchar` | 300 caracteres | Sim | — | — | Motivo da ocultação |

Restrições: `check (nota is null or nota between 1 and 10)`; `check (not (nao_avalia and nota is not null))`.

Índices: `ix_resposta_avaliacao` em `(avaliacao_enviada_id)`.

Fonte: elaborado pelos autores (2026), a partir de `prototipo/src/main/resources/db/migration/V4_1__cria_avaliacao_resposta.sql`.

**Tabela 5.4.1-17 — Tabela `observacao`**

Observações do gestor sobre a equipe ao longo do período (RF-17). Pacote: `avaliacoes`. Migração: `V4_1`.

| Coluna | Tipo | Tamanho | Nulo | Chave | Padrão | Descrição |
|--------|------|---------|------|-------|--------|-----------|
| `id` | `bigint` | 8 bytes | Não | PK | identity | Identificador gerado pelo banco |
| `gestor_id` | `bigint` | 8 bytes | Não | FK → `usuario` | — | Gestor que registrou |
| `colaborador_id` | `bigint` | 8 bytes | Não | FK → `usuario` | — | Colaborador observado |
| `tipo` | `varchar` | 10 caracteres | Não | — | — | POSITIVO ou MELHORIA (`check`) |
| `descricao` | `varchar` | 1000 caracteres | Não | — | — | Fato observado |
| `data_fato` | `date` | 4 bytes | Não | — | — | Data do fato |
| `criada_em` | `timestamptz` | 8 bytes | Não | — | `now()` | Data e hora do registro |

Índices: `ix_observacao_colaborador` em `(colaborador_id, data_fato)`.

Fonte: elaborado pelos autores (2026), a partir de `prototipo/src/main/resources/db/migration/V4_1__cria_avaliacao_resposta.sql`.

**Tabela 5.4.1-18 — Tabela `resultado_consolidado`**

Médias consolidadas por avaliado, competência e grupo no encerramento (RF-19). Pacote: `resultados`. Migração: `V5_1`.

| Coluna | Tipo | Tamanho | Nulo | Chave | Padrão | Descrição |
|--------|------|---------|------|-------|--------|-----------|
| `id` | `bigint` | 8 bytes | Não | PK | identity | Identificador gerado pelo banco |
| `ciclo_id` | `bigint` | 8 bytes | Não | FK → `ciclo` | — | Ciclo |
| `avaliado_id` | `bigint` | 8 bytes | Não | FK → `usuario` | — | Pessoa avaliada |
| `competencia_id` | `bigint` | 8 bytes | Não | FK → `competencia` | — | Competência |
| `grupo` | `varchar` | 15 caracteres | Não | — | — | Grupo de avaliadores (relação) (`check`) |
| `media` | `numeric` | 4 dígitos, 2 decimais | Sim | — | — | Média das notas, 2 casas decimais |
| `num_respostas` | `integer` | 4 bytes | Não | — | — | Avaliações do grupo com nota (mínimo de 3, RNF-02) |
| `escala_max` | `smallint` | 2 bytes | Não | — | — | Escala usada, para comparar ciclos (RF-26) |

Unicidade: `(ciclo_id, avaliado_id, competencia_id, grupo)`.

Índices: `ix_resultado_avaliado` em `(avaliado_id, ciclo_id)`.

Fonte: elaborado pelos autores (2026), a partir de `prototipo/src/main/resources/db/migration/V5_1__cria_resultado_plano.sql`.

**Tabela 5.4.1-19 — Tabela `meta_desenvolvimento`**

Metas do plano de desenvolvimento (RF-27, RF-28). Pacote: `resultados`. Migração: `V5_1`.

| Coluna | Tipo | Tamanho | Nulo | Chave | Padrão | Descrição |
|--------|------|---------|------|-------|--------|-----------|
| `id` | `bigint` | 8 bytes | Não | PK | identity | Identificador gerado pelo banco |
| `colaborador_id` | `bigint` | 8 bytes | Não | FK → `usuario` | — | Dono do plano |
| `gestor_id` | `bigint` | 8 bytes | Não | FK → `usuario` | — | Gestor que acompanha |
| `ciclo_id` | `bigint` | 8 bytes | Sim | FK → `ciclo` | — | Ciclo de origem da meta, se houver |
| `competencia_id` | `bigint` | 8 bytes | Não | FK → `competencia` | — | Competência a desenvolver |
| `descricao` | `varchar` | 300 caracteres | Não | — | — | Objetivo da meta |
| `acoes` | `varchar` | 1000 caracteres | Não | — | — | Ações planejadas |
| `prazo` | `date` | 4 bytes | Não | — | — | Data limite |
| `situacao` | `varchar` | 15 caracteres | Não | — | `'NAO_INICIADA'` | NAO_INICIADA, EM_ANDAMENTO, CONCLUIDA ou CANCELADA (`check`) |
| `criada_em` | `timestamptz` | 8 bytes | Não | — | `now()` | Data e hora da criação |
| `ultimo_lembrete_em` | `timestamptz` | 8 bytes | Sim | — | — | Último lembrete trimestral |

Índices: `ix_meta_colaborador` em `(colaborador_id)`.

Fonte: elaborado pelos autores (2026), a partir de `prototipo/src/main/resources/db/migration/V5_1__cria_resultado_plano.sql`.

**Tabela 5.4.1-20 — Tabela `meta_atualizacao`**

Histórico de atualizações de uma meta. Pacote: `resultados`. Migração: `V5_1`.

| Coluna | Tipo | Tamanho | Nulo | Chave | Padrão | Descrição |
|--------|------|---------|------|-------|--------|-----------|
| `id` | `bigint` | 8 bytes | Não | PK | identity | Identificador gerado pelo banco |
| `meta_id` | `bigint` | 8 bytes | Não | FK → `meta_desenvolvimento` (cascade) | — | Meta atualizada |
| `autor_id` | `bigint` | 8 bytes | Não | FK → `usuario` | — | Quem registrou a atualização |
| `situacao` | `varchar` | 15 caracteres | Não | — | — | Situação da meta após a atualização (`check`) |
| `progresso` | `varchar` | 1000 caracteres | Não | — | — | Descrição do progresso |
| `criada_em` | `timestamptz` | 8 bytes | Não | — | `now()` | Data e hora da atualização |

Fonte: elaborado pelos autores (2026), a partir de `prototipo/src/main/resources/db/migration/V5_1__cria_resultado_plano.sql`.

**Tabela 5.4.1-21 — Tabela `termo_consentimento`**

Versões do termo de consentimento (RF-29). Pacote: `privacidade`. Migração: `V6_1`.

| Coluna | Tipo | Tamanho | Nulo | Chave | Padrão | Descrição |
|--------|------|---------|------|-------|--------|-----------|
| `id` | `bigint` | 8 bytes | Não | PK | identity | Identificador gerado pelo banco |
| `versao` | `varchar` | 20 caracteres | Não | UK | — | Identificação da versão, única |
| `texto` | `text` | variável | Não | — | — | Texto integral do termo |
| `resumo_mudancas` | `varchar` | 1000 caracteres | Sim | — | — | O que mudou em relação à versão anterior |
| `vigente_desde` | `timestamptz` | 8 bytes | Não | — | `now()` | Início da vigência |

Fonte: elaborado pelos autores (2026), a partir de `prototipo/src/main/resources/db/migration/V6_1__cria_termo_aceite_auditoria.sql`.

**Tabela 5.4.1-22 — Tabela `aceite`**

Aceite de uma versão do termo por um usuário (RF-29). Pacote: `privacidade`. Migração: `V6_1`.

| Coluna | Tipo | Tamanho | Nulo | Chave | Padrão | Descrição |
|--------|------|---------|------|-------|--------|-----------|
| `id` | `bigint` | 8 bytes | Não | PK | identity | Identificador gerado pelo banco |
| `usuario_id` | `bigint` | 8 bytes | Não | FK → `usuario` | — | Usuário que aceitou |
| `termo_id` | `bigint` | 8 bytes | Não | FK → `termo_consentimento` | — | Versão aceita |
| `aceito_em` | `timestamptz` | 8 bytes | Não | — | `now()` | Data e hora do aceite |

Unicidade: `(usuario_id, termo_id)`.

Fonte: elaborado pelos autores (2026), a partir de `prototipo/src/main/resources/db/migration/V6_1__cria_termo_aceite_auditoria.sql`.

**Tabela 5.4.1-23 — Tabela `solicitacao_titular`**

Solicitações do titular de dados: acesso, correção ou exclusão (RF-30). Pacote: `privacidade`. Migração: `V6_1`.

| Coluna | Tipo | Tamanho | Nulo | Chave | Padrão | Descrição |
|--------|------|---------|------|-------|--------|-----------|
| `id` | `bigint` | 8 bytes | Não | PK | identity | Identificador gerado pelo banco |
| `usuario_id` | `bigint` | 8 bytes | Não | FK → `usuario` | — | Titular que pediu |
| `protocolo` | `varchar` | 20 caracteres | Não | UK | — | Número de protocolo, único |
| `tipo` | `varchar` | 10 caracteres | Não | — | — | ACESSO, CORRECAO ou EXCLUSAO (`check`) |
| `descricao` | `varchar` | 1000 caracteres | Não | — | — | Texto do pedido |
| `dado_incorreto` | `varchar` | 200 caracteres | Sim | — | — | Dado a corrigir (correção) |
| `valor_correto` | `varchar` | 200 caracteres | Sim | — | — | Valor correto informado (correção) |
| `situacao` | `varchar` | 20 caracteres | Não | — | `'EM_ANALISE'` | EM_ANALISE, ATENDIDA, ATENDIDA_PARCIAL ou NEGADA (`check`) |
| `justificativa` | `varchar` | 1000 caracteres | Sim | — | — | Resposta do RH |
| `criada_em` | `timestamptz` | 8 bytes | Não | — | `now()` | Data e hora do pedido |
| `concluida_em` | `timestamptz` | 8 bytes | Sim | — | — | Data e hora da conclusão |
| `concluida_por` | `bigint` | 8 bytes | Sim | FK → `usuario` | — | Usuário do RH que concluiu |

Fonte: elaborado pelos autores (2026), a partir de `prototipo/src/main/resources/db/migration/V6_1__cria_termo_aceite_auditoria.sql`.

**Tabela 5.4.1-24 — Tabela `registro_auditoria`**

Log de auditoria das ações sensíveis (RNF-05, DA-08). Pacote: `compartilhado`. Migração: `V6_1`.

| Coluna | Tipo | Tamanho | Nulo | Chave | Padrão | Descrição |
|--------|------|---------|------|-------|--------|-----------|
| `id` | `bigint` | 8 bytes | Não | PK | identity | Identificador gerado pelo banco |
| `usuario` | `varchar` | 160 caracteres | Não | — | — | E-mail de quem agiu (sem chave estrangeira) |
| `acao` | `varchar` | 60 caracteres | Não | — | — | Código da ação, como CICLO_AGENDADO |
| `detalhe` | `varchar` | 500 caracteres | Sim | — | — | O que foi afetado |
| `motivo` | `varchar` | 500 caracteres | Sim | — | — | Motivo informado, quando exigido |
| `ocorrido_em` | `timestamptz` | 8 bytes | Não | — | `now()` | Data e hora da ação |

Índices: `ix_auditoria_ocorrido` em `(ocorrido_em desc)`.

Fonte: elaborado pelos autores (2026), a partir de `prototipo/src/main/resources/db/migration/V6_1__cria_termo_aceite_auditoria.sql`.

**Tabela 5.4.1-25 — Tabela `email_enviado`**

Caixa de saída dos e-mails do protótipo, que não envia e-mail real. Pacote: `compartilhado`. Migração: `V6_1`.

| Coluna | Tipo | Tamanho | Nulo | Chave | Padrão | Descrição |
|--------|------|---------|------|-------|--------|-----------|
| `id` | `bigint` | 8 bytes | Não | PK | identity | Identificador gerado pelo banco |
| `para` | `varchar` | 160 caracteres | Não | — | — | Destinatário |
| `assunto` | `varchar` | 200 caracteres | Não | — | — | Assunto |
| `corpo` | `varchar` | 4000 caracteres | Não | — | — | Corpo da mensagem |
| `tipo` | `varchar` | 30 caracteres | Não | — | — | Tipo, como CONVITE ou LEMBRETE |
| `criado_em` | `timestamptz` | 8 bytes | Não | — | `now()` | Data e hora do envio |

Fonte: elaborado pelos autores (2026), a partir de `prototipo/src/main/resources/db/migration/V6_1__cria_termo_aceite_auditoria.sql`.

#### 5.4.2 Diagramas de Classes (DCla)

Cada pacote tem um DCla com as classes dos componentes da seção 5.3.1: atributos, operações públicas (nome, parâmetros e retorno) e relações, com os nomes das classes Java do protótipo (LARMAN, 2007; OMG, 2017). Nos pacotes maiores, o DCla foi dividido em dois diagramas, um com o domínio e os repositórios e outro com os serviços e a camada web, para caber na página. Convenções: `<<Entity>>` é entidade JPA; `<<JpaRepository>>` é interface do Spring Data, cuja implementação o framework gera; `<<record>>` é registro imutável do Java usado para transportar dados entre camadas e pacotes, mostrado com os componentes na área de atributos. Para não poluir os diagramas, os records de leitura que só levam dados até a tela estão listados em nota, sem atributos, e as classes `DadosExemplo*`, que carregam a empresa de exemplo do protótipo, foram omitidas. Os métodos `get` das entidades também foram omitidos. As associações entre entidades de pacotes diferentes são feitas por identificador (`cicloId`, `avaliadoId`), não por referência de objeto, para manter os pacotes independentes; elas aparecem como dependências tracejadas com o nome do campo.

##### 5.4.2.1 Pacote `identidade`

Autor: Rikelmy Andrade · Revisor: Lorenzo Oliveira Maciel · Issue: #55 · Referências: LARMAN (2007); OMG (2017); ANTHROPIC (2026), Apêndice B, Seção B.13

A Figura 5.4.2-1 mostra o usuário com cargo, perfil e gestor (autorrelacionamento), os serviços de autenticação e de consulta de pessoas e a interface `ContribuicaoPainel`, por onde os outros pacotes fornecem os cartões da página inicial.

**Figura 5.4.2-1 — DCla do pacote `identidade`**

![DCla identidade](../diagramas/dcla-identidade.png)

Fonte: elaborado pelos autores (2026).

##### 5.4.2.2 Pacote `competencias`

Autor: José Eduardo · Revisor: Rikelmy Andrade · Issue: #56 · Referências: LARMAN (2007); OMG (2017); ANTHROPIC (2026), Apêndice B, Seção B.13

A Figura 5.4.2-2 mostra o domínio: o `Questionario` é o agregado que contém perguntas, níveis da escala e a lista ordenada de competências, e concentra as regras de edição (`pendencias`, `publicar`, `voltarARascunho`). A Figura 5.4.2-3 mostra os serviços, os controllers e o enum `TipoAvaliador`, usado por todos os pacotes para indicar a relação entre avaliador e avaliado.

**Figura 5.4.2-2 — DCla do pacote `competencias`: domínio e repositórios**

![DCla competencias dominio](../diagramas/dcla-competencias-dominio.png)

Fonte: elaborado pelos autores (2026).

**Figura 5.4.2-3 — DCla do pacote `competencias`: serviços e web**

![DCla competencias servico](../diagramas/dcla-competencias-servico.png)

Fonte: elaborado pelos autores (2026).

##### 5.4.2.3 Pacote `ciclos`

Autor: José Eduardo · Revisor: Gabriel Araújo Caetano · Issue: #57 · Referências: LARMAN (2007); OMG (2017); ANTHROPIC (2026), Apêndice B, Seção B.13

A Figura 5.4.2-4 mostra o `Ciclo`, com a máquina de estados (`agendar`, `abrir`, `encerrar`, `liberarResultado`) e os mapas de avaliados e de questionário por cargo, e a `Designacao`, que liga avaliador e avaliado em um ciclo. A Figura 5.4.2-5 mostra os serviços de montagem, estado, andamento e convites e a rotina agendada.

**Figura 5.4.2-4 — DCla do pacote `ciclos`: domínio e repositórios**

![DCla ciclos dominio](../diagramas/dcla-ciclos-dominio.png)

Fonte: elaborado pelos autores (2026).

**Figura 5.4.2-5 — DCla do pacote `ciclos`: serviços e web**

![DCla ciclos servico](../diagramas/dcla-ciclos-servico.png)

Fonte: elaborado pelos autores (2026).

##### 5.4.2.4 Pacote `avaliacoes`

Autor: Gabriel Araújo Caetano · Revisor: José Eduardo · Issue: #58 · Referências: LARMAN (2007); OMG (2017); ANTHROPIC (2026), Apêndice B, Seção B.13

A Figura 5.4.2-6 mostra a separação que garante o anonimato (DA-06): `RascunhoResposta` tem a designação; `AvaliacaoEnviada` e `Resposta` não têm avaliador nem designação, só o verificador. A Figura 5.4.2-7 mostra os quatro controllers e os serviços de resposta, moderação, observações e consulta anônima.

**Figura 5.4.2-6 — DCla do pacote `avaliacoes`: domínio e repositórios**

![DCla avaliacoes dominio](../diagramas/dcla-avaliacoes-dominio.png)

Fonte: elaborado pelos autores (2026).

**Figura 5.4.2-7 — DCla do pacote `avaliacoes`: serviços e web**

![DCla avaliacoes servico](../diagramas/dcla-avaliacoes-servico.png)

Fonte: elaborado pelos autores (2026).

##### 5.4.2.5 Pacote `resultados`

Autor: Lorenzo Oliveira Maciel · Revisor: Arthur Mamedes Borges · Issue: #59 · Referências: LARMAN (2007); OMG (2017); ANTHROPIC (2026), Apêndice B, Seção B.13

A Figura 5.4.2-8 mostra o resultado consolidado, as metas do plano com suas atualizações e as classes de cálculo (`CalculoConsolidacao`, `RegrasDeExibicao`, `MontagemPainel`), que não acessam o banco; as duas primeiras têm testes unitários próprios (`CalculoConsolidacaoTest` e `RegrasDeExibicaoTest`). A Figura 5.4.2-9 mostra os serviços, a exportação e os controllers.

**Figura 5.4.2-8 — DCla do pacote `resultados`: domínio, repositórios e cálculo**

![DCla resultados dominio](../diagramas/dcla-resultados-dominio.png)

Fonte: elaborado pelos autores (2026).

**Figura 5.4.2-9 — DCla do pacote `resultados`: serviços e web**

![DCla resultados servico](../diagramas/dcla-resultados-servico.png)

Fonte: elaborado pelos autores (2026).

##### 5.4.2.6 Pacotes `privacidade` e `compartilhado`

Autor: Arthur Mamedes Borges · Revisor: Rikelmy Andrade · Issue: #60 · Referências: LARMAN (2007); OMG (2017); ANTHROPIC (2026), Apêndice B, Seção B.13

A Figura 5.4.2-10 mostra o termo de consentimento versionado, os aceites e as solicitações do titular. A Figura 5.4.2-11 mostra a barreira do termo, os controllers e os serviços de consentimento, solicitações e dados pessoais. A Figura 5.4.2-12 mostra o pacote `compartilhado`: o evento e o registro de auditoria, o e-mail e as exceções de negócio usadas por todos os pacotes.

**Figura 5.4.2-10 — DCla do pacote `privacidade`: domínio e repositórios**

![DCla privacidade dominio](../diagramas/dcla-privacidade-dominio.png)

Fonte: elaborado pelos autores (2026).

**Figura 5.4.2-11 — DCla do pacote `privacidade`: serviços e web**

![DCla privacidade servico](../diagramas/dcla-privacidade-servico.png)

Fonte: elaborado pelos autores (2026).

**Figura 5.4.2-12 — DCla do pacote `compartilhado`**

![DCla compartilhado](../diagramas/dcla-compartilhado.png)

Fonte: elaborado pelos autores (2026).

#### 5.4.3 Diagramas de Sequência de operações de classe (DSeq)

O enunciado pede três exemplos. Escolhemos a operação central de três casos de uso: agendar o ciclo (UC-02), enviar a avaliação (UC-03) e consolidar os resultados, que é a pré-condição do UC-04. Cada DSeq mostra as classes do próprio componente e as mensagens a componentes de outros pacotes, com os nomes de classes e métodos do protótipo. A mesma operação ganha o contrato em 5.4.4. A Tabela 5.4.3-1 lista as operações escolhidas. Os nomes sugeridos no planejamento (`publicarCiclo` em `CicloService`, `enviarAvaliacao` em `AvaliacaoService` e `consolidarResultados` em `ResultadoService`) foram trocados pelos nomes reais do código.

**Tabela 5.4.3-1 — Operações escolhidas para DSeq e contrato**

| Contrato | Operação | Classe | Caso de uso | Autor | Revisor |
|----------|----------|--------|-------------|-------|---------|
| CO-01 | `agendar` | `MontagemCicloService` (`ciclos`) | UC-02 | José Eduardo | Lorenzo Oliveira Maciel |
| CO-02 | `enviarAvaliacao` | `RespostaService` (`avaliacoes`) | UC-03 | Gabriel Araújo Caetano | Rikelmy Andrade |
| CO-03 | `consolidarResultados` | `ConsolidacaoService` (`resultados`) | UC-04 | Lorenzo Oliveira Maciel | Gabriel Araújo Caetano |

Fonte: elaborado pelos autores (2026).

##### 5.4.3.1 `agendar`

Autor: José Eduardo · Revisor: Lorenzo Oliveira Maciel · Issue: #57 · Referências: LARMAN (2007), cap. 15; OMG (2017), UML 2.5.1; ANTHROPIC (2026), Apêndice B, Seção B.14

A Figura 5.4.3-1 mostra o agendamento do ciclo, passos 12 a 14 do UC-02. O `CiclosController` recebe o `POST` do RH e chama `MontagemCicloService.agendar`, que roda numa única transação. O serviço confere os dados do ciclo e as pendências da montagem (avaliado sem avaliador, avaliador sem e-mail, cargo sem questionário); havendo alguma, lança `CicloComPendenciasException` e nada é gravado (extensão 10b). Sem pendências, o ciclo passa a `AGENDADO` e o evento de auditoria é publicado. Se a data de abertura já chegou (extensão 13a), o mesmo fluxo abre o ciclo e envia os convites; caso contrário, a `RotinaDosCiclos` chama `CicloService.abrir` na data de abertura, com a mesma sequência a partir da mensagem 11.

**Figura 5.4.3-1 — DSeq da operação `MontagemCicloService.agendar`**

![DSeq de agendar](../diagramas/dseq-op-agendar.png)

Fonte: elaborado pelos autores (2026).

##### 5.4.3.2 `enviarAvaliacao`

Autor: Gabriel Araújo Caetano · Revisor: Rikelmy Andrade · Issue: #58 · Referências: LARMAN (2007), cap. 15; OMG (2017), UML 2.5.1; ANTHROPIC (2026), Apêndice B, Seção B.14

A Figura 5.4.3-2 mostra o envio da avaliação, passos 9 e 10 do UC-03, depois que o avaliador confirma. Antes desta operação, o controlador já salvou no rascunho as respostas do formulário. `RespostaService.enviarAvaliacao` confere que a designação é do avaliador autenticado e que o ciclo aceita respostas, carrega o questionário filtrado pela relação e verifica as obrigatórias (extensão 8a). Em seguida cria a `AvaliacaoEnviada` com identificador UUID aleatório e o verificador HMAC, copia as respostas para `Resposta`, apaga o rascunho e pede ao pacote `ciclos` que marque a designação como enviada. É aqui que o anonimato (`RNF-01`, `DA-06`) se realiza: nenhuma mensagem grava a designação ou o avaliador na avaliação enviada.

**Figura 5.4.3-2 — DSeq da operação `RespostaService.enviarAvaliacao`**

![DSeq de enviarAvaliacao](../diagramas/dseq-op-enviar-avaliacao.png)

Fonte: elaborado pelos autores (2026).

##### 5.4.3.3 `consolidarResultados`

Autor: Lorenzo Oliveira Maciel · Revisor: Gabriel Araújo Caetano · Issue: #59 · Referências: LARMAN (2007), cap. 15; OMG (2017), UML 2.5.1; ANTHROPIC (2026), Apêndice B, Seção B.14

A Figura 5.4.3-3 mostra a consolidação (`RF-19`). Quando `CicloService.encerrar` publica o `CicloEncerradoEvento`, o `ConsolidacaoService` o recebe na mesma transação e chama `consolidarResultados`. A operação obtém a escala do questionário de cada avaliado, lê do pacote `avaliacoes` as respostas de escala das avaliações enviadas (sem autor), calcula as médias em `CalculoConsolidacao`, uma classe sem banco e sem Spring, e substitui o consolidado do ciclo. O botão "Recalcular" do RH (UC-04) chama a mesma operação; como ela apaga e regrava tudo a partir das respostas, o resultado é sempre o mesmo para as mesmas respostas (`RNF-12`).

**Figura 5.4.3-3 — DSeq da operação `ConsolidacaoService.consolidarResultados`**

![DSeq de consolidarResultados](../diagramas/dseq-op-consolidar-resultados.png)

Fonte: elaborado pelos autores (2026).

#### 5.4.4 Contratos de operação

Os contratos seguem o formato de Larman (2007, cap. 11). As pós-condições descrevem mudanças de estado dos objetos do domínio (instâncias criadas ou excluídas, associações formadas ou desfeitas, atributos modificados), no passado, e não o que a tela mostra.

##### CO-01 `agendar`

Autor: José Eduardo · Revisor: Lorenzo Oliveira Maciel · Issue: #57 · Referências: LARMAN (2007), cap. 11; ANTHROPIC (2026), Apêndice B, Seção B.14

**Tabela 5.4.4-1 — Contrato CO-01**

| Campo | Conteúdo |
|-------|----------|
| **Operação** | `agendar(cicloId: Long): ResultadoAgendamento`, em `MontagemCicloService` |
| **Referências cruzadas** | UC-02, passos 12 a 14, extensões 10b e 13a; `RF-08`, `RF-09`, `RF-10`, `RF-12`, `RNF-05` |
| **Pré-condições** | O usuário autenticado tem perfil RH. Existe um `Ciclo` *c* com o identificador informado, em situação `RASCUNHO` ou `AGENDADO`. Os dados de *c* são válidos: nome preenchido, ao menos um tipo de avaliação, abertura não anterior a hoje e encerramento posterior à abertura. Cada pessoa avaliada em *c* tem questionário publicado para o seu cargo, com perguntas para os tipos escolhidos, e ao menos um avaliador ativo, com e-mail válido, em cada tipo que se aplica a ela. |
| **Pós-condições** | *c.situacao* foi alterado para `AGENDADO`. Uma instância de `RegistroAuditoria` com ação `CICLO_AGENDADO` foi criada. Se *c.dataAbertura* era hoje ou anterior: *c.situacao* foi alterado para `ABERTO` e *c.abertoEm* para o momento atual; uma instância de `RegistroAuditoria` com ação `CICLO_ABERTO` foi criada; para cada avaliador interno e para cada designação externa de *c* ainda sem convite, uma instância de `EmailEnviado` do tipo `CONVITE` foi criada, e o atributo *conviteEnviadoEm* das designações correspondentes foi alterado para o momento do envio. |

Fonte: elaborado pelos autores (2026).

##### CO-02 `enviarAvaliacao`

Autor: Gabriel Araújo Caetano · Revisor: Rikelmy Andrade · Issue: #58 · Referências: LARMAN (2007), cap. 11; ANTHROPIC (2026), Apêndice B, Seção B.14

**Tabela 5.4.4-2 — Contrato CO-02**

| Campo | Conteúdo |
|-------|----------|
| **Operação** | `enviarAvaliacao(eu: UsuarioAutenticado, designacaoId: Long): void`, em `RespostaService` |
| **Referências cruzadas** | UC-03, passos 7 a 10, extensões 8a e 10a; `RF-14`, `RF-15`, `RF-16`, `RNF-01`; `DA-06` |
| **Pré-condições** | Existe uma `Designacao` *d* com o identificador informado, cujo avaliador interno é o usuário *eu*. *d.situacao* não é `ENVIADA`. O ciclo de *d* está `ABERTO` e a data de encerramento não passou. Toda pergunta obrigatória do questionário de *d*, para a relação de *d*, tem uma `RascunhoResposta` de *d* com nota, marcação "não tenho como avaliar" ou texto. |
| **Pós-condições** | Uma instância *a* de `AvaliacaoEnviada` foi criada, com identificador UUID aleatório; *a* foi associada ao ciclo, à pessoa avaliada e ao questionário de *d*; *a.relacao* recebeu a relação de *d*; *a.verificador* recebeu o HMAC-SHA256 do identificador de *d*. Nenhuma associação entre *a* e *d* ou entre *a* e o avaliador foi formada. Para cada pergunta respondida, uma instância de `Resposta` foi criada e associada a *a* e à pergunta, com *nota*, *naoAvalia* e *texto* iguais aos do rascunho e *comentarioOculto* falso. As instâncias de `RascunhoResposta` de *d* foram excluídas. *d.situacao* foi alterado para `ENVIADA`. |

Fonte: elaborado pelos autores (2026).

##### CO-03 `consolidarResultados`

Autor: Lorenzo Oliveira Maciel · Revisor: Gabriel Araújo Caetano · Issue: #59 · Referências: LARMAN (2007), cap. 11; ANTHROPIC (2026), Apêndice B, Seção B.14

**Tabela 5.4.4-3 — Contrato CO-03**

| Campo | Conteúdo |
|-------|----------|
| **Operação** | `consolidarResultados(cicloId: Long): int`, em `ConsolidacaoService` |
| **Referências cruzadas** | UC-04, pré-condição e opção "Recalcular" do RH; encerramento do ciclo, na data ou pelo "Encerrar agora" do RH (`RF-09`); `RF-06`, `RF-19`, `RNF-02`, `RNF-12` |
| **Pré-condições** | Existe um `Ciclo` *c* com o identificador informado, em situação `ENCERRADO` (garantido por quem chama: o encerramento do ciclo ou o "Recalcular", que confere a situação). Cada pessoa avaliada em *c* tem um questionário associado em *c.questionarioPorCargo*. |
| **Pós-condições** | As instâncias de `ResultadoConsolidado` associadas a *c* foram excluídas. Para cada combinação de pessoa avaliada, competência e grupo de avaliadores com ao menos uma nota nas avaliações enviadas de *c*, uma instância *r* de `ResultadoConsolidado` foi criada e associada a *c*, à pessoa e à competência; *r.media* recebeu a média aritmética das notas das perguntas de escala, sem as marcadas "não tenho como avaliar", com 2 casas decimais e arredondamento `HALF_UP`; *r.numRespostas* recebeu o número de avaliações do grupo com ao menos uma nota na competência; *r.escalaMax* recebeu a escala do questionário da pessoa. Nenhuma `Resposta` ou `AvaliacaoEnviada` foi alterada. |

Fonte: elaborado pelos autores (2026).

O mínimo de 3 respostas (`RNF-02`) não é aplicado na consolidação: ela grava *numRespostas* e o pacote `resultados` deixa de exibir o grupo abaixo do mínimo ao montar o painel. O registro de auditoria da consolidação (`RESULTADO_CONSOLIDADO` ou `RESULTADO_RECALCULADO`) é criado por quem chama a operação.
