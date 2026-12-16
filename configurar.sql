-- Ejecutar una vez en SQL Editor. Sustituir el UUID por el del administrador creado en Authentication.
create table public.parking_requests (
 id uuid primary key default gen_random_uuid(), created_at timestamptz not null default now(),
 name text not null check (length(name) between 2 and 80),
 phone text not null check (length(phone) between 7 and 24),
 plate text not null check (plate ~ '^[A-Z0-9]{3,12}$'),
 type text not null check (type in ('Moto','Carro')),
 description text check (length(description)<=100), consent boolean not null check(consent),
 status text not null default 'pending' check(status in ('pending','approved','rejected'))
);
create unique index parking_pending_plate on public.parking_requests(plate) where status='pending';
alter table public.parking_requests enable row level security;
revoke all on public.parking_requests from anon, authenticated;
grant insert(name,phone,plate,type,description,consent) on public.parking_requests to anon;
grant select on public.parking_requests to authenticated;
grant update(status) on public.parking_requests to authenticated;
create policy public_submit on public.parking_requests for insert to anon with check(status='pending' and consent);
create policy admin_read on public.parking_requests for select to authenticated using(auth.uid() = '00000000-0000-0000-0000-000000000000'::uuid);
create policy admin_update on public.parking_requests for update to authenticated using(auth.uid() = '00000000-0000-0000-0000-000000000000'::uuid and status='pending') with check(auth.uid() = '00000000-0000-0000-0000-000000000000'::uuid and status in ('approved','rejected'));
