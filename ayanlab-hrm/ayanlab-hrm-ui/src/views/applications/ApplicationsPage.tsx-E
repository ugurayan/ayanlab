import React, { useMemo, useState } from "react";
import { Card, CardContent, CardHeader, CardTitle } from "../../ui/components/Card";
import { Table, Td, Th } from "../../ui/components/Table";
import { Badge } from "../../ui/components/Badge";
import { Button } from "../../ui/components/Button";
import { useApplications } from "../../data/hooks";
import { RequirePermission } from "../../router/guards";
import { useTranslations } from "../../state/i18n";
import { TEXTS } from "./i18n";
import { P } from "../../security/permissions";
import { cn } from "../../lib/cn";

function tone(s: string) {
  switch (s) {
    case "HIRED":
      return "green";
    case "SHORTLISTED":
      return "blue";
    case "REJECTED":
      return "red";
    default:
      return "amber";
  }
}

export function ApplicationsPage() {
  return (
    <RequirePermission anyOf={[P.applicationsRead]}>
      <ApplicationsInner />
    </RequirePermission>
  );
}

type AppRow = {
  id: string;
  shiftId: string;
  workerId: string;
  status: string;
};

function ApplicationsInner() {
  const q = useApplications();
  const copy = useTranslations(TEXTS);
  const [rows, setRows] = useState<AppRow[] | null>(null);
  const [selectedId, setSelectedId] = useState<string | null>(null);
  const [notice, setNotice] = useState<string | null>(null);
  const [declineOpen, setDeclineOpen] = useState(false);
  const [declineReason, setDeclineReason] = useState("Not a fit for this shift");

  const declineReasons = [
    "Not a fit for this shift",
    "Insufficient experience",
    "Scheduling conflict",
    "Position already filled",
    "Other",
  ] as const;

  const data = useMemo(() => {
    if (rows) return rows;
    return ((q.data as AppRow[] | undefined) ?? []).map((a) => ({ ...a }));
  }, [q.data, rows]);

  const selected = data.find((a) => a.id === selectedId) ?? data[0] ?? null;

  const updateStatus = (id: string, status: string, reason?: string) => {
    setRows((prev) => {
      const base = prev ?? ((q.data as AppRow[] | undefined) ?? []).map((a) => ({ ...a }));
      return base.map((row) => (row.id === id ? { ...row, status } : row));
    });
    setNotice(
      status === "HIRED"
        ? `Hired ${id}`
        : `Declined ${id}${reason ? ` · ${reason}` : ""}`
    );
  };

  return (
    <div className="space-y-6">
      <div>
        <div className="text-2xl font-bold">{copy.hero.title}</div>
        <div className="text-slate-500">{copy.hero.subtitle}</div>
      </div>

      <div className="grid gap-4 lg:grid-cols-[minmax(0,1.2fr)_360px]">
        <Card>
          <CardHeader>
            <CardTitle>{copy.table.title}</CardTitle>
          </CardHeader>
          <CardContent>
            {q.isLoading ? (
              <div className="text-slate-500">{copy.table.loading}</div>
            ) : (
              <Table>
                <thead>
                  <tr>
                    <Th>{copy.table.columns.id}</Th>
                    <Th>{copy.table.columns.shift}</Th>
                    <Th>{copy.table.columns.worker}</Th>
                    <Th>{copy.table.columns.status}</Th>
                  </tr>
                </thead>
                <tbody>
                  {data.map((a) => (
                    <tr
                      key={a.id}
                      className={cn(
                        "cursor-pointer hover:bg-slate-50",
                        selected?.id === a.id && "bg-slate-50"
                      )}
                      onClick={() => setSelectedId(a.id)}
                    >
                      <Td className="font-semibold">{a.id}</Td>
                      <Td>{a.shiftId}</Td>
                      <Td>{a.workerId}</Td>
                      <Td>
                        <Badge tone={tone(a.status) as any}>{a.status}</Badge>
                      </Td>
                    </tr>
                  ))}
                </tbody>
              </Table>
            )}
          </CardContent>
        </Card>

        <Card className="h-fit sticky top-4">
          <CardHeader>
            <CardTitle>Applicant decision</CardTitle>
          </CardHeader>
          <CardContent className="space-y-4">
            {selected ? (
              <>
                <div>
                  <div className="text-sm font-semibold text-slate-900">{selected.workerId}</div>
                  <div className="text-xs text-slate-500">
                    Application {selected.id} · Shift {selected.shiftId}
                  </div>
                  <div className="mt-2">
                    <Badge tone={tone(selected.status) as any}>{selected.status}</Badge>
                  </div>
                </div>
                <p className="text-xs text-slate-500">
                  Soft skills and contact details stay on the worker profile. Use Hire / Decline here
                  without leaving the list — sticky actions stay clear of the main nav.
                </p>
                <div className="flex flex-col gap-2">
                  <Button
                    type="button"
                    disabled={selected.status === "HIRED"}
                    onClick={() => updateStatus(selected.id, "HIRED")}
                  >
                    Hire
                  </Button>
                  <Button
                    type="button"
                    variant="secondary"
                    disabled={selected.status === "REJECTED"}
                    onClick={() => setDeclineOpen(true)}
                  >
                    Decline
                  </Button>
                </div>
                {declineOpen && (
                  <div className="space-y-3 rounded-xl border border-slate-200 p-3">
                    <div className="text-xs font-semibold text-slate-700">
                      Decline reason (required)
                    </div>
                    <div className="space-y-1">
                      {declineReasons.map((reason) => (
                        <label
                          key={reason}
                          className="flex cursor-pointer items-center gap-2 rounded-lg px-2 py-1.5 text-xs hover:bg-slate-50"
                        >
                          <input
                            type="radio"
                            name="decline-reason"
                            checked={declineReason === reason}
                            onChange={() => setDeclineReason(reason)}
                          />
                          {reason}
                        </label>
                      ))}
                    </div>
                    <div className="flex gap-2">
                      <Button
                        type="button"
                        onClick={() => {
                          updateStatus(selected.id, "REJECTED", declineReason);
                          setDeclineOpen(false);
                        }}
                      >
                        Confirm decline
                      </Button>
                      <Button
                        type="button"
                        variant="secondary"
                        onClick={() => setDeclineOpen(false)}
                      >
                        Cancel
                      </Button>
                    </div>
                  </div>
                )}
              </>
            ) : (
              <div className="text-xs text-slate-500">Select an application to decide.</div>
            )}
            {notice && <div className="text-xs text-emerald-700">{notice}</div>}
          </CardContent>
        </Card>
      </div>
    </div>
  );
}
