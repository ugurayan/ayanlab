import { useEffect, useState } from "react";
import { useSearchParams } from "react-router-dom";
import { apiRequest } from "../api/client";
import type { ApiResponse } from "../api/types";

/** Access for the signed-in organisation and app, from GET /core/api/entitlements. */
type Entitlement = {
  appId: string;
  status: string;
  canAccess: boolean;
  trialEndsAt: string | null;
  daysLeft: number | null;
};

type PlanPrice = {
  billingPeriod: string;
  amountCents: number | null;
  currency: string | null;
};

/** Catalog row from GET /core/api/profile-subscriptions/catalog. Only public, purchasable plans are listed. */
type CatalogPlan = {
  id: string;
  code: string;
  name: string;
  description: string | null;
  isFree: boolean;
  trialDays: number | null;
  prices: PlanPrice[] | null;
};

const STATUS_LABEL: Record<string, string> = {
  TRIALING: "Free trial",
  ACTIVE: "Active",
  PAST_DUE: "Payment overdue",
  CANCELLED: "Cancelled",
  EXPIRED: "Expired",
  NONE: "No subscription",
};

/** Only http(s) links may be shown as "back to the app". Anything else (javascript:, data:) is dropped. */
function safeHttpUrl(raw: string | null): string | null {
  if (!raw) return null;
  try {
    const u = new URL(raw);
    return u.protocol === "http:" || u.protocol === "https:" ? u.toString() : null;
  } catch {
    return null;
  }
}

function formatPrice(p: PlanPrice): string {
  if (p.amountCents == null) return "Price on request";
  const amount = (p.amountCents / 100).toFixed(2);
  return `${p.currency ?? "USD"} ${amount} / ${p.billingPeriod.toLowerCase()}`;
}

/**
 * Where users land when an app refuses them (HTTP 402) or their trial has ended. It shows the access status and
 * the plans. Payment is not connected yet, so the buy buttons are disabled.
 */
export function SubscriptionPage() {
  const [params] = useSearchParams();
  const appId = params.get("appId") ?? "";
  const returnTo = safeHttpUrl(params.get("returnTo"));
  const [entitlement, setEntitlement] = useState<Entitlement | null>(null);
  const [plans, setPlans] = useState<CatalogPlan[]>([]);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    if (!appId) {
      setError("No app selected.");
      return;
    }
    let alive = true;
    Promise.all([
      apiRequest<Entitlement>("/core/api/entitlements", { searchParams: { appId } }),
      apiRequest<CatalogPlan[]>("/core/api/profile-subscriptions/catalog", {
        searchParams: { appId },
        requireTokens: false,
      }),
    ])
      .then(([ent, cat]: [ApiResponse<Entitlement>, ApiResponse<CatalogPlan[]>]) => {
        if (!alive) return;
        setEntitlement(ent.data ?? null);
        setPlans((cat.data ?? []).filter((p) => !p.isFree));
      })
      .catch((e: Error) => {
        if (alive) setError(e.message);
      });
    return () => {
      alive = false;
    };
  }, [appId]);

  const status = entitlement ? (STATUS_LABEL[entitlement.status] ?? entitlement.status) : "";

  return (
    <section className="page">
      <header className="page-head">
        <div>
          <p className="eyebrow">Subscription</p>
          <h1>Choose your plan</h1>
          {entitlement && (
            <p className="muted">
              {status}
              {entitlement.status === "TRIALING" && entitlement.daysLeft != null
                ? ` · ${entitlement.daysLeft} day(s) left`
                : ""}
            </p>
          )}
        </div>
      </header>

      {error && <p role="alert">{error}</p>}

      {entitlement?.canAccess && returnTo && (
        <p>
          <a href={returnTo}>Back to the app</a>
        </p>
      )}

      <div className="card-grid">
        {plans.map((plan) => (
          <article key={plan.id} className="card">
            <h2>{plan.name}</h2>
            {plan.description && <p className="muted">{plan.description}</p>}
            <ul>
              {(plan.prices ?? []).map((p) => (
                <li key={p.billingPeriod}>{formatPrice(p)}</li>
              ))}
            </ul>
            <button type="button" className="btn" disabled>
              Payment coming soon
            </button>
          </article>
        ))}
      </div>
    </section>
  );
}
