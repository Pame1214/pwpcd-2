# Como o Supabase funciona no WPCD

## 1. Arquitetura

```mermaid
flowchart LR
 A[Navegador: HTML CSS JS] --> B[Supabase JS]
 B --> C[Supabase Auth]
 B --> D[API de dados]
 D --> E[PostgreSQL e RLS]
 C -->|Sessão e token| B
 E --> F[wpcd_articles]
 E --> G[wpcd_admins]
```

A Vercel hospeda a interface. O Supabase fornece autenticação e acesso ao PostgreSQL. O navegador não abre uma conexão SQL direta.

## 2. Conexão

```js
// Endereço da API do projeto.
const SUPABASE_URL = 'https://SEU-PROJETO.supabase.co';
// Chave publicável, não uma senha do banco.
const SUPABASE_KEY = 'SUA_CHAVE_PUBLICAVEL';
// Cria o cliente que envia requisições HTTPS.
const db = window.supabase.createClient(SUPABASE_URL, SUPABASE_KEY);
```

A biblioteca é carregada por CDN no index.html. A chave publicável identifica o projeto; as permissões reais dependem das políticas do banco e da identidade autenticada. Nunca coloque uma chave service_role no navegador.

## 3. Cadastro e login

```js
// Envia credenciais para o serviço Auth.
const { data, error } = await db.auth.signUp({
    email,
    password
});
// Se houver erro, interrompe a operação.
if (error) throw error;
// A sessão pode ser nula se houver confirmação de e-mail.
console.log(Boolean(data.session));
```

No login, o método usado é signInWithPassword({email, password}). O Auth verifica a senha, que não é armazenada em texto puro pelo aplicativo. A sessão contém dados do usuário e tokens. O UID é o identificador único da conta.

O site usa onAuthStateChange para atualizar a interface quando a sessão muda. signOut encerra a sessão. resetPasswordForEmail solicita o link de recuperação; updateUser({password: novaSenha}) altera a senha após autenticação adequada. O projeto exige oito caracteres no cadastro e na redefinição.

## 4. Consultar conteúdo

```js
// Seleciona a tabela.
const { data, error } = await db
    .from('wpcd_articles')
    // Solicita todas as colunas permitidas.
    .select('*')
    // Ordena pelo título.
    .order('title');

if (error) throw error;
```

data contém os registros retornados. O site converte os registros e monta os cartões. Em falha, utiliza o catálogo local seed, deixando claro que não representa necessariamente os dados atuais.

## 5. CRUD

CRUD significa Create, Read, Update, Delete. Exemplos didáticos, não execute no banco de produção sem intenção de alterar dados.

```js
// CREATE: cria um registro.
await db.from('wpcd_articles').insert(payload);
// READ: consulta registros.
await db.from('wpcd_articles').select('*');
// UPDATE: altera apenas o registro com o ID indicado.
await db.from('wpcd_articles').update(payload).eq('id', id);
// DELETE: exclui apenas o registro com o ID indicado.
await db.from('wpcd_articles').delete().eq('id', id);
```

O editor real valida título, categoria, resumo, corpo e fontes. O payload inclui title, description, cat, body, sources e published. O código real também verifica error e solicita confirmação do ID gravado com select('id').single().

## 6. Administradores

```js
// Procura a associação administrativa do usuário atual.
const { data, error } = await db
    .from('wpcd_admins')
    .select('user_id')
    .eq('user_id', session.user.id)
    .maybeSingle();
const admin = !error && !!data;
```

A variável admin controla a interface, mas não constitui segurança por si só. Um usuário pode modificar JavaScript localmente. O servidor precisa impedir operações não autorizadas usando RLS (Row Level Security), permissões SQL e verificações nas funções.

O projeto chama duas funções remotas:

```js
// Lista usuários com busca e paginação.
await db.rpc('wpcd_list_users', {
    search_term: '',
    page_offset: 0
});
// Solicita alteração de papel administrativo.
await db.rpc('wpcd_set_admin', {
    target_user: uid,
    make_admin: true
});
```

RPC significa Remote Procedure Call. A função roda no servidor. A autorização precisa ser verificada lá, e não apenas no botão. O código da interface evita oferecer remoção do próprio papel.

## 7. Preferências

updateUser({data: {wpcd_preferences: p}}) grava preferências como tema, fonte e nome nos metadados da conta. localStorage também guarda preferências neste navegador. Metadados editáveis pelo usuário não devem servir como fonte de autorização administrativa.

## 8. Exercício mental

1. O visitante abre o portal na Vercel.
2. O JavaScript inicializa o cliente Supabase.
3. A consulta de artigos retorna somente registros autorizados pelas políticas.
4. O usuário entra; Auth retorna uma sessão.
5. O portal consulta se o UID é administrador.
6. Ao salvar um artigo, o servidor deve verificar a autorização e devolver o resultado.

Este guia foi baseado no index.html do repositório. As políticas SQL efetivamente instaladas e a configuração do painel Supabase não foram verificadas. Os exemplos são ilustrativos e não executam nenhuma alteração no banco.
