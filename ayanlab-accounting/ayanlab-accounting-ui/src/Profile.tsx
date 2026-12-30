import { useCallback, useEffect, useRef, useState, type FormEvent, type ReactNode } from 'react';
import { useT } from './i18n/locale';
import { Onboarding, stateMessage } from './Onboarding';
import {
  CompanyFields, allAgreed, emptyForm, formFromProfile, step1Errors, toProfileInput, type Form,
} from './OnboardingWizard';
import {
  CompanyProfile, JoinRequest, MeInfo, OrgStatus, PERSONAL_DOCUMENTS, PersonalDocumentKey, Requirement, UploadedFile,
  listPersonalDocuments, onboardingApi, uploadOrganizationDocument, uploadPersonalDocument,
} from './platform';
import { VerifyChannelPage, type Channel } from './verification';
import { LanguageSelect } from './i18n/LanguageSelect';

/**
 * The one place that shows what is approved and what is missing: the user's own details and, for an organisation
 * admin, the company record. Every status is a glyph and a word; colour only adds emphasis.
 */

type Tone = 'verified' | 'review' | 'attention' | 'problem' | 'muted';
type Dialog =
  | null
  | { kind: 'personal' }
  | { kind: 'org-doc'; requirement: Requirement }
  | { kind: 'verify'; channel: Channel }
  | { kind: 'edit' };

function Glyph({ tone }: { tone: Tone }) {
  // Each tone has its own shape, so the meaning survives without colour.
  const common = {
    viewBox: '0 0 16 16', fill: 'none', stroke: 'currentColor', strokeWidth: 1.4,
    strokeLinecap: 'round' as const, strokeLinejoin: 'round' as const, 'aria-hidden': true,
  };
  switch (tone) {
    case 'verified': return <svg {...common}><path d="M3.5 8.5l3 3 6-7" /></svg>;
    case 'review': return <svg {...common}><circle cx="8" cy="8" r="5.5" /><path d="M8 5v3.2l2 1.3" /></svg>;
    case 'attention': return <svg {...common}><path d="M8 2.6l6 10.8H2z" /><path d="M8 6.8v2.6" /></svg>;
    case 'problem': return <svg {...common}><path d="M4 4l8 8M12 4l-8 8" /></svg>;
    default: return <svg {...common}><circle cx="8" cy="8" r="2" /></svg>;
  }
}

/** Tinted pill with the word; the dot keeps the meaning without colour. */
function StatusBadge({ tone, label }: { tone: Tone; label: string }) {
  return <span className={`pf-badge is-${tone}`}>{label}</span>;
}

/** Animated ring: share of approved steps. */
function ProgressRing({ done, total, label }: { done: number; total: number; label: string }) {
  const r = 42;
  const c = 2 * Math.PI * r;
  const share = total === 0 ? 0 : done / total;
  return (
    <div className="pf-ring" role="img" aria-label={label}>
      <svg viewBox="0 0 100 100" aria-hidden="true">
        <circle className="pf-ring-track" cx="50" cy="50" r={r} />
        <circle className="pf-ring-fill" cx="50" cy="50" r={r}
          style={{ strokeDasharray: c, strokeDashoffset: c * (1 - share), ['--ring-c' as string]: String(c) }} />
      </svg>
      <span className="pf-ring-value">{done}<small>/{total}</small></span>
    </div>
  );
}

function UploadGlyph() {
  return (
    <svg viewBox="0 0 16 16" fill="none" stroke="currentColor" strokeWidth={1.4} strokeLinecap="round" strokeLinejoin="round" aria-hidden="true">
      <path d="M8 10.5V2.8M5 5.6l3-3 3 3" /><path d="M3 9.5v3.7h10V9.5" />
    </svg>
  );
}

type Item = { key: string; tone: Tone; label: string; counted: boolean };

