import { LocaleProvider, useLocale, LOCALES } from "./i18n/locale";

function Shell() {
  const { locale, setLocale, t } = useLocale();
  return (
    <main style={{ fontFamily: "system-ui", padding: "2rem", maxWidth: 720 }}>
      <div style={{ display: "flex", justifyContent: "space-between", gap: 16, alignItems: "center" }}>
        <h1 style={{ margin: 0 }}>{t("app.title")}</h1>
        <label style={{ fontSize: 14 }}>
          {t("common.language")}{" "}
          <select value={locale} onChange={(e) => setLocale(e.target.value as typeof locale)}>
            {LOCALES.map((code) => (
              <option key={code} value={code}>
                {code}
              </option>
            ))}
          </select>
        </label>
      </div>
      <p>{t("app.subtitle")}</p>
      <nav style={{ display: "flex", gap: 12 }}>
        <span>{t("nav.home")}</span>
        <span>{t("nav.settings")}</span>
      </nav>
    </main>
  );
}

export default function App() {
  return (
    <LocaleProvider>
      <Shell />
    </LocaleProvider>
  );
}
