import { useTranslation } from "react-i18next";

type Value = { title: string; body: string };

export default function Company() {
  const { t } = useTranslation();
  const values = t("companyPage.values", { returnObjects: true }) as Value[];

  return (
    <>
      <section className="page-hero">
        <div className="wrap">
          <h1>{t("companyPage.title")}</h1>
          <p className="lead">{t("companyPage.lead")}</p>
        </div>
      </section>

      <section className="section">
        <div className="wrap product-split">
          <h2 className="h-sub">{t("companyPage.missionTitle")}</h2>
          <p className="mission">{t("companyPage.mission")}</p>
        </div>
      </section>

      <section className="section section-soft">
        <div className="wrap">
          <header className="section-head">
            <h2>{t("companyPage.valuesTitle")}</h2>
          </header>
          <div className="why-grid">
            {values.map((v) => (
              <article className="why" key={v.title}>
                <h3>{v.title}</h3>
                <p>{v.body}</p>
              </article>
            ))}
          </div>
        </div>
      </section>

      <section className="section">
        <div className="wrap company-cols">
          <div>
            <h2 className="h-sub">{t("companyPage.leadershipTitle")}</h2>
            <p className="muted">{t("companyPage.leadershipBody")}</p>
          </div>
          <div>
            <h2 className="h-sub">{t("companyPage.officesTitle")}</h2>
            <p className="muted">{t("companyPage.officesBody")}</p>
          </div>
        </div>
      </section>

      <section className="section section-dark" id="careers">
        <div className="wrap product-split">
          <h2 className="h-sub">{t("companyPage.careersTitle")}</h2>
          <p>{t("companyPage.careersBody")}</p>
        </div>
      </section>
    </>
  );
}
