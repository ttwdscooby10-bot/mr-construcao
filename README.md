# 🔨 MR Construção — Finanças da Loja (APK + PC sincronizados)

Oi, Scool! Este é o projeto do app de finanças da **MR Construção**, com a **logo da loja como ícone** e **sincronização entre PC e celular com login**: você lança uma venda no PC e ela aparece no celular, e vice-versa.

> ⚠️ **Importante:** o APK ainda **não** foi gerado. Este pacote é o projeto completo do app. Falta compilar no GitHub (grátis) e ligar a sincronização no Supabase (grátis), no passo a passo abaixo. Faça um passo de cada vez, com ajuda do Scooby.

O app também funciona **sem internet**: ele guarda tudo no aparelho e envia para a nuvem quando a conexão voltar. No topo do app aparece o estado da sincronização: **Sincronizado**, **Sincronizando**, **Offline, alterações pendentes** ou **Aguardando configuração**.

O que o app tem:

- **Painel:** vendas de hoje, semana e mês, saldo, lucro, meta e alertas
- **Vendas:** dinheiro (com troco), Pix, débito, crédito, parcelado e fiado, com desconto, frete, taxa da maquininha, obra/endereço, cancelamento e devolução
- **Orçamentos** de material que viram venda e podem ser enviados no WhatsApp
- **Estoque** de materiais (cimento, areia, tijolo, ferro, ferramentas…) com custo, preço, margem, foto e alerta de estoque baixo
- **Compras e fornecedores** à vista ou a prazo, entrando no estoque
- **Contas a pagar e receber** parceladas, com pagamento parcial
- **Clientes e fiado** com histórico e cobrança no WhatsApp
- **Caixa do dia** com abertura, sangria, reforço e fechamento
- **Bancos e cartões** da loja, **relatórios** com gráficos e exportação, **metas**, **backup** e **PIN** opcional (o PIN é de cada aparelho e não sincroniza)

Tudo começa **zerado**, sem produtos nem valores de exemplo.

---

## Parte 1 — Ligar a sincronização no Supabase (grátis)

É o Supabase que guarda os dados na nuvem e cuida do login (e-mail e senha).

1. Crie uma conta gratuita em **supabase.com** e crie um projeto novo (pode chamar de `mr-construcao`). Guarde a senha do banco que você criar — ela é só sua e **não** vai no app.
2. No painel do projeto, abra **SQL Editor**, cole todo o conteúdo do arquivo **`supabase-setup.sql`** deste projeto e clique em **Run**. Isso cria a tabela onde os dados ficam e as regras de segurança: cada conta só enxerga os próprios dados.
3. Abra **Project Settings → API** e copie dois valores:
   - **Project URL** (algo como `https://abcdefgh.supabase.co`)
   - A chave **anon** / **publishable**
4. Abra o arquivo **`www/config.js`** e cole esses dois valores nos lugares indicados — ou mande os dois para o Scooby, que ele preenche para você.
   - ✅ A chave anon/publishable é **pública**: pode ficar dentro do app, porque quem protege os dados são as regras de segurança do passo 2.
   - ⛔ **NUNCA** coloque no app, nem mande para ninguém, a chave **service_role/secret** nem a **senha do banco**. Essas são secretas e ignoram as regras de segurança.
5. Ao criar sua conta dentro do app (tela de login), se o Supabase pedir confirmação por e-mail, abra seu e-mail, confirme e depois entre no app. Use **o mesmo e-mail e senha** no PC e no celular.

> O plano gratuito do Supabase tem limites de uso e pode **pausar o projeto após um período longo sem uso** (uso diário na loja não pausa). Se um dia pausar, é só abrir o painel e reativar. Continue fazendo **backup** de vez em quando em Configurações → Exportar backup.

Enquanto o `config.js` estiver vazio, o app funciona só no aparelho, sem sincronizar, mostrando “Aguardando configuração”.

## Parte 2 — Gerar o APK no GitHub (grátis)

1. Entre na sua conta do **github.com** (a mesma que você usou no outro app).
2. Clique em **New repository**, dê o nome `mr-construcao` e clique em **Create repository**.
3. Descompacte o arquivo `mr-construcao-apk.zip` e envie **o conteúdo de dentro da pasta** `mr-construcao-apk` (os arquivos e pastas de dentro dela), **não** o zip fechado e **não** a pasta inteira por fora. Os arquivos precisam ficar na raiz do repositório: `www`, `assets`, `package.json`, `capacitor.config.json`, `README.md`, `supabase-setup.sql`, `workflow-android.yml.txt` e `workflow-pages.yml.txt`.
   - Se você já tinha enviado o projeto antes, envie de novo os arquivos alterados, principalmente a pasta `www` inteira (com `config.js` preenchido e a pasta `www/vendor`).
4. Clique em **Commit changes**.
5. Agora a receita que gera o APK: abra a aba **Actions** do repositório e clique no link **“set up a workflow yourself”**. Apague o texto que aparecer, abra o arquivo `workflow-android.yml.txt` do projeto, copie **todo** o conteúdo e cole lá. Confira se o caminho no topo ficou `.github/workflows/` seguido de um nome terminado em `.yml`. Clique em **Commit changes**.
   - Isso é necessário porque a pasta `.github` é oculta e costuma não subir quando a gente arrasta os arquivos. Colando o texto, não tem erro.
6. Volte na aba **Actions**, clique em **Gerar APK MR Construção** (na lista da esquerda) e depois em **Run workflow → Run workflow**.
7. Espere alguns minutos, até aparecer o ✅ verde.
8. Clique na execução concluída e baixe o arquivo em **Artifacts → mr-construcao-apk**.
9. Dentro desse download está o **`app-debug.apk`**. Passe ele para o seu celular e toque nele para instalar.
10. Se o Android pedir permissão para “instalar apps desconhecidos”, aceite só para esse arquivo. Se aparecer bloqueio, toque em **Mais detalhes → Instalar mesmo assim**.
11. Abra o app e entre com seu e-mail e senha. O ícone da **MR Construção** aparece na tela inicial do seu Android. 🎉

