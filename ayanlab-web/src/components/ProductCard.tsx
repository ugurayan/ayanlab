import { Link } from "react-router-dom";
import { useTranslation } from "react-i18next";
import type { Project } from "../data/projects";
import ProductMark from "./ProductMark";

interface Props {
  project: Project;
  /** "card": tile for grids. "row": ruled line for the home overview. */
  variant?: "card" | "row";
}

export default function ProductCard({ project, variant = "card" }: Props) {
  const { t } = useTranslation();
  return (
    <article className={`eco-card is-${variant}`} style={{ ["--accent" as string]: project.accent }}>
      <header className="eco-head">
        <ProductMark project={project} />
        <div>
          <h3>{project.name}</h3>
          <p className="eco-cat">{t(`categories.${project.category}`)}</p>
        </div>
      </header>
      <p className="eco-value">{t(`products.${project.id}.value`)}</p>
      {variant === "card" ? (
        <details className="eco-more">
          <summary>{t("productPage.features")}</summary>
          <ul className="eco-caps">
            <li>{t(`products.${project.id}.cap1`)}</li>
            <li>{t(`products.${project.id}.cap2`)}</li>
            <li>{t(`products.${project.id}.cap3`)}</li>
          </ul>
        </details>
      ) : (
        <ul className="eco-caps">
          <li>{t(`products.${project.id}.cap1`)}</li>
          <li>{t(`products.${project.id}.cap2`)}</li>
          <li>{t(`products.${project.id}.cap3`)}</li>
        </ul>
      )}
      <Link className="eco-link" to={`/products/${project.id}`}>
        {t("common.exploreProduct")}
      </Link>
    </article>
  );
}
