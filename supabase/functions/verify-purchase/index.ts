// Verifies a Google Play subscription for an organization, then sets its plan. Caller must be the org's admin.
// Secrets: GOOGLE_SERVICE_ACCOUNT (JSON key with Play Console access), ANDROID_PACKAGE (com.fairqueue.app).
// DEMO_BILLING=true (local only!) accepts tokens starting with "demo-" without asking Google.
import { createClient } from "npm:@supabase/supabase-js@2";
import { SignJWT, importPKCS8 } from "npm:jose@5";

const PLAN_OF: Record<string, string> = {
  fq_fair_monthly: "fair", fq_seniority_monthly: "seniority", fq_business_monthly: "business",
};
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
  return (await r.json()).access_token;
}

/// Expiry of an active Google Play subscription, or null if it is not active or not for this org.
async function playExpiry(token: string, product: string, org: string): Promise<Date | null> {
  const pkg = Deno.env.get("ANDROID_PACKAGE") ?? "com.fairqueue.app";
  const r = await fetch(
    `https://androidpublisher.googleapis.com/androidpublisher/v3/applications/${pkg}/purchases/subscriptionsv2/tokens/${token}`,
    { headers: { Authorization: `Bearer ${await googleToken()}` } },
  );
  if (!r.ok) return null;
  const s = await r.json();
  const active = ["SUBSCRIPTION_STATE_ACTIVE", "SUBSCRIPTION_STATE_IN_GRACE_PERIOD"].includes(s.subscriptionState);
  const item = (s.lineItems ?? []).find((i: { productId: string }) => i.productId === product);
  const owner = s.externalAccountIdentifiers?.obfuscatedExternalAccountId;
  if (!active || !item || (owner && owner !== org)) return null;
  return new Date(item.expiryTime);
}

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return json("ok");
  const { org, product, token } = await req.json().catch(() => ({}));
  if (!org || !PLAN_OF[product] || !token) return json({ error: "invalid input" }, 400);
  const url = Deno.env.get("SUPABASE_URL")!;
  const admin = createClient(url, Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!);
  const { data: user } = await admin.auth.getUser(req.headers.get("Authorization")?.replace("Bearer ", "") ?? "");
  if (!user?.user) return json({ error: "sign in required" }, 401);
  const { data: m } = await admin.from("members").select("role").eq("org_id", org).eq("user_id", user.user.id).maybeSingle();
  if (m?.role !== "admin") return json({ error: "not allowed" }, 403);

  let until: Date | null;
  if (token.startsWith("demo-")) {
    if (Deno.env.get("DEMO_BILLING") !== "true") return json({ error: "not allowed" }, 403);
    until = new Date(Date.now() + DEMO_DAYS * 86400000);
  } else {
    if (!Deno.env.get("GOOGLE_SERVICE_ACCOUNT")) return json({ error: "billing not configured" }, 503);
    try {
      until = await playExpiry(token, product, org);
    } catch (e) {
      console.error("play verification failed", e);
      return json({ error: "purchase not valid" }, 402);
    }
    if (!until) return json({ error: "purchase not valid" }, 402);
  }
  const { error } = await admin.rpc("set_org_plan", {
    p_org: org, p_plan: PLAN_OF[product], p_until: until.toISOString(), p_token: token, p_product: product,
  });
  if (error) return json({ error: error.message }, 500);
  return json({ plan: PLAN_OF[product], until: until.toISOString() });
});
