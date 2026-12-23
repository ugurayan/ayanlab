import { useEffect, useRef, useState, type Dispatch, type FormEvent, type ReactNode, type SetStateAction } from 'react';
import { APP_ID, getSession } from './auth';
import { useT } from './i18n/locale';
import { US_STATES } from './usStates';
import { formatUsPhone, isValidEmail, isValidUsPhone, phoneDigits } from './authValidation';
import { LEGAL_LINKS } from './legal';
import {
  CompanyProfile, CompanyProfileInput, ENTITY_TYPES, EntityType, FoundOrg, OrgStatus, onboardingApi,
} from './platform';

/**
 * Sign-up wizard, shown until the agreements are accepted:
 *   1. Organisation: join an approved organisation, or create a new one.
 *   2. Company: legal details (create path only).
 *   3. Agreements: the five acceptances.
 *
 * Nothing about the organisation is written to the platform until the last step is submitted. Until then the
 * answers are kept in this browser (localStorage), so a reload resumes where the user stopped.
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

/** The company detail fields. The parent owns the form element. Inputs and selects share one size. */
export function CompanyFields({ form, setForm, errors, lockedEin }: {
  form: Form; setForm: Dispatch<SetStateAction<Form>>; errors: FormErrors; lockedEin: boolean;
}) {
  const { t } = useT();
  const set = (k: keyof Form) => (e: { target: { value: string } }) => setForm((f) => ({ ...f, [k]: e.target.value }));
  return (
    <>
      <Text label={t('gs.f_legal_name')} value={form.legalName} onChange={set('legalName')} error={errors.legalName} />
      <Text label={t('gs.f_dba')} value={form.dbaName} onChange={set('dbaName')} />
      <Select label={`${t('gs.f_entity_type')} *`} value={form.entityType} onChange={set('entityType')} error={errors.entityType}>
        <option value="">{t('gs.select')}</option>
        {ENTITY_TYPES.map((k) => <option key={k} value={k}>{t(`gs.entity_${k}`)}</option>)}
      </Select>
      <Text label={t('gs.f_ein')} value={form.ein} placeholder="12-3456789" inputMode="numeric"
        disabled={lockedEin} hint={lockedEin ? t('gs.ein_locked') : undefined}
        onChange={(e) => setForm((f) => ({ ...f, ein: formatEin(e.target.value) }))} error={errors.ein} />
      <Select label={`${t('gs.f_state_formed')} *`} value={form.stateOfFormation} onChange={set('stateOfFormation')} error={errors.stateOfFormation}>
        <option value="">{t('gs.select')}</option>
        {US_STATES.map((s) => <option key={s.code} value={s.code}>{s.name}</option>)}
      </Select>
      <h2 className="wiz-section">{t('gs.section_address')}</h2>
      <Text label={t('gs.f_address1')} value={form.addressLine1} onChange={set('addressLine1')} error={errors.addressLine1} />
      <Text label={t('gs.f_address2')} value={form.addressLine2} onChange={set('addressLine2')} />
      <div className="wiz-row">
        <Text label={t('gs.f_city')} value={form.city} onChange={set('city')} error={errors.city} />
        <Select label={`${t('gs.f_state')} *`} value={form.stateCode} onChange={set('stateCode')} error={errors.stateCode}>
          <option value="">{t('gs.select')}</option>
          {US_STATES.map((s) => <option key={s.code} value={s.code}>{s.code}</option>)}
        </Select>
        <Text label={t('gs.f_zip')} value={form.postalCode} inputMode="numeric" error={errors.postalCode}
          onChange={(e) => setForm((f) => ({ ...f, postalCode: formatZip(e.target.value) }))} />
      </div>
      <h2 className="wiz-section">{t('gs.section_contact')}</h2>
      <Text label={t('gs.f_phone')} value={form.businessPhone} inputMode="tel" placeholder="(555) 555-5555" error={errors.businessPhone}
        onChange={(e) => setForm((f) => ({ ...f, businessPhone: formatUsPhone(e.target.value) }))} />
      <Text label={t('gs.f_business_email')} value={form.businessEmail} type="email" error={errors.businessEmail} onChange={set('businessEmail')} />
      <Text label={t('gs.f_website')} value={form.websiteUrl} placeholder="https://" error={errors.websiteUrl} onChange={set('websiteUrl')} />
      <Text label={t('gs.f_industry')} value={form.industry} onChange={set('industry')} />
      <h2 className="wiz-section">{t('gs.section_owner')}</h2>
      <Text label={t('gs.f_owner_name')} value={form.ownerName} error={errors.ownerName} onChange={set('ownerName')} />
      <Text label={t('gs.f_owner_title')} value={form.ownerTitle} error={errors.ownerTitle} onChange={set('ownerTitle')} />
      <Text label={t('gs.f_owner_percent')} value={form.ownerPercent} inputMode="numeric" error={errors.ownerPercent}
        onChange={(e) => setForm((f) => ({ ...f, ownerPercent: e.target.value.replace(/\D/g, '').slice(0, 3) }))} />
    </>
  );
}

