# AyanLab Showroom (ayanlab-web)

Tüm AyanLab ürünlerini listeleyen React (Vite + TypeScript) vitrin. Çok dilli ve responsive (mobil / tablet / masaüstü).

## Yapı

| Yol | Görev |
|-----|-------|
| `src/data/projects.ts` | **Ürün listesi.** Ad, klasör, portlar, VPS host'ları. Yeniden adlandırmada burayı düzenle. |
| `src/i18n/index.ts` | i18n kurulumu, dil algılama, kalıcı seçim (`localStorage`), `dir`/`lang` ayarı (RTL). |
| `src/i18n/messages/*.json` | Çeviriler. Şu an `en`, `tr`, `ar` tam. Diğer diller İngilizceye düşer. |
| `src/i18n/ayanlab-locales.json` | Kanonik dil listesi kopyası (kaynak: `locales/ayanlab-locales.json`). |
| `src/components/` | Nav, Hero, MenuList, Steps, CtaBand, Footer. |
| `src/styles.css` | Responsive kurallar (≤1024px tablet, ≤768px mobil, ≤400px küçük telefon) ve RTL. |
| `nginx.conf` / `Dockerfile` | Çok aşamalı build: Node ile derleme, nginx ile sunum. |

## Diller

- Dil listesi kanonik dosyadan gelir (25 dil). Dil seçici her dili kendi adıyla gösterir.
- `ar` ve `ur` RTL: sayfa `dir="rtl"` olarak açılır.
- Yeni çeviri eklemek için: `src/i18n/messages/<kod>.json` oluştur (`en.json` ile aynı anahtarlar) ve `src/i18n/index.ts` içindeki `MESSAGES` listesine ekle.
- Kanonik dil listesi değişirse: `locales/ayanlab-locales.json` → `src/i18n/ayanlab-locales.json` kopyasını güncelle (ya da `scripts/sync-ayanlab-locales.py`'ı bu hedefi kapsayacak şekilde genişlet).

## Bağlantılar

- **Yerel** (`localhost`): `http://localhost:<uiPort>` ve `http://localhost:<apiPort>/swagger-ui.html`
- **Yayın**: `https://<uiHost>` ve `https://<apiHost>` (VPS, `deploy/vps/products.tsv` ile aynı)

## Çalıştırma

```bash
cd ayanlab-web
npm install
npm run dev        # http://localhost:5180
npm run build      # tsc + vite build → dist/
```

Docker (repo kökünden):

```bash
docker build -f ayanlab-web/Dockerfile -t ayanlab-web ayanlab-web
docker run --rm -p 8090:80 ayanlab-web   # http://localhost:8090
```

## Yeni proje / yeniden adlandırma

1. `src/data/projects.ts` içinde kaydın `name`, `folder`, `uiHost`, `apiHost` alanlarını güncelle.
2. Açıklamayı her dilde `projects.<id>` anahtarıyla güncelle (`src/i18n/messages/*.json`).
3. Yeni ürünse listeye ekle; portları `docs/PORTS.md` ve `deploy/vps/products.tsv` ile eşleştir.
