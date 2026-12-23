import { ChangeEvent, FormEvent, InputHTMLAttributes, ReactNode, useState } from 'react';
import {
  getSession, LoginError, login, requestPasswordReset, requestUsernameReminder, resetPassword, Session, signup,
} from './auth';
import {
  checkPassword, formatUsPhone, isStrongPassword, isValidEmail, isValidName, isValidUsPhone, phoneDigits,
} from './authValidation';
import { checkAvailability, platformRequest } from './platform';
import { useT } from './i18n/locale';
import { LanguageSelect } from './i18n/LanguageSelect';

type Mode = 'login' | 'signup' | 'forgot' | 'reset' | 'username';

/** Giriş, kayıt, şifre sıfırlama ve kullanıcı adı hatırlatma. Kimlik platformda; bu ekranlar yalnızca istemcidir. */
export function AuthPages({ onSignedIn }: { onSignedIn: (s: Session) => void }) {
  const { t } = useT();
  const resetToken = new URLSearchParams(window.location.search).get('token');
  const [mode, setMode] = useState<Mode>(resetToken ? 'reset' : 'login');
  const [notice, setNotice] = useState<string | null>(null);
  const go = (m: Mode) => { setNotice(null); setMode(m); };

  return (
    <div className="login-wrap">
      <div className="login-top"><LanguageSelect className="lang-select light" /></div>
      <div className="login-card" role="region" aria-live="polite">
        <div className="login-brand">{t('app.name')}</div>
        {notice && <div className="login-info" role="status">{notice}</div>}
        {mode === 'login' && <LoginForm onSignedIn={onSignedIn} go={go} />}
        {mode === 'signup' && <SignupForm onSignedIn={onSignedIn} go={go} setNotice={setNotice} />}
        {mode === 'forgot' && <ForgotForm go={go} setNotice={setNotice} />}
        {mode === 'reset' && <ResetForm initialToken={resetToken ?? ''} go={go} setNotice={setNotice} />}
        {mode === 'username' && <UsernameForm go={go} setNotice={setNotice} />}
      </div>
    </div>
  );
}

type Props = { go: (m: Mode) => void; setNotice: (s: string | null) => void };

function useSubmit() {
  const { t } = useT();
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<string | null>(null);
  async function run(action: () => Promise<void>) {
    setBusy(true);
    setError(null);
    try {
      await action();
    } catch (err) {
      setError(err instanceof LoginError ? err.message : t('common.unexpected_error'));
    } finally {
      setBusy(false);
    }
  }
  return { busy, error, run };
}

function Form({ title, sub, onSubmit, children, submit, busy, valid, error, footer }: {
  title: string; sub?: string; onSubmit: (e: FormEvent) => void; children: ReactNode; submit: string;
  busy: boolean; valid: boolean; error: string | null; footer: ReactNode;
}) {
  // Buton yalnızca tüm alanlar geçerli olduğunda açılır; gönderim sırasında kilitlenir.
  return (
    <form className="login-form" onSubmit={onSubmit} noValidate>
      <h1>{title}</h1>
      {sub && <p className="login-sub">{sub}</p>}
      {error && <div className="login-error" role="alert">{error}</div>}
      {children}
      <button type="submit" className="login-submit" disabled={busy || !valid}>{busy ? '…' : submit}</button>
      <div className="login-links">{footer}</div>
    </form>
  );
}

function Field({ label, error, ...input }: { label: string; error?: string | null } & InputHTMLAttributes<HTMLInputElement>) {
  return (
    <label className="login-field">
      <span>{label}</span>
      <input aria-invalid={error ? true : undefined} {...input} />
      {error && <small className="login-field-error">{error}</small>}
    </label>
  );
}

