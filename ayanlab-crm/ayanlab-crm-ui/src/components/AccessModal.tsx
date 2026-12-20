import { useEffect, useState } from "react";
import { api } from "../api";
import type { Department, Member, Session } from "../types";
import { Button, ErrorBox, Field, Modal } from "./ui";
import { useT } from "../i18n/locale";

/** Who can read or edit one record. Works for any record type the backend supports (company, post, attachment...). */
type Level = "READER" | "EDITOR";
type GranteeType = "USER" | "DEPARTMENT" | "ALL";
interface Row { type: GranteeType; id: string | null; name: string; level: Level }
interface GranteeView { type: GranteeType; id: string | null; name: string }
interface AccessView { ownerProfileId: string | null; ownerName: string | null; editors: GranteeView[]; readers: GranteeView[] }

export function AccessModal({ recordType, recordId, title, session, onClose }: {
  recordType: string;
  recordId: string;
  title: string;
  session: Session;
  onClose: () => void;
}) {
  const { t } = useT();
  const [rows, setRows] = useState<Row[]>([]);
  const [owner, setOwner] = useState<string>("");
  const [members, setMembers] = useState<Member[]>([]);
  const [departments, setDepartments] = useState<Department[]>([]);
  const [pick, setPick] = useState<string>("ALL");
  const [level, setLevel] = useState<Level>("READER");
  const [error, setError] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    let cancelled = false;
    const base = `/crm/api/records/${recordType}/${recordId}/access`;
    Promise.all([
      api<AccessView>(base, {}, session),
      api<Member[]>("/crm/api/members", {}, session),
      api<Department[]>("/crm/api/departments", {}, session),
    ])
      .then(([access, m, d]) => {
        if (cancelled) return;
        setOwner(access.ownerName ?? "");
        setMembers(m);
        setDepartments(d);
        setRows([
          ...access.editors.map((g) => ({ type: g.type, id: g.id, name: g.name, level: "EDITOR" as Level })),
          ...access.readers.map((g) => ({ type: g.type, id: g.id, name: g.name, level: "READER" as Level })),
        ]);
      })
      .catch((e: Error) => !cancelled && setError(e.message))
      .finally(() => !cancelled && setLoading(false));
    return () => {
      cancelled = true;
    };
  }, [recordType, recordId, session]);

  function addRow() {
    const [type, id] = pick === "ALL" ? ["ALL", null] : pick.split(":");
    if (rows.some((r) => r.type === type && r.id === id)) return;
    const name =
      type === "ALL"
        ? t("access.everyone")
        : type === "DEPARTMENT"
          ? departments.find((d) => d.id === id)?.name ?? ""
          : members.find((m) => m.id === id)?.displayName ?? "";
    setRows([...rows, { type: type as GranteeType, id, name, level }]);
  }

  async function save() {
    setBusy(true);
    setError(null);
    try {
      const toRef = (r: Row) => ({ type: r.type, id: r.id });
      await api(`/crm/api/records/${recordType}/${recordId}/access`, {
        method: "PUT",
        json: {
          editors: rows.filter((r) => r.level === "EDITOR").map(toRef),
          readers: rows.filter((r) => r.level === "READER").map(toRef),
        },
      }, session);
      onClose();
    } catch (e) {
      setError((e as Error).message);
    } finally {
      setBusy(false);
    }
  }

  return (
    <Modal
      title={`${title} · ${t("access.title")}`}
      onClose={onClose}
      footer={
        <>
          <Button variant="ghost" onClick={onClose}>{t("common.cancel")}</Button>
          <Button onClick={save} disabled={busy || loading}>{t("common.save")}</Button>
        </>
      }
    >
      <ErrorBox message={error} />
      <p className="muted small">{t("access.owner")}: {owner || "—"}</p>
      <table className="table">
        <thead>
          <tr><th>{t("access.who")}</th><th>{t("access.level")}</th><th /></tr>
        </thead>
        <tbody>
          {rows.length === 0 && (
            <tr><td colSpan={3} className="muted">{t("access.none")}</td></tr>
          )}
          {rows.map((r) => (
            <tr key={`${r.type}:${r.id}`}>
              <td>{r.type === "ALL" ? t("access.everyone") : r.type === "DEPARTMENT" ? `${t("access.department")}: ${r.name}` : r.name}</td>
              <td>
                <select
                  value={r.level}
                  onChange={(e) => setRows(rows.map((x) => (x === r ? { ...x, level: e.target.value as Level } : x)))}
                >
                  <option value="READER">{t("access.reader")}</option>
                  <option value="EDITOR">{t("access.editor")}</option>
                </select>
              </td>
              <td className="right">
                <Button variant="ghost" onClick={() => setRows(rows.filter((x) => x !== r))}>{t("common.remove")}</Button>
              </td>
            </tr>
          ))}
        </tbody>
      </table>
      <div className="actions-right" style={{ marginTop: 12 }}>
        <Field label={t("access.who")}>
          <select value={pick} onChange={(e) => setPick(e.target.value)}>
            <option value="ALL">{t("access.everyone")}</option>
            {departments.map((d) => <option key={d.id} value={`DEPARTMENT:${d.id}`}>{`${t("access.department")}: ${d.name}`}</option>)}
            {members.map((m) => <option key={m.id} value={`USER:${m.id}`}>{m.displayName}</option>)}
          </select>
        </Field>
        <Field label={t("access.level")}>
          <select value={level} onChange={(e) => setLevel(e.target.value as Level)}>
            <option value="READER">{t("access.reader")}</option>
            <option value="EDITOR">{t("access.editor")}</option>
          </select>
        </Field>
        <Button variant="ghost" onClick={addRow}>{t("common.add")}</Button>
      </div>
    </Modal>
  );
}
