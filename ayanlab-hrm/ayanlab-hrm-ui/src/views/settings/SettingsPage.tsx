import React, { useEffect, useMemo, useState } from "react";
import {
  createBankAccount,
  createBankCard,
  deleteBankAccount,
  deleteBankCard,
  listBankAccounts,
  listBankCards,
  lookupRouting,
  type BankAccount,
  type BankAccountType,
  type BankCard
} from "../../api/services/paymentInstruments";
import {
  defaultPreferences,
  listProfileNotificationPreferences,
  NOTIFICATION_CHANNEL_KEYS,
  NOTIFICATION_EVENT_TYPES,
  saveProfileNotificationPreferences,
  type NotificationChannelKey,
  type NotificationEventType,
  type ProfileNotificationPreference,
} from "../../api/services/profileNotificationPreferences";
import { Card, CardContent, CardHeader, CardTitle } from "../../ui/components/Card";
import { Button } from "../../ui/components/Button";
import { Input } from "../../ui/components/Input";
import type { AccountSettings as AccountSettingsModel, LanguageLevel } from "../../types/settings";
import { AYANLAB_LOCALES, APP_LANGUAGE_CODES, isAppLanguage, localeOptionLabel } from "../../i18n/localeCatalog";
import { TIME_ZONE_IDS, timeZoneOptionLabel } from "../../i18n/timeZoneCatalog";
import { persistTimeZone, readTimeZone } from "../../i18n/timeZonePersistence";
import { useLanguage, useTranslations, type Language } from "../../state/i18n";
import {
  SETTINGS_TEXTS,
  FOOTER_TEXTS,
  ACCOUNT_TEXTS,
  SECURITY_TEXTS,
  APP_SETTINGS_TEXTS,
  PLAN_TEXTS,
  NOTIFICATION_TEXTS,
  TEAM_TEXTS,
  BANK_TEXTS,
  CARDS_TEXTS,
  ORG_TEXTS,
} from "./i18n";
import { useAuth } from "../../state/auth";
import { cn } from "../../lib/cn";
import { useRegisterGuide } from "../../state/infoDrawer";
import { SETTINGS_SECTION_GUIDES } from "../../ui/guides/screenGuides";

const sections = ["account", "security", "plan", "notifications", "team", "app", "bank", "cards", "org"] as const;
type SectionId = typeof sections[number];

export function SettingsPage() {
  const [active, setActive] = useState<SectionId>("account");
  const copy = useTranslations(SETTINGS_TEXTS);
  const { user } = useAuth();

  const isOrgAdmin = user?.roles.includes("ORG_ADMIN") || user?.roles.includes("PLATFORM_ADMIN");

  const sectionGuide = SETTINGS_SECTION_GUIDES[active] ?? SETTINGS_SECTION_GUIDES.account;
  useRegisterGuide({
    title: sectionGuide.title,
    content: sectionGuide.content,
    quickTips: sectionGuide.quickTips
  });

  return (
    <div className="grid gap-6 lg:grid-cols-[260px_1fr]">
      <aside className="space-y-4">
        <div>
          <div className="text-2xl font-bold">{copy.hero.title}</div>
          <div className="text-sm text-slate-500">{copy.hero.subtitle}</div>
        </div>

        <nav className="mt-2 flex flex-col gap-1">
          {sections.map((sectionId) => {
            if (sectionId === "org" && !isOrgAdmin) return null;
            return (
            <button
              key={sectionId}
              type="button"
              onClick={() => setActive(sectionId)}
              className={`flex flex-col items-start rounded-2xl px-3 py-2 text-left text-sm border ${
                active === sectionId
                  ? "border-action bg-action text-white"
                  : "border-transparent text-slate-700 hover:bg-slate-50"
              }`}
            >
              <span className="font-semibold">{copy.sections[sectionId].label}</span>
              <span className="text-xs text-slate-400 line-clamp-2">{copy.sections[sectionId].description}</span>
            </button>
          );})}
        </nav>
      </aside>

      <section className="space-y-4">
        {active === "account" && <AccountSettings />}
        {active === "security" && <SecuritySettings />}
        {active === "plan" && <PlanSettings />}
        {active === "notifications" && <NotificationSettings />}
        {active === "team" && <TeamSettings />}
        {active === "app" && <AppSettings />}
        {active === "bank" && <BankAccountsSettings />}
        {active === "cards" && <CreditCardsSettings />}
        {active === "org" && isOrgAdmin && <OrganizationSettings />}
      </section>
    </div>
  );
}

function FormFooter() {
  const copy = useTranslations(FOOTER_TEXTS);
  return (
    <div className="mt-6 flex justify-end gap-2">
      <Button variant="secondary" type="button">
        {copy.cancel}
      </Button>
      <Button type="button">{copy.save}</Button>
    </div>
  );
}

const initialAccountSettings: AccountSettingsModel = {
  profileName: "Brian Hughes",
  company: "XYZ Software",
  title: "Senior Frontend Developer",
  notes:
    "Hey! This is Brian; husband, father and gamer. I'm mostly passionate about bleeding edge tech and chocolate!",
  email: "hughes.brian@mail.com",
  phone: "121-490-33-12",
  country: "United States",
  language: "English",
  languages: [
    { code: "en", level: "native" },
    { code: "de", level: "intermediate" }
  ],
  isEmailVerified: true,
  isPhoneVerified: true,
  isDocumentsVerified: true,
  isCertificatesVerified: false,
  workPermit: "B-permit (Switzerland)",
  drivingLicense: "Category B",
  itin: "123-45-6789",
  employerId: "EMP-123456",
  ssn: "XXX-XX-1234",
  approvalStatus: "approved"
};

