import { useState } from "react";
import { api } from "../api";
import { useData } from "../useData";
import type { Activity, ActivityRelation, Company, Contact, Member, Session } from "../types";
import { useT } from "../i18n/locale";
import { Button, ErrorBox, Field, Modal } from "./ui";

export const ACTIVITY_TYPES = ["TASK", "CALL", "MEETING", "VISIT", "EVENT", "OTHER"] as const;
export const REPEAT_RULES = ["NONE", "DAILY", "WEEKLY", "MONTHLY", "YEARLY"] as const;

interface Draft {
  kind: string;
  subject: string;
  notes: string;
  assigneeProfileIds: string[];
  scheduledStart: string; // yyyy-mm-dd, or yyyy-mm-ddThh:mm when showTimeOfDay
  showTimeOfDay: boolean;
  dueAt: string;
  repeatRule: string;
  relations: ActivityRelation[];
  createSeparatePerRelation: boolean;
  checklist: { text: string; done: boolean }[];
  publishToFeed: boolean;
  durationMinutes: string;
  status: string;
}

/** Converts a date or datetime-local input value to an ISO instant (local time), or null when empty. */
function toInstant(value: string, withTime: boolean): string | null {
  if (!value) return null;
  const date = new Date(withTime ? value : `${value}T00:00:00`);
  return Number.isNaN(date.getTime()) ? null : date.toISOString();
}

