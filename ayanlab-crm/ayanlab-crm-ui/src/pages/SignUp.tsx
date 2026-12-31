import { useState, type CSSProperties } from "react";
import { api } from "../api";
import type { Session } from "../types";
import { LanguageSelect } from "../components/LanguageSelect";
import { useT } from "../i18n/locale";
import {
  formatUsPhone,
  isStrongPassword,
  isValidEmail,
  isValidName,
  isValidUsPhone,
  phoneDigits
} from "../authValidation";
import { signInWithPassword } from "./Login";
import { Center } from "@astryxdesign/core/Center";
import { VStack, HStack } from "@astryxdesign/core/Layout";
import { Card } from "@astryxdesign/core/Card";
import { Heading, Text } from "@astryxdesign/core/Text";
import { TextInput } from "@astryxdesign/core/TextInput";
import { Button } from "@astryxdesign/core/Button";
import { Banner } from "@astryxdesign/core/Banner";

const columnStyle: CSSProperties = { width: "100%", maxWidth: 400 };
const pageStyle: CSSProperties = { minHeight: "100%", backgroundColor: "var(--color-background-body)" };

export function SignUp({ onLogin, onBackToLogin }: { onLogin: (s: Session) => void; onBackToLogin: () => void }) {
  const { t } = useT();
  const [firstName, setFirstName] = useState("");
  const [lastName, setLastName] = useState("");
  const [email, setEmail] = useState("");
  const [phone, setPhone] = useState("");
  const [password, setPassword] = useState("");
  const [error, setError] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);

  const validFirst = isValidName(firstName);
  const validLast = isValidName(lastName);
  const validEmail = isValidEmail(email);
  const validPhone = isValidUsPhone(phone);
  const validPassword = isStrongPassword(password);
  const valid = validFirst && validLast && validEmail && validPhone && validPassword;

  async function submit() {
    if (!valid || busy) return;
    setBusy(true);
    setError(null);
    try {
      await api("/crm/api/auth/register", {
        method: "POST",
        json: {
          email: email.trim(),
          password,
          firstName: firstName.trim(),
          lastName: lastName.trim(),
          phone: phoneDigits(phone),
          phoneCountryIso: "US",
          phoneCountryCode: "1"
        }
      });
      // Sign in with the new credentials so the user lands in the workspace.
      onLogin(await signInWithPassword(email.trim(), password));
    } catch (err) {
      setError(err instanceof Error ? err.message : t("signup.failed"));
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
              <Heading level={2} accessibilityLevel={1}>{t("signup.title")}</Heading>
              <Text type="body" color="secondary" size="sm">{t("signup.subtitle")}</Text>
            </VStack>

            {error && <Banner status="error" title={error} container="card" />}

            <HStack gap={3} vAlign="start">
              <TextInput
                label={t("signup.firstName")}
                value={firstName}
                onChange={setFirstName}
                autoComplete="given-name"
                size="lg"
                status={firstName && !validFirst ? { type: "error", message: t("signup.name_invalid") } : undefined}
              />
              <TextInput
                label={t("signup.lastName")}
                value={lastName}
                onChange={setLastName}
                autoComplete="family-name"
                size="lg"
                status={lastName && !validLast ? { type: "error", message: t("signup.name_invalid") } : undefined}
              />
            </HStack>

            <TextInput
              label={t("login.email")}
              value={email}
              onChange={setEmail}
              type="email"
              autoComplete="email"
              size="lg"
              status={email && !validEmail ? { type: "error", message: t("auth.email_invalid") } : undefined}
            />

            <TextInput
              label={t("signup.phone")}
              value={phone}
              onChange={(v) => setPhone(formatUsPhone(v))}
              type="tel"
              autoComplete="tel-national"
              inputMode="tel"
              size="lg"
              status={phone && !validPhone ? { type: "error", message: t("signup.phone_invalid") } : undefined}
            />

            <TextInput
              label={t("signup.password")}
              value={password}
              onChange={setPassword}
              type="password"
              autoComplete="new-password"
              size="lg"
              description={t("signup.passwordHint")}
              status={password && !validPassword ? { type: "error", message: t("signup.password_weak") } : undefined}
              onEnter={submit}
            />

            <Button
              label={busy ? t("signup.submitting") : t("signup.submit")}
              variant="primary"
              size="lg"
              isLoading={busy}
              isDisabled={!valid}
              onClick={submit}
            />

            <HStack gap={1} hAlign="center" vAlign="center">
              <Text type="body" color="secondary" size="sm">{t("signup.haveAccount")}</Text>
              <Button label={t("signup.backToSignIn")} variant="ghost" size="sm" isDisabled={busy} onClick={onBackToLogin} />
            </HStack>
          </VStack>
        </Card>
      </VStack>
    </Center>
  );
}
