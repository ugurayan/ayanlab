import { useState } from "react";
import { api } from "../api";
import { useData, useCan } from "../useData";
import type { AutomationRule, Session } from "../types";
import { Badge, Button, Card, Empty, ErrorBox, PageHeader, Table } from "../components/ui";
import { useT } from "../i18n/locale";
import { RecordForm } from "./Sales";

const TRIGGERS = ["LEAD_CREATED", "TICKET_CREATED", "OPPORTUNITY_STAGE_CHANGED", "ORDER_STATUS_CHANGED", "CONTRACT_EXPIRING", "FORM_SUBMITTED", "ACTIVITY_DUE"];

/** Automation rules (Teamgram "Otomasyon"): trigger, conditions and actions stored as JSON. */
export function Automation({ session }: { session: Session }) {
  const { t, tOr } = useT();
  const can = useCan(session);
  const rules = useData<AutomationRule[]>("/crm/api/automations", session, []);
  const [editing, setEditing] = useState<Partial<AutomationRule> | null>(null);
  const [error, setError] = useState<string | null>(null);

  async function remove(id: string) {
    if (!window.confirm(t("automation.confirmDelete"))) return;
    setError(null);
    try {
      await api(`/crm/api/automations/${id}`, { method: "DELETE" }, session);
      rules.reload();
    } catch (e) {
      setError((e as Error).message);
    }
  }

  return (
    <>
      <PageHeader title={t("automation.title")} subtitle={t("automation.subtitle")} actions={
        can("crm:settings:update") && <Button onClick={() => setEditing({ active: true, conditionsJson: "[]", actionsJson: "[]" })}>{t("automation.new")}</Button>
      } />
      <ErrorBox message={rules.error ?? error} />
      <Card>
        {rules.data.length === 0 && !rules.loading ? <Empty text={t("automation.empty")} /> : (
          <Table headers={[t("field.name"), t("field.trigger"), t("field.active"), ""]}>
            {rules.data.map((r) => (
              <tr key={r.id}>
                <td><strong>{r.name}</strong></td>
                <td>{tOr(`trigger.${r.trigger}`, r.trigger)}</td>
                <td>{r.active ? <Badge tone="good">{t("common.yes")}</Badge> : <Badge>{t("common.no")}</Badge>}</td>
                <td className="right actions-cell">
                  {can("crm:settings:update") && <Button variant="ghost" onClick={() => setEditing(r)}>{t("common.edit")}</Button>}
                  {can("crm:settings:update") && <Button variant="ghost" onClick={() => remove(r.id)}>{t("common.delete")}</Button>}
                </td>
              </tr>
            ))}
          </Table>
        )}
      </Card>
      {editing && (
        <RecordForm
          title={editing.id ? t("automation.edit") : t("automation.newTitle")}
          fields={[
            { key: "name", label: t("field.name"), required: true },
            { key: "trigger", label: t("field.trigger"), required: true, options: TRIGGERS.map((v) => ({ value: v, label: tOr(`trigger.${v}`, v) })) },
            { key: "active", label: t("field.active"), options: [{ value: "true", label: t("common.yes") }, { value: "false", label: t("common.no") }] },
            { key: "conditionsJson", label: t("automation.conditions") },
            { key: "actionsJson", label: t("automation.actions") }
          ]}
          initial={{
            name: editing.name ?? "",
            trigger: editing.trigger ?? "",
            active: String(editing.active ?? true),
            conditionsJson: editing.conditionsJson ?? "[]",
            actionsJson: editing.actionsJson ?? "[]"
          }}
          session={session}
          path={editing.id ? `/crm/api/automations/${editing.id}` : "/crm/api/automations"}
          method={editing.id ? "PUT" : "POST"}
          onClose={() => setEditing(null)}
          onSave={() => { setEditing(null); rules.reload(); }}
        />
      )}
    </>
  );
}
