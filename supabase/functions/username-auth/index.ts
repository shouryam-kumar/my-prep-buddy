// Password sign-in and password reset by username (M8.2).
//
// The app sends a username (and a password for sign-in); this function finds
// the account and signs in or sends the reset email on the server, so the
// account's email or phone never reaches the app. Every failure looks the
// same and takes at least the same time, so it can't be used to find out
// which usernames exist.
//
// Tries are limited in two ways: 5 failures in 15 minutes per username from
// one address (so a stranger can't lock someone out everywhere), and 20 per
// username from all addresses together. The address comes from a header a
// caller can fake, so the per-username cap is what really bounds guessing:
// at most 20 passwords per account per 15 minutes. A locked-out person can
// still sign in with email, phone or Google. Each try is written down before
// the password is checked, so tries sent all at once still count; a
// successful one is removed again. If the tries can't be written down or
// counted, the function refuses rather than skipping the limit.
//
// Reset emails are limited too: 3 per username per hour, so nobody can flood
// someone's inbox through "forgot password".
//
// Timing: a real username also costs a password check. So a missing one gets
// a dummy check of the same kind, and every reply is held to at least 1.5 s
// plus a little random time, so how long a reply takes says nothing about
// whether the username exists.
//
// Known limit: Supabase's own sign-in limit is per address, and every
// username sign-in reaches it from this function, so it's shared by all
// username sign-ins. Fine at today's size; revisit with many users.
import { createClient } from "jsr:@supabase/supabase-js@2";

const url = Deno.env.get("SUPABASE_URL")!;
const anonKey = Deno.env.get("SUPABASE_ANON_KEY")!;
const admin = createClient(url, Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!, {
  auth: { persistSession: false, autoRefreshToken: false },
});

const MAX_PER_ADDRESS = 5;
const MAX_PER_USERNAME = 20;
const WINDOW_MINUTES = 15;
const MAX_RESETS_PER_HOUR = 3;
const MIN_REPLY_MS = 1500;
const JITTER_MS = 300;
const USERNAME = /^[a-z0-9._]{3,20}$/;
// The .invalid domain is reserved and never used, so no account has it.
const NO_ACCOUNT_EMAIL = "no-account@medha.invalid";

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
  // Write the try down first, then count, so tries sent together all count.
  const { data: attempt } = await admin
    .from("username_auth_attempts").insert({ username, ip, kind: "sign_in" }).select("id").single();
  // If the try can't be written down, the limit can't hold: refuse.
  if (!attempt) return reply(401, { error: "invalid" });
  // Old tries aren't needed after a day.
  const dayAgo = new Date(Date.now() - 86_400_000).toISOString();
  await admin.from("username_auth_attempts").delete().eq("username", username).lt("at", dayAgo);
  const since = new Date(Date.now() - WINDOW_MINUTES * 60_000).toISOString();
  const recent = () =>
    admin.from("username_auth_attempts").select("id", { count: "exact", head: true })
      .eq("username", username).eq("kind", "sign_in").gte("at", since);
  const [here, all] = await Promise.all([
    ip ? recent().eq("ip", ip) : recent().is("ip", null),
    recent(),
  ]);
  // If the tries can't be counted, the limit can't hold: refuse.
  if (here.error || all.error || here.count == null || all.count == null) return reply(429, { error: "too_many" });
  if (here.count > MAX_PER_ADDRESS || all.count > MAX_PER_USERNAME) return reply(429, { error: "too_many" });

  const account = await accountFor(username);
  // No account: the password is checked against an address that can't
  // exist, so both cases do the same work and take about the same time.
  const login = account?.email
    ? { email: account.email, password }
    : account?.phone
    ? { phone: account.phone, password }
    : { email: NO_ACCOUNT_EMAIL, password };
  const res = await fetch(`${url}/auth/v1/token?grant_type=password`, {
    method: "POST",
    headers: { apikey: anonKey, "Content-Type": "application/json" },
    body: JSON.stringify(login),
  });
  const real = Boolean(account?.email || account?.phone);
  if (real && res.ok) {
    const session = await res.json();
    // A successful sign-in doesn't count against the limit.
    await admin.from("username_auth_attempts").delete().eq("id", attempt.id);
    return reply(200, { access_token: session.access_token, refresh_token: session.refresh_token });
  }
  await res.body?.cancel();
  return reply(401, { error: "invalid" });
}

async function sendReset(username: string, ip: string | null): Promise<Response> {
  // Write the request down first, then count; past the limit, send nothing
  // (the reply is the same either way).
  const { data: attempt } = await admin
    .from("username_auth_attempts").insert({ username, ip, kind: "reset" }).select("id").single();
  if (!attempt) return reply(200, { ok: true });
  // Old requests aren't needed after a day.
  const dayAgo = new Date(Date.now() - 86_400_000).toISOString();
  await admin.from("username_auth_attempts").delete().eq("username", username).lt("at", dayAgo);
  const hourAgo = new Date(Date.now() - 3_600_000).toISOString();
  const { count, error } = await admin
    .from("username_auth_attempts").select("id", { count: "exact", head: true })
    .eq("username", username).eq("kind", "reset").gte("at", hourAgo);
  if (error || count == null || count > MAX_RESETS_PER_HOUR) return reply(200, { ok: true });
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
      response = USERNAME.test(username) ? await sendReset(username, ip) : reply(200, { ok: true });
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
  const wait = MIN_REPLY_MS + Math.random() * JITTER_MS - (Date.now() - started);
  if (wait > 0) await new Promise((r) => setTimeout(r, wait));
  return response;
});
