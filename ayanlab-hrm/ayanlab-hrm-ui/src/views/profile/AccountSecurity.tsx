import React, { useState } from "react";
import { http } from "../../api/client";
import { getToken } from "../../state/authStorage";
import { useAuth } from "../../state/auth";
import { useTranslations } from "../../state/i18n";
import { Button } from "../../ui/components/Button";
import { Card, CardContent, CardHeader, CardTitle } from "../../ui/components/Card";
import { Input } from "../../ui/components/Input";
import { TEXTS } from "./i18n";

export function AccountSecurity({
  title,
  description,
  children
}: {
  title: string;
  description: string;
  children?: React.ReactNode;
}) {
  const copy = useTranslations(TEXTS);
  const { user } = useAuth();
  const [oldPassword, setOldPassword] = useState("");
  const [newPassword, setNewPassword] = useState("");
  const [confirm, setConfirm] = useState("");
  const [message, setMessage] = useState<string | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);
  const [deleteText, setDeleteText] = useState("");
  const [deleteNote, setDeleteNote] = useState<string | null>(null);

  const changePassword = async () => {
    setMessage(null);
    setError(null);
    if (!user?.id) {
      setError(copy.password.noUserId);
      return;
    }
    if (newPassword.length < 8) {
      setError(copy.password.tooShort);
      return;
    }
    if (newPassword !== confirm) {
      setError(copy.password.mismatch);
      return;
    }
    setBusy(true);
    try {
      const token = getToken();
      const refresh = window.localStorage.getItem("refreshToken");
      await http.post(
        "/change-password",
        { userId: user.id, oldPassword, newPassword },
        {
          headers: {
            ...(token ? { "X-Client-Token": token } : {}),
            ...(refresh ? { "X-Client-Refresh-Token": refresh } : {})
          }
        }
      );
      setOldPassword("");
      setNewPassword("");
      setConfirm("");
      setMessage(copy.password.updated);
    } catch (err: unknown) {
      const response = (err as { response?: { data?: { message?: string } } }).response;
      setError(response?.data?.message || copy.password.failed);
    } finally {
      setBusy(false);
    }
  };

  return (
    <div className="space-y-6 pb-24">
      <div>
        <div className="text-2xl font-bold">{title}</div>
        <div className="text-sm text-slate-500">{description}</div>
      </div>

      <Card>
        <CardHeader>
          <CardTitle>{copy.account.title}</CardTitle>
        </CardHeader>
        <CardContent className="space-y-1 text-sm">
          <div className="font-semibold">{user?.displayName || copy.account.signedIn}</div>
          <div className="text-slate-500">{user?.email}</div>
        </CardContent>
      </Card>

      <Card>
        <CardHeader>
          <CardTitle>{copy.password.title}</CardTitle>
        </CardHeader>
        <CardContent className="space-y-3">
          <Input
            type="password"
            autoComplete="current-password"
            placeholder={copy.password.current}
            value={oldPassword}
            onChange={(e) => setOldPassword(e.target.value)}
          />
          <Input
            type="password"
            autoComplete="new-password"
            placeholder={copy.password.next}
            value={newPassword}
            onChange={(e) => setNewPassword(e.target.value)}
          />
          <Input
            type="password"
            autoComplete="new-password"
            placeholder={copy.password.confirm}
            value={confirm}
            onChange={(e) => setConfirm(e.target.value)}
          />
          {error && <div className="text-sm text-rose-600">{error}</div>}
          {message && <div className="text-sm text-emerald-700">{message}</div>}
          <Button onClick={changePassword} isLoading={busy} disabled={busy}>
            {copy.password.update}
          </Button>
        </CardContent>
      </Card>

      {children}

      <Card>
        <CardHeader>
          <CardTitle>{copy.delete.title}</CardTitle>
        </CardHeader>
        <CardContent className="space-y-3">
          <div className="text-sm text-slate-500">{copy.delete.hint}</div>
          <Input
            value={deleteText}
            placeholder={copy.delete.placeholder}
            onChange={(e) => setDeleteText(e.target.value)}
          />
          {deleteNote && <div className="text-sm text-slate-600">{deleteNote}</div>}
          <Button
            variant="danger"
            disabled={deleteText !== "DELETE"}
            onClick={() => setDeleteNote(copy.delete.unavailable)}
          >
            {copy.delete.action}
          </Button>
        </CardContent>
      </Card>
    </div>
  );
}
