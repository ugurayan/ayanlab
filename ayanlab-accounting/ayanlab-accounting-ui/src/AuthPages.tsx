import { ChangeEvent, FormEvent, InputHTMLAttributes, ReactNode, useState } from 'react';
import {
  getSession, LoginError, login, requestPasswordReset, requestUsernameReminder, resetPassword, Session, signup,
} from './auth';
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

function Form({ title, sub, onSubmit, children, submit, busy, error, footer }: {
  title: string; sub?: string; onSubmit: (e: FormEvent) => void; children: ReactNode; submit: string;
  busy: boolean; error: string | null; footer: ReactNode;
}) {
  return (
    <form className="login-form" onSubmit={onSubmit}>
      <h1>{title}</h1>
      {sub && <p className="login-sub">{sub}</p>}
      {error && <div className="login-error" role="alert">{error}</div>}
      {children}
      <button type="submit" className="login-submit" disabled={busy}>{busy ? '…' : submit}</button>
      <div className="login-links">{footer}</div>
    </form>
  );
}

function Field({ label, ...input }: { label: string } & InputHTMLAttributes<HTMLInputElement>) {
  return (
    <label className="login-field">
      <span>{label}</span>
      <input {...input} />
    </label>
  );
}

function LoginForm({ onSignedIn, go }: Pick<Props, 'go'> & { onSignedIn: (s: Session) => void }) {
  const { t } = useT();
  const { busy, error, run } = useSubmit();
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  return (
    <Form title={t('login.title')} sub={t('login.subtitle')} busy={busy} error={error}
      submit={busy ? t('login.signing_in') : t('login.submit')}
      onSubmit={(e) => { e.preventDefault(); void run(async () => onSignedIn(await login(email.trim(), password))); }}
      footer={<>
        <button type="button" className="link-btn" onClick={() => go('signup')}>{t('auth.create_account')}</button>
        <button type="button" className="link-btn" onClick={() => go('forgot')}>{t('auth.forgot_password')}</button>
        <button type="button" className="link-btn" onClick={() => go('username')}>{t('auth.forgot_username')}</button>
      </>}>
      <Field label={t('login.email')} type="email" autoComplete="username" required value={email} onChange={(e) => setEmail(e.target.value)} />
      <Field label={t('login.password')} type="password" autoComplete="current-password" required value={password} onChange={(e) => setPassword(e.target.value)} />
    </Form>
  );
}

function SignupForm({ onSignedIn, go, setNotice }: Props & { onSignedIn: (s: Session) => void }) {
  const { t } = useT();
  const { busy, error, run } = useSubmit();
  const [f, setF] = useState({ firstName: '', lastName: '', email: '', phone: '', password: '', confirm: '' });
  const set = (k: keyof typeof f) => (e: ChangeEvent<HTMLInputElement>) => setF({ ...f, [k]: e.target.value });
  return (
    <Form title={t('auth.signup_title')} sub={t('auth.signup_sub')} busy={busy} error={error} submit={t('auth.create_account')}
      onSubmit={(e) => {
        e.preventDefault();
        if (f.password.length < 8) return void run(async () => { throw new LoginError(t('auth.password_short')); });
        if (f.password !== f.confirm) return void run(async () => { throw new LoginError(t('auth.password_mismatch')); });
        void run(async () => {
          const signedIn = await signup({ ...f, email: f.email.trim() });
          const session = signedIn ? getSession() : null;
          if (session) {
            onSignedIn(session);
          } else {
            setNotice(t('auth.signup_done'));
            go('login');
          }
        });
      }}
      footer={<button type="button" className="link-btn" onClick={() => go('login')}>{t('auth.have_account')}</button>}>
      <div className="login-row">
        <Field label={t('auth.first_name')} required autoComplete="given-name" value={f.firstName} onChange={set('firstName')} />
        <Field label={t('auth.last_name')} required autoComplete="family-name" value={f.lastName} onChange={set('lastName')} />
      </div>
      <Field label={t('login.email')} type="email" required autoComplete="email" value={f.email} onChange={set('email')} />
      <Field label={t('auth.phone')} type="tel" required autoComplete="tel" value={f.phone} onChange={set('phone')} />
      <Field label={t('login.password')} type="password" required autoComplete="new-password" minLength={8} value={f.password} onChange={set('password')} />
      <Field label={t('auth.confirm_password')} type="password" required autoComplete="new-password" value={f.confirm} onChange={set('confirm')} />
    </Form>
  );
}

function ForgotForm({ go, setNotice }: Props) {
  const { t } = useT();
  const { busy, error, run } = useSubmit();
  const [who, setWho] = useState('');
  return (
    <Form title={t('auth.forgot_title')} sub={t('auth.forgot_sub')} busy={busy} error={error} submit={t('auth.send_link')}
      onSubmit={(e) => {
        e.preventDefault();
        void run(async () => {
          await requestPasswordReset(who.trim());
          setNotice(t('auth.sent_generic'));
          go('reset');
        });
      }}
      footer={<button type="button" className="link-btn" onClick={() => go('login')}>{t('auth.back_to_login')}</button>}>
      <Field label={t('auth.email_or_phone')} required autoComplete="username" value={who} onChange={(e) => setWho(e.target.value)} />
    </Form>
  );
}

function ResetForm({ initialToken, go, setNotice }: Props & { initialToken: string }) {
  const { t } = useT();
  const { busy, error, run } = useSubmit();
  const [token, setToken] = useState(initialToken);
  const [password, setPassword] = useState('');
  const [confirm, setConfirm] = useState('');
  return (
    <Form title={t('auth.reset_title')} sub={t('auth.reset_sub')} busy={busy} error={error} submit={t('auth.reset_submit')}
      onSubmit={(e) => {
        e.preventDefault();
        if (password.length < 8) return void run(async () => { throw new LoginError(t('auth.password_short')); });
        if (password !== confirm) return void run(async () => { throw new LoginError(t('auth.password_mismatch')); });
        void run(async () => {
          await resetPassword(token.trim(), password);
          window.history.replaceState(null, '', window.location.pathname);
          setNotice(t('auth.reset_done'));
          go('login');
        });
      }}
      footer={<button type="button" className="link-btn" onClick={() => go('login')}>{t('auth.back_to_login')}</button>}>
      <Field label={t('auth.reset_token')} required value={token} onChange={(e) => setToken(e.target.value)} />
      <Field label={t('auth.new_password')} type="password" required autoComplete="new-password" minLength={8} value={password} onChange={(e) => setPassword(e.target.value)} />
      <Field label={t('auth.confirm_password')} type="password" required autoComplete="new-password" value={confirm} onChange={(e) => setConfirm(e.target.value)} />
    </Form>
  );
}

function UsernameForm({ go, setNotice }: Props) {
  const { t } = useT();
  const { busy, error, run } = useSubmit();
  const [who, setWho] = useState('');
  return (
    <Form title={t('auth.username_title')} sub={t('auth.username_sub')} busy={busy} error={error} submit={t('auth.username_submit')}
      onSubmit={(e) => {
        e.preventDefault();
        void run(async () => {
          await requestUsernameReminder(who.trim());
          setNotice(t('auth.username_sent'));
          go('login');
        });
      }}
      footer={<button type="button" className="link-btn" onClick={() => go('login')}>{t('auth.back_to_login')}</button>}>
      <Field label={t('auth.email_or_phone')} required autoComplete="username" value={who} onChange={(e) => setWho(e.target.value)} />
    </Form>
  );
}
