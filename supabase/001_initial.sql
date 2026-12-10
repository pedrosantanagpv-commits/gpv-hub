-- GPV Hub V1.0.0. Execute no SQL Editor de um projeto Supabase dedicado.
begin;
create table if not exists public.admin_users (
  user_id uuid primary key references auth.users(id) on delete cascade
);
alter table public.admin_users enable row level security;
revoke all on public.admin_users from anon, authenticated;
create or replace function public.is_admin() returns boolean
language sql stable security definer set search_path = ''
as $$ select exists(select 1 from public.admin_users where user_id = (select auth.uid())); $$;
revoke all on function public.is_admin() from public;
grant execute on function public.is_admin() to authenticated, anon;
create table if not exists public.contents (
 id uuid primary key default gen_random_uuid(),
 title text not null check (length(trim(title)) between 1 and 250),
 description text not null default '',
 body text not null default '',
 tool text not null check (tool in ('Power CRM','Visto','Geral')),
 kind text not null check (kind in ('Treinamento','Artigo','Solução de problemas','FAQ','Comunicado','Canal de atendimento')),
 published boolean not null default false,
 url text,
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
create index if not exists contents_public_idx on public.contents (published, updated_at desc);
alter table public.contents enable row level security;
revoke all on public.contents from anon, authenticated;
grant select on public.contents to anon, authenticated;
grant insert, update, delete on public.contents to authenticated;
drop policy if exists "read_published_or_admin" on public.contents;
create policy "read_published_or_admin" on public.contents for select to anon, authenticated using (published or (select public.is_admin()));
drop policy if exists "admin_insert" on public.contents;
create policy "admin_insert" on public.contents for insert to authenticated with check ((select public.is_admin()));
drop policy if exists "admin_update" on public.contents;
create policy "admin_update" on public.contents for update to authenticated using ((select public.is_admin())) with check ((select public.is_admin()));
drop policy if exists "admin_delete" on public.contents;
create policy "admin_delete" on public.contents for delete to authenticated using ((select public.is_admin()));
commit;
