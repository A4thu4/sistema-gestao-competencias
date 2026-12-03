## 5. Projeto da arquitetura e desenho detalhado de componentes

Esta seção apresenta os modelos estruturais e comportamentais do modelo C4 adaptado pela disciplina, em quatro níveis.

**Tabela 5.1-1 — Modelos por nível do C4 adaptado**

| Nível | Modelos estruturais | Modelos comportamentais | Seção |
|------------------------|----------------------------|--------------------------------------|----------|
| 1 — Contexto | DImp | DPN (BPMN), DCdu | 5.1 |
| 2 — Containers e cenários | DPac | Casos de uso completos, PIhc | 5.2 |
| 3 — Componentes e comportamentos | DCmp, ECBD (DCD e DDC) | DSeq entre componentes | 5.3 |
| 4 — Código | EOBD, DCla | DSeq de operações, contratos de operação | 5.4 |

Fonte: adaptado do enunciado da Parte III.

### 5.1 Nível 1: modelos de contexto

O nível 1 situa o sistema no seu ambiente: onde ele é executado e por quem é acessado (DImp), quais processos de negócio apoia (DPN) e quais objetivos cada ator alcança com ele (DCdu).

#### 5.1.1 Diagrama de Implantação (DImp)

Autor: Arthur Mamedes Borges · Revisor: Gabriel Araújo Caetano · Issue: #53 · Referências: OMG (2017), UML 2.5.1; LARMAN (2007), cap. 38; ANTHROPIC (2026), Apêndice B, Seção B.12

A Figura 5.1-1 mostra os nós de hardware e os ambientes de execução do sistema, os atores ligados ao nó que usam e o protocolo de cada comunicação. Os nós com borda tracejada fazem parte da implantação prevista, mas não existem no protótipo (decisão `DA-07`, seção 3.2).

**Figura 5.1-1 — Diagrama de Implantação**

![Diagrama de Implantação](../diagramas/dimp-implantacao.png)

Fonte: elaborado pelos autores (2026).

Os nós e o que cada um executa (os mesmos softwares aparecem, com as responsabilidades em uma requisição, na Tabela 4.1):

- **Dispositivo do usuário:** browser em computador, tablet ou celular (`RNF-07`). Fala HTTPS com o servidor web; no protótipo, fala HTTP direto com o Tomcat.
- **Servidor web:** Nginx como proxy reverso. Termina o TLS (`RNF-04`), serve os arquivos estáticos e encaminha o restante para a porta 8080 do servidor de aplicação. Não existe no protótipo.
- **Servidor de aplicação:** JVM 21 com o Tomcat embutido do Spring Boot 3.5, que executa o artefato `sgc-0.1.0-SNAPSHOT.jar`. O artefato contém todos os pacotes da seção 5.2.1 e as rotinas agendadas `RotinaDosCiclos` (abre e encerra ciclos, envia convites e lembretes) e `RotinaLembreteMetas` (lembrete trimestral das metas).
- **Servidor de banco de dados:** PostgreSQL 16 em contêiner Docker, banco `sgc`, com o esquema criado pelas migrações Flyway. Recebe JDBC na porta 5432.
- **Servidor de e-mail:** serviço SMTP da empresa, para convites, lembretes e avisos (`RF-12`, `RF-28`). No protótipo, a classe `EmailService` grava cada mensagem em uma caixa de saída que o RH consulta na tela "E-mails enviados"; trocar pelo envio SMTP muda só essa classe.
- **Provedor de identidade:** SSO corporativo por OIDC ou SAML (`RF-32`, prioridade baixa). Fora do protótipo.

RH, gestor e colaborador entram pelo browser com login e senha (UC-10). O avaliador externo usa o mesmo tipo de nó, mas não tem conta: acessa só a avaliação ligada ao link individual que recebeu por e-mail (`RF-34`), pela rota `/externo/**`, que o Spring Security libera sem login.

#### 5.1.2 Processos de negócio (DPN)

Autor: Rikelmy Andrade · Revisor: José Eduardo · Issue: #68 · Referências: OMG (2014), BPMN 2.0.2; OMG (2017), UML 2.5.1; ANTHROPIC (2026), Apêndice B, Seção B.12

O sistema apoia um único processo de negócio, o ciclo de avaliação de competências, do cadastro das competências ao acompanhamento das metas. A Figura 5.1-2 reproduz o processo atual, modelado em BPMN na 1ª etapa a partir das entrevistas e dos questionários, com as dores `D-01` a `D-12` destacadas ([dores do processo atual](../../07-bpmn/dores.md)).

