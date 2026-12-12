import { useState } from "react";
import { api, money, shortDate } from "../api";
import { useData, useCan } from "../useData";
import type { Activity, Company, Contract, Lead, Session } from "../types";
import { Badge, Button, Card, ErrorBox, Modal, PageHeader, Table, Empty, Field } from "../components/ui";
import { RecordForm } from "./Sales";

const LEAD_TONE: Record<string, "neutral" | "good" | "warn" | "bad" | "info"> = {
  NEW: "info", CONTACTED: "neutral", QUALIFIED: "good", CONVERTED: "good", DISQUALIFIED: "bad"
};
const RATING_TONE: Record<string, "neutral" | "good" | "warn" | "bad" | "info"> = { HOT: "bad", WARM: "warn", COLD: "info" };

const leadFields = [
  { key: "name", label: "Lead name", required: true },
  { key: "companyName", label: "Company" },
  { key: "contactName", label: "Contact person" },
  { key: "email", label: "Email" },
  { key: "phone", label: "Phone" },
  { key: "source", label: "Source" },
  { key: "rating", label: "Rating", options: [{ value: "HOT", label: "Hot" }, { value: "WARM", label: "Warm" }, { value: "COLD", label: "Cold" }] },
  { key: "industry", label: "Industry" },
  { key: "region", label: "Region" },
  { key: "estimatedValue", label: "Estimated value", type: "number" },
  { key: "description", label: "Notes" }
];

export function Leads({ session }: { session: Session }) {
  const can = useCan(session);
  const [status, setStatus] = useState("");
  const [q, setQ] = useState("");
  const [editing, setEditing] = useState<Partial<Lead> | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [disqualifying, setDisqualifying] = useState<Lead | null>(null);
  const [reason, setReason] = useState("NO_BUDGET");
  const path = `/crm/api/leads?${status ? `status=${status}&` : ""}${q ? `q=${encodeURIComponent(q)}` : ""}`;
  const leads = useData<Lead[]>(path, session, []);
  const lookups = useData<{ id: string; kind: string; code: string; label: string }[]>("/crm/api/settings/lookups?kind=LOSS_REASON", session, []);
  const [converted, setConverted] = useState<string | null>(null);

  async function act(fn: () => Promise<unknown>) {
    setError(null);
    try { await fn(); leads.reload(); } catch (e) { setError((e as Error).message); }
  }

  return (
    <>
      <PageHeader title="Leads" subtitle="Qualify prospects, then convert them to opportunities" actions={
        <>
          <input className="search" placeholder="Search leads" value={q} onChange={(e) => setQ(e.target.value)} />
          <select value={status} onChange={(e) => setStatus(e.target.value)}>
            <option value="">All statuses</option>
            {["NEW", "CONTACTED", "QUALIFIED", "CONVERTED", "DISQUALIFIED"].map((s) => <option key={s}>{s}</option>)}
          </select>
          {can("crm:leads:create") && <Button onClick={() => setEditing({ rating: "WARM" } as Partial<Lead>)}>New lead</Button>}
        </>
      } />
      <ErrorBox message={leads.error ?? error} />
      {converted && <p className="small good-text">Converted to opportunity “{converted}”. Find it under Opportunities.</p>}
      <Card>
        {leads.data.length === 0 && !leads.loading ? <Empty text="No leads match." /> : (
          <Table headers={["Lead", "Company", "Contact", "Source", "Rating", "Value", "Status", ""]}>
            {leads.data.map((l) => (
              <tr key={l.id}>
                <td><strong>{l.name}</strong></td>
                <td>{l.companyName ?? "—"}</td>
                <td>{l.contactName ?? "—"}</td>
                <td>{l.source ?? "—"}</td>
                <td>{l.rating ? <Badge tone={RATING_TONE[l.rating]}>{l.rating}</Badge> : "—"}</td>
                <td>{money(l.estimatedValue, l.currency)}</td>
                <td><Badge tone={LEAD_TONE[l.status]}>{l.status}</Badge></td>
                <td className="right actions-cell">
                  {can("crm:leads:update") && l.status === "NEW" && <Button variant="ghost" onClick={() => act(() => api(`/crm/api/leads/${l.id}/status`, { method: "PATCH", json: { status: "CONTACTED" } }, session))}>Contacted</Button>}
                  {can("crm:leads:update") && (l.status === "NEW" || l.status === "CONTACTED") && <Button variant="ghost" onClick={() => act(() => api(`/crm/api/leads/${l.id}/status`, { method: "PATCH", json: { status: "QUALIFIED" } }, session))}>Qualify</Button>}
                  {can("crm:leads:update") && l.status !== "CONVERTED" && l.status !== "DISQUALIFIED" && <Button variant="ghost" onClick={() => setDisqualifying(l)}>Disqualify</Button>}
                  {can("crm:leads:update") && l.status === "QUALIFIED" && <Button variant="ghost" onClick={async () => { setError(null); try { const o = await api<{ name: string }>(`/crm/api/leads/${l.id}/convert`, { method: "POST" }, session); setConverted(o.name); leads.reload(); } catch (e) { setError((e as Error).message); } }}>Convert</Button>}
                  {can("crm:leads:update") && <Button variant="ghost" onClick={() => setEditing(l)}>Edit</Button>}
                </td>
              </tr>
            ))}
          </Table>
        )}
      </Card>
      {editing && (
        <RecordForm
          title={editing.id ? "Edit lead" : "New lead"}
          fields={leadFields}
          initial={Object.fromEntries(leadFields.map((f) => [f.key, String((editing as any)[f.key] ?? "")]))}
          session={session}
          path={editing.id ? `/crm/api/leads/${editing.id}` : "/crm/api/leads"}
          method={editing.id ? "PUT" : "POST"}
          onClose={() => setEditing(null)}
          onSave={() => { setEditing(null); leads.reload(); }}
        />
      )}
      {disqualifying && (
        <Modal title={`Disqualify “${disqualifying.name}”`} onClose={() => setDisqualifying(null)}
          footer={<><Button variant="ghost" onClick={() => setDisqualifying(null)}>Cancel</Button>
            <Button variant="danger" onClick={async () => { await act(() => api(`/crm/api/leads/${disqualifying.id}/status`, { method: "PATCH", json: { status: "DISQUALIFIED", lossReason: reason } }, session)); setDisqualifying(null); }}>Disqualify</Button></>}>
          <Field label="Loss reason *" full>
            <select value={reason} onChange={(e) => setReason(e.target.value)}>
              {lookups.data.map((r) => <option key={r.code} value={r.code}>{r.label}</option>)}
            </select>
          </Field>
        </Modal>
      )}
    </>
  );
}

