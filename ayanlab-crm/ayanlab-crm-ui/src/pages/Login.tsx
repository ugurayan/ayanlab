import { useState, type CSSProperties } from "react";
import { api, saveSession } from "../api";
import type { Session } from "../types";
import { LanguageSelect } from "../components/LanguageSelect";
import { useT } from "../i18n/locale";
import { isValidEmail } from "../authValidation";
import { Center } from "@astryxdesign/core/Center";
import { VStack, HStack } from "@astryxdesign/core/Layout";
import { Card } from "@astryxdesign/core/Card";
import { Heading, Text } from "@astryxdesign/core/Text";
import { TextInput } from "@astryxdesign/core/TextInput";
import { Button } from "@astryxdesign/core/Button";
import { Banner } from "@astryxdesign/core/Banner";

interface LoginData { accessToken: string; refreshToken: string; userId: string; profileId: string; orgId: string; email?: string; name?: string }
interface Context { permissions: string[]; roles: string[] }

/** Signs in with email and password, loads the CRM permissions, saves the session and returns it. */
export async function signInWithPassword(email: string, password: string): Promise<Session> {
  const data = await api<LoginData>("/crm/api/auth/login", {
    method: "POST",
    json: { email, password, appKey: "crm" }
  });
  const probe: Session = {
    accessToken: data.accessToken,
    refreshToken: data.refreshToken,
    userId: data.userId,
    profileId: data.profileId,
    orgId: data.orgId,
    email: data.email ?? email,
    name: data.name ?? email,
    permissions: [],
    roles: []
  };
  const ctx = await api<Context>("/crm/api/authorization/context", { method: "GET" }, probe);
  const session: Session = { ...probe, permissions: ctx.permissions ?? [], roles: ctx.roles ?? [] };
  saveSession(session);
  return session;
}

// Cap the column at 400px but let it shrink on narrow screens.
const columnStyle: CSSProperties = { width: "100%", maxWidth: 400 };
const pageStyle: CSSProperties = { minHeight: "100%", backgroundColor: "var(--color-background-body)" };

export function Login({ onLogin, onCreateAccount }: { onLogin: (s: Session) => void; onCreateAccount: () => void }) {
  const { t } = useT();
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [error, setError] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);

  // Sign-in is enabled only with a valid email and a non-empty password.
  const valid = isValidEmail(email) && password.length > 0;
  const emailError = email && !isValidEmail(email) ? t("auth.email_invalid") : undefined;

  async function submit() {
    if (!valid || busy) return;
    setBusy(true);
    setError(null);
    try {
      onLogin(await signInWithPassword(email, password));
    } catch (err) {
      setError(err instanceof Error ? err.message : t("common.signInFailed"));
    } finally {
      setBusy(false);
    }
  }

  return (
    <Center role="main" axis="both" padding={6} style={pageStyle}>
      <VStack gap={4} hAlign="center" style={columnStyle}>
        <HStack gap={2} vAlign="center" hAlign="end" style={{ width: "100%" }}>
          <LanguageSelect />
        </HStack>
        <VStack gap={2} hAlign="center">
          <Text type="body" weight="bold" size="lg">AY</Text>
          <Text type="body" weight="bold" size="lg">{t("app.name")}</Text>
        </VStack>

        <Card padding={8} width="100%">
          <VStack gap={4} hAlign="stretch">
            <VStack gap={1} hAlign="center">
              <Heading level={2} accessibilityLevel={1}>{t("login.signIn")}</Heading>
              <Text type="body" color="secondary" size="sm">{t("login.subtitle")}</Text>
            </VStack>

            {error && <Banner status="error" title={error} container="card" />}

            <TextInput
              label={t("login.email")}
              value={email}
              onChange={setEmail}
              type="email"
              autoComplete="username"
              size="lg"
              status={emailError ? { type: "error", message: emailError } : undefined}
            />

            <TextInput
              label={t("login.password")}
              value={password}
              onChange={setPassword}
              type="password"
              autoComplete="current-password"
              size="lg"
              onEnter={submit}
            />

            <Button
              label={busy ? t("login.signingIn") : t("login.signIn")}
              variant="primary"
              size="lg"
              isLoading={busy}
              isDisabled={!valid}
              onClick={submit}
            />

            <Button
              label={t("login.createAccount")}
              variant="ghost"
              size="lg"
              isDisabled={busy}
              onClick={onCreateAccount}
            />
          </VStack>
        </Card>
      </VStack>
    </Center>
  );
}
