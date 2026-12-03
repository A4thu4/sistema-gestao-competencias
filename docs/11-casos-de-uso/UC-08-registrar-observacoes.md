# UC-08 — Registrar observações sobre a equipe

| Campo | Valor |
|-------|-------|
| **Responsável** | Gabriel Araújo Caetano (revisor: Arthur Mamedes Borges) |
| **Referências** | LARMAN (2007), cap. 6; ANTHROPIC (2026), Apêndice B, Seção B.12 |
| **Escopo** | Sistema de Gestão de Competências |
| **Nível** | Objetivo do usuário |
| **Ator principal** | Gestor |
| **Requisitos cobertos** | `RF-17`, `RNF-03`, `RNF-05` |
| **Telas relacionadas** | [TL-08](../17-prototipo/telas/TL-08-observacoes.png) (ver [capturas do protótipo](../17-prototipo/README.md#capturas)) |

## Interessados e interesses

- **Gestor:** anotar fatos relevantes no dia em que acontecem, em poucos segundos, para não depender da memória dos últimos meses na hora de avaliar (`D-08`).
- **Colaborador avaliado:** ser avaliado com base em fatos do período inteiro, positivos e de melhoria, e poder conhecer o que foi registrado sobre ele quando pedir a cópia dos seus dados (UC-05).
- **RH:** avaliações mais justas e fundamentadas, sem acesso às anotações do dia a dia dos gestores.
- **Encarregado de dados (DPO):** anotações visíveis só ao gestor direto e ao titular, com registro de quem criou, alterou ou excluiu.

## Pré-condições

- O gestor está autenticado (UC-10) e aceitou o termo de consentimento (UC-05).
- O gestor tem pelo menos uma pessoa na equipe direta.

## Pós-condições (garantia de sucesso)

- A observação fica gravada com o gestor que a registrou, o colaborador, o tipo (ponto positivo ou de melhoria), a data do fato, a descrição e a data do registro (`RF-17`).
- A observação aparece na lista cronológica do colaborador e, quando o gestor responde à avaliação desse colaborador (UC-03), entre as observações do período.
- O registro fica no log de auditoria.

## Cenário de sucesso principal

1. O gestor acessa as observações da equipe.
2. O sistema mostra um cartão para cada pessoa da equipe direta, com o número de observações, quantas são positivas e quantas são de melhoria, e a data da última. Quem está há mais de 60 dias sem observação aparece em destaque.
3. O gestor pede uma nova observação.
4. O gestor escolhe a pessoa, indica se é ponto positivo ou ponto de melhoria, informa a data em que o fato aconteceu e descreve o fato.
5. O sistema valida os dados, grava a observação, registra a ação no log de auditoria e mostra a lista de observações da pessoa, da mais recente para a mais antiga, com o tipo, a data do fato e o autor de cada uma.
6. Mais tarde, ao responder à avaliação desse colaborador num ciclo (UC-03, passo 4), o gestor vê ao lado do questionário as observações com data do fato entre o encerramento do ciclo anterior e o fim do ciclo atual.

O gestor repete os passos 3 a 5 sempre que presencia um fato relevante.

## Extensões (fluxos alternativos)

- **2a. O gestor abre as observações de uma pessoa:**
  1. O sistema mostra a lista cronológica da pessoa; o gestor pode pedir uma nova observação já com a pessoa escolhida (continua no passo 4).
- **4a. O gestor escolhe ou acessa pela URL alguém que não é da sua equipe direta:**
  1. O sistema nega o acesso (`RNF-03`).
- **5a. Falta o tipo, a descrição ou a data do fato, a data é posterior a hoje ou a descrição passa de 1.000 caracteres:**
  1. O sistema mantém o formulário preenchido, lista os problemas e volta ao passo 4.
- **5b. O gestor quer corrigir ou excluir uma observação:**
  1. O sistema permite alterar ou excluir só as observações que o próprio gestor registrou.
  2. Se a observação já fez parte de uma avaliação, isto é, o colaborador foi avaliado num ciclo encerrado em data igual ou posterior à data do fato, o sistema não permite a alteração e informa o ciclo que a travou.
  3. Caso contrário, o sistema grava a alteração ou a exclusão e a registra no log de auditoria.

## Requisitos especiais

- **Visibilidade (`RNF-03`):** só o gestor direto vê as observações da equipe; o RH e os colegas não têm acesso. O próprio colaborador as recebe apenas na cópia dos seus dados (UC-05).
- **Auditoria (`RNF-05`):** registro, alteração e exclusão de observação ficam no log de auditoria.
- **Rapidez:** registrar uma observação deve levar menos de um minuto, inclusive pelo celular (`RNF-07`).

## Lista de variações de tecnologia e dados

- Tipo: ponto positivo ou ponto de melhoria.
- Data do fato pode ser anterior à data do registro, mas nunca futura.
- Descrição em texto livre, com até 1.000 caracteres.

## Frequência de ocorrência

Contínua ao longo do ano: algumas observações por mês para cada pessoa da equipe, conforme os fatos acontecem.

## Questões em aberto

- **Troca de gestor:** as observações ficam ligadas ao colaborador, e o novo gestor direto passa a vê-las, com o nome de quem registrou. Confirmar com o RH se o novo gestor deve ver as observações do gestor anterior.
- **Prazo de guarda:** não há regra para apagar observações antigas. Definir com o encarregado de dados o prazo de retenção (princípio da necessidade, `RNF-06`).