/** Şifre kuralları: her kural geçince işaretlenir, böylece kullanıcı eksiği görür. */
function PasswordRules({ password, confirm }: { password: string; confirm?: string }) {
  const { t } = useT();
  const r = checkPassword(password);
  const rules: [boolean, string][] = [
    [r.length, t('auth.rule_length')],
    [r.upper, t('auth.rule_upper')],
    [r.lower, t('auth.rule_lower')],
    [r.digit, t('auth.rule_digit')],
  ];
  if (confirm !== undefined) rules.push([password.length > 0 && password === confirm, t('auth.rule_match')]);
  return (
    <ul className="login-rules" aria-label={t('auth.password_rules')}>
      {rules.map(([ok, text]) => (
        <li key={text} className={ok ? 'ok' : undefined}>{ok ? '✓' : '○'} {text}</li>
      ))}
    </ul>
  );
}

function LoginForm({ onSignedIn, go }: Pick<Props, 'go'> & { onSignedIn: (s: Session) => void }) {
  const { t } = useT();
  const { busy, error, run } = useSubmit();
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const emailError = email && !isValidEmail(email) ? t('auth.email_invalid') : null;
  const valid = isValidEmail(email) && password.length > 0;
  return (
    <Form title={t('login.title')} sub={t('login.subtitle')} busy={busy} error={error} valid={valid}
      submit={busy ? t('login.signing_in') : t('login.submit')}
      onSubmit={(e) => { e.preventDefault(); if (valid) void run(async () => onSignedIn(await login(email.trim(), password))); }}
      footer={<>
        <button type="button" className="link-btn" onClick={() => go('signup')}>{t('auth.create_account')}</button>
        <button type="button" className="link-btn" onClick={() => go('forgot')}>{t('auth.forgot_password')}</button>
        <button type="button" className="link-btn" onClick={() => go('username')}>{t('auth.forgot_username')}</button>
      </>}>
      <Field label={t('login.email')} type="email" autoComplete="username" required value={email} error={emailError} onChange={(e) => setEmail(e.target.value)} />
      <Field label={t('login.password')} type="password" autoComplete="current-password" required value={password} onChange={(e) => setPassword(e.target.value)} />
    </Form>
  );
}

