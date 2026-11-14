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

// The words we use: topic summaries plus the text of every live card, so a
// typo of a word that only appears inside cards ("erthquakes") is caught too.
// Read once per worker every 10 minutes. About 500 kB of card text in Nov
// 2026; past a few MB this should move to a words table filled at embed time.
async function words(admin: SupabaseClient): Promise<Map<string, number>> {
  if (vocab && Date.now() - vocabAt < 10 * 60 * 1000) return vocab;
  const texts: string[] = [];
  const { data: topics } = await admin.from("topic_embeddings").select("source");
  for (const r of topics ?? []) texts.push((r as { source: string }).source);
  for (let from = 0; ; from += 1000) {
    const { data, error } = await admin.from("knowledge_capsules").select("title, content")
      .eq("content_status", "live").not("content", "is", null).order("id").range(from, from + 999);
    if (error || !data) break;
    for (const r of data as { title: string | null; content: unknown }[]) {
      texts.push(r.title ?? "");
      collect(r.content, texts);
    }
    if (data.length < 1000) break;
  }
  vocab = vocabulary(texts);
  vocabAt = Date.now();
  return vocab;
}

// Only the text values of a card (not its JSON keys).
function collect(v: unknown, out: string[]) {
  if (typeof v === "string") out.push(v);
  else if (Array.isArray(v)) for (const x of v) collect(x, out);
  else if (v && typeof v === "object") for (const x of Object.values(v)) collect(x, out);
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