/** Teamgram-style "New activity" form: type, subject, details, assignees, schedule, relations and checklist. */
export function ActivityForm({ session, activity, onClose, onSaved }: {
  session: Session;
  activity?: Activity;
  onClose: () => void;
  onSaved: () => void;
}) {
  const { t } = useT();
  const members = useData<Member[]>("/crm/api/members", session, []);
  const companies = useData<Company[]>("/crm/api/companies", session, []);
  const contacts = useData<Contact[]>("/crm/api/contacts", session, []);
  const [draft, setDraft] = useState<Draft>(() => ({
    kind: activity?.kind ?? "TASK",
    subject: activity?.subject ?? "",
    notes: activity?.notes ?? "",
    assigneeProfileIds: activity?.assigneeProfileIds ?? [session.profileId],
    scheduledStart: activity?.scheduledStart ? activity.scheduledStart.slice(0, activity.showTimeOfDay ? 16 : 10) : new Date().toISOString().slice(0, 10),
    showTimeOfDay: activity?.showTimeOfDay ?? false,
    dueAt: activity?.dueAt ? activity.dueAt.slice(0, 10) : new Date().toISOString().slice(0, 10),
    repeatRule: activity?.repeatRule ?? "NONE",
    relations: activity?.relations ?? [],
    createSeparatePerRelation: false,
    checklist: activity?.checklist ?? [],
    publishToFeed: activity?.publishedToFeed ?? false,
    durationMinutes: activity?.durationMinutes ? String(activity.durationMinutes) : "",
    status: activity?.status ?? "OPEN",
  }));
  const [newItem, setNewItem] = useState("");
  const [showMore, setShowMore] = useState(false);
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const set = <K extends keyof Draft>(key: K, value: Draft[K]) => setDraft((d) => ({ ...d, [key]: value }));
  const toggleIn = <T,>(list: T[], item: T, same: (a: T, b: T) => boolean) =>
    list.some((x) => same(x, item)) ? list.filter((x) => !same(x, item)) : [...list, item];

  const isRelated = (type: string, id: string) => draft.relations.some((r) => r.relatedType === type && r.relatedId === id);

  async function save() {
    setError(null);
    if (!draft.subject.trim()) return setError(t("activityForm.subjectRequired"));
    if (draft.assigneeProfileIds.length === 0) return setError(t("activityForm.assigneeRequired"));
    setSaving(true);
    try {
      const body = {
        kind: draft.kind,
        subject: draft.subject.trim(),
        notes: draft.notes.trim() || null,
        status: draft.status,
        assigneeProfileIds: draft.assigneeProfileIds,
        scheduledStart: toInstant(draft.scheduledStart, draft.showTimeOfDay),
        showTimeOfDay: draft.showTimeOfDay,
        dueAt: toInstant(draft.dueAt, false),
        repeatRule: draft.repeatRule,
        durationMinutes: draft.durationMinutes ? Number(draft.durationMinutes) : null,
        relations: draft.relations,
        createSeparatePerRelation: draft.createSeparatePerRelation,
        checklist: draft.checklist,
        publishToFeed: draft.publishToFeed,
      };
      if (activity) {
        await api(`/crm/api/activities/${activity.id}`, { method: "PUT", json: body }, session);
      } else {
        await api(`/crm/api/activities`, { method: "POST", json: body }, session);
      }
      onSaved();
    } catch (e) {
      setError((e as Error).message);
    } finally {
      setSaving(false);
    }
  }

  const sectionTitle = (text: string) => <h4 className="activity-section">{text}</h4>;

  return (
    <Modal
      title={activity ? t("activityForm.editTitle") : t("activities.newTitle")}
      onClose={onClose}
      footer={<>
        <Button variant="ghost" onClick={onClose}>{t("common.cancel")}</Button>
        <Button onClick={save} disabled={saving}>{saving ? t("common.saving") : t("common.save")}</Button>
      </>}
    >
      <ErrorBox message={error} />

      <div className="form-grid">
        <Field label={t("field.type") + " *"}>
          <select value={draft.kind} onChange={(e) => set("kind", e.target.value)}>
            {ACTIVITY_TYPES.map((k) => <option key={k} value={k}>{t(`kind.${k}`)}</option>)}
          </select>
        </Field>
        <Field label={t("field.subject") + " *"}>
          <input value={draft.subject} onChange={(e) => set("subject", e.target.value)} />
        </Field>
        <Field label={t("activityForm.details")} full>
          <textarea rows={3} value={draft.notes} onChange={(e) => set("notes", e.target.value)} />
        </Field>
      </div>

      {sectionTitle(t("activityForm.assignedTo") + " *")}
      <div className="check-list">
        {members.data.length === 0 && <p className="muted small">{t("activityForm.noMembers")}</p>}
        {members.data.filter((m) => m.profileId).map((m) => (
          <label key={m.id} className="check-row">
            <input
              type="checkbox"
              checked={draft.assigneeProfileIds.includes(m.profileId!)}
              onChange={() => set("assigneeProfileIds", toggleIn(draft.assigneeProfileIds, m.profileId!, (a, b) => a === b))}
            />
            <span>{m.displayName}</span>
          </label>
        ))}
      </div>

      <div className="form-grid">
        <Field label={t("activityForm.scheduledStart")}>
          <input type={draft.showTimeOfDay ? "datetime-local" : "date"} value={draft.scheduledStart} onChange={(e) => set("scheduledStart", e.target.value)} />
        </Field>
        <label className="check-row align-end">
          <input type="checkbox" checked={draft.showTimeOfDay} onChange={(e) => set("showTimeOfDay", e.target.checked)} />
          <span>{t("activityForm.showTime")}</span>
        </label>
        <Field label={t("activityForm.dueDate")}>
          <input type="date" value={draft.dueAt} onChange={(e) => set("dueAt", e.target.value)} />
        </Field>
        <Field label={t("activityForm.repeat")}>
          <select value={draft.repeatRule} onChange={(e) => set("repeatRule", e.target.value)}>
            {REPEAT_RULES.map((r) => <option key={r} value={r}>{t(`repeat.${r}`)}</option>)}
          </select>
        </Field>
      </div>

      {sectionTitle(t("activityForm.primaryRelation"))}
      <div className="check-list">
        {companies.data.map((c) => (
          <label key={`c-${c.id}`} className="check-row">
            <input type="checkbox" checked={isRelated("COMPANY", c.id)} onChange={() => set("relations", toggleIn(draft.relations, { relatedType: "COMPANY", relatedId: c.id }, (a, b) => a.relatedType === b.relatedType && a.relatedId === b.relatedId))} />
            <span>{c.name}</span>
            <span className="badge badge-info">{t("activityForm.companyBadge")}</span>
          </label>
        ))}
        {contacts.data.map((c) => (
          <label key={`p-${c.id}`} className="check-row">
            <input type="checkbox" checked={isRelated("CONTACT", c.id)} onChange={() => set("relations", toggleIn(draft.relations, { relatedType: "CONTACT", relatedId: c.id }, (a, b) => a.relatedType === b.relatedType && a.relatedId === b.relatedId))} />
            <span>{`${c.firstName} ${c.lastName}`.trim()}</span>
            <span className="badge">{t("activityForm.contactBadge")}</span>
          </label>
        ))}
      </div>
      <label className="check-row">
        <input type="checkbox" checked={draft.createSeparatePerRelation} onChange={(e) => set("createSeparatePerRelation", e.target.checked)} />
        <span>{t("activityForm.separatePerRelation")}</span>
      </label>

      {!showMore ? (
        <Button variant="ghost" onClick={() => setShowMore(true)}>{t("activityForm.showMore")}</Button>
      ) : (
        <div className="form-grid">
          <Field label={t("field.duration")}>
            <input type="number" min={0} value={draft.durationMinutes} onChange={(e) => set("durationMinutes", e.target.value)} />
          </Field>
          <Field label={t("field.status")}>
            <select value={draft.status} onChange={(e) => set("status", e.target.value)}>
              <option value="OPEN">{t("status.OPEN")}</option>
              <option value="DONE">{t("status.DONE")}</option>
            </select>
          </Field>
        </div>
      )}

      {sectionTitle(t("activityForm.checklist"))}
      <ul className="list">
        {draft.checklist.map((item, i) => (
          <li key={i}>
            <label className="check-row">
              <input type="checkbox" checked={item.done} onChange={() => set("checklist", draft.checklist.map((x, j) => (j === i ? { ...x, done: !x.done } : x)))} />
              <span className={item.done ? "done" : ""}>{item.text}</span>
            </label>
            <Button variant="ghost" onClick={() => set("checklist", draft.checklist.filter((_, j) => j !== i))}>{t("common.remove")}</Button>
          </li>
        ))}
      </ul>
      <div className="inline-form">
        <input value={newItem} placeholder={t("activityForm.checklistPlaceholder")} onChange={(e) => setNewItem(e.target.value)}
          onKeyDown={(e) => {
            if (e.key === "Enter" && newItem.trim()) {
              e.preventDefault();
              set("checklist", [...draft.checklist, { text: newItem.trim(), done: false }]);
              setNewItem("");
            }
          }} />
        <Button variant="ghost" onClick={() => {
          if (!newItem.trim()) return;
          set("checklist", [...draft.checklist, { text: newItem.trim(), done: false }]);
          setNewItem("");
        }}>{t("activityForm.addItem")}</Button>
      </div>

      <label className="check-row">
        <input type="checkbox" checked={draft.publishToFeed} onChange={(e) => set("publishToFeed", e.target.checked)} />
        <span>{t("activityForm.publishToFeed")}</span>
      </label>
    </Modal>
  );
}
