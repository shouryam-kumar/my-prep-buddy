// Password sign-in and password reset by username (M8.2).
//
// The app sends a username (and a password for sign-in); this function finds
// the account and signs in or sends the reset email on the server, so the
// account's email or phone never reaches the app. Every failure looks the
// same and takes at least the same time, so it can't be used to find out
// which usernames exist. Failed sign-ins are counted per username and
// limited (5 in 15 minutes).
import { createClient } from "jsr:@supabase/supabase-js@2";

const url = Deno.env.get("SUPABASE_URL")!;
const anonKey = Deno.env.get("SUPABASE_ANON_KEY")!;
const admin = createClient(url, Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!, {
  auth: { persistSession: false, autoRefreshToken: false },
});

const MAX_FAILS = 5;
const WINDOW_MINUTES = 15;
const MIN_REPLY_MS = 700;
const USERNAME = /^[a-z0-9._]{3,20}$/;

const headers = {
  "Content-Type": "application/json",
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
};
const reply = (status: number, body: unknown) => new Response(JSON.stringify(body), { status, headers });

/** The sign-in identifiers of the account with this username, if any. */
async function accountFor(username: string): Promise<{ email?: string; phone?: string } | null> {
  const { data } = await admin.from("profiles").select("id").eq("username", username).maybeSingle();
  if (!data) return null;
  const { data: found } = await admin.auth.admin.getUserById(data.id);
  const user = found?.user;
  if (!user) return null;
  return { email: user.email || undefined, phone: user.phone || undefined };
}

async function signIn(username: string, password: string, ip: string | null): Promise<Response> {
  const since = new Date(Date.now() - WINDOW_MINUTES * 60_000).toISOString();
  const { count } = await admin
    .from("username_auth_attempts")
    .select("id", { count: "exact", head: true })
    .eq("username", username)
    .gte("at", since);
  if ((count ?? 0) >= MAX_FAILS) return reply(429, { error: "too_many" });

  const account = await accountFor(username);
  if (account && (account.email || account.phone)) {
    const res = await fetch(`${url}/auth/v1/token?grant_type=password`, {
      method: "POST",
      headers: { apikey: anonKey, "Content-Type": "application/json" },
      body: JSON.stringify(account.email ? { email: account.email, password } : { phone: account.phone, password }),
    });
    if (res.ok) {
      const session = await res.json();
      return reply(200, { access_token: session.access_token, refresh_token: session.refresh_token });
    }
  }
  await admin.from("username_auth_attempts").insert({ username, ip });
  return reply(401, { error: "invalid" });
}

async function sendReset(username: string): Promise<Response> {
  const account = await accountFor(username);
  if (account?.email) {
    await fetch(`${url}/auth/v1/recover`, {
      method: "POST",
      headers: { apikey: anonKey, "Content-Type": "application/json" },
      body: JSON.stringify({ email: account.email }),
    });
  }
  // The same answer whether or not there's an account (or an email on it).
  return reply(200, { ok: true });
}

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers });
  const started = Date.now();
  let response: Response;
  try {
    const body = await req.json().catch(() => ({}));
    const username = String(body.username ?? "").trim().toLowerCase();
    const ip = req.headers.get("x-forwarded-for")?.split(",")[0]?.trim() ?? null;
    if (body.action === "reset") {
      response = USERNAME.test(username) ? await sendReset(username) : reply(200, { ok: true });
    } else if (body.action === "sign_in" && USERNAME.test(username) && typeof body.password === "string" && body.password) {
      response = await signIn(username, body.password, ip);
    } else {
      response = reply(401, { error: "invalid" });
    }
  } catch (e) {
    console.error("username-auth", e);
    response = reply(401, { error: "invalid" });
  }
  // Even out the time, so a missing username isn't quicker than a wrong password.
  const wait = MIN_REPLY_MS - (Date.now() - started);
  if (wait > 0) await new Promise((r) => setTimeout(r, wait));
  return response;
});
