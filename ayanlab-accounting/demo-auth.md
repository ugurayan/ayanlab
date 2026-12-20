# Accounting — demo auth

> Demo kimlik bilgileri. Repo içinde kayıt amaçlı. Giriş ekranı platform üzerinden çalışır (`POST /core/api/login`, app id `b7d2c9a4-3e1f-4f6b-9a8e-2c5d7f10a6e3`).

| E-posta                       | Şifre      | Rol                     | Yetki                                              |
|-------------------------------|------------|-------------------------|----------------------------------------------------|
| `owner@accounting.test`       | `Demo123!` | ORGANIZATION_ADMINISTRATOR | Tam yetki, işletme ayarları dahil               |
| `manager@accounting.test`     | `Demo123!` | MANAGER                 | Operasyon (fatura, stok, nakit, rapor); ayarlar hariç |
| `bookkeeper@accounting.test`  | `Demo123!` | BOOKKEEPER              | Fatura, ödeme, teklif, stok, rapor okuma          |
| `viewer@accounting.test`      | `Demo123!` | VIEWER                  | Salt okunur                                        |

Kaynak: `ayanlab-accounting/ayanlab-accounting-backend/src/main/resources/authz/accounting.json`. Hesaplar backend her açıldığında platforma yayınlanır (`AuthzCatalogPublisher`); platform kataloğu uygulama `accounting` için `apiBasePath: /accounting/api`.
