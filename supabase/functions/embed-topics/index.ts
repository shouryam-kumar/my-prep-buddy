// Embeds live topics for search (M9). For each topic it writes a short
// summary (the topic's place in the tree, its name, bundle titles and card
// titles), embeds it with gte-small and stores it in topic_embeddings. A topic
// whose summary hasn't changed is skipped, so it's safe to run again after
// every content flip.
//
// Server use only: the caller must send a service-role or secret key. It handles a
// limited number of topics per call (server functions have a time limit), and
// reports how many are left, so a script calls it until `remaining` is 0:
//
//   curl -X POST $URL/functions/v1/embed-topics -H "Authorization: Bearer $SERVICE_ROLE" -d '{"limit":5}'
import { createClient } from "jsr:@supabase/supabase-js@2";
import { search } from "../_shared/search.ts";

declare const Supabase: {
  ai: { Session: new (model: string) => { run: (input: string, opts: Record<string, unknown>) => Promise<number[]> } };
};

const url = Deno.env.get("SUPABASE_URL")!;
const serviceKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!;
const admin = createClient(url, serviceKey, { auth: { persistSession: false, autoRefreshToken: false } });
const model = new Supabase.ai.Session("gte-small");

const MAX_CHARS = 1800; // gte-small reads about 512 tokens

const json = (body: unknown, status = 200) =>
  new Response(JSON.stringify(body), { status, headers: { "Content-Type": "application/json" } });

type Topic = { id: string; parent_id: string | null; name: string };

Deno.serve(async (req) => {
  // Only a service-role or secret key may run this: such a key can use the
  // admin API, which an app user's token or the public key cannot.
  const bearer = (req.headers.get("Authorization") ?? "").replace(/^Bearer\s+/i, "");
  if (!bearer) return json({ error: "Not allowed." }, 403);
  if (bearer !== serviceKey) {
    const probe = createClient(url, bearer, { auth: { persistSession: false, autoRefreshToken: false } });
    const { error } = await probe.auth.admin.listUsers({ page: 1, perPage: 1 });
    if (error) return json({ error: "Not allowed." }, 403);
  }
  let body: { limit?: number; probe?: string[] } = {};
  try {
    body = (await req.json()) ?? {};
  } catch (_) { /* defaults */ }

  // Probe mode (tuning, M9.5): run test searches through the same code as the
  // app and return the raw scores, without logging misses.
  // {"probe": ["stoicism", "monsoon rains", …]} (6 per call)
  if (Array.isArray(body.probe)) {
    const out: Record<string, unknown> = {};
    for (const q of body.probe.slice(0, 6)) {
      const query = String(q).trim().replace(/\s+/g, " ").slice(0, 100);
      try {
        const f = await search(admin, model, query, null, 3);
        out[query] = [
          `${f.strength}${f.corrected ? ` (as "${f.corrected}")` : ""}`,
          ...f.results.map((r) => `${r.name} | score ${r.score.toFixed(3)} meaning ${r.meaning.toFixed(3)} name ${r.name_match.toFixed(2)}`),
        ];
      } catch (e) {
        out[query] = { error: (e as Error).message };
      }
    }
    return json(out);
  }

  // Embedding is heavy for a server function: a few topics per call.
  const limit = Math.min(Math.max(Number(body.limit) || 5, 1), 10);

  const [{ data: topics, error: e1 }, { data: bundles, error: e2 }, { data: done, error: e3 }] = await Promise.all([
    admin.from("topics").select("id, parent_id, name").eq("is_active", true),
    admin.from("card_bundles").select("topic_id, level, position, title, knowledge_capsules(title, position_in_bundle)")
      .eq("status", "live"),
    admin.from("topic_embeddings").select("topic_id, source"),
  ]);
  const err = e1 ?? e2 ?? e3;
  if (err) return json({ error: err.message }, 500);

  const byId = new Map((topics as Topic[]).map((t) => [t.id, t]));
  const path = (t: Topic) => {
    const names: string[] = [];
    for (let p = t.parent_id ? byId.get(t.parent_id) : undefined; p; p = p.parent_id ? byId.get(p.parent_id) : undefined) {
      names.unshift(p.name);
    }
    return names.filter((n) => n !== "General Studies").join(" > ");
  };

  // One summary per live topic.
  const perTopic = new Map<string, { b: string[]; c: string[] }>();
  const sorted = [...(bundles ?? [])].sort((a, b) => a.level - b.level || a.position - b.position);
  for (const b of sorted) {
    const entry = perTopic.get(b.topic_id) ?? { b: [], c: [] };
    entry.b.push(b.title);
    const caps = [...((b.knowledge_capsules ?? []) as { title: string; position_in_bundle: number }[])]
      .sort((x, y) => x.position_in_bundle - y.position_in_bundle);
    for (const c of caps) if (c.title && !entry.c.includes(c.title)) entry.c.push(c.title);
    perTopic.set(b.topic_id, entry);
  }
  const summaries: { id: string; source: string }[] = [];
  for (const [id, { b, c }] of perTopic) {
    const t = byId.get(id);
    if (!t) continue;
    const where = path(t);
    const source = `${t.name}.${where ? ` Part of ${where}.` : ""} Covers: ${b.join("; ")}. Cards: ${c.join("; ")}.`
      .slice(0, MAX_CHARS);
    summaries.push({ id, source });
  }

  const have = new Map((done ?? []).map((d) => [d.topic_id, d.source]));
  const todo = summaries.filter((s) => have.get(s.id) !== s.source);
  const batch = todo.slice(0, limit);

  for (const s of batch) {
    const embedding = await model.run(s.source, { mean_pool: true, normalize: true });
    const { error } = await admin.from("topic_embeddings").upsert({
      topic_id: s.id,
      source: s.source,
      embedding: JSON.stringify(embedding),
      model: "gte-small",
      updated_at: new Date().toISOString(),
    });
    if (error) return json({ error: error.message, embedded: batch.indexOf(s) }, 500);
  }

  return json({ live_topics: summaries.length, embedded: batch.length, remaining: todo.length - batch.length });
});