export function ProfilePage({ me, operator = false, onChanged, onLogout }: {
  me: MeInfo; operator?: boolean; onChanged: () => void; onLogout: () => void;
}) {
  const { t } = useT();
  const [statuses, setStatuses] = useState<OrgStatus[] | null>(null);
  const [profile, setProfile] = useState<CompanyProfile | null>(null);
  const [requirements, setRequirements] = useState<Requirement[]>([]);
  const [files, setFiles] = useState<UploadedFile[]>([]);
  const [error, setError] = useState<string | null>(null);
  const [dialog, setDialog] = useState<Dialog>(null);

  const admin = statuses?.find((s) => s.role === 'ORGANIZATION_ADMIN') ?? null;

  const load = useCallback(async () => {
    try {
      const [s, r, f] = await Promise.all([onboardingApi.me(), onboardingApi.requirements(), listPersonalDocuments(me.userId)]);
      const adm = s.find((x) => x.role === 'ORGANIZATION_ADMIN');
      setStatuses(s);
      setRequirements(r);
      setFiles(f);
      setProfile(adm ? await onboardingApi.profile(adm.orgId) : null);
      setError(null);
    } catch (e) {
      setError(e instanceof Error ? e.message : t('common.unexpected_error'));
    }
  }, [me.userId, t]);

  useEffect(() => { void load(); }, [load]);

  // After any change: refresh this page and ask the app to re-check access (approval may have opened the workspace).
  const changed = useCallback(async () => {
    await load();
    onChanged();
  }, [load, onChanged]);

  // ----- personal rows -----
  const nameApproved = me.identityVerified === true || files.some((f) => f.approved);
  const nameUploaded = files.length > 0;
  const personal: Item[] = [
    {
      key: 'name',
      counted: true,
      tone: nameApproved ? 'verified' : nameUploaded ? 'review' : 'attention',
      label: nameApproved ? t('profile.status.verified') : nameUploaded ? t('profile.status.review') : t('profile.status.missing'),
    },
    {
      key: 'email',
      counted: true,
      tone: me.emailVerified ? 'verified' : 'attention',
      label: me.emailVerified ? t('profile.status.verified') : t('profile.status.unverified'),
    },
    {
      key: 'mobile',
      counted: true,
      tone: me.mobileVerified ? 'verified' : 'attention',
      label: me.mobileVerified ? t('profile.status.verified') : t('profile.status.unverified'),
    },
  ];

  // ----- organisation rows (admin only) -----
  const approved = admin?.verificationStatus === 'APPROVED';
  const reviewTone: Tone = approved ? 'verified' : 'review';
  const reviewLabel = approved ? t('profile.status.verified') : t('profile.status.review');
  const org: Item[] = admin && profile ? [
    {
      key: 'legalName', counted: true,
      tone: profile.legalName ? reviewTone : 'attention',
      label: profile.legalName ? reviewLabel : t('profile.status.incomplete'),
    },
    {
      key: 'ein', counted: true,
      tone: profile.ein ? reviewTone : 'attention',
      label: profile.ein ? reviewLabel : t('profile.status.incomplete'),
    },
    {
      key: 'address', counted: true,
      tone: profile.addressLine1 && profile.city ? reviewTone : 'attention',
      label: profile.addressLine1 && profile.city ? reviewLabel : t('profile.status.incomplete'),
    },
    ...requirements.map<Item>((r) => {
      const missing = admin.missingDocuments.includes(r.key);
      if (missing) {
        return r.required
          ? { key: r.key, counted: true, tone: 'attention', label: t('profile.status.missing') }
          : { key: r.key, counted: false, tone: 'muted', label: t('profile.status.optional') };
      }
      if (approved) return { key: r.key, counted: true, tone: 'verified', label: t('profile.status.verified') };
      if (admin.verificationStatus === 'NEEDS_DOCUMENTS' || admin.verificationStatus === 'REJECTED') {
        return { key: r.key, counted: true, tone: 'attention', label: t('profile.status.recheck') };
      }
      return { key: r.key, counted: true, tone: 'review', label: t('profile.status.review') };
    }),
  ] : [];

  const counted = [...personal, ...org].filter((i) => i.counted);
  const done = counted.filter((i) => i.tone === 'verified').length;
  const canSubmit = !!admin && admin.membershipStatus === 'ACTIVE' && admin.missingDocuments.length === 0
    && (admin.verificationStatus === 'DRAFT' || admin.verificationStatus === 'NEEDS_DOCUMENTS')
    && admin.profileComplete;

  const personalOptions = PERSONAL_DOCUMENTS.map((k) => ({ value: k, label: t(`profile.doc_${k.toLowerCase()}`) }));

  // ----- the approval flow, in the order it unlocks -----
  const link = admin ?? statuses?.[0] ?? null;
  const flow: { key: string; title: string; tone: Tone; label: string; detail?: string; action?: ReactNode }[] = [
    { key: 'account', title: t('profile.step_account'), tone: 'verified', label: t('profile.status.verified'), detail: me.email },
    {
      key: 'email', title: t('profile.step_email'), tone: personal[1].tone, label: personal[1].label, detail: me.email,
      action: !me.emailVerified && <button type="button" className="pf-btn primary" onClick={() => setDialog({ kind: 'verify', channel: 'email' })}>{t('profile.verify')}</button>,
    },
    {
      key: 'mobile', title: t('profile.step_mobile'), tone: personal[2].tone, label: personal[2].label, detail: me.mobile ?? undefined,
      action: !me.mobileVerified && <button type="button" className="pf-btn primary" onClick={() => setDialog({ kind: 'verify', channel: 'sms' })}>{t('profile.verify')}</button>,
    },
    {
      key: 'identity', title: t('profile.step_identity'), tone: personal[0].tone, label: personal[0].label,
      detail: files.length > 0 ? files.map((f) => t(`profile.doc_${(f.entityName ?? '').toLowerCase()}`)).join(', ') : undefined,
      action: !nameApproved && <button type="button" className="pf-btn" onClick={() => setDialog({ kind: 'personal' })}>{t('profile.doc_upload')}</button>,
    },
  ];
  if (!operator) {
    flow.push({
      key: 'agreements', title: t('profile.step_agreements'),
      tone: me.agreementsAccepted ? 'verified' : 'attention',
      label: me.agreementsAccepted ? t('profile.status.verified') : t('profile.status.missing'),
    });
    flow.push(link ? {
      key: 'membership', title: t('profile.step_membership'),
      tone: link.membershipStatus === 'ACTIVE' ? 'verified' : link.membershipStatus === 'REQUESTED' ? 'review' : 'problem',
      label: link.membershipStatus === 'ACTIVE' ? t('profile.status.verified')
        : link.membershipStatus === 'REQUESTED' ? t('profile.status.waiting') : t('profile.status.declined'),
      detail: `${link.orgName ?? '—'} · ${link.role === 'ORGANIZATION_ADMIN' ? t('profile.role_admin') : t('profile.role_member')}`,
    } : { key: 'membership', title: t('profile.step_membership'), tone: 'attention', label: t('profile.status.not_started'), detail: t('profile.no_org') });
    flow.push(link ? {
      key: 'company', title: t('profile.step_company'),
      tone: link.verificationStatus === 'APPROVED' ? 'verified'
        : link.verificationStatus === 'REJECTED' || link.verificationStatus === 'NEEDS_DOCUMENTS' ? 'attention'
        : link.verificationStatus === 'SUBMITTED' || link.verificationStatus === 'IN_REVIEW' ? 'review' : 'muted',
      label: link.verificationStatus === 'APPROVED' ? t('profile.status.verified')
        : link.verificationStatus === 'REJECTED' || link.verificationStatus === 'NEEDS_DOCUMENTS' ? t('profile.status.recheck')
        : link.verificationStatus === 'SUBMITTED' || link.verificationStatus === 'IN_REVIEW' ? t('profile.status.review') : t('profile.status.not_started'),
      detail: stateMessage(link, t),
      action: canSubmit && admin ? <SubmitButton orgId={admin.orgId} onDone={changed} /> : undefined,
    } : { key: 'company', title: t('profile.step_company'), tone: 'muted', label: t('profile.status.not_started') });
  }
  const accessOpen = operator ? (me.emailVerified && me.mobileVerified) : !!link?.accessAllowed && me.emailVerified && me.mobileVerified;
  flow.push({
    key: 'access', title: t('profile.step_access'), tone: accessOpen ? 'verified' : 'muted',
    label: accessOpen ? t('profile.access_open') : t('profile.access_locked'),
  });
  const flowDone = flow.filter((f) => f.tone === 'verified').length;
  const fullName = [me.firstName, me.lastName].filter(Boolean).join(' ') || me.email;
  const initials = (me.firstName || me.lastName)
    ? `${me.firstName?.[0] ?? ''}${me.lastName?.[0] ?? ''}`.toUpperCase() : me.email.slice(0, 2).toUpperCase();
  const roleLine = operator ? t('profile.operator_title')
    : link ? `${link.role === 'ORGANIZATION_ADMIN' ? t('profile.role_admin') : t('profile.role_member')} · ${link.orgName ?? ''}` : t('profile.no_org_short');

  return (
    <section className="pf-page" aria-labelledby="ds-profile-title">
      <header className="pf-head">
        <h1 id="ds-profile-title">{t('profile.title')}</h1>
        <p>{t('profile.lede')}</p>
      </header>

      {error && <div className="ds-notice ds-notice-error" role="alert"><div>{error}</div></div>}
      {!statuses && !error && <p className="ds-lede">{t('login.loading_permissions')}</p>}

      {statuses && (
        <div className="pf-grid">
          {/* hero: who, where, how far */}
          <article className="pf-card pf-hero">
            <span className="pf-avatar" aria-hidden="true">{initials}</span>
            <div className="pf-hero-text">
              <h2>{fullName}</h2>
              <p>{roleLine}</p>
              <span className={`pf-pill ${accessOpen ? 'is-ok' : 'is-wait'}`}>
                {accessOpen ? t('profile.overall_approved') : t('profile.overall_pending')}
              </span>
            </div>
            <ProgressRing done={flowDone} total={flow.length} label={t('profile.progress_label', { done: flowDone, total: flow.length })} />
          </article>

          {/* approval flow */}
          <article className="pf-card pf-flow">
            <div className="pf-card-head">
              <div>
                <h2>{t('profile.flow_title')}</h2>
                <p>{t('profile.flow_note')}</p>
              </div>
              <span className="pf-count">{flowDone}/{flow.length}</span>
            </div>
            <ol className="pf-steps">
              {flow.map((f, i) => (
                <li key={f.key} className={`pf-step is-${f.tone}`} style={{ animationDelay: `${i * 50}ms` }}>
                  <span className="pf-step-dot" aria-hidden="true"><Glyph tone={f.tone} /></span>
                  <div className="pf-step-text">
                    <span className="pf-step-title">{f.title}</span>
                    {f.detail && <span className="pf-step-detail">{f.detail}</span>}
                  </div>
                  <StatusBadge tone={f.tone} label={f.label} />
                  {f.action && <span className="pf-step-action">{f.action}</span>}
                </li>
              ))}
            </ol>
          </article>

          {/* personal details and preferences */}
          <div className="pf-side">
            <article className="pf-card">
              <div className="pf-card-head"><h2>{t('profile.section_personal')}</h2></div>
              <dl className="pf-dl">
                <div><dt>{t('profile.row_name')}</dt><dd>{fullName}</dd></div>
                <div><dt>{t('profile.row_email')}</dt><dd>{me.email} <StatusBadge tone={personal[1].tone} label={personal[1].label} /></dd></div>
                <div><dt>{t('profile.row_mobile')}</dt><dd className="pf-mono">{me.mobile ?? '—'} <StatusBadge tone={personal[2].tone} label={personal[2].label} /></dd></div>
              </dl>
            </article>
            <article className="pf-card">
              <div className="pf-card-head"><h2>{t('profile.prefs_title')}</h2></div>
              <label className="pf-field">
                <span>{t('profile.prefs_language')}</span>
                <LanguageSelect className="lang-select light" />
              </label>
              <div className="pf-field">
                <span>{t('profile.prefs_format')}</span>
                <span className="pf-format">USD ($) · MM/DD/YYYY{profile?.stateCode ? ` · ${profile.stateCode}` : ''}</span>
              </div>
            </article>
          </div>

          {operator && (
            <article className="pf-card pf-wide">
              <div className="pf-card-head"><div><h2>{t('profile.operator_title')}</h2><p>{t('profile.operator_note')}</p></div></div>
            </article>
          )}

          {/* company: details and documents (administrator) */}
          {!operator && admin && (
            <article className="pf-card pf-wide" id="ds-company">
              <div className="pf-card-head">
                <div>
                  <h2>{t('profile.section_company')}</h2>
                  <p>{stateMessage(admin, t)}</p>
                </div>
                <div className="pf-actions">
                  <button type="button" className="pf-btn" onClick={() => setDialog({ kind: 'edit' })} disabled={!profile}>{t('profile.edit_company')}</button>
                  {canSubmit && <SubmitButton orgId={admin.orgId} onDone={changed} />}
                </div>
              </div>
              <div className="pf-company">
                <div>
                  <h3 className="pf-sub">{t('profile.company_details')}</h3>
                  <dl className="pf-dl pf-dl-grid">
                    <div><dt>{t('profile.row_legal_name')}</dt><dd>{profile?.legalName || '—'}</dd></div>
                    <div><dt>{t('profile.row_dba')}</dt><dd>{profile?.dbaName || '—'}</dd></div>
                    <div><dt>{t('profile.row_ein')}</dt><dd className="pf-mono">{profile?.ein || '—'}</dd></div>
                    <div><dt>{t('profile.row_entity')}</dt><dd>{profile?.entityType ? t(`gs.entity_${profile.entityType}`) : '—'}</dd></div>
                    <div className="pf-span"><dt>{t('profile.row_address')}</dt><dd>{profile ? [profile.addressLine1, profile.addressLine2, profile.city, [profile.stateCode, profile.postalCode].filter(Boolean).join(' ')].filter(Boolean).join(', ') || '—' : '—'}</dd></div>
                    <div><dt>{t('profile.row_phone')}</dt><dd className="pf-mono">{profile?.businessPhone || '—'}</dd></div>
                    <div><dt>{t('profile.row_business_email')}</dt><dd>{profile?.businessEmail || '—'}</dd></div>
                    <div className="pf-span"><dt>{t('profile.row_owner')}</dt><dd>{profile?.ownerName ? `${profile.ownerName} · ${profile.ownerTitle ?? ''} · ${profile.ownerOwnershipPercent ?? '—'}%` : '—'}</dd></div>
                  </dl>
                </div>
                <div>
                  <h3 className="pf-sub">{t('profile.documents')}</h3>
                  <ul className="pf-docs">
                    {requirements.map((r, i) => {
                      const item = org[3 + i];
                      return (
                        <li key={r.key} className="pf-doc">
                          <div className="pf-doc-text">
                            <span className="pf-doc-name">{r.label}</span>
                            <span className="pf-doc-req">{r.required ? t('profile.required') : t('profile.optional')}</span>
                          </div>
                          {item && <StatusBadge tone={item.tone} label={item.label} />}
                          {!approved && (
                            <button type="button" className="pf-icon-btn" aria-label={t('profile.doc_upload')} title={t('profile.doc_upload')}
                              onClick={() => setDialog({ kind: 'org-doc', requirement: r })}><UploadGlyph /></button>
                          )}
                        </li>
                      );
                    })}
                    {requirements.length === 0 && <li className="pf-doc pf-muted">—</li>}
                  </ul>
                </div>
              </div>
            </article>
          )}

          {!operator && admin && admin.membershipStatus === 'ACTIVE' && (
            <article className="pf-card pf-wide"><JoinRequests orgId={admin.orgId} onChanged={changed} /></article>
          )}

          {/* company (member): who manages it and where the link stands */}
          {!operator && !admin && statuses.length > 0 && (
            <article className="pf-card pf-wide">
              <div className="pf-card-head"><div><h2>{t('profile.section_company')}</h2><p>{t('profile.member_note')}</p></div></div>
              <ul className="pf-docs">
                {statuses.map((st) => (
                  <li key={st.orgId} className="pf-doc">
                    <div className="pf-doc-text">
                      <span className="pf-doc-name">{st.orgName ?? '—'}</span>
                      <span className="pf-doc-req">{stateMessage(st, t)}</span>
                    </div>
                    <StatusBadge tone={st.accessAllowed ? 'verified' : st.membershipStatus === 'REQUESTED' ? 'review' : 'attention'}
                      label={st.accessAllowed ? t('profile.status.verified') : st.membershipStatus === 'REQUESTED' ? t('profile.status.waiting') : t('profile.status.recheck')} />
                  </li>
                ))}
              </ul>
            </article>
          )}

          {!operator && statuses.length === 0 && (
            <article className="pf-card pf-wide">
              <div className="pf-card-head"><div><h2>{t('profile.section_company')}</h2><p>{t('profile.no_org')}</p></div></div>
              <Onboarding embedded onGranted={() => void changed()} onLogout={onLogout} />
            </article>
          )}
        </div>
      )}

      {dialog?.kind === 'personal' && (
        <UploadDialog
          title={t('profile.dialog_personal_title')}
          lede={t('profile.dialog_personal_lede')}
          options={personalOptions}
          onClose={() => setDialog(null)}
          onUpload={async (file, key) => {
            await uploadPersonalDocument(me.userId, key as PersonalDocumentKey, file);
            await changed();
          }}
        />
      )}
      {dialog?.kind === 'org-doc' && admin && (
        <UploadDialog
          title={dialog.requirement.label}
          lede={t('profile.dialog_org_lede')}
          options={null}
          onClose={() => setDialog(null)}
          onUpload={async (file) => {
            await uploadOrganizationDocument(admin.orgId, dialog.requirement.key, file, dialog.requirement.documentType);
            await changed();
          }}
        />
      )}
      {dialog?.kind === 'verify' && (
        <Dialog title={dialog.channel === 'email' ? t('gs.verify_email_label') : t('gs.verify_mobile_label')} onClose={() => setDialog(null)}>
          <VerifyChannelPage channel={dialog.channel} target={dialog.channel === 'email' ? me.email : undefined}
            onVerified={() => { setDialog(null); void changed(); }} />
        </Dialog>
      )}
      {dialog?.kind === 'edit' && admin && profile && (
        <EditCompany orgId={admin.orgId} profile={profile} approved={approved}
          onClose={() => setDialog(null)}
          onSaved={() => { setDialog(null); void changed(); }} />
      )}
    </section>
  );
}

