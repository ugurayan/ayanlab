import { FormEvent, InputHTMLAttributes, ReactNode, useState } from 'react';
import {
  LoginError, login, requestPasswordReset, requestUsernameReminder, resetPassword, Session,
} from './auth';
import { checkPassword, isStrongPassword, isValidEmail, isValidUsPhone } from './authValidation';
import { SignupWizard } from './OnboardingWizard';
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

  // Sign-up is its own full page: a four-step wizard (account, organisation, company, agreements).
  if (mode === 'signup') return <SignupWizard onSignedIn={onSignedIn} onCancel={() => go('login')} />;

  return (
    <div className="login-wrap">
      <div className="login-top"><LanguageSelect className="lang-select light" /></div>
      <div className="login-card" role="region" aria-live="polite">
        <div className="login-brand">{t('app.name')}</div>
        {notice && <div className="login-info" role="status">{notice}</div>}
        {mode === 'login' && <LoginForm onSignedIn={onSignedIn} go={go} />}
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

