import { useMemo, useState } from "react";
import { api, dateTime } from "../api";
import { useData } from "../useData";
import type { ChecklistItem, PersonalNote, Session } from "../types";
import { Button, Empty, ErrorBox, Modal, PageHeader } from "../components/ui";
import { Icon } from "../components/Icon";
import { useT } from "../i18n/locale";

/** Colours the backend accepts for a note. */
const COLORS = ["default", "red", "orange", "yellow", "green", "teal", "blue", "purple", "pink", "gray"];

/** Editor state. Text notes and checklist notes share the same draft; the mode decides what is saved. */
interface Draft {
  title: string;
  body: string;
  color: string;
  labels: string;
  remindAt: string;
  checklist: ChecklistItem[];
  checklistMode: boolean;
}

function toDraft(n?: PersonalNote): Draft {
  return {
    title: n?.title ?? "",
    body: n?.body ?? "",
    color: n?.color ?? "default",
    labels: n?.labels.join(", ") ?? "",
    remindAt: toLocalInput(n?.remindAt),
    checklist: n?.checklist ?? [],
    checklistMode: (n?.checklist.length ?? 0) > 0,
  };
}

/** ISO time to the value a datetime-local input expects (local time). */
function toLocalInput(iso?: string): string {
  if (!iso) return "";
  const d = new Date(iso);
  const pad = (x: number) => String(x).padStart(2, "0");
  return `${d.getFullYear()}-${pad(d.getMonth() + 1)}-${pad(d.getDate())}T${pad(d.getHours())}:${pad(d.getMinutes())}`;
}

/** Request body for create and update. Archive and pin keep their current value unless given. */
function payload(d: Draft, current?: PersonalNote) {
  return {
    title: d.title.trim() || null,
    body: d.checklistMode ? null : d.body.trim() || null,
    color: d.color,
    archived: current?.archived ?? false,
    pinned: current?.pinned ?? false,
    remindAt: d.remindAt ? new Date(d.remindAt).toISOString() : null,
    labels: d.labels.split(",").map((s) => s.trim()).filter(Boolean),
    checklist: d.checklistMode ? d.checklist.filter((i) => i.text.trim()) : [],
  };
}

function inView(n: PersonalNote, view: string): boolean {
  if (view === "archive") return n.archived;
  if (n.archived) return false;
  if (view === "reminders") return !!n.remindAt;
  if (view.startsWith("label:")) return n.labels.includes(view.slice("label:".length));
  return true;
}

function matches(n: PersonalNote, q: string): boolean {
  const hay = [n.title, n.body, ...n.labels, ...n.checklist.map((i) => i.text)].filter(Boolean).join(" ").toLowerCase();
  return hay.includes(q);
}