/** Shown in place of a page body until the profile is approved. Other pages stay visible in the menu. */
export function ProfileGate({ onOpenProfile }: { onOpenProfile: () => void }) {
  const { t } = useT();
  return (
    <section className="ds-page" aria-labelledby="ds-gate-title">
      <h1 id="ds-gate-title" className="ds-title">{t('profile.gate_title')}</h1>
      <p className="ds-lede">{t('profile.gate_body')}</p>
      <div className="ds-notice">
        <div>
          <strong>{t('profile.gate_next')}</strong>
          <button type="button" className="ds-link" onClick={onOpenProfile}>{t('profile.gate_link')}</button>
        </div>
      </div>
    </section>
  );
}

// ----- building blocks -----

function Section({ id, title, note, aside, children }: { id?: string; title: string; note?: string; aside?: ReactNode; children: ReactNode }) {
  return (
    <section className="ds-section" id={id}>
      <div className="ds-section-head">
        <h2 className="ds-section-title">{title}</h2>
        {aside}
      </div>
      {note && <p className="ds-section-note">{note}</p>}
      {children}
    </section>
  );
}

function Dialog({ title, onClose, children }: { title: string; onClose: () => void; children: ReactNode }) {
  const { t } = useT();
  useEffect(() => {
    const onKey = (e: KeyboardEvent) => { if (e.key === 'Escape') onClose(); };
    window.addEventListener('keydown', onKey);
    return () => window.removeEventListener('keydown', onKey);
  }, [onClose]);
  return (
    <>
      <div className="ds-scrim" onClick={onClose} aria-hidden="true" />
      <div className="ds-dialog" role="dialog" aria-modal="true" aria-labelledby="ds-dialog-title">
        <div className="ds-section-head">
          <h2 id="ds-dialog-title">{title}</h2>
          <button type="button" className="ds-link" onClick={onClose}>{t('profile.close')}</button>
        </div>
        <div style={{ marginTop: 'var(--ds-s4)' }}>{children}</div>
      </div>
    </>
  );
}

