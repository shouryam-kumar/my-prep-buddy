-- M5.1 fix: question counts per topic, readable without the answer key.
--
-- Since 20261019190748_server_side_marking the app may read only some
-- columns of `questions`. PostgREST's embedded `questions(count)` counts
-- whole rows, which now needs every column, so Explore and the study planner
-- got "permission denied" (Explore silently fell back to its saved copy).
-- This view exposes only the number of active questions per topic. It runs
-- with its owner's rights (the default for views), so it can count rows
-- without granting the app the hidden columns.
create or replace view public.topic_question_counts as
  select topic_id, count(*)::int as questions
  from public.questions
  where is_active
  group by topic_id;

revoke all on public.topic_question_counts from anon, authenticated;
grant select on public.topic_question_counts to authenticated;
