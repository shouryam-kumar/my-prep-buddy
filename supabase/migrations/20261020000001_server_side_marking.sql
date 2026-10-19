-- M5.1: Server-side marking.
--
-- Until now every signed-in user could read questions.correct_option and
-- questions.explanation, and the app reported its own results (is_correct in
-- user_attempts and test_attempts, and tests.score). A modified app could
-- forge practice results and mock scores, and with them XP.
--
-- Now:
--   * The answer key and explanation are hidden from the app (column grants).
--   * check_answer(question, option) grades one answer, logs the attempt
--     itself, and only then returns the right option and the explanation.
--   * start_mock(...) creates the test and issues its questions (recorded in
--     test_questions); submit_mock(test, answers, seconds) grades only those,
--     once, saves the attempts and the score, and returns the review. A mock
--     can't be made of questions whose answers were learned elsewhere.
--   * The app can no longer write attempts or scores directly.
--   * Practice XP counts only the first try at each question.
--   * The mock generators no longer return the key.

-- 0. The questions issued for each mock (server-only) ---------------------------
create table if not exists public.test_questions (
  test_id uuid not null references public.tests(id) on delete cascade,
  question_id uuid not null references public.questions(id) on delete cascade,
  position int not null,
  section_name text,
  primary key (test_id, question_id)
);
alter table public.test_questions enable row level security;
revoke all on public.test_questions from anon, authenticated;

-- 1. Hide the answer key ------------------------------------------------------
revoke select on public.questions from anon, authenticated;
grant select (id, topic_id, question_text, options, difficulty, tags, is_active, created_at, updated_at)
  on public.questions to authenticated;

-- 2. One answer at a time (practice, revision, diagnostic) ---------------------
create or replace function public.check_answer(
  p_question_id uuid,
  p_selected int,
  p_time_seconds int default 0,
  p_mistake text default null
)
returns json
language plpgsql
security definer
set search_path = public
as $$
declare
  v_user uuid := auth.uid();
  v_key int;
  v_explanation text;
  v_options int;
  v_correct boolean;
  v_mistake mistake_category;
begin
  if v_user is null then raise exception 'Not signed in'; end if;

  select correct_option, explanation, jsonb_array_length(options)
  into v_key, v_explanation, v_options
  from questions where id = p_question_id and is_active;
  if not found then raise exception 'Unknown question'; end if;
  if p_selected is null or p_selected < 0 or p_selected >= v_options then
    raise exception 'Invalid option';
  end if;
  -- No peeking at a mock you're taking.
  if exists (
    select 1 from test_questions tq join tests t on t.id = tq.test_id
    where tq.question_id = p_question_id and t.user_id = v_user
      and coalesce(t.time_taken_seconds, 0) = 0 and t.created_at > now() - interval '4 hours'
  ) then
    raise exception 'Question is in an open mock';
  end if;

  v_correct := p_selected = v_key;
  if not v_correct and p_mistake in ('concept', 'calculation', 'time_pressure', 'silly_error') then
    v_mistake := p_mistake::mistake_category;
  end if;

  -- The insert fires trg_update_performance, which keeps user_topic_performance.
  insert into user_attempts (user_id, question_id, is_correct, time_taken_seconds, mistake_category)
  values (v_user, p_question_id, v_correct, greatest(0, least(coalesce(p_time_seconds, 0), 3600)), v_mistake);

  return json_build_object('correct', v_correct, 'correct_option', v_key, 'explanation', v_explanation);
end;
$$;
revoke all on function public.check_answer(uuid, int, int, text) from public, anon;
grant execute on function public.check_answer(uuid, int, int, text) to authenticated;

-- Attempts are only written by check_answer now.
revoke insert, update on public.user_attempts from authenticated;

-- 3. A whole mock at once ------------------------------------------------------
-- Start a mock: creates the test and issues its questions. p_subject null =
-- a full mock (25 per section), else a sectional one of p_limit questions.
create or replace function public.start_mock(p_title text, p_subject text, p_limit int, p_tag text)
returns json
language plpgsql
security definer
set search_path = public
as $$
declare
  v_user uuid := auth.uid();
  v_test uuid;
  v_count int;
  v_questions json;
