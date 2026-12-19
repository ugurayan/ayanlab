import { useEffect, useState } from 'react';
import { api, DocumentTemplate, DocumentTemplateInput } from './api';
import { useT } from './i18n/locale';

type Props = { onError: (msg: string) => void };
type DocType = 'INVOICE' | 'QUOTE';

const EMPTY = (docType: DocType): DocumentTemplateInput => ({
  docType, name: '', documentTitle: docType === 'INVOICE' ? 'Fatura' : 'Teklif',
  headerNote: '', footerNote: '', showTaxBreakdown: true, defaultTemplate: false,
});

/** Fatura ve teklif şablonları: tür seçimi, liste, yeni şablon ve varsayılan yapma. */
export function TemplatesPage({ onError }: Props) {
  const { t } = useT();
  const fail = (e: unknown) => onError(e instanceof Error ? e.message : t('common.unexpected_error'));
  const [docType, setDocType] = useState<DocType>('INVOICE');
  const [templates, setTemplates] = useState<DocumentTemplate[]>([]);
  const [form, setForm] = useState<DocumentTemplateInput>(EMPTY('INVOICE'));

  const load = () => api.documentTemplates(docType).then(setTemplates).catch(fail);
  useEffect(() => { load(); setForm(EMPTY(docType)); }, [docType]); // eslint-disable-line react-hooks/exhaustive-deps

  const save = () => api.createDocumentTemplate({ ...form, docType })
    .then(() => { setForm(EMPTY(docType)); load(); })
    .catch(fail);

  const makeDefault = (tpl: DocumentTemplate) => api.updateDocumentTemplate(tpl.id, {
    docType: tpl.docType, name: tpl.name, documentTitle: tpl.documentTitle, headerNote: tpl.headerNote,
    footerNote: tpl.footerNote, showTaxBreakdown: tpl.showTaxBreakdown, defaultTemplate: true,
  }).then(load).catch(fail);

  return (
    <section>
      <h1>{t('templates.title')}</h1>
      <div className="row">
        <button className={docType === 'INVOICE' ? 'primary' : ''} onClick={() => setDocType('INVOICE')}>
          {t('templates.type_invoice')}
        </button>
        <button className={docType === 'QUOTE' ? 'primary' : ''} onClick={() => setDocType('QUOTE')}>
          {t('templates.type_quote')}
        </button>
      </div>

      <div className="form">
        <label>{t('templates.field_name')}<input value={form.name}
          onChange={(e) => setForm({ ...form, name: e.target.value })} /></label>
        <label>{t('templates.field_title')}<input value={form.documentTitle}
          onChange={(e) => setForm({ ...form, documentTitle: e.target.value })} /></label>
        <label>{t('templates.field_header')}<input value={form.headerNote ?? ''}
          onChange={(e) => setForm({ ...form, headerNote: e.target.value })} /></label>
        <label>{t('templates.field_footer')}<input value={form.footerNote ?? ''}
          onChange={(e) => setForm({ ...form, footerNote: e.target.value })} /></label>
        <label className="check"><input type="checkbox" checked={form.showTaxBreakdown}
          onChange={(e) => setForm({ ...form, showTaxBreakdown: e.target.checked })} /> {t('templates.field_tax_breakdown')}</label>
        <label className="check"><input type="checkbox" checked={form.defaultTemplate}
          onChange={(e) => setForm({ ...form, defaultTemplate: e.target.checked })} /> {t('templates.field_default')}</label>
        <button className="primary" disabled={!form.name || !form.documentTitle} onClick={save}>{t('templates.add')}</button>
      </div>

      <div className="table-wrap"><table>
        <thead>
          <tr>
            <th>{t('templates.col_name')}</th>
            <th>{t('templates.col_title')}</th>
            <th>{t('templates.col_footer')}</th>
            <th>{t('templates.col_tax_breakdown')}</th>
            <th>{t('templates.col_default')}</th>
            <th />
          </tr>
        </thead>
        <tbody>
          {templates.map((tpl) => (
            <tr key={tpl.id}>
              <td>{tpl.name}</td>
              <td>{tpl.documentTitle}</td>
              <td>{tpl.footerNote || t('common.none')}</td>
              <td>{tpl.showTaxBreakdown ? t('common.yes') : t('common.no')}</td>
              <td>{tpl.defaultTemplate ? <span className="badge paid">{t('templates.default_badge')}</span> : null}</td>
              <td>{!tpl.defaultTemplate && <button onClick={() => makeDefault(tpl)}>{t('templates.make_default')}</button>}</td>
            </tr>
          ))}
          {templates.length === 0 && <tr><td colSpan={6}>{t('templates.empty')}</td></tr>}
        </tbody>
      </table></div>
    </section>
  );
}
