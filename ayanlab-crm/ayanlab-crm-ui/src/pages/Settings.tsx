import { useState } from "react";
import { api } from "../api";
import { useData, useCan } from "../useData";
import type { Session } from "../types";
import { Button, Card, ErrorBox, PageHeader } from "../components/ui";
import { useT } from "../i18n/locale";

export function Settings({ session }: { session: Session }) {
  const { t } = useT();
  const can = useCan(session);
  const prefs = useData<Record<string, string>>("/crm/api/settings/preferences", session, {});
  const [timezone, setTimezone] = useState<string | null>(null);
  const [currency, setCurrency] = useState<string | null>(null);
  const [saved, setSaved] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [feedback, setFeedback] = useState("");
  const [feedbackSent, setFeedbackSent] = useState(false);

  const tz = timezone ?? prefs.data.timezone ?? "America/New_York";
  const cur = currency ?? prefs.data.currency ?? "USD";

  async function save() {
    setError(null);
    try {
      await api("/crm/api/settings/preferences", { method: "PUT", json: { preferences: { timezone: tz, currency: cur } } }, session);
      setSaved(true);
      prefs.reload();
    } catch (e) {
      setError((e as Error).message);
    }
  }

  async function sendFeedback() {
    setError(null);
    try {
      await api("/crm/api/settings/feedback", { method: "POST", json: { message: feedback } }, session);
      setFeedback("");
      setFeedbackSent(true);
    } catch (e) {
      setError((e as Error).message);
    }
  }

  return (
    <>
      <PageHeader title={t("settings.title")} subtitle={t("settings.subtitle")} />
      <ErrorBox message={error ?? prefs.error} />
      <div className="grid-2">
        <Card title={t("settings.preferences")} actions={can("crm:settings:update") && <Button onClick={save}>{t("common.save")}</Button>}>
          <div className="form-grid">
            <label className="field"><span>{t("settings.timezone")}</span><input value={tz} onChange={(e) => { setTimezone(e.target.value); setSaved(false); }} /></label>
            <label className="field"><span>{t("settings.currency")}</span><input value={cur} onChange={(e) => { setCurrency(e.target.value); setSaved(false); }} /></label>
          </div>
          {saved && <p className="small good-text">{t("settings.saved")}</p>}
        </Card>
        <Card title={t("settings.sendFeedback")}>
          <textarea rows={5} value={feedback} onChange={(e) => { setFeedback(e.target.value); setFeedbackSent(false); }} placeholder={t("settings.feedbackPlaceholder")} />
          <div className="actions-right"><Button onClick={sendFeedback} disabled={!feedback.trim()}>{t("common.send")}</Button></div>
          {feedbackSent && <p className="small good-text">{t("settings.feedbackThanks")}</p>}
        </Card>
      </div>
    </>
  );
}
