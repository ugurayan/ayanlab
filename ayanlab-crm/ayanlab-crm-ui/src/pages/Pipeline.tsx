import { useState } from "react";
import { api, money, shortDate } from "../api";
import { useData, useCan } from "../useData";
import type { Company, Contact, Opportunity, Session } from "../types";
import { Badge, Button, Card, ErrorBox, Field, Modal, PageHeader, Empty } from "../components/ui";

const STAGES = ["Lead", "Qualified", "Proposal", "Negotiation", "Closed Won", "Closed Lost"];

export function Opportunities({ session }: { session: Session }) {
  const can = useCan(session);
  const [creating, setCreating] = useState(false);
  const [moveError, setMoveError] = useState<string | null>(null);
  const [dragging, setDragging] = useState<string | null>(null);
  const opps = useData<Opportunity[]>("/crm/api/opportunities", session, []);
  const companies = useData<Company[]>("/crm/api/companies", session, []);
  const contacts = useData<Contact[]>("/crm/api/contacts", session, []);
  const companyName = new Map(companies.data.map((c) => [c.id, c.name]));

  async function moveTo(stage: string) {
    if (!dragging) return;
    setMoveError(null);
    try {
      await api(`/crm/api/opportunities/${dragging}/stage`, { method: "PATCH", json: { stage } }, session);
      opps.reload();
    } catch (e) {
      setMoveError((e as Error).message);
    } finally {
      setDragging(null);
    }
  }

  const total = (stage: string) => opps.data.filter((o) => o.stage === stage).reduce((s, o) => s + Number(o.expectedAmount), 0);

  return (
    <>
      <PageHeader title="Opportunities" subtitle="Drag cards between stages to update the pipeline" actions={
        can("crm:opportunities:create") && <Button onClick={() => setCreating(true)}>New opportunity</Button>
      } />
      <ErrorBox message={opps.error ?? moveError} />
      <div className="kanban">
        {STAGES.map((stage) => (
          <div
            key={stage}
            className="kanban-col"
            onDragOver={(e) => can("crm:opportunities:update") && e.preventDefault()}
            onDrop={() => moveTo(stage)}
          >
            <header>
              <strong>{stage}</strong>
              <span className="muted small">{money(total(stage))}</span>
            </header>
            {opps.data.filter((o) => o.stage === stage).map((o) => (
              <article
                key={o.id}
                className="kanban-card"
                draggable={can("crm:opportunities:update")}
                onDragStart={() => setDragging(o.id)}
              >
                <strong>{o.name}</strong>
                <span className="muted small">{o.companyId ? companyName.get(o.companyId) ?? "" : ""}</span>
                <div className="kanban-meta">
                  <span>{money(o.expectedAmount, o.currency)}</span>
                  <Badge tone={o.status === "WON" ? "good" : o.status === "LOST" ? "bad" : "info"}>{o.probability}%</Badge>
                </div>
                <span className="muted small">Close {shortDate(o.expectedCloseDate)}</span>
              </article>
            ))}
          </div>
        ))}
      </div>
      {!opps.loading && opps.data.length === 0 && <Empty text="No opportunities yet." />}
      {creating && (
        <NewOpportunity
          session={session}
          companies={companies.data}
          contacts={contacts.data}
          onClose={() => setCreating(false)}
          onSaved={() => { setCreating(false); opps.reload(); }}
        />
      )}
    </>
  );
}

function NewOpportunity({ session, companies, contacts, onClose, onSaved }: {
  session: Session; companies: Company[]; contacts: Contact[]; onClose: () => void; onSaved: () => void;
}) {
  const [f, setF] = useState({ name: "", companyId: "", contactId: "", expectedAmount: "", currency: "USD", stage: "Lead", expectedCloseDate: "" });
  const [error, setError] = useState<string | null>(null);
  const set = (k: keyof typeof f) => (e: React.ChangeEvent<HTMLInputElement | HTMLSelectElement>) => setF({ ...f, [k]: e.target.value });

  async function save() {
    setError(null);
    try {
      await api("/crm/api/opportunities", {
        method: "POST",
        json: {
          name: f.name,
          companyId: f.companyId || null,
          contactId: f.contactId || null,
          expectedAmount: f.expectedAmount ? Number(f.expectedAmount) : 0,
          currency: f.currency,
          stage: f.stage,
          expectedCloseDate: f.expectedCloseDate || null
        }
      }, session);
      onSaved();
    } catch (e) {
      setError((e as Error).message);
    }
  }

  return (
    <Modal title="New opportunity" onClose={onClose} footer={<><Button variant="ghost" onClick={onClose}>Cancel</Button><Button onClick={save}>Save</Button></>}>
      <div className="form-grid">
        <Field label="Name *" full><input value={f.name} onChange={set("name")} /></Field>
        <Field label="Company"><select value={f.companyId} onChange={set("companyId")}><option value="">—</option>{companies.map((c) => <option key={c.id} value={c.id}>{c.name}</option>)}</select></Field>
        <Field label="Contact"><select value={f.contactId} onChange={set("contactId")}><option value="">—</option>{contacts.map((c) => <option key={c.id} value={c.id}>{c.firstName} {c.lastName}</option>)}</select></Field>
        <Field label="Expected amount"><input type="number" value={f.expectedAmount} onChange={set("expectedAmount")} /></Field>
        <Field label="Stage"><select value={f.stage} onChange={set("stage")}>{STAGES.map((s) => <option key={s}>{s}</option>)}</select></Field>
        <Field label="Expected close"><input type="date" value={f.expectedCloseDate} onChange={set("expectedCloseDate")} /></Field>
      </div>
      <ErrorBox message={error} />
    </Modal>
  );
}
