import { useState } from "react";
import { api, dateTime } from "../api";
import { useData, useCan } from "../useData";
import type { Department, Member, Reminder, Session } from "../types";
import { Badge, Button, Card, ErrorBox, Field, Modal, PageHeader, Table, Empty } from "../components/ui";
import { useT } from "../i18n/locale";

export function Team({ session }: { session: Session }) {
  const { t } = useT();
  const can = useCan(session);
  const [error, setError] = useState<string | null>(null);
  const members = useData<Member[]>("/crm/api/members", session, []);
  const departments = useData<Department[]>("/crm/api/departments", session, []);
  const deptName = new Map(departments.data.map((d) => [d.id, d.name]));
  const [newDepartment, setNewDepartment] = useState("");
  const [editing, setEditing] = useState<Member | null>(null);

  async function addDepartment() {
    setError(null);
    try {
      await api("/crm/api/departments", { method: "POST", json: { name: newDepartment, code: null } }, session);
      setNewDepartment("");
      departments.reload();
    } catch (e) {
      setError((e as Error).message);
    }
  }

  async function toggleActive(m: Member) {
    setError(null);
    try {
      await api(`/crm/api/members/${m.id}`, { method: "PUT", json: { departmentId: m.departmentId ?? null, displayName: m.displayName, jobTitle: m.jobTitle ?? null, active: !m.active } }, session);
      members.reload();
    } catch (e) {
      setError((e as Error).message);
    }
  }

  return (
    <>
      <PageHeader title={t("team.title")} subtitle={t("team.subtitle")} />
      <ErrorBox message={error ?? members.error} />
      <div className="grid-2">
        <Card title={t("team.members")}>
          {members.data.length === 0 && !members.loading ? <Empty text={t("team.empty")} /> : (
            <Table headers={[t("col.name"), t("col.title"), t("col.department"), t("col.status"), ""]}>
              {members.data.map((m) => (
                <tr key={m.id}>
                  <td><strong>{m.displayName}</strong></td>
                  <td>{m.jobTitle ?? t("common.dash")}</td>
                  <td>{m.departmentId ? deptName.get(m.departmentId) ?? t("common.dash") : t("common.dash")}</td>
                  <td>{m.active ? <Badge tone="good">{t("common.active")}</Badge> : <Badge>{t("common.inactive")}</Badge>}</td>
                  <td className="right actions-cell">
                    {can("crm:members:update") && <>
                      <Button variant="ghost" onClick={() => setEditing(m)}>{t("common.edit")}</Button>
                      <Button variant="ghost" onClick={() => toggleActive(m)}>{m.active ? t("action.deactivate") : t("action.activate")}</Button>
                    </>}
                  </td>
                </tr>
              ))}
            </Table>
          )}
        </Card>
        <Card title={t("team.departments")}>
          <ul className="list">
            {departments.data.map((d) => <li key={d.id}><strong>{d.name}</strong><span className="muted small">{d.code ?? ""}</span></li>)}
          </ul>
          {can("crm:departments:create") && (
            <div className="inline-form">
              <input placeholder={t("team.newDepartment")} value={newDepartment} onChange={(e) => setNewDepartment(e.target.value)} />
              <Button onClick={addDepartment} disabled={!newDepartment.trim()}>{t("common.add")}</Button>
            </div>
          )}
        </Card>
      </div>
      {editing && <EditMember member={editing} departments={departments.data} session={session} onClose={() => setEditing(null)} onSaved={() => { setEditing(null); members.reload(); }} />}
    </>
  );
}

function EditMember({ member, departments, session, onClose, onSaved }: { member: Member; departments: Department[]; session: Session; onClose: () => void; onSaved: () => void }) {
  const { t } = useT();
  const [displayName, setDisplayName] = useState(member.displayName);
  const [jobTitle, setJobTitle] = useState(member.jobTitle ?? "");
  const [departmentId, setDepartmentId] = useState(member.departmentId ?? "");
  const [error, setError] = useState<string | null>(null);
  async function save() {
    try {
      await api(`/crm/api/members/${member.id}`, { method: "PUT", json: { displayName, jobTitle: jobTitle || null, departmentId: departmentId || null, active: member.active } }, session);
      onSaved();
    } catch (e) {
      setError((e as Error).message);
    }
  }
  return (
    <Modal title={t("team.editMember")} onClose={onClose} footer={<><Button variant="ghost" onClick={onClose}>{t("common.cancel")}</Button><Button onClick={save}>{t("common.save")}</Button></>}>
      <div className="form-grid">
        <Field label={t("field.displayName")}><input value={displayName} onChange={(e) => setDisplayName(e.target.value)} /></Field>
        <Field label={t("field.jobTitle")}><input value={jobTitle} onChange={(e) => setJobTitle(e.target.value)} /></Field>
        <Field label={t("col.department")} full>
          <select value={departmentId} onChange={(e) => setDepartmentId(e.target.value)}>
            <option value="">{t("common.dash")}</option>
            {departments.map((d) => <option key={d.id} value={d.id}>{d.name}</option>)}
          </select>
        </Field>
      </div>
      <ErrorBox message={error} />
    </Modal>
  );
}

export function Reminders({ session }: { session: Session }) {
  const { t } = useT();
  const can = useCan(session);
  const [title, setTitle] = useState("");
  const [dueAt, setDueAt] = useState("");
  const [error, setError] = useState<string | null>(null);
  const reminders = useData<Reminder[]>("/crm/api/reminders", session, []);

  async function add() {
    setError(null);
    try {
      await api("/crm/api/reminders", { method: "POST", json: { title, details: null, dueAt: new Date(dueAt).toISOString(), recordType: null, recordId: null, done: false } }, session);
      setTitle(""); setDueAt("");
      reminders.reload();
    } catch (e) {
      setError((e as Error).message);
    }
  }

  async function toggle(r: Reminder) {
    setError(null);
    try {
      await api(`/crm/api/reminders/${r.id}`, { method: "PUT", json: { title: r.title, details: null, dueAt: r.dueAt, recordType: null, recordId: null, done: !r.done } }, session);
      reminders.reload();
    } catch (e) {
      setError((e as Error).message);
    }
  }

  return (
    <>
      <PageHeader title={t("reminders.title")} subtitle={t("reminders.subtitle")} />
      <ErrorBox message={error ?? reminders.error} />
      <Card>
        {can("crm:reminders:create") && (
          <div className="inline-form">
            <input placeholder={t("reminders.placeholder")} value={title} onChange={(e) => setTitle(e.target.value)} />
            <input type="datetime-local" value={dueAt} onChange={(e) => setDueAt(e.target.value)} />
            <Button onClick={add} disabled={!title || !dueAt}>{t("reminders.add")}</Button>
          </div>
        )}
        {reminders.data.length === 0 && !reminders.loading ? <Empty text={t("reminders.empty")} /> : (
          <Table headers={[t("col.title"), t("col.due"), ""]}>
            {reminders.data.map((r) => (
              <tr key={r.id}>
                <td className={r.done ? "done" : undefined}>{r.title}</td>
                <td className="muted small" style={{ whiteSpace: "nowrap" }}>{dateTime(r.dueAt)}</td>
                <td className="right actions-cell">
                  {can("crm:reminders:update") && <Button variant="ghost" onClick={() => toggle(r)}>{r.done ? t("action.reopen") : t("action.done")}</Button>}
                </td>
              </tr>
            ))}
          </Table>
        )}
      </Card>
    </>
  );
}
