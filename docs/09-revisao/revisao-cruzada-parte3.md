# Revisão cruzada da Parte III

Revisão do Documento de Arquitetura e Desenho Detalhado antes do PDF da entrega (issue #64, milestone 5.3). Segue a regra 3 do [enunciado](../15-documento-arquitetura/enunciado-parte-iii.md): cada item tem um revisor diferente do autor, conforme a [Tabela 0.1](../15-documento-arquitetura/secoes/00-capa-e-autoria.md).

## Como registrar

1. O revisor lê o item com o checklist abaixo.
2. Na Tabela R.2, preenche a data e o resultado: **Aprovado** ou **Aprovado com ajustes**, e nesse caso diz quais.
3. O autor faz os ajustes no próprio item, em commit da própria conta, citando `#64` na mensagem.
4. Com todos os itens aprovados, o PDF é gerado de novo (`python docs/15-documento-arquitetura/gerar-pdf.py`).

## Checklist do revisor

- [ ] O item responde ao que o enunciado pede para a seção, sem repetir nem contradizer outra seção.
- [ ] A ficha do item (`Autor · Revisor · Issue · Referências`) está completa e bate com a Tabela 0.1.
- [ ] Toda figura e tabela tem número, título acima, fonte abaixo e é citada no texto antes de aparecer.
- [ ] Pacotes, componentes, classes, operações e tabelas têm os nomes usados em [`prototipo/`](../../prototipo).
- [ ] Todo `RF`, `RNF`, `UC`, `TL`, `DA`, `PRE` e `CO` citado existe e tem o mesmo sentido nos outros documentos.
- [ ] Toda ideia de terceiros e todo uso de IA estão citados no item e aparecem nas [referências](../15-documento-arquitetura/secoes/06-referencias.md).
- [ ] O texto está em português claro, sem marcadores `_PENDENTE_`, `_..._` ou blocos `> Dica:`.

## Verificações automáticas (02/12/2026)

Conferências mecânicas feitas sobre a branch `entrega/parte-3-completa`. Não substituem a leitura do revisor.

**Tabela R.1 — Resultado das verificações automáticas**

| Verificação | Resultado |
|-------------|-----------|
| Imagens citadas nas seções existem em `diagramas/` | Atendido: nenhuma imagem faltando |
| Todo `.puml` tem o `.png` exportado e o `.png` não é mais antigo que a fonte | Atendido |
| Classes `*Service`, `*Repository`, `*Controller` e rotinas citadas existem no código | Atendido. `AvaliacaoService` aparece só como nome do planejamento, trocado pelo nome real (seção 5.4.3); `UserDetailsService` é interface do Spring Security |
| Tabelas do EOBD (seção 5.4.1) existem nas migrações Flyway | Atendido |
| Citações no texto (`AUTOR (ano)`) estão na lista de referências | Atendido |
| Blocos `> Dica:` restantes | Nenhum |
| Marcadores `_PENDENTE_` restantes | Capa (sobrenome de José Eduardo), seção 5.2.2 (captura da TL-03 no celular), referências (Seção B.16) e Apêndice A (kickoff de 16/11, participantes do grupo da turma, capturas do grupo da equipe e decisão sobre a Tabela A.2) |

Fonte: elaborado pelos autores (2026).

## Revisão por item

**Tabela R.2 — Revisão dos itens de informação**

| ID | Item | Seção | Autor | Revisor | Data | Resultado e ajustes |
|----|------|-------|-------|---------|------|---------------------|
| IT-01 | Cabeçalho, tabela de autoria e revisão, controle de versões | Início | Arthur Mamedes Borges | Gabriel Araújo Caetano | _a registrar_ | _a registrar_ |
| IT-02 | Introdução | 1 | Gabriel Araújo Caetano | Arthur Mamedes Borges | _a registrar_ | _a registrar_ |
| IT-03 | Stakeholders, preocupações e matriz de rastreabilidade | 2 | Gabriel Araújo Caetano | Lorenzo Oliveira Maciel | _a registrar_ | _a registrar_ |
| IT-04 | Requisitos não funcionais (ISO/IEC 25010) | 3.1 | Lorenzo Oliveira Maciel | Gabriel Araújo Caetano | _a registrar_ | _a registrar_ |
| IT-05 | Racional dos mecanismos arquiteturais | 3.2 | Lorenzo Oliveira Maciel | Arthur Mamedes Borges | _a registrar_ | _a registrar_ |
| IT-06 | Papéis, protocolo HTTP e ciclo da requisição | 4.1 a 4.3 | Gabriel Araújo Caetano | Rikelmy Andrade | _a registrar_ | _a registrar_ |
| IT-07 | Sessão, estado e formas de invocação | 4.4 e 4.5 | Lorenzo Oliveira Maciel | Rikelmy Andrade | _a registrar_ | _a registrar_ |
| IT-08 | Diagrama de Implantação (DImp) | 5.1.1 | Arthur Mamedes Borges | Gabriel Araújo Caetano | _a registrar_ | _a registrar_ |
| IT-09 | Processos de negócio (DPN) | 5.1.2 | Rikelmy Andrade | José Eduardo | _a registrar_ | _a registrar_ |
| IT-10 | Diagrama de Casos de Uso (DCdu) | 5.1.3 | Arthur Mamedes Borges | Lorenzo Oliveira Maciel | _a registrar_ | _a registrar_ |
| IT-11 | Diagrama de Pacotes (DPac) | 5.2.1 | Arthur Mamedes Borges | José Eduardo | _a registrar_ | _a registrar_ |
| IT-12 | UC-01 e UC-02 | 5.2.2 | José Eduardo | Gabriel Araújo Caetano | _a registrar_ | _a registrar_ |
| IT-13 | UC-03 | 5.2.2 | Gabriel Araújo Caetano | José Eduardo | _a registrar_ | _a registrar_ |
| IT-14 | UC-04 | 5.2.2 | Lorenzo Oliveira Maciel | Arthur Mamedes Borges | _a registrar_ | _a registrar_ |
| IT-15 | UC-05 | 5.2.2 | Arthur Mamedes Borges | Lorenzo Oliveira Maciel | _a registrar_ | _a registrar_ |
| IT-16 | UC-06 e TL-06 | 5.2.2 | Lorenzo Oliveira Maciel | Rikelmy Andrade | _a registrar_ | _a registrar_ |
| IT-17 | UC-07 e TL-07 | 5.2.2 | José Eduardo | Lorenzo Oliveira Maciel | _a registrar_ | _a registrar_ |
| IT-18 | UC-08 e TL-08 | 5.2.2 | Gabriel Araújo Caetano | Arthur Mamedes Borges | _a registrar_ | _a registrar_ |
| IT-19 | UC-09 e TL-09 | 5.2.2 | Arthur Mamedes Borges | José Eduardo | _a registrar_ | _a registrar_ |
| IT-20 | UC-10 e TL-10 | 5.2.2 | Rikelmy Andrade | Gabriel Araújo Caetano | _a registrar_ | _a registrar_ |
| IT-21 | Protótipos TL-01 a TL-05 | 5.2.2 | Rikelmy Andrade | Arthur Mamedes Borges | _a registrar_ | _a registrar_ |
| IT-22 | Pacote `identidade` (DCmp, DSeq, DCla) | 5.3.1, 5.4.2 | Rikelmy Andrade | Lorenzo Oliveira Maciel | _a registrar_ | _a registrar_ |
| IT-23 | Pacote `competencias` (DCmp, DSeq, DCla) | 5.3.1, 5.4.2 | José Eduardo | Rikelmy Andrade | _a registrar_ | _a registrar_ |
| IT-24 | Pacote `ciclos` (DCmp, DSeq, DCla) | 5.3.1, 5.4.2 | José Eduardo | Gabriel Araújo Caetano | _a registrar_ | _a registrar_ |
| IT-25 | Pacote `avaliacoes` (DCmp, DSeq, DCla) | 5.3.1, 5.4.2 | Gabriel Araújo Caetano | José Eduardo | _a registrar_ | _a registrar_ |
| IT-26 | Pacote `resultados` (DCmp, DSeq, DCla) | 5.3.1, 5.4.2 | Lorenzo Oliveira Maciel | Arthur Mamedes Borges | _a registrar_ | _a registrar_ |
| IT-27 | Pacotes `privacidade` e `compartilhado` (DCmp, DSeq, DCla) | 5.3.1, 5.4.2 | Arthur Mamedes Borges | Rikelmy Andrade | _a registrar_ | _a registrar_ |
| IT-28 | Diagrama de Classes de Dados (DCD) | 5.3.2 | José Eduardo | Rikelmy Andrade | _a registrar_ | _a registrar_ |
| IT-29 | Dicionário de Dados Conceituais (DDC) | 5.3.2 | Rikelmy Andrade | José Eduardo | _a registrar_ | _a registrar_ |
| IT-30 | Esquema Operacional de Banco de Dados (EOBD) | 5.4.1 | Rikelmy Andrade | José Eduardo | _a registrar_ | _a registrar_ |
| IT-31 | DSeq e contrato CO-01 (`agendar`) | 5.4.3, 5.4.4 | José Eduardo | Lorenzo Oliveira Maciel | _a registrar_ | _a registrar_ |
| IT-32 | DSeq e contrato CO-02 (`enviarAvaliacao`) | 5.4.3, 5.4.4 | Gabriel Araújo Caetano | Rikelmy Andrade | _a registrar_ | _a registrar_ |
| IT-33 | DSeq e contrato CO-03 (`consolidarResultados`) | 5.4.3, 5.4.4 | Lorenzo Oliveira Maciel | Gabriel Araújo Caetano | _a registrar_ | _a registrar_ |
| IT-34 | Referências | — | Arthur Mamedes Borges | Lorenzo Oliveira Maciel | _a registrar_ | _a registrar_ |
| IT-35 | Apêndices A e B | — | Arthur Mamedes Borges | Gabriel Araújo Caetano | _a registrar_ | _a registrar_ |
| IT-36 | Apêndice C (rastreabilidade) | — | Arthur Mamedes Borges | Rikelmy Andrade | _a registrar_ | _a registrar_ |

Fonte: elaborado pelos autores (2026).

## Pendências para fechar o PDF

| Pendência | Onde | Quem |
|-----------|------|------|
| Sobrenome completo de José Eduardo na autoria | [Capa](../15-documento-arquitetura/secoes/00-capa-e-autoria.md) | José Eduardo |
| Participantes e decisões do kickoff de 16/11, com evidência | [Apêndice A](../15-documento-arquitetura/secoes/07-apendices.md#apêndice-a--registros-de-reuniões-e-comunicações-da-equipe) | Arthur Mamedes Borges |
| Capturas do grupo da equipe e do grupo da turma, sem telefones, em `docs/anexos/comunicacoes/` | Apêndice A | Todos |
| Decisão da equipe sobre a Tabela A.2 (atrasos dos milestones 5.1 e 5.2) | Apêndice A | Todos |
| Captura da TL-03 na largura de celular, para fechar `P-13` (`RNF-07`) | [Seção 5.2.2](../15-documento-arquitetura/secoes/05-2-nivel-containers-cenarios.md) | Rikelmy Andrade |
| Prompt completo das sessões de 16 e 19/11 com o Claude Code, ou registro de que o texto não foi usado | [Referências](../15-documento-arquitetura/secoes/06-referencias.md) e Apêndice B, Seção B.16 | Arthur Mamedes Borges |
| Registro da revisão de cada item na Tabela R.2 | Este arquivo | Cada revisor |
