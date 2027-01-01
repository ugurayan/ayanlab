import { useState } from "react";
import type { Session } from "../types";
import { api, platformApi, saveSession } from "../api";
import { readDisplayClaims, daysLeft } from "../lib/claims";
import { useT } from "../i18n/locale";
import { SidePanel } from "./SidePanel";
import { Button } from "@astryxdesign/core/Button";
import { TextInput } from "@astryxdesign/core/TextInput";
import { Text } from "@astryxdesign/core/Text";
import { VStack } from "@astryxdesign/core/Layout";
import { Banner } from "@astryxdesign/core/Banner";

type Channel = "email" | "mobile";

/**
 * Asks the platform for a new token after a verification, then reloads the CRM permissions, so the session carries
 * the updated verification claims without signing in again.
 */
async function refreshSession(session: Session): Promise<Session> {
  const tokens = await platformApi<{ accessToken: string; refreshToken: string }>(
    "/core/api/refresh",
    { method: "POST", json: { refreshToken: session.refreshToken, appKey: "crm" } },
    session,
  );
  const probe: Session = { ...session, accessToken: tokens.accessToken, refreshToken: tokens.refreshToken };
  const ctx = await api<{ permissions: string[]; roles: string[] }>("/crm/api/authorization/context", { method: "GET" }, probe);
  const next: Session = { ...probe, permissions: ctx.permissions ?? [], roles: ctx.roles ?? [] };
  saveSession(next);
  return next;
}

/**
 * Shows the demo days left and a neutral link to verify the account. The verification itself happens in a
 * right-side panel: send a code to the e-mail or mobile number, enter it, and the session is refreshed.
 */
export function AccountNotice({ session, onSessionChange }: { session: Session; onSessionChange: (s: Session) => void }) {
  const { t } = useT();
  const [open, setOpen] = useState(false);
  const claims = readDisplayClaims(session.accessToken);
  const emailPending = claims.ev === false;
  const mobilePending = claims.mv === false;
  const trialing = claims.entStatus === "TRIALING";
  const days = trialing ? daysLeft(claims.entEndsAt) : null;

  if (!emailPending && !mobilePending && !trialing) return null;

  return (
    <>
      <Banner
        status="info"
        container="section"
        collapsible={false}
        title={days !== null ? t("account.demoDaysLeft", { days }) : t("account.verifyNow")}
        endContent={(emailPending || mobilePending) ? (
          <Button label={t("account.verifyNow")} variant="secondary" size="sm" onClick={() => setOpen(true)} />
        ) : undefined}
      />
      {open && (
        <SidePanel title={t("account.panelTitle")} onClose={() => setOpen(false)}>
          <VStack gap={4}>
            {emailPending && <ChannelVerify channel="email" session={session} onSessionChange={onSessionChange} />}
            {mobilePending && <ChannelVerify channel="mobile" session={session} onSessionChange={onSessionChange} />}
            <Text type="supporting">{t("account.keepUntilVerified")}</Text>
          </VStack>
        </SidePanel>
      )}
    </>
  );
}

function ChannelVerify({ channel, session, onSessionChange }: { channel: Channel; session: Session; onSessionChange: (s: Session) => void }) {
  const { t } = useT();
  const [sent, setSent] = useState(false);
  const [code, setCode] = useState("");
  const [error, setError] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);
  const [done, setDone] = useState(false);

  const title = channel === "email" ? t("account.verifyEmail") : t("account.verifyMobile");

  async function send() {
    setBusy(true);
    setError(null);
    try {
      const result = await platformApi<{ sent: boolean }>("/core/api/me/verification/send", { method: "POST", json: { channel } }, session);
      // The platform answers 200 even when the provider rejected the message; only a sent code shows the entry field.
      if (!result?.sent) {
        setError(t("account.sendFailed"));
        return;
      }
      setSent(true);
    } catch (err) {
      setError(err instanceof Error ? err.message : t("account.sendFailed"));
    } finally {
      setBusy(false);
    }
  }

  async function confirm() {
    setBusy(true);
    setError(null);
    try {
      const ok = await platformApi<boolean>("/core/api/me/verification/confirm", { method: "POST", json: { channel, code: code.trim() } }, session);
      if (!ok) {
        setError(t("account.codeWrong"));
        return;
      }
      onSessionChange(await refreshSession(session));
      setDone(true);
    } catch (err) {
      setError(err instanceof Error ? err.message : t("account.codeWrong"));
    } finally {
      setBusy(false);
    }
  }

  if (done) {
    return <Text weight="medium">{title}: {t("account.verified")}</Text>;
  }

  return (
    <VStack gap={2}>
      <Text weight="medium">{title}</Text>
      {!sent ? (
        <Button label={t("account.sendCode")} variant="secondary" isLoading={busy} onClick={send} />
      ) : (
        <>
          <TextInput label={t("account.codeLabel")} value={code} onChange={setCode} />
          <Button label={t("account.confirm")} variant="primary" isLoading={busy} isDisabled={code.trim().length === 0} onClick={confirm} />
          <Button label={t("account.resendCode")} variant="ghost" isDisabled={busy} onClick={send} />
        </>
      )}
      {error && <Banner status="error" title={error} container="card" />}
    </VStack>
  );
}
