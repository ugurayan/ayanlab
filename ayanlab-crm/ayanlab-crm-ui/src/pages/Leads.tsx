import { useState } from "react";
import { api, money, shortDate } from "../api";
import { useData, useCan } from "../useData";
import type { Activity, Company, Contract, Lead, Session } from "../types";
import { Badge, Button, Card, ErrorBox, Modal, PageHeader, Table, Empty, Field } from "../components/ui";
import { RecordForm } from "./Sales";
import { useT } from "../i18n/locale";
import { ACTIVITY_TYPES, ActivityForm } from "../components/ActivityForm";

const LEAD_TONE: Record<string, "neutral" | "good" | "warn" | "bad" | "info"> = {
  NEW: "info", CONTACTED: "neutral", QUALIFIED: "good", CONVERTED: "good", DISQUALIFIED: "bad"
};
const RATING_TONE: Record<string, "neutral" | "good" | "warn" | "bad" | "info"> = { HOT: "bad", WARM: "warn", COLD: "info" };
const LEAD_STATUSES = ["NEW", "CONTACTED", "QUALIFIED", "CONVERTED", "DISQUALIFIED"];
const ACTIVITY_KINDS = ACTIVITY_TYPES;
const CONTRACT_STATUSES = ["DRAFT", "PREPARING", "WAITING_FOR_SIGNATURE", "SIGNED", "ACTIVE", "EXECUTED", "EXPIRED", "TERMINATED"];

