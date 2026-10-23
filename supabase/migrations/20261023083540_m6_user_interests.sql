-- M6.6c: the reader's interests (asked by a card in the feed, editable
-- from Me). Broad or specific interests from public.interests; they weight
-- which new topics For you starts. A plain preference with nothing to game,
-- so each user reads and writes only their own rows directly.

create table if not exists public.user_interests (
  user_id uuid not null references public.profiles(id) on delete cascade default auth.uid(),
  interest_id text not null references public.interests(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (user_id, interest_id)
);
alter table public.user_interests enable row level security;
create policy "Users can view own interests" on public.user_interests for select using (auth.uid() = user_id);
create policy "Users can add own interests" on public.user_interests for insert with check (auth.uid() = user_id);
create policy "Users can remove own interests" on public.user_interests for delete using (auth.uid() = user_id);
grant select, insert, delete on public.user_interests to authenticated;
revoke all on public.user_interests from anon;
