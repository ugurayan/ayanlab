import { useState } from "react";
import { OrderExtrasModal } from "../components/OrderExtrasModal";
import { api, money, shortDate } from "../api";
import { useData, useCan } from "../useData";
import type { Company, Product, Quote, SalesOrder, Session } from "../types";
import { Badge, Button, Card, ErrorBox, Field, Modal, PageHeader, Table, Empty } from "../components/ui";
import { useT } from "../i18n/locale";

const QUOTE_TONE: Record<string, "neutral" | "good" | "warn" | "bad" | "info"> = {
  DRAFT: "neutral", SENT: "info", ACCEPTED: "good", REJECTED: "bad", EXPIRED: "warn"
};
const ORDER_STATUSES = ["NEW", "CONFIRMED", "SHIPPED", "CLOSED", "CANCELLED"];

interface LineDraft { productId: string; quantity: string; unitPrice: string; taxRate: string }

export function Quotes({ session }: { session: Session }) {
  const { t, tOr } = useT();
  const can = useCan(session);
  const [creating, setCreating] = useState(false);
  const [extras, setExtras] = useState<{ id: string; title: string } | null>(null);
  const [error, setError] = useState<string | null>(null);
  const quotes = useData<Quote[]>("/crm/api/quotes", session, []);
  const companies = useData<Company[]>("/crm/api/companies", session, []);
  const companyName = new Map(companies.data.map((c) => [c.id, c.name]));

  async function act(path: string, method: string, json?: unknown) {
    setError(null);
    try {
      await api(path, { method, json }, session);
      quotes.reload();
    } catch (e) {
      setError((e as Error).message);
    }
  }

  return (
    <>
      <PageHeader title={t("quotes.title")} subtitle={t("quotes.subtitle")} actions={
        can("crm:quotes:create") && <Button onClick={() => setCreating(true)}>{t("quotes.new")}</Button>
      } />
      <ErrorBox message={quotes.error ?? error} />
      {extras && <OrderExtrasModal session={session} kind="quote" record={{ id: extras.id, title: extras.title }} canEdit={can("crm:quotes:update")} onClose={() => setExtras(null)} />}
      <Card>
        {quotes.data.length === 0 && !quotes.loading ? <Empty text={t("quotes.empty")} /> : (
          <Table headers={[t("col.number"), t("col.subject"), t("col.company"), t("col.status"), t("col.total"), t("col.validUntil"), ""]}>
            {quotes.data.map((q) => (
              <tr key={q.id}>
                <td>{q.quoteNumber}</td>
                <td><strong>{q.subject}</strong></td>
                <td>{q.companyId ? companyName.get(q.companyId) ?? t("common.dash") : t("common.dash")}</td>
                <td><Badge tone={QUOTE_TONE[q.status] ?? "neutral"}>{tOr(`status.${q.status}`, q.status)}</Badge></td>
                <td>{money(q.total, q.currency)}</td>
                <td>{shortDate(q.validUntil)}</td>
                <td className="right actions-cell">
                  <Button variant="ghost" onClick={() => setExtras({ id: q.id, title: q.quoteNumber })}>{t("extras.invoice")}</Button>
                  {can("crm:quotes:update") && q.status === "DRAFT" && <Button variant="ghost" onClick={() => act(`/crm/api/quotes/${q.id}/status`, "PATCH", { status: "SENT" })}>{t("action.markSent")}</Button>}
                  {can("crm:quotes:update") && q.status === "SENT" && <Button variant="ghost" onClick={() => act(`/crm/api/quotes/${q.id}/status`, "PATCH", { status: "ACCEPTED" })}>{t("action.accept")}</Button>}
                  {can("crm:orders:create") && q.status === "ACCEPTED" && <Button variant="ghost" onClick={() => act(`/crm/api/quotes/${q.id}/order`, "POST")}>{t("action.createOrder")}</Button>}
                </td>
              </tr>
            ))}
          </Table>
        )}
      </Card>
      {creating && <NewQuote session={session} companies={companies.data} onClose={() => setCreating(false)} onSaved={() => { setCreating(false); quotes.reload(); }} />}
    </>
  );
}

