import { useState, type FormEvent } from "react";
import { useTranslation } from "react-i18next";

const TOPIC_KEYS = ["sales", "demo", "support", "partner"] as const;

export default function Contact() {
  const { t } = useTranslation();
  const [sent, setSent] = useState(false);

  // Form henüz bir CRM ya da e-posta servisine bağlı değil. Gönderim yalnızca onay mesajı gösterir.
  const onSubmit = (e: FormEvent<HTMLFormElement>) => {
    e.preventDefault();
    setSent(true);
  };

  return (
    <>
      <section className="page-hero">
        <div className="wrap">
          <h1>{t("contactPage.title")}</h1>
          <p className="lead">{t("contactPage.lead")}</p>
        </div>
      </section>

      <section className="section">
        <div className="wrap contact-layout">
          <form className="form" onSubmit={onSubmit}>
            {sent ? (
              <p role="status" className="form-sent">{t("contactPage.sent")}</p>
            ) : (
              <>
                <label>
                  <span>{t("contactPage.formName")}</span>
                  <input name="name" autoComplete="name" required />
                </label>
                <label>
                  <span>{t("contactPage.formEmail")}</span>
                  <input name="email" type="email" autoComplete="email" required />
                </label>
                <label>
                  <span>{t("contactPage.formCompany")}</span>
                  <input name="company" autoComplete="organization" />
                </label>
                <label>
                  <span>{t("contactPage.formTopic")}</span>
                  <select name="topic" defaultValue="sales">
                    {TOPIC_KEYS.map((k) => (
                      <option key={k} value={k}>{t(`contactPage.topics.${k}`)}</option>
                    ))}
                  </select>
                </label>
                <label>
                  <span>{t("contactPage.formMessage")}</span>
                  <textarea name="message" rows={5} />
                </label>
                <button className="btn primary lg" type="submit">{t("contactPage.submit")}</button>
              </>
            )}
          </form>

          <aside className="contact-side">
            <div className="notice" role="note">
              <strong>{t("contactPage.missingTitle")}</strong>
              <p>{t("contactPage.missingBody")}</p>
            </div>
            <div>
              <h2 className="contact-h">{t("contactPage.salesTitle")}</h2>
              <p>{t("contactPage.salesBody")}</p>
              <a href="mailto:sales@ayanlab.com">sales@ayanlab.com</a>
            </div>
            <div>
              <h2 className="contact-h">{t("contactPage.supportTitle")}</h2>
              <p>{t("contactPage.supportBody")}</p>
            </div>
            <div>
              <h2 className="contact-h">{t("contactPage.officeTitle")}</h2>
              <p className="muted">{t("contactPage.officeBody")}</p>
            </div>
          </aside>
        </div>
      </section>
    </>
  );
}
