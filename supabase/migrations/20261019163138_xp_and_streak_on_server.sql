-- M3.1: XP and streaks are decided by the server only.
--
-- Before this, any signed-in user could:
--   * update their own profiles.total_xp / streak_count directly (RLS allowed
--     updating your own row, all columns),
--   * write their own user_streaks row,
--   * call award_xp(any amount) and increment_streak(any user id),
--   * report any focus-session length (XP is 2 per minute) and finish the
--     same session repeatedly.
-- Now XP only changes through grant_xp() (logged in xp_events, which also
-- feeds weekly leagues), the streak only through the functions below, and
-- the app can write just the profile columns it legitimately edits.
--
-- "Today" is the date in India (Asia/Kolkata), where the students are; the
-- old code used the server's UTC date, so studying after midnight IST up to
-- 5:30 AM counted for the previous day.

-- ---------------------------------------------------------------- helpers
create or replace function public._today()
returns date language sql stable
as $$ select (now() at time zone 'Asia/Kolkata')::date $$;

-- ------------------------------------------------------- internal accounts
alter table public.profiles add column if not exists is_internal boolean not null default false;
update public.profiles set is_internal = true
where id in ('88888888-8888-8888-8888-888888888888', '9a15f181-722c-4b3e-b50d-66ec76fcfa3a');

-- ------------------------------------------------------------------ XP log
create table if not exists public.xp_events (
  id bigserial primary key,
  user_id uuid not null references public.profiles(id) on delete cascade,
  amount int not null,
  source text not null,
  created_at timestamptz not null default now()
);
create index if not exists xp_events_user_time_idx on public.xp_events (user_id, created_at);
alter table public.xp_events enable row level security;
create policy "Users can view own xp events" on public.xp_events for select using (auth.uid() = user_id);

create or replace function public.grant_xp(p_user uuid, p_amount int, p_source text)
returns void language plpgsql security definer set search_path = public
as $$
begin
  if p_amount = 0 then return; end if;
  update profiles set total_xp = greatest(0, total_xp + p_amount) where id = p_user;
  insert into xp_events (user_id, amount, source) values (p_user, p_amount, p_source);
end;
$$;
revoke all on function public.grant_xp(uuid, int, text) from public, anon, authenticated;

-- ----------------------------------------------------------------- streak
alter table public.user_streaks add column if not exists freezes int not null default 0;
alter table public.user_streaks add column if not exists freeze_used_on date;
alter table public.user_streaks drop constraint if exists user_streaks_freezes_check;
alter table public.user_streaks add constraint user_streaks_freezes_check check (freezes between 0 and 2);

-- Missed days since the last active day are covered by freezes (one per day)
-- if there are enough; otherwise the streak ends.
create or replace function public._settle_streak(p_user uuid)
returns void language plpgsql security definer set search_path = public
as $$
declare
  s user_streaks%rowtype;
  v_missed int;
begin
  select * into s from user_streaks where user_id = p_user for update;
  if not found or s.last_active_date is null or s.current_streak = 0 then return; end if;
  v_missed := _today() - s.last_active_date - 1;
  if v_missed <= 0 then return; end if;
  if s.freezes >= v_missed then
    update user_streaks
    set freezes = freezes - v_missed, last_active_date = _today() - 1, freeze_used_on = _today() - 1
    where user_id = p_user;
  else
    update user_streaks set current_streak = 0 where user_id = p_user;
    update profiles set streak_count = 0 where id = p_user;
  end if;
end;
$$;

-- Count today as a study day (idempotent within a day).
create or replace function public._count_day(p_user uuid)
returns void language plpgsql security definer set search_path = public
as $$
declare
  s user_streaks%rowtype;
  v_streak int;
begin
  perform _settle_streak(p_user);
  select * into s from user_streaks where user_id = p_user for update;
  if not found then
    insert into user_streaks (user_id, current_streak, max_streak, last_active_date)
    values (p_user, 1, 1, _today());
    v_streak := 1;
  elsif s.last_active_date = _today() then
    return;
  else
    v_streak := case when s.last_active_date = _today() - 1 then s.current_streak + 1 else 1 end;
    update user_streaks
    set current_streak = v_streak, max_streak = greatest(max_streak, v_streak), last_active_date = _today()
    where user_id = p_user;
  end if;
  update profiles set streak_count = v_streak where id = p_user;
end;
$$;

-- Kept for existing internal callers (complete_lesson, focus); no longer
-- callable from the app because it accepted any user id.
create or replace function public.increment_streak(p_user_id uuid)
returns void language plpgsql security definer set search_path = public
as $$ begin perform _count_day(p_user_id); end; $$;