export function Leads({ session }: { session: Session }) {
  const { t, tOr } = useT();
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

  const leadFields = [
    { key: "name", label: t("field.leadName"), required: true },
    { key: "companyName", label: t("field.company") },
    { key: "contactName", label: t("field.contactPerson") },
    { key: "email", label: t("field.email") },
    { key: "phone", label: t("field.phone") },
    { key: "source", label: t("field.source") },
    { key: "rating", label: t("field.rating"), options: ["HOT", "WARM", "COLD"].map((r) => ({ value: r, label: t(`rating.${r}`) })) },
    { key: "industry", label: t("field.industry") },
    { key: "region", label: t("field.region") },
    { key: "estimatedValue", label: t("field.estimatedValue"), type: "number" },
    { key: "description", label: t("field.notes") }
  ];

  async function act(fn: () => Promise<unknown>) {
    setError(null);
    try { await fn(); leads.reload(); } catch (e) { setError((e as Error).message); }
  }

  return (
    <>
      <PageHeader title={t("leads.title")} subtitle={t("leads.subtitle")} actions={
        <>
          <input className="search" placeholder={t("leads.search")} value={q} onChange={(e) => setQ(e.target.value)} />
          <select value={status} onChange={(e) => setStatus(e.target.value)}>
            <option value="">{t("leads.allStatuses")}</option>
            {LEAD_STATUSES.map((s) => <option key={s} value={s}>{t(`status.${s}`)}</option>)}
          </select>
          {can("crm:leads:create") && <Button onClick={() => setEditing({ rating: "WARM" } as Partial<Lead>)}>{t("leads.new")}</Button>}
        </>
      } />
      <ErrorBox message={leads.error ?? error} />
      {converted && <p className="small good-text">{t("leads.converted", { name: converted })}</p>}
      <Card>
        {leads.data.length === 0 && !leads.loading ? <Empty text={t("leads.empty")} /> : (
          <Table headers={[t("col.lead"), t("col.company"), t("col.contact"), t("col.source"), t("col.rating"), t("col.value"), t("col.status"), ""]}>
            {leads.data.map((l) => (
              <tr key={l.id}>
                <td><strong>{l.name}</strong></td>
                <td>{l.companyName ?? t("common.dash")}</td>
                <td>{l.contactName ?? t("common.dash")}</td>
                <td>{l.source ?? t("common.dash")}</td>
                <td>{l.rating ? <Badge tone={RATING_TONE[l.rating]}>{tOr(`rating.${l.rating}`, l.rating)}</Badge> : t("common.dash")}</td>
                <td>{money(l.estimatedValue, l.currency)}</td>
                <td><Badge tone={LEAD_TONE[l.status]}>{tOr(`status.${l.status}`, l.status)}</Badge></td>
                <td className="right actions-cell">
                  {can("crm:leads:update") && l.status === "NEW" && <Button variant="ghost" onClick={() => act(() => api(`/crm/api/leads/${l.id}/status`, { method: "PATCH", json: { status: "CONTACTED" } }, session))}>{t("action.contacted")}</Button>}
                  {can("crm:leads:update") && (l.status === "NEW" || l.status === "CONTACTED") && <Button variant="ghost" onClick={() => act(() => api(`/crm/api/leads/${l.id}/status`, { method: "PATCH", json: { status: "QUALIFIED" } }, session))}>{t("action.qualify")}</Button>}
                  {can("crm:leads:update") && l.status !== "CONVERTED" && l.status !== "DISQUALIFIED" && <Button variant="ghost" onClick={() => setDisqualifying(l)}>{t("action.disqualify")}</Button>}
                  {can("crm:leads:update") && l.status === "QUALIFIED" && <Button variant="ghost" onClick={async () => { setError(null); try { const o = await api<{ name: string }>(`/crm/api/leads/${l.id}/convert`, { method: "POST" }, session); setConverted(o.name); leads.reload(); } catch (e) { setError((e as Error).message); } }}>{t("action.convert")}</Button>}
                  {can("crm:leads:update") && <Button variant="ghost" onClick={() => setEditing(l)}>{t("common.edit")}</Button>}
                </td>
              </tr>
            ))}
          </Table>
        )}
      </Card>
      {editing && (
        <RecordForm
          title={editing.id ? t("leads.edit") : t("leads.newTitle")}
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
        <Modal title={t("leads.disqualifyTitle", { name: disqualifying.name })} onClose={() => setDisqualifying(null)}
          footer={<><Button variant="ghost" onClick={() => setDisqualifying(null)}>{t("common.cancel")}</Button>
            <Button variant="danger" onClick={async () => { await act(() => api(`/crm/api/leads/${disqualifying.id}/status`, { method: "PATCH", json: { status: "DISQUALIFIED", lossReason: reason } }, session)); setDisqualifying(null); }}>{t("action.disqualify")}</Button></>}>
          <Field label={t("field.lossReasonRequired")} full>
            <select value={reason} onChange={(e) => setReason(e.target.value)}>
              {lookups.data.map((r) => <option key={r.code} value={r.code}>{tOr(`lookupKind.${r.kind}`, r.label)}</option>)}
            </select>
          </Field>
        </Modal>
      )}
    </>
  );
}

export function Activities({ session }: { session: Session }) {
  const { t, tOr } = useT();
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
      <PageHeader title={t("activities.title")} subtitle={t("activities.subtitle", { count: counts.OPEN })} actions={
        <>
          <select value={scope} onChange={(e) => setScope(e.target.value)}>
            <option value="mine">{t("activities.scopeMine")}</option>
            <option value="all">{t("activities.scopeAll")}</option>
            <option value="done">{t("activities.scopeDone")}</option>
          </select>
          <select value={kind} onChange={(e) => setKind(e.target.value)}>
            <option value="">{t("activities.allTypes")}</option>
            {ACTIVITY_KINDS.map((k) => <option key={k} value={k}>{t(`kind.${k}`)}</option>)}
          </select>
          {can("crm:activities:create") && <Button onClick={() => setEditing(true)}>{t("activities.new")}</Button>}
        </>
      } />
      <ErrorBox message={acts.error ?? error} />
      <Card>
        {acts.data.length === 0 && !acts.loading ? <Empty text={t("activities.empty")} /> : (
          <Table headers={["", t("col.activity"), t("col.type"), t("col.due"), t("col.status"), t("col.notes"), t("activities.relations")]}>
            {acts.data.map((a) => (
              <tr key={a.id}>
                <td>{can("crm:activities:update") && <input type="checkbox" checked={a.status === "DONE"} onChange={() => toggle(a)} />}</td>
                <td className={a.status === "DONE" ? "done" : ""}><strong>{a.subject}</strong></td>
                <td><Badge tone="info">{tOr(`kind.${a.kind}`, a.kind)}</Badge></td>
                <td>{shortDate(a.dueAt)}</td>
                <td>{a.status === "DONE" ? <Badge tone="good">{t("status.DONE")}</Badge> : <Badge>{t("status.OPEN")}</Badge>}</td>
                <td className="muted small">{a.notes ?? t("common.dash")}</td>
                <td className="muted small">{a.relations.length === 0 ? t("common.dash") : t("activities.relationCount", { count: a.relations.length })}</td>
              </tr>
            ))}
          </Table>
        )}
      </Card>
      {editing && (
        <ActivityForm
          session={session}
          onClose={() => setEditing(false)}
          onSaved={() => { setEditing(false); acts.reload(); }}
        />
      )}
    </>
  );
}

