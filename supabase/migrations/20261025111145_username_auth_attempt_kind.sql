-- Reset requests are recorded too, so they can be limited (3 per username per
-- hour) separately from sign-in tries. Existing rows are sign-in tries.
alter table public.username_auth_attempts
  add column kind text not null default 'sign_in' check (kind in ('sign_in', 'reset'));
create index username_auth_attempts_recent_kind on public.username_auth_attempts (username, kind, at desc);
