import { useState } from "react";
import { api, money } from "../api";
import { useData, useCan } from "../useData";
import type { Company, Contact, Product, Session } from "../types";
import { Badge, Button, Card, ErrorBox, Field, Modal, PageHeader, Table, Empty } from "../components/ui";

type FormState = Record<string, string>;

/** Generic create/edit modal for flat records. */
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
      footer={<><Button variant="ghost" onClick={onClose}>Cancel</Button><Button onClick={save} disabled={busy}>{busy ? "Saving…" : "Save"}</Button></>}
    >
      <div className="form-grid">
        {fields.map((f) => (
          <Field key={f.key} label={f.label + (f.required ? " *" : "")}>
            {f.options ? (
              <select value={form[f.key] ?? ""} onChange={(e) => setForm({ ...form, [f.key]: e.target.value })}>
                <option value="">—</option>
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

const companyFields = [
  { key: "name", label: "Company name", required: true },
  { key: "email", label: "Email" },
  { key: "phone", label: "Phone" },
  { key: "website", label: "Website" },
  { key: "industry", label: "Industry" },
  { key: "city", label: "City" },
  { key: "state", label: "State" },
  { key: "country", label: "Country" }
];

export function Companies({ session }: { session: Session }) {
  const can = useCan(session);
  const [q, setQ] = useState("");
  const [editing, setEditing] = useState<Partial<Company> | null>(null);
  const path = `/crm/api/companies${q ? `?q=${encodeURIComponent(q)}` : ""}`;
  const { data, loading, error, reload } = useData<Company[]>(path, session, []);
  return (
    <>
      <PageHeader title="Companies" subtitle="Organisations you sell to" actions={
        <>
          <input className="search" placeholder="Search companies" value={q} onChange={(e) => setQ(e.target.value)} />
          {can("crm:companies:create") && <Button onClick={() => setEditing({})}>New company</Button>}
        </>
      } />
      <ErrorBox message={error} />
      <Card>
        {loading ? <p className="muted">Loading…</p> : data.length === 0 ? <Empty text="No companies match." /> : (
          <Table headers={["Name", "Industry", "Email", "Phone", "Location", ""]}>
            {data.map((c) => (
              <tr key={c.id}>
                <td><strong>{c.name}</strong></td>
                <td>{c.industry ?? "—"}</td>
                <td>{c.email ?? "—"}</td>
                <td>{c.phone ?? "—"}</td>
                <td>{[c.city, c.country].filter(Boolean).join(", ") || "—"}</td>
                <td className="right">{can("crm:companies:update") && <Button variant="ghost" onClick={() => setEditing(c)}>Edit</Button>}</td>
              </tr>
            ))}
          </Table>
        )}
      </Card>
      {editing && (
        <RecordForm
          title={editing.id ? "Edit company" : "New company"}
          fields={companyFields}
          initial={Object.fromEntries(companyFields.map((f) => [f.key, String((editing as any)[f.key] ?? "")]))}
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
  const can = useCan(session);
  const [q, setQ] = useState("");
  const [editing, setEditing] = useState<Partial<Contact> | null>(null);
  const companies = useData<Company[]>("/crm/api/companies", session, []);
  const companyName = new Map(companies.data.map((c) => [c.id, c.name]));
  const path = `/crm/api/contacts${q ? `?q=${encodeURIComponent(q)}` : ""}`;
  const { data, loading, error, reload } = useData<Contact[]>(path, session, []);
  const fields = [
    { key: "firstName", label: "First name", required: true },
    { key: "lastName", label: "Last name", required: true },
    { key: "jobTitle", label: "Job title" },
    { key: "email", label: "Email" },
    { key: "mobile", label: "Mobile" },
    { key: "companyId", label: "Company", options: companies.data.map((c) => ({ value: c.id, label: c.name })) }
  ];
  return (
    <>
      <PageHeader title="Contacts" subtitle="People at your companies" actions={
        <>
          <input className="search" placeholder="Search contacts" value={q} onChange={(e) => setQ(e.target.value)} />
          {can("crm:contacts:create") && <Button onClick={() => setEditing({})}>New contact</Button>}
        </>
      } />
      <ErrorBox message={error} />
      <Card>
        {loading ? <p className="muted">Loading…</p> : data.length === 0 ? <Empty text="No contacts match." /> : (
          <Table headers={["Name", "Title", "Company", "Email", "Mobile", ""]}>
            {data.map((c) => (
              <tr key={c.id}>
                <td><strong>{c.firstName} {c.lastName}</strong> {c.starred && <Badge tone="warn">Starred</Badge>}</td>
                <td>{c.jobTitle ?? "—"}</td>
                <td>{c.companyId ? companyName.get(c.companyId) ?? "—" : "—"}</td>
                <td>{c.email ?? "—"}</td>
                <td>{c.mobile ?? "—"}</td>
                <td className="right">{can("crm:contacts:update") && <Button variant="ghost" onClick={() => setEditing(c)}>Edit</Button>}</td>
              </tr>
            ))}
          </Table>
        )}
      </Card>
      {editing && (
        <RecordForm
          title={editing.id ? "Edit contact" : "New contact"}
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

export function Products({ session }: { session: Session }) {
  const can = useCan(session);
  const [editing, setEditing] = useState<Partial<Product> | null>(null);
  const { data, loading, error, reload } = useData<Product[]>("/crm/api/products", session, []);
  const fields = [
    { key: "sku", label: "SKU", required: true },
    { key: "name", label: "Name", required: true },
    { key: "unitPrice", label: "Unit price", type: "number", required: true },
    { key: "taxRate", label: "Tax rate (%)", type: "number" },
    { key: "currency", label: "Currency" },
    { key: "description", label: "Description" }
  ];
  return (
    <>
      <PageHeader title="Products" subtitle="Catalogue used on quotes and orders" actions={
        can("crm:products:create") && <Button onClick={() => setEditing({ currency: "USD" } as any)}>New product</Button>
      } />
      <ErrorBox message={error} />
      <Card>
        {loading ? <p className="muted">Loading…</p> : data.length === 0 ? <Empty text="No products yet." /> : (
          <Table headers={["SKU", "Name", "Price", "Tax", "Status", ""]}>
            {data.map((p) => (
              <tr key={p.id}>
                <td>{p.sku}</td>
                <td><strong>{p.name}</strong></td>
                <td>{money(p.unitPrice, p.currency)}</td>
                <td>{p.taxRate}%</td>
                <td>{p.active ? <Badge tone="good">Active</Badge> : <Badge>Inactive</Badge>}</td>
                <td className="right">{can("crm:products:update") && <Button variant="ghost" onClick={() => setEditing(p)}>Edit</Button>}</td>
              </tr>
            ))}
          </Table>
        )}
      </Card>
      {editing && (
        <RecordForm
          title={editing.id ? "Edit product" : "New product"}
          fields={fields}
          initial={Object.fromEntries(fields.map((f) => [f.key, String((editing as any)[f.key] ?? "")]))}
          session={session}
          path={editing.id ? `/crm/api/products/${editing.id}` : "/crm/api/products"}
          method={editing.id ? "PUT" : "POST"}
          onClose={() => setEditing(null)}
          onSave={() => { setEditing(null); reload(); }}
        />
      )}
    </>
  );
}
