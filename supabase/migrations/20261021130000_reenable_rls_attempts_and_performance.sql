-- Row level security had been switched off on user_attempts and
-- user_topic_performance (no migration does this; it was changed outside the
-- migrations), so anyone with the public anon key could read or change every
-- row. The policies from 20240509000001 / 20260621000001 / 20260622000000 are
-- still in place and match how the app uses the tables:
--
--   user_attempts           read own rows; written only by check_answer
--                           (security definer), insert/update already revoked
--   user_topic_performance  read by any signed-in user (public profiles),
--                           insert/update/delete own rows
--
-- Turning RLS back on makes those policies apply again. The signed-out (anon)
-- role never needs either table, so its access is removed outright.

alter table public.user_attempts enable row level security;
alter table public.user_topic_performance enable row level security;

revoke all on public.user_attempts from anon;
revoke all on public.user_topic_performance from anon;

-- No delete policy exists for attempts and the app never deletes them.
revoke delete on public.user_attempts from authenticated;
