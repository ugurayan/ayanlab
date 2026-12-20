import { useState } from "react";
import { api, shortDate } from "../api";
import { useData, useCan } from "../useData";
import type { Department, FormTemplate, Goal, Member, Session } from "../types";
import { FormSubmissionsModal } from "../components/FormSubmissionsModal";
import { Badge, Button, Card, ErrorBox, Field, Modal, PageHeader, Table, Empty } from "../components/ui";
import { RecordForm } from "./Sales";
import { useT } from "../i18n/locale";

// Field definitions are stored as JSON on the backend; they stay as authored. Only the gallery copy is translated.
const GALLERY = [
  { id: "blank", fieldsJson: "[]" },
  { id: "calls", fieldsJson: "[{\"name\":\"caller\",\"label\":\"Caller\",\"type\":\"text\"},{\"name\":\"reason\",\"label\":\"Reason\",\"type\":\"textarea\"}]" },
  { id: "visits", fieldsJson: "[{\"name\":\"customer\",\"label\":\"Customer\",\"type\":\"text\",\"required\":true},{\"name\":\"visitDate\",\"label\":\"Visit date\",\"type\":\"date\",\"required\":true},{\"name\":\"notes\",\"label\":\"Notes\",\"type\":\"textarea\"}]" },
  { id: "vacation", fieldsJson: "[{\"name\":\"from\",\"label\":\"From\",\"type\":\"date\",\"required\":true},{\"name\":\"to\",\"label\":\"To\",\"type\":\"date\",\"required\":true},{\"name\":\"reason\",\"label\":\"Reason\",\"type\":\"textarea\"}]" },
  { id: "sales", fieldsJson: "[{\"name\":\"store\",\"label\":\"Store\",\"type\":\"text\"},{\"name\":\"revenue\",\"label\":\"Revenue\",\"type\":\"number\"}]" },
  { id: "timesheets", fieldsJson: "[{\"name\":\"client\",\"label\":\"Client\",\"type\":\"text\"},{\"name\":\"hours\",\"label\":\"Hours\",\"type\":\"number\"}]" },
  { id: "shifts", fieldsJson: "[{\"name\":\"shift\",\"label\":\"Shift\",\"type\":\"text\"},{\"name\":\"summary\",\"label\":\"Summary\",\"type\":\"textarea\"}]" }
] as const;

export function Forms({ session }: { session: Session }) {
  const { t } = useT();
  const can = useCan(session);
  const [q, setQ] = useState("");
  const [editing, setEditing] = useState<Partial<FormTemplate> | null>(null);
  const [fill, setFill] = useState<FormTemplate | null>(null);
  const [reviewing, setReviewing] = useState<FormTemplate | null>(null);
  const [error, setError] = useState<string | null>(null);
  const forms = useData<FormTemplate[]>(`/crm/api/forms${q ? `?q=${encodeURIComponent(q)}` : ""}`, session, []);

  async function createFromGallery(g: typeof GALLERY[number]) {
    setError(null);
    const name = t(`gallery.${g.id}.name`);
    try {
      await api("/crm/api/forms", { method: "POST", json: { name, description: t(`gallery.${g.id}.description`), category: "GALLERY", fieldsJson: g.fieldsJson, published: true } }, session);
      forms.reload();
    } catch (e) { setError((e as Error).message); }
  }

  return (
    <>
      <PageHeader title={t("forms.title")} subtitle={t("forms.subtitle")} actions={
        <>
          <input className="search" placeholder={t("forms.filter")} value={q} onChange={(e) => setQ(e.target.value)} />
          {can("crm:forms:create") && <Button onClick={() => setEditing({ fieldsJson: "[]", published: true } as Partial<FormTemplate>)}>{t("forms.new")}</Button>}
        </>
      } />
      <ErrorBox message={forms.error ?? error} />
      {can("crm:forms:create") && (
        <Card title={t("forms.gallery")}>
          <div className="gallery">
            {GALLERY.map((g) => (
              <div key={g.id} className="gallery-card">
                <strong>{t(`gallery.${g.id}.name`)}</strong>
                <span className="muted small">{t(`gallery.${g.id}.description`)}</span>
                <Button variant="ghost" onClick={() => createFromGallery(g)}>{t("action.addForm")}</Button>
              </div>
            ))}
          </div>
        </Card>
      )}
      <Card title={t("forms.yours")}>
        {forms.data.length === 0 && !forms.loading ? <Empty text={t("forms.empty")} /> : (
          <Table headers={[t("col.form"), t("col.category"), t("col.fields"), t("col.status"), t("col.updated"), ""]}>
            {forms.data.map((f) => {
              let fieldCount = 0;
              try { fieldCount = (JSON.parse(f.fieldsJson) as unknown[]).length; } catch { fieldCount = 0; }
              return (
                <tr key={f.id}>
                  <td><strong>{f.name}</strong><div className="muted small">{f.description}</div></td>
                  <td>{f.category ?? t("common.dash")}</td>
                  <td>{fieldCount}</td>
                  <td>{f.published ? <Badge tone="good">{t("status.PUBLISHED")}</Badge> : <Badge>{t("status.DRAFT")}</Badge>}</td>
                  <td>{shortDate((f as any).updatedAt)}</td>
                  <td className="right actions-cell">
                    {f.published && <Button variant="ghost" onClick={() => setFill(f)}>{t("action.fillIn")}</Button>}
                    <Button variant="ghost" onClick={() => setReviewing(f)}>{t("forms.submissions")}</Button>
                    {can("crm:forms:update") && <Button variant="ghost" onClick={() => setEditing(f)}>{t("common.edit")}</Button>}
                  </td>
                </tr>
              );
            })}
          </Table>
        )}
      </Card>
      {editing && (
        <RecordForm
          title={editing.id ? t("forms.editTitle") : t("forms.newTitle")}
          fields={[
            { key: "name", label: t("field.formName"), required: true },
            { key: "description", label: t("field.description") },
            { key: "category", label: t("col.category") },
            { key: "fieldsJson", label: t("field.fieldsJson") },
            { key: "approvalMode", label: t("field.approval"), options: ["NONE", "REQUIRED", "MUST_BE_APPROVED_FIRST"].map((v) => ({ value: v, label: t(`approvalMode.${v}`) })) },
            { key: "published", label: t("field.published"), options: [{ value: "true", label: t("common.yes") }, { value: "false", label: t("common.no") }] }
          ]}
          initial={{ name: editing.name ?? "", description: editing.description ?? "", category: editing.category ?? "", fieldsJson: editing.fieldsJson ?? "[]", published: String(editing.published ?? true), approvalMode: editing.approvalMode ?? "NONE" }}
          session={session}
          path={editing.id ? `/crm/api/forms/${editing.id}` : "/crm/api/forms"}
          method={editing.id ? "PUT" : "POST"}
          onClose={() => setEditing(null)}
          onSave={() => { setEditing(null); forms.reload(); }}
        />
      )}
      {fill && <FillForm form={fill} session={session} onClose={() => setFill(null)} />}
      {reviewing && <FormSubmissionsModal session={session} form={reviewing} onClose={() => setReviewing(null)} />}
    </>
  );
}

