import React, { useEffect, useState } from "react";
import { Card, CardContent, CardHeader, CardTitle } from "../../ui/components/Card";
import { Button } from "../../ui/components/Button";
import { Badge } from "../../ui/components/Badge";
import { RequirePermission } from "../../router/guards";
import { P } from "../../security/permissions";
import {
  inviteFavorite,
  listFavorites,
  removeFavorite,
  type FavoriteDto
} from "../../api/services/domainSlice";

export function FavoritesPage() {
  return (
    <RequirePermission anyOf={[P.applicationsRead, P.workersRead]}>
      <FavoritesInner />
    </RequirePermission>
  );
}

function FavoritesInner() {
  const [rows, setRows] = useState<FavoriteDto[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const [message, setMessage] = useState<string | null>(null);

  const reload = async () => {
    setLoading(true);
    setError(null);
    try {
      setRows((await listFavorites()) ?? []);
    } catch (e: any) {
      setError(e?.message ?? "Failed to load favorites");
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    void reload();
  }, []);

  return (
    <div className="space-y-6">
      <div>
        <div className="text-2xl font-bold">Favorite workers</div>
        <div className="text-slate-500">Employer favorites · HRM API</div>
      </div>
      {loading && <div className="text-sm text-slate-500">Loading…</div>}
      {message && <div className="text-sm text-emerald-700">{message}</div>}
      {error && <div className="text-sm text-red-600">{error}</div>}

      <Card>
        <CardHeader>
          <CardTitle>List ({rows.length})</CardTitle>
        </CardHeader>
        <CardContent className="space-y-3">
          {rows.map((w) => (
            <div
              key={w.id ?? w.workerId}
              className="flex flex-wrap items-center justify-between gap-3 rounded-lg border border-slate-200 p-3"
            >
              <div>
                <div className="font-semibold">{w.workerId}</div>
                <div className="mt-1 flex flex-wrap items-center gap-2 text-xs text-slate-500">
                  <span>{w.role ?? "—"}</span>
                  {w.rating != null && <span>★ {w.rating}</span>}
                  {w.invited && <Badge tone="blue">invited</Badge>}
                  {w.eligible && <Badge tone="green">eligible</Badge>}
                </div>
              </div>
              <div className="flex flex-wrap gap-2">
                {!w.invited && (
                  <Button
                    type="button"
                    onClick={() => {
                      void (async () => {
                        try {
                          await inviteFavorite(w.workerId);
                          setMessage(`Invited ${w.workerId}`);
                          await reload();
                        } catch (e: any) {
                          setError(e?.message ?? "Invite failed");
                        }
                      })();
                    }}
                  >
                    Invite
                  </Button>
                )}
                <Button
                  type="button"
                  variant="secondary"
                  onClick={() => {
                    void (async () => {
                      try {
                        await removeFavorite(w.workerId);
                        setMessage(`Removed ${w.workerId}`);
                        await reload();
                      } catch (e: any) {
                        setError(e?.message ?? "Remove failed");
                      }
                    })();
                  }}
                >
                  Remove
                </Button>
              </div>
            </div>
          ))}
          {!loading && rows.length === 0 && (
            <div className="text-sm text-slate-500">No favorites yet.</div>
          )}
        </CardContent>
      </Card>
    </div>
  );
}
