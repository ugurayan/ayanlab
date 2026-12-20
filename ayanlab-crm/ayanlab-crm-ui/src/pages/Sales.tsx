import { useState } from "react";
import { api } from "../api";
import { useData, useCan } from "../useData";
import type { Company, Contact, Session } from "../types";
import { Badge, Button, Card, ErrorBox, Field, Modal, PageHeader, Table, Empty } from "../components/ui";
import { useT } from "../i18n/locale";
import { RelatedRecordModal } from "../components/RecordExtrasPanel";

type FormState = Record<string, string>;

/** Generic create/edit modal for flat records. Field labels arrive already translated. */
export function RecordForm({
  title, fields, initial, onSave, onClose, session, path, method
}: {
  title: string;
  fields: { key: string; label: string; type?: string; required?: boolean; options?: { value: string; label: string }[] }[];
  initial: FormState;
  onSave: () => void;
  onClose: () => void;
  session: Session;
  path: string;
  method: "POST" | "PUT";
}) {
  const { t } = useT();
  const [form, setForm] = useState<FormState>(initial);
  const [error, setError] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);

  async function save() {
    setBusy(true);
    setError(null);
    try {
      const payload: Record<string, unknown> = {};
      for (const f of fields) {
        const v = form[f.key] ?? "";
        if (f.type === "number") payload[f.key] = v === "" ? null : Number(v);
        else if (f.type === "datetime-local") payload[f.key] = v === "" ? null : new Date(v).toISOString();
        else if (f.options && v === "") payload[f.key] = null;
        else payload[f.key] = v === "" ? null : v;
      }
      await api(path, { method, json: payload }, session);
      onSave();
    } catch (e) {
      setError((e as Error).message);
    } finally {
      setBusy(false);
    }
  }

  return (
    <Modal
      title={title}
      onClose={onClose}
      footer={<><Button variant="ghost" onClick={onClose}>{t("common.cancel")}</Button><Button onClick={save} disabled={busy}>{busy ? t("common.saving") : t("common.save")}</Button></>}
    >
      <div className="form-grid">
        {fields.map((f) => (
          <Field key={f.key} label={f.label + (f.required ? " *" : "")}>
            {f.options ? (
              <select value={form[f.key] ?? ""} onChange={(e) => setForm({ ...form, [f.key]: e.target.value })}>
                <option value="">{t("common.dash")}</option>
                {f.options.map((o) => <option key={o.value} value={o.value}>{o.label}</option>)}
              </select>
            ) : (
              <input type={f.type ?? "text"} value={form[f.key] ?? ""} onChange={(e) => setForm({ ...form, [f.key]: e.target.value })} />
            )}
          </Field>
        ))}
      </div>
      <ErrorBox message={error} />
    </Modal>
  );
}

