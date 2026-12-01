# UC-07 — Acompanhar andamento do ciclo

| Campo | Valor |
|-------|-------|
| **Responsável** | José Eduardo (revisor: Lorenzo Oliveira Maciel) |
| **Referências** | LARMAN (2007), cap. 6; ANTHROPIC (2026), Apêndice B, Seção B.12 |
| **Escopo** | Sistema de Gestão de Competências |
| **Nível** | Objetivo do usuário |
| **Ator principal** | RH, Gestor |
| **Requisitos cobertos** | `RF-12`, `RF-13`, `RNF-01`, `RNF-03` |
| **Telas relacionadas** | [TL-07](../17-prototipo/telas/TL-07-andamento-ciclo.png) (ver [capturas do protótipo](../17-prototipo/README.md#capturas)) |

## Interessados e interesses

- **RH:** ver, sem planilhas nem e-mails, quem já respondeu e quem está atrasado na organização, e cobrar os pendentes antes do encerramento.
- **Gestor:** acompanhar só a própria equipe e cobrar quem está atrasado, sem ver dados de outras equipes.
- **Avaliador:** não ser cobrado várias vezes no mesmo dia e ter a certeza de que o painel não mostra o conteúdo das suas respostas.
- **Encarregado de dados (DPO):** o painel mostra só a situação de cada avaliação, nunca as notas ou os comentários (`RNF-01`).

## Pré-condições

- O ator está autenticado (UC-10) como RH ou gestor e aceitou o termo de consentimento (UC-05).
- Existe pelo menos um ciclo aberto ou encerrado (UC-02).

## Pós-condições (garantia de sucesso)

- O ator viu, para o ciclo escolhido, o total de avaliações e quantas estão não iniciadas, em preenchimento e enviadas, por avaliador (`RF-13`).
- Quando o ator pediu, os avaliadores com avaliações pendentes receberam um lembrete por e-mail, e a data do último lembrete ficou registrada em cada designação (`RF-12`).

## Cenário de sucesso principal

1. O RH acessa o andamento do ciclo.
2. O sistema abre o ciclo aberto mais recente e mostra o percentual de avaliações enviadas, a data de encerramento, a contagem por situação (não iniciada, em preenchimento, enviada) e o número de avaliadores com pendências.
3. O sistema lista os avaliadores da organização, primeiro os que têm pendências, cada um com as avaliações sob sua responsabilidade (avaliado, relação e situação), quantas já enviou e a data do último lembrete. Avaliadores externos aparecem identificados como tal.
4. O RH filtra por pessoa, quando quer ver só as avaliações em que alguém avalia ou é avaliado.
5. O RH pede "Enviar lembrete aos pendentes".
6. O sistema envia um e-mail a cada avaliador com avaliação não enviada, com o link para responder, registra a data do lembrete e informa quantos avaliadores foram lembrados.
7. O sistema atualiza o painel à medida que as avaliações são enviadas (UC-03).

## Extensões (fluxos alternativos)

- **\*a. A qualquer momento, faltam 3 dias para o encerramento ou é o último dia do ciclo:**
  1. A rotina do sistema envia o lembrete automático aos avaliadores com pendências (`RF-12`), sem esperar ação do RH.
- **1a. O ator é um gestor:**
  1. O sistema mostra só as avaliações em que o avaliado ou o avaliador é da equipe direta do gestor, e o filtro por pessoa lista só essa equipe (`RNF-03`).
  2. No passo 6, o lembrete vai só aos pendentes dessa equipe.
- **2a. Não há ciclo aberto:**
  1. O sistema mostra o ciclo encerrado mais recente, só para consulta, sem a opção de lembrete.
- **2b. O ator escolhe outro ciclo na lista:**
  1. O sistema mostra o andamento do ciclo escolhido; ciclos em rascunho ou agendados não aparecem, porque ainda não têm andamento.
- **4a. O gestor filtra por uma pessoa de fora da sua equipe (por exemplo, alterando a URL):**
  1. O sistema nega o acesso (`RNF-03`).
- **6a. Ninguém tem avaliação pendente:**
  1. O sistema informa que nenhum lembrete foi enviado.
- **6b. Os pendentes já receberam lembrete hoje:**
  1. O sistema não envia de novo, para não incomodar (no máximo um lembrete por dia para cada avaliador), e informa quantos já tinham sido lembrados.
- **6c. O ciclo já foi encerrado:**
  1. O sistema recusa o lembrete e informa que lembretes só podem ser enviados com o ciclo aberto.

## Requisitos especiais

- **Anonimato (`RNF-01`):** o painel mostra quem já enviou, nunca o conteúdo das respostas. A situação "enviada" de um par não permite ligar o avaliador às notas no resultado.
- **Visibilidade pelo servidor (`RNF-03`):** o recorte por equipe é aplicado no servidor, e não apenas escondido na tela.
- **Desempenho (`RNF-11`):** o painel é o mais consultado nos últimos dias do ciclo e deve carregar em até 3 segundos.

## Lista de variações de tecnologia e dados

- Situação de cada avaliação: não iniciada, em preenchimento ou enviada.
- Relação do avaliador com o avaliado: autoavaliação, chefe, par, subordinado ou externo.
- Lembretes por e-mail; no protótipo, gravados na caixa de saída consultada pelo RH ("E-mails enviados").

## Frequência de ocorrência

Várias vezes por dia durante o ciclo aberto, pelo RH e por cada gestor, com pico na última semana antes do encerramento.

## Questões em aberto

- **Datas dos lembretes automáticos:** adotamos 3 dias antes do encerramento e o último dia. Confirmar com o RH se precisam ser configuráveis por ciclo.
- **Visão do gestor:** adotamos que o gestor vê as avaliações em que o avaliado ou o avaliador é da sua equipe direta. Confirmar se ele também deve ver os avaliadores de fora da equipe que avaliam alguém da equipe (hoje aparecem, porque o avaliado é da equipe).
