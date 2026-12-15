import { money } from "../api";
import { useData } from "../useData";
import type { Session } from "../types";
import { Card, PageHeader, ErrorBox, Table, Empty } from "../components/ui";
import { useT } from "../i18n/locale";

interface PipelineRow { stage: string; probability: number; count: number; amount: number }
interface RevenueRow { month: string; orders: number; amount: number }

export function Reports({ session }: { session: Session }) {
  const { t, tOr } = useT();
  const pipeline = useData<PipelineRow[]>("/crm/api/reports/pipeline", session, []);
  const revenue = useData<RevenueRow[]>("/crm/api/reports/revenue?months=6", session, []);
  const maxPipe = Math.max(...pipeline.data.map((r) => Number(r.amount)), 1);
  const maxRev = Math.max(...revenue.data.map((r) => Number(r.amount)), 1);
  return (
    <>
      <PageHeader title={t("reports.title")} subtitle={t("reports.subtitle")} />
      <ErrorBox message={pipeline.error ?? revenue.error} />
      <div className="grid-2">
        <Card title={t("dashboard.pipelineByStage")}>
          {pipeline.data.length === 0 ? <Empty text={t("reports.noData")} /> : (
            <Table headers={[t("col.stage"), t("col.probability"), t("col.deals"), t("col.amount")]}>
              {pipeline.data.map((r) => (
                <tr key={r.stage}>
                  <td>{tOr(`stage.${r.stage}`, r.stage)}</td>
                  <td>{r.probability}%</td>
                  <td>{r.count}</td>
                  <td>
                    <div className="bar-track small-track"><div className="bar-fill" style={{ width: `${(Number(r.amount) / maxPipe) * 100}%` }} /></div>
                    {money(r.amount)}
                  </td>
                </tr>
              ))}
            </Table>
          )}
        </Card>
        <Card title={t("reports.revenue6m")}>
          {revenue.data.length === 0 ? <Empty text={t("reports.noOrders")} /> : (
            <ul className="bars">
              {revenue.data.map((r) => (
                <li key={r.month}>
                  <div className="bar-label"><span>{r.month} · {t("reports.ordersCount", { count: r.orders })}</span><span>{money(r.amount)}</span></div>
                  <div className="bar-track"><div className="bar-fill alt" style={{ width: `${(Number(r.amount) / maxRev) * 100}%` }} /></div>
                </li>
              ))}
            </ul>
          )}
        </Card>
      </div>
    </>
  );
}
