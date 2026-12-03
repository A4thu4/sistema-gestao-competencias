## 2. Identificação dos stakeholders e suas preocupações

Autor: Gabriel Araújo Caetano · Revisor: Lorenzo Oliveira Maciel · Issue: #51 · Referências: ISO/IEC/IEEE 42010 (2022); BRASIL (2018); Documento Visão; ERS IEEE 830; ANTHROPIC (2026), Apêndice B, Seção B.11

Na ISO/IEC/IEEE 42010 (2022), stakeholder é quem tem interesse no sistema, e preocupação é aquilo que esse
stakeholder precisa ver atendido. As tabelas desta seção partem da seção 3 do
[Documento Visão](../../10-documento-visao/documento-visao.md) e da seção 2.3 da
[ERS](../../13-especificacao-requisitos/ers-ieee830.md). Cada preocupação recebe um identificador `PRE-NN`, citado
nas seções 3 e 5 para mostrar onde ela é atendida.

### 2.1 Stakeholders

A Tabela 2.1 lista os stakeholders nas categorias pedidas pelo enunciado: usuários, operadores, adquirentes,
proprietários, fornecedores, desenvolvedores e demais partes interessadas.

**Tabela 2.1 — Stakeholders do Sistema de Gestão de Competências**

| Stakeholder | Categoria | Descrição |
|--------------------------|--------------------|------------------------------------------------------|
| RH | Usuário | Equipe de Recursos Humanos que administra o processo: mantém competências e questionários, cria e acompanha ciclos, libera resultados, reabre avaliações, modera comentários e atende os pedidos dos titulares de dados. Perfil `RH` no sistema. |
| Gestor | Usuário | Líder de equipe. Avalia os subordinados, registra observações ao longo do ano, acompanha o ciclo e os resultados da equipe direta e conduz o plano de desenvolvimento. Também é avaliado. Perfil `GESTOR`. |
| Colaborador | Usuário | Pessoa avaliada. Faz a autoavaliação, avalia pares e o líder, consulta os próprios resultados e registra o progresso das metas. Parte das equipes usa só o celular. Perfil `COLABORADOR`. |
| Avaliador externo | Usuário | Cliente, fornecedor ou parceiro convidado para um ciclo (`RF-34`). Responde por um link individual, sem conta no sistema. |
| Equipe de TI da empresa | Operador | Implanta e mantém o sistema no ar: servidor, banco de dados, certificados HTTPS, cópias de segurança, integração com o e-mail e com o login corporativo. |
| Diretoria da empresa | Adquirente e proprietário | Decide a adoção do sistema e usa os resultados em decisões de pessoas (promoção, treinamento, sucessão). É dona dos dados tratados. |
| Provedor de e-mail e provedor de identidade (SSO) | Fornecedor | Serviços externos dos quais o sistema depende: envio de convites, lembretes e avisos (dependência `D-01` da ERS) e login com a conta corporativa, opcional (`D-02`). |
| Equipe do projeto | Desenvolvedor | Os cinco integrantes que especificam, projetam, implementam e mantêm o sistema e este documento. |
| Encarregado de dados (LGPD) e ANPD | Demais partes interessadas | O encarregado responde pelo tratamento de dados pessoais na empresa e atende os titulares (`D-04` da ERS); a Autoridade Nacional de Proteção de Dados fiscaliza o cumprimento da LGPD (BRASIL, 2018). |

Fonte: elaborado pelos autores (2026), com base no Documento Visão e na ERS.

### 2.2 Preocupações de cada stakeholder

A Tabela 2.2 lista as preocupações levantadas nas entrevistas, nos questionários, na pesquisa documental e no
Documento Visão (seção 3.4).

**Tabela 2.2 — Preocupações dos stakeholders**

