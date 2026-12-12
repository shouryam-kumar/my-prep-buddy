-- Interests: add the "Philosophy" branch (owner's yes in the app session,
-- 15 Nov 2026). Data only.
do $m$
declare n int;
begin
  if (select count(*) from public.interests) <> 43 then raise exception 'interest count changed'; end if;
  if exists (select 1 from public.interests where id in ('philosophy','ways_to_live','ethics_meaning','mind_knowledge','world_traditions')) then
    raise exception 'an id already exists';
  end if;
  insert into public.interests (id, name, parent_id, sort_order) values
    ('philosophy', 'Philosophy', null, 9);
  insert into public.interests (id, name, parent_id, sort_order) values
    ('ways_to_live', 'Ways to live', 'philosophy', 1),
    ('ethics_meaning', 'Ethics & meaning', 'philosophy', 2),
    ('mind_knowledge', 'Mind & knowledge', 'philosophy', 3),
    ('world_traditions', 'World traditions', 'philosophy', 4);
  n := (select count(*) from public.interests)::int;
  if n <> 48 then raise exception 'count after insert %', n; end if;
end $m$;
