-- M3.5: weekly leagues, plus XP-forgery limits from a security review.
--
-- Leagues
--   Tiers 1..5 (Bronze, Silver, Gold, Sapphire, Ruby). A week runs Monday to
--   Sunday on India's date. Opening the league (get_my_league) puts you in a
--   group of up to 30 in your tier for this week. Your tier comes from last
--   week's group: top 7 (with XP) move up, the bottom 5 of a group of 10+ move
--   down, and missing a whole week moves you down one. Weekly XP is summed
--   from xp_events, so it can't be typed in. Internal (test) accounts never
--   join. No scheduler is needed: rollover happens on first open each week.
--
-- XP limits (security review of claim_activity_xp)
--   The app reports its own practice answers, mock answers and deck
--   completion, and the answer key is readable (practice needs it), so a
--   modified app can claim these. Until answers are marked on the server
--   (planned for M5), this bounds the damage:
--   * at most 150 XP a day in total from practice, decks, forum and mocks;
--   * created_at on answers, tests and test answers is set by the server, and
--     practice answers must span at least 20 s, a mock at least 20 s per
--     answered question;
--   * focus: the completion bonus needs 90% of the plan (and 5+ minutes), and
--     "distractions resisted" pays only from 5 minutes.

-- ------------------------------------------------- server-set timestamps
revoke insert, update on public.user_attempts from anon, authenticated;
grant insert (user_id, question_id, session_id, is_correct, time_taken_seconds, mistake_category)
  on public.user_attempts to authenticated;

revoke insert, update on public.tests from anon, authenticated;
grant insert (user_id, title, total_questions, score, time_taken_seconds) on public.tests to authenticated;
grant update (score, time_taken_seconds, updated_at) on public.tests to authenticated;

revoke insert, update on public.test_attempts from anon, authenticated;
grant insert (test_id, question_id, topic_id, selected_option, is_correct, time_taken_seconds, attempt_order)
  on public.test_attempts to authenticated;

-- ---------------------------------------------- claim_activity_xp (v2)
create or replace function public.claim_activity_xp(p_kind text, p_ref uuid)
returns int
language plpgsql
security definer
set search_path = public
as $$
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

  -- All self-reported activity together: at most 150 XP a day.
  select coalesce(sum(amount), 0) into v_activity_today from xp_events
  where user_id = v_user and source ~ '^(practice|deck|post|comment|mock):'
    and (created_at at time zone 'Asia/Kolkata')::date = _today();
  if v_activity_today >= 150 then return 0; end if;

  if p_kind = 'practice' then
    if v_today_count >= 5 or exists (
      select 1 from xp_events where user_id = v_user and source = v_source
        and (created_at at time zone 'Asia/Kolkata')::date = _today()
    ) then return 0; end if;
    select count(*), count(*) filter (where a.is_correct), max(a.created_at) - min(a.created_at)
    into v_answers, v_correct, v_span
    from user_attempts a join questions q on q.id = a.question_id
    where a.user_id = v_user and q.topic_id = p_ref and a.created_at > now() - interval '1 hour';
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
    select count(distinct ta.question_id), count(distinct ta.question_id) filter (where ta.selected_option = q.correct_option)
    into v_answers, v_correct
    from test_attempts ta join questions q on q.id = ta.question_id
    where ta.test_id = p_ref;
    if now() - v_test_created < make_interval(secs => 20 * v_answers) then return 0; end if;
    v_xp := least(v_correct, 100);

  else
    raise exception 'Unknown activity';
  end if;

  v_xp := least(v_xp, 150 - v_activity_today);
  if v_xp > 0 then
    perform grant_xp(v_user, v_xp, v_source);
  end if;
  return v_xp;
end;
$$;
revoke all on function public.claim_activity_xp(text, uuid) from public, anon;
grant execute on function public.claim_activity_xp(text, uuid) to authenticated;

-- ------------------------------------ focus: no bonus for instant sessions
create or replace function public.complete_focus_session(
  p_session_id uuid,
  p_actual_duration_seconds integer,
  p_completed boolean,
  p_interrupted boolean,
  p_distraction_attempts integer,
  p_distractions_resisted integer,
  p_exit_reason text default null::text
)
returns jsonb
language plpgsql
security definer
set search_path = public
as $function$
declare
    v_user_id uuid;
    v_planned_minutes int;
    v_start timestamptz;
    v_ended timestamptz;
    v_duration int;
    v_attempts int;
    v_resisted int;
    v_base_xp int;
    v_distraction_xp int;
    v_completion_bonus int;
    v_total_xp int;
    v_paid_today int;
    v_focus_score int;
    v_today date := _today();
    v_prev_streak int;
    v_prev_date date;
