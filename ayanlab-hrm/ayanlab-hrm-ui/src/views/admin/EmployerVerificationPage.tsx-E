import React, { useEffect, useMemo, useState } from "react";
import { Card, CardContent, CardHeader, CardTitle } from "../../ui/components/Card";
import { Badge } from "../../ui/components/Badge";
import { Button } from "../../ui/components/Button";
import { Modal } from "../../ui/components/Modal";
import { RequirePermission } from "../../router/guards";
import { P } from "../../security/permissions";
import {
  decideEmployerVerification,
  listEmployerVerifications,
  type EmployerVerifDto
} from "../../api/services/domainSlice";

type VerifStatus = "pending" | "queued" | "in_review" | "approved" | "rejected" | "needs_info" | string;

type EmployerVerif = {
  id: string;
  companyName: string;
  taxId: string;
  contactEmail: string;
  status: VerifStatus;
  submittedAt: string;
};

const REASONS = ["INVALID_TAX_ID", "DOCUMENT_MISSING", "ADDRESS_MISMATCH", "OTHER"] as const;

function tone(status: VerifStatus) {
  switch (status) {
    case "approved":
      return "green";
    case "rejected":
      return "red";
    case "needs_info":
      return "yellow";
    case "in_review":
      return "blue";
    default:
      return "amber";
  }
}

function mapRow(dto: EmployerVerifDto): EmployerVerif {
  return {
    id: dto.id,
    companyName: dto.companyName,
    taxId: dto.taxId ?? "—",
    contactEmail: dto.contactEmail ?? "—",
    status: dto.status,
    submittedAt: dto.submittedAt ?? dto.createdAt ?? new Date().toISOString()
  };
}

/** U2-08 · AKIŞ-26 employer org verification queue */
export function EmployerVerificationPage() {
  return (
    <RequirePermission anyOf={[P.verificationRead, P.auditRead, P.settingsRead]}>
      <EmployerVerificationInner />
    </RequirePermission>
  );
}

function EmployerVerificationInner() {
  const [items, setItems] = useState<EmployerVerif[]>([]);
  const [filter, setFilter] = useState<VerifStatus | "all">("all");
  const [active, setActive] = useState<EmployerVerif | null>(null);
  const [decisionOpen, setDecisionOpen] = useState(false);
  const [reason, setReason] = useState<string>(REASONS[0]);
  const [note, setNote] = useState("");
  const [audit, setAudit] = useState<string[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  const reload = async () => {
    setLoading(true);
    setError(null);
    try {
      setItems(((await listEmployerVerifications()) ?? []).map(mapRow));
    } catch (e: any) {
      setError(e?.message ?? "Failed to load verifications");
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    void reload();
  }, []);

  const filtered = useMemo(
    () => items.filter((i) => (filter === "all" ? true : i.status === filter)),
    [items, filter]
  );

  const claim = async (id: string) => {
    try {
      await decideEmployerVerification(id, "in_review");
      setAudit((a) => [`claimed ${id}`, ...a]);
      await reload();
    } catch (e: any) {
      setError(e?.response?.data?.error?.message ?? e?.message ?? "Claim failed");
    }
  };

  const decide = async (decision: "approve" | "reject" | "request_info") => {
    if (!active) return;
    const status =
      decision === "approve" ? "approved" : decision === "reject" ? "rejected" : "needs_info";
    try {
      await decideEmployerVerification(active.id, status, reason, note || undefined);
      setAudit((a) => [
        `${decision} ${active.id} · ${reason}${note ? ` · ${note}` : ""}`,
        ...a
      ]);
      setDecisionOpen(false);
      setActive(null);
      setNote("");
      await reload();
    } catch (e: any) {
      setError(e?.response?.data?.error?.message ?? e?.message ?? "Decision failed");
    }
  };

  return (
    <div className="space-y-6">
      <div>
        <div className="text-2xl font-bold">Employer verification</div>
        <div className="text-slate-500">Org registration documents · AKIŞ-26 · HRM API</div>
      </div>

      {loading && <div className="text-sm text-slate-500">Loading…</div>}
      {error && <div className="text-sm text-red-600">{error}</div>}

      <div className="flex flex-wrap gap-2">
        {(["all", "pending", "in_review", "needs_info", "approved", "rejected"] as const).map((f) => (
          <Button
            key={f}
            type="button"
            variant={filter === f ? "primary" : "secondary"}
            onClick={() => setFilter(f)}
          >
            {f}
          </Button>
        ))}
      </div>

      <Card>
        <CardHeader>
          <CardTitle>Queue</CardTitle>
        </CardHeader>
        <CardContent className="space-y-3">
          {filtered.map((item) => (
            <div
              key={item.id}
              className="flex flex-wrap items-center justify-between gap-3 rounded-lg border border-slate-200 p-3"
            >
              <div>
                <div className="font-semibold text-slate-900">{item.companyName}</div>
                <div className="text-xs text-slate-500">
                  {item.taxId} · {item.contactEmail}
                </div>
              </div>
              <div className="flex items-center gap-2">
                <Badge tone={tone(item.status)}>{item.status}</Badge>
                {(item.status === "pending" || item.status === "queued") && (
                  <Button type="button" variant="secondary" onClick={() => void claim(item.id)}>
                    Claim
                  </Button>
                )}
                {(item.status === "in_review" || item.status === "needs_info") && (
                  <Button
                    type="button"
                    onClick={() => {
                      setActive(item);
                      setDecisionOpen(true);
                    }}
                  >
                    Decide
                  </Button>
                )}
              </div>
            </div>
          ))}
          {!loading && filtered.length === 0 && (
            <div className="text-sm text-slate-500">No items in this filter.</div>
          )}
        </CardContent>
      </Card>

      <Card>
        <CardHeader>
          <CardTitle>Audit (session)</CardTitle>
        </CardHeader>
        <CardContent className="space-y-1 text-xs font-mono text-slate-600">
          {audit.length === 0 ? (
            <div>No decisions yet.</div>
          ) : (
            audit.map((line) => <div key={line}>{line}</div>)
          )}
        </CardContent>
      </Card>

      <Modal
        isOpen={decisionOpen}
        onClose={() => setDecisionOpen(false)}
        title={active ? `Decide · ${active.companyName}` : "Decide"}
      >
        <div className="space-y-3">
          <label className="block text-sm">
            Reason code
            <select
              className="mt-1 w-full rounded-lg border border-slate-200 px-3 py-2"
              value={reason}
              onChange={(e) => setReason(e.target.value)}
            >
              {REASONS.map((r) => (
                <option key={r} value={r}>
                  {r}
                </option>
              ))}
            </select>
          </label>
          <label className="block text-sm">
            Note
            <textarea
              className="mt-1 w-full rounded-lg border border-slate-200 px-3 py-2"
              rows={3}
              value={note}
              onChange={(e) => setNote(e.target.value)}
            />
          </label>
          <div className="flex flex-wrap gap-2">
            <Button type="button" onClick={() => void decide("approve")}>
              Approve
            </Button>
            <Button type="button" variant="secondary" onClick={() => void decide("request_info")}>
              Request info
            </Button>
            <Button type="button" variant="secondary" onClick={() => void decide("reject")}>
              Reject
            </Button>
          </div>
        </div>
      </Modal>
    </div>
  );
}
