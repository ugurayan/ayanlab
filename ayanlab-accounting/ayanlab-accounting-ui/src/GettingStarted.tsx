import { useCallback, useEffect, useState, type FormEvent } from 'react';
import { useT } from './i18n/locale';
import { Icon, IconName } from './Icon';
import { Onboarding } from './Onboarding';
import {
  CompanyFields, Form, allAgreed, emptyForm, formFromProfile, step1Errors, toProfileInput,
} from './OnboardingWizard';
import {
  MeInfo, OrgStatus, onboardingApi, sessionApi,
} from './platform';
import { VerifyChannelPage } from './verification';

export type LockedSection = { key: string; label?: string; icon?: IconName; tabs: string[] };
type Page = 'home' | 'company' | 'documents' | 'verify-email' | 'verify-mobile' | 'profile';

const PAGES: { key: Page; label: string; icon: IconName }[] = [
  { key: 'home', label: 'gs.nav_home', icon: 'dashboard' },
  { key: 'company', label: 'gs.nav_company', icon: 'settings' },
  { key: 'documents', label: 'gs.nav_documents', icon: 'receipt' },
  { key: 'verify-email', label: 'gs.nav_verify_email', icon: 'sales' },
  { key: 'verify-mobile', label: 'gs.nav_verify_mobile', icon: 'sales' },
  { key: 'profile', label: 'gs.nav_profile', icon: 'settings' },
];

/**
 * Shown until the user's email and mobile are verified and the organisation is approved (grants exist).
 * The menu lists every workspace page; the ones that are not open yet are disabled, not hidden.
 */
export function GettingStarted({ sections, tabLabels, onChanged, onLogout }: {
  sections: LockedSection[];
  tabLabels: Record<string, string>;
  onChanged: () => void;
  onLogout: () => void;
}) {
  const { t } = useT();
  const [page, setPage] = useState<Page>('home');
  const [me, setMe] = useState<MeInfo | null>(null);
  const [statuses, setStatuses] = useState<OrgStatus[] | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [navOpen, setNavOpen] = useState(false);

  const load = useCallback(async () => {
    try {
      const [m, s] = await Promise.all([sessionApi.me(), onboardingApi.me()]);
      setMe(m);
      setStatuses(s);
      setError(null);
    } catch (e) {
      setError(e instanceof Error ? e.message : t('common.unexpected_error'));
    }
  }, [t]);

  useEffect(() => {
    void load();
    const id = window.setInterval(() => void load(), 20000);
    return () => window.clearInterval(id);
  }, [load]);

  // Any change that may open the workspace (a verification, a profile save) asks the app to re-check access.
  const changed = useCallback(async () => {
    await load();
    onChanged();
  }, [load, onChanged]);

  const go = (p: Page) => { setPage(p); setNavOpen(false); };

  return (
    <div className={navOpen ? 'shell nav-open' : 'shell'}>
      <div className="nav-scrim" onClick={() => setNavOpen(false)} aria-hidden="true" />
      <aside className="sidebar">
        <div className="brand">{t('app.name')}</div>
        <div className="nav-section">
          {PAGES.map((p) => (
            <button key={p.key} type="button" className={page === p.key ? 'nav active' : 'nav'} onClick={() => go(p.key)}>
              <Icon name={p.icon} /> <span>{t(p.label)}</span>
            </button>
          ))}
        </div>
        {sections.map((section) => (
          <div key={section.key} className="nav-section gs-locked">
            {section.label && <div className="gs-locked-label">{t(section.label)}</div>}
            {section.tabs.map((key) => (
              <button key={key} type="button" className="nav" disabled title={t('gs.locked_hint')}>
                <span>{t(tabLabels[key] ?? key)}</span>
              </button>
            ))}
          </div>
        ))}
        <button type="button" className="nav gs-logout" onClick={onLogout}>{t('nav.logout')}</button>
      </aside>
      <main className="content">
        <button type="button" className="gs-menu-toggle" onClick={() => setNavOpen(true)} aria-label={t('gs.menu')}>☰</button>
        {error && <div className="login-error" role="alert">{error}</div>}
        {!me || !statuses ? (
          !error && <p className="login-sub">{t('login.loading_permissions')}</p>
        ) : page === 'home' ? (
          <HomePage me={me} statuses={statuses} go={go} />
        ) : page === 'company' ? (
          <CompanyPage statuses={statuses} onSaved={() => { void changed(); go('documents'); }} />
        ) : page === 'documents' ? (
          <section className="gs-page">
            <h1>{t('gs.documents_title')}</h1>
            <p className="gs-sub">{t('gs.documents_sub')}</p>
            <Onboarding embedded onGranted={() => void changed()} onLogout={onLogout} />
          </section>
        ) : page === 'verify-email' ? (
          <VerifyChannelPage channel="email" target={me.email} onVerified={() => void changed()} />
        ) : page === 'verify-mobile' ? (
          <VerifyChannelPage channel="sms" onVerified={() => void changed()} />
        ) : (
          <ProfilePage me={me} statuses={statuses} />
        )}
      </main>
    </div>
  );
}

