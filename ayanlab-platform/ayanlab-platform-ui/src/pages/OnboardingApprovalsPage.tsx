import { useCallback, useEffect, useState } from "react";
import { apiRequest } from "../api/client";
import { useAuth } from "../auth/AuthContext";
import { canAccess } from "../auth/permissions";
import { useI18n } from "../i18n/Preferences";

const ORG_MANAGE = "core:organizations:manage";
const QUEUE_STATUSES = ["SUBMITTED", "IN_REVIEW", "NEEDS_DOCUMENTS", "APPROVED", "REJECTED"] as const;

type QueueItem = { orgId: string; orgName: string | null; orgCode: string | null; status: string; updatedAt: string | null };
type DocumentRow = { fileId: string; requirement: string; originalFileName: string; status: string; approved: boolean | null; reviewNote: string | null };
type EventRow = { fromStatus: string | null; toStatus: string; note: string | null; createdAt: string | null };
type Detail = {
  organization: { id: string; name: string; code: string; description: string | null };
  verification: { status: string; decisionNote: string | null } | null;
  events: EventRow[];
  documents: DocumentRow[];
  unapprovedRequiredDocuments: string[];
};

/** Platform approval queue: organisations and their documents, with the decisions an application admin can take. */
export function OnboardingApprovalsPage() {
  const { me } = useAuth();
  const { t } = useI18n();
  const [status, setStatus] = useState<string>("SUBMITTED");
  const [queue, setQueue] = useState<QueueItem[]>([]);
  const [selected, setSelected] = useState<string | null>(null);
  const [detail, setDetail] = useState<Detail | null>(null);
  const [note, setNote] = useState("");
  const [error, setError] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);

  const loadQueue = useCallback(async () => {
    try {
      const res = await apiRequest<QueueItem[]>(`/core/api/admin/onboarding/organizations?status=${status}`);
      setQueue(res.data ?? []);
      setError(null);
    } catch (e) {
      setError(e instanceof Error ? e.message : String(e));
    }
  }, [status]);

  const loadDetail = useCallback(async (orgId: string) => {
    try {
      const res = await apiRequest<Detail>(`/core/api/admin/onboarding/organizations/${orgId}`);
      setDetail(res.data ?? null);
      setError(null);
    } catch (e) {
      setError(e instanceof Error ? e.message : String(e));
    }
  }, []);

  useEffect(() => { void loadQueue(); }, [loadQueue]);
  useEffect(() => { if (selected) void loadDetail(selected); else setDetail(null); }, [selected, loadDetail]);

  if (!canAccess(me, ORG_MANAGE)) {
    return <section className="page"><p className="muted">{t("onboarding.no_access")}</p></section>;
  }

  const act = async (action: () => Promise<unknown>) => {
    setBusy(true);
    setError(null);
    try {
      await action();
      setNote("");
      await loadQueue();
      if (selected) await loadDetail(selected);
    } catch (e) {
      setError(e instanceof Error ? e.message : String(e));
    } finally {
      setBusy(false);
    }
  };

  const decide = (decision: "APPROVE" | "REJECT" | "REQUEST_DOCUMENTS") => {
    if (!selected) return;
    void act(() => apiRequest(`/core/api/admin/onboarding/organizations/${selected}/decision`, {
      method: "POST", body: { decision, note: note.trim() || null },
    }));
  };

  const reviewDocument = (fileId: string, approve: boolean) => {
    const reason = note.trim();
    if (!approve && !reason) {
      setError(t("onboarding.reason_required"));
      return;
    }
    void act(() => apiRequest(`/core/api/admin/onboarding/documents/${fileId}/review`, {
      method: "POST", body: { approve, reason: approve ? null : reason },
    }));
  };

  const v = detail?.verification?.status;
  const canStartReview = v === "SUBMITTED";
  const canDecide = v === "IN_REVIEW";

  return (
    <section className="page onboarding-approvals">
      <header className="page-head">
        <div>
          <p className="eyebrow">{t("onboarding.eyebrow")}</p>
          <h1>{t("onboarding.approvals_title")}</h1>
          <p className="muted">{t("onboarding.approvals_subtitle")}</p>
        </div>
        <label>
          {t("onboarding.status_filter")}{" "}
          <select value={status} onChange={(e) => { setStatus(e.target.value); setSelected(null); }}>
            {QUEUE_STATUSES.map((s) => <option key={s} value={s}>{s}</option>)}
          </select>
        </label>
      </header>

      {error && <div className="error" role="alert">{error}</div>}

      <div className="onboarding-approvals-grid">
        <ul className="queue-list" aria-label={t("onboarding.queue")}>
          {queue.length === 0 && <li className="muted">{t("onboarding.queue_empty")}</li>}
          {queue.map((q) => (
            <li key={q.orgId}>
              <button type="button" className={selected === q.orgId ? "is-active" : ""} onClick={() => setSelected(q.orgId)}>
                <strong>{q.orgName ?? q.orgId}</strong>
                <small>{q.orgCode} · {q.status}</small>
              </button>
            </li>
          ))}
        </ul>

        {detail && (
          <article className="approval-detail">
            <h2>{detail.organization.name} <small>{detail.organization.code}</small></h2>
            <p className="muted">{detail.organization.description ?? ""}</p>
            <p>{t("onboarding.current_status")}: <strong>{v ?? "—"}</strong></p>
            {detail.verification?.decisionNote && <p className="muted">{t("onboarding.last_note")}: {detail.verification.decisionNote}</p>}

            <div className="approval-actions">
              {canStartReview && (
                <button type="button" className="primary" disabled={busy} onClick={() => void act(() => apiRequest(`/core/api/admin/onboarding/organizations/${detail.organization.id}/start-review`, { method: "POST" }))}>
                  {t("onboarding.start_review")}
                </button>
              )}
              {canDecide && (
                <>
                  <button type="button" className="primary" disabled={busy || detail.unapprovedRequiredDocuments.length > 0}
                    title={detail.unapprovedRequiredDocuments.join(", ")} onClick={() => decide("APPROVE")}>
                    {t("onboarding.approve")}
                  </button>
                  <button type="button" disabled={busy} onClick={() => decide("REQUEST_DOCUMENTS")}>{t("onboarding.request_documents")}</button>
                  <button type="button" disabled={busy} onClick={() => decide("REJECT")}>{t("onboarding.reject")}</button>
                </>
              )}
            </div>
            {canDecide && detail.unapprovedRequiredDocuments.length > 0 && (
              <p className="muted">{t("onboarding.approve_blocked")}: {detail.unapprovedRequiredDocuments.join(", ")}</p>
            )}

            <label className="approval-note">
              {t("onboarding.note")}
              <input value={note} onChange={(e) => setNote(e.target.value)} />
            </label>

            <h3>{t("onboarding.documents")}</h3>
            <table>
              <thead><tr><th>{t("onboarding.doc_requirement")}</th><th>{t("onboarding.doc_file")}</th><th>{t("onboarding.doc_state")}</th><th /></tr></thead>
              <tbody>
                {detail.documents.length === 0 && <tr><td colSpan={4} className="muted">{t("onboarding.no_documents")}</td></tr>}
                {detail.documents.map((d) => (
                  <tr key={d.fileId}>
                    <td>{d.requirement}</td>
                    <td>{d.originalFileName}</td>
                    <td>{d.approved === true ? t("onboarding.approved") : d.approved === false && d.reviewNote ? `${t("onboarding.rejected")}: ${d.reviewNote}` : t("onboarding.pending_review")}</td>
                    <td className="row-actions">
                      <button type="button" disabled={busy || d.approved === true} onClick={() => reviewDocument(d.fileId, true)}>{t("onboarding.approve_doc")}</button>
                      <button type="button" disabled={busy} onClick={() => reviewDocument(d.fileId, false)}>{t("onboarding.reject_doc")}</button>
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>

            <h3>{t("onboarding.history")}</h3>
            <ol className="approval-events">
              {detail.events.map((e, i) => (
                <li key={i}>{e.fromStatus ?? "—"} → {e.toStatus}{e.note ? ` — ${e.note}` : ""}</li>
              ))}
            </ol>
          </article>
        )}
      </div>
    </section>
  );
}