export function Companies({ session }: { session: Session }) {
  const { t } = useT();
  const can = useCan(session);
  const [q, setQ] = useState("");
  const [editing, setEditing] = useState<Partial<Company> | null>(null);
  const [related, setRelated] = useState<{ id: string; title: string } | null>(null);
  const path = `/crm/api/companies${q ? `?q=${encodeURIComponent(q)}` : ""}`;
  const { data, loading, error, reload } = useData<Company[]>(path, session, []);
  const fields = [
    { key: "name", label: t("companies.nameField"), required: true },
    { key: "email", label: t("field.email") },
    { key: "phone", label: t("field.phone") },
    { key: "website", label: t("field.website") },
    { key: "industry", label: t("field.industry") },
    { key: "city", label: t("field.city") },
    { key: "state", label: t("field.state") },
    { key: "country", label: t("field.country") },
    { key: "tradingName", label: t("field.tradingName") },
    { key: "mobile", label: t("field.mobile") },
    { key: "fax", label: t("field.fax") },
    { key: "addressLine1", label: t("field.addressLine1") },
    { key: "addressLine2", label: t("field.addressLine2") },
    { key: "postalCode", label: t("field.postalCode") },
    { key: "taxId", label: t("field.taxId") },
    { key: "taxOffice", label: t("field.taxOffice") },
    { key: "paymentDueDays", label: t("field.paymentDueDays"), type: "number" },
    { key: "leadSource", label: t("field.source") },
    { key: "facebookUrl", label: t("field.facebook") },
    { key: "linkedinUrl", label: t("field.linkedin") },
    { key: "instagramUrl", label: t("field.instagram") },
    { key: "xUsername", label: t("field.xUsername") },
    { key: "geoLat", label: t("field.latitude"), type: "number" },
    { key: "geoLng", label: t("field.longitude"), type: "number" },
    { key: "description", label: t("field.notes") }
  ];
  return (
    <>
      <PageHeader title={t("companies.title")} subtitle={t("companies.subtitle")} actions={
        <>
          <input className="search" placeholder={t("companies.search")} value={q} onChange={(e) => setQ(e.target.value)} />
          {can("crm:companies:create") && <Button onClick={() => setEditing({})}>{t("companies.new")}</Button>}
        </>
      } />
      <ErrorBox message={error} />
      <Card>
        {loading ? <p className="muted">{t("common.loading")}</p> : data.length === 0 ? <Empty text={t("companies.empty")} /> : (
          <Table headers={[t("col.name"), t("col.industry"), t("col.email"), t("col.phone"), t("col.location"), ""]}>
            {data.map((c) => (
              <tr key={c.id}>
                <td><strong>{c.name}</strong></td>
                <td>{c.industry ?? t("common.dash")}</td>
                <td>{c.email ?? t("common.dash")}</td>
                <td>{c.phone ?? t("common.dash")}</td>
                <td>{[c.city, c.country].filter(Boolean).join(", ") || t("common.dash")}</td>
                <td className="right"><Button variant="ghost" onClick={() => setRelated({ id: c.id, title: c.name })}>{t("extras.details")}</Button>{can("crm:companies:update") && <Button variant="ghost" onClick={() => setEditing(c)}>{t("common.edit")}</Button>}</td>
              </tr>
            ))}
          </Table>
        )}
      </Card>
      {related && <RelatedRecordModal session={session} recordType="COMPANY" recordId={related.id} title={related.title} canEdit={can("crm:companies:update")} onClose={() => setRelated(null)} />}
      {editing && (
        <RecordForm
          title={editing.id ? t("companies.edit") : t("companies.newTitle")}
          fields={fields}
          initial={Object.fromEntries(fields.map((f) => [f.key, String((editing as any)[f.key] ?? "")]))}
          session={session}
          path={editing.id ? `/crm/api/companies/${editing.id}` : "/crm/api/companies"}
          method={editing.id ? "PUT" : "POST"}
          onClose={() => setEditing(null)}
          onSave={() => { setEditing(null); reload(); }}
        />
      )}
    </>
  );
}

