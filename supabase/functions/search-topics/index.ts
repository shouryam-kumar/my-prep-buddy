// Search by meaning (M9). The app sends what the reader typed; we embed it
// with Supabase's built-in gte-small model (nothing leaves Supabase) and
// return the closest live topics (_shared/search.ts), saying whether the best
// one is a real match:
//
//   match    a topic that is clearly what they asked for
//   closest  no such topic; these are the closeby topics we do have
//
// A misspelt query is corrected when that finds a better topic, and the app
// says what it searched for. Anything short of a match is counted in
// search_misses, the list of topics to write next. Only signed-in readers can
// search.
import { createClient } from "jsr:@supabase/supabase-js@2";
import { search } from "../_shared/search.ts";

declare const Supabase: {
  ai: { Session: new (model: string) => { run: (input: string, opts: Record<string, unknown>) => Promise<number[]> } };
};

const url = Deno.env.get("SUPABASE_URL")!;
const anonKey = Deno.env.get("SUPABASE_ANON_KEY")!;
const admin = createClient(url, Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!, {
  auth: { persistSession: false, autoRefreshToken: false },
});
const model = new Supabase.ai.Session("gte-small");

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
  if (query.length < 2) return json({ strength: "closest", corrected: null, results: [] });

  let found;
  try {
    found = await search(admin, model, query, user.id);
  } catch (e) {
    console.error("search failed", (e as Error).message);
    return json({ error: "Search is unavailable right now." }, 500);
  }
  const { strength, corrected, results } = found;
  if (strength !== "match") {
    const { error: logError } = await admin.rpc("log_search_miss", {
      p_query: query,
      p_best: results[0]?.topic_id ?? null,
      p_score: results[0]?.score ?? 0,
    });
    if (logError) console.error("log_search_miss failed", logError.message);
  }

  return json({
    strength,
    corrected,
    results: results.map((r) => ({ topic_id: r.topic_id, name: r.name, score: Math.round(r.score * 1000) / 1000 })),
  });
});
