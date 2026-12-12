-- M9 tuning 3: a card-title signal. When the query closely matches the title
-- of a live card (trigram similarity >= 0.5), that card's topic gets
-- +0.10 x similarity and joins the candidates. One matching card no longer
-- gets diluted in the topic's averaged meaning ("why do we dream" -> Sleep,
-- which has a card of that name, not Motivation: why we do what we do).
-- 0.5 keeps "roman empire" (0.40 vs "Mauryan Empire") and "deep work"
-- (0.36 vs "Deep sleep") out. Scores: tool/search_queries.md.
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
  carded as (
    select k.topic_id, max(similarity(query_text, k.title))::real as card_match
    from knowledge_capsules k join live l using (topic_id)
    where k.content_status = 'live' and k.title is not null
      and similarity(query_text, k.title) >= 0.5
    group by k.topic_id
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
      coalesce(cd.card_match, 0)::real as card_match,
      (m.topic_id is not null) as interest,
      (to_tsvector('english', e.source) @@ plainto_tsquery('english', query_text)) as keyword
    from (select topic_id from near union select topic_id from named
          union select topic_id from worded union select topic_id from carded) c
    join topics t on t.id = c.topic_id and t.is_active
    join topic_embeddings e on e.topic_id = t.id
    left join carded cd on cd.topic_id = t.id
    left join mine m on m.topic_id = t.id
  )
  select id, name,
    (0.75 * meaning + 0.20 * name_match + 0.10 * card_match
      + case when keyword then 0.06 else 0 end
      + case when interest then 0.03 else 0 end)::real as score,
    meaning, name_match, interest
  from scored
  order by score desc
  limit match_count;
$$;
revoke all on function public.search_topics(extensions.vector, text, uuid, integer) from public, anon, authenticated;
grant execute on function public.search_topics(extensions.vector, text, uuid, integer) to service_role;
