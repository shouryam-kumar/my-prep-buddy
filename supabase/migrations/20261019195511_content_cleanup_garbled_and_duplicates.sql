-- M5.3: Content clean-up — the last garbled questions and duplicate cards.
--
-- Questions (the 8 left on the Quant and GA & GS root topics):
--   * 6 filed under GA & GS are maths questions whose text and formulas were
--     lost on import ("Simplify", "1", "The value of is:" …). They can't be
--     rebuilt, so they are deactivated (kept, not deleted). They had been
--     appearing in full mocks under GA & GS.
--   * 2 Quant questions move to a new leaf topic, Counting & Probability
--     (Number Theory › Basics of Numbers). The probability question's
--     fractions were split across lines; its options and both explanations
--     are rewritten.
--
-- Cards (the 25 duplicate-term pairs in docs/data/learn_content_check.md):
--   * 11 cards are the same card entered twice. They move to
--     knowledge_capsules_removed (restorable) and are deleted. None has
--     notes; no one has lesson progress in their topics.
--   * The other pairs are different cards sharing a generic term (Supreme
--     Court vs High Court, "Appointment", "Utility" …). Each gets its own term,
--     and a clearer title or definition where two were near-identical.

-- 1. Questions ------------------------------------------------------------------
update questions set is_active = false
where id in (
  '59855cf7-e86f-42c9-acf5-8d686d8c0c3d',
  '916d62b3-611c-4278-9a4f-b3268d584188',
  '5cca344f-b8f2-47ae-827a-60b08e1728de',
  '76127a93-73a8-4610-8d5a-3dce8187d048',
  'ba19ce83-a0a0-438a-b298-bb58b6946292',
  'b39382cc-e4f4-421e-bd4c-42fde84760de'
);

insert into topics (name, parent_id, is_active, weightage)
select 'Counting & Probability', id, true, 1.0
from topics where name = 'Basics of Numbers'
  and parent_id = (select id from topics where name = 'Number Theory')
  and not exists (select 1 from topics where name = 'Counting & Probability');

update questions set
  topic_id = (select id from topics where name = 'Counting & Probability'),
  question_text = 'A box has 4 red, 5 blue and 6 green balls. What is the probability of drawing a non-blue ball?',
  options = '["4/15", "9/15", "10/15", "6/15"]'::jsonb,
  explanation = 'Total balls = 4 + 5 + 6 = 15. Non-blue balls = red + green = 4 + 6 = 10. Probability = 10/15 = 2/3.'
where id = 'b31af7e3-753c-4bc9-8e1c-7f78061e0160' and correct_option = 2;

update questions set
  topic_id = (select id from topics where name = 'Counting & Probability'),
  explanation = 'Each pair of players meets once, so the number of matches = C(9, 2) = (9 × 8) ÷ 2 = 36.'
where id = '0497c5f9-c174-449a-bca7-b6fddcaa10dc' and correct_option = 3;

-- 2. Duplicate cards: archive, then delete ----------------------------------------
create table if not exists public.knowledge_capsules_removed (
  like public.knowledge_capsules including defaults,
  removed_at timestamptz not null default now(),
  removed_reason text
);
alter table public.knowledge_capsules_removed enable row level security;
revoke all on public.knowledge_capsules_removed from anon, authenticated;

