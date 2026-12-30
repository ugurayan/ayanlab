import { LOCALE_NAMES } from './localeCatalog';

/** Dil bayrağı (ülke temsili). */
const FLAGS: Record<string, string> = {
  en: '🇺🇸', zh: '🇨🇳', hi: '🇮🇳', es: '🇪🇸', ar: '🇸🇦', fr: '🇫🇷', bn: '🇧🇩', pt: '🇵🇹', id: '🇮🇩',
  ur: '🇵🇰', ru: '🇷🇺', de: '🇩🇪', ja: '🇯🇵', pcm: '🇳🇬', mr: '🇮🇳', vi: '🇻🇳', te: '🇮🇳', sw: '🇰🇪',
  ha: '🇳🇬', it: '🇮🇹', pl: '🇵🇱', uk: '🇺🇦', ro: '🇷🇴', nl: '🇳🇱', tr: '🇹🇷',
};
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
        <option key={code} value={code}>{FLAGS[code] ?? '🌐'} {LOCALE_NAMES[code]}</option>
      ))}
    </select>
  );
}
