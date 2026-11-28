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