with gone(id, kept) as (values
  -- Constitutional & Non-Constitutional Bodies: second, terser copies
  ('f2a94e9e-cfa7-499c-8a31-9ac7af00829d'::uuid, '20a982c8-cf63-4c2c-993a-18da284f283d'::uuid), -- Election Commission (ECI)
  ('0f531528-356d-4572-a3ed-f10bce83138b', '69d6fd46-5242-4caa-b955-3811b793cd3f'), -- UPSC
  ('c20ec561-1ee4-4ac6-96ad-26f1933e0282', '8079cfcc-3b69-4dc0-af23-3306cdec2db5'), -- State PSC (SPSC)
  ('07e86dda-adf0-4313-a4f8-41c9423e4eb6', '2b04b676-040d-4460-8035-7b01c4827fb7'), -- Finance Commission
  ('df26f043-0edc-492f-befc-4f6cf2ae4a74', '5a1a10df-3f81-43bb-8285-720d0a92d261'), -- CAG
  ('9875791f-c805-4de9-a620-1e52eff0bca7', '516c2b7f-3e45-4085-a7a1-56be42606799'), -- Attorney General
  ('f195dce9-328c-4002-8de5-61bc25146018', '220dd9e1-c8bf-4cb5-8eaa-af128c7f3f2a'), -- Advocate General
  ('5ce5826c-9c72-43be-99e0-fffd65806f1f', '27e15c36-5cf3-4d54-bb0e-4769b5467651'), -- NITI Aayog
  -- Indian Physical Geography Basics: entered twice at the same position
  ('0fae276b-60d6-4b8d-8e4b-6235dc6fcfc0', '53184cf6-f709-4002-b832-fe3bfebae7c7'), -- Latitudinal Extent
  ('4e0d01c4-ab48-456d-9723-87ef8306c737', 'f83dd4e7-20ea-44f3-9b20-15ef9d6fa65a'), -- Tropic of Cancer (image from another project)
  ('3f695105-fba3-41aa-925a-dfe6f5d9b2be', '8abfa31f-1b15-4955-a3f3-92475e15dff0')  -- Island Groups
)
insert into knowledge_capsules_removed
select k.*, now(), 'M5.3 duplicate of ' || g.kept
from knowledge_capsules k join gone g on g.id = k.id;

delete from knowledge_capsules
where id in (select id from knowledge_capsules_removed where removed_reason like 'M5.3 duplicate of %');

-- 3. Different cards that shared a term ---------------------------------------------
-- Supreme Court & High Court (and one subordinate-court card)
update knowledge_capsules set title = 'Constitutional Basis of the Supreme Court', glossary_term = 'Constitutional Basis of the Supreme Court'
  where id = '3096361b-340b-496e-9b3c-96d2189ea994';
update knowledge_capsules set glossary_term = 'Constitutional Basis of High Courts'
  where id = 'acb62d7d-aed4-4237-af3f-67532f62494c';
update knowledge_capsules set title = 'Constitutional Basis of Subordinate Courts', glossary_term = 'Constitutional Basis of Subordinate Courts'
  where id = '7de704eb-a085-4163-b5bc-46a648b015fb';

update knowledge_capsules set glossary_term = 'Composition of the Supreme Court'
  where id = 'dd833188-4728-41f7-a0cf-1ad414562d56';
update knowledge_capsules set glossary_term = 'Composition of a High Court'
  where id = '0af1691a-99cf-4a03-8488-f35ac1ed5f92';

update knowledge_capsules set title = 'Appointment of Supreme Court Judges', glossary_term = 'Appointment of Supreme Court Judges'
  where id = '2f491bd0-b31c-4517-a863-6fd71b436aa3';
update knowledge_capsules set glossary_term = 'Appointment of High Court Judges'
  where id = 'f8b74743-294e-45a3-bd5b-63d253e77b19';

update knowledge_capsules set glossary_term = 'Qualifications of Supreme Court Judges'
  where id = 'e8a32394-036f-4b9b-9356-c40f883a2f1b';
update knowledge_capsules set glossary_term = 'Qualifications of High Court Judges'
  where id = '2b8b8264-85e6-4368-850b-2f8d8560f756';

update knowledge_capsules set title = 'Tenure of Supreme Court Judges', glossary_term = 'Tenure of Supreme Court Judges'
  where id = '37ea2276-7221-4d31-bc92-b330e458f65d';
update knowledge_capsules set glossary_term = 'Tenure of High Court Judges'
  where id = 'f790e9af-e54a-4efd-960d-b06421e09f62';

update knowledge_capsules set title = 'Removal of Supreme Court Judges', glossary_term = 'Removal of Supreme Court Judges'
  where id = 'a39d6c52-f64d-4117-b57f-58bb92ddea59';
