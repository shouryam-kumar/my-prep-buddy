// Search by meaning (M9). The app sends what the reader typed; we embed it
// with Supabase's built-in gte-small model (nothing leaves Supabase), ask the
// database for the closest live topics, and say how good the best match is:
//
//   match    a topic that is clearly what they asked for
//   closest  we don't have it; these are the nearest topics we do have
//   none     nothing close; the app suggests topics from their interests
//
// Anything short of a match is counted in search_misses, which becomes the
// list of topics to write next. Only signed-in readers can search.
import { createClient } from "jsr:@supabase/supabase-js@2";

declare const Supabase: {
  ai: { Session: new (model: string) => { run: (input: string, opts: Record<string, unknown>) => Promise<number[]> } };
};

const url = Deno.env.get("SUPABASE_URL")!;
const anonKey = Deno.env.get("SUPABASE_ANON_KEY")!;
const admin = createClient(url, Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!, {
  auth: { persistSession: false, autoRefreshToken: false },
});
const model = new Supabase.ai.Session("gte-small");

// Tuned 14 Nov on 24 test searches (tool/search_queries.md): name or typo
// hits score 0.71+, topics we cover by meaning only and near misses 0.61–0.66,
// far-off asks 0.56–0.59. Re-tune as subjects are added.
const STRONG = 0.70;
const WEAK = 0.60;

const json = (body: unknown, status = 200) =>
  new Response(JSON.stringify(body), { status, headers: { "Content-Type": "application/json" } });

Deno.serve(async (req) => {
  if (req.method !== "POST") return json({ error: "POST only" }, 405);

  const auth = req.headers.get("Authorization") ?? "";
  const asUser = createClient(url, anonKey, {
    global: { headers: { Authorization: auth } },
    auth: { persistSession: false, autoRefreshToken: false },
  });
  const { data: { user } } = await asUser.auth.getUser();
  if (!user) return json({ error: "Sign in to search." }, 401);

  let q = "";
  try {
    q = String((await req.json())?.q ?? "");
  } catch (_) { /* empty or bad body: treated as an empty search */ }
  const query = q.trim().replace(/\s+/g, " ").slice(0, 100);
  if (query.length < 2) return json({ strength: "none", results: [] });

  const embedding = await model.run(query, { mean_pool: true, normalize: true });
  const { data, error } = await admin.rpc("search_topics", {
    query_embedding: embedding,
    query_text: query,
    p_user: user.id,
    match_count: 8,
  });
  if (error) {
    console.error("search_topics failed", error.message);
    return json({ error: "Search is unavailable right now." }, 500);
  }

  const results = (data ?? []) as { topic_id: string; name: string; score: number }[];
  const best = results[0]?.score ?? 0;
  const strength = best >= STRONG ? "match" : best >= WEAK ? "closest" : "none";
  if (strength !== "match") {
    const { error: logError } = await admin.rpc("log_search_miss", {
      p_query: query,
      p_best: results[0]?.topic_id ?? null,
      p_score: best,
    });
    if (logError) console.error("log_search_miss failed", logError.message);
  }

  return json({
    strength,
    results: results.map((r) => ({ topic_id: r.topic_id, name: r.name, score: Math.round(r.score * 1000) / 1000 })),
  });
});