function AccountSettings() {
  const [account, setAccount] = useState<AccountSettingsModel>(initialAccountSettings);
  const [draft, setDraft] = useState<AccountSettingsModel>(initialAccountSettings);
  const [isEdit, setIsEdit] = useState(false);
  const [isConfirmOpen, setIsConfirmOpen] = useState(false);
  const copy = useTranslations(ACCOUNT_TEXTS);

  const updateField = <K extends keyof AccountSettingsModel>(key: K, value: AccountSettingsModel[K]) => {
    setDraft((prev) => ({ ...prev, [key]: value }));
  };

  const startEdit = () => {
    setDraft(account);
    setIsEdit(true);
  };

  const cancelEdit = () => {
    setDraft(account);
    setIsEdit(false);
  };

  const requestSave = () => {
    setIsConfirmOpen(true);
  };

  const confirmSave = () => {
    setAccount({ 
      ...draft, 
      approvalStatus: "pending_admin",
      isEmailVerified: false,
      isPhoneVerified: false,
      isDocumentsVerified: false,
      isCertificatesVerified: false
    });
    setIsEdit(false);
    setIsConfirmOpen(false);
  };

  const isPending = account.approvalStatus === "pending_admin";

  return (
    <>
      <Card>
        <CardHeader className="flex items-center justify-between">
          <div>
            <CardTitle>{copy.title}</CardTitle>
            {isPending && (
              <div className="mt-1 text-xs text-amber-700">
                {copy.pending}
              </div>
            )}
          </div>
          <div className="flex items-center gap-2">
            {isPending && (
              <span className="rounded-full border border-amber-200 bg-amber-50 px-2 py-0.5 text-[11px] font-semibold text-amber-700">
                {copy.chip}
              </span>
            )}
            {!isEdit ? (
              <Button variant="secondary" type="button" onClick={startEdit}>
                {copy.actions.edit}
              </Button>
            ) : (
              <div className="flex gap-2">
                <Button variant="secondary" type="button" onClick={cancelEdit}>
                  {copy.actions.cancel}
                </Button>
                <Button type="button" onClick={requestSave}>
                    {copy.actions.save}
                </Button>
              </div>
            )}
          </div>
        </CardHeader>
        <CardContent className="space-y-6">
          <div>
            <div className="text-sm font-semibold mb-2">{copy.profile.title}</div>
            <div className="grid gap-4 md:grid-cols-2">
              <div className="space-y-1">
                <label className="text-xs font-semibold text-slate-600">{copy.profile.name}</label>
                <Input
                  placeholder={copy.profile.namePlaceholder}
                  value={isEdit ? draft.profileName : account.profileName}
                  onChange={(e) => isEdit && updateField("profileName", e.target.value)}
                  readOnly={!isEdit}
                />
              </div>
              <div className="space-y-1">
                <label className="text-xs font-semibold text-slate-600">{copy.profile.company}</label>
                <Input
                  placeholder={copy.profile.companyPlaceholder}
                  value={isEdit ? draft.company : account.company}
                  onChange={(e) => isEdit && updateField("company", e.target.value)}
                  readOnly={!isEdit}
                />
              </div>
              <div className="space-y-1 md:col-span-2">
                <label className="text-xs font-semibold text-slate-600">{copy.profile.titleLabel}</label>
                <Input
                  placeholder={copy.profile.titlePlaceholder}
                  value={isEdit ? draft.title : account.title}
                  onChange={(e) => isEdit && updateField("title", e.target.value)}
                  readOnly={!isEdit}
                />
              </div>
              <div className="space-y-1 md:col-span-2">
                <label className="text-xs font-semibold text-slate-600">{copy.profile.notes}</label>
                <textarea
                  className="w-full rounded-2xl border border-slate-200 px-3 py-2 text-sm min-h-[100px]"
                  value={isEdit ? draft.notes : account.notes}
                  onChange={(e) => isEdit && updateField("notes", e.target.value)}
                  readOnly={!isEdit}
                />
                <p className="text-xs text-slate-400">{copy.profile.notesHint}</p>
              </div>
            </div>
          </div>

          <div>
            <div className="text-sm font-semibold mb-2">{copy.personal.title}</div>
            <div className="grid gap-4 md:grid-cols-2">
              <div className="space-y-1">
                <label className="text-xs font-semibold text-slate-600">{copy.personal.email}</label>
                <div className="flex items-center gap-2">
                  <Input
                    placeholder={copy.personal.emailPlaceholder}
                    value={isEdit ? draft.email : account.email}
                    onChange={(e) => isEdit && updateField("email", e.target.value)}
                    readOnly={!isEdit}
                  />
                  {!account.isEmailVerified && (
                    <Button
                      type="button"
                      variant="secondary"
                      size="sm"
                      onClick={() =>
                        setAccount((prev) => ({ ...prev, isEmailVerified: true }))
                      }
                    >
                      {copy.personal.verify}
                    </Button>
                  )}
                  {account.isEmailVerified && (
                    <span className="text-[11px] font-semibold text-emerald-600">{copy.personal.verified}</span>
                  )}
                </div>
              </div>
              <div className="space-y-1">
                <label className="text-xs font-semibold text-slate-600">{copy.personal.phone}</label>
                <div className="flex items-center gap-2">
                  <Input
                    placeholder={copy.personal.phonePlaceholder}
                    value={isEdit ? draft.phone : account.phone}
                    onChange={(e) => isEdit && updateField("phone", e.target.value)}
                    readOnly={!isEdit}
                  />
                  {!account.isPhoneVerified && (
                    <Button
                      type="button"
                      variant="secondary"
                      size="sm"
                      onClick={() =>
                        setAccount((prev) => ({ ...prev, isPhoneVerified: true }))
                      }
                    >
                      {copy.personal.verify}
                    </Button>
                  )}
                  {account.isPhoneVerified && (
                    <span className="text-[11px] font-semibold text-emerald-600">{copy.personal.verified}</span>
                  )}
                </div>
              </div>
              <div className="space-y-1">
                <label className="text-xs font-semibold text-slate-600">{copy.personal.country}</label>
                <Input
                  placeholder={copy.personal.countryPlaceholder}
                  value={isEdit ? draft.country : account.country}
                  onChange={(e) => isEdit && updateField("country", e.target.value)}
                  readOnly={!isEdit}
                />
              </div>
              <div className="space-y-1">
                <label className="text-xs font-semibold text-slate-600">{copy.personal.language}</label>
                <Input
                  placeholder={copy.personal.languagePlaceholder}
                  value={isEdit ? draft.language : account.language}
                  onChange={(e) => isEdit && updateField("language", e.target.value)}
                  readOnly={!isEdit}
                />
              </div>
            </div>
          </div>

          {/* Multi-language skills */}
          <div>
            <div className="text-sm font-semibold mb-2">{copy.languages.title}</div>
            <div className="space-y-2">
              {(isEdit ? draft.languages : account.languages).map((item, idx) => (
                <div key={idx} className="grid gap-2 md:grid-cols-[2fr_1.5fr]">
                  <Input
                    placeholder={copy.languages.codePlaceholder}
                    value={item.code}
                    onChange={(e) => {
                      if (!isEdit) return;
                      const next = [...draft.languages];
                      next[idx] = { ...next[idx], code: e.target.value };
                      updateField("languages", next as unknown as AccountSettingsModel["languages"]);
                    }}
                    readOnly={!isEdit}
                  />
                  <select
                    className="rounded-2xl border border-slate-200 px-3 py-2 text-sm bg-canvas"
                    value={item.level}
                    onChange={(e) => {
                      if (!isEdit) return;
                      const next = [...draft.languages];
                      next[idx] = { ...next[idx], level: e.target.value as LanguageLevel["level"] };
                      updateField("languages", next as unknown as AccountSettingsModel["languages"]);
                    }}
                    disabled={!isEdit}
                  >
                    <option value="basic">{copy.languages.levelBasic}</option>
                    <option value="intermediate">{copy.languages.levelIntermediate}</option>
                    <option value="advanced">{copy.languages.levelAdvanced}</option>
                    <option value="native">{copy.languages.levelNative}</option>
                  </select>
                </div>
              ))}
              {isEdit && (
                <Button
                  type="button"
                  variant="secondary"
                  size="sm"
                  onClick={() =>
                    updateField("languages", [
                      ...(draft.languages ?? []),
                      { code: "", level: "basic" }
                    ] as unknown as AccountSettingsModel["languages"])
                  }
                >
                  {copy.languages.add}
                </Button>
              )}
            </div>
          </div>

          {/* Additional documents & IDs */}
          <div>
            <div className="text-sm font-semibold mb-2">{copy.workLegal.title}</div>
            <div className="grid gap-4 md:grid-cols-2">
              <div className="space-y-1">
                <label className="text-xs font-semibold text-slate-600">{copy.workLegal.workPermit}</label>
                <Input
                  placeholder={copy.workLegal.workPermitPlaceholder}
                  value={isEdit ? (draft.workPermit ?? "") : (account.workPermit ?? "")}
                  onChange={(e) => isEdit && updateField("workPermit", e.target.value)}
                  readOnly={!isEdit}
                />
              </div>
              <div className="space-y-1">
                <label className="text-xs font-semibold text-slate-600">{copy.workLegal.drivingLicence}</label>
                <Input
                  placeholder={copy.workLegal.drivingLicencePlaceholder}
                  value={isEdit ? (draft.drivingLicense ?? "") : (account.drivingLicense ?? "")}
                  onChange={(e) => isEdit && updateField("drivingLicense", e.target.value)}
                  readOnly={!isEdit}
                />
              </div>
              <SensitiveField
                label={copy.workLegal.itin}
                placeholder={copy.workLegal.itinPlaceholder}
                value={isEdit ? (draft.itin ?? "") : (account.itin ?? "")}
                onChange={(v) => isEdit && updateField("itin", v as any)}
                readOnly={!isEdit}
                showLabel={copy.workLegal.show}
                hideLabel={copy.workLegal.hide}
              />
              <SensitiveField
                label={copy.workLegal.employerId}
                placeholder={copy.workLegal.employerIdPlaceholder}
                value={isEdit ? (draft.employerId ?? "") : (account.employerId ?? "")}
                onChange={(v) => isEdit && updateField("employerId", v as any)}
                readOnly={!isEdit}
                showLabel={copy.workLegal.show}
                hideLabel={copy.workLegal.hide}
              />
              <SensitiveField
                label={copy.workLegal.ssn}
                placeholder={copy.workLegal.ssnPlaceholder}
                value={isEdit ? (draft.ssn ?? "") : (account.ssn ?? "")}
                onChange={(v) => isEdit && updateField("ssn", v as any)}
                readOnly={!isEdit}
                showLabel={copy.workLegal.show}
                hideLabel={copy.workLegal.hide}
              />
            </div>
          </div>
        </CardContent>
      </Card>

      {isConfirmOpen && (
        <div className="fixed inset-0 z-40 flex items-center justify-center bg-overlay/40">
          <div className="w-full max-w-md">
            <Card>
              <CardHeader>
                <CardTitle>{copy.modal.title}</CardTitle>
              </CardHeader>
              <CardContent className="space-y-4 text-sm">
                <p className="text-slate-600">
                  {copy.modal.body}
                </p>
                <div className="flex justify-end gap-2">
                  <Button variant="secondary" type="button" onClick={() => setIsConfirmOpen(false)}>
                    {copy.actions.cancel}
                  </Button>
                  <Button type="button" onClick={confirmSave}>
                    {copy.modal.submit}
                  </Button>
                </div>
              </CardContent>
            </Card>
          </div>
        </div>
      )}
    </>
  );
}

