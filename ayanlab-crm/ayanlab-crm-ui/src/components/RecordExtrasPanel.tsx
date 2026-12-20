import { useState, type ReactNode } from "react";
import { api, shortDate } from "../api";
import { useData } from "../useData";
import type { Address, Company, Contact, ContactPoint, Product, RecordLink, Session, SpecialDate } from "../types";
import { Badge, Button, Card, Empty, ErrorBox, Modal, Table } from "./ui";
import { RecordForm } from "../pages/Sales";
import { useT } from "../i18n/locale";

type Field = { key: string; label: string; type?: string; required?: boolean; options?: { value: string; label: string }[] };

const ADDRESS_TYPES = ["BUSINESS", "HOME", "DELIVERY", "BILLING", "OTHER"];
const CHANNELS = ["PHONE", "MOBILE", "WHATSAPP", "FAX", "EMAIL", "WEBSITE", "SOCIAL"];

/** Addresses, typed contact points, special dates and relations of one customer record. */
export function RecordExtrasPanel({ session, recordType, recordId, canEdit }: {
  session: Session; recordType: "COMPANY" | "CONTACT"; recordId: string; canEdit: boolean;
}) {
  const { t, tOr } = useT();
  const base = `/crm/api/records/${recordType.toLowerCase()}/${recordId}`;
  const addresses = useData<Address[]>(`${base}/addresses`, session, []);
  const points = useData<ContactPoint[]>(`${base}/contact-points`, session, []);
  const dates = useData<SpecialDate[]>(`${base}/special-dates`, session, []);
  const relations = useData<RecordLink[]>(`${base}/relations`, session, []);
  const companies = useData<Company[]>("/crm/api/companies", session, []);
  const contacts = useData<Contact[]>("/crm/api/contacts", session, []);
  const products = useData<Product[]>("/crm/api/products", session, []);

  const names = new Map<string, string>([
    ...companies.data.map((c) => [c.id, c.name] as [string, string]),
    ...contacts.data.map((c) => [c.id, `${c.firstName} ${c.lastName}`] as [string, string]),
    ...products.data.map((p) => [p.id, p.name] as [string, string])
  ]);
  const relationOptions = [
    ...companies.data.filter((c) => !(recordType === "COMPANY" && c.id === recordId)).map((c) => ({ value: c.id, label: `${t("nav.companies")}: ${c.name}` })),
    ...contacts.data.filter((c) => !(recordType === "CONTACT" && c.id === recordId)).map((c) => ({ value: c.id, label: `${t("nav.contacts")}: ${c.firstName} ${c.lastName}` })),
    ...products.data.map((p) => ({ value: p.id, label: `${t("nav.products")}: ${p.name}` }))
  ];
  const yesNo = [{ value: "true", label: t("common.yes") }, { value: "false", label: t("common.no") }];

  return (
    <>
      <SubSection<Address>
        session={session} title={t("extras.addresses")} basePath={`${base}/addresses`} canEdit={canEdit}
        rows={addresses.data} reload={addresses.reload} emptyText={t("extras.emptyAddresses")}
        columns={[
          { label: t("field.addressType"), render: (r) => tOr(`addressType.${r.addressType}`, r.addressType) },
          { label: t("field.addressLine1"), render: (r) => [r.line1, r.line2].filter(Boolean).join(", ") },
          { label: t("field.city"), render: (r) => [r.city, r.country].filter(Boolean).join(", ") || t("common.dash") },
          { label: "", render: (r) => r.primaryAddress ? <Badge tone="good">{t("extras.primary")}</Badge> : null }
        ]}
        fields={[
          { key: "addressType", label: t("field.addressType"), options: ADDRESS_TYPES.map((v) => ({ value: v, label: tOr(`addressType.${v}`, v) })) },
          { key: "line1", label: t("field.addressLine1"), required: true },
          { key: "line2", label: t("field.addressLine2") },
          { key: "city", label: t("field.city") },
          { key: "state", label: t("field.state") },
          { key: "postalCode", label: t("field.postalCode") },
          { key: "country", label: t("field.country") },
          { key: "primaryAddress", label: t("extras.primary"), options: yesNo }
        ]}
      />
      <SubSection<ContactPoint>
        session={session} title={t("extras.contactPoints")} basePath={`${base}/contact-points`} canEdit={canEdit}
        rows={points.data} reload={points.reload} emptyText={t("extras.emptyContactPoints")}
        columns={[
          { label: t("field.channel"), render: (r) => tOr(`channel.${r.channel}`, r.channel) },
          { label: t("field.value"), render: (r) => r.value },
          { label: t("field.label"), render: (r) => r.label ?? t("common.dash") },
          { label: "", render: (r) => r.primaryPoint ? <Badge tone="good">{t("extras.primary")}</Badge> : null }
        ]}
        fields={[
          { key: "channel", label: t("field.channel"), options: CHANNELS.map((v) => ({ value: v, label: tOr(`channel.${v}`, v) })) },
          { key: "label", label: t("field.label") },
          { key: "value", label: t("field.value"), required: true },
          { key: "countryCode", label: t("field.countryCode") },
          { key: "extension", label: t("field.extension") },
          { key: "primaryPoint", label: t("extras.primary"), options: yesNo }
        ]}
      />
      <SubSection<SpecialDate>
        session={session} title={t("extras.specialDates")} basePath={`${base}/special-dates`} canEdit={canEdit}
        rows={dates.data} reload={dates.reload} emptyText={t("extras.emptySpecialDates")}
        columns={[
          { label: t("field.label"), render: (r) => r.label },
          { label: t("field.date"), render: (r) => shortDate(r.dateValue) }
        ]}
        fields={[
          { key: "label", label: t("field.label"), required: true },
          { key: "dateValue", label: t("field.date"), type: "date", required: true }
        ]}
      />
      <SubSection<RecordLink>
        session={session} title={t("extras.relations")} basePath={`${base}/relations`} canEdit={canEdit}
        rows={relations.data} reload={relations.reload} emptyText={t("extras.emptyRelations")} editable={false}
        columns={[
          { label: t("field.type"), render: (r) => tOr(`recordType.${r.targetType}`, r.targetType) },
          { label: t("field.name"), render: (r) => names.get(r.targetId) ?? r.targetId },
          { label: t("field.role"), render: (r) => r.role ?? t("common.dash") }
        ]}
        fields={[
          { key: "targetId", label: t("extras.relatedRecord"), required: true, options: relationOptions },
          { key: "role", label: t("field.role") }
        ]}
      />
    </>
  );
}

