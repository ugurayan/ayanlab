import { useState, type CSSProperties } from "react";
import { api, APP_ID, platformApi } from "../api";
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
import { Stepper, Step as StepItem } from "@astryxdesign/core/Stepper";

const columnStyle: CSSProperties = { width: "100%", maxWidth: 900 };
const pageStyle: CSSProperties = { minHeight: "100%", backgroundColor: "var(--color-background-body)" };

/** Organisation as returned by GET /core/api/onboarding/organizations/search. */
interface OrgResult {
  id: string;
  name: string;
  code: string;
  description?: string | null;
}

type WizardStep = "personal" | "organisation" | "email" | "phone" | "dashboard";
const STEPS: WizardStep[] = ["personal", "organisation", "email", "phone", "dashboard"];

/**
 * Sign-up wizard: personal details, then create an organisation or request to join one, then e-mail and phone
 * validation. Validation can be skipped; the account banner keeps reminding until it is done. The trial starts
 * when an organisation is created.
 */
export function SignUp({ onLogin, onBackToLogin }: { onLogin: (s: Session) => void; onBackToLogin: () => void }) {
  const { t } = useT();
  const [step, setStep] = useState<WizardStep>("personal");
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [session, setSession] = useState<Session | null>(null);

  // Step 1: personal details. The password is kept in memory only, to sign in again after each step.
  const [firstName, setFirstName] = useState("");
  const [lastName, setLastName] = useState("");
  const [email, setEmail] = useState("");
  const [phone, setPhone] = useState("");
  const [password, setPassword] = useState("");

  // Step 2: organisation.
  const [orgMode, setOrgMode] = useState<"create" | "join">("create");
  const [orgName, setOrgName] = useState("");
  const [orgDescription, setOrgDescription] = useState("");
  const [orgCreated, setOrgCreated] = useState(false);
  const [orgQuery, setOrgQuery] = useState("");
  const [orgResults, setOrgResults] = useState<OrgResult[]>([]);
  const [selectedOrg, setSelectedOrg] = useState<OrgResult | null>(null);
  const [joinMessage, setJoinMessage] = useState("");
  const [joinRequested, setJoinRequested] = useState(false);

  // Steps 3 and 4: verification codes.
  const [code, setCode] = useState("");
  const [codeSent, setCodeSent] = useState(false);

  const validFirst = isValidName(firstName);
  const validLast = isValidName(lastName);
  const validEmail = isValidEmail(email);
  const validPhone = isValidUsPhone(phone);
  const validPassword = isStrongPassword(password);
  const personalValid = validFirst && validLast && validEmail && validPhone && validPassword;

  const stepIndex = STEPS.indexOf(step);

  /** Runs a request for the busy state and shows any error inline. */
  async function run(action: () => Promise<void>) {
    if (busy) return;
    setBusy(true);
    setError(null);
    try {
      await action();
    } catch (err) {
      setError(err instanceof Error ? err.message : t("signup.failed"));
    } finally {
      setBusy(false);
    }
  }

  /**
   * Signs in again so the token carries the organisation and verification claims. Right after an organisation is
   * created, the first token can be rejected as stale by the authorization check, so a few attempts are made with a
   * short wait between them.
   */
  async function refreshSession(): Promise<Session> {
    let lastError: unknown = null;
    for (let attempt = 0; attempt < 4; attempt++) {
      try {
        const fresh = await signInWithPassword(email.trim(), password);
        setSession(fresh);
        return fresh;
      } catch (err) {
        lastError = err;
        await new Promise((resolve) => setTimeout(resolve, 1000 * (attempt + 1)));
      }
    }
    throw lastError;
  }

  function next() {
    setCode("");
    setCodeSent(false);
    setError(null);
    setStep(STEPS[Math.min(stepIndex + 1, STEPS.length - 1)]);
  }

  async function submitPersonal() {
    if (!personalValid) return;
    await run(async () => {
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
      setSession(await signInWithPassword(email.trim(), password));
      next();
    });
  }

  async function createOrganisation() {
    if (!session || !isValidName(orgName)) return;
    await run(async () => {
      await platformApi("/core/api/onboarding/organizations", {
        method: "POST",
        json: { name: orgName.trim(), description: orgDescription.trim() || null, appId: APP_ID }
      }, session);
      await refreshSession();
      setOrgCreated(true);
      next();
    });
  }

  async function searchOrganisations() {
    if (!session) return;
    await run(async () => {
      const results = await platformApi<OrgResult[]>(
        `/core/api/onboarding/organizations/search?q=${encodeURIComponent(orgQuery.trim())}`,
        {},
        session
      );
      setOrgResults(results ?? []);
      setSelectedOrg(null);
    });
  }

  async function requestToJoin() {
    if (!session || !selectedOrg) return;
    await run(async () => {
      await platformApi(`/core/api/onboarding/organizations/${selectedOrg.id}/join-requests`, {
        method: "POST",
        json: { appId: APP_ID, message: joinMessage.trim() || null }
      }, session);
      await refreshSession();
      setJoinRequested(true);
      next();
    });
  }

  async function sendCode(channel: "email" | "mobile") {
    if (!session) return;
    await run(async () => {
      await platformApi("/core/api/me/verification/send", { method: "POST", json: { channel } }, session);
      setCodeSent(true);
    });
  }

  async function confirmCode(channel: "email" | "mobile") {
    if (!session || code.trim() === "") return;
    await run(async () => {
      const ok = await platformApi<boolean>("/core/api/me/verification/confirm", {
        method: "POST",
        json: { channel, code: code.trim() }
      }, session);
      if (!ok) {
        setError(t("signup.codeWrong"));
        return;
      }
      next();
    });
  }

  /** Signs in once more so the session has every claim (organisation, verification), then enters the workspace. */
  async function enterWorkspace() {
    onLogin(await refreshSession());
  }

  async function finish() {
    await run(enterWorkspace);
  }

  const stepTitle = t(`signup.step.${step}`);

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
          <HStack gap={6} vAlign="start">
          <VStack gap={0} hAlign="stretch" style={{ width: 220, flexShrink: 0 }}>
            <Stepper orientation="vertical" activeStep={stepIndex} label={t("signup.progress")}>
              {STEPS.map((s, i) => (
                <StepItem key={s} step={i} label={t(`signup.step.${s}`)} />
              ))}
            </Stepper>
          </VStack>
          <VStack gap={4} hAlign="stretch" style={{ flex: 1, minWidth: 0, width: "100%" }}>
            <VStack gap={1} hAlign="center">
              <Heading level={2} accessibilityLevel={1}>{t("signup.title")}</Heading>
              <Text type="body" color="secondary" size="sm">
                {t("signup.stepOf", { current: stepIndex + 1, total: STEPS.length })} · {stepTitle}
              </Text>
            </VStack>

            {error && <Banner status="error" title={error} container="card" />}

            {step === "personal" && (
              <VStack gap={4} hAlign="stretch">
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
                  onEnter={submitPersonal}
                />
                <Button
                  label={busy ? t("signup.submitting") : t("signup.next")}
                  variant="primary"
                  size="lg"
                  isLoading={busy}
                  isDisabled={!personalValid}
                  onClick={submitPersonal}
                />
              </VStack>
            )}

            {step === "organisation" && (
              <VStack gap={4} hAlign="stretch">
                <HStack gap={2}>
                  <Button
                    label={t("signup.org.create")}
                    variant={orgMode === "create" ? "primary" : "secondary"}
                    onClick={() => setOrgMode("create")}
                  />
                  <Button
                    label={t("signup.org.join")}
                    variant={orgMode === "join" ? "primary" : "secondary"}
                    onClick={() => setOrgMode("join")}
                  />
                </HStack>

                {orgMode === "create" ? (
                  <VStack gap={4} hAlign="stretch">
                    <TextInput label={t("signup.org.name")} value={orgName} onChange={setOrgName} size="lg" />
                    <TextInput label={t("signup.org.description")} value={orgDescription} onChange={setOrgDescription} size="lg" />
                    <Text type="body" color="secondary" size="sm">{t("signup.org.trialNote")}</Text>
                    <Button
                      label={busy ? t("signup.submitting") : t("signup.org.submit")}
                      variant="primary"
                      size="lg"
                      isLoading={busy}
                      isDisabled={!isValidName(orgName) || !session}
                      onClick={createOrganisation}
                    />
                  </VStack>
                ) : (
                  <VStack gap={4} hAlign="stretch">
                    <HStack gap={2} vAlign="end">
                      <TextInput label={t("signup.org.search")} value={orgQuery} onChange={setOrgQuery} size="lg" onEnter={searchOrganisations} />
                      <Button label={t("signup.org.searchButton")} variant="secondary" isDisabled={busy || !session} onClick={searchOrganisations} />
                    </HStack>
                    {orgResults.map((org) => (
                      <Button
                        key={org.id}
                        label={`${org.name} (${org.code})`}
                        variant={selectedOrg?.id === org.id ? "primary" : "secondary"}
                        onClick={() => setSelectedOrg(org)}
                      />
                    ))}
                    {selectedOrg && (
                      <>
                        <TextInput label={t("signup.org.message")} value={joinMessage} onChange={setJoinMessage} size="lg" />
                        <Button
                          label={busy ? t("signup.submitting") : t("signup.org.sendRequest")}
                          variant="primary"
                          size="lg"
                          isLoading={busy}
                          onClick={requestToJoin}
                        />
                      </>
                    )}
                  </VStack>
                )}
              </VStack>
            )}

            {step === "email" && (
              <VerifyStep
                busy={busy}
                codeSent={codeSent}
                code={code}
                onCode={setCode}
                onSend={() => sendCode("email")}
                onVerify={() => confirmCode("email")}
                onSkip={next}
                label={t("signup.email.label", { email: email.trim() })}
                t={t}
              />
            )}

            {step === "phone" && (
              <VerifyStep
                busy={busy}
                codeSent={codeSent}
                code={code}
                onCode={setCode}
                onSend={() => sendCode("mobile")}
                onVerify={() => confirmCode("mobile")}
                onSkip={next}
                label={t("signup.phone.label", { phone: phone })}
                t={t}
              />
            )}


            {step === "dashboard" && (
              <VStack gap={4} hAlign="stretch">
                <Text type="body" color="secondary">{t("signup.dashboard.ready")}</Text>
                {orgCreated && <Text type="body" color="secondary" size="sm">{t("signup.trialStarted")}</Text>}
                {joinRequested && <Text type="body" color="secondary" size="sm">{t("signup.org.pendingApproval")}</Text>}
                <Button
                  label={busy ? t("signup.submitting") : t("signup.dashboard.open")}
                  variant="primary"
                  size="lg"
                  isLoading={busy}
                  onClick={finish}
                />
              </VStack>
            )}

            <HStack gap={1} hAlign="center" vAlign="center">
              <Text type="body" color="secondary" size="sm">{t("signup.haveAccount")}</Text>
              <Button label={t("signup.backToSignIn")} variant="ghost" size="sm" isDisabled={busy} onClick={onBackToLogin} />
            </HStack>
          </VStack>
          </HStack>
        </Card>
      </VStack>
    </Center>
  );
}

/** Shared layout for the e-mail and phone validation steps. */
function VerifyStep(props: {
  busy: boolean;
  codeSent: boolean;
  code: string;
  onCode: (v: string) => void;
  onSend: () => void;
  onVerify: () => void;
  onSkip: () => void;
  label: string;
  t: (key: string, vars?: Record<string, string | number>) => string;
}) {
  const { t } = props;
  return (
    <VStack gap={4} hAlign="stretch">
      <Text type="body" color="secondary" size="sm">{props.label}</Text>
      <Button
        label={props.codeSent ? t("signup.code.resend") : t("signup.code.send")}
        variant="secondary"
        isDisabled={props.busy}
        onClick={props.onSend}
      />
      {props.codeSent && (
        <HStack gap={2} vAlign="end">
          <TextInput label={t("signup.code.label")} value={props.code} onChange={props.onCode} inputMode="numeric" size="lg" onEnter={props.onVerify} />
          <Button label={t("signup.code.verify")} variant="primary" isDisabled={props.busy || props.code.trim() === ""} onClick={props.onVerify} />
        </HStack>
      )}
      <Button label={t("signup.skip")} variant="ghost" isDisabled={props.busy} onClick={props.onSkip} />
    </VStack>
  );
}
