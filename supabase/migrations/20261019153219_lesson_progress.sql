-- Learn path progress (M2).
--
-- Lessons are not stored: the app cuts each leaf topic's cards (in
-- sort_order) into lessons of about five cards, so a lesson is identified by
-- (topic_id, lesson_index). This table keeps each user's best result per
-- lesson.
--
-- complete_lesson() records a finished lesson and decides the XP on the
-- server (the client only reports what happened), then counts the day
-- towards the streak.

create table if not exists public.lesson_progress (
  user_id uuid not null references public.profiles(id) on delete cascade,
  topic_id uuid not null references public.topics(id) on update cascade on delete cascade,
  lesson_index int not null check (lesson_index >= 0),
  stars int not null default 0 check (stars between 0 and 3),
  best_accuracy numeric(4,3) not null default 0 check (best_accuracy between 0 and 1),
  times_completed int not null default 0,
  xp_earned int not null default 0,
  first_completed_at timestamptz,
  last_completed_at timestamptz,
  primary key (user_id, topic_id, lesson_index)
);

alter table public.lesson_progress enable row level security;

create policy "Users can view own lesson progress"
  on public.lesson_progress for select
  using (auth.uid() = user_id);
-- No insert/update policies: rows are written only through complete_lesson().

create index if not exists lesson_progress_user_topic_idx
  on public.lesson_progress (user_id, topic_id);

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
  if not exists (select 1 from topics where id = p_topic_id) then
    raise exception 'Unknown topic';
  end if;

  -- First-try accuracy: re-queued mistakes count as extra attempts.
  v_accuracy := round(p_correct::numeric / p_attempts, 3);
  v_stars := case when v_accuracy >= 0.95 then 3 when v_accuracy >= 0.75 then 2 else 1 end;

  select * into v_prev from lesson_progress
  where user_id = v_user and topic_id = p_topic_id and lesson_index = p_lesson_index;

  -- 10 XP for a first completion plus up to 5 for accuracy; replays give 3.
  v_xp := case when v_prev.user_id is null then 10 + round(5 * v_accuracy)::int else 3 end;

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

  update profiles set total_xp = total_xp + v_xp where id = v_user;
  perform increment_streak(v_user);

  return query select v_xp, v_stars, v_prev.user_id is null;
end;
$$;

revoke all on function public.complete_lesson(uuid, int, int, int) from public, anon;
grant execute on function public.complete_lesson(uuid, int, int, int) to authenticated;
