# B.12 Frente B: níveis 1 e 2

Ferramenta: Anthropic, Claude Code (modelo Claude Opus 5.5) · Data: 30/11/2026 · Regras comuns: [B.10](B10-regras-comuns-redacao.md)

```text
Frente B (Apêndice B, Seção B.12). Itens IT-08 a IT-21. Arquivos: secoes/05-1-nivel-contexto.md,
secoes/05-2-nivel-containers-cenarios.md e os casos de uso docs/11-casos-de-uso/UC-06 a UC-10.

- 5.1: Diagrama de Implantação com os atores (dimp-implantacao.puml), refletindo a implantação real do protótipo
  (navegador, aplicação Spring Boot, PostgreSQL 16; e-mail para avaliador externo se o código usar). Processo de
  negócio proposto (dpn-ciclo-avaliacao-proposto.puml) como diagrama de atividades com raias, que o enunciado aceita
  no lugar do BPMN; o processo atual já existe em docs/07-bpmn. DCdu: reaproveite o diagrama do Marco 4 e confira se
  tem os UC-06 a UC-10; se não tiver, faça um novo em PlantUML.
- 5.2: Diagrama de Pacotes (dpac-pacotes.puml) com os pacotes reais e as dependências entre eles, tiradas dos
  imports do código. UC-06 a UC-10 completos no formato de Larman, cap. 6, iguais em estrutura aos UC-01 a UC-05,
  descrevendo o comportamento que o protótipo implementa. Protótipos de IHC: use as capturas reais de
  docs/17-prototipo/telas para TL-06 a TL-10. Veja o que pedem os ajustes P-11 a P-14 da issue #74 (gh issue view 74);
  se as capturas do protótipo em código já atendem, use-as e registre; se não, deixe PENDENTE.
```
