alter table public.reservations add column if not exists kind text not null default '매장' check(kind in ('매장','포장'));
alter table public.reservations drop constraint if exists reservations_count_check;
alter table public.reservations add constraint reservations_count_check check(count>=0);
