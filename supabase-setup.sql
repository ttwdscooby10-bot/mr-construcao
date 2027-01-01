-- ============================================================
-- MR Construção — preparação do banco para sincronização
-- ------------------------------------------------------------
-- Como usar: no painel do Supabase, abra "SQL Editor",
-- cole todo este texto e clique em "Run".
-- Pode rodar mais de uma vez: ele não apaga dados existentes.
--
-- Cria a tabela public.loja_estado, onde fica guardado o
-- estado completo do app de cada usuário (um JSON por conta),
-- com as regras de segurança (RLS) para cada usuário logado
-- só conseguir ler e gravar a própria linha.
-- ============================================================

create table if not exists public.loja_estado (
  user_id uuid primary key references auth.users(id) on delete cascade,
  dados jsonb not null,
  versao bigint not null default 1,
  atualizado_em timestamptz not null default now()
);

alter table public.loja_estado enable row level security;

-- Permissão de acesso pela API para usuários logados.
-- Quem decide quais linhas cada um vê é o RLS abaixo:
-- cada usuário só acessa a própria linha.
grant select, insert, update on public.loja_estado to authenticated;

-- Policies: somente o dono da linha (auth.uid() = user_id).
-- O "drop policy if exists" antes de cada "create policy"
-- permite rodar este arquivo de novo sem erro.
drop policy if exists "loja_estado_select_proprio" on public.loja_estado;
create policy "loja_estado_select_proprio"
  on public.loja_estado
  for select
  to authenticated
  using (auth.uid() = user_id);

drop policy if exists "loja_estado_insert_proprio" on public.loja_estado;
create policy "loja_estado_insert_proprio"
  on public.loja_estado
  for insert
  to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "loja_estado_update_proprio" on public.loja_estado;
create policy "loja_estado_update_proprio"
  on public.loja_estado
  for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

-- Realtime: avisa o outro aparelho na hora quando o estado
-- muda. A guarda abaixo evita erro se a tabela já estiver
-- na publicação (por exemplo, ao rodar este arquivo de novo).
do $$
begin
  if not exists (
    select 1
    from pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'loja_estado'
  ) then
    alter publication supabase_realtime add table public.loja_estado;
  end if;
end
$$;
