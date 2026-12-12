import React, { useState } from "react";
import { Card, CardContent, CardHeader, CardTitle } from "../../ui/components/Card";
import { Badge } from "../../ui/components/Badge";
import { Button } from "../../ui/components/Button";
import { RequirePermission } from "../../router/guards";
import { P } from "../../security/permissions";

type FavWorker = {
  id: string;
  name: string;
  role: string;
  rating: number;
  eligible: boolean;
  invited: boolean;
};

const MOCK: FavWorker[] = [
  {
    id: "fw-1",
    name: "Alex Worker",
    role: "Barista",
    rating: 4.9,
    eligible: true,
    invited: false,
  },
  {
    id: "fw-2",
    name: "Sam Eligible",
    role: "Waiter",
    rating: 4.7,
    eligible: true,
    invited: true,
  },
  {
    id: "fw-3",
    name: "Not Eligible Ned",
    role: "Bartender",
    rating: 4.2,
    eligible: false,
    invited: false,
  },
];

/** U2-12 · AKIŞ-30 favorites / re-invite */
export function FavoritesPage() {
  return (
    <RequirePermission anyOf={[P.workersRead, P.applicationsRead]}>
      <FavoritesInner />
    </RequirePermission>
  );
}

function FavoritesInner() {
  const [workers, setWorkers] = useState(MOCK);
  const [message, setMessage] = useState<string | null>(null);
  const eligible = workers.filter((w) => w.eligible);

  return (
    <div className="space-y-6">
      <div>
        <div className="text-2xl font-bold">Favorite workers</div>
        <div className="text-slate-500">
          Re-invite eligible past workers (mock · AKIŞ-30)
        </div>
      </div>
      {message && <div className="text-sm text-emerald-700">{message}</div>}

      <Card>
        <CardHeader>
          <CardTitle>Eligible only</CardTitle>
        </CardHeader>
        <CardContent className="space-y-3">
          {eligible.map((w) => (
            <div
              key={w.id}
              className="flex flex-wrap items-center justify-between gap-3 rounded-lg border border-slate-200 p-3"
            >
              <div>
                <div className="font-semibold">{w.name}</div>
                <div className="text-xs text-slate-500">
                  {w.role} · ★ {w.rating.toFixed(1)}
                </div>
              </div>
              <div className="flex items-center gap-2">
                {w.invited ? (
                  <Badge tone="green">Invited</Badge>
                ) : (
                  <Button
                    type="button"
                    onClick={() => {
                      setWorkers((prev) =>
                        prev.map((x) => (x.id === w.id ? { ...x, invited: true } : x))
                      );
                      setMessage(`Invited ${w.name} again`);
                    }}
                  >
                    Invite again
                  </Button>
                )}
              </div>
            </div>
          ))}
          {eligible.length === 0 && (
            <div className="text-sm text-slate-500">No eligible favorites.</div>
          )}
        </CardContent>
      </Card>
    </div>
  );
}