revoke all on function public._settle_streak(uuid) from public, anon, authenticated;
revoke all on function public._count_day(uuid) from public, anon, authenticated;
revoke all on function public.increment_streak(uuid) from public, anon, authenticated;
revoke all on function public.award_xp(integer) from public, anon, authenticated;

-- What the app shows: the streak after settling missed days.
create or replace function public._streak_state(p_user uuid)
returns table (streak int, max_streak int, freezes int, active_today boolean, freeze_used_yesterday boolean, total_xp int)
language sql security definer set search_path = public stable
as $$
  select coalesce(s.current_streak, 0), coalesce(s.max_streak, 0), coalesce(s.freezes, 0),
         coalesce(s.last_active_date = _today(), false),
         coalesce(s.freeze_used_on = _today() - 1, false),
         p.total_xp
  from profiles p left join user_streaks s on s.user_id = p.id
  where p.id = p_user
$$;
revoke all on function public._streak_state(uuid) from public, anon, authenticated;

-- ------------------------------------------------------------ public RPCs
create or replace function public.sync_streak()
returns table (streak int, max_streak int, freezes int, active_today boolean, freeze_used_yesterday boolean, total_xp int)
language plpgsql security definer set search_path = public
as $$
begin
  if auth.uid() is null then raise exception 'Not signed in'; end if;
  perform _settle_streak(auth.uid());
  return query select * from _streak_state(auth.uid());
end;
$$;

create or replace function public.count_study_day()
returns table (streak int, max_streak int, freezes int, active_today boolean, freeze_used_yesterday boolean, total_xp int)
language plpgsql security definer set search_path = public
as $$
begin
  if auth.uid() is null then raise exception 'Not signed in'; end if;
  perform _count_day(auth.uid());
  return query select * from _streak_state(auth.uid());
end;
$$;

create or replace function public.buy_streak_freeze()
returns table (streak int, max_streak int, freezes int, active_today boolean, freeze_used_yesterday boolean, total_xp int)
language plpgsql security definer set search_path = public
as $$
declare
  v_user uuid := auth.uid();
  v_owned int;
  v_xp int;
begin
  if v_user is null then raise exception 'Not signed in'; end if;
  insert into user_streaks (user_id, current_streak, max_streak) values (v_user, 0, 0)
  on conflict (user_id) do nothing;
  select s.freezes into v_owned from user_streaks s where s.user_id = v_user for update;
  select p.total_xp into v_xp from profiles p where p.id = v_user for update;
  if v_owned >= 2 then raise exception 'You already have 2 streak freezes'; end if;
  if v_xp < 200 then raise exception 'A streak freeze costs 200 XP'; end if;
  perform grant_xp(v_user, -200, 'streak_freeze');
  update user_streaks s set freezes = s.freezes + 1 where s.user_id = v_user;
  return query select * from _streak_state(v_user);
end;
$$;

-- 5 XP for the first app open of the day.
create or replace function public.claim_daily_bonus()
returns int language plpgsql security definer set search_path = public
as $$
declare v_user uuid := auth.uid();
begin
  if v_user is null then raise exception 'Not signed in'; end if;
  perform pg_advisory_xact_lock(hashtextextended('daily_bonus:' || v_user::text, 0));
  if exists (
    select 1 from xp_events
    where user_id = v_user and source = 'daily_open'
      and (created_at at time zone 'Asia/Kolkata')::date = _today()
  ) then
    return 0;
  end if;
  perform grant_xp(v_user, 5, 'daily_open');
  return 5;
end;
$$;

revoke all on function public.sync_streak() from public, anon;
revoke all on function public.count_study_day() from public, anon;
revoke all on function public.buy_streak_freeze() from public, anon;
revoke all on function public.claim_daily_bonus() from public, anon;
grant execute on function public.sync_streak() to authenticated;
grant execute on function public.count_study_day() to authenticated;
grant execute on function public.buy_streak_freeze() to authenticated;
grant execute on function public.claim_daily_bonus() to authenticated;

-- -------------------------------------------- the app can't write XP/streak
revoke insert, update on public.profiles from anon, authenticated;
grant insert (id, target_exam, study_hours_daily, onboarding_completed, full_name, exam_date, subject_velocity)
  on public.profiles to authenticated;
grant update (target_exam, study_hours_daily, onboarding_completed, full_name, exam_date, subject_velocity)
  on public.profiles to authenticated;

drop policy if exists "Users can insert/update own streak stats" on public.user_streaks;
revoke insert, update, delete on public.user_streaks from anon, authenticated;

