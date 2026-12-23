import { useEffect, useState, type Dispatch, type FormEvent, type ReactNode, type SetStateAction } from 'react';
import { APP_ID } from './auth';
import { useT } from './i18n/locale';
import { US_STATES } from './usStates';
import { formatUsPhone, isValidEmail, isValidUsPhone, phoneDigits } from './authValidation';
import { LEGAL_LINKS } from './legal';
import {
  CompanyProfile, CompanyProfileInput, ENTITY_TYPES, EntityType, FoundOrg, OrgStatus, onboardingApi,
} from './platform';

/**
 * Sign-up wizard, shown right after the user is created and until the agreements are accepted:
 *   1. Organisation: join an approved organisation (admin approves), or create a new one.
 *   2. Company: legal details, only on the create path (or to finish a half-saved organisation).
 *   3. Agreements: the five acceptances. Then the user goes to the home page.
 */

export type Form = {
  legalName: string; dbaName: string; entityType: string; ein: string; stateOfFormation: string;
  addressLine1: string; addressLine2: string; city: string; stateCode: string; postalCode: string;
  businessPhone: string; businessEmail: string; websiteUrl: string; industry: string;
  ownerName: string; ownerTitle: string; ownerPercent: string;
};
export type FormErrors = Partial<Record<keyof Form, string>>;
export type Agreements = { terms: boolean; privacy: boolean; esign: boolean; communications: boolean; accuracy: boolean };

export const emptyForm: Form = {
  legalName: '', dbaName: '', entityType: '', ein: '', stateOfFormation: '',
  addressLine1: '', addressLine2: '', city: '', stateCode: '', postalCode: '',
  businessPhone: '', businessEmail: '', websiteUrl: '', industry: '',
  ownerName: '', ownerTitle: '', ownerPercent: '',
};
export const noAgreements: Agreements = { terms: false, privacy: false, esign: false, communications: false, accuracy: false };
export const allAgreed: Agreements = { terms: true, privacy: true, esign: true, communications: true, accuracy: true };

export function isAllAgreed(a: Agreements): boolean {
  return Object.values(a).every(Boolean);
}

export function formFromProfile(p: CompanyProfile): Form {
  return {
    legalName: p.legalName ?? '', dbaName: p.dbaName ?? '', entityType: p.entityType ?? '', ein: p.ein ?? '',
    stateOfFormation: p.stateOfFormation ?? '', addressLine1: p.addressLine1 ?? '', addressLine2: p.addressLine2 ?? '',
    city: p.city ?? '', stateCode: p.stateCode ?? '', postalCode: p.postalCode ?? '',
    businessPhone: p.businessPhone ? formatUsPhone(p.businessPhone) : '', businessEmail: p.businessEmail ?? '',
    websiteUrl: p.websiteUrl ?? '', industry: p.industry ?? '', ownerName: p.ownerName ?? '',
    ownerTitle: p.ownerTitle ?? '', ownerPercent: p.ownerOwnershipPercent?.toString() ?? '',
  };
}

export function toProfileInput(f: Form, a: Agreements): CompanyProfileInput {
  return {
    legalName: f.legalName.trim(),
    dbaName: f.dbaName.trim() || null,
    entityType: f.entityType as EntityType,
    ein: f.ein,
    stateOfFormation: f.stateOfFormation,
    addressLine1: f.addressLine1.trim(),
    addressLine2: f.addressLine2.trim() || null,
    city: f.city.trim(),
    stateCode: f.stateCode,
    postalCode: f.postalCode,
    businessPhone: `+1${phoneDigits(f.businessPhone)}`,
    businessEmail: f.businessEmail.trim() || null,
    websiteUrl: f.websiteUrl.trim() || null,
    industry: f.industry.trim() || null,
    ownerName: f.ownerName.trim(),
    ownerTitle: f.ownerTitle.trim(),
    ownerOwnershipPercent: Number(f.ownerPercent),
    termsAccepted: a.terms,
    privacyAccepted: a.privacy,
    eSignAccepted: a.esign,
    communicationsAccepted: a.communications,
    accuracyCertified: a.accuracy,
  };
}

/** Ein mask: 12-3456789. */
export function formatEin(value: string): string {
  const d = value.replace(/\D/g, '').slice(0, 9);
  return d.length > 2 ? `${d.slice(0, 2)}-${d.slice(2)}` : d;
}

export function formatZip(value: string): string {
  const d = value.replace(/\D/g, '').slice(0, 9);
  return d.length > 5 ? `${d.slice(0, 5)}-${d.slice(5)}` : d;
}