export function Activities({ session }: { session: Session }) {
  const can = useCan(session);
  const [scope, setScope] = useState("mine");
  const [kind, setKind] = useState("");
  const [editing, setEditing] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const acts = useData<Activity[]>(`/crm/api/activities?scope=${scope}${kind ? `&kind=${kind}` : ""}`, session, []);
  const counts = { OPEN: acts.data.filter((a) => a.status === "OPEN").length };

  async function toggle(a: Activity) {
    setError(null);
    try {
      await api(`/crm/api/activities/${a.id}/status`, { method: "PATCH", json: { status: a.status === "DONE" ? "OPEN" : "DONE" } }, session);
      acts.reload();
    } catch (e) { setError((e as Error).message); }
  }

  return (
    <>
      <PageHeader title="Activities" subtitle={`${counts.OPEN} open in this view`} actions={
        <>
          <select value={scope} onChange={(e) => setScope(e.target.value)}>
            <option value="mine">Open – assigned to me</option>
            <option value="all">All activities</option>
            <option value="done">Completed</option>
          </select>
          <select value={kind} onChange={(e) => setKind(e.target.value)}>
            <option value="">All types</option>
            {["CALL", "TODO", "VISIT", "MEETING", "EMAIL"].map((k) => <option key={k}>{k}</option>)}
          </select>
          {can("crm:activities:create") && <Button onClick={() => setEditing(true)}>New activity</Button>}
        </>
      } />
      <ErrorBox message={acts.error ?? error} />
      <Card>
        {acts.data.length === 0 && !acts.loading ? <Empty text="No activities here." /> : (
          <Table headers={["", "Activity", "Type", "Due", "Status", "Notes"]}>
            {acts.data.map((a) => (
              <tr key={a.id}>
                <td>{can("crm:activities:update") && <input type="checkbox" checked={a.status === "DONE"} onChange={() => toggle(a)} />}</td>
                <td className={a.status === "DONE" ? "done" : ""}><strong>{a.subject}</strong></td>
                <td><Badge tone="info">{a.kind}</Badge></td>
                <td>{shortDate(a.dueAt)}</td>
                <td>{a.status === "DONE" ? <Badge tone="good">Done</Badge> : <Badge>Open</Badge>}</td>
                <td className="muted small">{a.notes ?? "—"}</td>
              </tr>
            ))}
          </Table>
        )}
      </Card>
      {editing && (
        <RecordForm
          title="New activity"
          fields={[
            { key: "subject", label: "Subject", required: true },
            { key: "kind", label: "Type", options: [{ value: "CALL", label: "Call" }, { value: "TODO", label: "To-do" }, { value: "VISIT", label: "Visit" }, { value: "MEETING", label: "Meeting" }, { value: "EMAIL", label: "E-mail" }] },
            { key: "dueAt", label: "Due (ISO date-time)", type: "datetime-local" },
            { key: "durationMinutes", label: "Duration (minutes)", type: "number" },
            { key: "notes", label: "Notes" }
          ]}
          initial={{ kind: "TODO", subject: "", dueAt: "", durationMinutes: "", notes: "" }}
          session={session}
          path="/crm/api/activities"
          method="POST"
          onClose={() => setEditing(false)}
          onSave={() => { setEditing(false); acts.reload(); }}
        />
      )}
    </>
  );
}