-- ----------------------------------------------------- complete_lesson v4
-- Same rules as before; XP goes through grant_xp and the streak is returned.
drop function if exists public.complete_lesson(uuid, int, int, int);
create function public.complete_lesson(
  p_topic_id uuid,
  p_lesson_index int,
  p_correct int,
  p_attempts int
)
returns table (xp_awarded int, stars int, first_time boolean, streak int)
language plpgsql
security definer
set search_path = public
as $$
declare
  v_user uuid := auth.uid();
  v_cards int;
  v_lessons int;
  v_lesson_cards int;
  v_accuracy numeric;
  v_stars int;
  v_prev public.lesson_progress%rowtype;
  v_xp int;
begin
  if v_user is null then
    raise exception 'Not signed in';
  end if;
  if p_attempts <= 0 or p_correct < 0 or p_correct > p_attempts or p_lesson_index < 0 then
    raise exception 'Invalid lesson result';
  end if;

  select count(*) into v_cards from knowledge_capsules where topic_id = p_topic_id;
  if v_cards = 0 then
    raise exception 'Unknown lesson';
  end if;
  v_lessons := greatest(1, round(v_cards / 5.0)::int);
  if p_lesson_index >= v_lessons then
    raise exception 'Unknown lesson';
  end if;
  v_lesson_cards := ceil(v_cards::numeric / v_lessons)::int;
  if p_attempts > 2 * v_lesson_cards + 2 then
    raise exception 'Invalid lesson result';
  end if;

  perform pg_advisory_xact_lock(hashtextextended(v_user::text || ':' || p_topic_id::text || ':' || p_lesson_index::text, 0));

  v_accuracy := round(p_correct::numeric / p_attempts, 3);
  v_stars := case when v_accuracy >= 0.95 then 3 when v_accuracy >= 0.75 then 2 else 1 end;

  select * into v_prev from lesson_progress lp
  where lp.user_id = v_user and lp.topic_id = p_topic_id and lp.lesson_index = p_lesson_index;

  v_xp := case
    when v_prev.user_id is null then 10 + round(5 * v_accuracy)::int
    when (v_prev.last_completed_at at time zone 'Asia/Kolkata')::date < _today() then 3
    else 0
  end;

  insert into lesson_progress as lp
    (user_id, topic_id, lesson_index, stars, best_accuracy, times_completed, xp_earned,
     first_completed_at, last_completed_at)
  values
    (v_user, p_topic_id, p_lesson_index, v_stars, v_accuracy, 1, v_xp, now(), now())
  on conflict (user_id, topic_id, lesson_index) do update set
    stars = greatest(lp.stars, excluded.stars),
    best_accuracy = greatest(lp.best_accuracy, excluded.best_accuracy),
    times_completed = lp.times_completed + 1,
    xp_earned = lp.xp_earned + excluded.xp_earned,
    last_completed_at = now();

  perform grant_xp(v_user, v_xp, 'lesson');
  perform _count_day(v_user);

  return query
    select v_xp, v_stars, v_prev.user_id is null,
           (select s.current_streak from user_streaks s where s.user_id = v_user);
end;
$$;
revoke all on function public.complete_lesson(uuid, int, int, int) from public, anon;
grant execute on function public.complete_lesson(uuid, int, int, int) to authenticated;

-- ------------------------------------------------ complete_focus_session
-- XP from a focus session is now bounded by real elapsed time and paid once.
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
    v_focus_score int;
    v_today date := _today();
    v_prev_streak int;
    v_prev_date date;
begin
    select user_id, planned_duration_minutes, start_time, end_time
    into v_user_id, v_planned_minutes, v_start, v_ended
    from focus_sessions
    where id = p_session_id and user_id = auth.uid()
    for update;

    if v_user_id is null then
        raise exception 'Session not found or unauthorized';
    end if;
    if v_ended is not null then
        raise exception 'Session already completed';
    end if;

    -- Trust no more than the time that actually passed, and the plan.
    v_duration := greatest(0, least(
        p_actual_duration_seconds,
        coalesce(extract(epoch from now() - v_start)::int, 0),
        coalesce(v_planned_minutes, 0) * 60
    ));
    v_attempts := greatest(0, least(p_distraction_attempts, 50));
    v_resisted := greatest(0, least(p_distractions_resisted, v_attempts));

    v_base_xp := (v_duration / 60) * 2;
    v_distraction_xp := least(v_resisted, 10) * 3;
    v_completion_bonus := case when p_completed and not p_interrupted then 10 else 0 end;
    v_total_xp := v_base_xp + v_distraction_xp + v_completion_bonus;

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

    perform grant_xp(v_user_id, v_total_xp, 'focus');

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
