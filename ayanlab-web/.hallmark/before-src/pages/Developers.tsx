import { useTranslation } from "react-i18next";
import { PROJECTS, apiDocsLabel, apiDocsUrl } from "../data/projects";

type Quick = { title: string; body: string };

export default function Developers() {
  const { t } = useTranslation();
  const quick = t("developersPage.quick", { returnObjects: true }) as Quick[];

  return (
    <>
      <section className="page-hero">
        <div className="wrap">
          <h1>{t("developersPage.title")}</h1>
          <p className="lead">{t("developersPage.lead")}</p>
        </div>
      </section>

      <section className="section">
        <div className="wrap">
          <header className="section-head">
            <h2>{t("developersPage.quickTitle")}</h2>
          </header>
          <ol className="steps-list">
            {quick.map((q, i) => (
              <li key={q.title}>
                <span className="steps-no">{i + 1}</span>
                <h3>{q.title}</h3>
                <p>{q.body}</p>
              </li>
            ))}
          </ol>
        </div>
      </section>

      <section className="section section-soft">
        <div className="wrap">
          <header className="section-head">
            <h2>{t("developersPage.apiTitle")}</h2>
            <p className="section-lead">{t("developersPage.apiLead")}</p>
          </header>
          <ul className="api-list">
            {PROJECTS.map((p) => (
              <li key={p.id} style={{ ["--accent" as string]: p.accent }}>
                <span className="api-name">{p.name}</span>
                <code>{apiDocsLabel(p)}</code>
                <a href={apiDocsUrl(p)} target="_blank" rel="noopener">{t("common.apiDocs")}</a>
              </li>
            ))}
          </ul>
        </div>
      </section>

      <section className="section">
        <div className="wrap product-split">
          <h2 className="h-sub">{t("developersPage.sdkTitle")}</h2>
          <p className="muted">{t("developersPage.sdkBody")}</p>
        </div>
      </section>
    </>
  );
}
