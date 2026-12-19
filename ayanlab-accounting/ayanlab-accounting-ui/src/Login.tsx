import { FormEvent, useState } from 'react';
import { login, LoginError, Session } from './auth';
import { useT } from './i18n/locale';
import { LanguageSelect } from './i18n/LanguageSelect';

/** Giriş ekranı: kimlik doğrulama platformda yapılır (POST /core/api/login). */
export function Login({ onSignedIn }: { onSignedIn: (s: Session) => void }) {
  const { t } = useT();
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<string | null>(null);

  async function submit(e: FormEvent) {
    e.preventDefault();
    setBusy(true);
    setError(null);
    try {
      onSignedIn(await login(email.trim(), password));
    } catch (err) {
      setError(err instanceof LoginError ? t('login.failed') : t('common.unexpected_error'));
    } finally {
      setBusy(false);
    }
  }

  return (
    <div className="login-wrap">
      <div className="login-top"><LanguageSelect className="lang-select light" /></div>
      <form className="login-card" onSubmit={submit} aria-labelledby="login-title">
        <div className="login-brand">{t('app.name')}</div>
        <h1 id="login-title">{t('login.title')}</h1>
        <p className="login-sub">{t('login.subtitle')}</p>
        {error && <div className="login-error" role="alert">{error}</div>}
        <label className="login-field">
          <span>{t('login.email')}</span>
          <input type="email" autoComplete="username" required value={email}
            onChange={(e) => setEmail(e.target.value)} />
        </label>
        <label className="login-field">
          <span>{t('login.password')}</span>
          <input type="password" autoComplete="current-password" required value={password}
            onChange={(e) => setPassword(e.target.value)} />
        </label>
        <button type="submit" className="login-submit" disabled={busy}>
          {busy ? t('login.signing_in') : t('login.submit')}
        </button>
      </form>
    </div>
  );
}
