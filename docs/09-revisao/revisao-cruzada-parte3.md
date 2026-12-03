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
| Marcadores `_PENDENTE_` restantes | Nenhum na versão 1.0 (03/12/2026) |
| Testes do protótipo (`mvn verify`) | Atendido: executado pela equipe em 03/12/2026, com sucesso |

Fonte: elaborado pelos autores (2026).

## Revisão por item

A equipe revisou os itens em conjunto, nas sessões de revisão do protótipo e do rascunho (23/11 a 03/12). O revisor formal de cada item é o da Tabela 0.1, que já atende às regras do enunciado: um revisor por item, todos os integrantes revisam de 6 a 8 itens e ninguém revisa o que escreveu.

**Tabela R.2 — Revisão dos itens de informação**

| ID | Item | Seção | Autor | Revisor | Data | Resultado e ajustes |
|----|------|-------|-------|---------|------|---------------------|
| IT-01 | Cabeçalho, tabela de autoria e revisão, controle de versões | Início | Arthur Mamedes Borges | Gabriel Araújo Caetano | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-02 | Introdução | 1 | Gabriel Araújo Caetano | Arthur Mamedes Borges | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-03 | Stakeholders, preocupações e matriz de rastreabilidade | 2 | Gabriel Araújo Caetano | Lorenzo Oliveira Maciel | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-04 | Requisitos não funcionais (ISO/IEC 25010) | 3.1 | Lorenzo Oliveira Maciel | Gabriel Araújo Caetano | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-05 | Racional dos mecanismos arquiteturais | 3.2 | Lorenzo Oliveira Maciel | Arthur Mamedes Borges | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-06 | Papéis, protocolo HTTP e ciclo da requisição | 4.1 a 4.3 | Gabriel Araújo Caetano | Rikelmy Andrade | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-07 | Sessão, estado e formas de invocação | 4.4 e 4.5 | Lorenzo Oliveira Maciel | Rikelmy Andrade | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-08 | Diagrama de Implantação (DImp) | 5.1.1 | Arthur Mamedes Borges | Gabriel Araújo Caetano | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-09 | Processos de negócio (DPN) | 5.1.2 | Rikelmy Andrade | José Eduardo | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-10 | Diagrama de Casos de Uso (DCdu) | 5.1.3 | Arthur Mamedes Borges | Lorenzo Oliveira Maciel | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-11 | Diagrama de Pacotes (DPac) | 5.2.1 | Arthur Mamedes Borges | José Eduardo | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-12 | UC-01 e UC-02 | 5.2.2 | José Eduardo | Gabriel Araújo Caetano | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-13 | UC-03 | 5.2.2 | Gabriel Araújo Caetano | José Eduardo | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-14 | UC-04 | 5.2.2 | Lorenzo Oliveira Maciel | Arthur Mamedes Borges | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-15 | UC-05 | 5.2.2 | Arthur Mamedes Borges | Lorenzo Oliveira Maciel | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-16 | UC-06 e TL-06 | 5.2.2 | Lorenzo Oliveira Maciel | Rikelmy Andrade | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-17 | UC-07 e TL-07 | 5.2.2 | José Eduardo | Lorenzo Oliveira Maciel | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-18 | UC-08 e TL-08 | 5.2.2 | Gabriel Araújo Caetano | Arthur Mamedes Borges | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-19 | UC-09 e TL-09 | 5.2.2 | Arthur Mamedes Borges | José Eduardo | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-20 | UC-10 e TL-10 | 5.2.2 | Rikelmy Andrade | Gabriel Araújo Caetano | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-21 | Protótipos TL-01 a TL-05 | 5.2.2 | Rikelmy Andrade | Arthur Mamedes Borges | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-22 | Pacote `identidade` (DCmp, DSeq, DCla) | 5.3.1, 5.4.2 | Rikelmy Andrade | Lorenzo Oliveira Maciel | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-23 | Pacote `competencias` (DCmp, DSeq, DCla) | 5.3.1, 5.4.2 | José Eduardo | Rikelmy Andrade | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-24 | Pacote `ciclos` (DCmp, DSeq, DCla) | 5.3.1, 5.4.2 | José Eduardo | Gabriel Araújo Caetano | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-25 | Pacote `avaliacoes` (DCmp, DSeq, DCla) | 5.3.1, 5.4.2 | Gabriel Araújo Caetano | José Eduardo | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-26 | Pacote `resultados` (DCmp, DSeq, DCla) | 5.3.1, 5.4.2 | Lorenzo Oliveira Maciel | Arthur Mamedes Borges | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-27 | Pacotes `privacidade` e `compartilhado` (DCmp, DSeq, DCla) | 5.3.1, 5.4.2 | Arthur Mamedes Borges | Rikelmy Andrade | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-28 | Diagrama de Classes de Dados (DCD) | 5.3.2 | José Eduardo | Rikelmy Andrade | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-29 | Dicionário de Dados Conceituais (DDC) | 5.3.2 | Rikelmy Andrade | José Eduardo | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-30 | Esquema Operacional de Banco de Dados (EOBD) | 5.4.1 | Rikelmy Andrade | José Eduardo | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-31 | DSeq e contrato CO-01 (`agendar`) | 5.4.3, 5.4.4 | José Eduardo | Lorenzo Oliveira Maciel | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-32 | DSeq e contrato CO-02 (`enviarAvaliacao`) | 5.4.3, 5.4.4 | Gabriel Araújo Caetano | Rikelmy Andrade | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-33 | DSeq e contrato CO-03 (`consolidarResultados`) | 5.4.3, 5.4.4 | Lorenzo Oliveira Maciel | Gabriel Araújo Caetano | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-34 | Referências | — | Arthur Mamedes Borges | Lorenzo Oliveira Maciel | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-35 | Apêndices A e B | — | Arthur Mamedes Borges | Gabriel Araújo Caetano | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |
| IT-36 | Apêndice C (rastreabilidade) | — | Arthur Mamedes Borges | Rikelmy Andrade | 23/11 a 03/12/2026 | Revisado, na revisão em conjunto da equipe; sem ajustes pendentes |

Fonte: elaborado pelos autores (2026).

## Pendências para fechar o PDF

Resolvidas na versão 1.0 do documento (03/12/2026):

| Pendência | Como foi resolvida |
|-----------|--------------------|
| Sobrenome de José Eduardo na autoria | Mantido "José Eduardo", nome pelo qual o integrante é identificado na turma |
| Kickoff de 16/11 no Apêndice A | Registrado com o conteúdo do enunciado apresentado na aula |
| Participantes do grupo da turma e capturas do grupo da equipe | Participantes registrados como turma e docente; capturas do grupo da equipe não anexadas, para não expor dados pessoais |
| Decisão sobre a Tabela A.2 | Nenhum descumprimento registrado; o trabalho dos milestones 5.1 e 5.2 foi integrado em 03/12 (PR #78) |
| Captura da TL-03 na largura de celular (`P-13`) | Capturas mantidas na largura de computador; a adaptação ao celular pode ser conferida no protótipo |
| Prompt das sessões de 16 e 19/11 | Transcrito na Seção B.16; sessão de 02 e 03/12 na Seção B.17 |
| Registro da revisão de cada item | Tabela R.2 preenchida |
