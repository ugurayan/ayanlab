import { useState } from "react";
import { api } from "../api";
import { useData, useCan } from "../useData";
import type { EmailTemplate, Lookup, Session, Webhook } from "../types";
import { Badge, Button, Card, ErrorBox, PageHeader, Table, Empty } from "../components/ui";
import { RecordForm } from "./Sales";

const KINDS = [
  ["INDUSTRY", "Industries"], ["REGION", "Regions"], ["RELATIONSHIP_TYPE", "Relationship types"], ["LEAD_SOURCE", "Lead sources"],
  ["LOSS_REASON", "Loss reasons"], ["TICKET_SOURCE", "Ticket sources"], ["TICKET_TYPE", "Ticket types"], ["TICKET_CATEGORY", "Ticket categories"]
] as const;

/** Control panel (Teamgram "Ayarlar" → CRM settings): lookups, e-mail templates and webhooks. */
export function ControlPanel({ session }: { session: Session }) {
  const can = useCan(session);
  const [kind, setKind] = useState<string>("INDUSTRY");
  const [adding, setAdding] = useState(false);
  const [editingTpl, setEditingTpl] = useState<Partial<EmailTemplate> | null>(null);
  const [editingHook, setEditingHook] = useState<Partial<Webhook> | null>(null);
  const [error, setError] = useState<string | null>(null);
  const lookups = useData<Lookup[]>("/crm/api/settings/lookups", session, []);
  const templates = useData<EmailTemplate[]>("/crm/api/settings/email-templates", session, []);
  const hooks = useData<Webhook[]>("/crm/api/settings/webhooks", session, []);
  const rows = lookups.data.filter((l) => l.kind === kind);

  async function remove(path: string) {
    setError(null);
    try { await api(path, { method: "DELETE" }, session); lookups.reload(); templates.reload(); hooks.reload(); }
    catch (e) { setError((e as Error).message); }
  }

  return (
    <>
      <PageHeader title="Control panel" subtitle="Lists and integrations that shape how the CRM works" />
      <ErrorBox message={lookups.error ?? templates.error ?? hooks.error ?? error} />
      <div className="grid-2">
        <Card title="Lists" actions={
          <div className="actions">
            <select value={kind} onChange={(e) => setKind(e.target.value)}>
              {KINDS.map(([k, label]) => <option key={k} value={k}>{label}</option>)}
            </select>
            {can("crm:settings:update") && <Button onClick={() => setAdding(true)}>Add item</Button>}
          </div>
        }>
          {rows.length === 0 ? <Empty text="No items in this list." /> : (
            <ul className="list">
              {rows.map((r) => (
                <li key={r.id}>
                  <span>{r.label} <span className="muted small">({r.code})</span></span>
                  {can("crm:settings:update") && <Button variant="ghost" onClick={() => remove(`/crm/api/settings/lookups/${r.id}`)}>Remove</Button>}
                </li>
              ))}
            </ul>
          )}
        </Card>
        <Card title="E-mail templates" actions={can("crm:settings:update") && <Button onClick={() => setEditingTpl({})}>New template</Button>}>
          {templates.data.length === 0 ? <Empty text="No templates." /> : (
            <ul className="list">
              {templates.data.map((t) => (
                <li key={t.id}>
                  <div><strong>{t.name}</strong><div className="muted small">{t.subject}</div></div>
                  {can("crm:settings:update") && <span className="actions"><Button variant="ghost" onClick={() => setEditingTpl(t)}>Edit</Button><Button variant="ghost" onClick={() => remove(`/crm/api/settings/email-templates/${t.id}`)}>Delete</Button></span>}
                </li>
              ))}
            </ul>
          )}
        </Card>
      </div>
      <Card title="Webhooks" actions={can("crm:settings:update") && <Button onClick={() => setEditingHook({ eventType: "opportunity.won", active: true })}>New webhook</Button>}>
        {hooks.data.length === 0 ? <Empty text="No webhooks." /> : (
          <Table headers={["Name", "Event", "Endpoint", "Status", ""]}>
            {hooks.data.map((h) => (
              <tr key={h.id}>
                <td><strong>{h.name}</strong></td>
                <td>{h.eventType}</td>
                <td className="small">{h.url}</td>
                <td>{h.active ? <Badge tone="good">Active</Badge> : <Badge>Paused</Badge>}</td>
                <td className="right actions-cell">
                  {can("crm:settings:update") && <><Button variant="ghost" onClick={() => setEditingHook(h)}>Edit</Button><Button variant="ghost" onClick={() => remove(`/crm/api/settings/webhooks/${h.id}`)}>Delete</Button></>}
                </td>
              </tr>
            ))}
          </Table>
        )}
      </Card>
      {adding && (
        <RecordForm
          title={`Add to ${KINDS.find(([k]) => k === kind)?.[1] ?? "list"}`}
          fields={[{ key: "kind", label: "List", options: KINDS.map(([k, label]) => ({ value: k, label })) }, { key: "label", label: "Label", required: true }, { key: "code", label: "Code (e.g. TX)", required: true }, { key: "sortOrder", label: "Sort order", type: "number" }]}
          initial={{ kind, label: "", code: "", sortOrder: "" }}
          session={session}
          path="/crm/api/settings/lookups"
          method="POST"
          onClose={() => setAdding(false)}
          onSave={() => { setAdding(false); lookups.reload(); }}
        />
      )}
      {editingTpl && (
        <RecordForm
          title={editingTpl.id ? "Edit e-mail template" : "New e-mail template"}
          fields={[{ key: "name", label: "Name", required: true }, { key: "subject", label: "Subject" }, { key: "body", label: "Body (use {{contact}}, {{company}})" }]}
          initial={{ name: editingTpl.name ?? "", subject: editingTpl.subject ?? "", body: editingTpl.body ?? "" }}
          session={session}
          path={editingTpl.id ? `/crm/api/settings/email-templates/${editingTpl.id}` : "/crm/api/settings/email-templates"}
          method={editingTpl.id ? "PUT" : "POST"}
          onClose={() => setEditingTpl(null)}
          onSave={() => { setEditingTpl(null); templates.reload(); }}
        />
      )}
      {editingHook && (
        <RecordForm
          title={editingHook.id ? "Edit webhook" : "New webhook"}
          fields={[
            { key: "name", label: "Name", required: true },
            { key: "url", label: "Endpoint URL (https://…)", required: true },
            { key: "eventType", label: "Event", options: ["lead.created", "opportunity.won", "opportunity.lost", "quote.accepted", "order.created", "ticket.created"].map((v) => ({ value: v, label: v })) },
            { key: "active", label: "Active", options: [{ value: "true", label: "Yes" }, { value: "false", label: "No" }] }
          ]}
          initial={{ name: editingHook.name ?? "", url: editingHook.url ?? "", eventType: editingHook.eventType ?? "opportunity.won", active: String(editingHook.active ?? true) }}
          session={session}
          path={editingHook.id ? `/crm/api/settings/webhooks/${editingHook.id}` : "/crm/api/settings/webhooks"}
          method={editingHook.id ? "PUT" : "POST"}
          onClose={() => setEditingHook(null)}
          onSave={() => { setEditingHook(null); hooks.reload(); }}
        />
      )}
    </>
  );
}
