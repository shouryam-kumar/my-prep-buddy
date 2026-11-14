-- M9 tuning 2: a keyword signal. When every word of the query (stemmed,
-- stop words dropped) appears in a topic's embedded summary (its name, bundle
-- titles and card titles), the topic gets +0.06. Fixes near-ties where the
-- meaning score alone barely separates a topic that really covers the term
-- ("anchoring" -> Thinking traps, "fight or flight" -> Emotions).
create or replace function public.search_topics(
  query_embedding extensions.vector(384),
  query_text text,
  p_user uuid default null,
  match_count integer default 8
)
returns table (topic_id uuid, name text, score real, meaning real, name_match real, interest boolean)
language sql stable security definer
set search_path = public, extensions
as $$
  with live as (
    select distinct b.topic_id from card_bundles b where b.status = 'live'
  ),
  near as (
    select e.topic_id
    from topic_embeddings e join live l using (topic_id)
    order by e.embedding <=> query_embedding
    limit 40
  ),
  named as (
    select t.id as topic_id
    from topics t join live l on l.topic_id = t.id
    where query_text <% t.name
    limit 40
  ),
  worded as (
    select e.topic_id
    from topic_embeddings e join live l using (topic_id)
    where to_tsvector('english', e.source) @@ plainto_tsquery('english', query_text)
    limit 40
  ),
  mine as (
    select distinct ti.topic_id
    from topic_interests ti
    join user_interests ui on ui.interest_id = ti.interest_id
    where p_user is not null and ui.user_id = p_user
  ),
  scored as (
    select t.id, t.name,
      (1 - (e.embedding <=> query_embedding))::real as meaning,
      (case when word_similarity(query_text, t.name) >= 0.65 then word_similarity(query_text, t.name) else 0 end)::real as name_match,
      (m.topic_id is not null) as interest,
      (to_tsvector('english', e.source) @@ plainto_tsquery('english', query_text)) as keyword
    from (select topic_id from near union select topic_id from named union select topic_id from worded) c
    join topics t on t.id = c.topic_id and t.is_active
    join topic_embeddings e on e.topic_id = t.id
    left join mine m on m.topic_id = t.id
  )
  select id, name,
    (0.75 * meaning + 0.20 * name_match + case when keyword then 0.06 else 0 end
      + case when interest then 0.03 else 0 end)::real as score,
    meaning, name_match, interest
  from scored
  order by score desc
  limit match_count;
$$;
revoke all on function public.search_topics(extensions.vector, text, uuid, integer) from public, anon, authenticated;
grant execute on function public.search_topics(extensions.vector, text, uuid, integer) to service_role;
