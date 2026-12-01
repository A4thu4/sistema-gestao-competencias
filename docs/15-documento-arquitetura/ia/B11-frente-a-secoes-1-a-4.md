# B.11 Frente A: seções 1 a 4

Ferramenta: Anthropic, Claude Code (modelo Claude Opus 5.5) · Data: 30/11/2026 · Regras comuns: [B.10](B10-regras-comuns-redacao.md)

```text
Frente A (Apêndice B, Seção B.11). Itens IT-02 a IT-07. Arquivos: secoes/01-introducao.md,
secoes/02-stakeholders.md, secoes/03-requisitos-nao-funcionais.md e secoes/04-ambiente-operacional-web.md.

- Seções 1 e 2: parta do Documento Visão, da ERS e da lista de requisitos. A matriz stakeholder × preocupação ×
  requisito usa as preocupações PRE-NN e os RF/RNF existentes.
- Seção 3.1: um RNF por característica da ISO/IEC 25010 pedida no enunciado (inclusive safety), ligado aos RNF já
  definidos na ERS. Seção 3.2: o racional dos mecanismos e as decisões DA-NN, tirados do que o protótipo de fato
  faz (configuração do Spring Security, perfis, anonimato das respostas, auditoria, Flyway, renderização no
  servidor, organização em pacotes por domínio etc.). Confira no código antes de afirmar.
- Seção 4: conceitos Web corretos e completos (critério de avaliação), sempre exemplificados com o próprio
  protótipo: rotas reais, métodos GET e POST, cabeçalhos, códigos de status que o sistema devolve (200, 302 após
  POST, 403, 404 etc.), cookie de sessão, token CSRF, salvamento automático do rascunho, exportação PDF e Excel.
  Um diagrama de sequência do ciclo completo da requisição (web-ciclo-requisicao.puml) ajuda.
```
