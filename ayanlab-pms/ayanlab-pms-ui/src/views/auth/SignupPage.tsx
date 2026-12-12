import { useMemo, useState } from "react";
import { Link, useNavigate } from "react-router-dom";
import { Card, CardContent, CardHeader, CardTitle } from "../../ui/components/Card";
import { Input } from "../../ui/components/Input";
import { Button } from "../../ui/components/Button";
import { Label } from "../../ui/components/Label";
import { Select } from "../../ui/components/Select";
import { ThemeToggle } from "../../ui/components/ThemeToggle";
import { Alert } from "../../ui/components/Alert";
import { useAuth } from "../../state/auth";
import { useLocale } from "../../state/locale";
import { MODULE_LIST, MODULES, formatMonthlyPrice, type ModuleId } from "../../config/modules";
import { landingForRoles } from "../../config/personas";
import { cn } from "../../lib/cn";
import {
  completeSignup,
  createOrganization,
  joinByInvite,
  registerAccount,
  requestJoin,
  searchOrganizations,
  selectAccountCategory,
  selectPersonalType,
  verifyEmail,
  verifyMobile,
  type AccountCategory,
  type CompanyType,
  type OrganizationMode,
  type OrganizationSearchItem,
  type PersonalAccountType
} from "../../api/services/signup";

const COOKIE = "pms_signup_v1";
const COOKIE_MAX_AGE = 60 * 60 * 24;

type Step = "account" | "verify" | "category" | "details" | "modules" | "review";
const STEPS: Step[] = ["account", "verify", "category", "details", "modules", "review"];

/** Draft kept in a cookie between reloads. The password is never stored. */
type Draft = {
  step: Step;
  firstName: string;
  lastName: string;
  email: string;
  phone: string;
  phoneCountryIso: string;
  category?: AccountCategory;
  personalType?: PersonalAccountType;
  mode?: OrganizationMode;
  companyType: CompanyType;
  companyLegalName: string;
  workspaceShortCode: string;
  companyEmail: string;
  companyPhone: string;
  addressLine1: string;
  city: string;
  state: string;
  zipCode: string;
  inviteCode: string;
  organizationId?: string;
  organizationName?: string;
  modules: ModuleId[];
};

const EMPTY_DRAFT: Draft = {
  step: "account",
  firstName: "",
  lastName: "",
  email: "",
  phone: "",
  phoneCountryIso: "US",
  companyType: "LANDLORD_PROPERTY_OWNER",
  companyLegalName: "",
  workspaceShortCode: "",
  companyEmail: "",
  companyPhone: "",
  addressLine1: "",
  city: "",
  state: "",
  zipCode: "",
  inviteCode: "",
  modules: ["IPMS_CORE", "IPMS_RENTALS"]
};

function readDraft(): Draft {
  try {
    const raw = document.cookie.split("; ").find((c) => c.startsWith(`${COOKIE}=`));
    if (!raw) return EMPTY_DRAFT;
    const parsed = JSON.parse(decodeURIComponent(raw.slice(COOKIE.length + 1))) as Partial<Draft>;
    return { ...EMPTY_DRAFT, ...parsed, modules: parsed.modules?.length ? parsed.modules : EMPTY_DRAFT.modules };
  } catch {
    return EMPTY_DRAFT;
  }
}

function writeDraft(draft: Draft) {
  document.cookie = `${COOKIE}=${encodeURIComponent(JSON.stringify(draft))}; path=/; max-age=${COOKIE_MAX_AGE}; SameSite=Lax`;
}

function clearDraft() {
  document.cookie = `${COOKIE}=; path=/; max-age=0; SameSite=Lax`;
}

const EMAIL_RE = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

