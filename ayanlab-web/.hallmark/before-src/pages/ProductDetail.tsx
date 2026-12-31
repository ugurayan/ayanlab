import { useState } from "react";
import { Link, useParams } from "react-router-dom";
import { useTranslation } from "react-i18next";
import { apiDocsUrl, getProject, uiUrl } from "../data/projects";
import ProductMark from "../components/ProductMark";
import ProductMockup from "../components/ProductMockup";

interface Faq {
  q: string;
  a: string;
}

/** Ürün sayfası şablonu. Her ürün kendi id'siyle, kendi aksan renginde açılır. */
export default function ProductDetail() {
  const { id } = useParams();
  const { t } = useTranslation();
  const project = getProject(id);
  const [demo, setDemo] = useState(0);

  if (!project) {
    return (
      <section className="page-hero">
        <div className="wrap">
          <h1>{t("productPage.notFound")}</h1>
          <p className="lead">{t("productPage.notFoundBody")}</p>
          <Link className="btn ghost" to="/products">{t("productPage.backToProducts")}</Link>
        </div>
      </section>
    );
  }

  const p = project;
  const base = `products.${p.id}`;
  const demos = t("productPage.demos", { returnObjects: true }) as string[];
  const useCases = t("productPage.useCaseItems", { returnObjects: true }) as string[];
  const integrations = t("productPage.integrationItems", { returnObjects: true }) as string[];
  const faqs = t("productPage.faqItems", { returnObjects: true }) as Faq[];
  const caps = [t(`${base}.cap1`), t(`${base}.cap2`), t(`${base}.cap3`)];

  return (
    <div className="product" style={{ ["--accent" as string]: p.accent }}>
      {/* 1. Ürüne özgü hero */}
      <section className="product-hero">
        <div className="wrap product-hero-inner">
          <div>
            <Link className="back" to="/products">{t("productPage.backToProducts")}</Link>
            <div className="product-title">
              <ProductMark project={p} size={56} />
              <div>
                <p className="eco-cat">{t(`categories.${p.category}`)}</p>
                <h1>{p.name}</h1>
              </div>
            </div>
            <p className="lead">{t(`${base}.tagline`)}</p>
            <p className="product-value">{t(`${base}.value`)}</p>
            <div className="hero-cta">
              <a className="btn primary lg" href={uiUrl(p)} target="_blank" rel="noopener">{t("common.openProduct")} {p.name}</a>
              <Link className="btn ghost-light lg" to="/contact">{t("nav.contactSales")}</Link>
            </div>
          </div>
          <ProductMockup project={p} />
        </div>
      </section>

      {/* 2. Genel bakış ve 3. özellikler */}
      <section className="section">
        <div className="wrap product-split">
          <header className="section-head">
            <h2>{t("productPage.overview")}</h2>
            <p className="section-lead">{t(`${base}.value`)}</p>
          </header>
          <div>
            <h2 className="h-sub">{t("productPage.features")}</h2>
            <ul className="feature-list">
              {caps.map((c) => (
                <li key={c}>
                  <span className="feature-dot" aria-hidden="true" />
                  {c}
                </li>
              ))}
            </ul>
          </div>
        </div>
      </section>

      {/* 4. Ekran görüntüleri (maket) */}
      <section className="section section-soft">
        <div className="wrap">
          <header className="section-head">
            <h2>{t("productPage.screens")}</h2>
            <p className="section-lead">{t("productPage.screensNote")}</p>
          </header>
          <ProductMockup project={p} />
        </div>
      </section>

      {/* 5. Etkileşimli demo: seçim yapınca gösterilen senaryo değişir */}
      <section className="section">
        <div className="wrap">
          <header className="section-head">
            <h2>{t("productPage.demo")}</h2>
            <p className="section-lead">{t("productPage.demoLead")}</p>
          </header>
          <div className="demo">
            <div className="demo-tabs" role="tablist" aria-label={t("productPage.demo")}>
              {demos.map((d, i) => (
                <button
                  key={d}
                  type="button"
                  role="tab"
                  aria-selected={demo === i}
                  className={demo === i ? "is-active" : ""}
                  onClick={() => setDemo(i)}
                >
                  {d}
                </button>
              ))}
            </div>
            <div className="demo-panel" role="tabpanel">
              <p>{t(`${base}.value`)}</p>
              <ol>
                {caps.map((c, i) => (
                  <li key={c} className={i <= demo ? "is-done" : ""}>{c}</li>
                ))}
              </ol>
            </div>
          </div>
        </div>
      </section>

      {/* 6. Kullanım senaryoları ve 7. entegrasyonlar */}
      <section className="section section-soft">
        <div className="wrap product-split">
          <div>
            <h2 className="h-sub">{t("productPage.useCases")}</h2>
            <ul className="plain-list">
              {useCases.map((u) => <li key={u}>{u}</li>)}
            </ul>
          </div>
          <div>
            <h2 className="h-sub">{t("productPage.integrations")}</h2>
            <p className="muted">{t("productPage.integrationsLead")}</p>
            <ul className="plain-list">
              {integrations.map((i) => <li key={i}>{i}</li>)}
            </ul>
            <p><a href={apiDocsUrl(p)} target="_blank" rel="noopener">{t("common.apiDocs")}</a></p>
          </div>
        </div>
      </section>

      {/* 8. Güvenlik ve uyumluluk */}
      <section className="section">
        <div className="wrap product-split">
          <h2 className="h-sub">{t("productPage.security")}</h2>
          <div>
            <p>{t("productPage.securityBody")}</p>
          </div>
        </div>
      </section>

      {/* 9. Fiyatlandırma / satış */}
      <section className="section section-dark">
        <div className="wrap product-split">
          <h2 className="h-sub">{t("productPage.pricing")}</h2>
          <div>
            <p>{t("productPage.pricingBody")}</p>
            <Link className="btn primary lg" to="/contact">{t("nav.contactSales")}</Link>
          </div>
        </div>
      </section>

      {/* 10. SSS */}
      <section className="section">
        <div className="wrap">
          <header className="section-head">
            <h2>{t("productPage.faq")}</h2>
          </header>
          <div className="faq">
            {faqs.map((f) => (
              <details key={f.q}>
                <summary>{f.q}</summary>
                <p>{f.a}</p>
              </details>
            ))}
          </div>
        </div>
      </section>

      {/* 11. Son dönüşüm CTA */}
      <section className="final-cta">
        <div className="wrap final-inner">
          <h2>{t("productPage.ctaTitle", { name: p.name })}</h2>
          <p>{t("productPage.ctaBody")}</p>
          <div className="hero-cta">
            <Link className="btn primary lg" to="/contact">{t("finalCta.consult")}</Link>
          </div>
        </div>
      </section>
    </div>
  );
}
