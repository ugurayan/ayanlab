import { useTranslation } from "react-i18next";

const ITEM_KEYS = ["docs", "blog", "changelog", "status"] as const;

export default function Resources() {
  const { t } = useTranslation();
  return (
    <>
      <section className="page-hero">
        <div className="wrap">
          <h1>{t("resourcesPage.title")}</h1>
          <p className="lead">{t("resourcesPage.lead")}</p>
        </div>
      </section>
      <section className="section">
        <div className="wrap res-grid">
          {ITEM_KEYS.map((k) => (
            <article className="res" key={k}>
              <h2 className="res-title">{t(`resourcesPage.items.${k}.title`)}</h2>
              <p>{t(`resourcesPage.items.${k}.body`)}</p>
              <span className="muted">{t("common.placeholderNote")}</span>
            </article>
          ))}
        </div>
      </section>
    </>
  );
}
