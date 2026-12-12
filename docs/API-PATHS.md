# API path convention

Her deploy edilen backend kendi kök önekiyle yayınlanır:

| Ürün | Önek | Örnek |
|------|------|--------|
| platform (identity + RBAC + business) | `/core/api` | `POST /core/api/login`, `GET /core/api/users` |
| vault | `/vault/api` | `GET /vault/api/me` |
| crm | `/crm/api` | `GET /crm/api/...` |
| hrm | `/hrm/api` | `GET /hrm/api/health` |
| pms | `/pms/api` | `GET /pms/api/health` |
| booking | `/booking/api` | (stub) |
| comm | `/comm/api` | (stub) |

Eski `/auth/api/**`, `/ayanlabs/api/...` ve `/api/core/...` kullanımı kaldırıldı — platform tek kök: `/core/api/{entity}`.

Swagger her serviste aynı host portunda: `/swagger-ui/index.html` — bkz. [`API-SWAGGER.md`](API-SWAGGER.md).

Sabitler: `com.ayanlab.core.constant.ApiPathPrefixes`

PMS + platform auth/proxy: [`pms-platform-integration.md`](pms-platform-integration.md).
