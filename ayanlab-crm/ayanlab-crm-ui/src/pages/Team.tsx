import { useState } from "react";
import { api } from "../api";
import { useData, useCan } from "../useData";
import type { Department, Member, Reminder, Session } from "../types";
import { Badge, Button, Card, ErrorBox, Field, Modal, PageHeader, Table, Empty } from "../components/ui";

export function Team({ session }: { session: Session }) {
  const can = useCan(session);
  const [error, setError] = useState<string | null>(null);
  const members = useData<Member[]>("/crm/api/members", session, []);
  const departments = useData<Department[]>("/crm/api/departments", session, []);
  const deptName = new Map(departments.data.map((d) => [d.id, d.name]));
  const [deptName2, setDeptName2] = useState("");
  const [editing, setEditing] = useState<Member | null>(null);

  async function addDepartment() {
    setError(null);
    try {
      await api("/crm/api/departments", { method: "POST", json: { name: deptName2, code: null } }, session);
      setDeptName2("");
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
      <PageHeader title="Team" subtitle="Members and departments that share access rights" />
      <ErrorBox message={error ?? members.error} />
      <div className="grid-2">
        <Card title="Members">
          {members.data.length === 0 && !members.loading ? <Empty text="No members." /> : (
            <Table headers={["Name", "Title", "Department", "Status", ""]}>
              {members.data.map((m) => (
                <tr key={m.id}>
                  <td><strong>{m.displayName}</strong></td>
                  <td>{m.jobTitle ?? "—"}</td>
                  <td>{m.departmentId ? deptName.get(m.departmentId) ?? "—" : "—"}</td>
                  <td>{m.active ? <Badge tone="good">Active</Badge> : <Badge>Inactive</Badge>}</td>
                  <td className="right actions-cell">
                    {can("crm:members:update") && <>
                      <Button variant="ghost" onClick={() => setEditing(m)}>Edit</Button>
                      <Button variant="ghost" onClick={() => toggleActive(m)}>{m.active ? "Deactivate" : "Activate"}</Button>
                    </>}
                  </td>
                </tr>
              ))}
            </Table>
          )}
        </Card>
        <Card title="Departments">
          <ul className="list">
            {departments.data.map((d) => <li key={d.id}><strong>{d.name}</strong><span className="muted small">{d.code ?? ""}</span></li>)}
          </ul>
          {can("crm:departments:create") && (
            <div className="inline-form">
              <input placeholder="New department name" value={deptName2} onChange={(e) => setDeptName2(e.target.value)} />
              <Button onClick={addDepartment} disabled={!deptName2.trim()}>Add</Button>
            </div>
          )}
        </Card>
      </div>
      {editing && <EditMember member={editing} departments={departments.data} session={session} onClose={() => setEditing(null)} onSaved={() => { setEditing(null); members.reload(); }} />}
    </>
  );
}

function EditMember({ member, departments, session, onClose, onSaved }: { member: Member; departments: Department[]; session: Session; onClose: () => void; onSaved: () => void }) {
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
    <Modal title="Edit member" onClose={onClose} footer={<><Button variant="ghost" onClick={onClose}>Cancel</Button><Button onClick={save}>Save</Button></>}>
      <div className="form-grid">
        <Field label="Display name"><input value={displayName} onChange={(e) => setDisplayName(e.target.value)} /></Field>
        <Field label="Job title"><input value={jobTitle} onChange={(e) => setJobTitle(e.target.value)} /></Field>
        <Field label="Department" full>
          <select value={departmentId} onChange={(e) => setDepartmentId(e.target.value)}>
            <option value="">—</option>
            {departments.map((d) => <option key={d.id} value={d.id}>{d.name}</option>)}
          </select>
        </Field>
      </div>
      <ErrorBox message={error} />
    </Modal>
  );
}

export function Reminders({ session }: { session: Session }) {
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
      <PageHeader title="Reminders" subtitle="Follow-ups. Only the owner can change a reminder." />
      <ErrorBox message={error ?? reminders.error} />
      <Card>
        {can("crm:reminders:create") && (
          <div className="inline-form">
            <input placeholder="What do you need to do?" value={title} onChange={(e) => setTitle(e.target.value)} />
            <input type="datetime-local" value={dueAt} onChange={(e) => setDueAt(e.target.value)} />
            <Button onClick={add} disabled={!title || !dueAt}>Add reminder</Button>
          </div>
        )}
        {reminders.data.length === 0 && !reminders.loading ? <Empty text="No reminders." /> : (
          <ul className="list">
            {reminders.data.map((r) => (
              <li key={r.id}>
                <span className={r.done ? "done" : ""}>{r.title}</span>
                <span className="muted small">{new Date(r.dueAt).toLocaleString("en-US")}</span>
                {can("crm:reminders:update") && <Button variant="ghost" onClick={() => toggle(r)}>{r.done ? "Reopen" : "Done"}</Button>}
              </li>
            ))}
          </ul>
        )}
      </Card>
    </>
  );
}
