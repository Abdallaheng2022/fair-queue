// Verifies a Google Play subscription for an organization, then sets its plan. Caller must be the org's admin.
// Body {org, product, token}: a new purchase. Body {org, refresh: true}: ask Google again about the
// organization's stored purchases, so a renewed subscription keeps its plan.
// Secrets: GOOGLE_SERVICE_ACCOUNT (JSON key with Play Console access), ANDROID_PACKAGE (com.fairqueue.app).
// DEMO_BILLING=true (local only!) accepts tokens starting with "demo-" without asking Google.
import { createClient } from "npm:@supabase/supabase-js@2";
import { SignJWT, importPKCS8 } from "npm:jose@5";
import { best, entitlement, PLAN_OF, type Entitlement } from "./play.ts";

const DEMO_DAYS = 30;
const cors = { "Access-Control-Allow-Origin": "*", "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type" };
const json = (body: unknown, status = 200) =>
  new Response(JSON.stringify(body), { status, headers: { ...cors, "Content-Type": "application/json" } });

/// OAuth access token for the Android Publisher API from the service account key.
async function googleToken(): Promise<string> {
  const sa = JSON.parse(Deno.env.get("GOOGLE_SERVICE_ACCOUNT")!);
  const now = Math.floor(Date.now() / 1000);
  const jwt = await new SignJWT({ scope: "https://www.googleapis.com/auth/androidpublisher" })
    .setProtectedHeader({ alg: "RS256" }).setIssuer(sa.client_email).setAudience("https://oauth2.googleapis.com/token")
    .setIssuedAt(now).setExpirationTime(now + 3600).sign(await importPKCS8(sa.private_key, "RS256"));
  const r = await fetch("https://oauth2.googleapis.com/token", {
    method: "POST", headers: { "Content-Type": "application/x-www-form-urlencoded" },
    body: new URLSearchParams({ grant_type: "urn:ietf:params:oauth:grant-type:jwt-bearer", assertion: jwt }),
  });
  if (!r.ok) throw new Error(`Google sign-in answered ${r.status}`);
  return (await r.json()).access_token;
}

/// Google's answer about one subscription token; null if Google does not know the token, throws if it cannot answer.
async function playSubscription(token: string, access: string) {
  const pkg = Deno.env.get("ANDROID_PACKAGE") ?? "com.fairqueue.app";
  const r = await fetch(
    `https://androidpublisher.googleapis.com/androidpublisher/v3/applications/${pkg}/purchases/subscriptionsv2/tokens/${encodeURIComponent(token)}`,
    { headers: { Authorization: `Bearer ${access}` } },
  );
  if ([400, 404, 410].includes(r.status)) return null;
  if (!r.ok) throw new Error(`Google Play answered ${r.status}`);
  return await r.json();
}

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return json("ok");
  const { org, product, token, refresh } = await req.json().catch(() => ({}));
  if (!org || (!refresh && (!PLAN_OF[product] || !token))) return json({ error: "invalid input" }, 400);
  const url = Deno.env.get("SUPABASE_URL")!;
  const admin = createClient(url, Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!);
  const { data: user } = await admin.auth.getUser(req.headers.get("Authorization")?.replace("Bearer ", "") ?? "");
  if (!user?.user) return json({ error: "sign in required" }, 401);
  const { data: m } = await admin.from("members").select("role").eq("org_id", org).eq("user_id", user.user.id).maybeSingle();
  if (m?.role !== "admin") return json({ error: "not allowed" }, 403);

  let found: Entitlement | null;
  if (!refresh && token.startsWith("demo-")) {
    if (Deno.env.get("DEMO_BILLING") !== "true") return json({ error: "not allowed" }, 403);
    found = { token, product, plan: PLAN_OF[product], until: new Date(Date.now() + DEMO_DAYS * 86400000) };
  } else {
    if (!Deno.env.get("GOOGLE_SERVICE_ACCOUNT")) return json({ error: "billing not configured" }, 503);
    let tokens = [token];
    if (refresh) {
      const { data, error } = await admin.rpc("org_purchases", { p_org: org });
      if (error) return json({ error: error.message }, 500);
      tokens = data.map((p: { token: string }) => p.token).filter((t: string) => !t.startsWith("demo-"));
      if (!tokens.length) return json({ plan: null });
    }
    try {
      const access = await googleToken();
      const now = new Date();
      found = best(await Promise.all(tokens.map(async (t: string) => {
        const s = await playSubscription(t, access);
        return s && entitlement(s, t, org, now, refresh ? undefined : product);
      })));
    } catch (e) {
      console.error("play verification failed", e);
      return json({ error: "store not reachable" }, 502);
    }
    if (!found) return refresh ? json({ plan: null }) : json({ error: "purchase not valid" }, 402);
  }
  const { error } = await admin.rpc("set_org_plan", {
    p_org: org, p_plan: found.plan, p_until: found.until.toISOString(), p_token: found.token, p_product: found.product,
  });
  if (error) return json({ error: error.message }, 500);
  return json({ plan: found.plan, until: found.until.toISOString() });
});