begin
  if v_user is null then raise exception 'Not signed in'; end if;
  -- At most 10 mocks started an hour.
  if (select count(*) from tests where user_id = v_user and created_at > now() - interval '1 hour') >= 10 then
    raise exception 'Too many mocks started';
  end if;

  -- One open mock at a time: starting a new one drops any unfinished one, so
  -- submitting one mock can never reveal answers to another that is open.
  delete from tests t
  where t.user_id = v_user and coalesce(t.time_taken_seconds, 0) = 0
    and not exists (select 1 from test_attempts ta where ta.test_id = t.id);

  insert into tests (user_id, title, total_questions)
  values (v_user, left(coalesce(nullif(trim(p_title), ''), 'Mock test'), 120), 0)
  returning id into v_test;

  if p_subject is null then
    insert into test_questions (test_id, question_id, position, section_name)
    select v_test, m.id, row_number() over (), m.section_name from generate_full_mock(p_tag) m;
  else
    insert into test_questions (test_id, question_id, position, section_name)
    select v_test, m.id, row_number() over (), m.section_name
    from generate_sectional_mock(p_subject, greatest(1, least(coalesce(p_limit, 25), 200)), p_tag) m;
  end if;

  select count(*) into v_count from test_questions where test_id = v_test;
  update tests set total_questions = v_count where id = v_test;

  select json_agg(json_build_object(
           'id', q.id, 'topic_id', q.topic_id, 'question_text', q.question_text, 'options', q.options,
           'difficulty', q.difficulty, 'tags', q.tags, 'section_name', tq.section_name,
           'topics', json_build_object('name', tp.name, 'subject', tq.section_name)) order by tq.position)
  into v_questions
  from test_questions tq
  join questions q on q.id = tq.question_id
  join topics tp on tp.id = q.topic_id
  where tq.test_id = v_test;

  return json_build_object('test_id', v_test, 'questions', coalesce(v_questions, '[]'::json));
end;
$$;
revoke all on function public.start_mock(text, text, int, text) from public, anon;
grant execute on function public.start_mock(text, text, int, text) to authenticated;

-- p_answers: [{"question_id": uuid, "selected_option": int | null}, ...].
-- Only the questions start_mock issued for this test are graded; ones not
-- answered count as unanswered.
create or replace function public.submit_mock(p_test_id uuid, p_answers jsonb, p_time_taken int)
returns json
language plpgsql
security definer
set search_path = public
as $$
declare
  v_user uuid := auth.uid();
  v_test tests%rowtype;
  v_elapsed int;
  v_score int;
  v_total int;
  v_review json;
begin
  if v_user is null then raise exception 'Not signed in'; end if;
  if jsonb_typeof(p_answers) <> 'array' or jsonb_array_length(p_answers) > 300 then
    raise exception 'Invalid answers';
  end if;

  select * into v_test from tests where id = p_test_id and user_id = v_user for update;
  if not found then raise exception 'Unknown test'; end if;
  if coalesce(v_test.time_taken_seconds, 0) > 0 or exists (select 1 from test_attempts where test_id = p_test_id) then
    raise exception 'Test already submitted';
  end if;
  -- The same window as check_answer's "open mock": once check_answer would
  -- answer this test's questions, the test can't be submitted any more.
  if v_test.created_at <= now() - interval '4 hours' then
    raise exception 'Test expired';
  end if;

  -- Every issued question gets a row; the first answer given for it counts,
  -- and options outside its range count as unanswered.
  with given as (
    select distinct on (a->>'question_id')
      a->>'question_id' as question_id,
      case when jsonb_typeof(a->'selected_option') = 'number' then (a->>'selected_option')::int end as selected
    from jsonb_array_elements(p_answers) with ordinality as e(a, ord)
    order by a->>'question_id', ord
  ),
  graded as (
    select tq.question_id, tq.position, q.topic_id,
           case when g.selected between 0 and jsonb_array_length(q.options) - 1 then g.selected end as selected,
           q.correct_option
    from test_questions tq
    join questions q on q.id = tq.question_id
    left join given g on g.question_id = tq.question_id::text
    where tq.test_id = p_test_id
  )
  insert into test_attempts (test_id, question_id, topic_id, selected_option, is_correct, attempt_order)
  select p_test_id, question_id, topic_id, selected, selected is not null and selected = correct_option, position
  from graded;

  select count(*), count(*) filter (where is_correct) into v_total, v_score
  from test_attempts where test_id = p_test_id;

  -- The time can't be longer than the time since the test was created.
  v_elapsed := greatest(1, extract(epoch from now() - v_test.created_at)::int);
  update tests
  set score = v_score,
      time_taken_seconds = greatest(1, least(coalesce(p_time_taken, v_elapsed), v_elapsed)),
      updated_at = now()
  where id = p_test_id;

  select json_agg(json_build_object(
           'question_id', ta.question_id,
           'selected_option', ta.selected_option,
           'correct', ta.is_correct,
           'correct_option', q.correct_option,
           'explanation', q.explanation) order by ta.attempt_order)
  into v_review
  from test_attempts ta join questions q on q.id = ta.question_id
  where ta.test_id = p_test_id;

  return json_build_object('score', v_score, 'total', v_total, 'review', coalesce(v_review, '[]'::json));
