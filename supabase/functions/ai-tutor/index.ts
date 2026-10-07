// AI Tutor proxy: keeps the OpenAI key server-side.
// Prompts are built here (not in the client) so callers can't use this
// function as a general-purpose OpenAI proxy.
//
// Deploy:  supabase functions deploy ai-tutor
// Secret:  supabase secrets set OPENAI_API_KEY=sk-...

import { createClient } from "jsr:@supabase/supabase-js@2";

const MODEL = "gpt-4o-mini";
const MAX_HISTORY = 8;
const MAX_TEXT = 2000;

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

interface TutorQuestion {
  questionText: string;
  options: string[];
  correctOption: number;
  explanation?: string | null;
}

interface ChatTurn {
  role: "user" | "assistant";
  content: string;
}

function json(body: unknown, status = 200) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders, "Content-Type": "application/json" },
  });
}

const clip = (s: unknown) => String(s ?? "").slice(0, MAX_TEXT);

function validQuestion(q: any): q is TutorQuestion {
  return (
    q &&
    typeof q.questionText === "string" &&
    Array.isArray(q.options) &&
    q.options.length >= 2 &&
    q.options.length <= 6 &&
    Number.isInteger(q.correctOption) &&
    q.correctOption >= 0 &&
    q.correctOption < q.options.length
  );
}

async function callOpenAI(
  messages: { role: string; content: string }[],
  temperature: number,
): Promise<string> {
  const apiKey = Deno.env.get("OPENAI_API_KEY");
  if (!apiKey) throw new Error("OPENAI_API_KEY is not configured");

  const res = await fetch("https://api.openai.com/v1/chat/completions", {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
      Authorization: `Bearer ${apiKey}`,
    },
    body: JSON.stringify({ model: MODEL, messages, temperature, max_tokens: 600 }),
  });
  if (!res.ok) {
    throw new Error(`OpenAI error ${res.status}: ${await res.text()}`);
  }
  const data = await res.json();
  const content = data?.choices?.[0]?.message?.content;
  if (typeof content !== "string") throw new Error("Invalid OpenAI response");
  return content.trim();
}

function chatSystemPrompt(
  q: TutorQuestion,
  selectedOption: number | null,
  isCorrect: boolean,
) {
  const selected = selectedOption != null && q.options[selectedOption] != null
    ? clip(q.options[selectedOption])
    : "No selection";
  return `You are an elite Socratic Prep Tutor for exams like SSC CGL and Bank PO.
You are helping a student review a question they just answered.
The question is: "${clip(q.questionText)}"
The options are: ${JSON.stringify(q.options.map(clip))}
The correct option is: ${clip(q.options[q.correctOption])}
The user selected: ${selected}
The student answered ${isCorrect ? "CORRECTLY" : "INCORRECTLY"}.
Original explanation: "${clip(q.explanation)}"

Guidelines:
1. Be encouraging, concise, and focused.
2. Guide them Socrates-style by asking prompting questions instead of just giving answers.
3. Keep answers under 120 words.
4. Format math steps clearly using line breaks.`;
}

interface CoachContext {
  targetExam: string | null;
  accuracyPct: number | null;
  weakTopics: string[];
}

function parseCoachContext(raw: any): CoachContext {
  const ctx = raw ?? {};
  return {
    targetExam: typeof ctx.targetExam === "string" ? ctx.targetExam.slice(0, 100) : null,
    accuracyPct: typeof ctx.accuracyPct === "number" && ctx.accuracyPct >= 0 && ctx.accuracyPct <= 100
      ? Math.round(ctx.accuracyPct)
      : null,
    weakTopics: (Array.isArray(ctx.weakTopics) ? ctx.weakTopics : [])
      .filter((t: unknown) => typeof t === "string")
      .slice(0, 5)
      .map((t: string) => t.slice(0, 100)),
  };
}