/** The five acceptances: one row each, same size, the whole row is the click target. */
export function AgreementFields({ agree, setAgree }: { agree: Agreements; setAgree: (a: Agreements) => void }) {
  const { t } = useT();
  return (
    <div className="wiz-agrees">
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
    </div>
  );
}

type Step = 'org' | 'company' | 'agreements';
type Path = 'create' | 'join' | null;
type JoinOrg = { id: string; name: string };
type Draft = { step: Step; path: Path; joinOrg: JoinOrg | null; form: Form; agree: Agreements };

const STEP_ORDER: Step[] = ['org', 'company', 'agreements'];

/** The answers are kept per signed-in user in this browser until the last step is submitted. */
function draftKey(): string {
  return `accounting.onboarding.draft.${(getSession()?.email ?? 'anonymous').toLowerCase()}`;
}

function readDraft(): Draft | null {
  try {
    const raw = localStorage.getItem(draftKey());
    return raw ? (JSON.parse(raw) as Draft) : null;
  } catch {
    return null;
  }
}

function writeDraft(d: Draft) {
  try {
    localStorage.setItem(draftKey(), JSON.stringify(d));
  } catch {
    // Storage full or disabled: the wizard still works, the answers just are not kept across a reload.
  }
}

function clearDraft() {
  try {
    localStorage.removeItem(draftKey());
  } catch {
    // Nothing to clear.
  }
}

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

  if (loadError) return <div className="wiz-shell"><div className="login-error" role="alert">{loadError}</div></div>;
  if (!statuses) return <div className="wiz-shell"><p className="login-sub">{t('login.loading_permissions')}</p></div>;
  return <WizardFlow initial={statuses} onDone={onDone} onLogout={onLogout} />;
}

