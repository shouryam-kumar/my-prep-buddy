-- Clears the remaining Supabase security-advisor findings that need SQL.
--
-- 1. topic_question_counts ran with its owner's rights (the view default),
--    bypassing RLS on questions. It only reads topic_id and is_active, which
--    signed-in users may already select (20261019190748 column grants), so it
--    can run with the caller's rights instead.
alter view public.topic_question_counts set (security_invoker = true);

-- 2. SECURITY DEFINER functions callable while signed out.
--    toggle_forum_upvote already rejects callers without auth.uid().
--    sync_forum_comment_count is a trigger function and rls_auto_enable is
--    Supabase's event-trigger helper; triggers fire whatever the caller's
--    EXECUTE rights, so nobody needs to call either directly.
revoke execute on function public.toggle_forum_upvote(uuid) from public, anon;
grant execute on function public.toggle_forum_upvote(uuid) to authenticated;
revoke execute on function public.sync_forum_comment_count() from public, anon, authenticated;
revoke execute on function public.rls_auto_enable() from public, anon, authenticated;

-- 3. Pin search_path on the functions that lacked one, so a caller's
--    search_path can't redirect the unqualified table names they use.
alter function public.update_updated_at_column() set search_path = public;
alter function public.update_performance_on_attempt() set search_path = public;
alter function public.process_topic_revision() set search_path = public;
alter function public.award_xp(integer) set search_path = public;
alter function public.toggle_forum_upvote(uuid) set search_path = public;
alter function public.sync_forum_comment_count() set search_path = public;
alter function public._today() set search_path = public;
alter function public.generate_full_mock(text) set search_path = public;
alter function public.generate_sectional_mock(text, integer, text) set search_path = public;
