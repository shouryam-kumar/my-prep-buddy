-- M4.4: XP for the 90-sec dash.
--
-- claim_activity_xp gains a 'dash' kind: a flat 10 XP for the first dash of
-- the day (the score is played on the device, so it isn't paid for), and the
-- dash counts towards the 150 XP daily cap on self-reported activity.
-- Everything else is unchanged from 20261019165953_leagues_and_xp_limits.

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
  where user_id = v_user and source ~ '^(practice|deck|post|comment|mock|dash):'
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

  elsif p_kind = 'dash' then
    -- The 90-sec dash: a flat 10 XP for the first game of the day. Scores
    -- are played on the device, so they aren't paid for.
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
$$;
revoke all on function public.claim_activity_xp(text, uuid) from public, anon;
grant execute on function public.claim_activity_xp(text, uuid) to authenticated;
