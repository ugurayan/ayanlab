import { useState } from "react";
import { api, money, shortDate } from "../api";
import { useData, useCan } from "../useData";
import type { Company, Product, Quote, SalesOrder, Session } from "../types";
import { Badge, Button, Card, ErrorBox, Field, Modal, PageHeader, Table, Empty } from "../components/ui";

const QUOTE_TONE: Record<string, "neutral" | "good" | "warn" | "bad" | "info"> = {
  DRAFT: "neutral", SENT: "info", ACCEPTED: "good", REJECTED: "bad", EXPIRED: "warn"
};
const ORDER_STATUSES = ["NEW", "CONFIRMED", "SHIPPED", "CLOSED", "CANCELLED"];

interface LineDraft { productId: string; quantity: string; unitPrice: string; taxRate: string }

export function Quotes({ session }: { session: Session }) {
  const can = useCan(session);
  const [creating, setCreating] = useState(false);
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
      <PageHeader title="Quotes" subtitle="Priced offers; accepted quotes become orders" actions={
        can("crm:quotes:create") && <Button onClick={() => setCreating(true)}>New quote</Button>
      } />
      <ErrorBox message={quotes.error ?? error} />
      <Card>
        {quotes.data.length === 0 && !quotes.loading ? <Empty text="No quotes yet." /> : (
          <Table headers={["Number", "Subject", "Company", "Status", "Total", "Valid until", ""]}>
            {quotes.data.map((q) => (
              <tr key={q.id}>
                <td>{q.quoteNumber}</td>
                <td><strong>{q.subject}</strong></td>
                <td>{q.companyId ? companyName.get(q.companyId) ?? "—" : "—"}</td>
                <td><Badge tone={QUOTE_TONE[q.status] ?? "neutral"}>{q.status}</Badge></td>
                <td>{money(q.total, q.currency)}</td>
                <td>{shortDate(q.validUntil)}</td>
                <td className="right actions-cell">
                  {can("crm:quotes:update") && q.status === "DRAFT" && <Button variant="ghost" onClick={() => act(`/crm/api/quotes/${q.id}/status`, "PATCH", { status: "SENT" })}>Mark sent</Button>}
                  {can("crm:quotes:update") && q.status === "SENT" && <Button variant="ghost" onClick={() => act(`/crm/api/quotes/${q.id}/status`, "PATCH", { status: "ACCEPTED" })}>Accept</Button>}
                  {can("crm:orders:create") && q.status === "ACCEPTED" && <Button variant="ghost" onClick={() => act(`/crm/api/quotes/${q.id}/order`, "POST")}>Create order</Button>}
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
    <Modal title="New quote" onClose={onClose} footer={<><Button variant="ghost" onClick={onClose}>Cancel</Button><Button onClick={save}>Save quote</Button></>}>
      <div className="form-grid">
        <Field label="Subject *" full><input value={subject} onChange={(e) => setSubject(e.target.value)} /></Field>
        <Field label="Company"><select value={companyId} onChange={(e) => setCompanyId(e.target.value)}><option value="">—</option>{companies.map((c) => <option key={c.id} value={c.id}>{c.name}</option>)}</select></Field>
        <Field label="Valid until"><input type="date" value={validUntil} onChange={(e) => setValidUntil(e.target.value)} /></Field>
        <Field label="Discount type"><select value={discountType} onChange={(e) => setDiscountType(e.target.value)}><option value="PERCENT">Percent</option><option value="AMOUNT">Amount</option></select></Field>
        <Field label="Discount value"><input type="number" value={discountValue} onChange={(e) => setDiscountValue(e.target.value)} /></Field>
      </div>
      <h4>Line items</h4>
      {lines.map((l, i) => (
        <div className="line-row" key={i}>
          <select value={l.productId} onChange={(e) => pick(i, e.target.value)}>
            <option value="">Product…</option>
            {products.data.map((p) => <option key={p.id} value={p.id}>{p.sku} — {p.name}</option>)}
          </select>
          <input type="number" placeholder="Qty" value={l.quantity} onChange={(e) => setLine(i, { quantity: e.target.value })} />
          <input type="number" placeholder="Unit price" value={l.unitPrice} onChange={(e) => setLine(i, { unitPrice: e.target.value })} />
          <input type="number" placeholder="Tax %" value={l.taxRate} onChange={(e) => setLine(i, { taxRate: e.target.value })} />
          <Button variant="ghost" onClick={() => setLines(lines.filter((_, idx) => idx !== i))} disabled={lines.length === 1}>Remove</Button>
        </div>
      ))}
      <Button variant="ghost" onClick={() => setLines([...lines, { productId: "", quantity: "1", unitPrice: "", taxRate: "0" }])}>Add line</Button>
      <ErrorBox message={error} />
    </Modal>
  );
}

export function Orders({ session }: { session: Session }) {
  const can = useCan(session);
  const [direction, setDirection] = useState("");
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
      <PageHeader title="Orders" subtitle="Customer and supplier orders" actions={
        <select value={direction} onChange={(e) => setDirection(e.target.value)}>
          <option value="">All directions</option>
          <option value="CUSTOMER">Sales orders</option>
          <option value="SUPPLIER">Purchase orders</option>
        </select>
      } />
      <ErrorBox message={orders.error ?? error} />
      <Card>
        {orders.data.length === 0 && !orders.loading ? <Empty text="No orders yet." /> : (
          <Table headers={["Number", "Type", "Company", "Status", "Total", "Due", "Update"]}>
            {orders.data.map((o) => (
              <tr key={o.id}>
                <td>{o.orderNumber}</td>
                <td>{o.direction === "CUSTOMER" ? "Sales" : "Purchase"}</td>
                <td>{o.companyId ? companyName.get(o.companyId) ?? "—" : "—"}</td>
                <td><Badge tone={o.status === "CLOSED" ? "good" : o.status === "CANCELLED" ? "bad" : "info"}>{o.status}</Badge></td>
                <td>{money(o.total, o.currency)}</td>
                <td>{shortDate(o.dueDate)}</td>
                <td>
                  {can("crm:orders:update") && (
                    <select value={o.status} onChange={(e) => setStatus(o.id, e.target.value)}>
                      {ORDER_STATUSES.map((s) => <option key={s}>{s}</option>)}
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
