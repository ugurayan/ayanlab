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

function StatusMark({ tone, label }: { tone: Tone; label: string }) {
  return <span className={`ds-status is-${tone}`}><Glyph tone={tone} />{label}</span>;
}

function UploadGlyph() {
  return (
    <svg viewBox="0 0 16 16" fill="none" stroke="currentColor" strokeWidth={1.4} strokeLinecap="round" strokeLinejoin="round" aria-hidden="true">
      <path d="M8 10.5V2.8M5 5.6l3-3 3 3" /><path d="M3 9.5v3.7h10V9.5" />
    </svg>
  );
}

type Item = { key: string; tone: Tone; label: string; counted: boolean };

export function ProfilePage({ me, onChanged, onLogout }: { me: MeInfo; onChanged: () => void; onLogout: () => void }) {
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
  const nameApproved = files.some((f) => f.approved);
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

  return (
    <section className="ds-page" aria-labelledby="ds-profile-title">
      <h1 id="ds-profile-title" className="ds-title">{t('profile.title')}</h1>
      <p className="ds-lede">{t('profile.lede')}</p>

      {statuses && (
        <div className="ds-summary" role="status">
          <span className="ds-count">{done}</span>
          <span className="ds-count ds-count-of">/ {counted.length}</span>
          <p className="ds-summary-text">
            {done === counted.length ? t('profile.summary_done') : t('profile.summary_open')}
          </p>
        </div>
      )}

      {error && <div className="ds-notice ds-notice-error" role="alert"><div>{error}</div></div>}
      {!statuses && !error && <p className="ds-lede">{t('login.loading_permissions')}</p>}

      {statuses && (
        <>
          <Section title={t('profile.section_personal')} note={t('profile.section_personal_note')}>
            <Table>
              <Row
                name={t('profile.row_name')}
                value={[me.firstName, me.lastName].filter(Boolean).join(' ')}
                item={personal[0]}
                action={!nameApproved && <UploadButton label={t('profile.doc_upload')} onClick={() => setDialog({ kind: 'personal' })} />}
                needed={!nameApproved}
              />
              <Row
                name={t('profile.row_email')}
                value={me.email}
                item={personal[1]}
                action={!me.emailVerified && <TextButton label={t('profile.verify')} onClick={() => setDialog({ kind: 'verify', channel: 'email' })} />}
                needed={!me.emailVerified}
              />
              <Row
                name={t('profile.row_mobile')}
                value={me.mobile ?? ''}
                item={personal[2]}
                action={!me.mobileVerified && <TextButton label={t('profile.verify')} onClick={() => setDialog({ kind: 'verify', channel: 'sms' })} />}
                needed={!me.mobileVerified}
              />
            </Table>
            {files.length > 0 && (
              <p className="ds-section-note">
                {t('profile.uploaded_list', { names: files.map((f) => t(`profile.doc_${(f.entityName ?? '').toLowerCase()}`)).join(', ') })}
              </p>
            )}
          </Section>

          {admin && (
            <Section
              id="ds-company"
              title={t('profile.section_company')}
              note={t('profile.section_company_note')}
              aside={
                <div className="ds-section-actions">
                  <button type="button" className="ds-btn" onClick={() => setDialog({ kind: 'edit' })} disabled={!profile}>
                    {t('profile.edit_company')}
                  </button>
                  {canSubmit && (
                    <SubmitButton orgId={admin.orgId} onDone={changed} />
                  )}
                </div>
              }
            >
              <p className="ds-section-note ds-org-state">{stateMessage(admin, t)}</p>
              <Table>
                <Row name={t('profile.row_legal_name')} value={profile?.legalName ?? ''} item={org[0]}
                  action={<TextButton label={t('profile.edit')} onClick={() => setDialog({ kind: 'edit' })} />} needed={!profile?.legalName} />
                <Row name={t('profile.row_ein')} value={profile?.ein ?? ''} item={org[1]}
                  action={<TextButton label={t('profile.edit')} onClick={() => setDialog({ kind: 'edit' })} />} needed={!profile?.ein} />
                <Row name={t('profile.row_address')} value={profile ? [profile.addressLine1, profile.city, profile.stateCode].filter(Boolean).join(', ') : ''} item={org[2]}
                  action={<TextButton label={t('profile.edit')} onClick={() => setDialog({ kind: 'edit' })} />} needed={!(profile?.addressLine1 && profile?.city)} />
                {requirements.map((r, i) => (
                  <Row key={r.key} name={r.label}
                    value={r.required ? t('profile.required') : t('profile.optional')}
                    item={org[3 + i]}
                    action={approved ? null : <IconAction label={t('profile.doc_upload')} onClick={() => setDialog({ kind: 'org-doc', requirement: r })} />}
                    needed={admin.missingDocuments.includes(r.key)} />
                ))}
              </Table>
              {admin.membershipStatus === 'ACTIVE' && <JoinRequests orgId={admin.orgId} onChanged={changed} />}
            </Section>
          )}

          {!admin && statuses.length > 0 && (
            <Section title={t('profile.section_company')}>
              <p className="ds-section-note">{t('profile.member_note')}</p>
              {statuses.map((s) => (
                <p key={s.orgId} className="ds-section-note"><strong>{s.orgName ?? '—'}</strong> · {stateMessage(s, t)}</p>
              ))}
            </Section>
          )}

          {statuses.length === 0 && (
            <Section title={t('profile.section_company')}>
              <p className="ds-section-note">{t('profile.no_org')}</p>
              <Onboarding embedded onGranted={() => void changed()} onLogout={onLogout} />
            </Section>
          )}
        </>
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

function Table({ children }: { children: ReactNode }) {
  const { t } = useT();
  return (
    <div className="ds-table-wrap">
      <table className="ds-table">
        <thead>
          <tr>
            <th scope="col" className="ds-col-name">{t('profile.col_item')}</th>
            <th scope="col" className="ds-col-value">{t('profile.col_value')}</th>
            <th scope="col" className="ds-col-status">{t('profile.col_status')}</th>
            <th scope="col" className="ds-col-action"><span className="ds-sr">{t('profile.col_action')}</span></th>
          </tr>
        </thead>
        <tbody>{children}</tbody>
      </table>
    </div>
  );
}

function Row({ name, value, item, action, needed }: {
  name: string; value: string; item: Item | undefined; action: ReactNode; needed: boolean;
}) {
  return (
    <tr>
      <th scope="row" className="ds-col-name">{name}</th>
      <td className="ds-col-value">{value || '—'}</td>
      <td className="ds-col-status">{item && <StatusMark tone={item.tone} label={item.label} />}</td>
      <td className="ds-col-action">
        <span className={`ds-row-actions${needed ? ' is-needed' : ''}`}>{action}</span>
      </td>
    </tr>
  );
}

function TextButton({ label, onClick }: { label: string; onClick: () => void }) {
  return <button type="button" className="ds-link" onClick={onClick}>{label}</button>;
}

function UploadButton({ label, onClick }: { label: string; onClick: () => void }) {
  return <button type="button" className="ds-btn" onClick={onClick}>{label}</button>;
}

function IconAction({ label, onClick }: { label: string; onClick: () => void }) {
  return (
    <button type="button" className="ds-icon-btn" onClick={onClick} aria-label={label} title={label}>
      <UploadGlyph />
    </button>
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
                  <td className="ds-col-status"><StatusMark tone="review" label={t('profile.status.review')} /></td>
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