/** Personal notes board. Only the signed-in member sees their own notes. */
export function Notes({ session }: { session: Session }) {
  const { t } = useT();
  const notes = useData<PersonalNote[]>("/crm/api/personal-notes?folder=all", session, []);
  const [view, setView] = useState("notes");
  const [query, setQuery] = useState("");
  const [composing, setComposing] = useState(false);
  const [draft, setDraft] = useState<Draft>(toDraft());
  const [editing, setEditing] = useState<PersonalNote | null>(null);
  const [editDraft, setEditDraft] = useState<Draft>(toDraft());
  const [error, setError] = useState<string | null>(null);
  const [saving, setSaving] = useState(false);

  const all = notes.data;
  const labels = useMemo(() => [...new Set(all.flatMap((n) => n.labels))].sort((a, b) => a.localeCompare(b)), [all]);
  const visible = useMemo(() => {
    const q = query.trim().toLowerCase();
    return all.filter((n) => inView(n, view) && (!q || matches(n, q)));
  }, [all, view, query]);

  async function run(fn: () => Promise<unknown>) {
    setError(null);
    setSaving(true);
    try {
      await fn();
      notes.reload();
      return true;
    } catch (e) {
      setError((e as Error).message);
      return false;
    } finally {
      setSaving(false);
    }
  }

  async function createNote() {
    const ok = await run(() => api("/crm/api/personal-notes", { method: "POST", json: payload(draft) }, session));
    if (ok) {
      setDraft(toDraft());
      setComposing(false);
    }
  }

  async function saveEdit() {
    if (!editing) return;
    const ok = await run(() => api(`/crm/api/personal-notes/${editing.id}`, { method: "PUT", json: payload(editDraft, editing) }, session));
    if (ok) setEditing(null);
  }

  async function deleteNote(n: PersonalNote) {
    if (!window.confirm(t("notes.confirmDelete"))) return;
    const ok = await run(() => api(`/crm/api/personal-notes/${n.id}`, { method: "DELETE" }, session));
    if (ok) setEditing(null);
  }

  // Quick changes from the card (pin, archive, tick an item) send the whole note back unchanged except that field.
  function patch(n: PersonalNote, change: Partial<PersonalNote>) {
    const next = { ...n, ...change };
    return run(() => api(`/crm/api/personal-notes/${n.id}`, {
      method: "PUT",
      json: {
        title: next.title ?? null,
        body: next.body ?? null,
        color: next.color,
        archived: next.archived,
        pinned: next.pinned,
        remindAt: next.remindAt ?? null,
        labels: next.labels,
        checklist: next.checklist,
      },
    }, session));
  }

  function openEdit(n: PersonalNote) {
    setEditing(n);
    setEditDraft(toDraft(n));
    setError(null);
  }

  const emptyText = view === "archive" ? t("notes.emptyArchive") : view === "reminders" ? t("notes.emptyReminders") : t("notes.empty");

  return (
    <>
      <PageHeader title={t("notes.title")} subtitle={t("notes.subtitle")} />
      <ErrorBox message={error ?? notes.error} />

      <div className="notes-layout">
        <aside className="notes-side" aria-label={t("notes.title")}>
          <button className={`notes-side-btn${view === "notes" ? " on" : ""}`} onClick={() => setView("notes")}>
            <Icon name="notes" /><span>{t("notes.viewAll")}</span>
          </button>
          <button className={`notes-side-btn${view === "reminders" ? " on" : ""}`} onClick={() => setView("reminders")}>
            <Icon name="reminders" /><span>{t("notes.viewReminders")}</span>
          </button>
          <button className={`notes-side-btn${view === "archive" ? " on" : ""}`} onClick={() => setView("archive")}>
            <Icon name="archive" /><span>{t("notes.viewArchive")}</span>
          </button>
          {labels.length > 0 && <div className="notes-side-label">{t("notes.labels")}</div>}
          {labels.map((l) => (
            <button key={l} className={`notes-side-btn${view === `label:${l}` ? " on" : ""}`} onClick={() => setView(`label:${l}`)}>
              <Icon name="label" /><span>{l}</span>
            </button>
          ))}
        </aside>

        <div className="notes-main">
          <div className="notes-search-row">
            <input type="search" className="notes-search" placeholder={t("notes.search")} aria-label={t("notes.search")}
              value={query} onChange={(e) => setQuery(e.target.value)} />
          </div>

          {view === "notes" && (
            <div className="note-take">
              {composing ? (
                <div className="note-composer">
                  <NoteEditor value={draft} onChange={setDraft} />
                  <div className="note-composer-actions">
                    <Button variant="ghost" onClick={() => { setComposing(false); setDraft(toDraft()); setError(null); }}>{t("common.cancel")}</Button>
                    <Button onClick={createNote} disabled={saving}>{t("notes.save")}</Button>
                  </div>
                </div>
              ) : (
                <button className="note-take-btn" onClick={() => setComposing(true)}>{t("notes.take")}</button>
              )}
            </div>
          )}

          {visible.length === 0 && !notes.loading ? <Empty text={emptyText} /> : (
            <div className="notes-board">
              {visible.map((n) => (
                <NoteCard key={n.id} note={n} onOpen={openEdit} onPatch={patch} />
              ))}
            </div>
          )}
        </div>
      </div>

      {editing && (
        <Modal
          title={t("notes.edit")}
          onClose={() => setEditing(null)}
          footer={<>
            <Button variant="ghost" onClick={() => deleteNote(editing)} disabled={saving}>
              <Icon name="trash" size={16} /> {t("notes.delete")}
            </Button>
            <Button onClick={saveEdit} disabled={saving}>{t("notes.save")}</Button>
          </>}
        >
          <NoteEditor value={editDraft} onChange={setEditDraft} />
        </Modal>
      )}
    </>
  );
}