export function Contacts({ session }: { session: Session }) {
  const { t } = useT();
  const can = useCan(session);
  const [q, setQ] = useState("");
  const [editing, setEditing] = useState<Partial<Contact> | null>(null);
  const [related, setRelated] = useState<{ id: string; title: string } | null>(null);
  const companies = useData<Company[]>("/crm/api/companies", session, []);
  const companyName = new Map(companies.data.map((c) => [c.id, c.name]));
  const path = `/crm/api/contacts${q ? `?q=${encodeURIComponent(q)}` : ""}`;
  const { data, loading, error, reload } = useData<Contact[]>(path, session, []);
  const fields = [
    { key: "firstName", label: t("field.firstName"), required: true },
    { key: "lastName", label: t("field.lastName"), required: true },
    { key: "jobTitle", label: t("field.jobTitle") },
    { key: "email", label: t("field.email") },
    { key: "mobile", label: t("field.mobile") },
    { key: "companyId", label: t("field.company"), options: companies.data.map((c) => ({ value: c.id, label: c.name })) },
    { key: "whatsapp", label: t("field.whatsapp") },
    { key: "workPhone", label: t("field.workPhone") },
    { key: "fax", label: t("field.fax") },
    { key: "website", label: t("field.website") },
    { key: "addressLine1", label: t("field.addressLine1") },
    { key: "city", label: t("field.city") },
    { key: "state", label: t("field.state") },
    { key: "postalCode", label: t("field.postalCode") },
    { key: "country", label: t("field.country") },
    { key: "identityNumber", label: t("field.identityNumber") },
    { key: "taxOffice", label: t("field.taxOffice") },
    { key: "gender", label: t("field.gender") },
    { key: "leadSource", label: t("field.source") },
    { key: "consentSource", label: t("field.consentSource") },
    { key: "consentDate", label: t("field.consentDate"), type: "date" },
    { key: "facebookUrl", label: t("field.facebook") },
    { key: "linkedinUrl", label: t("field.linkedin") },
    { key: "instagramUrl", label: t("field.instagram") },
    { key: "xUsername", label: t("field.xUsername") },
    { key: "geoLat", label: t("field.latitude"), type: "number" },
    { key: "geoLng", label: t("field.longitude"), type: "number" },
    { key: "paymentDueDays", label: t("field.paymentDueDays"), type: "number" },
    { key: "starred", label: t("contacts.starred"), options: [{ value: "true", label: t("common.yes") }, { value: "false", label: t("common.no") }] },
    { key: "description", label: t("field.notes") }
  ];
  return (
    <>
      <PageHeader title={t("contacts.title")} subtitle={t("contacts.subtitle")} actions={
        <>
          <input className="search" placeholder={t("contacts.search")} value={q} onChange={(e) => setQ(e.target.value)} />
          {can("crm:contacts:create") && <Button onClick={() => setEditing({})}>{t("contacts.new")}</Button>}
        </>
      } />
      <ErrorBox message={error} />
      <Card>
        {loading ? <p className="muted">{t("common.loading")}</p> : data.length === 0 ? <Empty text={t("contacts.empty")} /> : (
          <Table headers={[t("col.name"), t("col.title"), t("col.company"), t("col.email"), t("col.mobile"), ""]}>
            {data.map((c) => (
              <tr key={c.id}>
                <td><strong>{c.firstName} {c.lastName}</strong> {c.starred && <Badge tone="warn">{t("contacts.starred")}</Badge>}</td>
                <td>{c.jobTitle ?? t("common.dash")}</td>
                <td>{c.companyId ? companyName.get(c.companyId) ?? t("common.dash") : t("common.dash")}</td>
                <td>{c.email ?? t("common.dash")}</td>
                <td>{c.mobile ?? t("common.dash")}</td>
                <td className="right"><Button variant="ghost" onClick={() => setRelated({ id: c.id, title: `${c.firstName} ${c.lastName}` })}>{t("extras.details")}</Button>{can("crm:contacts:update") && <Button variant="ghost" onClick={() => setEditing(c)}>{t("common.edit")}</Button>}</td>
              </tr>
            ))}
          </Table>
        )}
      </Card>
      {related && <RelatedRecordModal session={session} recordType="CONTACT" recordId={related.id} title={related.title} canEdit={can("crm:contacts:update")} onClose={() => setRelated(null)} />}
      {editing && (
        <RecordForm
          title={editing.id ? t("contacts.edit") : t("contacts.newTitle")}
          fields={fields}
          initial={Object.fromEntries(fields.map((f) => [f.key, String((editing as any)[f.key] ?? "")]))}
          session={session}
          path={editing.id ? `/crm/api/contacts/${editing.id}` : "/crm/api/contacts"}
          method={editing.id ? "PUT" : "POST"}
          onClose={() => setEditing(null)}
          onSave={() => { setEditing(null); reload(); }}
        />
      )}
    </>
  );
}
