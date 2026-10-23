-- M6.6b: levels per topic, quiz answers marked by the server, hidden topics.
--
-- * user_topic_state: the reader's level in each topic (1 Basics, 2 How &
--   why, 3 Connections, ...) and whether they've hidden it (Not interested).
-- * quiz_answers: every answer to a card's quiz question, marked here
--   against the card's live content (the app can't claim a right answer).
--   The first right answer to a question pays +5 XP inside the shared
--   150 XP/day cap (logged as "card:quiz ...", which the cap already counts).
-- * complete_level_check: 3 cards from the reader's current level in a
--   topic, at least 2 answered right in the last 30 minutes, moves the topic
--   up a level. Used at the end of a level and from "Too easy".
-- Rows are written only by these functions.

create table if not exists public.user_topic_state (
  user_id uuid not null references public.profiles(id) on delete cascade,
  topic_id uuid not null references public.topics(id) on update cascade on delete cascade,
  level smallint not null default 1 check (level between 1 and 9),
  status text not null default 'active' check (status in ('active', 'hidden')),
  updated_at timestamptz not null default now(),
  primary key (user_id, topic_id)
);
alter table public.user_topic_state enable row level security;
create policy "Users can view own topic state" on public.user_topic_state for select using (auth.uid() = user_id);

create table if not exists public.quiz_answers (
  id bigserial primary key,
  user_id uuid not null references public.profiles(id) on delete cascade,
  card_id uuid not null references public.knowledge_capsules(id) on delete cascade,
  question smallint not null check (question >= 0),
  correct boolean not null,
  answered_at timestamptz not null default now()
);
create index if not exists quiz_answers_user_card_idx on public.quiz_answers (user_id, card_id, question);
create index if not exists quiz_answers_user_time_idx on public.quiz_answers (user_id, answered_at desc);
alter table public.quiz_answers enable row level security;
create policy "Users can view own quiz answers" on public.quiz_answers for select using (auth.uid() = user_id);

create or replace function public.record_quiz_answer(p_card_id uuid, p_question int, p_option int)
returns table (correct boolean, answer int, xp int, total_xp int)
language plpgsql security definer set search_path = public
as $$
declare
  v_user uuid := auth.uid();
  v_q jsonb;
  v_answer int;
  v_correct boolean;
  v_first boolean;
  v_activity_today int;
  v_xp int := 0;
begin
  if v_user is null then raise exception 'Not signed in'; end if;
  perform pg_advisory_xact_lock(hashtextextended('activity_xp:' || v_user::text, 0));

  select k.content -> 'quiz' -> p_question into v_q
  from knowledge_capsules k
  where k.id = p_card_id and k.content_status = 'live';
  if v_q is null or jsonb_typeof(v_q -> 'answer') <> 'number' then
    raise exception 'No such question';
  end if;
  v_answer := (v_q ->> 'answer')::int;
  v_correct := p_option = v_answer;

  v_first := v_correct and not exists (
    select 1 from quiz_answers a
    where a.user_id = v_user and a.card_id = p_card_id and a.question = p_question and a.correct
  );
  insert into quiz_answers (user_id, card_id, question, correct) values (v_user, p_card_id, p_question, v_correct);

  if v_first then
    select coalesce(sum(amount), 0) into v_activity_today from xp_events
    where user_id = v_user and source ~ '^(practice|deck|post|comment|mock|dash|card):'
      and (created_at at time zone 'Asia/Kolkata')::date = _today();
    v_xp := greatest(0, least(5, 150 - v_activity_today));
    if v_xp > 0 then
      perform grant_xp(v_user, v_xp, 'card:quiz ' || p_card_id::text);
    end if;
  end if;

  return query select v_correct, v_answer, v_xp, p.total_xp from profiles p where p.id = v_user;
end;
$$;
revoke all on function public.record_quiz_answer(uuid, int, int) from public, anon;
grant execute on function public.record_quiz_answer(uuid, int, int) to authenticated;

create or replace function public.complete_level_check(p_topic_id uuid, p_card_ids uuid[])
returns table (passed boolean, level int)
language plpgsql security definer set search_path = public
as $$
declare
  v_user uuid := auth.uid();
  v_level int;
  v_valid int;
  v_right int;
begin
  if v_user is null then raise exception 'Not signed in'; end if;
  select coalesce((select s.level from user_topic_state s where s.user_id = v_user and s.topic_id = p_topic_id), 1)
  into v_level;

  -- Three different cards, all from live bundles of this topic at the
  -- reader's current level.
  select count(distinct k.id) into v_valid
  from knowledge_capsules k join card_bundles b on b.id = k.bundle_id
  where k.id = any(p_card_ids) and b.topic_id = p_topic_id and b.level = v_level and b.status = 'live';
  if v_valid <> 3 or cardinality(p_card_ids) <> 3 then
    raise exception 'A level check needs 3 cards from the current level';
  end if;

  -- The latest answer per card in the last 30 minutes.
  select count(*) filter (where x.correct) into v_right
  from (
    select distinct on (a.card_id) a.correct
    from quiz_answers a
    where a.user_id = v_user and a.card_id = any(p_card_ids) and a.answered_at > now() - interval '30 minutes'
    order by a.card_id, a.answered_at desc
  ) x;

  if v_right >= 2 then
    insert into user_topic_state as s (user_id, topic_id, level)
    values (v_user, p_topic_id, least(v_level + 1, 9))
    on conflict (user_id, topic_id) do update set level = least(s.level + 1, 9), updated_at = now();
    return query select true, least(v_level + 1, 9);
  else
    return query select false, v_level;
  end if;
end;
$$;
revoke all on function public.complete_level_check(uuid, uuid[]) from public, anon;
grant execute on function public.complete_level_check(uuid, uuid[]) to authenticated;

create or replace function public.set_topic_status(p_topic_id uuid, p_status text)
returns void
language plpgsql security definer set search_path = public
as $$
declare v_user uuid := auth.uid();
begin
  if v_user is null then raise exception 'Not signed in'; end if;
  if p_status not in ('active', 'hidden') then raise exception 'Unknown status'; end if;
  if not exists (select 1 from topics where id = p_topic_id) then raise exception 'No such topic'; end if;
  insert into user_topic_state as s (user_id, topic_id, status)
  values (v_user, p_topic_id, p_status)
  on conflict (user_id, topic_id) do update set status = excluded.status, updated_at = now();
end;
$$;
revoke all on function public.set_topic_status(uuid, text) from public, anon;
grant execute on function public.set_topic_status(uuid, text) to authenticated;
