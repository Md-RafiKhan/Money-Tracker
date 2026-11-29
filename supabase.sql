-- Run once in Supabase > SQL Editor.
create table if not exists public.entries (
  id         uuid primary key default gen_random_uuid(),
  user_id    uuid not null default auth.uid() references auth.users(id) on delete cascade,
  kind       text not null check (kind in ('income','expense')),
  amount     numeric(12,2) not null check (amount > 0),
  item       text not null default '',
  date       date not null,
  created_at timestamptz not null default now()
);
create index if not exists entries_user_date on public.entries (user_id, date);

alter table public.entries enable row level security;

create policy "read own entries"   on public.entries for select using (auth.uid() = user_id);
create policy "insert own entries" on public.entries for insert with check (auth.uid() = user_id);
create policy "update own entries" on public.entries for update using (auth.uid() = user_id);
create policy "delete own entries" on public.entries for delete using (auth.uid() = user_id);

-- Lets signed-in users use the table (row-level security above still limits each person to their own rows).
grant usage on schema public to authenticated;
grant select, insert, update, delete on public.entries to authenticated;

-- Profile page (name, phone, shop, address, about, small photo)
create table if not exists public.profiles (
  user_id    uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  name       text not null default '',
  phone      text not null default '',
  work       text not null default '',
  address    text not null default '',
  about      text not null default '',
  avatar     text,
  updated_at timestamptz not null default now()
);
alter table public.profiles enable row level security;
create policy "read own profile"   on public.profiles for select using (auth.uid() = user_id);
create policy "insert own profile" on public.profiles for insert with check (auth.uid() = user_id);
create policy "update own profile" on public.profiles for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
grant select, insert, update on public.profiles to authenticated;

-- Wallet (money put aside from daily pocket money)
create table if not exists public.wallet_tx (
  id         uuid primary key default gen_random_uuid(),
  user_id    uuid not null default auth.uid() references auth.users(id) on delete cascade,
  kind       text not null check (kind in ('deposit','withdraw')),
  amount     numeric(12,2) not null check (amount > 0),
  item       text not null default '',
  date       date not null,
  created_at timestamptz not null default now()
);
create index if not exists wallet_tx_user_date on public.wallet_tx (user_id, date);
alter table public.wallet_tx enable row level security;
create policy "read own wallet"   on public.wallet_tx for select using (auth.uid() = user_id);
create policy "insert own wallet" on public.wallet_tx for insert with check (auth.uid() = user_id);
create policy "update own wallet" on public.wallet_tx for update using (auth.uid() = user_id);
create policy "delete own wallet" on public.wallet_tx for delete using (auth.uid() = user_id);
grant select, insert, update, delete on public.wallet_tx to authenticated;
notify pgrst, 'reload schema';