function NewQuote({ session, companies, onClose, onSaved }: { session: Session; companies: Company[]; onClose: () => void; onSaved: () => void }) {
  const { t, tOr } = useT();
  const products = useData<Product[]>("/crm/api/products?activeOnly=true", session, []);
  const [subject, setSubject] = useState("");
  const [companyId, setCompanyId] = useState("");
  const [validUntil, setValidUntil] = useState("");
  const [discountType, setDiscountType] = useState("PERCENT");
  const [discountValue, setDiscountValue] = useState("0");
  const [lines, setLines] = useState<LineDraft[]>([{ productId: "", quantity: "1", unitPrice: "", taxRate: "0" }]);
  const [error, setError] = useState<string | null>(null);

  const setLine = (i: number, patch: Partial<LineDraft>) => setLines(lines.map((l, idx) => (idx === i ? { ...l, ...patch } : l)));
  const pick = (i: number, productId: string) => {
    const p = products.data.find((x) => x.id === productId);
    setLine(i, { productId, unitPrice: p ? String(p.unitPrice) : "", taxRate: p ? String(p.taxRate) : "0" });
  };

  async function save() {
    setError(null);
    try {
      await api("/crm/api/quotes", {
        method: "POST",
        json: {
          subject,
          companyId: companyId || null,
          status: "DRAFT",
          pricesIncludeTax: false,
          discountType,
          discountValue: Number(discountValue || 0),
          currency: "USD",
          validUntil: validUntil || null,
          lines: lines.filter((l) => l.productId).map((l, i) => ({
            lineType: "ITEM",
            productId: l.productId,
            quantity: Number(l.quantity || 1),
            unitPrice: Number(l.unitPrice || 0),
            taxRate: Number(l.taxRate || 0),
            sortOrder: i
          }))
        }
      }, session);
      onSaved();
    } catch (e) {
      setError((e as Error).message);
    }
  }

  return (
    <Modal title={t("quotes.newTitle")} onClose={onClose} footer={<><Button variant="ghost" onClick={onClose}>{t("common.cancel")}</Button><Button onClick={save}>{t("quotes.saveQuote")}</Button></>}>
      <div className="form-grid">
        <Field label={t("field.subjectRequired")} full><input value={subject} onChange={(e) => setSubject(e.target.value)} /></Field>
        <Field label={t("field.company")}><select value={companyId} onChange={(e) => setCompanyId(e.target.value)}><option value="">{t("common.dash")}</option>{companies.map((c) => <option key={c.id} value={c.id}>{c.name}</option>)}</select></Field>
        <Field label={t("field.validUntil")}><input type="date" value={validUntil} onChange={(e) => setValidUntil(e.target.value)} /></Field>
        <Field label={t("field.discountType")}><select value={discountType} onChange={(e) => setDiscountType(e.target.value)}><option value="PERCENT">{t("discount.PERCENT")}</option><option value="AMOUNT">{t("discount.AMOUNT")}</option></select></Field>
        <Field label={t("field.discountValue")}><input type="number" value={discountValue} onChange={(e) => setDiscountValue(e.target.value)} /></Field>
      </div>
      <h4>{t("quotes.lineItems")}</h4>
      {lines.map((l, i) => (
        <div className="line-row" key={i}>
          <select value={l.productId} onChange={(e) => pick(i, e.target.value)}>
            <option value="">{t("quotes.product")}</option>
            {products.data.map((p) => <option key={p.id} value={p.id}>{p.sku} — {p.name}</option>)}
          </select>
          <input type="number" placeholder={t("quotes.qty")} value={l.quantity} onChange={(e) => setLine(i, { quantity: e.target.value })} />
          <input type="number" placeholder={t("quotes.unitPrice")} value={l.unitPrice} onChange={(e) => setLine(i, { unitPrice: e.target.value })} />
          <input type="number" placeholder={t("quotes.taxPct")} value={l.taxRate} onChange={(e) => setLine(i, { taxRate: e.target.value })} />
          <Button variant="ghost" onClick={() => setLines(lines.filter((_, idx) => idx !== i))} disabled={lines.length === 1}>{t("common.remove")}</Button>
        </div>
      ))}
      <Button variant="ghost" onClick={() => setLines([...lines, { productId: "", quantity: "1", unitPrice: "", taxRate: "0" }])}>{t("quotes.addLine")}</Button>
      <ErrorBox message={error} />
    </Modal>
  );
}

export function Orders({ session }: { session: Session }) {
  const { t, tOr } = useT();
  const can = useCan(session);
  const [direction, setDirection] = useState("");
  const [extras, setExtras] = useState<{ id: string; title: string } | null>(null);
  const [error, setError] = useState<string | null>(null);
  const path = `/crm/api/orders${direction ? `?direction=${direction}` : ""}`;
  const orders = useData<SalesOrder[]>(path, session, []);
  const companies = useData<Company[]>("/crm/api/companies", session, []);
  const companyName = new Map(companies.data.map((c) => [c.id, c.name]));

  async function setStatus(id: string, status: string) {
    setError(null);
    try {
      await api(`/crm/api/orders/${id}/status`, { method: "PATCH", json: { status } }, session);
      orders.reload();
    } catch (e) {
      setError((e as Error).message);
    }
  }

  return (
    <>
      <PageHeader title={t("orders.title")} subtitle={t("orders.subtitle")} actions={
        <select value={direction} onChange={(e) => setDirection(e.target.value)}>
          <option value="">{t("direction.all")}</option>
          <option value="CUSTOMER">{t("direction.sales")}</option>
          <option value="SUPPLIER">{t("direction.purchase")}</option>
        </select>
      } />
      <ErrorBox message={orders.error ?? error} />
      {extras && <OrderExtrasModal session={session} kind="order" record={{ id: extras.id, title: extras.title }} canEdit={can("crm:orders:update")} onClose={() => setExtras(null)} />}
      <Card>
        {orders.data.length === 0 && !orders.loading ? <Empty text={t("orders.empty")} /> : (
          <Table headers={[t("col.number"), t("col.type"), t("col.company"), t("col.status"), t("col.total"), t("col.due"), t("col.update")]}>
            {orders.data.map((o) => (
              <tr key={o.id}>
                <td>{o.orderNumber}</td>
                <td>{o.direction === "CUSTOMER" ? t("orderType.sales") : t("orderType.purchase")}</td>
                <td>{o.companyId ? companyName.get(o.companyId) ?? t("common.dash") : t("common.dash")}</td>
                <td><Badge tone={o.status === "CLOSED" ? "good" : o.status === "CANCELLED" ? "bad" : "info"}>{tOr(`status.${o.status}`, o.status)}</Badge></td>
                <td>{money(o.total, o.currency)}</td>
                <td>{shortDate(o.dueDate)}</td>
                <td>
                  <Button variant="ghost" onClick={() => setExtras({ id: o.id, title: o.orderNumber })}>{t("extras.details")}</Button>
                  {can("crm:orders:update") && (
                    <select value={o.status} onChange={(e) => setStatus(o.id, e.target.value)}>
                      {ORDER_STATUSES.map((s) => <option key={s} value={s}>{t(`status.${s}`)}</option>)}
                    </select>
                  )}
                </td>
              </tr>
            ))}
          </Table>
        )}
      </Card>
    </>
  );
}
