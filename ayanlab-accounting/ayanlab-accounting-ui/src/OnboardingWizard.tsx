import { useEffect, useRef, useState, type Dispatch, type ReactNode, type SetStateAction, type SyntheticEvent } from 'react';
import { APP_ID, getSession, login, LoginError, Session, signup } from './auth';
import { checkPassword, isStrongPassword, isValidName } from './authValidation';
import { Icon } from './Icon';
import { LanguageSelect } from './i18n/LanguageSelect';
import { useT } from './i18n/locale';
import { US_STATES } from './usStates';
import { formatUsPhone, isValidEmail, isValidUsPhone, phoneDigits } from './authValidation';
import { LEGAL_LINKS } from './legal';
import {
  checkAvailability, CompanyProfile, CompanyProfileInput, ENTITY_TYPES, EntityType, FoundOrg, OrgStatus, onboardingApi,
  sendVerificationCodesQuietly,
} from './platform';

/**
 * Sign-up wizard, one page with four steps stacked top to bottom:
 *   1. User registration: name, email, mobile, password (the account is created when this step is left).
 *   2. Organisation: join an approved organisation, or create a new one.
 *   3. Company: legal details on the create path; the chosen company on the join path.
 *   4. Agreements: the five acceptances; Sign up writes the organisation and opens the profile page.
 *
 * Nothing about the organisation is written to the platform until Sign up. Until then the answers are kept in
 * this browser (localStorage, never the password), so a reload resumes where the user stopped.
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

type Step = 'account' | 'org' | 'company' | 'agreements';
type Path = 'create' | 'join' | null;
type JoinOrg = { id: string; name: string };
type Draft = { step: Step; path: Path; joinOrg: JoinOrg | null; form: Form; agree: Agreements };

const STEP_ORDER: Step[] = ['account', 'org', 'company', 'agreements'];

/** The answers are kept per signed-in user in this browser until the last step is submitted. Passwords never are. */
function draftKey(): string {
  return `accounting.onboarding.draft.${(getSession()?.email ?? 'anonymous').toLowerCase()}`;
}

