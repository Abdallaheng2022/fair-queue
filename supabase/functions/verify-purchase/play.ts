// Reads Google Play subscription answers (purchases.subscriptionsv2); pure, so it can be tested without Google.

/// Plan of each store product.
export const PLAN_OF: Record<string, string> = {
  fq_fair_monthly: "fair", fq_seniority_monthly: "seniority", fq_business_monthly: "business",
};
const PLAN_ORDER = ["fair", "seniority", "business"];

// A cancelled subscription is still paid for until it expires.
const ENTITLED = ["SUBSCRIPTION_STATE_ACTIVE", "SUBSCRIPTION_STATE_IN_GRACE_PERIOD", "SUBSCRIPTION_STATE_CANCELED"];

/// What a store token gives an organization right now.
export type Entitlement = { token: string; product: string; plan: string; until: Date };

// deno-lint-ignore no-explicit-any
type StoreAnswer = any;

/// The paid plan in a store answer, or null if it is not paid for now, not ours, or bought for another org.
/// With `product`, only that product counts.
export function entitlement(s: StoreAnswer, token: string, org: string, now: Date, product?: string): Entitlement | null {
  const owner = s.externalAccountIdentifiers?.obfuscatedExternalAccountId;
  if (!ENTITLED.includes(s.subscriptionState) || (owner && owner !== org)) return null;
  for (const item of s.lineItems ?? []) {
    const plan = PLAN_OF[item.productId];
    const until = new Date(item.expiryTime);
    if (plan && (!product || item.productId === product) && until > now) {
      return { token, product: item.productId, plan, until };
    }
  }
  return null;
}

/// The strongest plan among several, or null when there is none.
export function best(list: (Entitlement | null)[]): Entitlement | null {
  return list.filter((e) => e !== null)
    .sort((a, b) => PLAN_ORDER.indexOf(b.plan) - PLAN_ORDER.indexOf(a.plan) || +b.until - +a.until)[0] ?? null;
}