type SensitiveFieldProps = {
  label: string;
  placeholder?: string;
  value: string;
  onChange: (value: string) => void;
  readOnly?: boolean;
  showLabel: string;
  hideLabel: string;
};

function SensitiveField({ label, placeholder, value, onChange, readOnly, showLabel, hideLabel }: SensitiveFieldProps) {
  const [visible, setVisible] = useState(false);
  return (
    <div className="space-y-1">
      <label className="text-xs font-semibold text-slate-600">{label}</label>
      <div className="flex items-center gap-2">
        <Input
          type={visible ? "text" : "password"}
          placeholder={placeholder}
          value={value}
          onChange={(e) => onChange(e.target.value)}
          readOnly={readOnly}
        />
        <button
          type="button"
          className="text-xs text-slate-500 hover:text-slate-800"
          onClick={() => setVisible((v) => !v)}
        >
          {visible ? hideLabel : showLabel}
        </button>
      </div>
    </div>
  );
}

function BankAccountsSettings() {
  const copy = useTranslations(BANK_TEXTS);
  const [accounts, setAccounts] = useState<BankAccount[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const [saving, setSaving] = useState(false);
  const [bankName, setBankName] = useState("");
  const [accountName, setAccountName] = useState("");
  const [routingNumber, setRoutingNumber] = useState("");
  const [accountNumber, setAccountNumber] = useState("");
  const [accountType, setAccountType] = useState<BankAccountType>("CHECKING");
  const [currency, setCurrency] = useState("USD");
  const [nickname, setNickname] = useState("");

  const reload = async () => {
    setLoading(true);
    setError(null);
    try {
      setAccounts(await listBankAccounts());
    } catch (e) {
      setError(e instanceof Error ? e.message : "Failed to load bank accounts");
      setAccounts([]);
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    void reload();
  }, []);

  const onRoutingBlur = async () => {
    const digits = routingNumber.replace(/\D/g, "");
    if (digits.length !== 9 || bankName.trim()) return;
    try {
      const hit = await lookupRouting(digits);
      if (hit?.bankName) setBankName(hit.bankName);
    } catch {
      /* optional enrichment */
    }
  };

  const onAdd = async () => {
    setSaving(true);
    setError(null);
    try {
      await createBankAccount({
        bankName: bankName.trim(),
        accountName: accountName.trim(),
        routingNumber,
        accountNumber,
        accountType,
        currency: currency.trim() || "USD",
        nickname: nickname.trim() || undefined
      });
      setBankName("");
      setAccountName("");
      setRoutingNumber("");
      setAccountNumber("");
      setNickname("");
      setAccountType("CHECKING");
      setCurrency("USD");
      await reload();
    } catch (e) {
      setError(e instanceof Error ? e.message : "Failed to add bank account");
    } finally {
      setSaving(false);
    }
  };

  const onDelete = async (id: string) => {
    setError(null);
    try {
      await deleteBankAccount(id);
      await reload();
    } catch (e) {
      setError(e instanceof Error ? e.message : "Failed to delete bank account");
    }
  };

  return (
    <Card>
      <CardHeader>
        <CardTitle>{copy.title}</CardTitle>
      </CardHeader>
      <CardContent className="space-y-4 text-sm">
        <div className="space-y-2 max-w-2xl">
          <div className="text-xs font-semibold text-slate-600">{copy.addTitle}</div>
          <div className="grid gap-2 md:grid-cols-2">
            <Input placeholder={copy.bankName} value={bankName} onChange={(e) => setBankName(e.target.value)} />
            <Input
              placeholder={copy.accountName}
              value={accountName}
              onChange={(e) => setAccountName(e.target.value)}
            />
            <Input
              placeholder={copy.routingNumber}
              inputMode="numeric"
              value={routingNumber}
              onChange={(e) => setRoutingNumber(e.target.value)}
              onBlur={() => void onRoutingBlur()}
            />
            <Input
              placeholder={copy.accountNumber}
              inputMode="numeric"
              value={accountNumber}
              onChange={(e) => setAccountNumber(e.target.value)}
            />
            <select
              className="rounded-xl border border-slate-200 bg-canvas px-3 py-2 text-sm"
              value={accountType}
              onChange={(e) => setAccountType(e.target.value as BankAccountType)}
              aria-label={copy.accountType}
            >
              <option value="CHECKING">{copy.checking}</option>
              <option value="SAVINGS">{copy.savings}</option>
            </select>
            <Input placeholder={copy.currency} value={currency} onChange={(e) => setCurrency(e.target.value)} />
            <Input
              placeholder={copy.nickname}
              value={nickname}
              onChange={(e) => setNickname(e.target.value)}
              className="md:col-span-2"
            />
          </div>
          <div className="flex justify-end">
            <Button type="button" size="sm" disabled={saving} onClick={() => void onAdd()}>
              {copy.add}
            </Button>
          </div>
        </div>

        {error && <div className="text-xs text-red-600">{error}</div>}
        {loading ? (
          <div className="text-xs text-slate-500">Loading…</div>
        ) : (
          <div className="mt-4 border border-slate-200 rounded-2xl overflow-hidden">
            {accounts.length === 0 && (
              <div className="px-3 py-4 text-xs text-slate-500">No bank accounts yet.</div>
            )}
            {accounts.map((acc) => (
              <div
                key={acc.id}
                className="flex flex-col md:flex-row md:items-center md:justify-between gap-2 px-3 py-2 bg-canvas border-b last:border-b-0 border-slate-100"
              >
                <div>
                  <div className="text-sm font-semibold">{acc.bankName}</div>
                  <div className="text-xs text-slate-500">
                    {acc.accountName}
                    {acc.accountNumberMasked ? ` · ${acc.accountNumberMasked}` : ""}
                    {acc.accountType ? ` · ${acc.accountType}` : ""}
                  </div>
                </div>
                <div className="flex items-center gap-2 text-xs">
                  <span className="rounded-full bg-slate-50 px-2 py-0.5 border border-slate-200">
                    {acc.currency || "USD"}
                  </span>
                  <Button variant="secondary" size="xs" type="button" onClick={() => void onDelete(acc.id)}>
                    {copy.delete}
                  </Button>
                </div>
              </div>
            ))}
          </div>
        )}

        <p className="text-[11px] leading-relaxed text-slate-400 pt-2">{copy.footerLegal}</p>
      </CardContent>
    </Card>
  );
}

function CreditCardsSettings() {
  const copy = useTranslations(CARDS_TEXTS);
  const [cards, setCards] = useState<BankCard[]>([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const [saving, setSaving] = useState(false);
  const [holder, setHolder] = useState("");
  const [number, setNumber] = useState("");
  const [expiry, setExpiry] = useState("");
  const [cvv, setCvv] = useState("");

  const reload = async () => {
    setLoading(true);
    setError(null);
    try {
      setCards(await listBankCards());
    } catch (e) {
      setError(e instanceof Error ? e.message : "Failed to load cards");
      setCards([]);
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    void reload();
  }, []);

  const formatCardNumber = (raw: string) => {
    const digits = raw.replace(/\D/g, "").slice(0, 19);
    return digits.replace(/(\d{4})(?=\d)/g, "$1 ").trim();
  };

  const onAdd = async () => {
    const digits = number.replace(/\D/g, "");
    const match = expiry.trim().match(/^(\d{1,2})\s*\/\s*(\d{2}|\d{4})$/);
    if (!match) {
      setError("Expiry must be MM/YY");
      return;
    }
    setSaving(true);
    setError(null);
    try {
      await createBankCard({
        cardholderName: holder.trim(),
        cardNumber: digits,
        expiryMonth: Number(match[1]),
        expiryYear: Number(match[2]),
        cvv: cvv.replace(/\D/g, "") || undefined
      });
      setHolder("");
      setNumber("");
      setExpiry("");
      setCvv("");
      await reload();
    } catch (e) {
      setError(e instanceof Error ? e.message : "Failed to add card");
    } finally {
      setSaving(false);
    }
  };

  const onDelete = async (id: string) => {
    setError(null);
    try {
      await deleteBankCard(id);
      await reload();
    } catch (e) {
      setError(e instanceof Error ? e.message : "Failed to delete card");
    }
  };

  const formatExpiry = (month?: number, year?: number) => {
    if (!month || !year) return "";
    const yy = String(year).slice(-2);
    return `${String(month).padStart(2, "0")}/${yy}`;
  };

  return (
    <Card>
      <CardHeader>
        <CardTitle>{copy.title}</CardTitle>
      </CardHeader>
      <CardContent className="space-y-4 text-sm">
        <div className="space-y-2 max-w-2xl">
          <div className="text-xs font-semibold text-slate-600">{copy.addTitle}</div>
          <div className="grid gap-2 md:grid-cols-2">
            <Input placeholder={copy.holder} value={holder} onChange={(e) => setHolder(e.target.value)} />
            <Input
              placeholder={copy.number}
              inputMode="numeric"
              autoComplete="cc-number"
              value={number}
              onChange={(e) => setNumber(formatCardNumber(e.target.value))}
            />
            <Input
              placeholder={copy.expiry}
              inputMode="numeric"
              autoComplete="cc-exp"
              value={expiry}
              onChange={(e) => setExpiry(e.target.value)}
            />
            <Input
              placeholder={copy.cvv}
              inputMode="numeric"
              autoComplete="cc-csc"
              value={cvv}
              onChange={(e) => setCvv(e.target.value.replace(/\D/g, "").slice(0, 4))}
            />
          </div>
          <div className="flex justify-end">
            <Button type="button" size="sm" disabled={saving} onClick={() => void onAdd()}>
              {copy.add}
            </Button>
          </div>
        </div>

        {error && <div className="text-xs text-red-600">{error}</div>}
        {loading ? (
          <div className="text-xs text-slate-500">Loading…</div>
        ) : (
          <div className="mt-4 border border-slate-200 rounded-2xl overflow-hidden">
            {cards.length === 0 && (
              <div className="px-3 py-4 text-xs text-slate-500">No cards yet.</div>
            )}
            {cards.map((card) => (
              <div
                key={card.id}
                className="flex flex-col md:flex-row md:items-center md:justify-between gap-2 px-3 py-2 bg-canvas border-b last:border-b-0 border-slate-100"
              >
                <div>
                  <div className="text-sm font-semibold">
                    {card.brand || "Card"} •••• {card.lastFour}
                  </div>
                  <div className="text-xs text-slate-500">
                    {card.cardholderName} · {copy.expires} {formatExpiry(card.expiryMonth, card.expiryYear)}
                  </div>
                </div>
                <div className="flex items-center gap-2 text-xs">
                  <Button variant="secondary" size="xs" type="button" onClick={() => void onDelete(card.id)}>
                    {copy.delete}
                  </Button>
                </div>
              </div>
            ))}
          </div>
        )}

        <p className="text-[11px] leading-relaxed text-slate-400 pt-2">{copy.footerLegal}</p>
      </CardContent>
    </Card>
  );
}

function OrganizationSettings() {
  const copy = useTranslations(ORG_TEXTS);
  const [isVerified, setIsVerified] = useState(true);
  const statusSuffix = isVerified ? copy.verified : copy.unverified;

  return (
    <Card>
      <CardHeader>
        <CardTitle>{copy.title}</CardTitle>
      </CardHeader>
      <CardContent className="space-y-4 text-sm">
        {isVerified ? (
          <div className="text-xs text-emerald-700 bg-emerald-50 border border-emerald-100 rounded-2xl px-3 py-2">
            {copy.verifiedBanner}
          </div>
        ) : (
          <div className="text-xs text-amber-700 bg-amber-50 border border-amber-100 rounded-2xl px-3 py-2">
            {copy.pendingBanner}
          </div>
        )}

        <div className="grid gap-4 md:grid-cols-2">
          <div className="space-y-1">
            <label className="text-xs font-semibold text-slate-600">
              {copy.name} {statusSuffix}
            </label>
            <Input
              defaultValue="Acme Staffing AG"
              onChange={() => setIsVerified(false)}
            />
          </div>
          <div className="space-y-1">
            <label className="text-xs font-semibold text-slate-600">
              {copy.legalType} {statusSuffix}
            </label>
            <Input
              defaultValue="AG"
              onChange={() => setIsVerified(false)}
            />
          </div>
          <div className="space-y-1">
            <label className="text-xs font-semibold text-slate-600">
              {copy.vat} {statusSuffix}
            </label>
            <Input
              defaultValue="CHE-123.456.789"
              onChange={() => setIsVerified(false)}
            />
          </div>
          <div className="space-y-1">
            <label className="text-xs font-semibold text-slate-600">
              {copy.address} {statusSuffix}
            </label>
            <Input
              defaultValue="Main Street 1, 8000 Zurich"
              onChange={() => setIsVerified(false)}
            />
          </div>
        </div>

        <FormFooter />
      </CardContent>
    </Card>
  );
}

function SecurityToggle({ label, description, defaultChecked }: { label: string; description: string; defaultChecked?: boolean }) {
  return (
    <div className="flex items-start justify-between gap-3 py-2">
      <div>
        <div className="text-sm font-medium text-slate-800">{label}</div>
        <div className="text-xs text-slate-500">{description}</div>
      </div>
      <label className="inline-flex items-center cursor-pointer">
        <input type="checkbox" defaultChecked={defaultChecked} className="sr-only" />
        <span className="h-5 w-9 rounded-full bg-slate-200 relative transition-colors peer-checked:bg-action">
          <span className="absolute left-0.5 top-0.5 h-4 w-4 rounded-full bg-canvas shadow transition-transform" />
        </span>
      </label>
    </div>
  );
}

function passwordStrength(value: string) {
  let score = 0;
  if (value.length >= 8) score += 1;
  if (/[A-Z]/.test(value)) score += 1;
  if (/[0-9]/.test(value)) score += 1;
  if (/[^A-Za-z0-9]/.test(value)) score += 1;
  return score;
}

function SecuritySettings() {
  const copy = useTranslations(SECURITY_TEXTS);
  const [current, setCurrent] = useState("");
  const [next, setNext] = useState("");
  const [repeat, setRepeat] = useState("");
  const [deleteConfirm, setDeleteConfirm] = useState("");
  const [notice, setNotice] = useState<string | null>(null);

  const strength = passwordStrength(next);
  const strengthLabel =
    strength <= 0
      ? ""
      : strength === 1
        ? copy.password.strengthWeak
        : strength === 2
          ? copy.password.strengthFair
          : strength === 3
            ? copy.password.strengthGood
            : copy.password.strengthStrong;
  const mismatch = repeat.length > 0 && next !== repeat;
  const passwordReady =
    current.length >= 8 && next.length >= 8 && next === repeat && strength >= 2;
  const deleteReady = deleteConfirm.trim().toUpperCase() === "DELETE";

  return (
    <div className="space-y-4">
      <Card>
        <CardHeader>
          <CardTitle>{copy.title}</CardTitle>
        </CardHeader>
        <CardContent className="space-y-6">
          <div>
            <div className="text-sm font-semibold mb-2">{copy.password.title}</div>
            <p className="text-xs text-slate-500 mb-3">{copy.password.hint}</p>
            <div className="space-y-3 max-w-md">
              <div className="space-y-1">
                <label className="text-xs font-semibold text-slate-600">{copy.password.current}</label>
                <Input
                  type="password"
                  value={current}
                  onChange={(e) => setCurrent(e.target.value)}
                  placeholder={copy.password.current}
                />
                <button
                  type="button"
                  className="text-xs font-medium text-fuchsia-700 hover:underline"
                  onClick={() => setNotice(copy.notices.forgotDemo)}
                >
                  {copy.password.forgot}
                </button>
              </div>
              <div className="space-y-1">
                <label className="text-xs font-semibold text-slate-600">{copy.password.new}</label>
                <Input
                  type="password"
                  value={next}
                  onChange={(e) => setNext(e.target.value)}
                  placeholder={copy.password.new}
                />
                {next.length > 0 && (
                  <div className="space-y-1">
                    <div className="h-1.5 overflow-hidden rounded-full bg-slate-100">
                      <div
                        className={cn(
                          "h-full transition-all",
                          strength <= 1 && "bg-error",
                          strength === 2 && "bg-amber-500",
                          strength >= 3 && "bg-success"
                        )}
                        style={{ width: `${Math.max(12, (strength / 4) * 100)}%` }}
                      />
                    </div>
                    <div className="text-[11px] text-slate-500">{strengthLabel}</div>
                  </div>
                )}
              </div>
              <div className="space-y-1">
                <label className="text-xs font-semibold text-slate-600">{copy.password.repeat}</label>
                <Input
                  type="password"
                  value={repeat}
                  onChange={(e) => setRepeat(e.target.value)}
                  placeholder={copy.password.repeat}
                />
                {mismatch && (
                  <div className="text-[11px] text-red-600">{copy.password.mismatch}</div>
                )}
              </div>
              <Button
                type="button"
                disabled={!passwordReady}
                onClick={() => {
                  setNotice(copy.notices.passwordUpdated);
                  setCurrent("");
                  setNext("");
                  setRepeat("");
                }}
              >
                {copy.password.apply}
              </Button>
            </div>
          </div>

          <div>
            <div className="text-sm font-semibold mb-2">{copy.preferences.title}</div>
            <div className="space-y-2 max-w-xl">
              <SecurityToggle
                label={copy.preferences.twoStep.label}
                description={copy.preferences.twoStep.description}
                defaultChecked
              />
              <SecurityToggle
                label={copy.preferences.rotate.label}
                description={copy.preferences.rotate.description}
              />
            </div>
          </div>

          {notice && <div className="text-xs text-emerald-700">{notice}</div>}
          <FormFooter />
        </CardContent>
      </Card>

      <Card>
        <CardHeader>
          <CardTitle>{copy.delete.title}</CardTitle>
        </CardHeader>
        <CardContent className="space-y-4 max-w-lg">
          <div>
            <div className="text-base font-semibold text-slate-900">{copy.delete.heading}</div>
            <p className="mt-1 text-sm text-slate-600">{copy.delete.body}</p>
            <p className="mt-1 text-xs text-slate-400">{copy.delete.hint}</p>
          </div>
          <div className="space-y-1">
            <label className="text-xs font-semibold text-slate-600">{copy.delete.confirmLabel}</label>
            <Input
              value={deleteConfirm}
              onChange={(e) => setDeleteConfirm(e.target.value)}
              placeholder="DELETE"
            />
          </div>
          <div className="flex flex-wrap gap-2">
            <Button
              type="button"
              variant="secondary"
              onClick={() => {
                setDeleteConfirm("");
                setNotice(copy.notices.accountKept);
              }}
            >
              {copy.delete.keep}
            </Button>
            <Button
              type="button"
              disabled={!deleteReady}
              className="bg-error hover:bg-error/90 disabled:bg-slate-200"
              onClick={() => {
                setNotice(copy.notices.accountDeleteRequested);
                setDeleteConfirm("");
              }}
            >
              {copy.delete.delete}
            </Button>
          </div>
        </CardContent>
      </Card>
    </div>
  );
}

function PlanSettings() {
  const copy = useTranslations(PLAN_TEXTS);
  return (
    <Card>
      <CardHeader>
        <CardTitle>{copy.title}</CardTitle>
      </CardHeader>
      <CardContent className="space-y-4 text-sm">
        <p className="text-slate-600">{copy.description}</p>
        <div className="rounded-2xl border border-slate-200 p-4 flex items-center justify-between">
          <div>
            <div className="text-sm font-semibold">{copy.planName}</div>
            <div className="text-xs text-slate-500">{copy.planDetail}</div>
          </div>
          <div className="text-right">
            <div className="text-base font-semibold">{copy.price}</div>
            <Button variant="secondary" className="mt-2 text-xs">{copy.changePlan}</Button>
          </div>
        </div>
        <FormFooter />
      </CardContent>
    </Card>
  );
}

function NotificationSettings() {
  const copy = useTranslations(NOTIFICATION_TEXTS);
  const footer = useTranslations(FOOTER_TEXTS);
  const [rows, setRows] = useState<ProfileNotificationPreference[]>(() => defaultPreferences());
  const [baseline, setBaseline] = useState<ProfileNotificationPreference[]>(() => defaultPreferences());
  const [loading, setLoading] = useState(true);
  const [saving, setSaving] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [savedMsg, setSavedMsg] = useState<string | null>(null);

  useEffect(() => {
    let cancelled = false;
    (async () => {
      setLoading(true);
      setError(null);
      try {
        const data = await listProfileNotificationPreferences();
        if (cancelled) return;
        setRows(data);
        setBaseline(data);
      } catch (e) {
        if (cancelled) return;
        setError(e instanceof Error ? e.message : copy.loadError);
        const fallback = defaultPreferences();
        setRows(fallback);
        setBaseline(fallback);
      } finally {
        if (!cancelled) setLoading(false);
      }
    })();
    return () => {
      cancelled = true;
    };
  }, [copy.loadError]);

  const toggle = (eventType: NotificationEventType, channel: NotificationChannelKey) => {
    setSavedMsg(null);
    setRows((prev) =>
      prev.map((row) =>
        row.eventType === eventType ? { ...row, [channel]: !row[channel] } : row
      )
    );
  };

  const onCancel = () => {
    setRows(baseline);
    setError(null);
    setSavedMsg(null);
  };

  const onSave = async () => {
    setSaving(true);
    setError(null);
    setSavedMsg(null);
    try {
      const saved = await saveProfileNotificationPreferences(rows);
      setRows(saved);
      setBaseline(saved);
      setSavedMsg(copy.saved);
    } catch (e) {
      setError(e instanceof Error ? e.message : copy.saveError);
    } finally {
      setSaving(false);
    }
  };

  return (
    <Card>
      <CardHeader>
        <CardTitle>{copy.title}</CardTitle>
      </CardHeader>
      <CardContent className="space-y-4 text-sm">
        <p className="text-slate-600">{copy.description}</p>

        {loading ? (
          <div className="text-xs text-slate-500">{copy.loading}</div>
        ) : (
          <div className="overflow-x-auto border border-slate-200 rounded-2xl">
            <table className="min-w-full text-sm">
              <thead>
                <tr className="bg-slate-50 text-left text-xs font-semibold text-slate-600">
                  <th className="px-3 py-2.5 font-semibold">{copy.eventColumn}</th>
                  {NOTIFICATION_CHANNEL_KEYS.map((channel) => (
                    <th key={channel} className="px-3 py-2.5 text-center font-semibold whitespace-nowrap">
                      {copy.channels[channel]}
                    </th>
                  ))}
                </tr>
              </thead>
              <tbody className="divide-y divide-slate-100 bg-canvas">
                {NOTIFICATION_EVENT_TYPES.map((eventType) => {
                  const row = rows.find((r) => r.eventType === eventType) ?? {
                    eventType,
                    sms: false,
                    email: false,
                    pullNotification: false,
                    internalMessage: false,
                  };
                  const meta = copy.events[eventType];
                  return (
                    <tr key={eventType}>
                      <td className="px-3 py-2.5 align-top min-w-[14rem]">
                        <div className="font-medium text-slate-800">{meta.label}</div>
                        <div className="text-xs text-slate-500">{meta.description}</div>
                      </td>
                      {NOTIFICATION_CHANNEL_KEYS.map((channel) => (
                        <td key={channel} className="px-3 py-2.5 text-center align-middle">
                          <input
                            type="checkbox"
                            className="h-4 w-4 rounded border-slate-300 text-slate-900 focus:ring-action"
                            checked={Boolean(row[channel])}
                            onChange={() => toggle(eventType, channel)}
                            aria-label={`${meta.label} — ${copy.channels[channel]}`}
                          />
                        </td>
                      ))}
                    </tr>
                  );
                })}
              </tbody>
            </table>
          </div>
        )}

        {error && <div className="text-xs text-red-600">{error}</div>}
        {savedMsg && <div className="text-xs text-emerald-700">{savedMsg}</div>}

        <div className="mt-6 flex justify-end gap-2">
          <Button variant="secondary" type="button" disabled={saving || loading} onClick={onCancel}>
            {footer.cancel}
          </Button>
          <Button type="button" disabled={saving || loading} onClick={() => void onSave()}>
            {footer.save}
          </Button>
        </div>
      </CardContent>
    </Card>
  );
}

function TeamSettings() {
  const copy = useTranslations(TEAM_TEXTS);
  const members = [
    { id: 1, name: "Dejesus Michael", email: "dejesusmichael@mail.org", role: "Admin" },
    { id: 2, name: "Mclaughlin Steele", email: "mclaughlinsteele@mail.me", role: "Admin" },
    { id: 3, name: "Laverne Dodson", email: "laverneododson@mail.ca", role: "Write" },
    { id: 4, name: "Trudy Berg", email: "trudyberg@mail.us", role: "Read" }
  ];

  return (
    <Card>
      <CardHeader>
        <CardTitle>{copy.title}</CardTitle>
      </CardHeader>
      <CardContent className="space-y-4 text-sm">
        <div className="space-y-2">
          <label className="text-xs font-semibold text-slate-600">{copy.addLabel}</label>
          <div className="flex gap-2">
            <Input placeholder={copy.emailPlaceholder} className="flex-1" />
            <Button type="button" variant="secondary">{copy.invite}</Button>
          </div>
        </div>

        <div className="divide-y divide-slate-100 border border-slate-200 rounded-2xl overflow-hidden mt-4">
          {members.map((m) => (
            <div key={m.id} className="flex items-center justify-between gap-3 px-3 py-2 bg-canvas">
              <div>
                <div className="text-sm font-semibold">{m.name}</div>
                <div className="text-xs text-slate-500">{m.email}</div>
              </div>
              <div className="flex items-center gap-2">
                <select className="rounded-xl border border-slate-200 px-2 py-1 text-xs bg-canvas" defaultValue={m.role}>
                  <option value="Admin">{copy.roles.admin}</option>
                  <option value="Write">{copy.roles.write}</option>
                  <option value="Read">{copy.roles.read}</option>
                </select>
                <button className="text-xs text-rose-600 hover:text-rose-700">{copy.remove}</button>
              </div>
            </div>
          ))}
        </div>

        <FormFooter />
      </CardContent>
    </Card>
  );
}

function AppSettings() {
  const copy = useTranslations(APP_SETTINGS_TEXTS);
  const { language, setLanguage } = useLanguage();
  const [timeZone, setTimeZone] = useState(() => readTimeZone());
  const localeBcp47 =
    AYANLAB_LOCALES.find((l) => l.code === language)?.bcp47 ?? language;

  const timeZoneOptions = useMemo(
    () =>
      TIME_ZONE_IDS.map((zone) => ({
        value: zone,
        label: timeZoneOptionLabel(zone, localeBcp47),
      })),
    [localeBcp47]
  );

  React.useEffect(() => {
    persistTimeZone(timeZone);
  }, [timeZone]);

  return (
    <Card>
      <CardHeader>
        <CardTitle>{copy.title}</CardTitle>
      </CardHeader>
      <CardContent className="space-y-4 text-sm">
        <p className="text-slate-600">{copy.description}</p>
        <div className="grid gap-4 md:grid-cols-2 max-w-2xl">
          <div className="space-y-1">
            <label className="text-xs font-semibold text-slate-600">{copy.language}</label>
            <select
              className="rounded-xl border border-slate-200 px-2 py-1 text-sm bg-canvas w-full"
              value={language}
              onChange={(e) => {
                const next = e.target.value;
                if (isAppLanguage(next)) setLanguage(next as Language);
              }}
            >
              {APP_LANGUAGE_CODES.map((code) => (
                <option key={code} value={code}>
                  {localeOptionLabel(code, language)}
                </option>
              ))}
            </select>
          </div>
          <div className="space-y-1">
            <label className="text-xs font-semibold text-slate-600">{copy.timeZone}</label>
            <select
              className="rounded-xl border border-slate-200 px-2 py-1 text-sm bg-canvas w-full"
              value={timeZone}
              onChange={(e) => setTimeZone(e.target.value)}
            >
              {timeZoneOptions.map((opt) => (
                <option key={opt.value} value={opt.value}>
                  {opt.label}
                </option>
              ))}
            </select>
          </div>
        </div>
        <FormFooter />
      </CardContent>
    </Card>
  );
}