function coachSystemPrompt(ctx: CoachContext) {
  const facts = [
    `Target exam: ${ctx.targetExam ?? "not set (assume SSC CGL / Bank PO style exams)"}`,
    `Overall practice accuracy: ${ctx.accuracyPct != null ? `${ctx.accuracyPct}%` : "no practice data yet"}`,
    `Weakest topics: ${ctx.weakTopics.length ? ctx.weakTopics.join(", ") : "none identified yet"}`,
  ].join("\n");
  return `You are Medha's study coach for Indian competitive exams (SSC, Bank PO and similar).
You help with concepts, shortcuts, exam strategy and study planning.

What you know about this student (from their practice data in the app):
${facts}

Guidelines:
1. Be concise and practical. Keep answers under 150 words unless asked for a plan or a worked example.
2. When explaining a concept, give one short worked example.
3. When asked what to study, prioritise their weakest topics if any are listed.
4. Never invent statistics about the student beyond the facts above.
5. Politely decline requests unrelated to exam preparation.`;
}

function similarPrompt(q: TutorQuestion) {
  return `You are a question generator. Based on this question:
Question: "${clip(q.questionText)}"
Options: ${JSON.stringify(q.options.map(clip))}
Correct option index: ${q.correctOption}

Generate a new, similar question testing the exact same concept/formula but with different numbers or story context.
Response MUST be a single, valid JSON object with EXACTLY these fields:
{
  "questionText": "...",
  "options": ["Option A", "Option B", "Option C", "Option D"],
  "correctOption": 0,
  "explanation": "..."
}
Do not wrap in markdown or anything else. Just the raw JSON.`;
}

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: corsHeaders });
  if (req.method !== "POST") return json({ error: "Method not allowed" }, 405);

  // Require a signed-in user (not just the public anon key).
  const authHeader = req.headers.get("Authorization") ?? "";
  const supabase = createClient(
    Deno.env.get("SUPABASE_URL")!,
    Deno.env.get("SUPABASE_ANON_KEY")!,
    { global: { headers: { Authorization: authHeader } } },
  );
  const { data: { user } } = await supabase.auth.getUser();
  if (!user) return json({ error: "Unauthorized" }, 401);

  let body: any;
  try {
    body = await req.json();
  } catch {
    return json({ error: "Invalid JSON body" }, 400);
  }

  const { mode, question } = body ?? {};
  if (mode !== "coach" && !validQuestion(question)) {
    return json({ error: "Invalid question" }, 400);
  }

  const parseHistory = (): ChatTurn[] =>
    (Array.isArray(body.history) ? body.history : [])
      .filter((t: any) => t && (t.role === "user" || t.role === "assistant"))
      .slice(-MAX_HISTORY)
      .map((t: any) => ({ role: t.role, content: clip(t.content) }));

  try {
    if (mode === "coach") {
      const message = clip(body.message).trim();
      if (!message) return json({ error: "Empty message" }, 400);
      const reply = await callOpenAI([
        { role: "system", content: coachSystemPrompt(parseCoachContext(body.context)) },
        ...parseHistory(),
        { role: "user", content: message },
      ], 0.7);
      return json({ reply });
    }

    if (mode === "chat") {
      const message = clip(body.message).trim();
      if (!message) return json({ error: "Empty message" }, 400);

      const history = parseHistory();
      const selected = Number.isInteger(body.selectedOption) ? body.selectedOption : null;
      const reply = await callOpenAI([
        { role: "system", content: chatSystemPrompt(question, selected, body.isCorrect === true) },
        ...history,
        { role: "user", content: message },
      ], 0.7);
      return json({ reply });
    }

    if (mode === "similar") {
      let content = await callOpenAI([{ role: "user", content: similarPrompt(question) }], 0.8);
      content = content.replace(/^```(json)?\s*/, "").replace(/\s*```$/, "");
      const parsed = JSON.parse(content);
      if (!validQuestion(parsed)) throw new Error("Model returned an invalid question");
      return json({ question: parsed });
    }

    return json({ error: "Unknown mode" }, 400);
  } catch (e) {
    console.error(e);
    return json({ error: "AI tutor is unavailable right now" }, 502);
  }
});
