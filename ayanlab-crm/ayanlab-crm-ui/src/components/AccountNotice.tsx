import { useState } from "react";
import type { Session } from "../types";
import { readDisplayClaims, daysLeft } from "../lib/claims";
import { useT } from "../i18n/locale";
import { SidePanel } from "./SidePanel";

const PLATFORM_UI_URL = import.meta.env.VITE_PLATFORM_UI_URL ?? "http://localhost:3102";

/**
 * Shows, above the page, a red line while the e-mail or mobile number is not verified, and the demo days left.
 * Clicking the line opens a right-side panel with links to the verification pages.
 */
export function AccountNotice({ session }: { session: Session }) {
  const { t } = useT();
  const [open, setOpen] = useState(false);
  const claims = readDisplayClaims(session.accessToken);
  const emailPending = claims.ev === false;
  const mobilePending = claims.mv === false;
  const trialing = claims.entStatus === "TRIALING";
  const days = trialing ? daysLeft(claims.entEndsAt) : null;

  if (!emailPending && !mobilePending && !trialing) return null;

  const verifyUrl = (channel: "email" | "mobile") => new URL(`/verify?channel=${channel}`, PLATFORM_UI_URL).toString();

  return (
    <>
      {days !== null && (
        <div className="account-days" style={{ padding: "6px 16px", fontSize: 13, color: "#475569" }}>
          {t("account.demoDaysLeft", { days })}
        </div>
      )}
      {(emailPending || mobilePending) && (
        <button
          type="button"
          className="account-notice"
          onClick={() => setOpen(true)}
          style={{
            display: "block",
            width: "100%",
            textAlign: "left",
            padding: "10px 16px",
            background: "#fde2e2",
            color: "#b91c1c",
            border: 0,
            fontSize: 14,
            cursor: "pointer",
          }}
        >
          {t("account.criticalNotice")}
        </button>
      )}
      {open && (
        <SidePanel title={t("account.panelTitle")} onClose={() => setOpen(false)}>
          {emailPending && (
            <p><a href={verifyUrl("email")} target="_blank" rel="noreferrer">{t("account.verifyEmail")}</a></p>
          )}
          {mobilePending && (
            <p><a href={verifyUrl("mobile")} target="_blank" rel="noreferrer">{t("account.verifyMobile")}</a></p>
          )}
          <p className="small muted">{t("account.keepUntilVerified")}</p>
        </SidePanel>
      )}
    </>
  );
}
