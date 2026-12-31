import { Link } from "react-router-dom";
import { useTranslation } from "react-i18next";
import { PROJECTS } from "../data/projects";
import ProductMark from "../components/ProductMark";

const INDUSTRY_KEYS = ["finance", "retail", "healthcare", "telecom", "technology", "operations"] as const;

/** Sektör çözümleri. /solutions#industries adresiyle nav'dan doğrudan açılır. */
export default function Solutions() {
  const { t } = useTranslation();
  return (
    <>
      <section className="page-hero">
        <div className="wrap">
          <h1>{t("solutionsPage.title")}</h1>
          <p className="lead">{t("solutionsPage.lead")}</p>
        </div>
      </section>

      <section className="section" id="industries">
        <div className="wrap">
          <header className="section-head">
            <h2>{t("industries.title")}</h2>
            <p className="section-lead">{t("industries.lead")}</p>
          </header>
          <div className="ind-grid">
            {INDUSTRY_KEYS.map((k) => {
              const uses = t(`industries.items.${k}.uses`, { returnObjects: true }) as string[];
              return (
                <article className="ind-card" key={k}>
                  <h3>{t(`industries.items.${k}.title`)}</h3>
                  <p>{t(`industries.items.${k}.body`)}</p>
                  <ul>
                    {uses.map((u) => <li key={u}>{u}</li>)}
                  </ul>
                </article>
              );
            })}
          </div>
        </div>
      </section>

      <section className="section section-soft">
        <div className="wrap">
          <header className="section-head">
            <h2>{t("ecosystem.title")}</h2>
          </header>
          <div className="combo-row">
            {PROJECTS.slice(1, 5).map((p) => (
              <Link className="combo" key={p.id} to={`/products/${p.id}`} style={{ ["--accent" as string]: p.accent }}>
                <ProductMark project={p} size={36} />
                <span>{p.name}</span>
                <small>{t(`projects.${p.id}`)}</small>
              </Link>
            ))}
          </div>
        </div>
      </section>
    </>
  );
}
