create table public.romance_admins (email text primary key);
alter table public.romance_admins enable row level security;
create function public.is_romance_admin() returns boolean language sql stable security definer set search_path=public as $$
 select exists(select 1 from public.romance_admins where lower(email)=lower(auth.jwt()->>'email'));
$$;
revoke all on function public.is_romance_admin() from public, anon;
grant execute on function public.is_romance_admin() to authenticated;
create table public.romance_responses (
 id uuid primary key default gen_random_uuid(), owner uuid not null unique references auth.users(id),
 answers jsonb not null default '{}', comments jsonb not null default '{}', general_comment text not null default '', updated_at timestamptz not null default now()
);
alter table public.romance_responses enable row level security;
create policy "own responses" on public.romance_responses for all to authenticated using (owner=auth.uid()) with check (owner=auth.uid());
create policy "admin read" on public.romance_responses for select to authenticated using (public.is_romance_admin());
grant select,insert,update on public.romance_responses to authenticated;
-- Remplacer l'adresse avant exécution.
insert into public.romance_admins values ('VOTRE_EMAIL@example.com');