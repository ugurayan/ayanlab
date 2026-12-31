import { useState } from "react";
import { Link } from "react-router-dom";
import { useTranslation } from "react-i18next";
import { PROJECTS } from "../data/projects";
import EcosystemDiagram from "../components/EcosystemDiagram";
import ProductCard from "../components/ProductCard";

const CAPABILITY_KEYS = ["ai", "api", "data", "workflow", "security", "scale", "analytics"] as const;
const INDUSTRY_KEYS = ["finance", "retail", "healthcare", "telecom", "technology", "operations"] as const;
const WHY_KEYS = ["unified", "architecture", "ai", "integrations", "security", "innovation"] as const;
const STEP_KEYS = ["one", "two", "three"] as const;

export default function Home() {
  const { t } = useTranslation();

  return (
    <>
      {/* 1. Hero */}
      <section className="hero">
        <div className="hero-inner">
          <div className="hero-copy">
            <h1>{t("hero.title")}</h1>
            <p className="lead">{t("hero.lead")}</p>
            <div className="hero-cta">
              <Link className="btn primary lg" to="/products">{t("hero.ctaExplore")}</Link>
              <Link className="btn ghost-light lg" to="/contact">{t("hero.ctaSales")}</Link>
            </div>
          </div>
          <div className="hero-visual">
            <EcosystemDiagram label={t("hero.diagramLabel")} />
          </div>
        </div>
      </section>

      {/* 2. Trust and credibility: yer tutucular, gerçek veri eklenene kadar */}
      <section className="trust">
        <div className="wrap">
          <h2 className="trust-title">{t("trust.title")}</h2>
          <div className="trust-grid">
            <TrustBlock title={t("trust.customers")} body={t("trust.customersBody")} />
            <TrustBlock title={t("trust.partners")} body={t("trust.partnersBody")} />
            <TrustBlock title={t("trust.certifications")} body={t("trust.certsBody")} />
            <TrustBlock title={t("trust.recognition")} body={t("trust.recognitionBody")} />
          </div>
          <div className="metrics" aria-label={t("trust.metrics")}>
            <p className="metrics-label">{t("trust.metrics")}</p>
            <ul>
              <li><strong>{t("trust.metricOne")}</strong></li>
              <li><strong>{t("trust.metricTwo")}</strong></li>
              <li><strong>{t("trust.metricThree")}</strong></li>
            </ul>
          </div>
        </div>
      </section>

      {/* 3. Product ecosystem */}
      <section className="section" id="ecosystem">
        <div className="wrap">
          <header className="section-head">
            <h2>{t("ecosystem.title")}</h2>
            <p className="section-lead">{t("ecosystem.lead")}</p>
          </header>
          <div className="eco-rows">
            {PROJECTS.map((p) => (
              <ProductCard key={p.id} project={p} variant="row" />
            ))}
          </div>
        </div>
      </section>

      {/* 4. Getting started: gerçek bir sıra olduğu için numaralı */}
      <section className="section section-soft">
        <div className="wrap steps-layout">
          <header className="section-head">
            <h2>{t("steps.title")}</h2>
          </header>
          <ol className="steps-list" aria-label={t("steps.ariaLabel")}>
            {STEP_KEYS.map((k, i) => (
              <li key={k}>
                <span className="steps-no">{i + 1}</span>
                <h3>{t(`steps.${k}.title`)}</h3>
                <p>{t(`steps.${k}.body`)}</p>
              </li>
            ))}
          </ol>
        </div>
      </section>

      {/* 5. Platform capabilities: ilk öğe geniş, diğerleri ızgara */}
      <section className="section">
        <div className="wrap">
          <header className="section-head">
            <h2>{t("capabilities.title")}</h2>
            <p className="section-lead">{t("capabilities.lead")}</p>
          </header>
          <div className="cap-grid">
            {CAPABILITY_KEYS.map((k, i) => (
              <article key={k} className={`cap${i === 0 ? " cap-wide" : ""}`}>
                <h3>{t(`capabilities.${k}.title`)}</h3>
                <p>{t(`capabilities.${k}.body`)}</p>
              </article>
            ))}
          </div>
        </div>
      </section>

      {/* 6. Industries: seçim yapınca kullanım senaryoları değişir */}
      <section className="section section-dark" id="industries">
        <div className="wrap">
          <header className="section-head">
            <h2>{t("industries.title")}</h2>
            <p className="section-lead">{t("industries.lead")}</p>
          </header>
          <IndustryPicker />
        </div>
      </section>

      {/* 7. Why choose us */}
      <section className="section">
        <div className="wrap">
          <header className="section-head">
            <h2>{t("why.title")}</h2>
          </header>
          <div className="why-grid">
            {WHY_KEYS.map((k) => (
              <article key={k} className="why">
                <h3>{t(`why.items.${k}.title`)}</h3>
                <p>{t(`why.items.${k}.body`)}</p>
              </article>
            ))}
          </div>
        </div>
      </section>

      {/* 8. Customer success: yer tutucu vaka çalışmaları */}
      <section className="section section-soft">
        <div className="wrap">
          <header className="section-head">
            <h2>{t("cases.title")}</h2>
            <p className="section-lead">{t("cases.lead")}</p>
          </header>
          <div className="case-grid">
            {(t("cases.items", { returnObjects: true }) as CaseItem[]).map((c, i) => (
              <article className="case" key={i}>
                <p className="case-customer">{c.customer}</p>
                <dl>
                  <dt>{t("cases.outcomes")}</dt>
                  <dd>
                    <ul>
                      {c.outcomes.map((o, j) => <li key={j}>{o}</li>)}
                    </ul>
                  </dd>
                </dl>
                <details className="case-more">
                  <summary>{t("cases.challenge")}</summary>
                  <p>{c.challenge}</p>
                  <p className="case-solution"><strong>{t("cases.solution")}</strong> {c.solution}</p>
                </details>
              </article>
            ))}
          </div>
        </div>
      </section>

      {/* 9. Final CTA */}
      <section className="final-cta">
        <div className="wrap final-inner">
          <h2>{t("finalCta.title")}</h2>
          <p>{t("finalCta.lead")}</p>
          <div className="hero-cta">
            <Link className="btn primary lg" to="/products">{t("finalCta.explore")}</Link>
            <Link className="btn ghost-light lg" to="/contact">{t("finalCta.consult")}</Link>
          </div>
        </div>
      </section>
    </>
  );
}

