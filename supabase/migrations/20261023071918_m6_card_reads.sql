-- M6.6a: cards read in the feed.
--
-- The app reports cards that stayed on screen for about 2 seconds (the
-- "seen" rule), in batches. The server:
--   * keeps one row per user and card (first and last read, read count),
--   * pays +2 XP for a card's first read only, inside the shared 150 XP/day
--     cap on self-reported activity (card XP now counts towards it too),
--   * pays nothing for a batch when more than 30 new cards were read in the
--     last minute (flicking, or a modified app),
--   * counts the day for the streak once 2 cards were read that day.

create table if not exists public.card_reads (
  user_id uuid not null references public.profiles(id) on delete cascade,
  card_id uuid not null references public.knowledge_capsules(id) on delete cascade,
  first_read_at timestamptz not null default now(),
  last_read_at timestamptz not null default now(),
  reads int not null default 1 check (reads >= 1),
  primary key (user_id, card_id)
);
create index if not exists card_reads_user_last_idx on public.card_reads (user_id, last_read_at desc);
create index if not exists card_reads_card_idx on public.card_reads (card_id);
alter table public.card_reads enable row level security;
create policy "Users can view own card reads" on public.card_reads for select using (auth.uid() = user_id);
-- No insert/update/delete policies: rows are written only by record_card_reads.

create or replace function public.record_card_reads(p_card_ids uuid[])
returns table (xp int, streak int, max_streak int, freezes int, active_today boolean,
               freeze_used_yesterday boolean, total_xp int)
language plpgsql security definer set search_path = public
as $$
declare
  v_user uuid := auth.uid();
  v_ids uuid[];
  v_new int;
  v_recent int;
  v_activity_today int;
  v_read_today int;
  v_xp int := 0;
begin
  if v_user is null then raise exception 'Not signed in'; end if;
  perform pg_advisory_xact_lock(hashtextextended('activity_xp:' || v_user::text, 0));

  -- Real cards only, each once, at most 50 a batch.
  select coalesce(array_agg(k.id), '{}') into v_ids
  from (select distinct unnest(p_card_ids) as id limit 50) x
  join knowledge_capsules k on k.id = x.id;

  with up as (
    insert into card_reads as r (user_id, card_id)
    select v_user, unnest(v_ids)
    on conflict (user_id, card_id) do update
      set last_read_at = now(), reads = r.reads + 1
    returning (xmax = 0) as inserted
  )
  select count(*) filter (where inserted) into v_new from up;

  -- XP for first reads, unless cards are arriving faster than anyone reads.
  select count(*) into v_recent from card_reads
  where user_id = v_user and first_read_at > now() - interval '60 seconds';
  if v_new > 0 and v_recent <= 30 then
    select coalesce(sum(amount), 0) into v_activity_today from xp_events
    where user_id = v_user and source ~ '^(practice|deck|post|comment|mock|dash|card):'
      and (created_at at time zone 'Asia/Kolkata')::date = _today();
    v_xp := greatest(0, least(2 * v_new, 150 - v_activity_today));
    if v_xp > 0 then
      perform grant_xp(v_user, v_xp, 'card:' || v_new || ' new');
    end if;
  end if;

  -- Two cards read today count the day for the streak.
  select count(*) into v_read_today from card_reads
  where user_id = v_user and (last_read_at at time zone 'Asia/Kolkata')::date = _today();
  if v_read_today >= 2 then
    perform _count_day(v_user);
  end if;

  return query select v_xp, s.* from _streak_state(v_user) s;
end;
$$;
revoke all on function public.record_card_reads(uuid[]) from public, anon;
grant execute on function public.record_card_reads(uuid[]) to authenticated;

-- Card XP shares the 150 XP/day cap: the same function as before (live
-- definition), with "card" added to the cap's sources.
create or replace function public.claim_activity_xp(p_kind text, p_ref uuid)
returns integer
language plpgsql
security definer
set search_path to 'public'
as $function$
declare
  v_user uuid := auth.uid();
  v_source text := p_kind || ':' || p_ref::text;
  v_today_count int;
  v_activity_today int;
  v_answers int;
  v_correct int;
  v_span interval;
  v_test_created timestamptz;
  v_xp int := 0;
begin
  if v_user is null then raise exception 'Not signed in'; end if;
  perform pg_advisory_xact_lock(hashtextextended('activity_xp:' || v_user::text, 0));

  select count(*) into v_today_count from xp_events
  where user_id = v_user and source like p_kind || ':%'
    and (created_at at time zone 'Asia/Kolkata')::date = _today();

  select coalesce(sum(amount), 0) into v_activity_today from xp_events
  where user_id = v_user and source ~ '^(practice|deck|post|comment|mock|dash|card):'
    and (created_at at time zone 'Asia/Kolkata')::date = _today();
  if v_activity_today >= 150 then return 0; end if;

  if p_kind = 'practice' then
    if v_today_count >= 5 or exists (
      select 1 from xp_events where user_id = v_user and source = v_source
        and (created_at at time zone 'Asia/Kolkata')::date = _today()
    ) then return 0; end if;
    with firsts as (
      select distinct on (a.question_id) a.is_correct, a.created_at
      from user_attempts a join questions q on q.id = a.question_id
      where a.user_id = v_user and q.topic_id = p_ref and a.created_at > now() - interval '1 hour'
      order by a.question_id, a.created_at
    )
    select count(*), count(*) filter (where is_correct), max(created_at) - min(created_at)
    into v_answers, v_correct, v_span from firsts;
    if v_answers < 5 or v_span < interval '20 seconds' then return 0; end if;
    v_xp := 20 + round(20.0 * v_correct / v_answers)::int;

  elsif p_kind = 'deck' then
    if v_today_count >= 5 or exists (select 1 from xp_events where user_id = v_user and source = v_source) then return 0; end if;
    if not exists (select 1 from knowledge_capsules where topic_id = p_ref) then return 0; end if;
    v_xp := 30;

  elsif p_kind = 'post' then
    if v_today_count >= 5 or exists (select 1 from xp_events where user_id = v_user and source = v_source) then return 0; end if;
    if not exists (select 1 from forum_posts where id = p_ref and user_id = v_user and created_at > now() - interval '10 minutes') then return 0; end if;
    v_xp := 10;

  elsif p_kind = 'comment' then
    if v_today_count >= 10 or exists (select 1 from xp_events where user_id = v_user and source = v_source) then return 0; end if;
    if not exists (select 1 from forum_comments where id = p_ref and user_id = v_user and created_at > now() - interval '10 minutes') then return 0; end if;
    v_xp := 5;

  elsif p_kind = 'mock' then
    if v_today_count >= 3 or exists (select 1 from xp_events where user_id = v_user and source = v_source) then return 0; end if;
    select created_at into v_test_created from tests where id = p_ref and user_id = v_user;
    if v_test_created is null then return 0; end if;
    select count(*) filter (where selected_option is not null), count(*) filter (where is_correct)
    into v_answers, v_correct
    from test_attempts where test_id = p_ref;
    if now() - v_test_created < make_interval(secs => 20 * v_answers) then return 0; end if;
    v_xp := least(v_correct, 100);

  elsif p_kind = 'dash' then
    if v_today_count >= 1 then return 0; end if;
    v_xp := 10;

  else
    raise exception 'Unknown activity';
  end if;

  v_xp := least(v_xp, 150 - v_activity_today);
  if v_xp > 0 then
    perform grant_xp(v_user, v_xp, v_source);
  end if;
  return v_xp;
end;
$function$;
