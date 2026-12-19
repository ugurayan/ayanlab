import { LOCALE_NAMES } from './localeCatalog';
import { useT } from './locale';

/** Language picker, shown in the sidebar. */
export function LanguageSelect({ className }: { className?: string }) {
  const { locale, setLocale, locales, t } = useT();
  return (
    <select
      className={className ?? 'lang-select'}
      aria-label={t('common.language')}
      value={locale}
      onChange={(e) => setLocale(e.target.value as typeof locale)}
    >
      {locales.map((code) => (
        <option key={code} value={code}>{LOCALE_NAMES[code]}</option>
      ))}
    </select>
  );
}
