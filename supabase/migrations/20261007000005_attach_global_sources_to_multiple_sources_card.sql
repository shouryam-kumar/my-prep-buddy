-- "Drawn from Multiple Sources" (Salient Features) reuses the existing sources-of-the-
-- Constitution graphic already used by 20 related cards. Only fills an empty image_url.
UPDATE knowledge_capsules
SET image_url = 'global_sources_constitution.png'
WHERE title = 'Drawn from Multiple Sources'
  AND COALESCE(image_url, '') = '';
