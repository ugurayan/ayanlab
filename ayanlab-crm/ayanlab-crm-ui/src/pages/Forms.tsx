import { useState } from "react";
import { api, shortDate } from "../api";
import { useData, useCan } from "../useData";
import type { FormTemplate, Goal, Session } from "../types";
import { Badge, Button, Card, ErrorBox, Field, Modal, PageHeader, Table, Empty } from "../components/ui";
import { RecordForm } from "./Sales";

const GALLERY = [
  { name: "Blank form", description: "Start from an empty form.", fieldsJson: "[]" },
  { name: "Incoming calls", description: "See all the incoming calls to your company in one place.", fieldsJson: "[{\"name\":\"caller\",\"label\":\"Caller\",\"type\":\"text\"},{\"name\":\"reason\",\"label\":\"Reason\",\"type\":\"textarea\"}]" },
  { name: "Customer visits", description: "Monitor the customers you visit and had a meeting with.", fieldsJson: "[{\"name\":\"customer\",\"label\":\"Customer\",\"type\":\"text\",\"required\":true},{\"name\":\"visitDate\",\"label\":\"Visit date\",\"type\":\"date\",\"required\":true},{\"name\":\"notes\",\"label\":\"Notes\",\"type\":\"textarea\"}]" },
  { name: "Vacation request", description: "Keep better track of vacation requests.", fieldsJson: "[{\"name\":\"from\",\"label\":\"From\",\"type\":\"date\",\"required\":true},{\"name\":\"to\",\"label\":\"To\",\"type\":\"date\",\"required\":true},{\"name\":\"reason\",\"label\":\"Reason\",\"type\":\"textarea\"}]" },
  { name: "Sales reports", description: "Get daily sales reports from multiple points of sale.", fieldsJson: "[{\"name\":\"store\",\"label\":\"Store\",\"type\":\"text\"},{\"name\":\"revenue\",\"label\":\"Revenue\",\"type\":\"number\"}]" },
  { name: "Time sheets", description: "How much time are you spending for each client?", fieldsJson: "[{\"name\":\"client\",\"label\":\"Client\",\"type\":\"text\"},{\"name\":\"hours\",\"label\":\"Hours\",\"type\":\"number\"}]" },
  { name: "Shift reports", description: "Keep a log of every work shift.", fieldsJson: "[{\"name\":\"shift\",\"label\":\"Shift\",\"type\":\"text\"},{\"name\":\"summary\",\"label\":\"Summary\",\"type\":\"textarea\"}]" }
];

export function Forms({ session }: { session: Session }) {
  const can = useCan(session);
  const [q, setQ] = useState("");
  const [editing, setEditing] = useState<Partial<FormTemplate> | null>(null);
  const [fill, setFill] = useState<FormTemplate | null>(null);
  const [error, setError] = useState<string | null>(null);
  const forms = useData<FormTemplate[]>(`/crm/api/forms${q ? `?q=${encodeURIComponent(q)}` : ""}`, session, []);

  async function createFromGallery(t: typeof GALLERY[number]) {
    setError(null);
    try {
      await api("/crm/api/forms", { method: "POST", json: { name: t.name, description: t.description, category: "GALLERY", fieldsJson: t.fieldsJson, published: true } }, session);
      forms.reload();
    } catch (e) { setError((e as Error).message); }
  }

  return (
    <>
      <PageHeader title="Forms" subtitle="Collect structured information from your team and customers" actions={
        <>
          <input className="search" placeholder="Filter forms" value={q} onChange={(e) => setQ(e.target.value)} />
          {can("crm:forms:create") && <Button onClick={() => setEditing({ fieldsJson: "[]", published: true } as Partial<FormTemplate>)}>New form</Button>}
        </>
      } />
      <ErrorBox message={forms.error ?? error} />
      {can("crm:forms:create") && (
        <Card title="Choose from our gallery">
          <div className="gallery">
            {GALLERY.map((t) => (
              <div key={t.name} className="gallery-card">
                <strong>{t.name}</strong>
                <span className="muted small">{t.description}</span>
                <Button variant="ghost" onClick={() => createFromGallery(t)}>Add form</Button>
              </div>
            ))}
          </div>
        </Card>
      )}
      <Card title="Your forms">
        {forms.data.length === 0 && !forms.loading ? <Empty text="No forms yet." /> : (
          <Table headers={["Form", "Category", "Fields", "Status", "Updated", ""]}>
            {forms.data.map((f) => {
              let fieldCount = 0;
              try { fieldCount = (JSON.parse(f.fieldsJson) as unknown[]).length; } catch { fieldCount = 0; }
              return (
                <tr key={f.id}>
                  <td><strong>{f.name}</strong><div className="muted small">{f.description}</div></td>
                  <td>{f.category ?? "—"}</td>
                  <td>{fieldCount}</td>
                  <td>{f.published ? <Badge tone="good">Published</Badge> : <Badge>Draft</Badge>}</td>
                  <td>{shortDate((f as any).updatedAt)}</td>
                  <td className="right actions-cell">
                    {f.published && <Button variant="ghost" onClick={() => setFill(f)}>Fill in</Button>}
                    {can("crm:forms:update") && <Button variant="ghost" onClick={() => setEditing(f)}>Edit</Button>}
                  </td>
                </tr>
              );
            })}
          </Table>
        )}
      </Card>
      {editing && (
        <RecordForm
          title={editing.id ? "Edit form" : "New form"}
          fields={[
            { key: "name", label: "Form name", required: true },
            { key: "description", label: "Description" },
            { key: "category", label: "Category" },
            { key: "fieldsJson", label: "Fields (JSON array)" },
            { key: "published", label: "Published", options: [{ value: "true", label: "Yes" }, { value: "false", label: "No" }] }
          ]}
          initial={{ name: editing.name ?? "", description: editing.description ?? "", category: editing.category ?? "", fieldsJson: editing.fieldsJson ?? "[]", published: String(editing.published ?? true) }}
          session={session}
          path={editing.id ? `/crm/api/forms/${editing.id}` : "/crm/api/forms"}
          method={editing.id ? "PUT" : "POST"}
          onClose={() => setEditing(null)}
          onSave={() => { setEditing(null); forms.reload(); }}
        />
      )}
      {fill && <FillForm form={fill} session={session} onClose={() => setFill(null)} />}
    </>
  );
}

