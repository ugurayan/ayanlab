import { Link } from "react-router-dom";
import { useTranslation } from "react-i18next";
import { PROJECTS, apiDocsUrl, isLocalHost, signInUrl } from "../data/projects";

export default function Footer() {
  const { t } = useTranslation();
  const year = new Date().getFullYear();

  return (
    <footer className="foot">
      <div className="foot-inner">
        <div className="foot-brand">
          <Link className="logo" to="/">
            <span className="logo-mark" aria-hidden="true">A</span>
            <span>AyanLab</span>
          </Link>
          <p>{t("footer.tagline")}</p>
          <ul className="social" aria-label={t("footer.social")}>
            <li><a href="https://www.linkedin.com" target="_blank" rel="noopener">LinkedIn</a></li>
            <li><a href="https://x.com" target="_blank" rel="noopener">X</a></li>
            <li><a href="https://github.com" target="_blank" rel="noopener">GitHub</a></li>
          </ul>
        </div>

        <nav className="foot-cols" aria-label="Footer">
          <div>
            <h4>{t("footer.productsCol")}</h4>
            <ul>
              <li><Link to="/products">{t("nav.allProducts")}</Link></li>
              {PROJECTS.map((p) => (
                <li key={p.id}><Link to={`/products/${p.id}`}>{p.name}</Link></li>
              ))}
            </ul>
          </div>
          <div>
            <h4>{t("footer.solutionsCol")}</h4>
            <ul>
              <li><Link to="/solutions">{t("nav.solutions")}</Link></li>
              <li><Link to="/solutions#industries">{t("nav.industries")}</Link></li>
            </ul>
          </div>
          <div>
            <h4>{t("footer.resourcesCol")}</h4>
            <ul>
              <li><Link to="/resources">{t("footer.docs")}</Link></li>
              <li><Link to="/resources">{t("footer.blog")}</Link></li>
              <li><Link to="/resources">{t("footer.changelog")}</Link></li>
              <li><Link to="/resources">{t("footer.status")}</Link></li>
            </ul>
          </div>
          <div>
            <h4>{t("footer.developersCol")}</h4>
            <ul>
              <li><Link to="/developers">{t("footer.docs")}</Link></li>
              <li><a href={apiDocsUrl(PROJECTS[0])} target="_blank" rel="noopener">{t("footer.apiRef")}</a></li>
              <li><a href={signInUrl()} target="_blank" rel="noopener">{t("nav.signIn")}</a></li>
            </ul>
          </div>
          <div>
            <h4>{t("footer.companyCol")}</h4>
            <ul>
              <li><Link to="/company">{t("footer.about")}</Link></li>
              <li><Link to="/company#careers">{t("footer.careers")}</Link></li>
              <li><Link to="/contact">{t("footer.contact")}</Link></li>
            </ul>
          </div>
        </nav>
      </div>

      <div className="foot-bottom">
        <span>{t("footer.rights")} {year}</span>
        <span className="foot-legal">
          <a href="/privacy">{t("footer.privacy")}</a>
          <a href="/terms">{t("footer.terms")}</a>
          {isLocalHost() && <span>{t("footer.local")}</span>}
        </span>
      </div>
    </footer>
  );
}