function WizardFlow({ initial, onDone, onLogout }: { initial: OrgStatus[]; onDone: () => void; onLogout: () => void }) {
  const { t } = useT();
  const admin = initial.find((s) => s.role === 'ORGANIZATION_ADMIN') ?? null;
  const adminOrgId = admin?.orgId ?? null;
  // An organisation saved by an earlier attempt without its company details: finish those details first.
  const adminIncomplete = adminOrgId !== null && !admin?.profileComplete;
  const approved = admin?.verificationStatus === 'APPROVED';

  const [initialDraft] = useState<Draft | null>(() => (adminIncomplete ? null : readDraft()));
  const [step, setStep] = useState<Step>(() => {
    if (adminIncomplete) return 'company';
    if (initialDraft) return initialDraft.step;
    return initial.length > 0 ? 'agreements' : 'org';
  });
  const [path, setPath] = useState<Path>(() => {
    if (adminIncomplete) return 'create';
    if (initialDraft) return initialDraft.path;
    return null;
  });
  const [joinOrg, setJoinOrg] = useState<JoinOrg | null>(initialDraft?.joinOrg ?? null);
  const [form, setForm] = useState<Form>(initialDraft?.form ?? emptyForm);
  const [agree, setAgree] = useState<Agreements>(initialDraft?.agree ?? noAgreements);
  const [touched, setTouched] = useState(false);
  const [dir, setDir] = useState<'fwd' | 'back'>('fwd');
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [profileReady, setProfileReady] = useState(!adminOrgId);
  const [query, setQuery] = useState('');
  const [results, setResults] = useState<FoundOrg[] | null>(null);
  const finished = useRef(false);

  // Keep the answers in this browser on every change, so a reload does not lose them.
  useEffect(() => {
    if (finished.current) return;
    writeDraft({ step, path, joinOrg, form, agree });
  }, [step, path, joinOrg, form, agree]);

  // For an organisation the user administers: load the saved company details. The final submit saves the
  // profile again, which also records the agreements on the admin's link, so the form must hold the saved values.
  useEffect(() => {
    if (!adminOrgId) return;
    let alive = true;
    onboardingApi.profile(adminOrgId)
      .then((p) => { if (alive) { setForm(formFromProfile(p)); setProfileReady(true); } })
      .catch((e) => { if (alive) { setError(e instanceof Error ? e.message : t('common.unexpected_error')); setProfileReady(true); } });
    return () => { alive = false; };
  }, [adminOrgId, t]);

  const errors: FormErrors = touched ? step1Errors(form, t) : {};

  // Moves to another step and remembers the direction, so the new step slides in from the side it belongs to.
  function goTo(next: Step) {
    setDir(STEP_ORDER.indexOf(next) >= STEP_ORDER.indexOf(step) ? 'fwd' : 'back');
    setStep(next);
  }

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

  function companyNext(e: FormEvent) {
    e.preventDefault();
    setTouched(true);
    if (Object.keys(step1Errors(form, t)).length === 0) goTo('agreements');
  }

  /**
   * The only step that writes to the platform. Re-reads the server state first, so a retry after a failure
   * does not create the organisation or the join request twice.
   */
  async function finish(e: FormEvent) {
    e.preventDefault();
    if (!isAllAgreed(agree) || busy) return;
    setBusy(true); setError(null);
    try {
      const current = await onboardingApi.me();
      const existingAdmin = current.find((s) => s.role === 'ORGANIZATION_ADMIN') ?? null;
      if (path === 'create') {
        const orgId = existingAdmin?.orgId ?? (await onboardingApi.createOrganization({ name: form.legalName.trim(), appId: APP_ID })).id;
        await onboardingApi.saveProfile(orgId, toProfileInput(form, agree));
      } else if (existingAdmin) {
        // Saving the profile also records the agreements on the admin's link.
        await onboardingApi.saveProfile(existingAdmin.orgId, toProfileInput(form, agree));
      }
      // The join request carries the agreements, so they are stored on the link to the organisation.
      // A request that is still waiting may be sent again to record them; any other existing link is left alone.
      if (path === 'join' && joinOrg) {
        const link = current.find((s) => s.orgId === joinOrg.id);
        if (!link || (!link.agreementsAccepted && (link.membershipStatus === 'REQUESTED' || link.membershipStatus === 'ACTIVE'))) {
          await onboardingApi.requestJoin(joinOrg.id, {
            appId: APP_ID,
            termsAccepted: agree.terms,
            privacyAccepted: agree.privacy,
            eSignAccepted: agree.esign,
            communicationsAccepted: agree.communications,
            accuracyCertified: agree.accuracy,
          });
        }
      }
      finished.current = true;
      clearDraft();
      onDone();
    } catch (err) {
      setError(err instanceof Error ? err.message : t('common.unexpected_error'));
    } finally {
      setBusy(false);
    }
  }

  const orgReady = path === 'create' || (path === 'join' && joinOrg !== null);
  const backFromAgreements = path === 'create' ? 'company' : 'org';

  return (
    <div className="wiz-shell">
      <section className="wiz wiz-card" aria-labelledby="wiz-title">
        <header className="wiz-top">
          <WizardProgress current={step} />
          <button type="button" className="wiz-logout" onClick={onLogout}>{t('nav.logout')}</button>
        </header>

        <div key={step} className="wiz-step" data-dir={dir}>
        {step === 'org' && (
          <>
            <h1 id="wiz-title" className="wiz-title">{t('gs.org_title')}</h1>
            <p className="wiz-sub">{t('gs.org_sub')}</p>
            <div className="wiz-options" role="radiogroup" aria-label={t('gs.org_title')}>
              <button type="button" role="radio" aria-checked={path === 'join'} className="wiz-option"
                onClick={() => setPath('join')}>
                <span className="wiz-option-title">{t('gs.org_join_title')}</span>
                <span className="wiz-option-sub">{t('gs.org_join_sub')}</span>
              </button>
              <button type="button" role="radio" aria-checked={path === 'create'} className="wiz-option"
                onClick={() => setPath('create')}>
                <span className="wiz-option-title">{t('gs.org_create_title')}</span>
                <span className="wiz-option-sub">{t('gs.org_create_sub')}</span>
              </button>
            </div>

            {path === 'join' && (
              <div className="wiz-panel">
                <form className="wiz-search" onSubmit={search}>
                  <input value={query} onChange={(e) => setQuery(e.target.value)} placeholder={t('gs.org_search_placeholder')}
                    aria-label={t('gs.org_search_placeholder')} />
                  <button type="submit" disabled={busy || !query.trim()}>{t('gs.org_search')}</button>
                </form>
                {joinOrg && <p className="wiz-selected">{joinOrg.name}</p>}
                {results && results.length === 0 && <p className="wiz-muted">{t('gs.org_none')}</p>}
                {results && results.length > 0 && (
                  <ul className="wiz-results">
                    {results.map((o) => (
                      <li key={o.id}>
                        <button type="button" className="wiz-result" aria-pressed={joinOrg?.id === o.id}
                          onClick={() => setJoinOrg({ id: o.id, name: o.name })}>
                          <span>{o.name}</span>
                          <small>{o.code}</small>
                        </button>
                      </li>
                    ))}
                  </ul>
                )}
              </div>
            )}

            {error && <div className="login-error" role="alert">{error}</div>}
            <footer className="wiz-actions">
              <span />
              <button type="button" className="primary wiz-next" disabled={!orgReady}
                onClick={() => goTo(path === 'create' ? 'company' : 'agreements')}>
                {t('gs.continue')}
              </button>
            </footer>
          </>
        )}

        {step === 'company' && (
          !profileReady ? <p className="login-sub">{t('login.loading_permissions')}</p> : (
            <form onSubmit={companyNext} noValidate>
              <h1 id="wiz-title" className="wiz-title">{t('gs.company_title')}</h1>
              <p className="wiz-sub">{t('gs.company_sub')}</p>
              <div className="wiz-fields">
                <CompanyFields form={form} setForm={setForm} errors={errors} lockedEin={approved} />
              </div>
              {touched && Object.keys(errors).length > 0 && <div className="login-error" role="alert">{t('gs.fix_errors')}</div>}
              <footer className="wiz-actions">
                <button type="button" onClick={() => goTo('org')}>{t('gs.back')}</button>
                <button type="submit" className="primary">{t('gs.continue')}</button>
              </footer>
            </form>
          )
        )}

        {step === 'agreements' && (
          <form onSubmit={finish}>
            <h1 id="wiz-title" className="wiz-title">{t('gs.agreements_title')}</h1>
            <p className="wiz-sub">{t('gs.agreements_sub')}</p>
            <AgreementFields agree={agree} setAgree={setAgree} />
            {error && <div className="login-error" role="alert">{error}</div>}
            <footer className="wiz-actions">
              <button type="button" onClick={() => goTo(backFromAgreements)} disabled={busy}>{t('gs.back')}</button>
              <button type="submit" className="primary" disabled={!isAllAgreed(agree) || busy}>{t('gs.save_continue')}</button>
            </footer>
          </form>
        )}
        </div>
      </section>
    </div>
  );
}