function SignupForm({ onSignedIn, go, setNotice }: Props & { onSignedIn: (s: Session) => void }) {
  const { t } = useT();
  const { busy, error, run } = useSubmit();
  const [f, setF] = useState({ firstName: '', lastName: '', email: '', phone: '', password: '', confirm: '' });
  const set = (k: keyof typeof f) => (e: ChangeEvent<HTMLInputElement>) => setF({ ...f, [k]: e.target.value });
  const setPhone = (e: ChangeEvent<HTMLInputElement>) => setF({ ...f, phone: formatUsPhone(e.target.value) });
  const [verifying, setVerifying] = useState(false);
  // Son kontrol edilen değer ve sonucu. Değer değişirse yeniden kontrol gerekir.
  const [avail, setAvail] = useState<{ email?: { value: string; taken: boolean }; mobile?: { value: string; taken: boolean } }>({});
  const emailKey = f.email.trim();
  const mobileKey = phoneDigits(f.phone);
  const emailChecked = avail.email?.value === emailKey;
  const mobileChecked = avail.mobile?.value === mobileKey;
  const emailTaken = emailChecked && avail.email?.taken === true;
  // Kontrol isteği başarısız olduysa alanın altında söylenir; buton açılmaz.
  const [checkFailed, setCheckFailed] = useState<{ email?: string; mobile?: string }>({});
  const emailCheckFailed = checkFailed.email === emailKey && !emailChecked;
  const mobileCheckFailed = checkFailed.mobile === mobileKey && !mobileChecked;
  const mobileTaken = mobileChecked && avail.mobile?.taken === true;

  // Alan odağı kaybedildiğinde (blur) geçerli değeri platformda kontrol eder.
  async function checkField(kind: 'email' | 'mobile') {
    if (kind === 'email' ? !isValidEmail(f.email) : !isValidUsPhone(f.phone)) return;
    try {
      const r = kind === 'email'
        ? await checkAvailability({ email: emailKey })
        : await checkAvailability({ mobile: mobileKey });
      setAvail((a) => ({ ...a, [kind]: kind === 'email'
        ? { value: emailKey, taken: r.emailTaken === true }
        : { value: mobileKey, taken: r.mobileTaken === true } }));
      setCheckFailed((c) => ({ ...c, [kind]: undefined }));
    } catch {
      setCheckFailed((c) => ({ ...c, [kind]: kind === 'email' ? emailKey : mobileKey }));
    }
  }

  // Her alan kendi kuralını taşır; hata yalnızca alan doluyken gösterilir, buton hepsi geçene kadar kapalıdır.
  const errors = {
    firstName: f.firstName && !isValidName(f.firstName) ? t('auth.name_short') : null,
    lastName: f.lastName && !isValidName(f.lastName) ? t('auth.name_short') : null,
    email: f.email && !isValidEmail(f.email) ? t('auth.email_invalid')
      : emailTaken ? t('auth.email_taken')
      : emailCheckFailed ? t('auth.check_failed') : null,
    phone: f.phone && !isValidUsPhone(f.phone) ? t('auth.phone_invalid')
      : mobileTaken ? t('auth.mobile_taken')
      : mobileCheckFailed ? t('auth.check_failed') : null,
    password: f.password && !isStrongPassword(f.password) ? t('auth.password_rules') : null,
    confirm: f.confirm && f.confirm !== f.password ? t('auth.password_mismatch') : null,
  };
  // Buton yalnızca e-posta ve telefon platformda kontrol edilip boş çıktığında açılır.
  const valid = isValidName(f.firstName) && isValidName(f.lastName) && isValidEmail(f.email)
    && isValidUsPhone(f.phone) && isStrongPassword(f.password) && f.confirm === f.password
    && emailChecked && !emailTaken && mobileChecked && !mobileTaken;

  if (verifying) {
    return <VerifyPanel email={f.email.trim()} phone={f.phone} onDone={() => { const s = getSession(); if (s) onSignedIn(s); }} />;
  }

  return (
    <Form title={t('auth.signup_title')} sub={t('auth.signup_sub')} busy={busy} error={error} valid={valid} submit={t('auth.create_account')}
      onSubmit={(e) => {
        e.preventDefault();
        if (!valid) return;
        void run(async () => {
          const signedIn = await signup({ ...f, email: f.email.trim(), phone: f.phone.replace(/\D/g, '') });
          const session = signedIn ? getSession() : null;
          if (session) {
            setVerifying(true);
          } else {
            setNotice(t('auth.signup_done'));
            go('login');
          }
        });
      }}
      footer={<button type="button" className="link-btn" onClick={() => go('login')}>{t('auth.have_account')}</button>}>
      <div className="login-row">
        <Field label={t('auth.first_name')} required autoComplete="given-name" value={f.firstName} error={errors.firstName} onChange={set('firstName')} />
        <Field label={t('auth.last_name')} required autoComplete="family-name" value={f.lastName} error={errors.lastName} onChange={set('lastName')} />
      </div>
      <Field label={t('login.email')} type="email" required autoComplete="email" value={f.email} error={errors.email} onChange={set('email')}
        onBlur={() => void checkField('email')} />
      <Field label={t('auth.phone')} type="tel" inputMode="tel" required autoComplete="tel" placeholder="(555) 555-5555"
        value={f.phone} error={errors.phone} onChange={setPhone} onBlur={() => void checkField('mobile')} />
      <Field label={t('login.password')} type="password" required autoComplete="new-password" value={f.password} error={errors.password} onChange={set('password')} />
      <PasswordRules password={f.password} />
      <Field label={t('auth.confirm_password')} type="password" required autoComplete="new-password" value={f.confirm} error={errors.confirm} onChange={set('confirm')} />
    </Form>
  );
}

