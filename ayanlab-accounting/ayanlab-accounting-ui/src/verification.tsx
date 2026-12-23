import { useState } from 'react';
import { useT } from './i18n/locale';
import { platformRequest } from './platform';

export type Channel = 'email' | 'sms';

/**
 * One verification page: send a 6-digit code to the signed-in user's email or mobile, then confirm it.
 * Here the user asked for the code, so a failure is shown to them.
 */
export function VerifyChannelPage({ channel, target, onVerified }: { channel: Channel; target?: string; onVerified: () => void }) {
  const { t } = useT();
  const [sent, setSent] = useState(false);
  const [code, setCode] = useState('');
  const [busy, setBusy] = useState(false);
  const [note, setNote] = useState<string | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [verified, setVerified] = useState(false);
  const errText = (err: unknown) => (err instanceof Error ? err.message : t('common.unexpected_error'));
  const label = channel === 'email' ? t('gs.verify_email_label') : t('gs.verify_mobile_label');

  async function send() {
    setBusy(true); setError(null); setNote(null);
    try {
      const r = await platformRequest<{ sent: boolean }>('/me/verification/send', { method: 'POST', body: JSON.stringify({ channel }) });
      setSent(true);
      setNote(r.sent ? t('auth.verify_sent') : t('auth.verify_not_delivered'));
    } catch (err) {
      setError(errText(err));
    } finally {
      setBusy(false);
    }
  }

  async function confirm() {
    if (!/^\d{6}$/.test(code)) return;
    setBusy(true); setError(null);
    try {
      const ok = await platformRequest<boolean>('/me/verification/confirm', { method: 'POST', body: JSON.stringify({ channel, code }) });
      if (ok) {
        setVerified(true);
        setCode('');
        onVerified();
      } else {
        setError(t('auth.verify_wrong_code'));
      }
    } catch (err) {
      setError(errText(err));
    } finally {
      setBusy(false);
    }
  }

  return (
    <section className="gs-page">
      <h1>{label}</h1>
      <p className="gs-sub">{channel === 'email' ? t('gs.verify_email_sub') : t('gs.verify_mobile_sub')}</p>
      <div className="gs-card">
        <div className="verify-head">
          <span>{label}{target ? <>: <strong>{target}</strong></> : null}</span>
          {verified && <span className="verify-done">✓ {t('auth.verify_done')}</span>}
        </div>
        {!verified && (
          <>
            <button type="button" className="login-submit secondary" disabled={busy} onClick={() => void send()}>
              {sent ? t('auth.verify_resend') : channel === 'email' ? t('auth.verify_send_email') : t('auth.verify_send_sms')}
            </button>
            {note && <small className="gs-sub">{note}</small>}
            {sent && (
              <div className="verify-code">
                <input
                  inputMode="numeric"
                  autoComplete="one-time-code"
                  maxLength={6}
                  aria-label={t('auth.verify_code')}
                  placeholder={t('auth.verify_code')}
                  value={code}
                  onChange={(e) => setCode(e.target.value.replace(/\D/g, '').slice(0, 6))}
                />
                <button type="button" className="login-submit" disabled={busy || !/^\d{6}$/.test(code)} onClick={() => void confirm()}>
                  {t('auth.verify_confirm')}
                </button>
              </div>
            )}
            {error && <div className="login-error" role="alert">{error}</div>}
          </>
        )}
      </div>
    </section>
  );
}