/** Client-side checks that mirror the platform rules, so the user sees problems before saving. */
export function step1Errors(f: Form, t: (k: string) => string): FormErrors {
  const e: FormErrors = {};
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

/** The company detail fields. The parent owns the form and the <form> element. */
export function CompanyFields({ form, setForm, errors, lockedEin }: {
  form: Form; setForm: Dispatch<SetStateAction<Form>>; errors: FormErrors; lockedEin: boolean;
}) {
  const { t } = useT();
  const set = (k: keyof Form) => (e: { target: { value: string } }) => setForm((f) => ({ ...f, [k]: e.target.value }));
  return (
    <>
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
    </>
  );
}

/** The five acceptances. The parent enables its submit button only when all are ticked. */
export function AgreementFields({ agree, setAgree }: { agree: Agreements; setAgree: (a: Agreements) => void }) {
  const { t } = useT();
  return (
    <>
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
    </>
  );
}

/** Where the wizard starts. Derived from the server state, so a reload resumes where the user stopped. */
export function startStep(statuses: OrgStatus[]): Step {
  if (statuses.length === 0) return 'org';
  const admin = statuses.find((s) => s.role === 'ORGANIZATION_ADMIN');
  if (admin && !admin.profileComplete) return 'company';
  return 'agreements';
}

type Step = 'org' | 'company' | 'agreements';
type Path = 'create' | 'join' | null;

export function OnboardingWizard({ onDone, onLogout }: { onDone: () => void; onLogout: () => void }) {
  const { t } = useT();
  const [statuses, setStatuses] = useState<OrgStatus[] | null>(null);
  const [loadError, setLoadError] = useState<string | null>(null);

  useEffect(() => {
    let alive = true;
    onboardingApi.me()
      .then((s) => { if (alive) setStatuses(s); })
      .catch((e) => { if (alive) setLoadError(e instanceof Error ? e.message : t('common.unexpected_error')); });
    return () => { alive = false; };
  }, [t]);

  if (loadError) return <div className="login-wrap"><div className="login-error" role="alert">{loadError}</div></div>;
  if (!statuses) return <div className="login-wrap"><p className="login-sub">{t('login.loading_permissions')}</p></div>;
  return <WizardFlow initial={statuses} onDone={onDone} onLogout={onLogout} />;
}

function WizardFlow({ initial, onDone, onLogout }: { initial: OrgStatus[]; onDone: () => void; onLogout: () => void }) {
  const { t } = useT();
  const admin = initial.find((s) => s.role === 'ORGANIZATION_ADMIN') ?? null;
  const adminOrgId = admin?.orgId ?? null;
  const approved = admin?.verificationStatus === 'APPROVED';

  const [step, setStep] = useState<Step>(() => startStep(initial));
  const [path, setPath] = useState<Path>(null);
  const [form, setForm] = useState<Form>(emptyForm);
  const [agree, setAgree] = useState<Agreements>(noAgreements);
  const [touched, setTouched] = useState(false);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [profileReady, setProfileReady] = useState(!adminOrgId);
  const [query, setQuery] = useState('');
  const [results, setResults] = useState<FoundOrg[] | null>(null);
  const [joinedName, setJoinedName] = useState<string | null>(null);

  // An organisation that was started but not finished: load what was saved so the user continues from it.
  useEffect(() => {
    if (!adminOrgId) return;
    let alive = true;
    onboardingApi.profile(adminOrgId)
      .then((p) => { if (alive) { setForm(formFromProfile(p)); setProfileReady(true); } })
      .catch((e) => { if (alive) { setError(e instanceof Error ? e.message : t('common.unexpected_error')); setProfileReady(true); } });
    return () => { alive = false; };
  }, [adminOrgId, t]);

  const errors: FormErrors = touched ? step1Errors(form, t) : {};
  // A profile is written on the create path, or when an organisation was started but its profile is incomplete.
  const needsProfileSave = path === 'create' || (adminOrgId !== null && !admin?.profileComplete);

  async function search(e: FormEvent) {
    e.preventDefault();
    const q = query.trim();
    if (!q) return;
    setBusy(true); setError(null);
    try {
      setResults(await onboardingApi.search(q));
    } catch (err) {
      setError(err instanceof Error ? err.message : t('common.unexpected_error'));
    } finally {
      setBusy(false);
    }
  }

  async function requestJoin(org: FoundOrg) {
    setBusy(true); setError(null);
    try {
      await onboardingApi.requestJoin(org.id, { appId: APP_ID });
      setJoinedName(org.name);
      setPath('join');
      setStep('agreements');
    } catch (err) {
      setError(err instanceof Error ? err.message : t('common.unexpected_error'));
    } finally {
      setBusy(false);
    }
  }

  function companyNext(e: FormEvent) {
    e.preventDefault();
    setTouched(true);
    if (Object.keys(step1Errors(form, t)).length === 0) setStep('agreements');
  }

  async function finish(e: FormEvent) {
    e.preventDefault();
    if (!isAllAgreed(agree)) return;
    setBusy(true); setError(null);
    try {
      if (needsProfileSave) {
        let orgId = adminOrgId;
        if (!orgId) {
          const created = await onboardingApi.createOrganization({ name: form.legalName.trim(), appId: APP_ID });
          orgId = created.id;
        }
        await onboardingApi.saveProfile(orgId, toProfileInput(form, agree));
      }
      await onboardingApi.acceptAgreements({
        termsAccepted: agree.terms,
        privacyAccepted: agree.privacy,
        eSignAccepted: agree.esign,
        communicationsAccepted: agree.communications,
        accuracyCertified: agree.accuracy,
      });
      onDone();
    } catch (err) {
      setError(err instanceof Error ? err.message : t('common.unexpected_error'));
    } finally {
      setBusy(false);
    }
  }

  const order: Step[] = ['org', 'company', 'agreements'];

  return (
    <div className="login-wrap">
      <section className="gs-page gs-wizard">
        <WizardSteps current={step} order={order} />

        {step === 'org' && (
          <>
            <h1>{t('gs.org_title')}</h1>
            <p className="gs-sub">{t('gs.org_sub')}</p>
            <div className="gs-card gs-form">
              <h2 className="gs-h2">{t('gs.org_join_title')}</h2>
              <form className="gs-search" onSubmit={search}>
                <input value={query} onChange={(e) => setQuery(e.target.value)} placeholder={t('gs.org_search_placeholder')}
                  aria-label={t('gs.org_search_placeholder')} />
                <button type="submit" disabled={busy || !query.trim()}>{t('gs.org_search')}</button>
              </form>
              {results && results.length === 0 && <p className="gs-sub">{t('gs.org_none')}</p>}
              {results && results.length > 0 && (
                <ul className="gs-checklist">
                  {results.map((o) => (
                    <li key={o.id} className="todo">
                      <span className="gs-check-label">{o.name} <small className="gs-sub">{o.code}</small></span>
                      <button type="button" className="link-btn" disabled={busy} onClick={() => void requestJoin(o)}>
                        {t('gs.org_request')}
                      </button>
                    </li>
                  ))}
                </ul>
              )}
              <h2 className="gs-h2">{t('gs.org_create_title')}</h2>
              <p className="gs-sub">{t('gs.org_create_sub')}</p>
              <div className="gs-actions">
                <button type="button" className="primary" onClick={() => { setPath('create'); setStep('company'); }}>
                  {t('gs.org_create_button')}
                </button>
              </div>
            </div>
          </>
        )}

        {step === 'company' && (
          !profileReady ? <p className="login-sub">{t('login.loading_permissions')}</p> : (
            <>
              <h1>{t('gs.company_title')}</h1>
              <p className="gs-sub">{t('gs.company_sub')}</p>
              <form className="gs-card gs-form" onSubmit={companyNext} noValidate>
                <CompanyFields form={form} setForm={setForm} errors={errors} lockedEin={approved} />
                {touched && Object.keys(errors).length > 0 && <div className="login-error" role="alert">{t('gs.fix_errors')}</div>}
                <div className="gs-actions">
                  {!adminOrgId && <button type="button" onClick={() => setStep('org')}>{t('gs.back')}</button>}
                  <button type="submit" className="primary">{t('gs.continue')}</button>
                </div>
              </form>
            </>
          )
        )}

        {step === 'agreements' && (
          <>
            <h1>{t('gs.agreements_title')}</h1>
            <p className="gs-sub">{t('gs.agreements_sub')}</p>
            {joinedName && <p className="gs-sub">{t('gs.joined_pending', { name: joinedName })}</p>}
            <form className="gs-card gs-form" onSubmit={finish}>
              <AgreementFields agree={agree} setAgree={setAgree} />
              {error && <div className="login-error" role="alert">{error}</div>}
              <div className="gs-actions">
                {path === 'create' && !adminOrgId && (
                  <button type="button" onClick={() => setStep('company')} disabled={busy}>{t('gs.back')}</button>
                )}
                <button type="submit" className="primary" disabled={!isAllAgreed(agree) || busy}>{t('gs.save_continue')}</button>
              </div>
            </form>
          </>
        )}

        {error && step !== 'agreements' && <div className="login-error" role="alert">{error}</div>}
        <button type="button" className="link-btn gs-wizard-logout" onClick={onLogout}>{t('nav.logout')}</button>
      </section>
    </div>
  );
}

function WizardSteps({ current, order }: { current: Step; order: Step[] }) {
  const { t } = useT();
  const labels: Record<Step, string> = {
    org: t('gs.step_org'), company: t('gs.step_company'), agreements: t('gs.step_agreements'),
  };
  const at = order.indexOf(current);
  return (
    <ol className="gs-steps" aria-label={t('gs.steps_label')}>
      {order.map((s, i) => (
        <li key={s} className={i === at ? 'current' : i < at ? 'done' : ''}>{labels[s]}</li>
      ))}
    </ol>
  );
}

export function Text({ label, value, onChange, error, hint, disabled, ...rest }: {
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