/**
 * Document upload. For the user's own identity the type is chosen first and the file afterwards: the file
 * picker stays disabled until a type is picked. Organisation documents have a fixed type from the requirement.
 */
function UploadDialog({ title, lede, options, onUpload, onClose }: {
  title: string;
  lede: string;
  options: { value: string; label: string }[] | null;
  onUpload: (file: File, choice: string | null) => Promise<void>;
  onClose: () => void;
}) {
  const { t } = useT();
  const [choice, setChoice] = useState('');
  const [file, setFile] = useState<File | null>(null);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const typeRef = useRef<HTMLSelectElement | null>(null);
  const fileRef = useRef<HTMLInputElement | null>(null);

  useEffect(() => { (typeRef.current ?? fileRef.current)?.focus(); }, []);
  useEffect(() => {
    const onKey = (e: KeyboardEvent) => { if (e.key === 'Escape' && !busy) onClose(); };
    window.addEventListener('keydown', onKey);
    return () => window.removeEventListener('keydown', onKey);
  }, [busy, onClose]);

  const typeChosen = options === null || choice !== '';
  const ready = !!file && typeChosen;

  async function submit(e: FormEvent) {
    e.preventDefault();
    if (!file || !ready) return;
    setBusy(true);
    setError(null);
    try {
      await onUpload(file, options ? choice : null);
      onClose();
    } catch (err) {
      setError(err instanceof Error ? err.message : t('common.unexpected_error'));
    } finally {
      setBusy(false);
    }
  }

  return (
    <>
      <div className="ds-scrim" onClick={() => { if (!busy) onClose(); }} aria-hidden="true" />
      <div className="ds-dialog" role="dialog" aria-modal="true" aria-labelledby="ds-upload-title">
        <h2 id="ds-upload-title">{title}</h2>
        <p className="ds-dialog-lede">{lede}</p>
        <form onSubmit={submit}>
          {options && (
            <div className="ds-field">
              <label htmlFor="ds-doc-type">{t('profile.doc_type')}</label>
              <select id="ds-doc-type" ref={typeRef} value={choice} onChange={(e) => setChoice(e.target.value)} required>
                <option value="">{t('profile.doc_type_choose')}</option>
                {options.map((o) => <option key={o.value} value={o.value}>{o.label}</option>)}
              </select>
            </div>
          )}
          <div className="ds-field">
            <label htmlFor="ds-doc-file">{t('profile.doc_file')}</label>
            <input id="ds-doc-file" ref={fileRef} type="file" accept=".pdf,.png,.jpg,.jpeg"
              disabled={!typeChosen || busy} onChange={(e) => setFile(e.target.files?.[0] ?? null)} />
            <span className="ds-sub">{typeChosen ? t('profile.doc_hint') : t('profile.doc_pick_type_first')}</span>
          </div>
          {error && <div className="ds-notice ds-notice-error" role="alert"><div>{error}</div></div>}
          <div className="ds-dialog-actions">
            <button type="button" className="ds-btn" onClick={onClose} disabled={busy}>{t('profile.close')}</button>
            <button type="submit" className="ds-btn primary" disabled={!ready || busy}>
              {busy ? t('profile.uploading') : t('profile.upload')}
            </button>
          </div>
        </form>
      </div>
    </>
  );
}

