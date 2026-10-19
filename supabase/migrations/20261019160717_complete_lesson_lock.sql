-- complete_lesson(): close a race (security review of the previous fix).
--
-- Two calls for the same lesson arriving at the same moment could both read
-- "no previous row" and both pay first-time XP. A transaction-scoped advisory
-- lock on (user, topic, lesson) now makes them run one after the other; the
-- second sees the first one's row and is treated as a replay.

create or replace function public.complete_lesson(
  p_topic_id uuid,
  p_lesson_index int,
  p_correct int,
  p_attempts int
)
returns table (xp_awarded int, stars int, first_time boolean)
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

  -- The lesson must exist: a topic with cards, and an index within its lessons.
  select count(*) into v_cards from knowledge_capsules where topic_id = p_topic_id;
  if v_cards = 0 then
    raise exception 'Unknown lesson';
  end if;
  v_lessons := greatest(1, round(v_cards / 5.0)::int);
  if p_lesson_index >= v_lessons then
    raise exception 'Unknown lesson';
  end if;

  -- A lesson has at most ceil(cards/lessons) cards; each gets one check plus a
  -- possible retry, and there is one match round with its own retry.
  v_lesson_cards := ceil(v_cards::numeric / v_lessons)::int;
  if p_attempts > 2 * v_lesson_cards + 2 then
    raise exception 'Invalid lesson result';
  end if;

  -- Serialize completions of the same lesson by the same user, so two
  -- simultaneous calls can't both see "first time" and both pay first-time XP.
  perform pg_advisory_xact_lock(hashtextextended(v_user::text || ':' || p_topic_id::text || ':' || p_lesson_index::text, 0));

  v_accuracy := round(p_correct::numeric / p_attempts, 3);
  v_stars := case when v_accuracy >= 0.95 then 3 when v_accuracy >= 0.75 then 2 else 1 end;

  select * into v_prev from lesson_progress
  where user_id = v_user and topic_id = p_topic_id and lesson_index = p_lesson_index;

  -- 10 XP for a first completion plus up to 5 for accuracy; a replay gives 3,
  -- but only the first replay of that lesson each day.
  v_xp := case
    when v_prev.user_id is null then 10 + round(5 * v_accuracy)::int
    when v_prev.last_completed_at::date < current_date then 3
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

  if v_xp > 0 then
    update profiles set total_xp = total_xp + v_xp where id = v_user;
  end if;
  perform increment_streak(v_user);

  return query select v_xp, v_stars, v_prev.user_id is null;
end;
$$;

revoke all on function public.complete_lesson(uuid, int, int, int) from public, anon;
grant execute on function public.complete_lesson(uuid, int, int, int) to authenticated;