## Parte 3 — Versão do PC (GitHub Pages)

O mesmo app abre no navegador do PC, com o mesmo login e os mesmos dados:

1. No repositório, vá em **Settings → Pages** e, em **Build and deployment → Source**, escolha **GitHub Actions**.
2. Crie a segunda receita igual ao passo 5 da Parte 2, mas colando o conteúdo do arquivo **`workflow-pages.yml.txt`** (dê a ela um nome de arquivo diferente, por exemplo `pages.yml`, para não apagar a receita do APK).
3. Na aba **Actions**, rode **Publicar app no GitHub Pages (versão PC)** — ou só envie qualquer alteração na branch `main`, que ela publica sozinha.
4. O endereço do site aparece na execução concluída e em **Settings → Pages** (algo como `https://seu-usuario.github.io/mr-construcao/`). Abra no PC, entre com a mesma conta e, se quiser, crie um atalho na área de trabalho.

---

## Como a sincronização funciona (resumo)

- Os dados ficam **na nuvem (Supabase) e numa cópia em cada aparelho**. Sem internet, o app continua funcionando e envia as alterações quando a conexão voltar.
- Alterou num aparelho, o outro recebe em segundos (tempo real), e também confere ao abrir/voltar para o app.
- Se os dois aparelhos alterarem **ao mesmo tempo**, o app mescla as listas (produtos, vendas, contas etc.) pelo código de cada item. Uma exclusão feita nos dois ao mesmo tempo pode fazer o item reaparecer — o uso esperado é um aparelho de cada vez: PC no balcão, celular na rua.
- O **PIN não sincroniza**: cada aparelho pode ter o seu.
- Sair da conta não apaga os dados do aparelho; eles só param de sincronizar até entrar de novo.

## Cuidados importantes

- **Trocar a foto/ícone ou qualquer arquivo do app exige gerar um APK novo** (repetir a Parte 2), porque o ícone e o código vão dentro do pacote. A versão do PC se atualiza sozinha ao enviar alteração no GitHub.
- **Desinstalar o app apaga a cópia local**, mas os dados sincronizados continuam na nuvem: reinstale, entre com a mesma conta e eles voltam. Mesmo assim, exporte backup antes de trocar de celular.
- Como cada APK gerado no GitHub é uma versão de teste (debug), o Android pode não aceitar instalar o novo por cima do antigo. Se isso acontecer, desinstale o antigo, instale o novo e entre com sua conta.
- Nunca compartilhe a chave **service_role/secret** nem a senha do banco do Supabase.

## O que tem neste projeto

| Arquivo/pasta | Para que serve |
|---|---|
| `www/index.html` | O app completo (telas, vendas, estoque, contas, relatórios, login e sincronização) |
| `www/config.js` | URL e chave pública do Supabase (preencher na Parte 1) |
| `www/vendor/supabase.js` | Biblioteca oficial do Supabase embutida, para o APK não depender de internet para carregar |
| `www/logo.png` | Logo da MR Construção mostrada no topo e no login |
| `supabase-setup.sql` | Texto para colar no SQL Editor do Supabase (tabela + regras de segurança + tempo real) |
| `assets/icon-only.png` | Ícone do app em 1024×1024, gerado da logo |
| `assets/icon-foreground.png` / `icon-background.png` | Camadas do ícone adaptativo do Android |
| `assets/splash.png` / `splash-dark.png` | Tela de abertura do app |
| `capacitor.config.json` | Nome e identificação do app (`com.mrconstrucao.financas`) |
| `package.json` | Lista do que instalar com `npm install` |
| `.github/workflows/android.yml` | Receita que o GitHub usa para gerar o APK |
| `.github/workflows/pages.yml` | Receita que publica a versão PC no GitHub Pages |
| `workflow-android.yml.txt` / `workflow-pages.yml.txt` | As mesmas receitas em texto, para colar no GitHub |
| `README.md` | Este passo a passo |

Na receita do APK existe um passo **“Gerar ícones do app a partir da logo”**: é ele que transforma os arquivos da pasta `assets/` nos ícones do Android. Sem esse passo, o APK sairia com o ícone padrão.

## Problemas comuns

- **O app mostra “Aguardando configuração”:** o `www/config.js` ainda está vazio ou o APK foi gerado antes de preencher. Preencha e gere um APK novo (Parte 2).
- **Criei a conta mas não consigo entrar:** confira se confirmou o e-mail (veja a caixa de entrada e o spam) e se a senha tem pelo menos 6 caracteres.
- **A aba Actions não mostra as receitas:** elas não foram criadas. Refaça os passos de colar os arquivos `workflow-*.txt` e confira o caminho `.github/workflows/…yml`.
- **Os arquivos subiram dentro de uma pasta `mr-construcao-apk` no repositório:** apague e envie de novo só o conteúdo de dentro da pasta.
- **A versão do PC não abre:** confira se em **Settings → Pages** a fonte é **GitHub Actions** e se a receita do Pages terminou com ✅ verde.
- **“App não instalado” / bloqueio de segurança:** é o Android avisando que o APK veio de fora da Play Store. Toque em **Mais detalhes → Instalar mesmo assim**.
- **Quero publicar na Play Store:** aí precisa de conta de desenvolvedor do Google (paga, uma vez) e gerar a versão assinada (`.aab`). Peça ajuda ao Scooby quando chegar nessa etapa. 😉
