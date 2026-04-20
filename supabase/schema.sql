create extension if not exists "uuid-ossp";

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  role text not null check (role in ('client', 'provider')),
  full_name text,
  created_at timestamptz not null default now()
);

create table if not exists public.requests (
  id uuid primary key default uuid_generate_v4(),
  client_id uuid not null references public.profiles(id) on delete cascade,
  title text not null,
  description text not null,
  category text not null,
  budget numeric(10,2),
  city text,
  preferred_date timestamptz,
  status text not null default 'open' check (status in ('open', 'assigned', 'done', 'cancelled')),
  created_at timestamptz not null default now()
);

create table if not exists public.offers (
  id uuid primary key default uuid_generate_v4(),
  request_id uuid not null references public.requests(id) on delete cascade,
  provider_id uuid not null references public.profiles(id) on delete cascade,
  price numeric(10,2) not null,
  message text,
  status text not null default 'pending' check (status in ('pending', 'accepted', 'rejected')),
  created_at timestamptz not null default now(),
  unique(request_id, provider_id)
);

alter table public.profiles enable row level security;
alter table public.requests enable row level security;
alter table public.offers enable row level security;

create policy "profiles: owner can read/write own profile"
on public.profiles
for all
using (auth.uid() = id)
with check (auth.uid() = id);

create policy "requests: authenticated can read open requests"
on public.requests
for select
using (auth.role() = 'authenticated');

create policy "requests: client can insert own requests"
on public.requests
for insert
with check (auth.uid() = client_id);

create policy "requests: client can update own requests"
on public.requests
for update
using (auth.uid() = client_id)
with check (auth.uid() = client_id);

create policy "offers: authenticated can read offers"
on public.offers
for select
using (auth.role() = 'authenticated');

create policy "offers: provider inserts own offers"
on public.offers
for insert
with check (auth.uid() = provider_id);

create policy "offers: provider updates own offers"
on public.offers
for update
using (auth.uid() = provider_id)
with check (auth.uid() = provider_id);
