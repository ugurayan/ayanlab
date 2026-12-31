import { useState } from "react";
import { Link, useSearchParams } from "react-router-dom";
import { apiRequest, ApiError } from "../api/client";

/** Channels the signed-in user can verify. Matches /core/api/me/verification/{send,confirm}. */
const CHANNEL_LABEL: Record<string, string> = {
  email: "email address",
  mobile: "mobile number",
};

/**
 * Sends a one-time code to the signed-in user's own email or mobile and confirms it.
 * Reached from the CRM "critical notifications" panel with ?channel=email or ?channel=mobile.
 */
export function VerifyPage() {
  const [params] = useSearchParams();
  const channel = params.get("channel") === "mobile" ? "mobile" : "email";
  const [code, setCode] = useState("");
  const [sent, setSent] = useState(false);
  const [verified, setVerified] = useState(false);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<string | null>(null);

  async function send() {
    setBusy(true);
    setError(null);
    try {
      await apiRequest("/core/api/me/verification/send", { method: "POST", body: { channel } });
      setSent(true);
    } catch (e) {
      setError(e instanceof ApiError ? e.message : "Could not send the code.");
    } finally {
      setBusy(false);
    }
  }

  async function confirm() {
    setBusy(true);
    setError(null);
    try {
      const res = await apiRequest<boolean>("/core/api/me/verification/confirm", {
        method: "POST",
        body: { channel, code: code.trim() },
      });
      if (res.data) {
        setVerified(true);
      } else {
        setError("The code is not correct or has expired.");
      }
    } catch (e) {
      setError(e instanceof ApiError ? e.message : "Could not verify the code.");
    } finally {
      setBusy(false);
    }
  }

  return (
    <section style={{ maxWidth: 520, margin: "48px auto", padding: "0 16px" }}>
      <h1 style={{ fontSize: 22, marginBottom: 8 }}>Verify your {CHANNEL_LABEL[channel]}</h1>
      {verified ? (
        <>
          <p>Your {CHANNEL_LABEL[channel]} is verified.</p>
          <Link to="/">Back to home</Link>
        </>
      ) : (
        <>
          <p style={{ color: "#475569" }}>
            We will send a one-time code to your {CHANNEL_LABEL[channel]}. Enter it below to finish verification.
          </p>
          <button type="button" onClick={send} disabled={busy}>
            {sent ? "Send a new code" : "Send code"}
          </button>
          {sent && (
            <div style={{ marginTop: 16, display: "flex", gap: 8 }}>
              <input
                aria-label="Verification code"
                inputMode="numeric"
                value={code}
                onChange={(e) => setCode(e.target.value)}
                placeholder="6-digit code"
              />
              <button type="button" onClick={confirm} disabled={busy || code.trim() === ""}>
                Verify
              </button>
            </div>
          )}
          {error && <p role="alert" style={{ color: "#b91c1c", marginTop: 12 }}>{error}</p>}
        </>
      )}
    </section>
  );
}
