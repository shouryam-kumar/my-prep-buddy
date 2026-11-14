// The search itself (M9), shared by search-topics (the app) and the probe
// mode of embed-topics (tuning), so both run exactly the same thing.
//
// Results always include the closest live topics. The only judgement is
// whether the best one is a real match: a name or typo hit scores 0.71 and
// up, everything else 0.66 or below (tool/search_queries.md). Anything short
// of a match is shown as "closeby" and counted as a miss.
import type { SupabaseClient } from "jsr:@supabase/supabase-js@2";
import { correct, vocabulary } from "./spelling.ts";

export const STRONG = 0.70;

export type Hit = { topic_id: string; name: string; score: number; meaning: number; name_match: number };
export type Found = { strength: "match" | "closest"; corrected: string | null; results: Hit[] };
type Model = { run: (input: string, opts: Record<string, unknown>) => Promise<number[]> };

let vocab: Map<string, number> | null = null;
let vocabAt = 0;

async function words(admin: SupabaseClient): Promise<Map<string, number>> {
  if (vocab && Date.now() - vocabAt < 10 * 60 * 1000) return vocab;
  const { data } = await admin.from("topic_embeddings").select("source");
  vocab = vocabulary((data ?? []).map((r: { source: string }) => r.source));
  vocabAt = Date.now();
  return vocab;
}

async function ask(admin: SupabaseClient, model: Model, query: string, user: string | null, count: number) {
  const embedding = await model.run(query, { mean_pool: true, normalize: true });
  const { data, error } = await admin.rpc("search_topics", {
    query_embedding: embedding,
    query_text: query,
    p_user: user,
    match_count: count,
  });
  if (error) throw new Error(error.message);
  return (data ?? []) as Hit[];
}

export async function search(
  admin: SupabaseClient,
  model: Model,
  query: string,
  user: string | null,
  count = 8,
): Promise<Found> {
  let results = await ask(admin, model, query, user, count);
  let corrected: string | null = null;
  // A misspelt word: try the corrected query too and keep it only if it finds
  // a better topic (so a real word we don't happen to use isn't "corrected").
  const fixed = correct(query, await words(admin));
  if (fixed && fixed.toLowerCase() !== query.toLowerCase()) {
    const other = await ask(admin, model, fixed, user, count);
    if ((other[0]?.score ?? 0) > (results[0]?.score ?? 0) + 0.01) {
      results = other;
      corrected = fixed;
    }
  }
  const strength = (results[0]?.score ?? 0) >= STRONG ? "match" : "closest";
  return { strength, corrected, results };
}