export function SignupPage() {
  const { login } = useAuth();
  const { t } = useLocale();
  const navigate = useNavigate();
  const [draft, setDraftState] = useState<Draft>(readDraft);
  const [password, setPassword] = useState("");
  const [confirm, setConfirm] = useState("");
  const [codeEmail, setCodeEmail] = useState("");
  const [codeMobile, setCodeMobile] = useState("");
  const [orgQuery, setOrgQuery] = useState("");
  const [orgResults, setOrgResults] = useState<OrganizationSearchItem[]>([]);
  const [busy, setBusy] = useState(false);
  const [err, setErr] = useState<string | null>(null);

  const stepIndex = STEPS.indexOf(draft.step);
  const monthlyTotal = useMemo(
    () => draft.modules.reduce((sum, id) => sum + MODULES[id].monthlyCents, 0),
    [draft.modules]
  );

  function update(patch: Partial<Draft>) {
    setDraftState((prev) => {
      const next = { ...prev, ...patch };
      writeDraft(next);
      return next;
    });
  }

  function goTo(step: Step) {
    setErr(null);
    update({ step });
  }

  function fail(message: string) {
    setErr(message);
  }

  async function run(action: () => Promise<void>) {
    setBusy(true);
    setErr(null);
    try {
      await action();
    } catch (e) {
      fail(e instanceof Error ? e.message : t("signup.errors.generic"));
    } finally {
      setBusy(false);
    }
  }

  async function nextFromAccount() {
    if (!draft.firstName.trim() || !draft.lastName.trim()) return fail(t("signup.errors.required"));
    if (!EMAIL_RE.test(draft.email)) return fail(t("signup.errors.emailInvalid"));
    if (!draft.phone.trim()) return fail(t("signup.errors.required"));
    if (password.length < 8) return fail(t("signup.errors.passwordShort"));
    if (password !== confirm) return fail(t("signup.errors.passwordMismatch"));
    await run(async () => {
      await registerAccount({
        firstName: draft.firstName.trim(),
        lastName: draft.lastName.trim(),
        email: draft.email.trim(),
        phone: draft.phone.trim(),
        phoneCountryIso: draft.phoneCountryIso,
        password
      });
      goTo("verify");
    });
  }

  async function nextFromVerify() {
    if (!codeEmail.trim() || !codeMobile.trim()) return fail(t("signup.errors.required"));
    await run(async () => {
      await verifyEmail(codeEmail.trim());
      await verifyMobile(codeMobile.trim());
      goTo("category");
    });
  }

  async function nextFromCategory() {
    if (!draft.category) return fail(t("signup.errors.required"));
    await run(async () => {
      await selectAccountCategory(draft.category!);
      goTo("details");
    });
  }

  async function nextFromDetails() {
    if (draft.category === "PERSONAL") {
      if (!draft.personalType) return fail(t("signup.errors.required"));
      await run(async () => {
        await selectPersonalType(draft.personalType!);
        goTo("modules");
      });
      return;
    }
    if (draft.mode === "NEW") {
      const required = [
        draft.companyLegalName,
        draft.workspaceShortCode,
        draft.companyEmail,
        draft.companyPhone,
        draft.addressLine1,
        draft.city
      ];
      if (required.some((v) => !v.trim())) return fail(t("signup.errors.required"));
      await run(async () => {
        await createOrganization({
          companyType: draft.companyType,
          companyLegalName: draft.companyLegalName.trim(),
          workspaceShortCode: draft.workspaceShortCode.trim(),
          companyEmail: draft.companyEmail.trim(),
          companyPhone: draft.companyPhone.trim(),
          addressLine1: draft.addressLine1.trim(),
          city: draft.city.trim(),
          state: draft.state.trim(),
          zipCode: draft.zipCode.trim()
        });
        update({ organizationName: draft.companyLegalName.trim() });
        goTo("modules");
      });
      return;
    }
    if (draft.mode === "INVITE") {
      if (!draft.inviteCode.trim() || !draft.personalType) return fail(t("signup.errors.required"));
      await run(async () => {
        await joinByInvite(draft.inviteCode.trim());
        await selectPersonalType(draft.personalType!);
        goTo("modules");
      });
      return;
    }
    if (draft.mode === "REQUEST") {
      if (!draft.organizationId || !draft.personalType) return fail(t("signup.errors.required"));
      await run(async () => {
        await requestJoin(draft.organizationId!);
        await selectPersonalType(draft.personalType!);
        goTo("modules");
      });
      return;
    }
    fail(t("signup.errors.required"));
  }

  async function searchOrgs() {
    if (orgQuery.trim().length < 3) return fail(t("signup.org.searchHint"));
    await run(async () => {
      setOrgResults(await searchOrganizations(orgQuery.trim()));
    });
  }

  function toggleModule(id: ModuleId) {
    if (id === "IPMS_CORE") return;
    const has = draft.modules.includes(id);
    update({ modules: has ? draft.modules.filter((m) => m !== id) : [...draft.modules, id] });
  }

  async function finish() {
    if (!draft.category) return fail(t("signup.errors.required"));
    await run(async () => {
      await completeSignup({
        account: {
          firstName: draft.firstName.trim(),
          lastName: draft.lastName.trim(),
          email: draft.email.trim(),
          password
        },
        category: draft.category!,
        personalType: draft.personalType,
        mode: draft.mode,
        organizationId: draft.organizationId,
        organizationName: draft.organizationName,
        modules: draft.modules
      });
      const user = await login(draft.email.trim(), password);
      clearDraft();
      navigate(landingForRoles(user.roles), { replace: true });
    });
  }

  const personalOptions: PersonalAccountType[] = ["TENANT_RENTER", "PROPERTY_OWNER", "VENDOR", "MAINTENANCE"];
  const companyOptions: CompanyType[] = ["LANDLORD_PROPERTY_OWNER", "HOA", "REAL_ESTATE", "VENDOR", "MAINTENANCE"];

  return (
    <div className="flex min-h-screen items-center justify-center bg-gradient-to-br from-[rgb(var(--surface-muted))] via-[rgb(var(--surface))] to-teal-50 p-6 dark:to-teal-950/40">
      <Card className="w-full max-w-xl ring-1 ring-[rgb(var(--border))]">
        <CardHeader>
          <div className="flex items-start justify-between gap-2">
            <div>
              <CardTitle className="text-xl">{t("signup.title")}</CardTitle>
              <p className="mt-1 text-xs text-[rgb(var(--text-muted))]">{t("signup.subtitle")}</p>
            </div>
            <ThemeToggle />
          </div>
          <ol className="mt-4 flex gap-1" aria-label={t("signup.progress")}>
            {STEPS.map((s, i) => (
              <li
                key={s}
                className={cn(
                  "h-1.5 flex-1 rounded-full",
                  i <= stepIndex ? "bg-teal-600 dark:bg-teal-400" : "bg-[rgb(var(--border))]"
                )}
              />
            ))}
          </ol>
          <p className="mt-2 text-[11px] font-medium text-[rgb(var(--text-muted))]">
            {t("signup.stepOf")} {stepIndex + 1} / {STEPS.length} · {t(`signup.steps.${draft.step}`)}
          </p>
        </CardHeader>

        <CardContent className="space-y-5">
          {err && <Alert tone="danger">{err}</Alert>}

          {draft.step === "account" && (
            <form
              className="grid gap-4 sm:grid-cols-2"
              onSubmit={(e) => {
                e.preventDefault();
                void nextFromAccount();
              }}
            >
              <div>
                <Label htmlFor="su-first">{t("signup.account.firstName")}</Label>
                <Input id="su-first" autoComplete="given-name" value={draft.firstName} onChange={(e) => update({ firstName: e.target.value })} />
              </div>
              <div>
                <Label htmlFor="su-last">{t("signup.account.lastName")}</Label>
                <Input id="su-last" autoComplete="family-name" value={draft.lastName} onChange={(e) => update({ lastName: e.target.value })} />
              </div>
              <div className="sm:col-span-2">
                <Label htmlFor="su-email">{t("signup.account.email")}</Label>
                <Input id="su-email" type="email" autoComplete="email" value={draft.email} onChange={(e) => update({ email: e.target.value })} />
              </div>
              <div>
                <Label htmlFor="su-country">{t("signup.account.country")}</Label>
                <Select id="su-country" value={draft.phoneCountryIso} onChange={(e) => update({ phoneCountryIso: e.target.value })}>
                  <option value="US">United States (+1)</option>
                  <option value="TR">Türkiye (+90)</option>
                </Select>
              </div>
              <div>
                <Label htmlFor="su-phone">{t("signup.account.phone")}</Label>
                <Input id="su-phone" type="tel" autoComplete="tel" value={draft.phone} onChange={(e) => update({ phone: e.target.value })} />
              </div>
              <div>
                <Label htmlFor="su-pass">{t("signup.account.password")}</Label>
                <Input id="su-pass" type="password" autoComplete="new-password" value={password} onChange={(e) => setPassword(e.target.value)} />
              </div>
              <div>
                <Label htmlFor="su-pass2">{t("signup.account.confirmPassword")}</Label>
                <Input id="su-pass2" type="password" autoComplete="new-password" value={confirm} onChange={(e) => setConfirm(e.target.value)} />
              </div>
              <p className="sm:col-span-2 text-xs text-[rgb(var(--text-muted))]">{t("signup.account.hint")}</p>
              <div className="sm:col-span-2 flex justify-end gap-2">
                <Link to="/login" className="self-center text-sm text-teal-800 hover:underline dark:text-teal-300">
                  {t("signup.backToLogin")}
                </Link>
                <Button type="submit" isLoading={busy}>{t("signup.next")}</Button>
              </div>
            </form>
          )}

          {draft.step === "verify" && (
            <div className="space-y-4">
              <p className="text-sm text-[rgb(var(--text))]">{t("signup.verify.subtitle")}</p>
              <div>
                <Label htmlFor="su-code-email">{t("signup.verify.emailCode")}</Label>
                <Input id="su-code-email" inputMode="numeric" value={codeEmail} onChange={(e) => setCodeEmail(e.target.value)} />
              </div>
              <div>
                <Label htmlFor="su-code-mobile">{t("signup.verify.mobileCode")}</Label>
                <Input id="su-code-mobile" inputMode="numeric" value={codeMobile} onChange={(e) => setCodeMobile(e.target.value)} />
              </div>
              <p className="text-xs text-[rgb(var(--text-muted))]">{t("signup.verify.mockHint")}</p>
              <Footer onBack={() => goTo("account")} onNext={() => void nextFromVerify()} busy={busy} t={t} />
            </div>
          )}

          {draft.step === "category" && (
            <div className="space-y-3">
              <p className="text-sm text-[rgb(var(--text))]">{t("signup.category.title")}</p>
              {(["PERSONAL", "ORGANIZATION"] as AccountCategory[]).map((c) => (
                <label
                  key={c}
                  className={cn(
                    "flex cursor-pointer items-start gap-3 rounded-xl border p-4 transition",
                    draft.category === c ? "border-teal-600 bg-teal-500/5" : "border-[rgb(var(--border))] hover:border-teal-400/60"
                  )}
                >
                  <input
                    type="radio"
                    name="category"
                    className="mt-1"
                    checked={draft.category === c}
                    onChange={() => update({ category: c })}
                  />
                  <span>
                    <span className="block text-sm font-semibold text-[rgb(var(--text))]">{t(`signup.category.${c.toLowerCase()}`)}</span>
                    <span className="block text-xs text-[rgb(var(--text-muted))]">{t(`signup.category.${c.toLowerCase()}Desc`)}</span>
                  </span>
                </label>
              ))}
              <Footer onBack={() => goTo("verify")} onNext={() => void nextFromCategory()} busy={busy} t={t} />
            </div>
          )}

          {draft.step === "details" && draft.category === "PERSONAL" && (
            <div className="space-y-4">
              <PersonalTypePicker value={draft.personalType} options={personalOptions} onChange={(v) => update({ personalType: v })} t={t} />
              <Footer onBack={() => goTo("category")} onNext={() => void nextFromDetails()} busy={busy} t={t} />
            </div>
          )}

          {draft.step === "details" && draft.category === "ORGANIZATION" && (
            <div className="space-y-4">
              <fieldset className="space-y-2">
                <legend className="text-sm font-semibold text-[rgb(var(--text))]">{t("signup.org.modeTitle")}</legend>
                {(["NEW", "INVITE", "REQUEST"] as OrganizationMode[]).map((m) => (
                  <label key={m} className="flex items-center gap-2 text-sm">
                    <input type="radio" name="org-mode" checked={draft.mode === m} onChange={() => update({ mode: m })} />
                    {t(`signup.org.mode${m[0]}${m.slice(1).toLowerCase()}`)}
                  </label>
                ))}
              </fieldset>

              {draft.mode === "NEW" && (
                <div className="grid gap-4 sm:grid-cols-2">
                  <div>
                    <Label htmlFor="su-company-type">{t("signup.org.companyType")}</Label>
                    <Select id="su-company-type" value={draft.companyType} onChange={(e) => update({ companyType: e.target.value as CompanyType })}>
                      {companyOptions.map((c) => (
                        <option key={c} value={c}>{t(`signup.companyType.${c}`)}</option>
                      ))}
                    </Select>
                  </div>
                  <div>
                    <Label htmlFor="su-legal">{t("signup.org.legalName")}</Label>
                    <Input id="su-legal" value={draft.companyLegalName} onChange={(e) => update({ companyLegalName: e.target.value })} />
                  </div>
                  <div>
                    <Label htmlFor="su-short">{t("signup.org.workspaceShortCode")}</Label>
                    <Input id="su-short" value={draft.workspaceShortCode} onChange={(e) => update({ workspaceShortCode: e.target.value })} />
                  </div>
                  <div>
                    <Label htmlFor="su-cemail">{t("signup.org.companyEmail")}</Label>
                    <Input id="su-cemail" type="email" value={draft.companyEmail} onChange={(e) => update({ companyEmail: e.target.value })} />
                  </div>
                  <div>
                    <Label htmlFor="su-cphone">{t("signup.org.companyPhone")}</Label>
                    <Input id="su-cphone" type="tel" value={draft.companyPhone} onChange={(e) => update({ companyPhone: e.target.value })} />
                  </div>
                  <div className="sm:col-span-2">
                    <Label htmlFor="su-addr">{t("signup.org.address")}</Label>
                    <Input id="su-addr" value={draft.addressLine1} onChange={(e) => update({ addressLine1: e.target.value })} />
                  </div>
                  <div>
                    <Label htmlFor="su-city">{t("signup.org.city")}</Label>
                    <Input id="su-city" value={draft.city} onChange={(e) => update({ city: e.target.value })} />
                  </div>
                  <div className="grid grid-cols-2 gap-2">
                    <div>
                      <Label htmlFor="su-state">{t("signup.org.state")}</Label>
                      <Input id="su-state" value={draft.state} onChange={(e) => update({ state: e.target.value })} />
                    </div>
                    <div>
                      <Label htmlFor="su-zip">{t("signup.org.zip")}</Label>
                      <Input id="su-zip" value={draft.zipCode} onChange={(e) => update({ zipCode: e.target.value })} />
                    </div>
                  </div>
                  <p className="sm:col-span-2 text-xs text-[rgb(var(--text-muted))]">{t("signup.org.newRoleHint")}</p>
                </div>
              )}

              {draft.mode === "INVITE" && (
                <div className="space-y-4">
                  <div>
                    <Label htmlFor="su-invite">{t("signup.org.inviteCode")}</Label>
                    <Input id="su-invite" value={draft.inviteCode} onChange={(e) => update({ inviteCode: e.target.value })} />
                  </div>
                  <PersonalTypePicker value={draft.personalType} options={personalOptions} onChange={(v) => update({ personalType: v })} t={t} />
                </div>
              )}

              {draft.mode === "REQUEST" && (
                <div className="space-y-4">
                  <div className="flex gap-2">
                    <Input
                      aria-label={t("signup.org.searchLabel")}
                      placeholder={t("signup.org.searchLabel")}
                      value={orgQuery}
                      onChange={(e) => setOrgQuery(e.target.value)}
                      onKeyDown={(e) => {
                        if (e.key === "Enter") {
                          e.preventDefault();
                          void searchOrgs();
                        }
                      }}
                    />
                    <Button type="button" variant="secondary" onClick={() => void searchOrgs()} isLoading={busy}>
                      {t("signup.org.search")}
                    </Button>
                  </div>
                  <ul className="space-y-2">
                    {orgResults.length === 0 && <li className="text-xs text-[rgb(var(--text-muted))]">{t("signup.org.noResults")}</li>}
                    {orgResults.map((o) => (
                      <li key={o.organizationId}>
                        <button
                          type="button"
                          onClick={() => update({ organizationId: o.organizationId, organizationName: o.name })}
                          className={cn(
                            "flex w-full items-center justify-between rounded-xl border px-3 py-2 text-left text-sm",
                            draft.organizationId === o.organizationId ? "border-teal-600 bg-teal-500/5" : "border-[rgb(var(--border))]"
                          )}
                        >
                          <span>{o.name}</span>
                          <span className="font-mono text-[11px] text-[rgb(var(--text-muted))]">{o.code}</span>
                        </button>
                      </li>
                    ))}
                  </ul>
                  <PersonalTypePicker value={draft.personalType} options={personalOptions} onChange={(v) => update({ personalType: v })} t={t} />
                </div>
              )}

              <Footer onBack={() => goTo("category")} onNext={() => void nextFromDetails()} busy={busy} t={t} />
            </div>
          )}

          {draft.step === "modules" && (
            <div className="space-y-4">
              <div>
                <h2 className="text-sm font-semibold text-[rgb(var(--text))]">{t("signup.modules.title")}</h2>
                <p className="text-xs text-[rgb(var(--text-muted))]">{t("signup.modules.subtitle")}</p>
              </div>
              <ul className="space-y-2">
                {MODULE_LIST.map((m) => {
                  const checked = draft.modules.includes(m.id);
                  const locked = m.id === "IPMS_CORE";
                  return (
                    <li key={m.id}>
                      <label
                        className={cn(
                          "flex cursor-pointer items-center justify-between gap-3 rounded-xl border px-3 py-2.5",
                          checked ? "border-teal-600 bg-teal-500/5" : "border-[rgb(var(--border))]",
                          locked && "cursor-default"
                        )}
                      >
                        <span className="flex items-center gap-3">
                          <input type="checkbox" checked={checked} disabled={locked} onChange={() => toggleModule(m.id)} />
                          <span>
                            <span className="block text-sm font-medium text-[rgb(var(--text))]">{t(`modules.${m.key}.name`)}</span>
                            <span className="block text-xs text-[rgb(var(--text-muted))]">{t(`modules.${m.key}.description`)}</span>
                          </span>
                        </span>
                        <span className="shrink-0 text-xs font-semibold text-[rgb(var(--text))]">
                          {m.monthlyCents === 0 ? t("signup.modules.included") : `${formatMonthlyPrice(m.monthlyCents)}${t("modules.perMonthShort")}`}
                        </span>
                      </label>
                    </li>
                  );
                })}
              </ul>
              <div className="flex items-center justify-between rounded-xl bg-[rgb(var(--surface-muted))] px-3 py-2 text-sm">
                <span className="text-[rgb(var(--text-muted))]">{t("signup.modules.total")}</span>
                <span className="font-semibold text-[rgb(var(--text))]">
                  {formatMonthlyPrice(monthlyTotal)}
                  {t("modules.perMonthShort")}
                </span>
              </div>
              <Footer onBack={() => goTo("details")} onNext={() => goTo("review")} busy={busy} t={t} />
            </div>
          )}

          {draft.step === "review" && (
            <div className="space-y-4">
              <dl className="grid grid-cols-[auto_1fr] gap-x-4 gap-y-2 text-sm">
                <dt className="text-[rgb(var(--text-muted))]">{t("signup.review.name")}</dt>
                <dd>{draft.firstName} {draft.lastName}</dd>
                <dt className="text-[rgb(var(--text-muted))]">{t("signup.review.email")}</dt>
                <dd>{draft.email}</dd>
                <dt className="text-[rgb(var(--text-muted))]">{t("signup.review.accountType")}</dt>
                <dd>{draft.category ? t(`signup.category.${draft.category.toLowerCase()}`) : "—"}</dd>
                {draft.category === "ORGANIZATION" && (
                  <>
                    <dt className="text-[rgb(var(--text-muted))]">{t("signup.review.organization")}</dt>
                    <dd>{draft.organizationName || draft.companyLegalName || "—"}</dd>
                  </>
                )}
                <dt className="text-[rgb(var(--text-muted))]">{t("signup.review.modules")}</dt>
                <dd>{draft.modules.map((id) => t(`modules.${MODULES[id].key}.name`)).join(", ")}</dd>
                <dt className="text-[rgb(var(--text-muted))]">{t("signup.modules.total")}</dt>
                <dd className="font-semibold">{formatMonthlyPrice(monthlyTotal)}{t("modules.perMonthShort")}</dd>
              </dl>
              <p className="text-xs text-[rgb(var(--text-muted))]">{t("signup.review.note")}</p>
              <div className="flex justify-between gap-2">
                <Button type="button" variant="ghost" onClick={() => goTo("modules")} disabled={busy}>
                  {t("signup.back")}
                </Button>
                <Button type="button" onClick={() => void finish()} isLoading={busy}>
                  {t("signup.finish")}
                </Button>
              </div>
            </div>
          )}
        </CardContent>
      </Card>
    </div>
  );
}

