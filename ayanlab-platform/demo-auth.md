# Platform — demo auth

> Kişisel/demo kimlik bilgileri. Login ekranında artık gösterilmiyor (public'e açılmasın diye kaldırıldı).
> Bu dosya repo içinde kayıt amaçlı; canlı ortamda bu hesapların şifrelerini değiştirin.

Login ekranında **Application** seçilmeli; aşağıdaki "App" sütunu ile eşleşmelidir.

| App  | E-posta                    | Şifre        | Rol / not                       |
|------|----------------------------|--------------|---------------------------------|
| core | `admin@core.local`         | `Admin123!`  | Core admin                      |
| core | `ugur.ayan@gmail.com`      | `superadmin` | `SUPER_ADMIN`                   |
| core | `superuser@platform.test`  | `password`   | `SUPER_ADMIN` (seed)            |
| core | `platform.admin@platform.test` | `password` | `ADMIN` (seed)               |
| hrm  | `next.is.future@icloud.com`| `password`   | `PLATFORM_ADMIN` (HRM)          |

Kaynak: `ayanlab-platform-backend/src/main/resources/db/authz/core.json`, `ayanlab-hrm/ayanlab-hrm-backend/src/main/resources/authz/users.json`.