function WizardProgress({ current }: { current: Step }) {
  const { t } = useT();
  const labels: Record<Step, string> = {
    org: t('gs.step_org'), company: t('gs.step_company'), agreements: t('gs.step_agreements'),
  };
  const at = STEP_ORDER.indexOf(current);
  return (
    <ol className="wiz-progress" aria-label={t('gs.steps_label')}>
      {STEP_ORDER.map((s, i) => (
        <li key={s} className={i === at ? 'current' : i < at ? 'done' : undefined} aria-current={i === at ? 'step' : undefined}>
          {labels[s]}
        </li>
      ))}
    </ol>
  );
}

function Select({ label, value, onChange, error, children }: {
  label: string; value: string; onChange: (e: { target: { value: string } }) => void; error?: string; children: ReactNode;
}) {
  return (
    <label className="gs-field">
      <span>{label}</span>
      <select value={value} onChange={onChange} aria-invalid={!!error}>{children}</select>
      {error && <small className="field-error">{error}</small>}
    </label>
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
    <label className="wiz-agree">
      <input type="checkbox" checked={checked} onChange={(e) => onChange(e.target.checked)} />
      <span>{children}</span>
    </label>
  );
}

function Link({ href, children }: { href: string; children: ReactNode }) {
  return <a href={href} target="_blank" rel="noreferrer" className="gs-link">{children}</a>;
}
