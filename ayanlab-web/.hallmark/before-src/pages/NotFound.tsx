import { Link } from "react-router-dom";
import { useTranslation } from "react-i18next";

export default function NotFound() {
  const { t } = useTranslation();
  return (
    <section className="page-hero">
      <div className="wrap">
        <h1>{t("notFound.title")}</h1>
        <p className="lead">{t("notFound.body")}</p>
        <Link className="btn primary lg" to="/">{t("notFound.action")}</Link>
      </div>
    </section>
  );
}
