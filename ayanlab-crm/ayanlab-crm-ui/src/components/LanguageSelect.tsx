import { LOCALES, LOCALE_NAMES } from "../i18n/localeCatalog";
import { useT } from "../i18n/locale";

/** Language picker shown on the login screen and in the sidebar. */
export function LanguageSelect({ className }: { className?: string }) {
  const { locale, setLocale, t } = useT();
  return (
    <select
      className={className ?? "lang-select"}
      aria-label={t("common.language")}
      value={locale}
      onChange={(e) => setLocale(e.target.value as typeof locale)}
    >
      {LOCALES.map((code) => (
        <option key={code} value={code}>{LOCALE_NAMES[code]}</option>
      ))}
    </select>
  );
}
