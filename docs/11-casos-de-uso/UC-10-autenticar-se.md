# UC-10 — Autenticar-se

| Campo | Valor |
|-------|-------|
| **Responsável** | Rikelmy Andrade (revisor: Gabriel Araújo Caetano) |
| **Referências** | LARMAN (2007), cap. 6; documentação do Spring Security; ANTHROPIC (2026), Apêndice B, Seção B.12 |
| **Escopo** | Sistema de Gestão de Competências |
| **Nível** | Subfunção |
| **Ator principal** | Usuário (RH, Gestor ou Colaborador) |
| **Requisitos cobertos** | `RF-31` a `RF-33`, `RNF-03`, `RNF-04`, `RNF-09` |
| **Telas relacionadas** | [TL-10](../17-prototipo/telas/TL-10-autenticar-se.png) (ver [capturas do protótipo](../17-prototipo/README.md#capturas)) |

## Interessados e interesses

- **Usuário:** entrar rápido, com uma conta individual, e ver só o que o seu perfil permite.
- **RH:** garantir que cada pessoa acesse apenas as funções e os dados do seu perfil e que contas desativadas não entrem.
- **Encarregado de dados (DPO):** autenticação individual (`RF-31`), senhas protegidas e sessão encerrada depois de um tempo sem uso.
- **TI da empresa:** possibilidade de usar a conta corporativa (SSO) no futuro (`RF-32`).

## Pré-condições

- O usuário tem conta ativa no sistema, criada pelo RH, com um perfil: RH, gestor ou colaborador (`RF-33`).

## Pós-condições (garantia de sucesso)

- O usuário tem uma sessão autenticada, com um novo identificador de sessão, ligada ao seu perfil.
- O menu e a página inicial mostram apenas as funções do perfil, e o servidor barra o acesso às demais (`RNF-03`).

## Cenário de sucesso principal

1. O usuário acessa qualquer endereço do sistema sem estar autenticado.
2. O sistema leva à tela de login.
3. O usuário informa o e-mail e a senha.
4. O sistema confere as credenciais (senha guardada com hash BCrypt), confirma que a conta está ativa, cria a sessão com um novo identificador e identifica o perfil.
5. O sistema confere que o usuário aceitou a versão vigente do termo de consentimento.
6. O sistema exibe a página inicial ("Visão geral") com os cartões e o menu do perfil: por exemplo, avaliações pendentes para todos, observações e andamento da equipe para o gestor, e competências, ciclos, moderação e auditoria para o RH.

## Extensões (fluxos alternativos)

- **\*a. A qualquer momento, a sessão fica 30 minutos sem uso:**
  1. O sistema encerra a sessão; na próxima requisição, leva à tela de login (volta ao passo 2).
- **\*b. A qualquer momento, o usuário pede para sair:**
  1. O sistema encerra a sessão e mostra a tela de login com a mensagem "Você saiu do sistema".
- **\*c. A qualquer momento, o usuário acessa uma função de outro perfil (por exemplo, digitando a URL):**
  1. O sistema responde com acesso não permitido (HTTP 403), sem mostrar dados (`RNF-03`).
- **1a. O ator é um avaliador externo:**
  1. O avaliador externo não tem conta e não passa por este caso de uso: responde pelo link individual recebido por e-mail (UC-03, extensão 1a). A tela de login traz essa orientação.
- **2a. O usuário já está autenticado:**
  1. O sistema leva direto à página inicial (passo 6).
- **3a. A empresa usa login corporativo (SSO):**
  1. O usuário escolhe entrar com a conta da empresa e é redirecionado ao provedor de identidade (`RF-32`).
  2. Depois da autenticação no provedor, o sistema identifica o usuário pelo e-mail e continua no passo 5. Esta extensão não foi implementada no protótipo.
- **4a. E-mail ou senha incorretos, ou conta desativada:**
  1. O sistema volta à tela de login com a mensagem "E-mail ou senha incorretos. Confira e tente de novo.", sem dizer qual dos dois está errado; volta ao passo 3.
- **5a. É o primeiro acesso, ou o RH publicou uma nova versão do termo:**
  1. O sistema leva à tela do termo de consentimento antes de qualquer outra (UC-05).
  2. Depois do aceite, continua no passo 6.

## Requisitos especiais

- **Segurança (`RNF-04`):** login só por HTTPS; senhas guardadas com hash BCrypt; identificador da sessão trocado no login; token CSRF em todos os formulários.
- **Controle de acesso no servidor (`RNF-03`):** regras por URL e por perfil no Spring Security, e conferência de pessoa e equipe nos serviços.
- **Linguagem (`RNF-09`):** mensagens curtas e sem termos técnicos.

## Lista de variações de tecnologia e dados

- Login por e-mail e senha; login corporativo (SSO por OIDC ou SAML) quando disponível.
- Perfis: RH (administrador), gestor e colaborador.

## Frequência de ocorrência

Uma vez por sessão de uso. No pico do ciclo, toda a organização entra no sistema nos mesmos dias (`RNF-11`).

## Questões em aberto

- **Bloqueio por tentativas:** o protótipo não limita tentativas de login erradas. Definir com a TI um limite de tentativas ou um atraso progressivo.
- **Recuperação de senha:** não está no escopo levantado. Confirmar com o RH se a redefinição será feita pelo RH ou por e-mail.
- **SSO (`RF-32`):** depende do provedor usado pela empresa; prioridade baixa e fora do protótipo.
