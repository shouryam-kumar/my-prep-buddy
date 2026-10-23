-- M6.9: a forum post can be about a card ("Discuss" on a card in the feed
-- opens that card's thread). Optional; cleared if the card is ever removed.
-- The existing forum policies (insert/update own posts) cover the column.

alter table public.forum_posts
  add column if not exists card_id uuid references public.knowledge_capsules(id) on delete set null;
create index if not exists forum_posts_card_idx on public.forum_posts (card_id) where card_id is not null;
