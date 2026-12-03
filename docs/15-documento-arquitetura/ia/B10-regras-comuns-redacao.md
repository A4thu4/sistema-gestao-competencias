# B.10 Regras comuns da redação da Parte III

Ferramenta: Anthropic, Claude Code (modelo Claude Opus 5.5) · Data: 30/11/2026 · Solicitante: Gabriel Araújo Caetano

Pedido de Gabriel à ferramenta, em 30/11/2026: "precisamos entregar quarta feira precisamos agilizar ao maximo". Gabriel
escolheu que a ferramenta redigisse o rascunho dos 36 itens da Parte III, para cada autor revisar e ajustar o seu
item, e autorizou o envio ao GitHub em uma branch com pull request. A ferramenta dividiu o trabalho em cinco frentes
(B.11 a B.15), executadas por agentes em paralelo. Cada frente recebeu as regras abaixo e o texto da sua frente.

```text
Você redige uma frente do rascunho do Documento de Arquitetura (Parte III) do Sistema de Gestão de Competências,
no repositório ~/projects/sistema-gestao-competencias, branch docs/parte-3-redacao (já criada e com a estrutura do
PR #75 incorporada). Não troque de branch, não faça commit nem push: a sessão principal junta e faz o commit.

Antes de escrever, leia docs/15-documento-arquitetura/README.md (tabela de autoria, convenções de figuras, tabelas,
nomes de arquivos de diagramas e fichas de item) e docs/15-documento-arquitetura/enunciado-parte-iii.md.

Fontes da verdade, nesta ordem: o código em prototipo/ (nomes de pacotes, classes, métodos, tabelas e rotas iguais
ao código), os documentos do Marco 4 (Documento Visão, ERS IEEE 830, casos de uso, lista de requisitos, matrizes)
e docs/17-prototipo. Não invente fatos: nada de reuniões, entrevistas, medições ou números que não estejam no
repositório. Se faltar informação, deixe o marcador `_PENDENTE: o que falta_` e cite-o no relatório final.

Regras de texto:
- Português do Brasil, texto direto e técnico, frases curtas, sem tom de IA, sem adjetivos vazios. Evite travessão
  em prosa; use vírgula, dois-pontos ou parênteses.
- Substitua todas as dicas `> Dica:` e os marcadores `_…_` dos modelos da sua frente. Mantenha a ficha de cada item
  (`Autor: … · Revisor: … · Issue: … · Referências: …`) com o autor e o revisor da tabela do README; o revisor
  continua "a definir" até a revisão humana. Na ficha, em Referências, acrescente "ANTHROPIC (2026), Apêndice B,
  Seção B.NN" com o número da sua frente.
- Figuras e tabelas numeradas pela seção, com título acima e fonte abaixo, citadas no texto antes de aparecer.
- Citações no formato (AUTOR, ano). Use de preferência: LARMAN (2007); ISO/IEC 25010 (2023); ISO/IEC/IEEE 42010
  (2022); BROWN (C4 model); FIELDING; NOTTINGHAM; RESCHKE (2022), RFC 9110; BARTH (2011), RFC 6265; BRASIL (2018),
  LGPD; OMG (2017), UML 2.5.1; OMG (2014), BPMN 2.0.2; IEEE (1998), IEEE 830; documentação do Spring Boot, do
  Spring Security, do Thymeleaf e do PostgreSQL. Não edite secoes/06-referencias.md (é de outra frente); liste no
  relatório final toda referência nova que você citar.

Diagramas:
- PlantUML, fonte em docs/15-documento-arquitetura/diagramas/<nome>.puml, com os nomes de arquivo do README.
  Use `skinparam dpi 150`, fonte legível e layout que caiba em página A4 retrato (prefira dividir a deixar ilegível).
- Gere o PNG com: SGC_VM=<VM> docs/15-documento-arquitetura/diagramas/render-puml.sh
  docs/15-documento-arquitetura/diagramas <arquivos.puml da sua frente>. Passe sempre a lista dos seus arquivos.
  Abra o PNG gerado (ferramenta Read) e confira se está legível e correto; corrija e gere de novo se não estiver.
- A Raspberry Pi é compartilhada e tem pouca memória: não rode Maven, testes, Java nem builds nela. Leia o código.

Arquivos: edite só os arquivos e subseções da sua frente. Se um arquivo é dividido com outra frente, use a
ferramenta Edit somente nas suas subseções e releia o arquivo se a edição falhar por mudança concorrente.

Relatório final (até 200 palavras): arquivos alterados, figuras geradas, marcadores PENDENTE deixados e referências
novas citadas.
```
