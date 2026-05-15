-- ====================================================================
-- EXAM PREP OS - UNIVERSAL PUBLIC CURRICULUM ACCESS MIGRATION
-- ====================================================================
-- Replaces restrictive authenticated-only Select rules with Universal Public
-- rules to guarantee seamless read access for unauthenticated guest client streams.

DROP POLICY IF EXISTS "Authenticated users can view topics" ON topics;
DROP POLICY IF EXISTS "Universally readable capsules" ON knowledge_capsules;

CREATE POLICY "Universally readable topics" ON topics FOR SELECT USING (true);
CREATE POLICY "Universally readable capsules" ON knowledge_capsules FOR SELECT USING (true);
