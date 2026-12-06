-- Run in the Marketplace project's SQL Editor:
-- https://supabase.com/dashboard/project/pldiqnwtwpaybjqtbinf/sql/new
begin;

create table if not exists public.health_check (
  ok boolean primary key check (ok)
);
insert into public.health_check (ok) values (true) on conflict (ok) do nothing;

alter table public.health_check enable row level security;
revoke all on table public.health_check from public, anon, authenticated;
grant select on table public.health_check to anon;

drop policy if exists "Read health check" on public.health_check;
create policy "Read health check"
on public.health_check for select to anon using (true);

commit;
