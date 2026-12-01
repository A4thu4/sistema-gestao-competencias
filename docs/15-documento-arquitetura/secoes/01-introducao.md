## 1. Introdução

Autor: Gabriel Araújo Caetano · Revisor: Arthur Mamedes Borges · Issue: #51 · Referências: ISO/IEC/IEEE 42010 (2022); BROWN (C4 model); LARMAN (2007); BRASIL (2018); ANTHROPIC (2026), Apêndice B, Seção B.11

### 1.1 Visão geral do documento

Este documento descreve a arquitetura e o desenho detalhado do Sistema de Gestão de Competências, uma aplicação Web.
Ele registra as decisões de arquitetura, os modelos estruturais e comportamentais e a ligação de cada modelo com os
requisitos e com o código do protótipo. Os leitores previstos são a equipe do projeto, a docente da disciplina e
quem for manter ou evoluir o sistema depois.

O documento parte dos artefatos das etapas anteriores: o [Documento Visão](../../10-documento-visao/documento-visao.md),
a [Especificação de Requisitos (ERS IEEE 830)](../../13-especificacao-requisitos/ers-ieee830.md), os
[casos de uso](../../11-casos-de-uso) e os [protótipos de tela](../../12-prototipos). A organização por stakeholders,
preocupações e decisões segue a ISO/IEC/IEEE 42010 (2022), na forma simplificada pedida pela disciplina. A seção 5
segue o modelo C4 (BROWN) adaptado pela disciplina em quatro níveis: contexto, containers e cenários, componentes e
código. Os casos de uso e os contratos de operação seguem Larman (2007).

Os nomes de pacotes, componentes, classes, operações e tabelas usados nos diagramas são os mesmos do código em
[`prototipo/`](../../../prototipo), o que permite seguir um requisito até a classe e a tabela que o implementam
(Apêndice C).

### 1.2 Objetivo do sistema

O Sistema de Gestão de Competências é uma aplicação Web para planejar, aplicar e analisar avaliações de competências
e acompanhar o desenvolvimento das pessoas de uma organização. Ele substitui o processo atual, feito com planilhas
enviadas por e-mail, em que só o chefe avalia, o RH consolida os resultados à mão e não há acompanhamento depois da
conversa de feedback (Documento Visão, seções 2.1 e 2.2).

O sistema organiza ciclos de avaliação com várias fontes: chefe e colaborador, autoavaliação, pares, subordinados
avaliando o líder (360º) e avaliadores externos convidados por link. Os questionários são montados pelo RH por cargo,
com competências, perguntas e escala próprias, sem alteração de código. As respostas de pares, subordinados e
externos são anônimas e só aparecem agregadas. No encerramento do ciclo, o sistema consolida as médias, mostra
painéis e relatórios, guarda o histórico e apoia o plano de desenvolvimento com metas e lembretes. O tratamento de
dados pessoais segue a LGPD (BRASIL, 2018), com termo de consentimento e atendimento aos direitos do titular. A
interface é responsiva, para computador, tablet e celular, e a arquitetura deixa aberta a criação de um aplicativo
móvel (restrição `R-01`).

Os requisitos estão na [lista geral de requisitos](../../08-requisitos/lista-requisitos.md) (34 RF e 13 RNF) e na
seção 3 da [ERS](../../13-especificacao-requisitos/ers-ieee830.md); este documento não os repete.

### 1.3 Estrutura do documento

**Tabela 1.1 — Estrutura do documento**

| Seção | Conteúdo |
|-------|----------|
| 2 | Quem são os stakeholders, o que preocupa cada um e quais requisitos respondem a cada preocupação. |
| 3 | Requisitos não funcionais organizados pelas características da ISO/IEC 25010 e o racional dos mecanismos e decisões de arquitetura (`DA-NN`) que os atendem. |
| 4 | Como o sistema funciona no ambiente Web: papel de cada software, protocolo HTTP, ciclo completo de uma requisição, sessão e estado, formas de invocação. |
| 5 | Projeto da arquitetura no modelo C4 adaptado: 5.1 contexto (implantação, processo de negócio, casos de uso); 5.2 containers e cenários (pacotes, casos de uso completos, telas); 5.3 componentes (componentes, sequência entre componentes, esquema conceitual do banco); 5.4 código (esquema operacional do banco, classes, sequência de operações, contratos). |
| Referências | Obras, normas, documentações técnicas e ferramentas de IA citadas no texto. |
| Apêndices | A: reuniões e comunicações da equipe; B: prompts submetidos a ferramentas de IA; C: rastreabilidade de requisito até classe e tabela. |

Fonte: elaborado pelos autores (2026).