function FillForm({ form, session, onClose }: { form: FormTemplate; session: Session; onClose: () => void }) {
  const { t } = useT();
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
      ? <Button onClick={onClose}>{t("common.close")}</Button>
      : <><Button variant="ghost" onClick={onClose}>{t("common.cancel")}</Button><Button onClick={submit}>{t("common.submit")}</Button></>}>
      {done ? <p className="good-text">{t("forms.thanks")}</p> : (
        <div className="form-grid">
          {fields.length === 0 && <p className="muted">{t("forms.noFields")}</p>}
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

const METRICS = ["WON_VALUE", "WON_COUNT", "ACTIVITIES_DONE", "LEADS_CONVERTED"];
const PERIODS = ["MONTHLY", "QUARTERLY", "YEARLY"];

export function Goals({ session }: { session: Session }) {
  const { t, tOr } = useT();
  const can = useCan(session);
  const [editing, setEditing] = useState(false);
  const goals = useData<Goal[]>("/crm/api/goals", session, []);
  const departments = useData<Department[]>("/crm/api/departments", session, []);
  const members = useData<Member[]>("/crm/api/members", session, []);
  return (
    <>
      <PageHeader title={t("goals.title")} subtitle={t("goals.subtitle")} actions={
        can("crm:goals:create") && <Button onClick={() => setEditing(true)}>{t("goals.new")}</Button>
      } />
      <ErrorBox message={goals.error} />
      <Card>
        {goals.data.length === 0 && !goals.loading ? <Empty text={t("goals.empty")} /> : (
          <Table headers={[t("col.goal"), t("col.metric"), t("col.target"), t("col.period"), t("col.active")]}>
            {goals.data.map((g) => (
              <tr key={g.id}>
                <td><strong>{g.name}</strong></td>
                <td>{tOr(`metric.${g.metric}`, g.metric.replace(/_/g, " ").toLowerCase())}</td>
                <td>{g.target}</td>
                <td>{tOr(`period.${g.period}`, g.period.toLowerCase())}</td>
                <td>{g.active ? <Badge tone="good">{t("common.yes")}</Badge> : <Badge>{t("common.no")}</Badge>}</td>
              </tr>
            ))}
          </Table>
        )}
      </Card>
      {editing && (
        <RecordForm
          title={t("goals.newTitle")}
          fields={[
            { key: "name", label: t("field.goalName"), required: true },
            { key: "metric", label: t("field.metric"), options: METRICS.map((m) => ({ value: m, label: t(`metric.${m}`) })) },
            { key: "target", label: t("field.target"), type: "number", required: true },
            { key: "period", label: t("field.period"), options: PERIODS.map((p) => ({ value: p, label: t(`period.${p}`) })) },
            { key: "scopeId", label: t("field.scope"), options: [
              ...departments.data.map((d) => ({ value: d.id, label: `${t("extras.departmentOption")}: ${d.name}` })),
              ...members.data.map((m) => ({ value: m.id, label: `${t("extras.memberOption")}: ${m.displayName}` }))
            ] },
            { key: "startDate", label: t("field.startDate"), type: "date" },
            { key: "tagFilter", label: t("field.tagFilter") },
            { key: "tagMode", label: t("field.tagMode"), options: [{ value: "ANY", label: t("tagMode.ANY") }, { value: "ALL", label: t("tagMode.ALL") }] }
          ]}
          initial={{ name: "", metric: "WON_VALUE", target: "", period: "MONTHLY", scopeId: "", startDate: "", tagFilter: "", tagMode: "ALL" }}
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
