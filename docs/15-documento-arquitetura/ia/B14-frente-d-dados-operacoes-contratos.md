# B.14 Frente D: dados, operações e contratos

Ferramenta: Anthropic, Claude Code (modelo Claude Opus 5.5) · Data: 30/11/2026 · Regras comuns: [B.10](B10-regras-comuns-redacao.md)

```text
Frente D (Apêndice B, Seção B.14). Itens IT-28 a IT-33. Arquivos: só as subseções 5.3.2 de
secoes/05-3-nivel-componentes.md e 5.4.1, 5.4.3 e 5.4.4 de secoes/05-4-nivel-codigo.md (5.3.1 e 5.4.2 são da
frente C).

- ECBD: DCD sem operações (dcd-dados.puml; divida por pacote se ficar ilegível) a partir das entidades e das
  migrations em prototipo/src/main/resources/db/migration; Dicionário de Dados Conceituais com cada entidade e
  atributo, significado, domínio e restrições de negócio.
- EOBD: cada tabela com colunas, tipos e tamanhos, nulidade, chaves primária e estrangeiras, índices e restrições,
  exatamente como nas migrations.
- 5.4.3: três DSeq de operações de classe (dseq-op-<operacao>.puml) para publicar ciclo (UC-02), enviar avaliação
  (UC-03) e consolidar resultados (UC-04). Confirme no código o nome real de cada operação e use esse nome nos
  títulos, nos diagramas e nos contratos, atualizando os títulos dos modelos se o nome for outro.
- 5.4.4: contratos CO-01 a CO-03 no formato de Larman, cap. 11 (operação, referências cruzadas, pré-condições e
  pós-condições: instâncias criadas e excluídas, associações formadas e desfeitas, atributos modificados),
  coerentes com o código e com os DSeq.
```