function FillForm({ form, session, onClose }: { form: FormTemplate; session: Session; onClose: () => void }) {
  let fields: { name: string; label: string; type: string; required?: boolean }[] = [];
  try { fields = JSON.parse(form.fieldsJson); } catch { fields = []; }
  const [values, setValues] = useState<Record<string, string>>({});
  const [error, setError] = useState<string | null>(null);
  const [done, setDone] = useState(false);
  async function submit() {
    setError(null);
    try {
      await api(`/crm/api/forms/${form.id}/submissions`, { method: "POST", json: { payloadJson: JSON.stringify(values) } }, session);
      setDone(true);
    } catch (e) { setError((e as Error).message); }
  }
  return (
    <Modal title={form.name} onClose={onClose} footer={done
      ? <Button onClick={onClose}>Close</Button>
      : <><Button variant="ghost" onClick={onClose}>Cancel</Button><Button onClick={submit}>Submit</Button></>}>
      {done ? <p className="good-text">Thanks, your response was submitted.</p> : (
        <div className="form-grid">
          {fields.length === 0 && <p className="muted">This form has no fields yet.</p>}
          {fields.map((f) => (
            <Field key={f.name} label={f.label + (f.required ? " *" : "")} full={f.type === "textarea"}>
              {f.type === "textarea" ? (
                <textarea rows={3} value={values[f.name] ?? ""} onChange={(e) => setValues({ ...values, [f.name]: e.target.value })} />
              ) : (
                <input type={f.type === "number" ? "number" : f.type === "date" ? "date" : "text"} value={values[f.name] ?? ""} onChange={(e) => setValues({ ...values, [f.name]: e.target.value })} />
              )}
            </Field>
          ))}
          <ErrorBox message={error} />
        </div>
      )}
    </Modal>
  );
}

export function Goals({ session }: { session: Session }) {
  const can = useCan(session);
  const [editing, setEditing] = useState(false);
  const goals = useData<Goal[]>("/crm/api/goals", session, []);
  return (
    <>
      <PageHeader title="Goals" subtitle="Targets for revenue, deals and activity" actions={
        can("crm:goals:create") && <Button onClick={() => setEditing(true)}>New goal</Button>
      } />
      <ErrorBox message={goals.error} />
      <Card>
        {goals.data.length === 0 && !goals.loading ? <Empty text="No goals yet." /> : (
          <Table headers={["Goal", "Metric", "Target", "Period", "Active"]}>
            {goals.data.map((g) => (
              <tr key={g.id}>
                <td><strong>{g.name}</strong></td>
                <td>{g.metric.replace(/_/g, " ").toLowerCase()}</td>
                <td>{g.target}</td>
                <td>{g.period.toLowerCase()}</td>
                <td>{g.active ? <Badge tone="good">Yes</Badge> : <Badge>No</Badge>}</td>
              </tr>
            ))}
          </Table>
        )}
      </Card>
      {editing && (
        <RecordForm
          title="New goal"
          fields={[
            { key: "name", label: "Goal name", required: true },
            { key: "metric", label: "Metric", options: [{ value: "WON_VALUE", label: "Won value" }, { value: "WON_COUNT", label: "Deals won" }, { value: "ACTIVITIES_DONE", label: "Activities completed" }, { value: "LEADS_CONVERTED", label: "Leads converted" }] },
            { key: "target", label: "Target", type: "number", required: true },
            { key: "period", label: "Period", options: [{ value: "MONTHLY", label: "Monthly" }, { value: "QUARTERLY", label: "Quarterly" }, { value: "YEARLY", label: "Yearly" }] }
          ]}
          initial={{ name: "", metric: "WON_VALUE", target: "", period: "MONTHLY" }}
          session={session}
          path="/crm/api/goals"
          method="POST"
          onClose={() => setEditing(false)}
          onSave={() => { setEditing(false); goals.reload(); }}
        />
      )}
    </>
  );
}
