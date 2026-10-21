-- Card text fixes found while drawing batches 25, 27 and 28:
--   * Firoz Shah Kotla: only one Ashokan pillar (from Topra) stands at the site; the other one he
--     moved (from Meerut) is on the Delhi Ridge.
--   * Nyaya School: Nyaya counts four means of valid knowledge; the card left out comparison.
--   * The Moon: at 384,000 km light takes about 1.28 s, not 1.26 s; and in synchronous rotation the
--     rotation and revolution periods are equal, not "nearly equal".
-- Each replacement must find its old text in exactly that card, or nothing changes.
DO $$
DECLARE n int;
BEGIN
  UPDATE knowledge_capsules SET deep_dive_text = replace(deep_dive_text,
    'Firoz Shah also transported and erected Ashokan pillars within the site',
    'Firoz Shah also brought an Ashokan pillar from Topra and erected it within the site')
  WHERE id = '8eaed001-762e-43ee-b629-8ceefdeecf88'
    AND strpos(deep_dive_text, 'Firoz Shah also transported and erected Ashokan pillars within the site') > 0;
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> 1 THEN RAISE EXCEPTION 'Firoz Shah Kotla text not found'; END IF;

  UPDATE knowledge_capsules SET deep_dive_text = replace(deep_dive_text,
    'through perception, inference and testimony',
    'through perception, inference, comparison and testimony')
  WHERE id = '5e2fc424-2ddd-4323-8f6f-e98d7247ffdb'
    AND strpos(deep_dive_text, 'through perception, inference and testimony') > 0;
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> 1 THEN RAISE EXCEPTION 'Nyaya School text not found'; END IF;

  UPDATE knowledge_capsules SET deep_dive_text = replace(replace(deep_dive_text,
    'Moonlight takes around 1.26 seconds to reach Earth',
    'Moonlight takes around 1.28 seconds to reach Earth'),
    'its rotation period and revolution period are nearly equal',
    'its rotation period and revolution period are equal')
  WHERE id = '6021368f-8149-461b-ba8f-d557537710f8'
    AND strpos(deep_dive_text, 'Moonlight takes around 1.26 seconds to reach Earth') > 0
    AND strpos(deep_dive_text, 'its rotation period and revolution period are nearly equal') > 0;
  GET DIAGNOSTICS n = ROW_COUNT;
  IF n <> 1 THEN RAISE EXCEPTION 'The Moon text not found'; END IF;
END $$;