/** Modal wrapper so list pages can open a record's extras without a dedicated page. */
export function RelatedRecordModal({ session, recordType, recordId, title, canEdit, onClose }: {
  session: Session; recordType: "COMPANY" | "CONTACT"; recordId: string; title: string; canEdit: boolean; onClose: () => void;
}) {
  const { t } = useT();
  return (
    <Modal title={title} onClose={onClose} footer={<Button variant="ghost" onClick={onClose}>{t("common.close")}</Button>}>
      <RecordExtrasPanel session={session} recordType={recordType} recordId={recordId} canEdit={canEdit} />
    </Modal>
  );
}

function SubSection<T extends { id: string }>({ session, title, basePath, rows, reload, columns, fields, canEdit, editable = true, emptyText }: {
  session: Session;
  title: string;
  basePath: string;
  rows: T[];
  reload: () => void;
  columns: { label: string; render: (row: T) => ReactNode }[];
  fields: Field[];
  canEdit: boolean;
  editable?: boolean;
  emptyText: string;
}) {
  const { t } = useT();
  const [editing, setEditing] = useState<T | "new" | null>(null);
  const [error, setError] = useState<string | null>(null);

  async function remove(id: string) {
    if (!window.confirm(t("extras.confirmDelete"))) return;
    setError(null);
    try {
      await api(`${basePath}/${id}`, { method: "DELETE" }, session);
      reload();
    } catch (e) {
      setError((e as Error).message);
    }
  }

  const blank = Object.fromEntries(fields.map((f) => [f.key, ""]));
  const initial = editing && editing !== "new"
    ? Object.fromEntries(fields.map((f) => [f.key, String((editing as unknown as Record<string, unknown>)[f.key] ?? "")]))
    : blank;

  return (
    <Card title={title} actions={canEdit && <Button variant="ghost" onClick={() => setEditing("new")}>{t("common.add")}</Button>}>
      <ErrorBox message={error} />
      {rows.length === 0 ? <Empty text={emptyText} /> : (
        <Table headers={[...columns.map((c) => c.label), ""]}>
          {rows.map((r) => (
            <tr key={r.id}>
              {columns.map((c, i) => <td key={i}>{c.render(r)}</td>)}
              <td className="right actions-cell">
                {canEdit && editable && <Button variant="ghost" onClick={() => setEditing(r)}>{t("common.edit")}</Button>}
                {canEdit && <Button variant="ghost" onClick={() => remove(r.id)}>{t("common.delete")}</Button>}
              </td>
            </tr>
          ))}
        </Table>
      )}
      {editing && (
        <RecordForm
          title={title}
          fields={fields}
          initial={initial}
          session={session}
          path={editing === "new" ? basePath : `${basePath}/${(editing as { id: string }).id}`}
          method={editing === "new" ? "POST" : "PUT"}
          onClose={() => setEditing(null)}
          onSave={() => { setEditing(null); reload(); }}
        />
      )}
    </Card>
  );
}
