-- Topics that received capsules from several seed batches had overlapping
-- sort_order values (each batch starts at 1), interleaving unrelated cards.
-- Renumber so each batch's cards stay together, in insertion order.
WITH ranked AS (
  SELECT k.id,
         row_number() OVER (
           PARTITION BY k.topic_id
           ORDER BY date_trunc('second', k.created_at), k.sort_order, k.title
         ) AS new_order
  FROM knowledge_capsules k
  JOIN topics t ON t.id = k.topic_id
  JOIN topics p ON p.id = t.parent_id
  JOIN topics r ON r.id = p.parent_id
  WHERE r.name = 'Indian Polity'
    AND t.name IN ('Supreme Court & High Court', 'Constitutional & Non-Constitutional Bodies',
                   'DPSP & Fundamental Duties', 'Parliament', 'Local Government')
)
UPDATE knowledge_capsules k
SET sort_order = ranked.new_order
FROM ranked
WHERE k.id = ranked.id;
