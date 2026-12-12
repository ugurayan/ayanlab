import React, { useEffect, useMemo, useState } from "react";
import { Card, CardContent, CardHeader, CardTitle } from "../../ui/components/Card";
import { Badge } from "../../ui/components/Badge";
import { Button } from "../../ui/components/Button";
import { Modal } from "../../ui/components/Modal";
import { RequirePermission } from "../../router/guards";
import { P } from "../../security/permissions";
import {
  claimReviewItem,
  decideReviewItem,
  listReviewItems,
  type ReviewItemDto
} from "../../api/services/domainSlice";

type ReviewType =
  | "attire_photo"
  | "skill_video"
  | "certificate"
  | "employer_shift"
  | "position_application"
  | "employer_org"
  | string;

type ReviewStatus = "queued" | "in_review" | "approved" | "rejected" | "needs_info" | string;

type ReviewItem = {
  id: string;
  itemType: ReviewType;
  subject: string;
  status: ReviewStatus;
  priority: number;
  slaDueAt: string;
};

const REASON_CODES = [
  "INCOMPLETE_PHOTO",
  "WRONG_ATTIRE",
  "DOCUMENT_EXPIRED",
  "SKILL_NOT_DEMONSTRATED",
  "POLICY_VIOLATION",
  "OTHER"
] as const;

const TYPE_FILTERS: Array<ReviewType | "all"> = [
  "all",
  "attire_photo",
  "skill_video",
  "certificate",
  "employer_shift",
  "position_application",
  "employer_org"
];

function tone(status: ReviewStatus) {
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

function mapItem(dto: ReviewItemDto): ReviewItem {
  const type = dto.itemType ?? "unknown";
  const subject =
    dto.payloadKey ??
    (dto.subjectUserId ? `Worker · ${dto.subjectUserId.slice(0, 8)}` : type.replace(/_/g, " "));
  return {
    id: dto.id,
    itemType: type,
    subject,
    status: dto.status,
    priority: dto.priority ?? 1,
    slaDueAt: dto.slaDueAt ?? new Date().toISOString()
  };
}

export function ReviewQueuesPage() {
  return (
    <RequirePermission anyOf={[P.auditRead, P.verificationRead]}>
      <ReviewQueuesInner />
    </RequirePermission>
  );
}

function ReviewQueuesInner() {
  const [items, setItems] = useState<ReviewItem[]>([]);
  const [typeFilter, setTypeFilter] = useState<ReviewType | "all">("all");
  const [active, setActive] = useState<ReviewItem | null>(null);
  const [decisionOpen, setDecisionOpen] = useState(false);
  const [reasonCode, setReasonCode] = useState<string>(REASON_CODES[0]);
  const [note, setNote] = useState("");
  const [auditLog, setAuditLog] = useState<string[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);

  const reload = async () => {
    setLoading(true);
    setError(null);
    try {
      const rows = await listReviewItems();
      setItems((rows ?? []).map(mapItem));
    } catch (e: any) {
      setError(e?.message ?? "Failed to load reviews");
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    void reload();
  }, []);

  const filtered = useMemo(
    () => items.filter((i) => (typeFilter === "all" ? true : i.itemType === typeFilter)),
    [items, typeFilter]
  );

  const claim = async (id: string) => {
    try {
      await claimReviewItem(id);
      setAuditLog((a) => [`claimed ${id}`, ...a]);
      await reload();
    } catch (e: any) {
      setError(e?.response?.data?.error?.message ?? e?.message ?? "Claim failed");
    }
  };

  const decide = async (decision: "approve" | "reject" | "request_info") => {
    if (!active) return;
    try {
      await decideReviewItem(active.id, decision, reasonCode, note || undefined);
      setAuditLog((a) => [
        `${decision} ${active.id} · ${reasonCode}${note ? ` · ${note}` : ""}`,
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
        <div className="text-2xl font-bold">Review queues</div>
        <div className="text-slate-500">
          Attire, skill, certificate, shift, and position approvals · HRM API
        </div>
      </div>

      {loading && <div className="text-sm text-slate-500">Loading…</div>}
      {error && <div className="text-sm text-red-600">{error}</div>}

      <div className="flex flex-wrap gap-2">
        {TYPE_FILTERS.map((t) => (
          <button
            key={t}
            type="button"
            onClick={() => setTypeFilter(t)}
            className={`rounded-full border px-3 py-1 text-xs font-medium ${
              typeFilter === t
                ? "border-action bg-action text-white"
                : "border-slate-200 bg-canvas text-slate-700"
            }`}
          >
            {t === "all" ? "All" : t.replace(/_/g, " ")}
          </button>
        ))}
      </div>

      <div className="grid gap-4 lg:grid-cols-[minmax(0,1.4fr)_320px]">
        <Card>
          <CardHeader>
            <CardTitle>Queue ({filtered.length})</CardTitle>
          </CardHeader>
          <CardContent className="space-y-3">
            {filtered.map((item) => (
              <div
                key={item.id}
                className="flex flex-col gap-3 rounded-xl border border-slate-200 p-4 sm:flex-row sm:items-center sm:justify-between"
              >
                <div>
                  <div className="text-sm font-semibold text-slate-900">{item.subject}</div>
                  <div className="mt-1 flex flex-wrap items-center gap-2 text-xs text-slate-500">
                    <span>{String(item.itemType).replace(/_/g, " ")}</span>
                    <Badge tone={tone(item.status) as any}>{item.status}</Badge>
                    <span>P{item.priority}</span>
                    <span>SLA {new Date(item.slaDueAt).toLocaleString()}</span>
                  </div>
                </div>
                <div className="flex flex-wrap gap-2">
                  {item.status === "queued" && (
                    <Button type="button" variant="secondary" onClick={() => void claim(item.id)}>
                      Claim
                    </Button>
                  )}
                  <Button
                    type="button"
                    onClick={() => {
                      setActive(item);
                      setDecisionOpen(true);
                    }}
                  >
                    Decide
                  </Button>
                </div>
              </div>
            ))}
            {!loading && filtered.length === 0 && (
              <div className="text-sm text-slate-500">No review items.</div>
            )}
          </CardContent>
        </Card>

        <Card className="h-fit">
          <CardHeader>
            <CardTitle>Audit trail</CardTitle>
          </CardHeader>
          <CardContent className="space-y-2">
            {auditLog.length === 0 ? (
              <div className="text-xs text-slate-500">Decisions appear here.</div>
            ) : (
              auditLog.map((line, idx) => (
                <div key={`${line}-${idx}`} className="rounded-lg bg-slate-50 px-3 py-2 text-xs text-slate-700">
                  {line}
                </div>
              ))
            )}
          </CardContent>
        </Card>
      </div>

      <Modal isOpen={decisionOpen} onClose={() => setDecisionOpen(false)} title="Review decision">
        <div className="space-y-4">
          <p className="text-sm text-slate-600">{active?.subject}</p>
          <label className="block text-xs font-semibold text-slate-600">
            Reason code
            <select
              className="mt-1 w-full rounded-lg border border-slate-200 px-3 py-2 text-sm"
              value={reasonCode}
              onChange={(e) => setReasonCode(e.target.value)}
            >
              {REASON_CODES.map((code) => (
                <option key={code} value={code}>
                  {code}
                </option>
              ))}
            </select>
          </label>
          <label className="block text-xs font-semibold text-slate-600">
            Note
            <textarea
              className="mt-1 w-full rounded-lg border border-slate-200 px-3 py-2 text-sm"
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
              Needs info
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
