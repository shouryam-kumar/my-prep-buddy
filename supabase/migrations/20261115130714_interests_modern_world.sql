-- Interests: add the "Modern world" branch for World History (owner's yes in
-- the app session, 15 Nov 2026). Data only.
do $m$
declare n int;
begin
  if (select count(*) from public.interests) <> 48 then raise exception 'interest count changed'; end if;
  if exists (select 1 from public.interests where id in ('modern_world','revolutions_industry','empires_colonialism','world_wars','cold_war_after')) then
    raise exception 'an id already exists';
  end if;
  insert into public.interests (id, name, parent_id, sort_order) values
    ('modern_world', 'Modern world', null, 10);
  insert into public.interests (id, name, parent_id, sort_order) values
    ('revolutions_industry', 'Revolutions & industry', 'modern_world', 1),
    ('empires_colonialism', 'Empires & colonialism', 'modern_world', 2),
    ('world_wars', 'World wars', 'modern_world', 3),
    ('cold_war_after', 'Cold War & after', 'modern_world', 4);
  n := (select count(*) from public.interests)::int;
  if n <> 53 then raise exception 'count after insert %', n; end if;
end $m$;