begin
    select user_id, least(planned_duration_minutes, 180), start_time, end_time
    into v_user_id, v_planned_minutes, v_start, v_ended
    from focus_sessions
    where id = p_session_id and user_id = auth.uid()
    for update;

    if v_user_id is null then
        raise exception 'Session not found or unauthorized';
    end if;
    if v_ended is not null or exists (
        select 1 from xp_events where user_id = v_user_id and source = 'focus:' || p_session_id::text
    ) then
        raise exception 'Session already completed';
    end if;

    v_duration := greatest(0, least(
        p_actual_duration_seconds,
        coalesce(extract(epoch from now() - v_start)::int, 0),
        coalesce(v_planned_minutes, 0) * 60
    ));
    v_attempts := greatest(0, least(p_distraction_attempts, 50));
    v_resisted := greatest(0, least(p_distractions_resisted, v_attempts));

    v_base_xp := (v_duration / 60) * 2;
    -- Bonuses only for real sessions: resisted distractions from 5 minutes,
    -- the completion bonus at 90% of the plan (and at least 5 minutes).
    v_distraction_xp := case when v_duration >= 300 then least(v_resisted, 10) * 3 else 0 end;
    v_completion_bonus := case
        when p_completed and not p_interrupted
             and v_duration >= greatest(300, (0.9 * coalesce(v_planned_minutes, 0) * 60)::int)
        then 10 else 0 end;
    v_total_xp := v_base_xp + v_distraction_xp + v_completion_bonus;

    select coalesce(sum(amount), 0) into v_paid_today from xp_events
    where user_id = v_user_id and source like 'focus:%'
      and (created_at at time zone 'Asia/Kolkata')::date = v_today;
    v_total_xp := greatest(0, least(v_total_xp, 300 - v_paid_today));

    v_focus_score := 0;
    if v_planned_minutes > 0 then
        v_focus_score := v_focus_score + least(40, (v_duration::float / (v_planned_minutes * 60) * 40)::int);
    end if;
    if p_completed and not p_interrupted then
        v_focus_score := v_focus_score + 20;
    elsif p_completed then
        v_focus_score := v_focus_score + 10;
    end if;
    if v_attempts > 0 then
        v_focus_score := v_focus_score + (v_resisted::float / v_attempts * 20)::int;
    else
        v_focus_score := v_focus_score + 20;
    end if;
    v_focus_score := v_focus_score + least(20, (v_duration / 180)::int);
    v_focus_score := least(100, v_focus_score);

    update focus_sessions
    set end_time = now(),
        actual_duration_seconds = v_duration,
        completed = p_completed,
        interrupted = p_interrupted,
        distraction_attempts = v_attempts,
        distractions_resisted = v_resisted,
        focus_score = v_focus_score,
        xp_earned = v_total_xp,
        exit_reason = p_exit_reason
    where id = p_session_id;

    insert into focus_events (session_id, event_type, metadata)
    values (p_session_id,
            case when p_completed then 'SESSION_COMPLETED' else 'SESSION_ENDED_EARLY' end,
            jsonb_build_object(
                'actual_duration', v_duration,
                'xp_earned', v_total_xp,
                'focus_score', v_focus_score,
                'exit_reason', p_exit_reason
            ));

    insert into xp_events (user_id, amount, source) values (v_user_id, 0, 'focus:' || p_session_id::text);
    perform grant_xp(v_user_id, v_total_xp, 'focus:' || p_session_id::text);

    select focus_streak, stat_date
    into v_prev_streak, v_prev_date
    from focus_daily_stats
    where user_id = v_user_id
    order by stat_date desc
    limit 1;

    insert into focus_daily_stats (
        user_id, stat_date, total_focus_seconds, sessions_completed,
        sessions_attempted, total_distractions, total_resisted,
        longest_session_seconds, focus_streak
    )
    values (
        v_user_id, v_today, v_duration,
        case when p_completed then 1 else 0 end,
        1, v_attempts, v_resisted,
        v_duration,
        case
            when v_prev_date = v_today then coalesce(v_prev_streak, 1)
            when v_prev_date = v_today - interval '1 day' then coalesce(v_prev_streak, 0) + 1
            else 1
        end
    )
    on conflict (user_id, stat_date) do update set
        total_focus_seconds = focus_daily_stats.total_focus_seconds + v_duration,
        sessions_completed = focus_daily_stats.sessions_completed + (case when p_completed then 1 else 0 end),
        sessions_attempted = focus_daily_stats.sessions_attempted + 1,
        total_distractions = focus_daily_stats.total_distractions + v_attempts,
        total_resisted = focus_daily_stats.total_resisted + v_resisted,
        longest_session_seconds = greatest(focus_daily_stats.longest_session_seconds, v_duration),
        updated_at = now();

    perform _count_day(v_user_id);

    return jsonb_build_object(
        'xp_earned', v_total_xp,
        'focus_score', v_focus_score,
        'base_xp', v_base_xp,
        'distraction_xp', v_distraction_xp,
        'completion_bonus', v_completion_bonus
    );