function SubmitButton({ orgId, onDone }: { orgId: string; onDone: () => Promise<void> }) {
  const { t } = useT();
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<string | null>(null);
  return (
    <>
      <button type="button" className="ds-btn primary" disabled={busy}
        onClick={async () => {
          setBusy(true); setError(null);
          try { await onboardingApi.submit(orgId); await onDone(); }
          catch (e) { setError(e instanceof Error ? e.message : t('common.unexpected_error')); }
          finally { setBusy(false); }
        }}>
        {t('profile.submit')}
      </button>
      {error && <span className="ds-sub" role="alert">{error}</span>}
    </>
  );
}

/** Join requests for the admin's organisation. Accept or decline from the row. */
function JoinRequests({ orgId, onChanged }: { orgId: string; onChanged: () => Promise<void> }) {
  const { t } = useT();
  const [pending, setPending] = useState<JoinRequest[]>([]);
  const [busy, setBusy] = useState(false);
  useEffect(() => {
    onboardingApi.joinRequests(orgId).then(setPending).catch(() => setPending([]));
  }, [orgId]);

  async function decide(userId: string, approve: boolean) {
    setBusy(true);
    try {
      await onboardingApi.decideJoin(orgId, userId, approve);
      setPending((p) => p.filter((x) => x.userId !== userId));
      await onChanged();
    } finally {
      setBusy(false);
    }
  }

  return (
    <Section title={t('profile.join_requests')}>
      {pending.length === 0 && <p className="ds-section-note">{t('profile.join_requests_none')}</p>}
      {pending.length > 0 && (
        <div className="ds-table-wrap">
          <table className="ds-table">
            <tbody>
              {pending.map((p) => (
                <tr key={p.userId}>
                  <th scope="row" className="ds-col-name">{p.requestMessage ?? p.userId}</th>
                  <td className="ds-col-status"><StatusBadge tone="review" label={t('profile.status.review')} /></td>
                  <td className="ds-col-action">
                    <span className="ds-row-actions is-needed">
                      <button type="button" className="ds-btn primary" disabled={busy} onClick={() => void decide(p.userId, true)}>{t('onboarding.accept')}</button>{' '}
                      <button type="button" className="ds-btn" disabled={busy} onClick={() => void decide(p.userId, false)}>{t('onboarding.decline')}</button>
                    </span>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}
    </Section>
  );
}

/** Side panel for the company details. The list stays visible behind it. */
function EditCompany({ orgId, profile, approved, onClose, onSaved }: {
  orgId: string; profile: CompanyProfile; approved: boolean; onClose: () => void; onSaved: () => void;
}) {
  const { t } = useT();
  const [form, setForm] = useState<Form>(() => formFromProfile(profile));
  const [touched, setTouched] = useState(false);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const errors = touched ? step1Errors(form, t) : {};

  useEffect(() => {
    const onKey = (e: KeyboardEvent) => { if (e.key === 'Escape' && !busy) onClose(); };
    window.addEventListener('keydown', onKey);
    return () => window.removeEventListener('keydown', onKey);
  }, [busy, onClose]);

  async function save(e: FormEvent) {
    e.preventDefault();
    setTouched(true);
    if (Object.keys(step1Errors(form, t)).length > 0) return;
    setBusy(true); setError(null);
    try {
      // The agreements were accepted during sign-up, so the profile is saved with them already in place.
      await onboardingApi.saveProfile(orgId, toProfileInput(form, allAgreed));
      onSaved();
    } catch (err) {
      setError(err instanceof Error ? err.message : t('common.unexpected_error'));
    } finally {
      setBusy(false);
    }
  }

  return (
    <>
      <div className="ds-scrim" onClick={() => { if (!busy) onClose(); }} aria-hidden="true" />
      <aside className="ds-panel" role="dialog" aria-modal="true" aria-labelledby="ds-edit-title">
        <div className="ds-section-head">
          <h2 id="ds-edit-title">{t('profile.edit_title')}</h2>
          <button type="button" className="ds-link" onClick={onClose} disabled={busy}>{t('profile.close')}</button>
        </div>
        {approved && <p className="ds-section-note">{t('profile.edit_locked_ein')}</p>}
        <form onSubmit={save} noValidate style={{ marginTop: 'var(--ds-s4)' }}>
          <CompanyFields form={form} setForm={setForm} errors={errors} lockedEin={approved} />
          {touched && Object.keys(errors).length > 0 && <div className="ds-notice ds-notice-error" role="alert"><div>{t('gs.fix_errors')}</div></div>}
          {error && <div className="ds-notice ds-notice-error" role="alert"><div>{error}</div></div>}
          <div className="ds-dialog-actions">
            <button type="submit" className="ds-btn primary" disabled={busy}>{t('profile.save')}</button>
          </div>
        </form>
      </aside>
    </>
  );
}
