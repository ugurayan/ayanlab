import { useCallback, useEffect, useState, type FormEvent } from 'react';
import { APP_ID } from './auth';
import { useT } from './i18n/locale';
import {
  FoundOrg, JoinRequest, OrgStatus, Requirement, onboardingApi, uploadOrganizationDocument,
} from './platform';

/**
 * Shown to a signed-in user who has no work access yet. Lets them create an organisation or request to join one,
 * upload the required documents, and (for organisation admins) answer join requests and submit for review.
 * Polls its status so the screen opens by itself once the platform approves them.
 */
export function Onboarding({ onGranted, onLogout, embedded = false }: { onGranted: () => void; onLogout: () => void; embedded?: boolean }) {
  const { t } = useT();
  const [statuses, setStatuses] = useState<OrgStatus[] | null>(null);
  const [requirements, setRequirements] = useState<Requirement[]>([]);
  const [error, setError] = useState<string | null>(null);

  const load = useCallback(async () => {
    try {
      const [s, r] = await Promise.all([onboardingApi.me(), onboardingApi.requirements()]);
      setStatuses(s);
      setRequirements(r);
      setError(null);
      if (s.some((x) => x.accessAllowed)) onGranted();
    } catch (e) {
      setError(e instanceof Error ? e.message : t('common.unexpected_error'));
    }
  }, [onGranted, t]);

  useEffect(() => {
    void load();
    const id = window.setInterval(() => void load(), 20000);
    return () => window.clearInterval(id);
  }, [load]);

  return (
    <div className="onb-wrap">
      {!embedded && (
        <header className="onb-head">
          <div className="login-brand">{t('app.name')}</div>
          <button type="button" className="logout-btn" onClick={onLogout}>{t('nav.logout')}</button>
        </header>
      )}
      {error && <div className="login-error" role="alert">{error}</div>}
      {!statuses && !error && <p className="login-sub">{t('login.loading_permissions')}</p>}
      {statuses && statuses.length === 0 && (
        <StartPanel onChanged={load} />
      )}
      {statuses && statuses.map((s) => (
        <OrgPanel key={s.orgId} status={s} requirements={requirements} onChanged={load} />
      ))}
    </div>
  );
}

function StartPanel({ onChanged }: { onChanged: () => Promise<void> }) {
  const { t } = useT();
  const [name, setName] = useState('');
  const [code, setCode] = useState('');
  const [description, setDescription] = useState('');
  const [query, setQuery] = useState('');
  const [found, setFound] = useState<FoundOrg[] | null>(null);
  const [message, setMessage] = useState('');
  const [busy, setBusy] = useState(false);
  const [err, setErr] = useState<string | null>(null);
  const [info, setInfo] = useState<string | null>(null);

  const run = async (action: () => Promise<void>) => {
    setBusy(true);
    setErr(null);
    try { await action(); } catch (e) { setErr(e instanceof Error ? e.message : t('common.unexpected_error')); }
    finally { setBusy(false); }
  };

  const create = (e: FormEvent) => {
    e.preventDefault();
    void run(async () => {
      await onboardingApi.createOrganization({ name: name.trim(), code: code.trim() || undefined, description: description.trim() || undefined, appId: APP_ID });
      setInfo(t('onboarding.created'));
      await onChanged();
    });
  };

  const search = (e: FormEvent) => {
    e.preventDefault();
    void run(async () => { setFound(await onboardingApi.search(query.trim())); });
  };

  const join = (org: FoundOrg) => run(async () => {
    await onboardingApi.requestJoin(org.id, { appId: APP_ID, message: message.trim() || undefined });
    setInfo(t('onboarding.join_sent'));
    await onChanged();
  });

  return (
    <section className="onb-card">
      <h2>{t('onboarding.start_title')}</h2>
      <p className="login-sub">{t('onboarding.start_sub')}</p>
      {err && <div className="login-error" role="alert">{err}</div>}
      {info && <p className="login-info" role="status">{info}</p>}

      <form className="onb-form" onSubmit={create}>
        <h3>{t('onboarding.create_title')}</h3>
        <label>{t('onboarding.org_name')}<input required value={name} onChange={(e) => setName(e.target.value)} /></label>
        <label>{t('onboarding.org_code')}<input value={code} onChange={(e) => setCode(e.target.value)} placeholder={t('onboarding.org_code_hint')} /></label>
        <label>{t('onboarding.org_description')}<input value={description} onChange={(e) => setDescription(e.target.value)} /></label>
        <button type="submit" className="primary" disabled={busy || !name.trim()}>{t('onboarding.create_submit')}</button>
      </form>

      <form className="onb-form" onSubmit={search}>
        <h3>{t('onboarding.find_title')}</h3>
        <label>{t('onboarding.find_label')}<input value={query} onChange={(e) => setQuery(e.target.value)} /></label>
        <button type="submit" disabled={busy || !query.trim()}>{t('onboarding.find_submit')}</button>
      </form>
      {found && (
        <ul className="onb-list">
          {found.length === 0 && <li className="login-sub">{t('onboarding.find_none')}</li>}
          {found.map((o) => (
            <li key={o.id}>
              <span>{o.name} <small>{o.code}</small></span>
              <button type="button" disabled={busy} onClick={() => void join(o)}>{t('onboarding.request_join')}</button>
            </li>
          ))}
          <li>
            <label>{t('onboarding.join_message')}<input value={message} onChange={(e) => setMessage(e.target.value)} /></label>
          </li>
        </ul>
      )}
    </section>
  );
}