function ForgotForm({ go, setNotice }: Props) {
  const { t } = useT();
  const { busy, error, run } = useSubmit();
  const [who, setWho] = useState('');
  const valid = isValidEmail(who) || isValidUsPhone(who);
  return (
    <Form title={t('auth.forgot_title')} sub={t('auth.forgot_sub')} busy={busy} error={error} valid={valid} submit={t('auth.send_link')}
      onSubmit={(e) => {
        e.preventDefault();
        if (!valid) return;
        void run(async () => {
          await requestPasswordReset(who.trim());
          setNotice(t('auth.sent_generic'));
          go('reset');
        });
      }}
      footer={<button type="button" className="link-btn" onClick={() => go('login')}>{t('auth.back_to_login')}</button>}>
      <Field label={t('auth.email_or_phone')} required autoComplete="username" value={who} error={who && !valid ? t('auth.email_invalid') : null} onChange={(e) => setWho(e.target.value)} />
    </Form>
  );
}

function ResetForm({ initialToken, go, setNotice }: Props & { initialToken: string }) {
  const { t } = useT();
  const { busy, error, run } = useSubmit();
  const [token, setToken] = useState(initialToken);
  const [password, setPassword] = useState('');
  const [confirm, setConfirm] = useState('');
  const valid = token.trim().length > 0 && isStrongPassword(password) && password === confirm;
  return (
    <Form title={t('auth.reset_title')} sub={t('auth.reset_sub')} busy={busy} error={error} valid={valid} submit={t('auth.reset_submit')}
      onSubmit={(e) => {
        e.preventDefault();
        if (!valid) return;
        void run(async () => {
          await resetPassword(token.trim(), password);
          window.history.replaceState(null, '', window.location.pathname);
          setNotice(t('auth.reset_done'));
          go('login');
        });
      }}
      footer={<button type="button" className="link-btn" onClick={() => go('login')}>{t('auth.back_to_login')}</button>}>
      <Field label={t('auth.reset_token')} required value={token} onChange={(e) => setToken(e.target.value)} />
      <Field label={t('auth.new_password')} type="password" required autoComplete="new-password" value={password}
        error={password && !isStrongPassword(password) ? t('auth.password_rules') : null} onChange={(e) => setPassword(e.target.value)} />
      <PasswordRules password={password} />
      <Field label={t('auth.confirm_password')} type="password" required autoComplete="new-password" value={confirm}
        error={confirm && confirm !== password ? t('auth.password_mismatch') : null} onChange={(e) => setConfirm(e.target.value)} />
    </Form>
  );
}

function UsernameForm({ go, setNotice }: Props) {
  const { t } = useT();
  const { busy, error, run } = useSubmit();
  const [who, setWho] = useState('');
  const valid = isValidEmail(who) || isValidUsPhone(who);
  return (
    <Form title={t('auth.username_title')} sub={t('auth.username_sub')} busy={busy} error={error} valid={valid} submit={t('auth.username_submit')}
      onSubmit={(e) => {
        e.preventDefault();
        if (!valid) return;
        void run(async () => {
          await requestUsernameReminder(who.trim());
          setNotice(t('auth.username_sent'));
          go('login');
        });
      }}
      footer={<button type="button" className="link-btn" onClick={() => go('login')}>{t('auth.back_to_login')}</button>}>
      <Field label={t('auth.email_or_phone')} required autoComplete="username" value={who} error={who && !valid ? t('auth.email_invalid') : null} onChange={(e) => setWho(e.target.value)} />
    </Form>
  );
}

type Channel = 'email' | 'sms';
type ChannelState = { sent: boolean; verified: boolean; code: string; busy: boolean; note: string | null; error: string | null };
const emptyChannel: ChannelState = { sent: false, verified: false, code: '', busy: false, note: null, error: null };

