-- M3.1b: XP for practice, decks, forum and mock tests, decided on the server;
-- focus sessions can't be replayed or backdated.
--
-- The app used to award these itself with award_xp(amount), which M3.1 closed.
-- claim_activity_xp(kind, ref) checks the evidence and the limits, then pays
-- through grant_xp. Each claim is recorded in xp_events.source as
-- '<kind>:<ref>', which is how repeats are detected.
--
--   practice  ref = topic   ≥5 answers on that topic's questions in the last
--                           hour; 20 + up to 20 for accuracy; once per topic
--                           per day, at most 5 practice rewards a day
--   deck      ref = topic   the topic has cards; 30, once per topic ever, at
--                           most 5 a day
--   post      ref = post    your forum post from the last 10 minutes; 10;
--                           at most 5 a day
--   comment   ref = comment your comment from the last 10 minutes; 5; at most
--                           10 a day
--   mock      ref = test    your test; 1 XP per correct answer, counted from
--                           test_attempts against the answer key (not the
--                           reported score), at most 100; once per test, at
--                           most 3 a day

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
  v_answers int;
  v_correct int;
  v_xp int := 0;
begin
  if v_user is null then raise exception 'Not signed in'; end if;
  perform pg_advisory_xact_lock(hashtextextended('activity_xp:' || v_user::text || ':' || p_kind, 0));

  -- Count this kind's claims today (India's date).
  select count(*) into v_today_count from xp_events
  where user_id = v_user and source like p_kind || ':%'
    and (created_at at time zone 'Asia/Kolkata')::date = _today();

  if p_kind = 'practice' then
    if v_today_count >= 5 or exists (
      select 1 from xp_events where user_id = v_user and source = v_source
        and (created_at at time zone 'Asia/Kolkata')::date = _today()
    ) then return 0; end if;
    select count(*), count(*) filter (where a.is_correct)
    into v_answers, v_correct
    from user_attempts a join questions q on q.id = a.question_id
    where a.user_id = v_user and q.topic_id = p_ref and a.created_at > now() - interval '1 hour';
    if v_answers < 5 then return 0; end if;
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
    if not exists (select 1 from tests where id = p_ref and user_id = v_user) then return 0; end if;
    select count(distinct ta.question_id) into v_correct
    from test_attempts ta join questions q on q.id = ta.question_id
    where ta.test_id = p_ref and ta.selected_option = q.correct_option;
    v_xp := least(v_correct, 100);

  else
    raise exception 'Unknown activity';
  end if;

  if v_xp > 0 then
    perform grant_xp(v_user, v_xp, v_source);
  end if;
  return v_xp;
end;
$$;

revoke all on function public.claim_activity_xp(text, uuid) from public, anon;
grant execute on function public.claim_activity_xp(text, uuid) to authenticated;

-- ------------------------------------------------------- focus sessions
-- A security review of M3.1 found that the app could still edit its own
-- focus_sessions rows: reset end_time to finish (and be paid for) the same
-- session again, or insert a backdated start_time with a huge plan. Now the
-- server sets the start, the app can't update sessions at all, and each
-- session pays once (checked in xp_events), with a daily focus cap.

create or replace function public._focus_session_defaults()
returns trigger language plpgsql set search_path = public
as $$
begin
  new.start_time := now();
  new.end_time := null;
  new.xp_earned := 0;
  new.planned_duration_minutes := least(greatest(coalesce(new.planned_duration_minutes, 25), 1), 180);
  return new;
end;
$$;
drop trigger if exists trg_focus_session_defaults on public.focus_sessions;
create trigger trg_focus_session_defaults before insert on public.focus_sessions
  for each row execute function public._focus_session_defaults();

drop policy if exists "Users can update own focus sessions" on public.focus_sessions;
revoke insert, update, delete on public.focus_sessions from anon, authenticated;
grant insert (user_id, planned_duration_minutes, background_sound) on public.focus_sessions to authenticated;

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

    -- At most 300 focus XP a day.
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

    -- Recorded even when 0, so the session can't be paid later.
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