function OrgPanel({ status, requirements, onChanged }: { status: OrgStatus; requirements: Requirement[]; onChanged: () => Promise<void> }) {
  const { t } = useT();
  const [err, setErr] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);
  const [pending, setPending] = useState<JoinRequest[]>([]);
  const isAdmin = status.role === 'ORGANIZATION_ADMIN' && status.membershipStatus === 'ACTIVE';

  const run = async (action: () => Promise<void>) => {
    setBusy(true);
    setErr(null);
    try { await action(); await onChanged(); } catch (e) { setErr(e instanceof Error ? e.message : t('common.unexpected_error')); }
    finally { setBusy(false); }
  };

  useEffect(() => {
    if (!isAdmin) return;
    onboardingApi.joinRequests(status.orgId).then(setPending).catch(() => setPending([]));
  }, [isAdmin, status.orgId]);

  const canSubmit = isAdmin && status.missingDocuments.length === 0
    && (status.verificationStatus === 'DRAFT' || status.verificationStatus === 'NEEDS_DOCUMENTS');

  return (
    <section className="onb-card">
      <h2>{status.orgName ?? t('onboarding.unnamed_org')} <small>{status.orgCode}</small></h2>
      <p className="login-info" role="status">{stateMessage(status, t)}</p>
      {err && <div className="login-error" role="alert">{err}</div>}

      {status.membershipStatus !== 'REJECTED' && (
        <div className="onb-docs">
          <h3>{t('onboarding.documents_title')}</h3>
          {requirements.map((r) => {
            const missing = status.missingDocuments.includes(r.key);
            return (
              <div className="onb-doc" key={r.key}>
                <div>
                  <strong>{r.label}</strong>
                  <small>{r.required ? t('onboarding.required') : t('onboarding.optional')}</small>
                </div>
                <span className={missing ? 'badge status-inactive' : 'badge status-active'}>
                  {missing ? t('onboarding.doc_missing') : t('onboarding.doc_uploaded')}
                </span>
                <input type="file" accept=".pdf,.png,.jpg,.jpeg" disabled={busy}
                  onChange={(e) => {
                    const file = e.target.files?.[0];
                    if (file) void run(async () => { await uploadOrganizationDocument(status.orgId, r.key, file, r.documentType); });
                    e.target.value = '';
                  }} />
              </div>
            );
          })}
        </div>
      )}

      {canSubmit && (
        <button type="button" className="primary" disabled={busy} onClick={() => void run(async () => { await onboardingApi.submit(status.orgId); })}>
          {t('onboarding.submit')}
        </button>
      )}

      {isAdmin && (
        <div className="onb-docs">
          <h3>{t('onboarding.join_requests_title')}</h3>
          {pending.length === 0 && <p className="login-sub">{t('onboarding.join_requests_none')}</p>}
          {pending.map((p) => (
            <div className="onb-doc" key={p.userId}>
              <div>
                <strong>{p.userId}</strong>
                {p.requestMessage && <small>{p.requestMessage}</small>}
              </div>
              <button type="button" className="primary" disabled={busy}
                onClick={() => void run(async () => { await onboardingApi.decideJoin(status.orgId, p.userId, true); setPending(pending.filter((x) => x.userId !== p.userId)); })}>
                {t('onboarding.accept')}
              </button>
              <button type="button" disabled={busy}
                onClick={() => void run(async () => { await onboardingApi.decideJoin(status.orgId, p.userId, false); setPending(pending.filter((x) => x.userId !== p.userId)); })}>
                {t('onboarding.decline')}
              </button>
            </div>
          ))}
        </div>
      )}
    </section>
  );
}

export function stateMessage(s: OrgStatus, t: (k: string) => string): string {
  if (s.accessAllowed) return t('onboarding.state_granted');
  if (s.membershipStatus === 'REQUESTED') return t('onboarding.state_requested');
  if (s.membershipStatus === 'REJECTED') return t('onboarding.state_rejected');
  if (s.membershipStatus === 'SUSPENDED') return t('onboarding.state_suspended');
  if (s.verificationStatus === 'NEEDS_DOCUMENTS') return t('onboarding.state_needs_docs');
  if (s.verificationStatus === 'SUBMITTED' || s.verificationStatus === 'IN_REVIEW') return t('onboarding.state_in_review');
  if (s.verificationStatus === 'REJECTED') return t('onboarding.state_org_rejected');
  return t('onboarding.state_draft');
}
