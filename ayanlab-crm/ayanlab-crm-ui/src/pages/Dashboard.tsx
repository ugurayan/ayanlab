import { api, money, shortDate } from "../api";
import { useData } from "../useData";
import type { Session } from "../types";
import { Card, PageHeader, Stat, ErrorBox, Empty } from "../components/ui";

export function Dashboard({ session }: { session: Session }) {
  const { data, loading, error } = useData<Record<string, any> | null>("/crm/api/dashboard", session, null);
  if (loading && !data) return <p className="muted">Loading dashboard…</p>;
  return (
    <>
      <PageHeader title="Dashboard" subtitle={`Welcome back, ${session.name}`} />
      <ErrorBox message={error} />
      {data && (
        <>
          <div className="stats">
            <Stat label="Open pipeline" value={money(data.openPipelineValue)} hint={`${data.openOpportunities} open deals`} />
            <Stat label="Weighted pipeline" value={money(data.weightedPipelineValue)} />
            <Stat label="Won value" value={money(data.wonValue)} />
            <Stat label="Open quotes" value={data.openQuotes} />
            <Stat label="Orders this month" value={data.ordersThisMonth} />
            <Stat label="Companies / contacts" value={`${data.companies} / ${data.contacts}`} />
          </div>
          <div className="grid-2">
            <Card title="Pipeline by stage">
              {(data.pipeline ?? []).length === 0 ? <Empty text="No opportunities yet." /> : (
                <ul className="bars">
                  {(data.pipeline as any[]).map((row) => {
                    const max = Math.max(...(data.pipeline as any[]).map((r) => Number(r.value ?? r.amount ?? 0)), 1);
                    const val = Number(row.value ?? row.amount ?? 0);
                    return (
                      <li key={row.stage}>
                        <div className="bar-label"><span>{row.stage}</span><span>{money(val)}</span></div>
                        <div className="bar-track"><div className="bar-fill" style={{ width: `${(val / max) * 100}%` }} /></div>
                      </li>
                    );
                  })}
                </ul>
              )}
            </Card>
            <Card title="Upcoming reminders">
              {(data.upcomingReminders ?? []).length === 0 ? <Empty text="No open reminders." /> : (
                <ul className="list">
                  {(data.upcomingReminders as any[]).map((r) => (
                    <li key={r.id}><strong>{r.title}</strong><span className="muted small">{shortDate(r.dueAt)}</span></li>
                  ))}
                </ul>
              )}
            </Card>
            <Card title="Recent notes">
              {(data.recentNotes ?? []).length === 0 ? <Empty text="No notes yet." /> : (
                <ul className="list">
                  {(data.recentNotes as any[]).map((n) => (
                    <li key={n.id}><span>{n.body}</span><span className="muted small">{shortDate(n.createdAt)}</span></li>
                  ))}
                </ul>
              )}
            </Card>
          </div>
        </>
      )}
    </>
  );
}
