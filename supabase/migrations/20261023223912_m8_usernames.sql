-- M8.2 Usernames (applied 24 Oct 2026 as 20261023223912_m8_usernames).
-- Everyone picks a username in onboarding. Lowercase a-z, 0-9, dot and
-- underscore, 3-20 long, unique. Password sign-in by username goes through
-- the username-auth server function, which also records failed tries here
-- so they can be limited.

create or replace function public.username_reserved(p text)
returns boolean language sql immutable set search_path = '' as $$
  select p = any (array['admin', 'administrator', 'medha', 'support', 'help', 'root', 'system',
                        'moderator', 'mod', 'official', 'staff', 'team', 'null', 'undefined', 'me', 'you']);
$$;

alter table public.profiles add column username text;
alter table public.profiles add constraint profiles_username_shape
  check (username is null or (username ~ '^[a-z0-9._]{3,20}$' and not public.username_reserved(username)));
alter table public.profiles add constraint profiles_username_key unique (username);

-- Whether a username can be taken by the caller (their own counts as free).
create or replace function public.username_available(p_username text)
returns boolean language sql stable security definer set search_path = '' as $$
  select lower(p_username) ~ '^[a-z0-9._]{3,20}$'
     and not public.username_reserved(lower(p_username))
     and not exists (select 1 from public.profiles p
                     where p.username = lower(p_username) and p.id is distinct from auth.uid());
$$;

-- Up to four free usernames built from a name: name, name_reads,
-- name.initial, name_year, then name + two digits.
create or replace function public.suggest_usernames(p_name text)
returns text[] language plpgsql stable security definer set search_path = '' as $$
declare
  words text[] := regexp_split_to_array(lower(trim(coalesce(p_name, ''))), '\s+');
  base text := left(regexp_replace(coalesce(words[1], ''), '[^a-z0-9]', '', 'g'), 14);
  initial text := left(regexp_replace(coalesce(words[array_length(words, 1)], ''), '[^a-z0-9]', '', 'g'), 1);
  tries text[];
  out text[] := '{}';
  t text;
begin
  if length(base) < 3 then base := 'reader'; end if;
  tries := array[base, base || '_reads',
                 case when array_length(words, 1) > 1 and initial <> '' then base || '.' || initial end,
                 base || '_' || extract(year from now())::int::text];
  for i in 1..6 loop
    tries := tries || (base || lpad((floor(random() * 100))::int::text, 2, '0'));
  end loop;
  foreach t in array tries loop
    exit when array_length(out, 1) >= 4;
    if t is not null and length(t) between 3 and 20 and not (t = any (out)) and public.username_available(t) then
      out := out || t;
    end if;
  end loop;
  return out;
end;
$$;

-- Sets the caller's username; raises 'taken' or 'invalid'.
create or replace function public.set_username(p_username text)
returns text language plpgsql security definer set search_path = '' as $$
declare
  u text := lower(trim(p_username));
begin
  if auth.uid() is null then raise exception 'not signed in'; end if;
  if u !~ '^[a-z0-9._]{3,20}$' or public.username_reserved(u) then raise exception 'invalid'; end if;
  -- A new account may have no profile row yet (it's made in onboarding).
  begin
    insert into public.profiles (id, username) values (auth.uid(), u)
    on conflict (id) do update set username = excluded.username, updated_at = now();
  exception when unique_violation then
    raise exception 'taken';
  end;
  return u;
end;
$$;

revoke all on function public.username_available(text) from public, anon;
revoke all on function public.suggest_usernames(text) from public, anon;
revoke all on function public.set_username(text) from public, anon;
grant execute on function public.username_available(text) to authenticated;
grant execute on function public.suggest_usernames(text) to authenticated;
grant execute on function public.set_username(text) to authenticated;

-- Failed username sign-ins, for limiting tries (written only by the
-- username-auth function with the service role; nobody else can read it).
create table public.username_auth_attempts (
  id bigint generated always as identity primary key,
  username text not null,
  ip text,
  at timestamptz not null default now()
);
create index username_auth_attempts_recent on public.username_auth_attempts (username, at desc);
create index username_auth_attempts_recent_ip on public.username_auth_attempts (username, ip, at desc);
alter table public.username_auth_attempts enable row level security;