interface CaseItem {
  customer: string;
  challenge: string;
  solution: string;
  outcomes: string[];
}

function TrustBlock({ title, body }: { title: string; body: string }) {
  return (
    <div className="trust-block">
      <h3>{title}</h3>
      <p>{body}</p>
    </div>
  );
}

function IndustryPicker() {
  const { t } = useTranslation();
  const [active, setActive] = useState<(typeof INDUSTRY_KEYS)[number]>("finance");
  const uses = t(`industries.items.${active}.uses`, { returnObjects: true }) as string[];

  return (
    <div className="industry">
      <div className="industry-tabs" role="tablist" aria-label={t("industries.title")}>
        {INDUSTRY_KEYS.map((k) => (
          <button
            key={k}
            type="button"
            role="tab"
            id={`ind-${k}`}
            aria-selected={active === k}
            aria-controls="ind-panel"
            className={active === k ? "is-active" : ""}
            onClick={() => setActive(k)}
          >
            {t(`industries.items.${k}.title`)}
          </button>
        ))}
      </div>
      <div className="industry-panel" role="tabpanel" id="ind-panel" aria-labelledby={`ind-${active}`}>
        <h3>{t(`industries.items.${active}.title`)}</h3>
        <p>{t(`industries.items.${active}.body`)}</p>
        <ul>
          {uses.map((u) => <li key={u}>{u}</li>)}
        </ul>
      </div>
    </div>
  );
}
