import React, { useEffect, useMemo, useState } from "react";
import { Card, CardContent, CardHeader, CardTitle } from "../../ui/components/Card";
import { Badge } from "../../ui/components/Badge";
import { Button } from "../../ui/components/Button";
import { Modal } from "../../ui/components/Modal";
import { RequirePermission } from "../../router/guards";
import { P } from "../../security/permissions";
import {
  employerCancelShift,
  employerCheckIn,
  employerComplete,
  employerNoShow,
  employerRate,
  listEmployerBookings,
  listEmployerShifts,
  type OpsBookingDto
} from "../../api/services/domainSlice";

type BookingStatus =
  | "booked"
  | "checked_in"
  | "completed"
  | "no_show"
  | "cancelled_by_employer"
  | "pending_employer"
  | string;

type OpsBooking = {
  id: string;
  workerName: string;
  shiftName: string;
  startsAt: string;
  status: BookingStatus;
  rating?: number;
};

type PublishedShift = {
  id: string;
  title: string;
  startsAt: string;
  bookedCount: number;
};

const CANCEL_REASONS = ["OVERSTAFFED", "VENUE_CLOSED", "WEATHER", "OTHER"] as const;

function within24h(iso: string) {
  return new Date(iso).getTime() - Date.now() <= 24 * 60 * 60 * 1000;
}

function mapBooking(row: OpsBookingDto): OpsBooking {
  return {
    id: row.id,
    workerName: row.workerName,
    shiftName: row.shiftName,
    startsAt: row.startsAt,
    status: row.status,
    rating: row.rating ?? undefined
  };
}

/** U2-10 check-in/complete/no-show/rating + U2-11 cancel with 24h penalty */
export function ShiftOpsPage() {
  return (
    <RequirePermission anyOf={[P.shiftsRead, P.applicationsRead]}>
      <ShiftOpsInner />
    </RequirePermission>
  );
}

