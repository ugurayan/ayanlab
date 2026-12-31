import { useEffect, useRef, useState } from "react";
import { Link, NavLink, useLocation } from "react-router-dom";
import { useTranslation } from "react-i18next";
import { LOCALES, setLocale } from "../i18n";
import { PROJECTS, signInUrl } from "../data/projects";
import ProductMark from "./ProductMark";

export default function Nav() {
  const { t, i18n } = useTranslation();
  const [open, setOpen] = useState(false);
  const [megaOpen, setMegaOpen] = useState(false);
  const location = useLocation();
  const megaRef = useRef<HTMLDivElement>(null);

  // Sayfa değişince menüleri kapat.
  useEffect(() => {
    setOpen(false);
    setMegaOpen(false);
  }, [location.pathname]);

  // Mega menü dışına tıklanınca ya da Esc'de kapat.
  useEffect(() => {
    const onDown = (e: MouseEvent) => {
      if (megaRef.current && !megaRef.current.contains(e.target as Node)) setMegaOpen(false);
    };
    const onKey = (e: KeyboardEvent) => {
      if (e.key === "Escape") setMegaOpen(false);
    };
    document.addEventListener("mousedown", onDown);
    document.addEventListener("keydown", onKey);
    return () => {
      document.removeEventListener("mousedown", onDown);
      document.removeEventListener("keydown", onKey);
    };
  }, []);

  return (
    <header className="nav">
      <div className="nav-inner">
        <Link className="logo" to="/" aria-label="AyanLab">
          <span className="logo-mark" aria-hidden="true">A</span>
          <span>AyanLab</span>
        </Link>

        <nav className={`nav-links${open ? " is-open" : ""}`} aria-label={t("nav.menuLabel")}>
          <div className="mega" ref={megaRef}>
            <button
              type="button"
              className="nav-link mega-trigger"
              aria-expanded={megaOpen}
              aria-controls="mega-products"
              onClick={() => setMegaOpen((v) => !v)}
            >
              {t("nav.products")}
              <svg width="10" height="6" viewBox="0 0 10 6" aria-hidden="true"><path d="M1 1l4 4 4-4" fill="none" stroke="currentColor" strokeWidth="1.5" /></svg>
            </button>
            <div id="mega-products" className={`mega-panel${megaOpen ? " is-open" : ""}`}>
              <ul className="mega-grid">
                {PROJECTS.map((p) => (
                  <li key={p.id}>
                    <Link className="mega-item" to={`/products/${p.id}`} style={{ ["--accent" as string]: p.accent }}>
                      <ProductMark project={p} size={32} />
                      <span className="mega-text">
                        <strong>{p.name}</strong>
                        <span>{t(`projects.${p.id}`)}</span>
                        <em>{t(`categories.${p.category}`)}</em>
                      </span>
                    </Link>
                  </li>
                ))}
              </ul>
              <div className="mega-foot">
                <Link to="/products">{t("nav.allProducts")}</Link>
              </div>
            </div>
          </div>

          <NavLink className="nav-link" to="/solutions">{t("nav.solutions")}</NavLink>
          <NavLink className="nav-link" to="/solutions#industries">{t("nav.industries")}</NavLink>
          <NavLink className="nav-link" to="/developers">{t("nav.developers")}</NavLink>
          <NavLink className="nav-link" to="/resources">{t("nav.resources")}</NavLink>
          <NavLink className="nav-link" to="/company">{t("nav.company")}</NavLink>

          <select
            className="lang-select"
            aria-label={t("nav.language")}
            value={i18n.language}
            onChange={(e) => setLocale(e.target.value)}
          >
            {LOCALES.map((l) => (
              <option key={l.code} value={l.code}>{l.nativeName}</option>
            ))}
          </select>

          <div className="nav-actions-mobile">
            <a className="btn ghost" href={signInUrl()}>{t("nav.signIn")}</a>
            <Link className="btn primary" to="/contact">{t("nav.getStarted")}</Link>
          </div>
        </nav>

        <div className="nav-actions">
          <a className="nav-signin" href={signInUrl()}>{t("nav.signIn")}</a>
          <Link className="btn ghost" to="/contact">{t("nav.contactSales")}</Link>
          <Link className="btn primary" to="/contact">{t("nav.getStarted")}</Link>
        </div>

        <button
          type="button"
          className="menu-toggle"
          aria-expanded={open}
          aria-label={open ? t("nav.close") : t("nav.open")}
          onClick={() => setOpen((v) => !v)}
        >
          <span />
          <span />
          <span />
        </button>
      </div>
    </header>
  );
}
