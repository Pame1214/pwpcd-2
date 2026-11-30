-- WPCD V0.4.1: execute uma vez no SQL Editor do Supabase (como postgres).
-- Pré-requisito: tabela public.wpcd_admins da versão 0.3.
-- Não altera artigos, contas ou administradores existentes.
begin;
alter table public.wpcd_admins enable row level security;
revoke all on table public.wpcd_admins from public, anon, authenticated;
grant select on table public.wpcd_admins to authenticated;

create or replace function public.wpcd_list_admins()
returns table(user_id uuid, email text)
language plpgsql security definer set search_path = ''
as $$
begin
  if auth.uid() is null or not exists (
    select 1 from public.wpcd_admins a where a.user_id = auth.uid()
  ) then
    raise exception 'Administrator required' using errcode = '42501';
  end if;
  return query
    select a.user_id, u.email::text
    from public.wpcd_admins a
    join auth.users u on u.id = a.user_id
    order by u.email nulls last, a.user_id;
end;
$$;

create or replace function public.wpcd_set_admin(target_user uuid, make_admin boolean)
returns void
language plpgsql security definer set search_path = ''
as $$
declare
  caller uuid := auth.uid();
begin
  -- Checagem inicial evita que usuários comuns adquiram o lock de administração.
  if caller is null or not exists (
    select 1 from public.wpcd_admins a where a.user_id = caller
  ) then
    raise exception 'Administrator required' using errcode = '42501';
  end if;
  -- Serializa alterações e revalida o administrador após adquirir o lock.
  lock table public.wpcd_admins in share row exclusive mode;
  if not exists (select 1 from public.wpcd_admins a where a.user_id = caller) then
    raise exception 'Administrator required' using errcode = '42501';
  end if;
  if target_user is null or make_admin is null then
    raise exception 'Invalid parameters' using errcode = '22023';
  end if;
  if make_admin then
    if not exists (select 1 from auth.users u where u.id = target_user) then
      raise exception 'Account not found' using errcode = 'P0002';
    end if;
    insert into public.wpcd_admins(user_id) values (target_user)
      on conflict (user_id) do nothing;
  else
    -- Proíbe auto-rebaixamento: sempre resta pelo menos o administrador executor.
    if target_user = caller then
      raise exception 'Cannot remove own admin role' using errcode = '23514';
    end if;
    delete from public.wpcd_admins a where a.user_id = target_user;
    if not found then
      raise exception 'Administrator not found' using errcode = 'P0002';
    end if;
  end if;
end;
$$;

revoke all on function public.wpcd_list_admins() from public, anon, authenticated;
revoke all on function public.wpcd_set_admin(uuid, boolean) from public, anon, authenticated;
grant execute on function public.wpcd_list_admins() to authenticated;
grant execute on function public.wpcd_set_admin(uuid, boolean) to authenticated;
commit;
