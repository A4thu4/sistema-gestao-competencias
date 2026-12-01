# B.13 Frente C: componentes e classes por pacote

Ferramenta: Anthropic, Claude Code (modelo Claude Opus 5.5) · Data: 30/11/2026 · Regras comuns: [B.10](B10-regras-comuns-redacao.md)

```text
Frente C (Apêndice B, Seção B.13). Itens IT-22 a IT-27. Arquivos: só a subseção 5.3.1 de
secoes/05-3-nivel-componentes.md e só a subseção 5.4.2 de secoes/05-4-nivel-codigo.md (as outras subseções desses
arquivos são da frente D).

Para cada pacote de prototipo/src/main/java/br/edu/pucgoias/sgc (identidade, competencias, ciclos, avaliacoes,
resultados, privacidade e compartilhado):
- DCmp (dcmp-<pacote>.puml): componentes do pacote (controllers, serviços, repositórios, componentes de outros
  pacotes que ele usa) e as interfaces entre eles.
- DSeq entre componentes (dseq-cmp-<pacote>-<interacao>.puml): ao menos uma por interação relevante entre
  componentes, de preferência a operação principal de cada caso de uso do pacote.
- DCla (dcla-<pacote>.puml): classes com atributos e nomes dos métodos, iguais ao código. Se um pacote tiver classes
  demais para uma página, divida (dominio, servico, web) em vez de omitir o que importa.
Texto curto antes de cada figura explicando o papel dos componentes e citando a figura.
```
