import { useEffect, useState } from "react";
import { api } from "../api";
import type { Session } from "../types";
import { useT } from "../i18n/locale";
import { Button, Card, ErrorBox, Field } from "./ui";

interface NotificationSettings { retentionDays: number; maxRetentionDays: number }

/** Company notification properties: how long a new notification stays in the top-right panel. Admins edit it. */
export function NotificationSettingsCard({ session }: { session: Session }) {
  const { t } = useT();
  const [days, setDays] = useState<string>("");
  const [max, setMax] = useState(365);
  const [saved, setSaved] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [saving, setSaving] = useState(false);

  useEffect(() => {
    api<NotificationSettings>("/crm/api/notification-settings", { method: "GET" }, session)
      .then((s) => {
        setDays(String(s.retentionDays));
        setMax(s.maxRetentionDays);
      })
      .catch((e: Error) => setError(e.message));
  }, [session]);

  async function save() {
    setError(null);
    setSaved(false);
    const value = Number(days);
    if (!Number.isInteger(value) || value < 1 || value > max) {
      setError(t("notifications.durationRange", { max }));
      return;
    }
    setSaving(true);
    try {
      await api("/crm/api/notification-settings", { method: "PUT", json: { retentionDays: value } }, session);
      setSaved(true);
    } catch (e) {
      setError((e as Error).message);
    } finally {
      setSaving(false);
    }
  }

  return (
    <Card title={t("notifications.settingsTitle")}>
      <ErrorBox message={error} />
      <p className="muted small">{t("notifications.settingsHint")}</p>
      <div className="inline-form">
        <Field label={t("notifications.durationDays")}>
          <input type="number" min={1} max={max} value={days} onChange={(e) => { setDays(e.target.value); setSaved(false); }} />
        </Field>
        <Button onClick={save} disabled={saving}>{saving ? t("common.saving") : t("common.save")}</Button>
        {saved && <span className="good-text small">{t("notifications.saved")}</span>}
      </div>
    </Card>
  );
}