export function Contracts({ session }: { session: Session }) {
  const can = useCan(session);
  const [status, setStatus] = useState("");
  const [editing, setEditing] = useState<Partial<Contract> | null>(null);
  const contracts = useData<Contract[]>(`/crm/api/contracts${status ? `?status=${status}` : ""}`, session, []);
  const companies = useData<Company[]>("/crm/api/companies", session, []);
  const companyName = new Map(companies.data.map((c) => [c.id, c.name]));
  const fields = [
    { key: "title", label: "Contract title", required: true },
    { key: "status", label: "Status", options: ["DRAFT", "ACTIVE", "EXPIRED", "TERMINATED"].map((s) => ({ value: s, label: s })) },
    { key: "companyId", label: "Company", options: companies.data.map((c) => ({ value: c.id, label: c.name })) },
    { key: "startDate", label: "Start date", type: "date" },
    { key: "endDate", label: "End date", type: "date" },
    { key: "value", label: "Contract value", type: "number" },
    { key: "notes", label: "Notes" }
  ];
  return (
    <>
      <PageHeader title="Contracts" subtitle="Agreements with customers and vendors" actions={
        <>
          <select value={status} onChange={(e) => setStatus(e.target.value)}>
            <option value="">All statuses</option>
            {["DRAFT", "ACTIVE", "EXPIRED", "TERMINATED"].map((s) => <option key={s}>{s}</option>)}
          </select>
          {can("crm:contracts:create") && <Button onClick={() => setEditing({ status: "DRAFT" } as Partial<Contract>)}>New contract</Button>}
        </>
      } />
      <ErrorBox message={contracts.error} />
      <Card>
        {contracts.data.length === 0 && !contracts.loading ? <Empty text="No contracts." /> : (
          <Table headers={["Contract", "Company", "Status", "Value", "Term", ""]}>
            {contracts.data.map((c) => (
              <tr key={c.id}>
                <td><strong>{c.title}</strong></td>
                <td>{c.companyId ? companyName.get(c.companyId) ?? "—" : "—"}</td>
                <td><Badge tone={c.status === "ACTIVE" ? "good" : c.status === "EXPIRED" ? "warn" : c.status === "TERMINATED" ? "bad" : "neutral"}>{c.status}</Badge></td>
                <td>{money(c.value, c.currency)}</td>
                <td className="small">{shortDate(c.startDate)} → {shortDate(c.endDate)}</td>
                <td className="right">{can("crm:contracts:update") && <Button variant="ghost" onClick={() => setEditing(c)}>Edit</Button>}</td>
              </tr>
            ))}
          </Table>
        )}
      </Card>
      {editing && (
        <RecordForm
          title={editing.id ? "Edit contract" : "New contract"}
          fields={fields}
          initial={Object.fromEntries(fields.map((f) => [f.key, String((editing as any)[f.key] ?? "")]))}
          session={session}
          path={editing.id ? `/crm/api/contracts/${editing.id}` : "/crm/api/contracts"}
          method={editing.id ? "PUT" : "POST"}
          onClose={() => setEditing(null)}
          onSave={() => { setEditing(null); contracts.reload(); }}
        />
      )}
    </>
  );
}