**Figura 5.1-2 — Processo atual de avaliação de competências (com as dores)**

![Processo atual](../../07-bpmn/processo-atual.png)

Fonte: elaborado pelos autores (2026), 1ª etapa.

A Figura 5.1-3 mostra o processo proposto, com o sistema apoiando cada atividade. Ele foi modelado como diagrama de atividades UML com raias (OMG, 2017), que o enunciado aceita no lugar do BPMN. A raia "Sistema" reúne o que o sistema faz sozinho, pelas rotinas agendadas: abrir e encerrar o ciclo nas datas, enviar convites e lembretes e consolidar os resultados. Cada atividade traz, entre colchetes, o caso de uso que a realiza e as dores que ela resolve.

**Figura 5.1-3 — Processo proposto do ciclo de avaliação com o sistema**

![Processo proposto](../diagramas/dpn-ciclo-avaliacao-proposto.png)

Fonte: elaborado pelos autores (2026).

A Tabela 5.1-2 liga as atividades do processo proposto aos casos de uso e às dores do processo atual. Todas as dores `D-01` a `D-12` têm pelo menos uma atividade que as trata.

**Tabela 5.1-2 — Atividades do processo proposto, casos de uso e dores resolvidas**

| Atividade | Caso de uso | Dor resolvida |
|----------------------------------------|--------------------|----------------------------------------|
| Manter competências, níveis da escala e questionários por cargo | UC-01 | `D-05` catálogo em Word; `D-07` escala sem descrição dos níveis; `D-12` preenchimento longo (questionário só com as competências do cargo) |
| Criar e publicar o ciclo, com avaliadores de várias relações e externos | UC-02 | `D-06` só o chefe avalia |
| Abrir o ciclo e enviar os convites | UC-02 | `D-03` planilhas circulando por e-mail (o convite leva só o link; os dados ficam no sistema) |
| Registrar observações ao longo do período | UC-08 | `D-08` avaliação baseada na memória |
| Avaliar a equipe com observações e resultado anterior | UC-03 | `D-07`, `D-08` |
| Autoavaliar-se e avaliar pares, o líder e (externos) o colaborador | UC-03 | `D-02` campos em branco (obrigatórias barram o envio); `D-06` sem 360º nem anonimato; `D-11` critérios desconhecidos |
| Acompanhar o andamento e lembrar os pendentes; lembretes automáticos | UC-07 | `D-04` cobrança manual de atrasos |
| Reabrir avaliação a pedido do avaliador | UC-09 | Correção sem edição livre depois do envio (`RF-16`) |
| Encerrar o ciclo e consolidar os resultados | UC-04 | `D-01` consolidação manual de 3 semanas; `D-09` resultados limitados |
| Moderar comentários ofensivos | UC-09 | Comentários anônimos sem exposição ofensiva (`RF-22`) |
| Liberar e consultar os resultados | UC-04 | `D-09`; `D-11` resultado semanas depois |
| Registrar metas, progresso e lembretes trimestrais | UC-06 | `D-10` sem acompanhamento depois do feedback |

Fonte: elaborado pelos autores (2026).

#### 5.1.3 Diagrama de Casos de Uso (DCdu)

Autor: Arthur Mamedes Borges · Revisor: Lorenzo Oliveira Maciel · Issue: #53 · Referências: LARMAN (2007), cap. 6; ANTHROPIC (2026), Apêndice B, Seção B.12

A Figura 5.1-4 é o diagrama do Marco 4. Ao escrever os UC-06 a UC-10 por completo nenhum caso de uso mudou de ator nem de objetivo, então o diagrama continua válido. O RH mantém competências e questionários (UC-01), cria e acompanha ciclos (UC-02, UC-07), consulta e libera resultados (UC-04) e reabre avaliações e modera comentários (UC-09). O gestor responde às avaliações (UC-03), registra observações sobre a equipe (UC-08), acompanha o andamento da equipe (UC-07), consulta os resultados (UC-04) e conduz o plano de desenvolvimento (UC-06). O colaborador responde às avaliações, consulta o próprio resultado e registra o progresso das metas. O avaliador externo só responde, pelo link individual. Todo usuário com conta se autentica (UC-10) e gerencia o consentimento e os dados pessoais (UC-05). O serviço de e-mail e o provedor de identidade são atores de suporte; a descrição de cada ator está no [README dos casos de uso](../../11-casos-de-uso/README.md#atores).

**Figura 5.1-4 — Diagrama de Casos de Uso**

![Diagrama de Casos de Uso](../../11-casos-de-uso/diagrama-casos-de-uso.png)

Fonte: elaborado pelos autores (2026), Marco 4.