function PersonalTypePicker({
  value,
  options,
  onChange,
  t
}: {
  value?: PersonalAccountType;
  options: PersonalAccountType[];
  onChange: (v: PersonalAccountType) => void;
  t: (key: string) => string;
}) {
  return (
    <fieldset className="space-y-2">
      <legend className="text-sm font-semibold text-[rgb(var(--text))]">{t("signup.personalType.title")}</legend>
      {options.map((o) => (
        <label
          key={o}
          className={cn(
            "flex cursor-pointer items-start gap-3 rounded-xl border p-3",
            value === o ? "border-teal-600 bg-teal-500/5" : "border-[rgb(var(--border))]"
          )}
        >
          <input type="radio" name="personal-type" className="mt-1" checked={value === o} onChange={() => onChange(o)} />
          <span>
            <span className="block text-sm font-medium text-[rgb(var(--text))]">{t(`signup.personalType.${o}`)}</span>
            <span className="block text-xs text-[rgb(var(--text-muted))]">{t(`signup.personalType.${o}Desc`)}</span>
          </span>
        </label>
      ))}
    </fieldset>
  );
}

function Footer({
  onBack,
  onNext,
  busy,
  t
}: {
  onBack: () => void;
  onNext: () => void;
  busy: boolean;
  t: (key: string) => string;
}) {
  return (
    <div className="flex justify-between gap-2">
      <Button type="button" variant="ghost" onClick={onBack} disabled={busy}>
        {t("signup.back")}
      </Button>
      <Button type="button" onClick={onNext} isLoading={busy}>
        {t("signup.next")}
      </Button>
    </div>
  );
}
