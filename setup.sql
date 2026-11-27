create table public.reservations (
 id text primary key, date date not null, time text not null, name text not null,
 phone text, count integer not null check(count>=0), meal text not null,
 kind text not null default '매장' check(kind in ('매장','포장')), seat text, menu text, note text, status text not null
);
alter table public.reservations enable row level security;
create table public.staff (user_id uuid primary key references auth.users(id) on delete cascade);
alter table public.staff enable row level security;
create policy "own staff membership" on public.staff for select to authenticated using (user_id=auth.uid());
create policy "staff only" on public.reservations for all to authenticated using (exists(select 1 from public.staff where user_id=auth.uid())) with check (exists(select 1 from public.staff where user_id=auth.uid()));
alter publication supabase_realtime add table public.reservations;
-- Add each approved employee UUID in SQL editor after creating their Auth account:
-- insert into public.staff(user_id) values ('EMPLOYEE_UUID');
