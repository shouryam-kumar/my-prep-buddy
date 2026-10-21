-- Two card fixes found while rewriting the GA questions (M5.5).
--
-- 1. Kitab-ul-Hind: Al-Biruni wrote it in Arabic, not Persian.
-- 2. Non-Cooperation: the card called it Gandhi's "first nationwide" movement,
--    which contradicts the Rowlatt Satyagraha card and question (1919, his
--    first all-India campaign). Reworded so the two agree.
--
-- Each update matches the old text too, so it changes nothing if the card has
-- already been edited by hand.

update knowledge_capsules
set glossary_definition = 'An Arabic text written by Al-Biruni about India.'
where id = 'a13dd6ad-948e-48a0-a673-feae36d35aa9'
  and glossary_definition = 'A Persian text written by Al-Biruni about India.';

update knowledge_capsules
set subtitle = 'Building on the Rowlatt Satyagraha, the Non-Cooperation Movement became Gandhi''s first sustained all-India mass movement.'
where id = '9c42b7c7-5d6b-424e-a1e2-ba8682809ba1'
  and subtitle = 'The Non-Cooperation Movement became the first nationwide mass movement led by Gandhi.';