function NoteEditor({ value, onChange }: { value: Draft; onChange: (d: Draft) => void }) {
  const { t } = useT();
  const set = (patch: Partial<Draft>) => onChange({ ...value, ...patch });

  return (
    <div className="note-editor">
      <input className="note-title-input" placeholder={t("notes.titlePh")} aria-label={t("notes.titlePh")}
        value={value.title} onChange={(e) => set({ title: e.target.value })} />

      {value.checklistMode ? (
        <ul className="note-items-edit">
          {value.checklist.map((item, i) => (
            <li key={i}>
              <input type="checkbox" checked={item.done} aria-label={t("notes.itemDone")}
                onChange={() => set({ checklist: value.checklist.map((x, j) => (j === i ? { ...x, done: !x.done } : x)) })} />
              <input className="note-item-text" value={item.text} aria-label={t("notes.itemPh")}
                onChange={(e) => set({ checklist: value.checklist.map((x, j) => (j === i ? { ...x, text: e.target.value } : x)) })} />
              <button className="icon-btn" aria-label={t("notes.removeItem")} title={t("notes.removeItem")}
                onClick={() => set({ checklist: value.checklist.filter((_, j) => j !== i) })}>
                <Icon name="close" size={14} />
              </button>
            </li>
          ))}
          <li className="note-item-add">
            <Icon name="plus" size={14} />
            <input placeholder={t("notes.addItem")} aria-label={t("notes.addItem")}
              onKeyDown={(e) => {
                const text = e.currentTarget.value.trim();
                if (e.key === "Enter" && text) {
                  e.preventDefault();
                  set({ checklist: [...value.checklist, { text, done: false }] });
                  e.currentTarget.value = "";
                }
              }} />
          </li>
        </ul>
      ) : (
        <textarea className="note-body-input" rows={3} placeholder={t("notes.textPh")} aria-label={t("notes.textPh")}
          value={value.body} onChange={(e) => set({ body: e.target.value })} />
      )}

      <div className="note-editor-tools">
        <button className={`icon-btn${value.checklistMode ? " on" : ""}`} aria-pressed={value.checklistMode}
          title={value.checklistMode ? t("notes.textMode") : t("notes.checklistMode")}
          aria-label={value.checklistMode ? t("notes.textMode") : t("notes.checklistMode")}
          onClick={() => set({ checklistMode: !value.checklistMode })}>
          <Icon name="check" size={16} />
        </button>
        <label className="note-remind" title={t("notes.remind")}>
          <Icon name="clock" size={15} />
          <input type="datetime-local" value={value.remindAt} aria-label={t("notes.remind")}
            onChange={(e) => set({ remindAt: e.target.value })} />
        </label>
        <input className="note-labels-input" placeholder={t("notes.labelsField")} aria-label={t("notes.labelsField")}
          value={value.labels} onChange={(e) => set({ labels: e.target.value })} />
        <span className="note-swatches" role="radiogroup" aria-label={t("notes.colorLabel")}>
          {COLORS.map((c) => (
            <button key={c} type="button" role="radio" aria-checked={value.color === c}
              className={`note-swatch note-c-${c}${value.color === c ? " on" : ""}`}
              title={t(`noteColor.${c}`)} aria-label={t(`noteColor.${c}`)}
              onClick={() => set({ color: c })} />
          ))}
        </span>
      </div>
    </div>
  );
}

function NoteCard({ note, onOpen, onPatch }: {
  note: PersonalNote;
  onOpen: (n: PersonalNote) => void;
  onPatch: (n: PersonalNote, change: Partial<PersonalNote>) => Promise<unknown>;
}) {
  const { t } = useT();
  const hasChips = !!note.remindAt || note.labels.length > 0;

  return (
    <article className={`note-card note-c-${note.color}${note.pinned ? " pinned" : ""}`}>
      <div className="note-card-body" role="button" tabIndex={0} onClick={() => onOpen(note)}
        onKeyDown={(e) => { if (e.key === "Enter") onOpen(note); }}>
        {note.title && <h3 className="note-card-title">{note.title}</h3>}
        {note.body && <p className="note-card-text">{note.body}</p>}
        {note.checklist.length > 0 && (
          <ul className="note-card-items">
            {note.checklist.map((item, i) => (
              <li key={i} className={item.done ? "done" : undefined}>
                <label onClick={(e) => e.stopPropagation()} onKeyDown={(e) => e.stopPropagation()}>
                  <input type="checkbox" checked={item.done} aria-label={item.text}
                    onChange={() => onPatch(note, { checklist: note.checklist.map((x, j) => (j === i ? { ...x, done: !x.done } : x)) })} />
                  <span>{item.text}</span>
                </label>
              </li>
            ))}
          </ul>
        )}
        {hasChips && (
          <div className="note-chips">
            {note.remindAt && <span className="note-chip"><Icon name="clock" size={12} /> {dateTime(note.remindAt)}</span>}
            {note.labels.map((l) => <span key={l} className="note-chip">{l}</span>)}
          </div>
        )}
      </div>
      <div className="note-card-actions">
        <button className={`icon-btn${note.pinned ? " on" : ""}`} aria-pressed={note.pinned}
          title={note.pinned ? t("notes.unpin") : t("notes.pin")} aria-label={note.pinned ? t("notes.unpin") : t("notes.pin")}
          onClick={() => onPatch(note, { pinned: !note.pinned })}>
          <Icon name="pin" size={16} />
        </button>
        <button className="icon-btn" title={note.archived ? t("notes.unarchive") : t("notes.archiveAction")}
          aria-label={note.archived ? t("notes.unarchive") : t("notes.archiveAction")}
          onClick={() => onPatch(note, { archived: !note.archived })}>
          <Icon name={note.archived ? "restore" : "archive"} size={16} />
        </button>
      </div>
    </article>
  );
}
