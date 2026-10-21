-- M5.1 follow-up: start_mock respects the question count for all-subject mocks.
--
-- The Quick quiz (10 questions) and a custom "All subjects" set start a mock
-- with no subject and a limit. start_mock ignored the limit there and issued
-- the full 25 per section, which the app now shows in full (it used to show
-- only the first 10 — all from one section). A limited all-subject mock now
-- takes questions round-robin across the sections, then groups them by
-- section in the order shown. Everything else is unchanged from
-- 20261019190748_server_side_marking.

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
  v_limit int := greatest(1, least(coalesce(p_limit, 100), 200));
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
    -- Round-robin across sections up to the limit, then grouped by section.
    with ranked as (
      select m.id, m.section_name,
             row_number() over (partition by m.section_name order by random()) as rnk
      from generate_full_mock(p_tag) m
    ),
    picked as (
      select id, section_name, rnk from ranked order by rnk, section_name limit v_limit
    )
    insert into test_questions (test_id, question_id, position, section_name)
    select v_test, id, row_number() over (order by section_name, rnk), section_name from picked;
  else
    insert into test_questions (test_id, question_id, position, section_name)
    select v_test, m.id, row_number() over (), m.section_name
    from generate_sectional_mock(p_subject, v_limit, p_tag) m;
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