update knowledge_capsules set glossary_term = 'Removal of High Court Judges'
  where id = 'e97b2ba0-764b-4267-9c89-2b21ba4237ca';

-- Both Independence cards read "Freedom of courts from external influence."
update knowledge_capsules set glossary_term = 'Independence of High Courts',
  glossary_definition = 'Security of tenure and salaries charged to the state''s Consolidated Fund, which protect High Court judges.'
  where id = '4f7147ec-ee3e-461d-bb94-fc56f5a38dc6';

update knowledge_capsules set title = 'Original Jurisdiction of the Supreme Court', glossary_term = 'Original Jurisdiction of the Supreme Court',
  glossary_definition = 'Power to hear disputes between the Centre and the states directly, as the first court (Article 131).'
  where id = '15a8206f-6374-46c9-b421-055e12523990';
update knowledge_capsules set glossary_term = 'Original Jurisdiction of High Courts',
  glossary_definition = 'Power to hear certain cases, such as election petitions and revenue matters, directly as the first court.'
  where id = '2b8a4914-c068-4fd7-b9ea-df61825f07eb';

update knowledge_capsules set title = 'Appellate Jurisdiction of the Supreme Court', glossary_term = 'Appellate Jurisdiction of the Supreme Court',
  glossary_definition = 'Authority to hear appeals from High Courts, as the final court of appeal.'
  where id = 'cb7b75bf-a5d4-4ac6-af30-bddecdfb5720';
update knowledge_capsules set glossary_term = 'Appellate Jurisdiction of High Courts',
  glossary_definition = 'Authority to hear appeals from district and other subordinate courts.'
  where id = 'a1f1a233-ba15-44e5-ba92-856d5524b5a8';

update knowledge_capsules set title = 'Writ Jurisdiction of the Supreme Court', glossary_term = 'Writ Jurisdiction of the Supreme Court',
  glossary_definition = 'Power to issue writs under Article 32, only to enforce Fundamental Rights.'
  where id = 'c050b52a-1b6c-4b12-a0fe-85def93cec6d';
update knowledge_capsules set glossary_term = 'Writ Jurisdiction of High Courts',
  glossary_definition = 'Power to issue writs for Fundamental Rights and for other legal rights too.'
  where id = '4b10570c-5143-4534-a43f-4214dfa55c6f';

update knowledge_capsules set title = 'Supreme Court as a Court of Record', glossary_term = 'Supreme Court as a Court of Record',
  glossary_definition = 'Under Article 129, its records are evidence and it can punish contempt of itself.'
  where id = '94442a42-4538-4e47-9c74-b9d5771a58d5';
update knowledge_capsules set title = 'High Court as a Court of Record', glossary_term = 'High Court as a Court of Record',
  glossary_definition = 'Under Article 215, its records are evidence and it can punish contempt of itself.'
  where id = 'e5043111-f98b-4ba6-b59a-bb48a0d8f489';

-- History
update knowledge_capsules set glossary_term = 'Extremist Phase'
  where id = '42d3fd09-50b6-4d63-9a17-d2a318c9ff67';
update knowledge_capsules set glossary_term = 'British Paramountcy',
  glossary_definition = 'The East India Company''s position as the dominant power in India, won through wars, treaties and alliances.'
  where id = '82e7f090-d9d1-4da3-9475-dd2fc98ff343';

-- Economy
update knowledge_capsules set glossary_term = 'Utility vs Usefulness',
  glossary_definition = 'Utility means satisfying a want, which is not the same as being useful or good for you.'
  where id = '04c23b26-b66d-4342-90e9-550c6bf1056c';

-- State Executive
update knowledge_capsules set glossary_term = 'Appointment of Governor',
  glossary_definition = 'The Governor is appointed by the President (Article 155), not elected.'
  where id = '27ec9e3f-ff13-4653-9873-3211e50a2e60';
update knowledge_capsules set glossary_term = 'Appointment of Advocate General',
  glossary_definition = 'The Advocate General is appointed by the Governor (Article 165).'
  where id = 'e97418db-0732-4d07-b902-6bb0b6c15888';