end;
$$;
revoke all on function public.submit_mock(uuid, jsonb, int) from public, anon;
grant execute on function public.submit_mock(uuid, jsonb, int) to authenticated;

-- Tests are created by start_mock and finished by submit_mock only.
revoke insert, update on public.tests from authenticated;
revoke insert, update on public.test_attempts from authenticated;

-- 4. The mock generators without the key ---------------------------------------
drop function if exists public.generate_full_mock(text);
create function public.generate_full_mock(p_tag text)
returns table(id uuid, topic_id uuid, question_text text, options jsonb, difficulty integer, tags text[],
              section_name text, topics json)
language plpgsql
as $$
begin
  return query
  with recursive topic_tree as (
    select t.id, t.name as section_name from public.topics t where t.parent_id is null
    union all
    select t.id, tt.section_name from public.topics t join topic_tree tt on t.parent_id = tt.id
  ),
  ranked as (
    select q.id, q.topic_id, q.question_text, q.options, q.difficulty, q.tags, t.section_name,
           json_build_object('name', ta.name, 'subject', t.section_name) as topics,
           row_number() over (partition by t.section_name order by random()) as rnk
    from public.questions q
    join topic_tree t on q.topic_id = t.id
    join public.topics ta on q.topic_id = ta.id
    where q.is_active and (p_tag is null or p_tag = any(q.tags))
  )
  select r.id, r.topic_id, r.question_text, r.options, r.difficulty, r.tags, r.section_name, r.topics
  from ranked r
  where r.rnk <= 25
  order by r.section_name asc, random();
end;
$$;

drop function if exists public.generate_sectional_mock(text, integer, text);
create function public.generate_sectional_mock(p_subject text, p_limit integer, p_tag text)
returns table(id uuid, topic_id uuid, question_text text, options jsonb, difficulty integer, tags text[],
              section_name text, topics json)
language plpgsql
as $$
begin
  return query
  with recursive topic_tree as (
    select t.id, t.name as section_name from public.topics t where t.name = p_subject or t.subject = p_subject
    union all
    select t.id, tt.section_name from public.topics t join topic_tree tt on t.parent_id = tt.id
  )
  select q.id, q.topic_id, q.question_text, q.options, q.difficulty, q.tags, t.section_name,
         json_build_object('name', ta.name, 'subject', t.section_name) as topics
  from public.questions q
  join topic_tree t on q.topic_id = t.id
  join public.topics ta on q.topic_id = ta.id
  where q.is_active and (p_tag is null or p_tag = any(q.tags))
  order by random()
  limit p_limit;
end;
$$;
-- Only start_mock uses them now.
revoke all on function public.generate_full_mock(text) from public, anon, authenticated;
revoke all on function public.generate_sectional_mock(text, integer, text) from public, anon, authenticated;

-- 5. Practice XP counts first tries only ---------------------------------------
-- Same as 20261019171912_dash_xp except the practice and mock branches.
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
    -- Answers are graded by check_answer; only the first try at each
    -- question in the last hour counts, so retrying can't raise the score.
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
    -- Graded by submit_mock; unanswered questions don't count towards the
    -- minimum time.
    select count(*) filter (where selected_option is not null), count(*) filter (where is_correct)
    into v_answers, v_correct
    from test_attempts where test_id = p_ref;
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
