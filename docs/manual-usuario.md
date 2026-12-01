# Manual do usuário — Atlas

**Projeto:** Atlas Mobile (PI1)  
**Aplicativo:** Atlas  
**Atualizado em:** 03/2026

---

## Sumário

1. [Introdução](#1-introdução)
2. [Instalação e primeiro acesso](#2-instalação-e-primeiro-acesso)
3. [Atlas](#3-atlas)
   - 3.1 [Login](#31-login)
   - 3.2 [Cadastro e perfil físico](#32-cadastro-e-perfil-físico)
   - 3.3 [Verificação de e-mail](#33-verificação-de-e-mail)
   - 3.4 [Recuperação de senha](#34-recuperação-de-senha)
   - 3.5 [Navegação principal](#35-navegação-principal)
   - 3.6 [Home e painel](#36-home-e-painel)
   - 3.7 [Rotinas e treinos](#37-rotinas-e-treinos)
   - 3.8 [Sessão ao vivo](#38-sessão-ao-vivo)
   - 3.9 [Calendário e histórico](#39-calendário-e-histórico)
   - 3.10 [Feed](#310-feed)
   - 3.11 [Mensagens e comunidades](#311-mensagens-e-comunidades)
   - 3.12 [Modo coach](#312-modo-coach)
   - 3.13 [Perfil e compartilhamento](#313-perfil-e-compartilhamento)
   - 3.14 [Configurações](#314-configurações)
4. [Atalhos](#4-atalhos)
5. [Perfis e permissões](#5-perfis-e-permissões)

---

## 1. Introdução

O **Atlas** é um aplicativo móvel de treino e acompanhamento desenvolvido no contexto do Projeto Integrador 1 (PI1). Ele permite montar rotinas, registrar sessões de treino (cargas, séries e intensidade), acompanhar o histórico no calendário, interagir em um feed social, trocar mensagens e, quando ativado, atuar como **coach** vinculando alunos e atribuindo treinos.

O aplicativo está disponível para execução via Flutter (Android e iOS, conforme configuração do projeto). A autenticação e a persistência de dados usam Firebase (Authentication, Data Connect / PostgreSQL e Storage para mídia).

Este manual orienta o usuário final quanto ao uso das telas e fluxos principais do Atlas.

### Glossário rápido

| Termo | Significado |
|-------|-------------|
| **Rotina** | Modelo de treino salvo (exercícios, séries, agenda). |
| **Treino / sessão** | Execução ao vivo de uma rotina ou treino vazio. |
| **@** | Nome de usuário único do perfil. |
| **RPE / RIR** | Escalas opcionais de intensidade das séries (configuráveis). |
| **Coach** | Papel que vincula alunos e atribui rotinas. |

---

## 2. Instalação e primeiro acesso

### 2.1 Ambiente de desenvolvimento / build

Com o Flutter instalado e o projeto configurado para o Firebase `atlas-160cf`:

```bash
flutter pub get
flutter run --dart-define=EXERCISEDB_API_KEY=sua_chave_rapidapi
```

A chave da AscendAPI (catálogo de exercícios) é opcional: sem ela, o app usa seed local e cache offline. Não compartilhe nem versione a chave no repositório.

Detalhes de Firebase, Data Connect e recuperação de senha estão no `README.md` do projeto.

### 2.2 Primeiro acesso

1. Ao abrir o app, a tela de **splash** carrega o estado da sessão.
2. Se não houver usuário autenticado, o fluxo segue para **Login**.
3. Contas novas passam por **cadastro** (e-mail/senha ou Google), **completar perfil físico** (se necessário) e, no caso de e-mail/senha, **verificação de e-mail**.
4. Com sessão válida e perfil completo, o usuário chega à **Home** (shell com barra inferior).

---

## 3. Atlas

### 3.1 Login

Na tela de login, o fluxo ocorre em etapas:

1. Informe o **e-mail**.
2. Informe a **senha**.
3. Confirme para entrar.

Opções adicionais:

- **Esqueceu a senha?** — abre a recuperação com o e-mail pré-preenchido, quando disponível.
- **Criar conta** — inicia o cadastro completo.
- **Google** — autenticação social; se o perfil físico ainda não estiver completo, o app redireciona para a etapa de completar perfil.

Após o login bem-sucedido, o app aplica as regras de sessão: completar perfil, verificar e-mail ou ir direto à Home.

### 3.2 Cadastro e perfil físico

O cadastro coleta, em etapas:

1. **Conta** — e-mail, senha e confirmação.
2. **Perfil** — nome completo e `@username`.
3. **Corpo** — data de nascimento, sexo, altura, peso e nível de atividade.

Use **Próximo** para avançar e **Finalizar** na última etapa. Quem entra com Google sem perfil completo usa a mesma sequência de dados físicos até concluir o cadastro.

Se o `@` ainda não estiver reservado após o login, a Home pode solicitar a escolha do username.

### 3.3 Verificação de e-mail

Contas criadas com e-mail e senha precisam confirmar o endereço antes de usar o app plenamente. Na tela de verificação:

- **Reenviar e-mail** — dispara novo link de confirmação.
- **Já verifiquei** — atualiza o status após a confirmação no e-mail.
- **Usar outro e-mail** — encerra a sessão para cadastrar/entrar com outra conta.

O status também é reavaliado quando o app volta ao primeiro plano.

### 3.4 Recuperação de senha

1. No login, toque em **Esqueceu a senha?**
2. Confirme o e-mail e envie o link.
3. Abra a mensagem do Firebase (verifique também a caixa de spam) e defina a nova senha na página hospedada pelo Firebase.
4. Volte ao app e faça login com a nova senha.

Erros comuns: e-mail inválido (validação local), limite de envios ou falha de rede (mensagem na interface).

### 3.5 Navegação principal

A barra inferior possui quatro abas:

| Aba | Função |
|-----|--------|
| **Home** | Painel pessoal, atalhos de perfil, configurações e adicionar |
| **Calendário** | Histórico e treinos previstos |
| **Rotinas** | Lista de moldes, treino vazio e nova rotina |
| **Feed** | Rede social de treinos (Descobrir / Seguindo) |

Telas como mensagens, chat, sessão de treino, área do coach e compartilhamento de perfil abrem **fora** da barra inferior (pilha de navegação).

**Importante:** o ícone de conversa no **cabeçalho do Feed** abre as **Mensagens**; a quarta aba da barra leva ao Feed, não à inbox.

### 3.6 Home e painel

Na Home você encontra:

- **Cabeçalho** com o `@` (toque abre o perfil), engrenagem de **Configurações** e botão **+** (adicionar).
- **Widgets** personalizáveis de acompanhamento (por exemplo streak, volume semanal, frequência, recordes e duração média).
- Folha **Adicionar** para criar treino/rotina e demais atalhos; alguns itens podem aparecer como “em breve”.

### 3.7 Rotinas e treinos

Na aba **Rotinas**:

1. Veja a lista de rotinas salvas.
2. Inicie um **treino vazio** ou crie uma **nova rotina**.
3. No fluxo de criação: escolha preset (quando houver), nomeie a rotina, adicione exercícios pela biblioteca (catálogo online com fallback offline), monte séries e defina a **agenda** (dias / frequência) e preferências (descanso, RPE/RIR conforme as configurações).

No detalhe de uma rotina, use o gesto **Deslize para iniciar** para começar a sessão (com tela de transição).

Rotinas atribuídas por um coach podem aparecer sinalizadas na lista.

### 3.8 Sessão ao vivo

Durante a sessão:

1. Registre **séries** (carga, repetições e, se ativado, RPE ou RIR).
2. Use o **descanso** entre séries conforme a rotina.
3. Adicione exercícios ou séries quando necessário.
4. Toque em **Finalizar** ao concluir.

Após finalizar, o app pode oferecer **publicar no feed** (com fotos e legenda), manter o treino **privado** ou **descartar**, conforme as opções da tela de compartilhamento.

### 3.9 Calendário e histórico

Na aba **Calendário**:

- Navegue pelas semanas e selecione um dia.
- Distinga treinos **concluídos** e **previstos** (rotinas agendadas).
- Veja resumos (semana, mês, médias).
- Toque em um treino para abrir o detalhe.

### 3.10 Feed

O Feed possui as seções **Descobrir** e **Seguindo**.

- Em **Descobrir**, explore posts públicos.
- Em **Seguindo**, veja treinos de quem você segue (lista vazia até seguir alguém).
- Use **Buscar pessoas** para encontrar perfis e **Seguir** / **Seguindo**.
- Em cada post: curtir, abrir comentários e visualizar detalhes do treino compartilhado.
- Ao publicar: nome/legenda, fotos (galeria ou câmera), visibilidade **Todos** ou **Só eu**.

É necessário estar autenticado para ver e interagir com o feed.

### 3.11 Mensagens e comunidades

Acesso: ícone de chat no cabeçalho do Feed → **Mensagens**.

Na inbox:

- Conversas diretas, chats com coach/aluno e **comunidades**.
- Pode existir um canal **Geral**, conforme a configuração do produto.
- **Buscar** pessoas ou comunidades.
- **Escanear** QR / códigos de convite (perfil, comunidade, vínculo de coach).
- Criar uma **nova comunidade** pelo atalho correspondente.

Dentro de um chat, envie e leia mensagens; ações de exclusão seguem os gestos e menus da tela.

### 3.12 Modo coach

1. Abra **Configurações** na Home.
2. Ative **Modo coach**.
3. Entre em **Área do coach**.

Como coach:

- Veja a lista de alunos vinculados.
- **Gere QR** / convite para vincular um aluno.
- Abra o detalhe de um aluno, acompanhe histórico e **atribua treino** (com nome).

Como aluno:

- Escaneie o convite do coach (pela área de scan do coach ou pelo scanner de mensagens).
- Após o vínculo, conversas e rotinas atribuídas passam a refletir a relação coach–aluno.

Rotas da área do coach ficam bloqueadas para quem não está no modo coach, exceto o fluxo de scan para aceitar convite.

### 3.13 Perfil e compartilhamento

A partir do `@` na Home (ou de perfis no feed):

- Visualize capa, foto, contadores (treinos, seguidores, seguindo) e treinos recentes.
- **Editar perfil** — dados exibidos.
- **Personalizar capa** — foto ou cores.
- **Compartilhar perfil** — QR/link; também usado em fluxos de vínculo quando aplicável.

### 3.14 Configurações

Em **Configurações**:

| Opção | Descrição |
|-------|-----------|
| Unidade preferida | Métrico (kg/m) ou imperial (lb/mi) |
| Aparência | Temas visuais do design system Atlas |
| Intensidade das séries | Desligado, RPE ou RIR |
| Idioma | Alterna entre português, inglês e espanhol |
| Modo coach | Ativa o papel de coach e o acesso à área |
| Sair | Encerra a sessão |

---

## 4. Atalhos

| Ação | Onde |
|------|------|
| Deslizar para iniciar o treino | Detalhe da rotina |
| Deslizar para excluir | Itens de lista que suportam o gesto |
| Abrir perfil | Toque no `@` na Home |
| Abrir configurações | Engrenagem na Home |
| Adicionar / criar | Botão **+** na Home |
| Abrir mensagens | Ícone de chat no cabeçalho do Feed |
| Escanear QR / convite | Mensagens, área do coach ou compartilhar perfil |
| Folhas (sheets) arrastáveis | Perfil, configurações, adicionar, criar rotina |

Dica: mantenha a agenda das rotinas alinhada ao calendário para ver treinos **previstos** e acompanhar a constância (streak e widgets da Home).

---

## 5. Perfis e permissões

| Permissão / recurso | Aluno (padrão) | Coach |
|---------------------|:--------------:|:-----:|
| Login e uso do app | X | X |
| Rotinas, sessão e calendário | X | X |
| Feed, seguir, curtidas e comentários | X | X |
| Mensagens e comunidades | X | X |
| Escanear convite de coach | X | X |
| Ativar modo coach | — | X* |
| Área do coach (lista de alunos) | — | X |
| Gerar QR / vincular aluno | — | X |
| Atribuir treino a aluno | — | X |
| Acessar rotas `/coach/*` (exceto scan de aceite) | — | X |

\*O modo coach é ativado pelo próprio usuário em Configurações; enquanto desativado, o comportamento é o de aluno.

Usuários **não autenticados** são redirecionados ao login e não acessam o shell principal nem as áreas protegidas.

---

## Solução de problemas (resumo)

| Situação | O que fazer |
|----------|-------------|
| Não recebe e-mail de verificação ou reset | Conferir spam; reenviar; confirmar template no Firebase |
| Biblioteca de exercícios vazia / limitada | Verificar conexão; sem API key o app usa catálogo local |
| Falha ao publicar fotos no feed | Checar rede e tamanho da imagem; tentar novamente |
| Não entra na área do coach | Ativar **Modo coach** em Configurações |
| Convite de coach não funciona | Usar o scanner correto e garantir que o token/QR esteja válido |

Para configuração técnica (Firebase, Data Connect, chaves), consulte o `README.md` do repositório.
