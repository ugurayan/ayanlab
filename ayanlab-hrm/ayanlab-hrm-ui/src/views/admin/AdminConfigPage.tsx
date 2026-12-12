import React, { useState } from "react";
import { Card, CardContent, CardHeader, CardTitle } from "../../ui/components/Card";
import { Button } from "../../ui/components/Button";
import { Badge } from "../../ui/components/Badge";
import { RequirePermission } from "../../router/guards";
import { P } from "../../security/permissions";

type ConfigRow = {
  key: string;
  displayName: string;
  value: string;
  type: "integer" | "string" | "json";
};

type PendingChange = {
  id: string;
  proposer: string;
  createdAt: string;
  snapshot: ConfigRow[];
  status: "pending_approval" | "approved" | "rejected";
};

const INITIAL: ConfigRow[] = [
  {
    key: "quiz.default_pass_score",
    displayName: "Default quiz pass score",
    value: "80",
    type: "integer",
  },
  {
    key: "quiz.retake_days",
    displayName: "Quiz retake days",
    value: "7",
    type: "integer",
  },
  {
    key: "attire.types",
    displayName: "Attire types catalog",
    value: '["Black bistro","Black clothes","Business casual","Chef Uniform"]',
    type: "json",
  },
  {
    key: "position.requirements.barista",
    displayName: "Barista position requirements",
    value: '["quiz:barista-overview","attire:black-clothes"]',
    type: "json",
  },
];

export function AdminConfigPage() {
  return (
    <RequirePermission anyOf={[P.settingsRead, P.auditRead]}>
      <AdminConfigInner />
    </RequirePermission>
  );
}

function AdminConfigInner() {
  const [live, setLive] = useState(INITIAL);
  const [draft, setDraft] = useState(INITIAL);
  const [pending, setPending] = useState<PendingChange[]>([]);
  const [message, setMessage] = useState<string | null>(null);

  const submitForFourEye = () => {
    const change: PendingChange = {
      id: `cfg-${Date.now()}`,
      proposer: "Admin A",
      createdAt: new Date().toISOString(),
      snapshot: draft.map((r) => ({ ...r })),
      status: "pending_approval",
    };
    setPending((p) => [change, ...p]);
    setMessage("Change queued for four-eye approval (SoD). Live config unchanged.");
  };

  const approveAsB = (id: string) => {
    const item = pending.find((p) => p.id === id);
    if (!item || item.status !== "pending_approval") return;
    if (item.proposer === "Admin B") {
      setMessage("Same user cannot approve (SoD).");
      return;
    }
    setLive(item.snapshot.map((r) => ({ ...r })));
    setDraft(item.snapshot.map((r) => ({ ...r })));
    setPending((prev) =>
      prev.map((p) => (p.id === id ? { ...p, status: "approved" as const } : p))
    );
    setMessage(`Approved as Admin B · ${item.snapshot.length} keys live`);
  };

  const rejectAsB = (id: string) => {
    setPending((prev) =>
      prev.map((p) => (p.id === id ? { ...p, status: "rejected" as const } : p))
    );
    setMessage(`Rejected change ${id}`);
  };

  return (
    <div className="space-y-6">
      <div>
        <div className="text-2xl font-bold">Admin configuration</div>
        <div className="text-slate-500">
          Quiz thresholds, attire types, position requirements · four-eye (U2-09 / AKIŞ-27)
        </div>
      </div>
      {message && <div className="text-sm text-emerald-700">{message}</div>}

      <Card>
        <CardHeader>
          <CardTitle>Draft (proposer: Admin A)</CardTitle>
        </CardHeader>
        <CardContent className="space-y-4">
          {draft.map((row, idx) => (
            <label key={row.key} className="block space-y-1">
              <div className="text-sm font-semibold text-slate-900">{row.displayName}</div>
              <div className="text-xs text-slate-500">
                {row.key} · {row.type} · live:{" "}
                <span className="font-mono">{live[idx]?.value}</span>
              </div>
              <textarea
                className="w-full rounded-lg border border-slate-200 px-3 py-2 text-sm font-mono"
                rows={row.type === "json" ? 3 : 1}
                value={row.value}
                onChange={(e) => {
                  const value = e.target.value;
                  setDraft((prev) =>
                    prev.map((r, i) => (i === idx ? { ...r, value } : r))
                  );
                }}
              />
            </label>
          ))}
          <Button type="button" onClick={submitForFourEye}>
            Submit for four-eye approval
          </Button>
          <div className="text-xs text-slate-500">
            Save does not go live until a second approver (Admin B) confirms.
          </div>
        </CardContent>
      </Card>

      <Card>
        <CardHeader>
          <CardTitle>Pending four-eye approvals</CardTitle>
        </CardHeader>
        <CardContent className="space-y-3">
          {pending.length === 0 && (
            <div className="text-sm text-slate-500">No pending changes.</div>
          )}
          {pending.map((p) => (
            <div
              key={p.id}
              className="rounded-lg border border-slate-200 p-3 space-y-2"
            >
              <div className="flex flex-wrap items-center justify-between gap-2">
                <div className="text-sm font-semibold">
                  {p.id} · by {p.proposer}
                </div>
                <Badge
                  tone={
                    p.status === "approved"
                      ? "green"
                      : p.status === "rejected"
                        ? "red"
                        : "amber"
                  }
                >
                  {p.status}
                </Badge>
              </div>
              <div className="text-xs text-slate-500">
                {new Date(p.createdAt).toLocaleString()} · {p.snapshot.length} keys
              </div>
              {p.status === "pending_approval" && (
                <div className="flex flex-wrap gap-2">
                  <Button type="button" onClick={() => approveAsB(p.id)}>
                    Approve as Admin B
                  </Button>
                  <Button type="button" variant="secondary" onClick={() => rejectAsB(p.id)}>
                    Reject as Admin B
                  </Button>
                </div>
              )}
            </div>
          ))}
        </CardContent>
      </Card>
    </div>
  );
}
