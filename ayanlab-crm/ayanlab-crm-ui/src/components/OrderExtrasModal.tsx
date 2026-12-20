import { useState } from "react";
import { api, money, shortDate } from "../api";
import { useData } from "../useData";
import type { InvoiceDraft, OrderFulfillment, Session } from "../types";
import { Badge, Button, Card, Empty, ErrorBox, Modal, Table } from "./ui";
import { RecordForm } from "../pages/Sales";
import { useT } from "../i18n/locale";

const FULFILLMENT_STATUSES = ["OPEN", "FULFILLED", "CANCELLED"];
const PROVIDERS = ["LOGO_BULUT", "LOGO_TIGER", "LOGO_ISBASI", "NES", "MIKRO", "PARASUT", "BIZIM_HESAP", "FRESHBOOKS", "CONTAAZUL", "QUICKBOOKS", "SUPERLOGICA"];

/**
 * Split shipments (orders only) and accounting-system invoice drafts (quotes and orders).
 * Opened from the Quotes and Orders lists.
 */
export function OrderExtrasModal({ session, kind, record, canEdit, onClose }: {
  session: Session;
  kind: "quote" | "order";
  record: { id: string; title: string };
  canEdit: boolean;
  onClose: () => void;
}) {
  const { t, tOr } = useT();
  const base = `/crm/api/${kind === "quote" ? "quotes" : "orders"}/${record.id}`;
  const fulfillments = useData<OrderFulfillment[]>(`${base}/fulfillments`, session, []);
  const drafts = useData<InvoiceDraft[]>(`${base}/invoice-drafts`, session, []);
  const [adding, setAdding] = useState(false);
  const [provider, setProvider] = useState(PROVIDERS[0]);
  const [error, setError] = useState<string | null>(null);

  async function setFulfillmentStatus(id: string, status: string) {
    setError(null);
    try {
      await api(`/crm/api/orders/${record.id}/fulfillments/${id}`, { method: "PUT", json: { status } }, session);
      fulfillments.reload();
    } catch (e) {
      setError((e as Error).message);
    }
  }

  async function createDraft() {
    setError(null);
    try {
      await api(`${base}/invoice-drafts`, { method: "POST", json: { provider } }, session);
      drafts.reload();
    } catch (e) {
      setError((e as Error).message);
    }
  }

  return (
    <Modal title={record.title} onClose={onClose} footer={<Button variant="ghost" onClick={onClose}>{t("common.close")}</Button>}>
      <ErrorBox message={error ?? fulfillments.error ?? drafts.error} />
      {kind === "order" && (
        <Card title={t("extras.fulfillments")} actions={canEdit && <Button variant="ghost" onClick={() => setAdding(true)}>{t("common.add")}</Button>}>
          {fulfillments.data.length === 0 ? <Empty text={t("extras.emptyFulfillments")} /> : (
            <Table headers={[t("field.date"), t("field.status"), t("field.notes"), ""]}>
              {fulfillments.data.map((f) => (
                <tr key={f.id}>
                  <td>{shortDate(f.scheduledDate)}</td>
                  <td>
                    {canEdit ? (
                      <select value={f.status} onChange={(e) => setFulfillmentStatus(f.id, e.target.value)}>
                        {FULFILLMENT_STATUSES.map((s) => <option key={s} value={s}>{tOr(`fulfillment.${s}`, s)}</option>)}
                      </select>
                    ) : <Badge>{tOr(`fulfillment.${f.status}`, f.status)}</Badge>}
                  </td>
                  <td>{f.notes ?? t("common.dash")}</td>
                  <td />
                </tr>
              ))}
            </Table>
          )}
        </Card>
      )}
      <Card title={t("extras.invoiceDrafts")} actions={canEdit && (
        <span className="inline-actions">
          <select value={provider} onChange={(e) => setProvider(e.target.value)}>
            {PROVIDERS.map((p) => <option key={p} value={p}>{tOr(`accounting.${p}`, p)}</option>)}
          </select>
          <Button variant="ghost" onClick={createDraft}>{t("extras.createDraft")}</Button>
        </span>
      )}>
        {drafts.data.length === 0 ? <Empty text={t("extras.emptyDrafts")} /> : (
          <Table headers={[t("field.provider"), t("field.status"), t("col.total"), t("col.created")]}>
            {drafts.data.map((d) => (
              <tr key={d.id}>
                <td>{tOr(`accounting.${d.provider}`, d.provider)}</td>
                <td><Badge>{tOr(`status.${d.status}`, d.status)}</Badge></td>
                <td>{money(d.total, d.currency)}</td>
                <td>{shortDate(d.createdAt)}</td>
              </tr>
            ))}
          </Table>
        )}
      </Card>
      {adding && (
        <RecordForm
          title={t("extras.newFulfillment")}
          fields={[
            { key: "scheduledDate", label: t("field.date"), type: "date" },
            { key: "status", label: t("field.status"), options: FULFILLMENT_STATUSES.map((s) => ({ value: s, label: tOr(`fulfillment.${s}`, s) })) },
            { key: "notes", label: t("field.notes") }
          ]}
          initial={{ scheduledDate: "", status: "OPEN", notes: "" }}
          session={session}
          path={`${base}/fulfillments`}
          method="POST"
          onClose={() => setAdding(false)}
          onSave={() => { setAdding(false); fulfillments.reload(); }}
        />
      )}
    </Modal>
  );
}
