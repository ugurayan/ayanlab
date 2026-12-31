// AyanLab showroom — proje listesi.
// Yeniden adlandırmada bu dosyadaki `name`, `folder`, `uiHost`, `apiHost` alanlarını güncelle.
// Metinler çeviri dosyalarında: `projects.<id>.*` anahtarları (src/i18n/messages/*.json).
//
// Yerel: http://localhost:<uiPort>  ·  API: http://localhost:<apiPort>/swagger-ui.html
// Yayın (VPS): https://<uiHost>      ·  API: https://<apiHost>

export type Category = "core" | "people" | "documents" | "operations" | "customers" | "communication" | "finance";

export interface Project {
  id: string;
  name: string;
  folder: string;
  category: Category;
  /** Ürüne özgü aksan rengi. Sitenin tek marka rengi değildir; yalnızca ürün kartında ve sayfasında kullanılır. */
  accent: string;
  /** Monogram: ürün logosu yerine geçen tek harf. */
  mark: string;
  mobile: boolean;
  uiPort: number;
  apiPort: number;
  uiHost: string;
  apiHost: string;
}

export const PROJECTS: Project[] = [
  { id: "platform", name: "Platform", folder: "ayanlab-platform", category: "core", accent: "#5B6CFF", mark: "P", mobile: false, uiPort: 3102, apiPort: 8102, uiHost: "core.ayanlab.com", apiHost: "core-api.ayanlab.com" },
  { id: "hrm", name: "HRM", folder: "ayanlab-hrm", category: "people", accent: "#0F9D8F", mark: "H", mobile: true, uiPort: 3104, apiPort: 8104, uiHost: "hrm.ayanlab.com", apiHost: "hrm-api.ayanlab.com" },
  { id: "vault", name: "Vault", folder: "ayanlab-vault", category: "documents", accent: "#B7791F", mark: "V", mobile: true, uiPort: 3103, apiPort: 8103, uiHost: "vault.ayanlab.com", apiHost: "vault-api.ayanlab.com" },
  { id: "pms", name: "PMS", folder: "ayanlab-pms", category: "operations", accent: "#2F855A", mark: "P", mobile: true, uiPort: 3105, apiPort: 8105, uiHost: "pms.ayanlab.com", apiHost: "pms-api.ayanlab.com" },
  { id: "crm", name: "CRM", folder: "ayanlab-crm", category: "customers", accent: "#7C4DDB", mark: "C", mobile: true, uiPort: 3106, apiPort: 8106, uiHost: "crm.ayanlab.com", apiHost: "crm-api.ayanlab.com" },
  { id: "booking", name: "Booking", folder: "ayanlab-booking", category: "operations", accent: "#0B7BBF", mark: "B", mobile: true, uiPort: 3107, apiPort: 8107, uiHost: "booking.ayanlab.com", apiHost: "booking-api.ayanlab.com" },
  { id: "comm", name: "Comm", folder: "ayanlab-comm", category: "communication", accent: "#C2417A", mark: "C", mobile: true, uiPort: 3108, apiPort: 8108, uiHost: "comm.ayanlab.com", apiHost: "comm-api.ayanlab.com" },
  { id: "accounting", name: "Accounting", folder: "ayanlab-accounting", category: "finance", accent: "#4D7C0F", mark: "A", mobile: true, uiPort: 3109, apiPort: 8109, uiHost: "accounting.ayanlab.com", apiHost: "accounting-api.ayanlab.com" },
];

export function getProject(id: string | undefined): Project | undefined {
  return PROJECTS.find((p) => p.id === id);
}

export function isLocalHost(): boolean {
  const h = window.location.hostname;
  return h === "localhost" || h === "127.0.0.1";
}

/**
 * Ürün bağlantıları varsayılan olarak yayın alan adlarını kullanır (ör. https://crm.ayanlab.com).
 * Yerel ürün sunucularına gitmek için: VITE_PRODUCT_LINKS=local npm run dev
 */
const useLocalProductLinks = import.meta.env.VITE_PRODUCT_LINKS === "local";

export function uiUrl(p: Project): string {
  return useLocalProductLinks ? `http://localhost:${p.uiPort}` : `https://${p.uiHost}`;
}

export function apiDocsUrl(p: Project): string {
  return useLocalProductLinks
    ? `http://localhost:${p.apiPort}/swagger-ui.html`
    : `https://${p.apiHost}/swagger-ui.html`;
}

/** Yayındaki API adresi, metin olarak gösterilmek için (protokol olmadan). */
export function apiDocsLabel(p: Project): string {
  return `${p.apiHost}/swagger-ui.html`;
}

/** Platform girişi: tüm ürünler tek hesapla açılır. */
export function signInUrl(): string {
  return uiUrl(PROJECTS[0]);
}
