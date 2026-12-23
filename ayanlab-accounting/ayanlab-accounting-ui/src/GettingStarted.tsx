import { useCallback, useEffect, useState, type FormEvent, type ReactNode } from 'react';
import { APP_ID } from './auth';
import { useT } from './i18n/locale';
import { Icon, IconName } from './Icon';
import { Onboarding } from './Onboarding';
import { US_STATES } from './usStates';
import { formatUsPhone, isValidEmail, isValidUsPhone, phoneDigits } from './authValidation';
import { LEGAL_LINKS } from './legal';
import {
  CompanyProfile, CompanyProfileInput, ENTITY_TYPES, EntityType, MeInfo, OrgStatus,
  onboardingApi, sessionApi,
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

type Form = {
  legalName: string; dbaName: string; entityType: string; ein: string; stateOfFormation: string;
  addressLine1: string; addressLine2: string; city: string; stateCode: string; postalCode: string;
  businessPhone: string; businessEmail: string; websiteUrl: string; industry: string;
  ownerName: string; ownerTitle: string; ownerPercent: string;
};
const emptyForm: Form = {
  legalName: '', dbaName: '', entityType: '', ein: '', stateOfFormation: '',
  addressLine1: '', addressLine2: '', city: '', stateCode: '', postalCode: '',
  businessPhone: '', businessEmail: '', websiteUrl: '', industry: '',
  ownerName: '', ownerTitle: '', ownerPercent: '',
};
type Agreements = { terms: boolean; privacy: boolean; esign: boolean; communications: boolean; accuracy: boolean };

/** Ein mask: 12-3456789. */
function formatEin(value: string): string {
  const d = value.replace(/\D/g, '').slice(0, 9);
  return d.length > 2 ? `${d.slice(0, 2)}-${d.slice(2)}` : d;
}

function formatZip(value: string): string {
  const d = value.replace(/\D/g, '').slice(0, 9);
  return d.length > 5 ? `${d.slice(0, 5)}-${d.slice(5)}` : d;
}

/** Client-side checks that mirror the platform rules, so the user sees problems before saving. */
function step1Errors(f: Form, t: (k: string) => string): Partial<Record<keyof Form, string>> {
  const e: Partial<Record<keyof Form, string>> = {};
  const len = (v: string, min: number, max: number) => v.trim().length >= min && v.trim().length <= max;
  if (!len(f.legalName, 2, 120)) e.legalName = t('gs.err_legal_name');
  if (!f.entityType) e.entityType = t('gs.err_required');
  if (!/^\d{2}-\d{7}$/.test(f.ein)) e.ein = t('gs.err_ein');
  if (!f.stateOfFormation) e.stateOfFormation = t('gs.err_required');
  if (!len(f.addressLine1, 3, 120)) e.addressLine1 = t('gs.err_address');
  if (!len(f.city, 2, 80)) e.city = t('gs.err_city');
  if (!f.stateCode) e.stateCode = t('gs.err_required');
  if (!/^\d{5}(-\d{4})?$/.test(f.postalCode)) e.postalCode = t('gs.err_zip');
  if (!isValidUsPhone(f.businessPhone)) e.businessPhone = t('gs.err_phone');
  if (f.businessEmail.trim() && !isValidEmail(f.businessEmail)) e.businessEmail = t('gs.err_email');
  if (f.websiteUrl.trim() && !/^https?:\/\//.test(f.websiteUrl.trim())) e.websiteUrl = t('gs.err_url');
  if (!len(f.ownerName, 2, 120)) e.ownerName = t('gs.err_owner_name');
  if (!len(f.ownerTitle, 2, 80)) e.ownerTitle = t('gs.err_owner_title');
  const pct = Number(f.ownerPercent);
  if (!Number.isInteger(pct) || pct < 1 || pct > 100) e.ownerPercent = t('gs.err_percent');
  return e;
}

function CompanyPage({ statuses, onSaved }: { statuses: OrgStatus[]; onSaved: () => void }) {
  const { t } = useT();
  const orgId = statuses[0]?.orgId ?? null;
  const profileSaved = statuses.some((s) => s.profileComplete);
  const approved = statuses.some((s) => s.verificationStatus === 'APPROVED');
  const [form, setForm] = useState<Form>(emptyForm);
  const [agree, setAgree] = useState<Agreements>({ terms: false, privacy: false, esign: false, communications: false, accuracy: false });
  const [step, setStep] = useState<1 | 2>(1);
  const [touched, setTouched] = useState(false);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [loaded, setLoaded] = useState(!orgId);

  useEffect(() => {
    if (!orgId) return;
    let alive = true;
    onboardingApi.profile(orgId).then((p: CompanyProfile) => {
      if (!alive) return;
      setForm({
        legalName: p.legalName ?? '', dbaName: p.dbaName ?? '', entityType: p.entityType ?? '', ein: p.ein ?? '',
        stateOfFormation: p.stateOfFormation ?? '', addressLine1: p.addressLine1 ?? '', addressLine2: p.addressLine2 ?? '',
        city: p.city ?? '', stateCode: p.stateCode ?? '', postalCode: p.postalCode ?? '',
        businessPhone: p.businessPhone ? formatUsPhone(p.businessPhone) : '', businessEmail: p.businessEmail ?? '',
        websiteUrl: p.websiteUrl ?? '', industry: p.industry ?? '', ownerName: p.ownerName ?? '',
        ownerTitle: p.ownerTitle ?? '', ownerPercent: p.ownerOwnershipPercent?.toString() ?? '',
      });
      if (profileSaved) setAgree({ terms: true, privacy: true, esign: true, communications: true, accuracy: true });
      setLoaded(true);
    }).catch((e) => { if (alive) { setError(e instanceof Error ? e.message : t('common.unexpected_error')); setLoaded(true); } });
    return () => { alive = false; };
  }, [orgId, profileSaved, t]);

  const set = (k: keyof Form) => (e: { target: { value: string } }) => setForm((f) => ({ ...f, [k]: e.target.value }));
  const errors = touched ? step1Errors(form, t) : {};
  const allAgreed = Object.values(agree).every(Boolean);
  const lockedEin = approved;

  async function save() {
    setBusy(true); setError(null);
    try {
      let id = orgId;
      if (!id) {
        const created = await onboardingApi.createOrganization({ name: form.legalName.trim(), appId: APP_ID });
        id = created.id;
      }
      const body: CompanyProfileInput = {
        legalName: form.legalName.trim(),
        dbaName: form.dbaName.trim() || null,
        entityType: form.entityType as EntityType,
        ein: form.ein,
        stateOfFormation: form.stateOfFormation,
        addressLine1: form.addressLine1.trim(),
        addressLine2: form.addressLine2.trim() || null,
        city: form.city.trim(),
        stateCode: form.stateCode,
        postalCode: form.postalCode,
        businessPhone: `+1${phoneDigits(form.businessPhone)}`,
        businessEmail: form.businessEmail.trim() || null,
        websiteUrl: form.websiteUrl.trim() || null,
        industry: form.industry.trim() || null,
        ownerName: form.ownerName.trim(),
        ownerTitle: form.ownerTitle.trim(),
        ownerOwnershipPercent: Number(form.ownerPercent),
        termsAccepted: agree.terms,
        privacyAccepted: agree.privacy,
        eSignAccepted: agree.esign,
        communicationsAccepted: agree.communications,
        accuracyCertified: agree.accuracy,
      };
      await onboardingApi.saveProfile(id, body);
      onSaved();
    } catch (err) {
      setError(err instanceof Error ? err.message : t('common.unexpected_error'));
    } finally {
      setBusy(false);
    }
  }

  function next(e: FormEvent) {
    e.preventDefault();
    setTouched(true);
    if (Object.keys(step1Errors(form, t)).length === 0) setStep(2);
  }

  if (!loaded) return <p className="login-sub">{t('login.loading_permissions')}</p>;

  if (step === 1) {
    return (
      <section className="gs-page">
        <Steps current={1} />
        <h1>{t('gs.company_title')}</h1>
        <p className="gs-sub">{t('gs.company_sub')}</p>
        <form className="gs-card gs-form" onSubmit={next} noValidate>
          <Text label={t('gs.f_legal_name')} value={form.legalName} onChange={set('legalName')} error={errors.legalName} />
          <Text label={t('gs.f_dba')} value={form.dbaName} onChange={set('dbaName')} />
          <label className="gs-field">
            <span>{t('gs.f_entity_type')} *</span>
            <select value={form.entityType} onChange={set('entityType')} aria-invalid={!!errors.entityType}>
              <option value="">{t('gs.select')}</option>
              {ENTITY_TYPES.map((k) => <option key={k} value={k}>{t(`gs.entity_${k}`)}</option>)}
            </select>
            {errors.entityType && <small className="field-error">{errors.entityType}</small>}
          </label>
          <Text label={t('gs.f_ein')} value={form.ein} placeholder="12-3456789" inputMode="numeric"
            disabled={lockedEin} hint={lockedEin ? t('gs.ein_locked') : undefined}
            onChange={(e) => setForm((f) => ({ ...f, ein: formatEin(e.target.value) }))} error={errors.ein} />
          <label className="gs-field">
            <span>{t('gs.f_state_formed')} *</span>
            <select value={form.stateOfFormation} onChange={set('stateOfFormation')} aria-invalid={!!errors.stateOfFormation}>
              <option value="">{t('gs.select')}</option>
              {US_STATES.map((s) => <option key={s.code} value={s.code}>{s.name}</option>)}
            </select>
            {errors.stateOfFormation && <small className="field-error">{errors.stateOfFormation}</small>}
          </label>
          <h2 className="gs-h2">{t('gs.section_address')}</h2>
          <Text label={t('gs.f_address1')} value={form.addressLine1} onChange={set('addressLine1')} error={errors.addressLine1} />
          <Text label={t('gs.f_address2')} value={form.addressLine2} onChange={set('addressLine2')} />
          <div className="gs-row">
            <Text label={t('gs.f_city')} value={form.city} onChange={set('city')} error={errors.city} />
            <label className="gs-field">
              <span>{t('gs.f_state')} *</span>
              <select value={form.stateCode} onChange={set('stateCode')} aria-invalid={!!errors.stateCode}>
                <option value="">{t('gs.select')}</option>
                {US_STATES.map((s) => <option key={s.code} value={s.code}>{s.code}</option>)}
              </select>
              {errors.stateCode && <small className="field-error">{errors.stateCode}</small>}
            </label>
            <Text label={t('gs.f_zip')} value={form.postalCode} inputMode="numeric" error={errors.postalCode}
              onChange={(e) => setForm((f) => ({ ...f, postalCode: formatZip(e.target.value) }))} />
          </div>
          <h2 className="gs-h2">{t('gs.section_contact')}</h2>
          <Text label={t('gs.f_phone')} value={form.businessPhone} inputMode="tel" placeholder="(555) 555-5555" error={errors.businessPhone}
            onChange={(e) => setForm((f) => ({ ...f, businessPhone: formatUsPhone(e.target.value) }))} />
          <Text label={t('gs.f_business_email')} value={form.businessEmail} type="email" error={errors.businessEmail} onChange={set('businessEmail')} />
          <Text label={t('gs.f_website')} value={form.websiteUrl} placeholder="https://" error={errors.websiteUrl} onChange={set('websiteUrl')} />
          <Text label={t('gs.f_industry')} value={form.industry} onChange={set('industry')} />
          <h2 className="gs-h2">{t('gs.section_owner')}</h2>
          <Text label={t('gs.f_owner_name')} value={form.ownerName} error={errors.ownerName} onChange={set('ownerName')} />
          <Text label={t('gs.f_owner_title')} value={form.ownerTitle} error={errors.ownerTitle} onChange={set('ownerTitle')} />
          <Text label={t('gs.f_owner_percent')} value={form.ownerPercent} inputMode="numeric" error={errors.ownerPercent}
            onChange={(e) => setForm((f) => ({ ...f, ownerPercent: e.target.value.replace(/\D/g, '').slice(0, 3) }))} />
          {touched && Object.keys(errors).length > 0 && <div className="login-error" role="alert">{t('gs.fix_errors')}</div>}
          <div className="gs-actions">
            <button type="submit" className="primary">{t('gs.continue')}</button>
          </div>
        </form>
      </section>
    );
  }

  return (
    <section className="gs-page">
      <Steps current={2} />
      <h1>{t('gs.agreements_title')}</h1>
      <p className="gs-sub">{t('gs.agreements_sub')}</p>
      <form className="gs-card gs-form" onSubmit={(e) => { e.preventDefault(); if (allAgreed) void save(); }}>
        <Agree checked={agree.terms} onChange={(v) => setAgree({ ...agree, terms: v })}>
          <Link href={LEGAL_LINKS.terms}>{t('gs.agree_terms_link')}</Link> {t('gs.agree_terms_text')}
        </Agree>
        <Agree checked={agree.privacy} onChange={(v) => setAgree({ ...agree, privacy: v })}>
          <Link href={LEGAL_LINKS.privacy}>{t('gs.agree_privacy_link')}</Link> {t('gs.agree_privacy_text')}
        </Agree>
        <Agree checked={agree.esign} onChange={(v) => setAgree({ ...agree, esign: v })}>
          <Link href={LEGAL_LINKS.esign}>{t('gs.agree_esign_link')}</Link> {t('gs.agree_esign_text')}
        </Agree>
        <Agree checked={agree.communications} onChange={(v) => setAgree({ ...agree, communications: v })}>
          <Link href={LEGAL_LINKS.communications}>{t('gs.agree_comm_link')}</Link> {t('gs.agree_comm_text')}
        </Agree>
        <Agree checked={agree.accuracy} onChange={(v) => setAgree({ ...agree, accuracy: v })}>
          {t('gs.agree_accuracy_text')}
        </Agree>
        {error && <div className="login-error" role="alert">{error}</div>}
        <div className="gs-actions">
          <button type="button" onClick={() => setStep(1)} disabled={busy}>{t('gs.back')}</button>
          <button type="submit" className="primary" disabled={!allAgreed || busy}>{t('gs.save_continue')}</button>
        </div>
      </form>
    </section>
  );
}

function Steps({ current }: { current: 1 | 2 }) {
  const { t } = useT();
  return (
    <ol className="gs-steps" aria-label={t('gs.steps_label')}>
      <li className={current === 1 ? 'current' : 'done'}>{t('gs.step_company')}</li>
      <li className={current === 2 ? 'current' : ''}>{t('gs.step_agreements')}</li>
    </ol>
  );
}

function Text({ label, value, onChange, error, hint, disabled, ...rest }: {
  label: string; value: string; onChange: (e: { target: { value: string } }) => void;
  error?: string; hint?: string; disabled?: boolean; placeholder?: string; inputMode?: 'numeric' | 'tel' | 'text'; type?: string;
}) {
  return (
    <label className="gs-field">
      <span>{label}</span>
      <input value={value} onChange={onChange} disabled={disabled} aria-invalid={!!error} {...rest} />
      {hint && <small className="gs-sub">{hint}</small>}
      {error && <small className="field-error">{error}</small>}
    </label>
  );
}

function Agree({ checked, onChange, children }: { checked: boolean; onChange: (v: boolean) => void; children: ReactNode }) {
  return (
    <label className="gs-agree">
      <input type="checkbox" checked={checked} onChange={(e) => onChange(e.target.checked)} />
      <span>{children}</span>
    </label>
  );
}

function Link({ href, children }: { href: string; children: ReactNode }) {
  return <a href={href} target="_blank" rel="noreferrer" className="gs-link">{children}</a>;
}
