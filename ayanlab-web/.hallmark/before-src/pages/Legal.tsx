import { useTranslation } from "react-i18next";

/** Gizlilik ve kullanım koşulları için yer tutucu sayfa. Hukuki metin yayınlanmadan önce onaylanmalı. */
export default function Legal({ kind }: { kind: "privacy" | "terms" }) {
  const { t } = useTranslation();
  const title = t(`footer.${kind}`);
  return (
    <section className="page-hero">
      <div className="wrap">
        <h1>{title}</h1>
        <p className="lead">{t("common.placeholder")}: {t("common.placeholderNote")}</p>
      </div>
    </section>
  );
}
