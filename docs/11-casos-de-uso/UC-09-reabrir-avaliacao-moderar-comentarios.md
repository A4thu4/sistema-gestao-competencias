# UC-09 — Reabrir avaliação e moderar comentários

| Campo | Valor |
|-------|-------|
| **Responsável** | Arthur Mamedes Borges (revisor: José Eduardo) |
| **Referências** | LARMAN (2007), cap. 6; BRASIL (2018); ANTHROPIC (2026), Apêndice B, Seção B.12 |
| **Escopo** | Sistema de Gestão de Competências |
| **Nível** | Objetivo do usuário |
| **Ator principal** | RH |
| **Requisitos cobertos** | `RF-16`, `RF-22`, `RNF-01`, `RNF-02`, `RNF-05` |
| **Telas relacionadas** | [TL-09](../17-prototipo/telas/TL-09-reabrir-moderar.png) (ver [capturas do protótipo](../17-prototipo/README.md#capturas)) |

## Interessados e interesses

- **RH:** corrigir, a pedido do avaliador, uma avaliação enviada com erro, sem abrir brecha para alterações livres depois do envio, e impedir que comentários ofensivos cheguem ao avaliado.
- **Avaliador:** poder corrigir um engano sem perder o que já respondeu.
- **Avaliado:** receber comentários respeitosos e não ter o resultado alterado sem registro.
- **Encarregado de dados (DPO) e auditoria:** toda reabertura e toda moderação registradas com usuário, data, hora e motivo (`RNF-05`), sem expor a autoria das respostas (`RNF-01`).

## Pré-condições

- O RH está autenticado (UC-10) e aceitou o termo de consentimento (UC-05).
- Para reabrir: existe um ciclo aberto com avaliações enviadas, e o avaliador pediu a correção ao RH (UC-03, extensão 10a).
- Para moderar: existe um ciclo aberto ou encerrado com comentários nas perguntas abertas.

## Pós-condições (garantia de sucesso)

- **Reabertura:** as respostas enviadas voltam para o rascunho do avaliador, a avaliação volta à situação "em preenchimento" e pode ser alterada e enviada de novo até o encerramento do ciclo (`RF-16`); o avaliador recebe um e-mail com o motivo; a reabertura fica no log de auditoria com o motivo.
- **Moderação:** o comentário ocultado deixa de aparecer nos resultados, mas o texto continua guardado (`RF-22`); a ocultação fica no log de auditoria com o motivo.

## Cenário de sucesso principal

1. O RH acessa a reabertura e moderação.
2. O sistema mostra a aba "Reabrir avaliação" com o ciclo aberto mais recente e a lista das avaliações enviadas: avaliador, avaliado e relação, sem as respostas.
3. O RH localiza a avaliação indicada pelo avaliador e pede a reabertura.
4. O sistema mostra os dados da avaliação e pede o motivo.
5. O RH informa o motivo e confirma.
6. O sistema devolve as respostas ao rascunho do avaliador, volta a avaliação para "em preenchimento", registra a reabertura no log de auditoria, avisa o avaliador por e-mail e confirma a operação. O avaliador corrige e envia de novo pelo UC-03.
7. O RH passa para a aba "Moderar comentários" e escolhe um ciclo.
8. O sistema mostra os comentários das perguntas abertas do ciclo, agrupados por pessoa avaliada, competência e pergunta, sem o autor nem a relação (`RNF-01`), e indica os que já estão ocultos.
9. O RH encontra um comentário ofensivo, pede para ocultá-lo e informa o motivo.
10. O sistema marca o comentário como oculto, deixa de exibi-lo nos resultados (UC-04) e registra a ocultação no log de auditoria.

## Extensões (fluxos alternativos)

- **2a. O RH escolhe outro ciclo na lista:**
  1. O sistema lista só os ciclos abertos, porque avaliações de ciclo encerrado não podem ser reabertas.
- **5a. O RH não informa o motivo, ou o motivo passa de 300 caracteres:**
  1. O sistema não reabre e indica o problema; volta ao passo 5.
- **6a. A avaliação não está mais enviada (já foi reaberta) ou o ciclo foi encerrado entre os passos 3 e 5:**
  1. O sistema não reabre e informa o motivo; o caso de uso termina.
- **6b. A avaliação reaberta é de um avaliador externo:**
  1. O e-mail orienta o avaliador a usar o mesmo link individual do convite.
- **8a. Algum avaliado tem menos de 3 avaliações enviadas num ciclo ainda aberto:**
  1. O sistema não mostra os comentários sobre essa pessoa e informa que eles aguardam mais avaliações, porque com poucas respostas o RH poderia deduzir quem escreveu (`RNF-02`).
- **9a. O RH não informa o motivo da ocultação:**
  1. O sistema não oculta e pede o motivo; volta ao passo 9.
- **9b. O RH ocultou um comentário por engano:**
  1. O RH pede para exibir o comentário de novo.
  2. O sistema volta a exibi-lo nos resultados e registra a ação no log de auditoria.

## Requisitos especiais

- **Anonimato (`RNF-01`):** a lista de reabertura mostra quem avaliou quem, como o andamento do ciclo (UC-07), mas não as respostas; a moderação mostra os comentários sem autor e sem relação. As duas telas nunca juntam autor e conteúdo.
- **Mínimo de respostas (`RNF-02`):** comentários de quem tem menos de 3 avaliações enviadas em ciclo aberto não aparecem na moderação.
- **Auditoria (`RNF-05`):** reabertura, ocultação e nova exibição registradas com usuário, data, hora e motivo.
- **Acesso:** só o perfil RH acessa estas funções, conferido no servidor.

## Lista de variações de tecnologia e dados

- Motivo da reabertura e da ocultação em texto livre, com até 300 caracteres.
- Avaliador interno, avisado no e-mail cadastrado, ou externo, avisado no e-mail do convite.

## Frequência de ocorrência

Reabertura: rara, poucas vezes por ciclo. Moderação: uma revisão dos comentários por ciclo, em geral antes de liberar os resultados.

## Questões em aberto

- **Reabertura depois do encerramento:** adotamos que avaliações de ciclo encerrado não são reabertas, porque o resultado já foi consolidado. Confirmar com o RH se precisa de exceção.
- **Pedido de reabertura pelo sistema:** hoje o avaliador pede ao RH fora do sistema (e-mail ou conversa). Avaliar se o pedido deve ser feito pela própria tela da avaliação.
