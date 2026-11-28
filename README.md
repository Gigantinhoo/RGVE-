# Catálogo de Plantas e Orçamentos — RGVE

Aplicação web interna para Vale Europeu Plantas e Rony Gigante. O frontend é hospedado no GitHub Pages; autenticação, banco de dados e fotos ficam no Supabase.

## Funcionalidades
- Login por e-mail e senha, com autorização individual de administradores.
- Catálogo compartilhado entre as duas marcas.
- Cadastro de apresentações com nome popular, nome científico, categorias, altura, DAP opcional, disponibilidade, foto e observações.
- Preços independentes para Vale Europeu Plantas e Rony Gigante.
- Orçamentos que selecionam automaticamente o preço da marca emissora.
- Desconto percentual opcional no orçamento, com subtotal, valor descontado e total final no PDF.
- Upload automático de fotos com redimensionamento e compressão JPEG.
- PDFs de orçamento e catálogo com imagens redimensionadas/comprimidas e logos sem deformação.
- Busca por nome popular/científico e filtro de disponibilidade.
- Edição e exclusão de apresentações.
- Layout responsivo para celular e computador.

## 1. Configurar o Supabase

### Projeto novo
1. Crie um projeto em https://supabase.com.
2. Abra **SQL Editor** e execute todo o conteúdo de `supabase.sql`.
3. Em **Authentication > Users**, crie os usuários com e-mail e senha. Desative o cadastro público (sign-ups), se não for necessário permitir autoinscrição.
4. Copie o UUID de cada usuário criado.
5. No SQL Editor, autorize cada usuário:

   ```sql
   insert into public.app_admins (user_id, email)
   values ('UUID_DO_USUARIO', 'email@empresa.com.br');
   ```

6. Em **Project Settings > API**, copie a **Project URL** e a chave pública **anon/publishable**.

### Projeto Supabase já existente
Antes de publicar esta versão, abra o SQL Editor e execute **uma vez** o arquivo `migracao_precos_marcas_dap.sql`. A migração:
- torna o DAP opcional;
- cria as colunas de preço por marca;
- cria/regulariza os campos de categoria usados pelo sistema;
- copia o preço antigo para as duas marcas, preservando os valores cadastrados;
- mantém a coluna antiga `price` para compatibilidade com versões anteriores.

A migração não apaga os imóveis/plantas cadastrados, fotos, usuários ou autorizações.

## 2. Conectar o site
No início do `index.html`, substitua:
- `COLE_A_URL_DO_SEU_PROJETO` pela Project URL.
- `COLE_A_CHAVE_ANON_PUBLIC` pela chave anon/public ou publishable do projeto.

A chave pública pode ficar no frontend porque o acesso aos dados é protegido por RLS e pela lista `app_admins`. **Nunca coloque a chave `service_role` no HTML.**

## 3. Publicar no GitHub Pages
1. Envie os arquivos do ZIP para a raiz do repositório, mantendo a pasta `assets/`.
2. No GitHub, abra **Settings > Pages**.
3. Em **Build and deployment**, selecione **Deploy from a branch**, branch `main` e pasta `/ (root)`.
4. Salve e aguarde o deploy.

## Segurança e observações
- O site não tem botão de criar conta. Usuários são criados pelo administrador no Supabase e precisam ser incluídos em `app_admins`.
- As fotos ficam em bucket público para que o navegador e o PDF consigam carregá-las. Quem tiver o endereço direto de uma foto poderá visualizá-la; não coloque imagens confidenciais nesse bucket.
- Os registros e preços da tabela `plants` não são públicos; somente usuários autorizados podem consultá-los ou alterá-los.
- Os preços por marca são armazenados separadamente. O campo legado `price` permanece sincronizado com o preço Vale Europeu para compatibilidade.
- A compressão das imagens ocorre no navegador antes do upload e também durante a geração dos PDFs. Fotos são reduzidas para até 1800 px no upload e até 1200 px nos PDFs.
- Logos PNG mantêm transparência e proporção original; fotografias são inseridas sem distorção.
- A geração de PDF ocorre no navegador. O site não salva histórico de orçamentos no banco nesta versão.
- GitHub Pages hospeda somente o frontend estático. Supabase é necessário para login, banco e armazenamento.

## Atualização visual dos orçamentos
O PDF usa o símbolo dourado de cada marca. O cabeçalho da Vale Europeu usa verde-musgo; o da Rony Gigante usa preto. Os arquivos de imagem ficam em `assets/`.