/** Kayıttan sonra e-posta ve telefon doğrulaması. Kodlar platformun e-posta ve SMS servisiyle gönderilir. */
function VerifyPanel({ email, phone, onDone }: { email: string; phone: string; onDone: () => void }) {
  const { t } = useT();
  const [ch, setCh] = useState<Record<Channel, ChannelState>>({ email: emptyChannel, sms: emptyChannel });
  const patch = (c: Channel, p: Partial<ChannelState>) => setCh((s) => ({ ...s, [c]: { ...s[c], ...p } }));
  const bothVerified = ch.email.verified && ch.sms.verified;
  const errText = (err: unknown) => (err instanceof Error ? err.message : t('common.unexpected_error'));

  async function send(c: Channel) {
    patch(c, { busy: true, error: null, note: null });
    try {
      const r = await platformRequest<{ sent: boolean }>('/me/verification/send', { method: 'POST', body: JSON.stringify({ channel: c }) });
      patch(c, { sent: true, note: r.sent ? t('auth.verify_sent') : t('auth.verify_not_delivered') });
    } catch (err) {
      patch(c, { error: errText(err) });
    } finally {
      patch(c, { busy: false });
    }
  }

  async function confirm(c: Channel) {
    const code = ch[c].code.trim();
    if (!/^\d{6}$/.test(code)) return;
    patch(c, { busy: true, error: null });
    try {
      const ok = await platformRequest<boolean>('/me/verification/confirm', { method: 'POST', body: JSON.stringify({ channel: c, code }) });
      patch(c, ok ? { verified: true, code: '', note: null } : { error: t('auth.verify_wrong_code') });
    } catch (err) {
      patch(c, { error: errText(err) });
    } finally {
      patch(c, { busy: false });
    }
  }

  const rows: { c: Channel; label: string; target: string; sendLabel: string }[] = [
    { c: 'email', label: t('auth.verify_email_label'), target: email, sendLabel: t('auth.verify_send_email') },
    { c: 'sms', label: t('auth.verify_sms_label'), target: phone, sendLabel: t('auth.verify_send_sms') },
  ];

  return (
    <div className="login-form verify-panel">
      <h1>{t('auth.verify_title')}</h1>
      <p className="login-sub">{t('auth.verify_sub')}</p>
      {rows.map(({ c, label, target, sendLabel }) => {
        const s = ch[c];
        const codeOk = /^\d{6}$/.test(s.code.trim());
        return (
          <div key={c} className="verify-row">
            <div className="verify-head">
              <span>{label}: <strong>{target}</strong></span>
              {s.verified && <span className="verify-done">✓ {t('auth.verify_done')}</span>}
            </div>
            {!s.verified && (
              <>
                <button type="button" className="login-submit secondary" disabled={s.busy} onClick={() => void send(c)}>
                  {s.sent ? t('auth.verify_resend') : sendLabel}
                </button>
                {s.note && <small className="login-sub">{s.note}</small>}
                {s.sent && (
                  <div className="verify-code">
                    <input
                      inputMode="numeric"
                      autoComplete="one-time-code"
                      maxLength={6}
                      aria-label={t('auth.verify_code')}
                      placeholder={t('auth.verify_code')}
                      value={s.code}
                      onChange={(e) => patch(c, { code: e.target.value.replace(/\D/g, '').slice(0, 6) })}
                    />
                    <button type="button" className="login-submit" disabled={s.busy || !codeOk} onClick={() => void confirm(c)}>
                      {t('auth.verify_confirm')}
                    </button>
                  </div>
                )}
                {s.error && <div className="login-error" role="alert">{s.error}</div>}
              </>
            )}
          </div>
        );
      })}
      {!bothVerified && <small className="login-sub">{t('auth.verify_need_both')}</small>}
      <button type="button" className="login-submit" disabled={!bothVerified} onClick={onDone}>{t('auth.verify_continue')}</button>
    </div>
  );
}