end;
$function$;

-- --------------------------------------------------------------- leagues
create table if not exists public.league_groups (
  id uuid primary key default gen_random_uuid(),
  week_start date not null,
  tier int not null check (tier between 1 and 5),
  created_at timestamptz not null default now()
);
create index if not exists league_groups_week_tier_idx on public.league_groups (week_start, tier);

create table if not exists public.league_members (
  user_id uuid not null references public.profiles(id) on delete cascade,
  week_start date not null,
  tier int not null check (tier between 1 and 5),
  group_id uuid not null references public.league_groups(id) on delete cascade,
  joined_at timestamptz not null default now(),
  primary key (user_id, week_start)
);
create index if not exists league_members_group_idx on public.league_members (group_id);

-- Read only through get_my_league().
alter table public.league_groups enable row level security;
alter table public.league_members enable row level security;
revoke all on public.league_groups, public.league_members from anon, authenticated;

create or replace function public._weekly_xp(p_user uuid, p_week_start date)
returns int language sql stable security definer set search_path = public
as $$
  select coalesce(sum(amount), 0)::int from xp_events
  where user_id = p_user and amount > 0
    and (created_at at time zone 'Asia/Kolkata')::date between p_week_start and p_week_start + 6
$$;
revoke all on function public._weekly_xp(uuid, date) from public, anon, authenticated;

create or replace function public.get_my_league()
returns table (
  rank int, name text, weekly_xp int, is_me boolean,
  tier int, tier_name text, week_ends timestamptz, group_size int
)
language plpgsql
security definer
set search_path = public
as $$
declare
  v_user uuid := auth.uid();
  v_week date := date_trunc('week', _today())::date;
  v_member league_members%rowtype;
  v_prev league_members%rowtype;
  v_tier int := 1;
  v_rank int;
  v_size int;
  v_prev_xp int;
  v_group uuid;
begin
  if v_user is null then raise exception 'Not signed in'; end if;
  if exists (select 1 from profiles where id = v_user and is_internal) then return; end if;

  perform pg_advisory_xact_lock(hashtextextended('league_join:' || v_user::text, 0));
  select * into v_member from league_members lm where lm.user_id = v_user and lm.week_start = v_week;

  if not found then
    -- This week's tier from last week's result.
    select * into v_prev from league_members lm
    where lm.user_id = v_user and lm.week_start < v_week
    order by lm.week_start desc limit 1;
    if found then
      v_tier := v_prev.tier;
      if v_prev.week_start = v_week - 7 then
        select r.rk, r.n, r.xp into v_rank, v_size, v_prev_xp from (
          select lm.user_id, _weekly_xp(lm.user_id, v_prev.week_start) xp,
                 rank() over (order by _weekly_xp(lm.user_id, v_prev.week_start) desc) rk,
                 count(*) over () n
          from league_members lm where lm.group_id = v_prev.group_id
        ) r where r.user_id = v_user;
        if v_prev_xp > 0 and v_rank <= 7 and v_size > 1 then
          v_tier := least(5, v_tier + 1);
        elsif v_size >= 10 and v_rank > v_size - 5 then
          v_tier := greatest(1, v_tier - 1);
        end if;
      else
        v_tier := greatest(1, v_tier - 1); -- missed at least a whole week
      end if;
    end if;

    -- A group of this tier with room, or a new one.
    perform pg_advisory_xact_lock(hashtextextended('league_group:' || v_week::text || ':' || v_tier::text, 0));
    select g.id into v_group from league_groups g
    where g.week_start = v_week and g.tier = v_tier
      and (select count(*) from league_members x where x.group_id = g.id) < 30
    order by g.created_at limit 1;
    if v_group is null then
      insert into league_groups (week_start, tier) values (v_week, v_tier) returning id into v_group;
    end if;
    insert into league_members (user_id, week_start, tier, group_id) values (v_user, v_week, v_tier, v_group);
    select * into v_member from league_members lm where lm.user_id = v_user and lm.week_start = v_week;
  end if;

  return query
    with g as (
      select lm.user_id, coalesce(p.full_name, 'Learner') as nm, _weekly_xp(lm.user_id, v_week) as xp
      from league_members lm join profiles p on p.id = lm.user_id
      where lm.group_id = v_member.group_id
    )
    select (row_number() over (order by g.xp desc, g.nm))::int,
           g.nm, g.xp, g.user_id = v_user,
           v_member.tier,
           (array['Bronze','Silver','Gold','Sapphire','Ruby'])[v_member.tier],
           ((v_week + 7)::timestamp at time zone 'Asia/Kolkata'),
           (count(*) over ())::int
    from g
    order by 1;
end;
$$;
revoke all on function public.get_my_league() from public, anon;
grant execute on function public.get_my_league() to authenticated;
