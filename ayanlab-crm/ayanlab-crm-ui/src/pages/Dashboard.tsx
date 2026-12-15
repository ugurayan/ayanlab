import { money, shortDate } from "../api";
import { useData } from "../useData";
import type { Session } from "../types";
import { Card, PageHeader, Stat, ErrorBox, Empty } from "../components/ui";
import { useT } from "../i18n/locale";

export function Dashboard({ session }: { session: Session }) {
  const { t, tOr } = useT();
  const { data, loading, error } = useData<Record<string, any> | null>("/crm/api/dashboard", session, null);
  if (loading && !data) return <p className="muted">{t("dashboard.loading")}</p>;
  return (
    <>
      <PageHeader title={t("dashboard.title")} subtitle={t("dashboard.welcome", { name: session.name })} />
      <ErrorBox message={error} />
      {data && (
        <>
          <div className="stats">
            <Stat label={t("stat.openPipeline")} value={money(data.openPipelineValue)} hint={t("stat.openDeals", { count: data.openOpportunities })} />
            <Stat label={t("stat.weightedPipeline")} value={money(data.weightedPipelineValue)} />
            <Stat label={t("stat.wonValue")} value={money(data.wonValue)} />
            <Stat label={t("stat.openQuotes")} value={data.openQuotes} />
            <Stat label={t("stat.ordersThisMonth")} value={data.ordersThisMonth} />
            <Stat label={t("stat.companiesContacts")} value={`${data.companies} / ${data.contacts}`} />
          </div>
          <div className="grid-2">
            <Card title={t("dashboard.pipelineByStage")}>
              {(data.pipeline ?? []).length === 0 ? <Empty text={t("dashboard.noOpportunities")} /> : (
                <ul className="bars">
                  {(data.pipeline as any[]).map((row) => {
                    const max = Math.max(...(data.pipeline as any[]).map((r) => Number(r.value ?? r.amount ?? 0)), 1);
                    const val = Number(row.value ?? row.amount ?? 0);
                    return (
                      <li key={row.stage}>
                        <div className="bar-label"><span>{tOr(`stage.${row.stage}`, row.stage)}</span><span>{money(val)}</span></div>
                        <div className="bar-track"><div className="bar-fill" style={{ width: `${(val / max) * 100}%` }} /></div>
                      </li>
                    );
                  })}
                </ul>
              )}
            </Card>
            <Card title={t("dashboard.upcomingReminders")}>
              {(data.upcomingReminders ?? []).length === 0 ? <Empty text={t("dashboard.noReminders")} /> : (
                <ul className="list">
                  {(data.upcomingReminders as any[]).map((r) => (
                    <li key={r.id}><strong>{r.title}</strong><span className="muted small">{shortDate(r.dueAt)}</span></li>
                  ))}
                </ul>
              )}
            </Card>
            <Card title={t("dashboard.recentNotes")}>
              {(data.recentNotes ?? []).length === 0 ? <Empty text={t("dashboard.noNotes")} /> : (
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