| ID | Stakeholder | Preocupação |
|----------|----------------------|--------------------------------------------------------------------|
| PRE-01 | Colaborador | Que nenhum perfil, nem o RH, descubra quem respondeu o quê nas avaliações de pares e subordinados. |
| PRE-02 | Colaborador | Que só ele, o gestor direto e o RH vejam o seu resultado. |
| PRE-03 | Colaborador | Conhecer, desde a abertura do ciclo, as competências e a escala em que será avaliado. |
| PRE-04 | Colaborador | Responder rápido, também pelo celular, sem perder o que já respondeu se parar no meio. |
| PRE-05 | Colaborador | Saber quais dados pessoais o sistema trata e poder consultar, corrigir ou pedir a exclusão deles. |
| PRE-06 | Colaborador | Não ser prejudicado por um resultado exposto indevidamente ou calculado errado (*safety*). |
| PRE-07 | Gestor | Avaliar com base no ano todo, e não só na memória dos últimos meses. |
| PRE-08 | Gestor | Saber quem da equipe ainda não respondeu antes do encerramento. |
| PRE-09 | Gestor | Ver o resultado da equipe e acompanhar as metas de desenvolvimento depois do feedback. |
| PRE-10 | RH | Configurar competências, questionários e escalas sem depender da TI. |
| PRE-11 | RH | Fechar o ciclo sem consolidação manual e com médias exatas. |
| PRE-12 | RH | Corrigir uma avaliação enviada por engano e retirar comentários ofensivos, com registro do que foi feito. |
| PRE-13 | RH | Liberar os resultados e exportá-los em PDF e Excel. |
| PRE-14 | Avaliador externo | Responder sem criar conta e com a mesma garantia de anonimato dos internos. |
| PRE-15 | Equipe de TI | Sistema seguro: acesso só por HTTPS, autenticação individual, login corporativo e registro dos acessos sensíveis. |
| PRE-16 | Equipe de TI | Suportar o pico de acesso no encerramento do ciclo sem lentidão. |
| PRE-17 | Diretoria | Dados confiáveis e comparáveis entre pessoas, equipes e ciclos para decidir. |
| PRE-18 | Diretoria | Sistema com a identidade visual da empresa. |
| PRE-19 | Provedores de e-mail e SSO | Integração por protocolos padronizados, em um ponto único do sistema. |
| PRE-20 | Equipe do projeto | Código modular, com cada pacote de negócio separado, fácil de alterar, testar e rastrear até os requisitos. |
| PRE-21 | Encarregado de dados e ANPD | Tratamento conforme a LGPD: consentimento registrado, coleta mínima, segurança e registro de acessos. |

Fonte: elaborado pelos autores (2026).

### 2.3 Matriz de rastreabilidade entre stakeholders, preocupações e requisitos

A Tabela 2.3 liga cada preocupação aos requisitos da [lista de requisitos](../../08-requisitos/lista-requisitos.md)
que a atendem e à decisão de arquitetura da seção 3.2 que a sustenta. Todas as preocupações têm ao menos um
requisito.

**Tabela 2.3 — Stakeholders × preocupações × requisitos**

| Stakeholder | Preocupação | Requisitos | Decisões (3.2) |
|------------------------------|------------------------------|----------------------------------------|------------|
| Colaborador | `PRE-01` | `RNF-01`, `RNF-02`, `RF-22` | `DA-06` |
| Colaborador | `PRE-02` | `RNF-03`, `RF-24`, `RF-33` | `DA-05` |
| Colaborador | `PRE-03` | `RF-25`, `RF-04` | `DA-04` |
| Colaborador | `PRE-04` | `RNF-07`, `RNF-08`, `RF-14`, `RF-15` | `DA-03`, `DA-10` |
| Colaborador | `PRE-05` | `RF-29`, `RF-30`, `RNF-06`, `RNF-09` | `DA-15` |
| Colaborador | `PRE-06` | `RNF-02`, `RNF-03`, `RNF-12`, `RF-16` | `DA-05`, `DA-06`, `DA-13` |
| Gestor | `PRE-07` | `RF-17`, `RF-18` | `DA-09` |
| Gestor | `PRE-08` | `RF-12`, `RF-13` | `DA-11`, `DA-12` |
| Gestor | `PRE-09` | `RF-20`, `RF-21`, `RF-26`, `RF-27`, `RF-28` | `DA-11`, `DA-13` |
| RH | `PRE-10` | `RF-01` a `RF-07`, `RNF-13` | `DA-04` |
| RH | `PRE-11` | `RF-09`, `RF-19`, `RNF-12` | `DA-11`, `DA-13` |
| RH | `PRE-12` | `RF-16`, `RF-22`, `RNF-05` | `DA-06`, `DA-08` |
| RH | `PRE-13` | `RF-23`, `RF-24` | `DA-12` |
| Avaliador externo | `PRE-14` | `RF-34`, `RNF-01`, `RNF-02` | `DA-06`, `DA-14` |
| Equipe de TI | `PRE-15` | `RF-31`, `RF-32`, `RNF-04`, `RNF-05` | `DA-05`, `DA-07`, `DA-08`, `DA-14`, `DA-16` |
| Equipe de TI | `PRE-16` | `RNF-11` | `DA-13` |
| Diretoria | `PRE-17` | `RF-19`, `RF-21`, `RF-26`, `RNF-12` | `DA-13` |
| Diretoria | `PRE-18` | `RNF-10` | `DA-03` |
| Provedores de e-mail e SSO | `PRE-19` | `RF-12`, `RF-24`, `RF-28`, `RF-32`, `RF-34` | `DA-12` |
| Equipe do projeto | `PRE-20` | `RNF-13`, `RNF-07` | `DA-01`, `DA-04`, `DA-09`, `DA-17` |
| Encarregado de dados e ANPD | `PRE-21` | `RF-29`, `RF-30`, `RNF-04`, `RNF-05`, `RNF-06` | `DA-07`, `DA-08`, `DA-15`, `DA-16` |

Fonte: elaborado pelos autores (2026).