function HomePage({ me, statuses, go }: { me: MeInfo; statuses: OrgStatus[]; go: (p: Page) => void }) {
  const { t } = useT();
  const profileSaved = statuses.some((s) => s.profileComplete);
  const docsReady = statuses.length > 0 && statuses.every((s) => s.missingDocuments.length === 0);
  const approved = statuses.some((s) => s.accessAllowed);
  const steps: { done: boolean; label: string; page: Page; action: string }[] = [
    { done: me.emailVerified, label: t('gs.check_email'), page: 'verify-email', action: t('gs.open') },
    { done: me.mobileVerified, label: t('gs.check_mobile'), page: 'verify-mobile', action: t('gs.open') },
    { done: profileSaved, label: t('gs.check_company'), page: 'company', action: t('gs.open') },
    { done: docsReady, label: t('gs.check_documents'), page: 'documents', action: t('gs.open') },
    { done: approved, label: t('gs.check_approval'), page: 'documents', action: t('gs.open') },
  ];
  return (
    <section className="gs-page">
      <h1>{t('gs.home_title', { name: me.firstName ?? me.email })}</h1>
      <p className="gs-sub">{t('gs.home_sub')}</p>
      <ul className="gs-checklist">
        {steps.map((s) => (
          <li key={s.label} className={s.done ? 'done' : 'todo'}>
            <span className="gs-check" aria-hidden="true">{s.done ? '✓' : ''}</span>
            <span className="gs-check-label">{s.label}</span>
            {!s.done && <button type="button" className="link-btn" onClick={() => go(s.page)}>{s.action}</button>}
          </li>
        ))}
      </ul>
      <p className="gs-sub">{approved ? t('gs.home_opening') : t('gs.home_waiting')}</p>
    </section>
  );
}

function ProfilePage({ me, statuses }: { me: MeInfo; statuses: OrgStatus[] }) {
  const { t } = useT();
  return (
    <section className="gs-page">
      <h1>{t('gs.profile_title')}</h1>
      <p className="gs-sub">{t('gs.profile_sub')}</p>
      <div className="gs-card">
        <dl className="gs-dl">
          <dt>{t('gs.profile_name')}</dt><dd>{[me.firstName, me.lastName].filter(Boolean).join(' ') || '—'}</dd>
          <dt>{t('login.email')}</dt><dd>{me.email}</dd>
          <dt>{t('gs.check_email')}</dt><dd>{me.emailVerified ? t('gs.yes') : t('gs.no')}</dd>
          <dt>{t('gs.check_mobile')}</dt><dd>{me.mobileVerified ? t('gs.yes') : t('gs.no')}</dd>
          {statuses.map((s) => (
            <div key={s.orgId} className="gs-dl-row">
              <dt>{t('gs.profile_org')}</dt><dd>{s.orgName ?? '—'}</dd>
            </div>
          ))}
        </dl>
      </div>
    </section>
  );
}

/** The company page edits the organisation the user administers. Other members only see a note. */
function CompanyPage({ statuses, onSaved }: { statuses: OrgStatus[]; onSaved: () => void }) {
  const { t } = useT();
  const admin = statuses.find((s) => s.role === 'ORGANIZATION_ADMIN') ?? null;
  if (!admin) {
    return (
      <section className="gs-page">
        <h1>{t('gs.company_title')}</h1>
        <p className="gs-sub">{t('gs.company_joined_note')}</p>
      </section>
    );
  }
  return <CompanyEditor orgId={admin.orgId} approved={admin.verificationStatus === 'APPROVED'} onSaved={onSaved} />;
}

function CompanyEditor({ orgId, approved, onSaved }: { orgId: string; approved: boolean; onSaved: () => void }) {
  const { t } = useT();
  const [form, setForm] = useState<Form>(emptyForm);
  const [loaded, setLoaded] = useState(false);
  const [touched, setTouched] = useState(false);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    let alive = true;
    onboardingApi.profile(orgId)
      .then((p) => { if (alive) { setForm(formFromProfile(p)); setLoaded(true); } })
      .catch((e) => { if (alive) { setError(e instanceof Error ? e.message : t('common.unexpected_error')); setLoaded(true); } });
    return () => { alive = false; };
  }, [orgId, t]);

  const errors = touched ? step1Errors(form, t) : {};

  async function save(e: FormEvent) {
    e.preventDefault();
    setTouched(true);
    if (Object.keys(step1Errors(form, t)).length > 0) return;
    setBusy(true); setError(null);
    try {
      // The user accepted the agreements during sign-up, so the profile is saved with them already accepted.
      await onboardingApi.saveProfile(orgId, toProfileInput(form, allAgreed));
      onSaved();
    } catch (err) {
      setError(err instanceof Error ? err.message : t('common.unexpected_error'));
    } finally {
      setBusy(false);
    }
  }

  if (!loaded) return <p className="login-sub">{t('login.loading_permissions')}</p>;

  return (
    <section className="gs-page">
      <h1>{t('gs.company_title')}</h1>
      <p className="gs-sub">{t('gs.company_edit_sub')}</p>
      <form className="gs-card gs-form wiz" onSubmit={save} noValidate>
        <CompanyFields form={form} setForm={setForm} errors={errors} lockedEin={approved} />
        {touched && Object.keys(errors).length > 0 && <div className="login-error" role="alert">{t('gs.fix_errors')}</div>}
        {error && <div className="login-error" role="alert">{error}</div>}
        <div className="gs-actions">
          <button type="submit" className="primary" disabled={busy}>{t('gs.save_changes')}</button>
        </div>
      </form>
    </section>
  );
}