export function Contracts({ session }: { session: Session }) {
  const { t, tOr } = useT();
  const can = useCan(session);
  const [status, setStatus] = useState("");
  const [editing, setEditing] = useState<Partial<Contract> | null>(null);
  const contracts = useData<Contract[]>(`/crm/api/contracts${status ? `?status=${status}` : ""}`, session, []);
  const companies = useData<Company[]>("/crm/api/companies", session, []);
  const companyName = new Map(companies.data.map((c) => [c.id, c.name]));
  const fields = [
    { key: "title", label: t("field.contractTitle"), required: true },
    { key: "status", label: t("field.status"), options: CONTRACT_STATUSES.map((s) => ({ value: s, label: t(`status.${s}`) })) },
    { key: "companyId", label: t("field.company"), options: companies.data.map((c) => ({ value: c.id, label: c.name })) },
    { key: "startDate", label: t("field.startDate"), type: "date" },
    { key: "endDate", label: t("field.endDate"), type: "date" },
    { key: "value", label: t("field.contractValue"), type: "number" },
    { key: "notes", label: t("field.notes") }
  ];
  return (
    <>
      <PageHeader title={t("contracts.title")} subtitle={t("contracts.subtitle")} actions={
        <>
          <select value={status} onChange={(e) => setStatus(e.target.value)}>
            <option value="">{t("contracts.allStatuses")}</option>
            {CONTRACT_STATUSES.map((s) => <option key={s} value={s}>{t(`status.${s}`)}</option>)}
          </select>
          {can("crm:contracts:create") && <Button onClick={() => setEditing({ status: "DRAFT" } as Partial<Contract>)}>{t("contracts.new")}</Button>}
        </>
      } />
      <ErrorBox message={contracts.error} />
      <Card>
        {contracts.data.length === 0 && !contracts.loading ? <Empty text={t("contracts.empty")} /> : (
          <Table headers={[t("col.contract"), t("col.company"), t("col.status"), t("col.value"), t("col.term"), ""]}>
            {contracts.data.map((c) => (
              <tr key={c.id}>
                <td><strong>{c.title}</strong></td>
                <td>{c.companyId ? companyName.get(c.companyId) ?? t("common.dash") : t("common.dash")}</td>
                <td><Badge tone={c.status === "ACTIVE" ? "good" : c.status === "EXPIRED" ? "warn" : c.status === "TERMINATED" ? "bad" : "neutral"}>{tOr(`status.${c.status}`, c.status)}</Badge></td>
                <td>{money(c.value, c.currency)}</td>
                <td className="small">{shortDate(c.startDate)} → {shortDate(c.endDate)}</td>
                <td className="right">{can("crm:contracts:update") && <Button variant="ghost" onClick={() => setEditing(c)}>{t("common.edit")}</Button>}</td>
              </tr>
            ))}
          </Table>
        )}
      </Card>
      {editing && (
        <RecordForm
          title={editing.id ? t("contracts.edit") : t("contracts.newTitle")}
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
