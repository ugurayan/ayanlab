import { useState } from "react";
import { api } from "../api";
import { useData, useCan } from "../useData";
import type { EmailTemplate, Lookup, Session, Webhook } from "../types";
import { Badge, Button, Card, ErrorBox, PageHeader, Table, Empty } from "../components/ui";
import { RecordForm } from "./Sales";
import { NotificationSettingsCard } from "../components/NotificationSettingsCard";
import { MailSettingsCard } from "../components/MailSettingsCard";
import { useT } from "../i18n/locale";

const KINDS = ["INDUSTRY", "REGION", "RELATIONSHIP_TYPE", "LEAD_SOURCE", "LOSS_REASON", "TICKET_SOURCE", "TICKET_TYPE", "TICKET_CATEGORY"] as const;
// Webhook event names are technical identifiers the integrations depend on, so they are not translated.
const WEBHOOK_EVENTS = ["lead.created", "opportunity.won", "opportunity.lost", "quote.accepted", "order.created", "ticket.created"];

/** Control panel (Teamgram "Ayarlar" → CRM settings): lookups, e-mail templates and webhooks. */
export function ControlPanel({ session }: { session: Session }) {
  const { t } = useT();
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
  const kindLabel = (k: string) => t(`lookupKind.${k}`);

  async function remove(path: string) {
    setError(null);
    try { await api(path, { method: "DELETE" }, session); lookups.reload(); templates.reload(); hooks.reload(); }
    catch (e) { setError((e as Error).message); }
  }

  return (
    <>
      <PageHeader title={t("control.title")} subtitle={t("control.subtitle")} />
      <ErrorBox message={lookups.error ?? templates.error ?? hooks.error ?? error} />
      {can("crm:settings:update") && <NotificationSettingsCard session={session} />}
      {can("crm:settings:update") && <MailSettingsCard session={session} />}
      <div className="grid-2">
        <Card title={t("control.lists")} actions={
          <div className="actions">
            <select value={kind} onChange={(e) => setKind(e.target.value)}>
              {KINDS.map((k) => <option key={k} value={k}>{kindLabel(k)}</option>)}
            </select>
            {can("crm:settings:update") && <Button onClick={() => setAdding(true)}>{t("control.addItem")}</Button>}
          </div>
        }>
          {rows.length === 0 ? <Empty text={t("control.listEmpty")} /> : (
            <ul className="list">
              {rows.map((r) => (
                <li key={r.id}>
                  <span>{r.label} <span className="muted small">({r.code})</span></span>
                  {can("crm:settings:update") && <Button variant="ghost" onClick={() => remove(`/crm/api/settings/lookups/${r.id}`)}>{t("common.remove")}</Button>}
                </li>
              ))}
            </ul>
          )}
        </Card>
        <Card title={t("control.emailTemplates")} actions={can("crm:settings:update") && <Button onClick={() => setEditingTpl({})}>{t("control.newTemplate")}</Button>}>
          {templates.data.length === 0 ? <Empty text={t("control.templatesEmpty")} /> : (
            <ul className="list">
              {templates.data.map((tpl) => (
                <li key={tpl.id}>
                  <div><strong>{tpl.name}</strong><div className="muted small">{tpl.subject}</div></div>
                  {can("crm:settings:update") && <span className="actions"><Button variant="ghost" onClick={() => setEditingTpl(tpl)}>{t("common.edit")}</Button><Button variant="ghost" onClick={() => remove(`/crm/api/settings/email-templates/${tpl.id}`)}>{t("common.delete")}</Button></span>}
                </li>
              ))}
            </ul>
          )}
        </Card>
      </div>
      <Card title={t("control.webhooks")} actions={can("crm:settings:update") && <Button onClick={() => setEditingHook({ eventType: "opportunity.won", active: true })}>{t("control.newWebhook")}</Button>}>
        {hooks.data.length === 0 ? <Empty text={t("control.webhooksEmpty")} /> : (
          <Table headers={[t("control.webhookName"), t("col.event"), t("col.endpoint"), t("col.status"), ""]}>
            {hooks.data.map((h) => (
              <tr key={h.id}>
                <td><strong>{h.name}</strong></td>
                <td>{h.eventType}</td>
                <td className="small">{h.url}</td>
                <td>{h.active ? <Badge tone="good">{t("common.active")}</Badge> : <Badge>{t("control.paused")}</Badge>}</td>
                <td className="right actions-cell">
                  {can("crm:settings:update") && <><Button variant="ghost" onClick={() => setEditingHook(h)}>{t("common.edit")}</Button><Button variant="ghost" onClick={() => remove(`/crm/api/settings/webhooks/${h.id}`)}>{t("common.delete")}</Button></>}
                </td>
              </tr>
            ))}
          </Table>
        )}
      </Card>
      {adding && (
        <RecordForm
          title={t("control.addTo", { list: kindLabel(kind) })}
          fields={[
            { key: "kind", label: t("field.list"), options: KINDS.map((k) => ({ value: k, label: kindLabel(k) })) },
            { key: "label", label: t("field.label"), required: true },
            { key: "code", label: t("field.code"), required: true },
            { key: "sortOrder", label: t("field.sortOrder"), type: "number" }
          ]}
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
          title={editingTpl.id ? t("control.editTemplate") : t("control.newTemplateTitle")}
          fields={[{ key: "name", label: t("field.name"), required: true }, { key: "subject", label: t("col.subject") }, { key: "body", label: t("field.body") }]}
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
          title={editingHook.id ? t("control.editWebhook") : t("control.newWebhookTitle")}
          fields={[
            { key: "name", label: t("field.name"), required: true },
            { key: "url", label: t("field.endpointUrl"), required: true },
            { key: "eventType", label: t("field.event"), options: WEBHOOK_EVENTS.map((v) => ({ value: v, label: v })) },
            { key: "active", label: t("field.active"), options: [{ value: "true", label: t("common.yes") }, { value: "false", label: t("common.no") }] }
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
