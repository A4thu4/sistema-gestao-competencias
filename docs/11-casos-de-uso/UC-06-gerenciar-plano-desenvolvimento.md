# UC-06 — Gerenciar plano de desenvolvimento

| Campo | Valor |
|-------|-------|
| **Responsável** | Lorenzo Oliveira Maciel (revisor: Rikelmy Andrade) |
| **Referências** | LARMAN (2007), cap. 6; ANTHROPIC (2026), Apêndice B, Seção B.12 |
| **Escopo** | Sistema de Gestão de Competências |
| **Nível** | Objetivo do usuário |
| **Ator principal** | Gestor, Colaborador |
| **Requisitos cobertos** | `RF-27`, `RF-28`, `RNF-03`, `RNF-05` |
| **Telas relacionadas** | [TL-06](../17-prototipo/telas/TL-06-plano-desenvolvimento.png) (ver [capturas do protótipo](../17-prototipo/README.md#capturas)) |

## Interessados e interesses

- **Gestor:** transformar o resultado do ciclo em metas concretas para cada pessoa da equipe, sem planilha à parte, e ser lembrado de revisar as metas que ficaram paradas.
- **Colaborador:** saber em que competências precisa evoluir, com ações e prazos combinados, e registrar o próprio progresso.
- **RH:** acompanhar se os resultados viram ações de desenvolvimento, sem alterar os planos.
- **Encarregado de dados (DPO):** plano visível só à pessoa, ao gestor direto e ao RH (`RNF-03`).

## Pré-condições

- O gestor e o colaborador estão autenticados (UC-10) e aceitaram o termo de consentimento (UC-05).
- O RH liberou o resultado de pelo menos um ciclo do colaborador (UC-04); o plano usa o último resultado liberado como base.
- O gestor é o gestor direto do colaborador.

## Pós-condições (garantia de sucesso)

- A meta fica gravada no plano do colaborador, ligada a uma competência do último resultado liberado, com descrição, ações, prazo e situação (`RF-27`).
- Cada atualização de progresso fica na linha do tempo da meta, com autor, data e hora, situação e texto.
- O colaborador recebe por e-mail o aviso da nova meta.
- A criação da meta fica registrada no log de auditoria.

## Cenário de sucesso principal

1. O gestor acessa o plano de desenvolvimento.
2. O sistema lista as pessoas da equipe direta, com o ciclo usado como base, o número de metas abertas e de metas concluídas de cada uma.
3. O gestor escolhe um colaborador.
4. O sistema exibe o plano: as competências sugeridas (as três de menor nota final no último resultado liberado) e as metas já registradas, cada uma com a linha do tempo.
5. O gestor pede uma nova meta, de preferência junto com o colaborador, na conversa de feedback.
6. O gestor escolhe a competência, descreve a meta, informa as ações previstas (por exemplo, um curso), o prazo e a situação inicial.
7. O sistema valida os dados, grava a meta no plano, avisa o colaborador por e-mail, registra a ação no log de auditoria e mostra o plano atualizado.
8. Ao longo do período, o colaborador abre o próprio plano, escolhe uma meta, informa a nova situação e escreve o que foi feito.
9. O sistema grava a atualização na linha do tempo da meta, com data e hora, e muda a situação da meta.

O gestor repete os passos 5 a 7 para cada meta; gestor e colaborador repetem os passos 8 e 9 a cada avanço.

## Extensões (fluxos alternativos)

- **\*a. A qualquer momento, uma meta aberta fica 90 dias sem atualização:**
  1. A rotina diária do sistema envia por e-mail um lembrete ao colaborador e outro ao gestor, com as metas paradas (`RF-28`).
  2. O sistema não lembra de novo a mesma meta antes de outros 90 dias.
- **1a. O ator é o colaborador:**
  1. O sistema leva direto ao plano do próprio colaborador; continua no passo 8.
- **1b. O ator é o RH:**
  1. O sistema lista todas as pessoas, e o RH consulta os planos sem poder criar nem atualizar metas; o caso de uso termina.
- **3a. O gestor tenta abrir o plano de quem não é da sua equipe direta (por exemplo, trocando o número na URL):**
  1. O sistema nega o acesso, sem mostrar dados (`RNF-03`).
- **4a. O colaborador ainda não tem resultado liberado:**
  1. O sistema mostra o plano sem sugestões e sem a opção de nova meta, explicando que o plano é montado depois que o RH libera o resultado; o caso de uso termina.
- **7a. Falta a competência, a descrição, as ações ou o prazo, ou o prazo já passou:**
  1. O sistema mantém o formulário preenchido, indica o problema e volta ao passo 6.
- **8a. O gestor registra o progresso:**
  1. O gestor direto também pode atualizar a situação e o progresso de qualquer meta do colaborador; continua no passo 9.
- **8b. O gestor quer lembrar o colaborador antes do trimestre:**
  1. O gestor pede "Enviar lembrete de revisão agora".
  2. O sistema envia o lembrete das metas abertas ao colaborador e ao gestor e registra no log de auditoria. Se não houver meta aberta, apenas avisa.
- **9a. O texto do progresso está vazio ou passa de 1.000 caracteres:**
  1. O sistema não grava e indica o problema; volta ao passo 8.

## Requisitos especiais

- **Visibilidade (`RNF-03`):** só o próprio colaborador, o gestor direto e o RH veem o plano; só o gestor direto cria metas; o RH só consulta.
- **Auditoria (`RNF-05`):** criação de meta e lembretes enviados pelo gestor ficam no log de auditoria.
- **Celular (`RNF-07`):** o colaborador deve conseguir registrar o progresso pelo celular.
- **Linguagem (`RNF-09`):** situações com nomes simples: não iniciada, em andamento, concluída e cancelada.

## Lista de variações de tecnologia e dados

- Situação da meta: não iniciada, em andamento, concluída ou cancelada; metas abertas são as não iniciadas e as em andamento.
- Descrição da meta com até 300 caracteres; ações e progresso com até 1.000.
- Lembretes por e-mail; no protótipo, gravados na caixa de saída consultada pelo RH.

## Frequência de ocorrência

Metas criadas depois de cada liberação de resultado, em geral de uma a três por pessoa. Atualizações de progresso algumas vezes por trimestre; lembretes automáticos verificados uma vez por dia.

## Questões em aberto

- **Meta criada pelo colaborador:** o `RF-27` diz que "gestor e colaborador registram" o plano. Adotamos que só o gestor direto cria a meta, normalmente na conversa com o colaborador, e que os dois atualizam o progresso. Confirmar com o RH se o colaborador também pode propor metas.
- **Período do lembrete:** adotamos 90 dias sem atualização como "trimestre" (`RF-28`). Confirmar se o lembrete deve seguir o calendário (janeiro, abril, julho e outubro).
