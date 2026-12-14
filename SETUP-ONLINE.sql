-- Run this entire script in Supabase: SQL Editor -> New query -> Run.
-- Row Level Security ensures each player can only read/write their own cloud save.

create table if not exists public.player_saves (
  user_id uuid primary key references auth.users(id) on delete cascade,
  game_state jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.player_saves enable row level security;
grant select, insert, update on public.player_saves to authenticated;

create policy "Players can read their own save"
  on public.player_saves for select to authenticated
  using (auth.uid() = user_id);
create policy "Players can create their own save"
  on public.player_saves for insert to authenticated
  with check (auth.uid() = user_id);
create policy "Players can update their own save"
  on public.player_saves for update to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

-- This table contains only public leaderboard fields, never email addresses or save data.
create table if not exists public.public_leaderboard (
  user_id uuid primary key references auth.users(id) on delete cascade,
  username text not null check (char_length(username) between 1 and 20),
  money bigint not null default 0 check (money >= 0),
  crew_power bigint not null default 0 check (crew_power >= 0),
  income bigint not null default 0 check (income >= 0),
  updated_at timestamptz not null default now()
);

alter table public.public_leaderboard enable row level security;
grant select on public.public_leaderboard to anon, authenticated;
grant insert, update on public.public_leaderboard to authenticated;

create policy "Anyone can view leaderboard"
  on public.public_leaderboard for select to anon, authenticated
  using (true);
create policy "Players can add their own leaderboard row"
  on public.public_leaderboard for insert to authenticated
  with check (auth.uid() = user_id);
create policy "Players can update their own leaderboard row"
  on public.public_leaderboard for update to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