function readDraft(): Draft | null {
  try {
    const raw = localStorage.getItem(draftKey());
    const d = raw ? (JSON.parse(raw) as Draft) : null;
    // A draft saved on the account step belongs to an anonymous visit; once signed in the next step is the organisation.
    return d && d.step === 'account' ? { ...d, step: 'org' } : d;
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

/** Signed-in entry: the account exists, the wizard resumes at the organisation step. */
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
  return <WizardFlow signedIn initial={statuses} onDone={onDone} onLogout={onLogout} />;
}

/** Signed-out entry from the sign-in screen: starts at the account step. */
export function SignupWizard({ onSignedIn, onCancel }: { onSignedIn: (s: Session) => void; onCancel: () => void }) {
  return <WizardFlow signedIn={false} initial={[]} onAccountCreated={onSignedIn} onCancel={onCancel} onDone={() => undefined} onLogout={onCancel} />;
}

/**
 * One page, four steps stacked top to bottom:
 *   1. Account   2. Organisation   3. Company   4. Agreements
 * Finished steps fold into a one-line summary, the current step opens below them, later steps wait greyed out.
 * Back and Continue are always shown; the last step's button is Sign up and opens the profile page.
 *
 * The platform only searches organisations for a signed-in user, so the account is created when step 1 is left.
 * The organisation, company profile and agreements are written together by Sign up.
 */
function WizardFlow({ signedIn, initial, onDone, onLogout, onAccountCreated, onCancel }: {
  signedIn: boolean; initial: OrgStatus[]; onDone: () => void; onLogout: () => void;
  onAccountCreated?: (s: Session) => void; onCancel?: () => void;
}) {
  const { t } = useT();
  const admin = initial.find((s) => s.role === 'ORGANIZATION_ADMIN') ?? null;
  const adminOrgId = admin?.orgId ?? null;
  // An organisation saved by an earlier attempt without its company details: finish those details first.
  const adminIncomplete = adminOrgId !== null && !admin?.profileComplete;
  const approved = admin?.verificationStatus === 'APPROVED';

  const [initialDraft] = useState<Draft | null>(() => (!signedIn || adminIncomplete ? null : readDraft()));
  const [step, setStep] = useState<Step>(() => {
    if (!signedIn) return 'account';
    if (adminIncomplete) return 'company';
    if (initialDraft) return initialDraft.step;
    return initial.length > 0 ? 'agreements' : 'org';
  });
  const [path, setPath] = useState<Path>(() => {
    if (adminIncomplete) return 'create';
    if (initialDraft) return initialDraft.path;
    if (initial.length > 0) return 'join';
    return null;
  });
  const [joinOrg, setJoinOrg] = useState<JoinOrg | null>(() => {
    if (initialDraft?.joinOrg) return initialDraft.joinOrg;
    const linked = initial[0];
    return linked && !adminIncomplete ? { id: linked.orgId, name: linked.orgName ?? '' } : null;
  });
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
  const activeRef = useRef<HTMLLIElement>(null);
  const account = useAccountStep();

  // Keep the answers in this browser on every change (signed in only), so a reload does not lose them.
  useEffect(() => {
    if (!signedIn || finished.current) return;
    writeDraft({ step, path, joinOrg, form, agree });
  }, [signedIn, step, path, joinOrg, form, agree]);

  // For an organisation the user administers: load the saved company details.
  useEffect(() => {
    if (!adminOrgId) return;
    let alive = true;
    onboardingApi.profile(adminOrgId)
      .then((p) => { if (alive) { setForm(formFromProfile(p)); setProfileReady(true); } })
      .catch((e) => { if (alive) { setError(e instanceof Error ? e.message : t('common.unexpected_error')); setProfileReady(true); } });
    return () => { alive = false; };
  }, [adminOrgId, t]);

  // The opened step scrolls into view, so the page reads top to bottom as the user moves on.
  useEffect(() => {
    activeRef.current?.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
  }, [step]);

  const errors: FormErrors = touched ? step1Errors(form, t) : {};
  const at = STEP_ORDER.indexOf(step);

  function goTo(next: Step) {
    setError(null);
    setDir(STEP_ORDER.indexOf(next) >= at ? 'fwd' : 'back');
    setStep(next);
  }

  async function search(e: SyntheticEvent) {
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

  /** Step 1 → creates the account and signs in; the signed-in wizard then opens at step 2. */
  async function createAccount() {
    if (!account.valid || busy) return;
    setBusy(true); setError(null);
    try {
      const session = await account.submit();
      onAccountCreated?.(session);
    } catch (err) {
      setError(err instanceof LoginError || err instanceof Error ? err.message : t('common.unexpected_error'));
    } finally {
      setBusy(false);
    }
  }

  /**
   * Sign up: the only step that writes the organisation. Re-reads the server state first, so a retry after a
   * failure does not create the organisation or the join request twice.
   */
  async function finish() {
    if (!isAllAgreed(agree) || busy) return;
    setBusy(true); setError(null);
    try {
      const current = await onboardingApi.me();
      const existingAdmin = current.find((s) => s.role === 'ORGANIZATION_ADMIN') ?? null;
      if (path === 'create') {
        const orgId = existingAdmin?.orgId ?? (await onboardingApi.createOrganization({ name: form.legalName.trim(), appId: APP_ID })).id;
        await onboardingApi.saveProfile(orgId, toProfileInput(form, agree));
      } else if (existingAdmin) {
        await onboardingApi.saveProfile(existingAdmin.orgId, toProfileInput(form, agree));
      }
      // The join request carries the agreements, so they are stored on the link to the organisation.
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

  // What each step's Continue does, and whether it may be pressed.
  function next() {
    if (step === 'account') {
      if (signedIn) goTo('org'); else void createAccount();
    } else if (step === 'org') {
      if (orgReady) goTo('company');
    } else if (step === 'company') {
      if (path === 'join') { goTo('agreements'); return; }
      setTouched(true);
      if (Object.keys(step1Errors(form, t)).length === 0) goTo('agreements');
    } else {
      void finish();
    }
  }
  function back() {
    if (step === 'account') { if (!signedIn) onCancel?.(); return; }
    goTo(STEP_ORDER[at - 1]);
  }
  const canNext = step === 'account' ? (signedIn || account.valid)
    : step === 'org' ? orgReady
    : step === 'company' ? (path === 'join' || profileReady)
    : isAllAgreed(agree);
  const backDisabled = busy || (step === 'account' && signedIn);
  const nextLabel = step === 'agreements' ? t('gs.sign_up') : t('gs.continue');

  const labels: Record<Step, string> = {
    account: t('gs.step_account'), org: t('gs.step_org_v'), company: t('gs.step_company_v'), agreements: t('gs.step_agreements_v'),
  };
  const summaries: Record<Step, string> = {
    account: signedIn ? (getSession()?.email ?? '') : account.f.email,
    org: path === 'create' ? t('gs.org_create_title') : joinOrg?.name ?? '',
    company: path === 'join' ? (joinOrg?.name ?? '') : form.legalName,
    agreements: '',
  };

  return (
    <div className="wiz-shell">
      <header className="wiz-brandbar">
        <div className="wiz-brand">
          <span className="brand-mark" aria-hidden="true"><Icon name="cash" /></span>
          <span className="brand-text">
            <span className="brand-name">{t('app.name')}</span>
            <span className="brand-org">{t('gs.brand_tagline')}</span>
          </span>
        </div>
        <div className="wiz-brand-actions">
          <LanguageSelect className="lang-select light" />
          <button type="button" className="wiz-logout" onClick={onLogout}>{signedIn ? t('nav.logout') : t('auth.have_account')}</button>
        </div>
      </header>

      <section className="wiz wiz-card wiz-vertical" aria-labelledby="wiz-title">
        <h1 id="wiz-title" className="wiz-title">{t('auth.signup_title')}</h1>
        <p className="wiz-sub">{t('gs.wizard_sub')}</p>

        <ol className="vsteps" aria-label={t('gs.steps_label')} style={{ ['--progress' as string]: String(at / (STEP_ORDER.length - 1)) }}>
          {STEP_ORDER.map((s, i) => {
            const state = i === at ? 'current' : i < at ? 'done' : 'todo';
            return (
              <li key={s} ref={i === at ? activeRef : undefined} className={`vstep ${state}`} aria-current={i === at ? 'step' : undefined}>
                <div className="vstep-head">
                  <span className="vstep-dot" aria-hidden="true">
                    {state === 'done'
                      ? <svg viewBox="0 0 24 24"><path d="M5 12.5l4.5 4.5L19 7.5" /></svg>
                      : i + 1}
                  </span>
                  <span className="vstep-label">{labels[s]}</span>
                  {state === 'done' && summaries[s] && <span className="vstep-summary">{summaries[s]}</span>}
                </div>

                {state === 'current' && (
                  <form key={s} className="vstep-body" data-dir={dir} noValidate onSubmit={(e) => { e.preventDefault(); next(); }}>
                    {s === 'account' && (signedIn
                      ? <p className="wiz-muted">{t('gs.account_done', { email: summaries.account })}</p>
                      : <AccountFields account={account} />)}

                    {s === 'org' && (
                      <>
                        <p className="wiz-sub">{t('gs.org_sub')}</p>
                        <div className="wiz-options" role="radiogroup" aria-label={labels.org}>
                          <button type="button" role="radio" aria-checked={path === 'join'} className="wiz-option" onClick={() => setPath('join')}>
                            <span className="wiz-option-title">{t('gs.org_join_title')}</span>
                            <span className="wiz-option-sub">{t('gs.org_join_sub')}</span>
                          </button>
                          <button type="button" role="radio" aria-checked={path === 'create'} className="wiz-option" onClick={() => setPath('create')}>
                            <span className="wiz-option-title">{t('gs.org_create_title')}</span>
                            <span className="wiz-option-sub">{t('gs.org_create_sub')}</span>
                          </button>
                        </div>
                        {path === 'join' && (
                          <div className="wiz-panel">
                            <div className="wiz-search">
                              <input value={query} onChange={(e) => setQuery(e.target.value)} placeholder={t('gs.org_search_placeholder')}
                                aria-label={t('gs.org_search_placeholder')}
                                onKeyDown={(e) => { if (e.key === 'Enter') { e.preventDefault(); void search(e); } }} />
                              <button type="button" disabled={busy || !query.trim()} onClick={(e) => void search(e)}>{t('gs.org_search')}</button>
                            </div>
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
                      </>
                    )}

                    {s === 'company' && (path === 'join'
                      ? (
                        <div className="wiz-join-card">
                          <span className="wiz-join-name">{joinOrg?.name}</span>
                          <span className="wiz-muted">{t('gs.company_join_sub')}</span>
                        </div>
                      )
                      : !profileReady ? <p className="login-sub">{t('login.loading_permissions')}</p> : (
                        <>
                          <p className="wiz-sub">{t('gs.company_sub')}</p>
                          <div className="wiz-fields">
                            <CompanyFields form={form} setForm={setForm} errors={errors} lockedEin={approved} />
                          </div>
                          {touched && Object.keys(errors).length > 0 && <div className="login-error" role="alert">{t('gs.fix_errors')}</div>}
                        </>
                      ))}

                    {s === 'agreements' && (
                      <>
                        <p className="wiz-sub">{t('gs.agreements_sub')}</p>
                        <AgreementFields agree={agree} setAgree={setAgree} />
                      </>
                    )}

                    {error && <div className="login-error" role="alert">{error}</div>}
                    <footer className="wiz-actions">
                      <button type="button" onClick={back} disabled={backDisabled}>{t('gs.back')}</button>
                      <button type="submit" className="primary" disabled={!canNext || busy}>{busy ? '…' : nextLabel}</button>
                    </footer>
                  </form>
                )}
              </li>
            );
          })}
        </ol>
      </section>
    </div>
  );
}

/** Account step state: the sign-up fields, their rules and the platform availability checks. */
function useAccountStep() {
  const { t } = useT();
  const [f, setF] = useState({ firstName: '', lastName: '', email: '', phone: '', password: '', confirm: '' });
  const [avail, setAvail] = useState<{ email?: { value: string; taken: boolean }; mobile?: { value: string; taken: boolean } }>({});
  const [checkFailed, setCheckFailed] = useState<{ email?: string; mobile?: string }>({});
  const emailKey = f.email.trim();
  const mobileKey = phoneDigits(f.phone);
  const emailChecked = avail.email?.value === emailKey;
  const mobileChecked = avail.mobile?.value === mobileKey;
  const emailTaken = emailChecked && avail.email?.taken === true;
  const mobileTaken = mobileChecked && avail.mobile?.taken === true;
  const emailCheckFailed = checkFailed.email === emailKey && !emailChecked;
  const mobileCheckFailed = checkFailed.mobile === mobileKey && !mobileChecked;

  async function checkField(kind: 'email' | 'mobile') {
    if (kind === 'email' ? !isValidEmail(f.email) : !isValidUsPhone(f.phone)) return;
    try {
      const r = kind === 'email' ? await checkAvailability({ email: emailKey }) : await checkAvailability({ mobile: mobileKey });
      setAvail((a) => ({ ...a, [kind]: kind === 'email'
        ? { value: emailKey, taken: r.emailTaken === true }
        : { value: mobileKey, taken: r.mobileTaken === true } }));
      setCheckFailed((c) => ({ ...c, [kind]: undefined }));
    } catch {
      setCheckFailed((c) => ({ ...c, [kind]: kind === 'email' ? emailKey : mobileKey }));
    }
  }

  const errors = {
    firstName: f.firstName && !isValidName(f.firstName) ? t('auth.name_short') : null,
    lastName: f.lastName && !isValidName(f.lastName) ? t('auth.name_short') : null,
    email: f.email && !isValidEmail(f.email) ? t('auth.email_invalid')
      : emailTaken ? t('auth.email_taken') : emailCheckFailed ? t('auth.check_failed') : null,
    phone: f.phone && !isValidUsPhone(f.phone) ? t('auth.phone_invalid')
      : mobileTaken ? t('auth.mobile_taken') : mobileCheckFailed ? t('auth.check_failed') : null,
    password: f.password && !isStrongPassword(f.password) ? t('auth.password_rules') : null,
    confirm: f.confirm && f.confirm !== f.password ? t('auth.password_mismatch') : null,
  };
  const valid = isValidName(f.firstName) && isValidName(f.lastName) && isValidEmail(f.email)
    && isValidUsPhone(f.phone) && isStrongPassword(f.password) && f.confirm === f.password
    && emailChecked && !emailTaken && mobileChecked && !mobileTaken;

  /** Creates the account; signs in with the same credentials when the platform does not return a session. */
  async function submit(): Promise<Session> {
    const email = f.email.trim();
    const signedIn = await signup({ ...f, email, phone: f.phone.replace(/\D/g, '') });
    const session = signedIn ? getSession() : await login(email, f.password);
    if (!session) throw new Error(t('common.unexpected_error'));
    void sendVerificationCodesQuietly();
    return session;
  }

  return { f, setF, errors, valid, checkField, submit };
}

function AccountFields({ account }: { account: ReturnType<typeof useAccountStep> }) {
  const { t } = useT();
  const { f, setF, errors, checkField } = account;
  const set = (k: keyof typeof f) => (e: { target: { value: string } }) => setF({ ...f, [k]: e.target.value });
  return (
    <div className="wiz-fields">
      <p className="wiz-sub">{t('gs.account_sub')}</p>
      <div className="wiz-row wiz-row-2">
        <Text label={t('auth.first_name')} value={f.firstName} error={errors.firstName ?? undefined} onChange={set('firstName')} />
        <Text label={t('auth.last_name')} value={f.lastName} error={errors.lastName ?? undefined} onChange={set('lastName')} />
      </div>
      <Text label={t('login.email')} type="email" value={f.email} error={errors.email ?? undefined} onChange={set('email')}
        onBlur={() => void checkField('email')} />
      <Text label={t('auth.phone')} type="tel" inputMode="tel" placeholder="(555) 555-5555" value={f.phone}
        error={errors.phone ?? undefined} onChange={(e) => setF({ ...f, phone: formatUsPhone(e.target.value) })}
        onBlur={() => void checkField('mobile')} />
      <div className="wiz-row wiz-row-2">
        <Text label={t('login.password')} type="password" value={f.password} error={errors.password ?? undefined} onChange={set('password')} />
        <Text label={t('auth.confirm_password')} type="password" value={f.confirm} error={errors.confirm ?? undefined} onChange={set('confirm')} />
      </div>
      <PasswordRules password={f.password} confirm={f.confirm} />
    </div>
  );
}

function PasswordRules({ password, confirm }: { password: string; confirm: string }) {
  const { t } = useT();
  const r = checkPassword(password);
  const rules: [boolean, string][] = [
    [r.length, t('auth.rule_length')],
    [r.upper, t('auth.rule_upper')],
    [r.lower, t('auth.rule_lower')],
    [r.digit, t('auth.rule_digit')],
    [password.length > 0 && password === confirm, t('auth.rule_match')],
  ];
  return (
    <ul className="login-rules" aria-label={t('auth.password_rules')}>
      {rules.map(([ok, text]) => <li key={text} className={ok ? 'ok' : undefined}>{ok ? '✓' : '○'} {text}</li>)}
    </ul>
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
  onBlur?: () => void;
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
