import { useState } from "react";
import { api, shortDate } from "../api";
import { useData } from "../useData";
import type { FormSubmission, FormTemplate, Session } from "../types";
import { Badge, Button, Empty, ErrorBox, Modal, Table } from "./ui";
import { useT } from "../i18n/locale";

/** Submissions of one form with approve / reject actions for forms that require approval. */
export function FormSubmissionsModal({ session, form, onClose }: { session: Session; form: FormTemplate; onClose: () => void }) {
  const { t, tOr } = useT();
  const subs = useData<FormSubmission[]>(`/crm/api/forms/${form.id}/submissions`, session, []);
  const [error, setError] = useState<string | null>(null);

  async function decide(id: string, decision: "APPROVED" | "REJECTED") {
    setError(null);
    try {
      await api(`/crm/api/forms/submissions/${id}/approvals`, { method: "POST", json: { decision, comment: null } }, session);
      subs.reload();
    } catch (e) {
      setError((e as Error).message);
    }
  }

  return (
    <Modal title={form.name} onClose={onClose} footer={<Button variant="ghost" onClick={onClose}>{t("common.close")}</Button>}>
      <ErrorBox message={error ?? subs.error} />
      {subs.data.length === 0 && !subs.loading ? <Empty text={t("forms.noSubmissions")} /> : (
        <Table headers={[t("col.submitted"), t("field.payload"), t("field.status"), ""]}>
          {subs.data.map((s) => (
            <tr key={s.id}>
              <td>{shortDate(s.createdAt)}</td>
              <td className="small">{s.payloadJson.length > 160 ? `${s.payloadJson.slice(0, 160)}…` : s.payloadJson}</td>
              <td>
                {s.approvalStatus
                  ? <Badge tone={s.approvalStatus === "APPROVED" ? "good" : s.approvalStatus === "REJECTED" ? "bad" : "warn"}>{tOr(`approval.${s.approvalStatus}`, s.approvalStatus)}</Badge>
                  : <span className="muted">{t("common.dash")}</span>}
              </td>
              <td className="right actions-cell">
                {s.approvalStatus === "PENDING" && <Button variant="ghost" onClick={() => decide(s.id, "APPROVED")}>{t("action.approve")}</Button>}
                {s.approvalStatus === "PENDING" && <Button variant="ghost" onClick={() => decide(s.id, "REJECTED")}>{t("action.reject")}</Button>}
              </td>
            </tr>
          ))}
        </Table>
      )}
    </Modal>
  );
}
