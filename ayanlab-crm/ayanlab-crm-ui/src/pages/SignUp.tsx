import { useEffect, useMemo, useState, type CSSProperties } from "react";

/** True below the given width. Tablets in portrait and phones get the stacked layout. */
function useNarrow(maxWidth = 900) {
  const query = `(max-width: ${maxWidth}px)`;
  const [narrow, setNarrow] = useState(() => typeof window !== "undefined" && window.matchMedia(query).matches);
  useEffect(() => {
    const mql = window.matchMedia(query);
    const onChange = () => setNarrow(mql.matches);
    mql.addEventListener("change", onChange);
    return () => mql.removeEventListener("change", onChange);
  }, [query]);
  return narrow;
}

/** Lays children in a row that wraps, so fields stack on small screens without overflowing. */
const rowStyle: CSSProperties = { display: "flex", flexWrap: "wrap", gap: 12, alignItems: "flex-end", width: "100%" };
const fieldStyle: CSSProperties = { flex: "1 1 220px", minWidth: 0 };
import { api, APP_ID, ApiError, platformApi, saveSession } from "../api";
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
import { clearDraft, DRAFT_MAX_AGE_MS, draftStartedAt, loadDraft, saveDraft, WIZARD_STEPS, type OrgChoice, type OrgStage, type WizardStep } from "../lib/signupDraft";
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

/** Token payload from register, login and refresh. */
interface TokenData {
  accessToken: string;
  refreshToken: string;
  userId: string;
  profileId: string;
  orgId?: string | null;
}

interface Context {
  permissions: string[];
  roles: string[];
}

/** Builds a session from a token payload. Permissions are loaded later, once the organisation exists. */
function sessionFromTokens(data: TokenData, email: string, name: string): Session {
  return {
    accessToken: data.accessToken,
    refreshToken: data.refreshToken,
    userId: data.userId,
    profileId: data.profileId,
    orgId: data.orgId ?? "",
    email,
    name: name || email,
    permissions: [],
    roles: []
  };
}

/**
 * Sign-up wizard: personal details, then an organisation (create one or request to join), then a review. Nothing is
 * sent to the server until the final "Create account" press. That press creates the account, then the organisation
 * or join request, then refreshes the tokens so they carry the organisation. Steps can be revisited with Back, and the
 * draft is kept in localStorage. The password is never stored.
 */
