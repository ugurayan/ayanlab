import { useState } from "react";
import { useTranslation } from "react-i18next";
import { PROJECTS, type Category } from "../data/projects";
import ProductCard from "../components/ProductCard";

const CATEGORIES: Category[] = ["core", "people", "documents", "operations", "customers", "communication", "finance"];

export default function Products() {
  const { t } = useTranslation();
  const [filter, setFilter] = useState<Category | "all">("all");
  const visible = filter === "all" ? PROJECTS : PROJECTS.filter((p) => p.category === filter);
  const used = CATEGORIES.filter((c) => PROJECTS.some((p) => p.category === c));

  return (
    <>
      <section className="page-hero">
        <div className="wrap">
          <h1>{t("productsPage.title")}</h1>
          <p className="lead">{t("productsPage.lead")}</p>
        </div>
      </section>

      <section className="section">
        <div className="wrap">
          <div className="filters" role="group" aria-label={t("productsPage.title")}>
            <button type="button" aria-pressed={filter === "all"} className={filter === "all" ? "is-active" : ""} onClick={() => setFilter("all")}>
              {t("productsPage.filterAll")}
            </button>
            {used.map((c) => (
              <button
                key={c}
                type="button"
                aria-pressed={filter === c}
                className={filter === c ? "is-active" : ""}
                onClick={() => setFilter(c)}
              >
                {t(`categories.${c}`)}
              </button>
            ))}
          </div>

          <div className="eco-grid">
            {visible.map((p) => (
              <ProductCard key={p.id} project={p} />
            ))}
          </div>
        </div>
      </section>
    </>
  );
}
