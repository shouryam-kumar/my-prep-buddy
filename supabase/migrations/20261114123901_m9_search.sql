-- M9: search by meaning. A reader types any topic or phrase; we return the
-- closest live topics, blending meaning (an embedding of the topic's summary,
-- made by gte-small in the search-topics function), a typo-tolerant match on
-- the topic name, and a small nudge toward the reader's interests. Searches
-- with no strong match are counted in search_misses: the demand list for new
-- topics.
--
-- Everything here is reached only through the search-topics server function
-- (service role): the tables have row level security with no policies, and
-- the functions are not granted to app users.

create extension if not exists vector with schema extensions;
create extension if not exists pg_trgm with schema extensions;

create table if not exists public.topic_embeddings (
  topic_id uuid primary key references public.topics(id) on delete cascade,
  source text not null,                       -- the summary that was embedded
  embedding extensions.vector(384) not null,  -- gte-small, normalised
  model text not null default 'gte-small',
  updated_at timestamptz not null default now()
);
create index if not exists topic_embeddings_hnsw
  on public.topic_embeddings using hnsw (embedding extensions.vector_cosine_ops);
alter table public.topic_embeddings enable row level security;
revoke all on public.topic_embeddings from anon, authenticated;

create index if not exists topics_name_trgm
  on public.topics using gin (name extensions.gin_trgm_ops);

create table if not exists public.search_misses (
  query text primary key,                     -- trimmed, lower case
  times integer not null default 1,
  best_topic_id uuid references public.topics(id) on delete set null,
  best_score real,
  first_asked timestamptz not null default now(),
  last_asked timestamptz not null default now()
);
alter table public.search_misses enable row level security;
revoke all on public.search_misses from anon, authenticated;

-- Candidates: the 40 nearest by meaning (uses the HNSW index) plus names that
-- look like the query (trigram index), live topics only. Then one blended
-- score. p_user is the signed-in reader, checked by the server function.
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
    where t.name % query_text or t.name ilike '%' || query_text || '%'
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
      greatest(similarity(t.name, query_text),
               case when t.name ilike '%' || query_text || '%' then 0.8 else 0 end)::real as name_match,
      (m.topic_id is not null) as interest
    from (select topic_id from near union select topic_id from named) c
    join topics t on t.id = c.topic_id and t.is_active
    join topic_embeddings e on e.topic_id = t.id
    left join mine m on m.topic_id = t.id
  )
  select id, name,
    (0.75 * meaning + 0.20 * name_match + case when interest then 0.03 else 0 end)::real as score,
    meaning, name_match, interest
  from scored
  order by score desc
  limit match_count;
$$;

create or replace function public.log_search_miss(p_query text, p_best uuid, p_score real)
returns void
language sql security definer
set search_path = public
as $$
  insert into search_misses (query, best_topic_id, best_score)
  values (lower(trim(p_query)), p_best, p_score)
  on conflict (query) do update
    set times = search_misses.times + 1,
        best_topic_id = excluded.best_topic_id,
        best_score = excluded.best_score,
        last_asked = now();
$$;

revoke all on function public.search_topics(extensions.vector, text, uuid, integer) from public, anon, authenticated;
revoke all on function public.log_search_miss(text, uuid, real) from public, anon, authenticated;
grant execute on function public.search_topics(extensions.vector, text, uuid, integer) to service_role;
grant execute on function public.log_search_miss(text, uuid, real) to service_role;