export function SignUp({ onLogin, onBackToLogin }: { onLogin: (s: Session) => void; onBackToLogin: () => void }) {
  const { t } = useT();
  const narrow = useNarrow();
  const initial = useMemo(() => loadDraft(), []);

  const [step, setStep] = useState<WizardStep>(initial.step);
  const [furthest, setFurthest] = useState<WizardStep>(initial.furthest);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [session, setSession] = useState<Session | null>(null);

  // Step 1. The password is the only field that is not part of the draft.
  const [firstName, setFirstName] = useState(initial.firstName);
  const [lastName, setLastName] = useState(initial.lastName);
  const [email, setEmail] = useState(initial.email);
  const [phone, setPhone] = useState(initial.phone);
  const [password, setPassword] = useState("");
  const [accountCreated, setAccountCreated] = useState(initial.accountCreated);

  // Step 2.
  const [orgMode, setOrgMode] = useState<"create" | "join">(initial.orgMode);
  const [orgName, setOrgName] = useState(initial.orgName);
  const [orgDescription, setOrgDescription] = useState(initial.orgDescription);
  const [orgQuery, setOrgQuery] = useState(initial.orgQuery);
  const [orgResults, setOrgResults] = useState<OrgResult[]>([]);
  const [selectedOrg, setSelectedOrg] = useState<OrgChoice | null>(initial.selectedOrg);
  const [joinMessage, setJoinMessage] = useState(initial.joinMessage);
  const [orgStage, setOrgStage] = useState<OrgStage>(initial.orgStage);

  // The entered details are dropped one hour after the sign-up was started: the draft is cleared and the form reset.
  const [draftStart] = useState(() => draftStartedAt() ?? Date.now());
  useEffect(() => {
    const id = window.setInterval(() => {
      if (Date.now() - draftStart > DRAFT_MAX_AGE_MS) {
        clearDraft();
        window.location.reload();
      }
    }, 30_000);
    return () => window.clearInterval(id);
  }, [draftStart]);

  // Keep the draft in step with the form, without the password.
  useEffect(() => {
    saveDraft({
      step,
      furthest,
      firstName,
      lastName,
      email,
      phone,
      orgMode,
      orgName,
      orgDescription,
      orgQuery,
      selectedOrg,
      joinMessage,
      accountCreated,
      orgStage
    });
  }, [step, furthest, firstName, lastName, email, phone, orgMode, orgName, orgDescription, orgQuery, selectedOrg, joinMessage, accountCreated, orgStage]);

  const validFirst = isValidName(firstName);
  const validLast = isValidName(lastName);
  const validEmail = isValidEmail(email);
  const validPhone = isValidUsPhone(phone);
  const validPassword = isStrongPassword(password);
  const personalValid = validFirst && validLast && validEmail && validPhone && validPassword;
  const orgReady = orgStage !== "none" || (orgMode === "create" ? isValidName(orgName) : selectedOrg !== null);
  const orgLocked = orgStage !== "none";
  const personalLocked = accountCreated;

  const stepIndex = WIZARD_STEPS.indexOf(step);
  const furthestIndex = WIZARD_STEPS.indexOf(furthest);

  /** Runs an async action with the busy state and shows any error inline. */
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

  function goTo(target: WizardStep) {
    setError(null);
    setStep(target);
    if (WIZARD_STEPS.indexOf(target) > furthestIndex) setFurthest(target);
  }

  function back() {
    if (stepIndex > 0) goTo(WIZARD_STEPS[stepIndex - 1]);
  }

  function nextFromPersonal() {
    if (personalValid) goTo("organisation");
  }

  function nextFromOrganisation() {
    if (orgReady) goTo("review");
  }

  async function searchOrganisations() {
    await run(async () => {
      // The search needs the signed-in session; without it the request is treated as anonymous and rejected (403).
      const active = await ensureSession();
      const results = await platformApi<OrgResult[]>(
        `/core/api/onboarding/organizations/search?q=${encodeURIComponent(orgQuery.trim())}`,
        {},
        active
      );
      setOrgResults(results ?? []);
      setSelectedOrg(null);
    });
  }

  /** Signs in with the password without saving the session, so a half-finished sign-up is never kept as logged in. */
  async function loginNoSave(): Promise<Session> {
    const data = await api<TokenData>("/crm/api/auth/login", {
      method: "POST",
      json: { email: email.trim(), password, appKey: "crm" }
    });
    return sessionFromTokens(data, email.trim(), `${firstName.trim()} ${lastName.trim()}`);
  }

  /** Creates the account once. Afterwards the session is kept in memory; without it, the password signs in again. */
  async function ensureSession(): Promise<Session> {
    if (session) return session;
    if (accountCreated) {
      const again = await loginNoSave();
      setSession(again);
      return again;
    }
    let data: TokenData;
    try {
      data = await api<TokenData>("/crm/api/auth/register", {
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
    } catch (err) {
      // The e-mail already has an account (an earlier attempt, or the draft was cleared). If the password matches,
      // it is this person's account: continue with it. Otherwise the person must sign in instead.
      if (!(err instanceof ApiError) || err.status !== 409) throw err;
      try {
        const existing = await loginNoSave();
        setAccountCreated(true);
        setSession(existing);
        return existing;
      } catch {
        throw new Error(t("signup.emailExists"));
      }
    }
    setAccountCreated(true);
    const created = sessionFromTokens(data, email.trim(), `${firstName.trim()} ${lastName.trim()}`);
    setSession(created);
    return created;
  }

  /** Creates the organisation or sends the join request, unless an earlier attempt already did. */
  async function ensureOrganisation(active: Session) {
    if (orgStage !== "none") return;
    if (orgMode === "create") {
      await platformApi("/core/api/onboarding/organizations", {
        method: "POST",
        json: { name: orgName.trim(), description: orgDescription.trim() || null, appId: APP_ID }
      }, active);
      setOrgStage("created");
      return;
    }
    if (!selectedOrg) throw new Error(t("signup.org.pickOne"));
    await platformApi(`/core/api/onboarding/organizations/${selectedOrg.id}/join-requests`, {
      method: "POST",
      json: { appId: APP_ID, message: joinMessage.trim() || null }
    }, active);
    setOrgStage("requested");
  }

  /** Refreshes the tokens so they carry the organisation. Falls back to a password sign-in if the refresh still has none. */
  async function refreshTokens(active: Session): Promise<Session> {
    const data = await platformApi<TokenData>("/core/api/refresh", {
      method: "POST",
      json: { refreshToken: active.refreshToken, appKey: "crm" }
    }, active);
    const refreshed = sessionFromTokens(data, active.email, active.name);
    if (orgStage === "created" && !refreshed.orgId) {
      if (!password) throw new Error(t("signup.signInAgain"));
      return loginNoSave();
    }
    return refreshed;
  }

  async function finish() {
    if (!personalValid || !orgReady) return;
    await run(async () => {
      const active = await ensureSession();
      await ensureOrganisation(active);
      const fresh = await refreshTokens(active);
      const ctx = await api<Context>("/crm/api/authorization/context", { method: "GET" }, fresh);
      const full: Session = { ...fresh, permissions: ctx.permissions ?? [], roles: ctx.roles ?? [] };
      saveSession(full);
      clearDraft();
      onLogin(full);
    });
  }

  const orgChoiceLabel = orgMode === "create" ? orgName.trim() : selectedOrg?.name ?? "";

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

        <Card padding={narrow ? 4 : 8} width="100%">
          <div style={{ display: "flex", flexDirection: narrow ? "column" : "row", gap: narrow ? 16 : 24, alignItems: narrow ? "stretch" : "flex-start", width: "100%" }}>
            <div style={narrow ? { width: "100%", overflowX: "auto" } : { width: 220, flexShrink: 0 }}>
              <Stepper orientation={narrow ? "horizontal" : "vertical"} activeStep={stepIndex} label={t("signup.progress")}>
                {WIZARD_STEPS.map((s, i) => (
                  <StepItem key={s} step={i} label={t(`signup.step.${s}`)} />
                ))}
              </Stepper>
            </div>
            <VStack gap={4} hAlign="stretch" style={{ flex: 1, minWidth: 0, width: "100%" }}>
              <VStack gap={1} hAlign="center">
                <Heading level={2} accessibilityLevel={1}>{t("signup.title")}</Heading>
                <Text type="body" color="secondary" size="sm">
                  {t("signup.stepOf", { current: stepIndex + 1, total: WIZARD_STEPS.length })} · {t(`signup.step.${step}`)}
                </Text>
              </VStack>

              {error && <Banner status="error" title={error} container="card" />}

              {step === "personal" && (
                <VStack gap={4} hAlign="stretch">
                  <div style={rowStyle}>
                    <div style={fieldStyle}><TextInput
                      label={t("signup.firstName")}
                      value={firstName}
                      onChange={setFirstName}
                      autoComplete="given-name"
                      size="lg"
                      isDisabled={personalLocked}
                      status={firstName && !validFirst ? { type: "error", message: t("signup.name_invalid") } : undefined}
                    /></div>
                    <div style={fieldStyle}><TextInput
                      label={t("signup.lastName")}
                      value={lastName}
                      onChange={setLastName}
                      autoComplete="family-name"
                      size="lg"
                      isDisabled={personalLocked}
                      status={lastName && !validLast ? { type: "error", message: t("signup.name_invalid") } : undefined}
                    /></div>
                  </div>
                  <TextInput
                    label={t("login.email")}
                    value={email}
                    onChange={setEmail}
                    type="email"
                    autoComplete="email"
                    size="lg"
                    isDisabled={personalLocked}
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
                    isDisabled={personalLocked}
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
                    onEnter={nextFromPersonal}
                  />
                  <Button label={t("signup.next")} variant="primary" size="lg" isDisabled={!personalValid} onClick={nextFromPersonal} />
                </VStack>
              )}

              {step === "organisation" && (
                <VStack gap={4} hAlign="stretch">
                  <HStack gap={2}>
                    <Button
                      label={t("signup.org.create")}
                      variant={orgMode === "create" ? "primary" : "secondary"}
                      isDisabled={orgLocked}
                      onClick={() => setOrgMode("create")}
                    />
                    <Button
                      label={t("signup.org.join")}
                      variant={orgMode === "join" ? "primary" : "secondary"}
                      isDisabled={orgLocked}
                      onClick={() => setOrgMode("join")}
                    />
                  </HStack>

                  {orgMode === "create" ? (
                    <VStack gap={4} hAlign="stretch">
                      <TextInput label={t("signup.org.name")} value={orgName} onChange={setOrgName} size="lg" isDisabled={orgLocked} />
                      <TextInput label={t("signup.org.description")} value={orgDescription} onChange={setOrgDescription} size="lg" isDisabled={orgLocked} />
                      <Text type="body" color="secondary" size="sm">{t("signup.org.trialNote")}</Text>
                    </VStack>
                  ) : (
                    <VStack gap={4} hAlign="stretch">
                      <div style={rowStyle}>
                        <div style={fieldStyle}><TextInput label={t("signup.org.search")} value={orgQuery} onChange={setOrgQuery} size="lg" onEnter={searchOrganisations} isDisabled={orgLocked} /></div>
                        <Button label={t("signup.org.searchButton")} variant="secondary" isDisabled={busy || orgLocked} onClick={searchOrganisations} />
                      </div>
                      {orgResults.map((org) => (
                        <Button
                          key={org.id}
                          label={`${org.name} (${org.code})`}
                          variant={selectedOrg?.id === org.id ? "primary" : "secondary"}
                          isDisabled={orgLocked}
                          onClick={() => setSelectedOrg({ id: org.id, name: org.name, code: org.code })}
                        />
                      ))}
                      {selectedOrg && (
                        <TextInput label={t("signup.org.message")} value={joinMessage} onChange={setJoinMessage} size="lg" isDisabled={orgLocked} />
                      )}
                    </VStack>
                  )}

                  <div style={{ ...rowStyle, justifyContent: "flex-end" }}>
                    <Button label={t("signup.back")} variant="ghost" isDisabled={busy} onClick={back} />
                    <Button label={t("signup.next")} variant="primary" isDisabled={!orgReady} onClick={nextFromOrganisation} />
                  </div>
                </VStack>
              )}

              {step === "review" && (
                <VStack gap={4} hAlign="stretch">
                  <Text type="body" color="secondary">{t("signup.review.intro")}</Text>
                  <VStack gap={2} hAlign="stretch">
                    <Text type="body" size="sm">{t("signup.review.name")}: {firstName.trim()} {lastName.trim()}</Text>
                    <Text type="body" size="sm">{t("login.email")}: {email.trim()}</Text>
                    <Text type="body" size="sm">{t("signup.phone")}: {phone}</Text>
                    <Text type="body" size="sm">
                      {orgMode === "create" ? t("signup.review.createOrg") : t("signup.review.joinOrg")}: {orgChoiceLabel}
                    </Text>
                  </VStack>
                  {!personalValid && <Banner status="warning" title={t("signup.review.passwordNeeded")} container="card" />}
                  <div style={{ ...rowStyle, justifyContent: "flex-end" }}>
                    <Button label={t("signup.back")} variant="ghost" isDisabled={busy} onClick={back} />
                    <Button
                      label={busy ? t("signup.submitting") : t("signup.createAccount")}
                      variant="primary"
                      size="lg"
                      isLoading={busy}
                      isDisabled={!personalValid || !orgReady || busy}
                      onClick={finish}
                    />
                  </div>
                </VStack>
              )}

              <HStack gap={1} hAlign="center" vAlign="center">
                <Text type="body" color="secondary" size="sm">{t("signup.haveAccount")}</Text>
                <Button label={t("signup.backToSignIn")} variant="ghost" size="sm" isDisabled={busy} onClick={onBackToLogin} />
              </HStack>
            </VStack>
          </div>
        </Card>
      </VStack>
    </Center>
  );
}