function ShiftOpsInner() {
  const [bookings, setBookings] = useState<OpsBooking[]>([]);
  const [shifts, setShifts] = useState<PublishedShift[]>([]);
  const [message, setMessage] = useState<string | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [loading, setLoading] = useState(true);
  const [rateFor, setRateFor] = useState<OpsBooking | null>(null);
  const [stars, setStars] = useState(5);
  const [cancelFor, setCancelFor] = useState<PublishedShift | null>(null);
  const [cancelReason, setCancelReason] = useState<string>(CANCEL_REASONS[0]);

  const reload = async () => {
    setLoading(true);
    setError(null);
    try {
      const [b, s] = await Promise.all([listEmployerBookings(), listEmployerShifts()]);
      setBookings((b ?? []).map(mapBooking));
      const published = (s ?? [])
        .filter((x) => (x.status ?? "published") === "published")
        .map((x) => ({
          id: x.id,
          title: x.title ?? "Shift",
          startsAt: typeof x.startsAt === "string" ? x.startsAt : new Date(x.startsAt).toISOString(),
          bookedCount: (b ?? []).filter(
            (row) => row.shiftId === x.id && ["booked", "pending_employer", "checked_in"].includes(row.status)
          ).length
        }));
      setShifts(published);
    } catch (e: any) {
      setError(e?.message ?? "Failed to load shift ops");
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    void reload();
  }, []);

  const sorted = useMemo(
    () => [...bookings].sort((a, b) => a.startsAt.localeCompare(b.startsAt)),
    [bookings]
  );

  const runAction = async (label: string, fn: () => Promise<unknown>) => {
    try {
      await fn();
      setMessage(label);
      await reload();
    } catch (e: any) {
      setError(e?.response?.data?.error?.message ?? e?.message ?? "Action failed");
    }
  };

  return (
    <div className="space-y-6">
      <div>
        <div className="text-2xl font-bold">Shift operations</div>
        <div className="text-slate-500">
          Check-in, complete, no-show, rating, and cancel · HRM API
        </div>
      </div>
      {loading && <div className="text-sm text-slate-500">Loading…</div>}
      {message && <div className="text-sm text-emerald-700">{message}</div>}
      {error && <div className="text-sm text-red-600">{error}</div>}

      <Card>
        <CardHeader>
          <CardTitle>Bookings</CardTitle>
        </CardHeader>
        <CardContent className="space-y-3">
          {sorted.map((b) => (
            <div
              key={b.id}
              className="flex flex-wrap items-center justify-between gap-3 rounded-lg border border-slate-200 p-3"
            >
              <div>
                <div className="font-semibold">{b.workerName}</div>
                <div className="text-xs text-slate-500">
                  {b.shiftName} · {new Date(b.startsAt).toLocaleString()}
                  {b.rating ? ` · ★ ${b.rating}` : ""}
                </div>
              </div>
              <div className="flex flex-wrap items-center gap-2">
                <Badge tone={b.status === "no_show" ? "red" : "blue"}>{b.status}</Badge>
                {b.status === "booked" && (
                  <>
                    <Button
                      type="button"
                      onClick={() => void runAction(`${b.workerName} checked in`, () => employerCheckIn(b.id))}
                    >
                      Check in
                    </Button>
                    <Button
                      type="button"
                      variant="secondary"
                      onClick={() => void runAction(`${b.workerName} no-show`, () => employerNoShow(b.id))}
                    >
                      No-show
                    </Button>
                  </>
                )}
                {b.status === "checked_in" && (
                  <Button
                    type="button"
                    onClick={() => void runAction(`${b.workerName} completed`, () => employerComplete(b.id))}
                  >
                    Complete
                  </Button>
                )}
                {b.status === "completed" && !b.rating && (
                  <Button type="button" variant="secondary" onClick={() => setRateFor(b)}>
                    Rate
                  </Button>
                )}
              </div>
            </div>
          ))}
          {!loading && sorted.length === 0 && (
            <div className="text-sm text-slate-500">No bookings yet.</div>
          )}
        </CardContent>
      </Card>

      <Card>
        <CardHeader>
          <CardTitle>Published shifts · cancel</CardTitle>
        </CardHeader>
        <CardContent className="space-y-3">
          {shifts.map((s) => (
            <div
              key={s.id}
              className="flex flex-wrap items-center justify-between gap-3 rounded-lg border border-slate-200 p-3"
            >
              <div>
                <div className="font-semibold">{s.title}</div>
                <div className="text-xs text-slate-500">
                  {new Date(s.startsAt).toLocaleString()} · {s.bookedCount} booked
                  {within24h(s.startsAt) ? " · ≤24h (penalty)" : ""}
                </div>
              </div>
              <Button type="button" variant="secondary" onClick={() => setCancelFor(s)}>
                Cancel shift
              </Button>
            </div>
          ))}
          {shifts.length === 0 && (
            <div className="text-sm text-slate-500">No published shifts.</div>
          )}
        </CardContent>
      </Card>

      <Modal isOpen={!!rateFor} onClose={() => setRateFor(null)} title="Rate worker">
        <div className="space-y-3">
          <div className="text-sm text-slate-600">{rateFor?.workerName}</div>
          <label className="block text-sm">
            Stars
            <select
              className="mt-1 w-full rounded-lg border border-slate-200 px-3 py-2"
              value={stars}
              onChange={(e) => setStars(Number(e.target.value))}
            >
              {[5, 4, 3, 2, 1].map((n) => (
                <option key={n} value={n}>
                  {n}
                </option>
              ))}
            </select>
          </label>
          <Button
            type="button"
            onClick={() => {
              if (!rateFor) return;
              void runAction(`Rated ${rateFor.workerName} ★${stars}`, () =>
                employerRate(rateFor.id, stars)
              ).then(() => setRateFor(null));
            }}
          >
            Save rating
          </Button>
        </div>
      </Modal>

      <Modal isOpen={!!cancelFor} onClose={() => setCancelFor(null)} title="Cancel published shift">
        <div className="space-y-3">
          {cancelFor && within24h(cancelFor.startsAt) && (
            <div className="rounded-lg border border-amber-200 bg-amber-50 p-3 text-sm text-amber-900">
              Starts within 24 hours: employer trust score −0.1. {cancelFor.bookedCount}{" "}
              worker(s) will be notified.
            </div>
          )}
          <label className="block text-sm">
            Reason
            <select
              className="mt-1 w-full rounded-lg border border-slate-200 px-3 py-2"
              value={cancelReason}
              onChange={(e) => setCancelReason(e.target.value)}
            >
              {CANCEL_REASONS.map((r) => (
                <option key={r} value={r}>
                  {r}
                </option>
              ))}
            </select>
          </label>
          <Button
            type="button"
            onClick={() => {
              if (!cancelFor) return;
              const penalty = within24h(cancelFor.startsAt);
              void runAction(
                `Cancelled ${cancelFor.title} (${cancelReason})${penalty ? " · trust −0.1" : ""}`,
                () => employerCancelShift(cancelFor.id, cancelReason)
              ).then(() => setCancelFor(null));
            }}
          >
            Confirm cancel
          </Button>
        </div>
      </Modal>
    </div>
  );
}
