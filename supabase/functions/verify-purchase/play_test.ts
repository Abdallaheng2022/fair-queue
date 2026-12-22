// Run: deno test supabase/functions/verify-purchase/play_test.ts
import { best, entitlement } from "./play.ts";

const now = new Date("2026-12-22T00:00:00Z");
const later = "2027-01-22T00:00:00Z";
const answer = (state: string, product = "fq_fair_monthly", expiryTime = later, owner?: string) => ({
  subscriptionState: `SUBSCRIPTION_STATE_${state}`,
  lineItems: [{ productId: product, expiryTime }],
  externalAccountIdentifiers: owner ? { obfuscatedExternalAccountId: owner } : undefined,
});
const same = (a: unknown, b: unknown) => {
  if (a !== b) throw new Error(`expected ${b}, got ${a}`);
};

Deno.test("a renewed subscription gives its plan until the new expiry", () => {
  const e = entitlement(answer("ACTIVE", "fq_fair_monthly", later, "org1"), "t", "org1", now);
  same(e?.plan, "fair");
  same(e?.until.toISOString(), "2027-01-22T00:00:00.000Z");
});
Deno.test("cancelled but still paid for counts; expired, on hold and past expiry do not", () => {
  same(entitlement(answer("CANCELED"), "t", "org1", now)?.plan, "fair");
  same(entitlement(answer("EXPIRED"), "t", "org1", now), null);
  same(entitlement(answer("ON_HOLD"), "t", "org1", now), null);
  same(entitlement(answer("CANCELED", "fq_fair_monthly", "2026-12-01T00:00:00Z"), "t", "org1", now), null);
});
Deno.test("another organization's purchase or another product is refused", () => {
  same(entitlement(answer("ACTIVE", "fq_fair_monthly", later, "org2"), "t", "org1", now), null);
  same(entitlement(answer("ACTIVE"), "t", "org1", now, "fq_business_monthly"), null);
});
Deno.test("the strongest active plan wins", () => {
  const fair = entitlement(answer("ACTIVE"), "a", "org1", now);
  const senior = entitlement(answer("ACTIVE", "fq_seniority_monthly"), "b", "org1", now);
  same(best([fair, null, senior])?.token, "b");
  same(best([null]), null);
});
