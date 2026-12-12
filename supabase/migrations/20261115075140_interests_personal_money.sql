-- Interests: add "Saving, debt & investing" under Money & the economy, for the
-- personal-money topics (saving, debt, investing, scams). Owner's yes in the
-- app session, 15 Nov 2026. Data only.
do $m$
declare n int;
begin
  if (select count(*) from public.interests) <> 42 then raise exception 'interest count changed'; end if;
  if exists (select 1 from public.interests where id = 'personal_money') then raise exception 'id exists'; end if;
  if not exists (select 1 from public.interests where id = 'money_economy') then raise exception 'parent missing'; end if;
  insert into public.interests (id, name, parent_id, sort_order)
    values ('personal_money', 'Saving, debt & investing', 'money_economy', 7);
  n := (select count(*) from public.interests)::int;
  if n <> 43 then raise exception 'count after insert %', n; end if;
end $m$;
