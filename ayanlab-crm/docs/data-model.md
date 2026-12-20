# CRM Veri Modeli - Iliskiler (Hedef Yapi)

Bu dokuman, Teamgram ekran goruntulerine (Organization, Contact, Opportunity, Product kartlari) ve mevcut `ayanlab-crm-backend` entity'lerine dayanir. Her iliskinin mevcut kodda karsiligi ve eksik olanlar ayri belirtilmistir.

## 1. Varlik haritasi

| Teamgram adi | Mevcut entity (tablo) | Not |
|---|---|---|
| Organization | `Company` (`crm_company`) | Tum ust-seviye iliskilerin sahibi |
| Contact | `Contact` (`crm_contact`), `companyId` | Bir contact bir organization'a bagli |
| Opportunity | `Opportunity` (`crm_opportunity`), `companyId`, `contactId` | |
| Quote | `Quote` (`crm_quote`), `companyId`, `contactId`, `opportunityId` | Satirlar `DocumentLine` |
| Sale Order / Purchase Order | `SalesOrder` (`crm_sales_order`), `direction` = CUSTOMER / SUPPLIER | Tek tablo, iki ayri sekme |
| Contract | `Contract` (`crm_contract`), `companyId`, `contactId` | |
| Product | `Product` (`crm_product`) | Katalog, org'a ozgu degil |
| Sold products | `DocumentLine` (`crm_document_line`) uzerinden turetilmis liste | Ayri tablo yok |
| Request / Help desk | `Ticket` (`crm_ticket`), `companyId`, `contactId` | |
| Notes | `Note` (`crm_note`), `recordType` + `recordId` | Polimorfik |
| Attachments | `Attachment` (`crm_attachment`), `recordType` + `recordId` | Polimorfik |
| Activities | `Activity` (`crm_activity`), `relations` (`crm_activity_relation`) | Birden fazla kayda baglanabilir |
| Tags | `TagCatalog` (`crm_tag`) + `RecordTag` (`crm_record_tag`) | Polimorfik |
| Addresses | **Yok** - `Company` ve `Contact` icinde duz alanlar | Eksik, bkz. 4.1 |
| Emails | `MailMessage` (`crm_mail_message`) | Kayit baglantisi yapisina bakilmali |
| Messages | `InternalMessage` (`crm_internal_message`) | Teamgram'da musteri mesaji mi ic mesaj mi, dogrulanmali |
| Feeds | `Post` (`crm_post`), `Company.publishToFeed` | |

## 2. Iliski matrisi (1-n, yon: ust -> alt)

### 2.1 Organization (Company) -> ...
| Alt varlik | Kardinalite | Baglanti |
|---|---|---|
| Contacts | 1-n | `crm_contact.company_id` |
| Attachments | 1-n | polimorfik: `recordType=COMPANY` |
| Notes | 1-n | polimorfik: `recordType=COMPANY` |
| Opportunities | 1-n | `crm_opportunity.company_id` |
| Sale Orders | 1-n | `crm_sales_order.company_id`, `direction=CUSTOMER` |
| Purchase Orders | 1-n | `crm_sales_order.company_id`, `direction=SUPPLIER` |
| Quotes | 1-n | `crm_quote.company_id` |
| Products | 1-n (dolayli) | Urunler org katalogunda; org'a ait satis satirlari `document_line` + order/quote uzerinden |
| Contracts | 1-n | `crm_contract.company_id` |
| Requests (Help desk) | 1-n | `crm_ticket.company_id` |
| Activities | 1-n | `crm_activity_relation` (`related_type=COMPANY`) |
| Tags | 1-n | `crm_record_tag` (`record_type=COMPANY`) |
| Addresses | 1-n | **Yeni tablo** `crm_address` (bkz. 4.1) |
| Messages | 1-n | `crm_internal_message` - iliski alani eklenmeli (bkz. 4.4) |
| Emails | 1-n | `crm_mail_message` - kayit baglantisi eklenmeli (bkz. 4.4) |
| Feeds | 1-n | `crm_post` - polimorfik kayit baglantisi |

### 2.2 Contact -> ...
Contact, ekran goruntusunde "Contact in company" olarak gorunuyor; yani bir contact tek organization'a baglidir (M:1). Contact'in alt kayitlari:

| Alt varlik | Kardinalite | Baglanti |
|---|---|---|
| Attachments, Notes, Activities, Tags, Addresses | 1-n | polimorfik `recordType=CONTACT` / `crm_address` |
| Opportunities | 1-n | `crm_opportunity.contact_id` (muhatap) |
| Quotes | 1-n | `crm_quote.contact_id` |
| Sale Orders | 1-n | **Eksik**: `crm_sales_order.contact_id` eklenmeli (bkz. 4.3) |
| Contracts | 1-n | `crm_contract.contact_id` |
| Requests (Help desk) | 1-n | `crm_ticket.contact_id` |
| Sold products | 1-n (dolayli) | Contact'e ait siparis satirlari |
| Emails / Messages / Feeds | 1-n | Polimorfik / iliski alani (bkz. 4.4) |

### 2.3 Opportunity -> ...
| Iliski | Kardinalite | Baglanti |
|---|---|---|
| Company (M:1) | | `company_id` |
| Contact - muhatap (M:1) | | `contact_id` |
| Contact - yonlendiren/saglayan (M:1, opsiyonel) | | **Eksik**: `referrer_contact_id` eklenmeli (bkz. 4.2) |
| Quotes (1-n) | | `crm_quote.opportunity_id` |
| Orders (1-n, dolayli) | | Quote -> Order zinciri |
| Notes, Attachments, Activities, Tags (1-n) | | Polimorfik |

### 2.4 Quote / Order / Contract / Ticket
- **Quote** (M:1): Company, Contact, Opportunity. 1-n: `DocumentLine` (`documentType=QUOTE`).
- **Order** (M:1): Company, Quote (opsiyonel). **Eksik**: Contact. 1-n: `DocumentLine` (`documentType=ORDER`). `direction` ile Sale / Purchase ayrilir.
- **Contract** (M:1): Company, Contact. Polimorfik kayit tipi listesinde yok, eklenmeli.
- **Ticket** (M:1): Company, Contact, assignee (`assigneeProfileId`). Opsiyonel Opportunity/Order baglantisi onerilir.

### 2.5 Product (katalog) -> ...
- 1-n: `DocumentLine` (quote/order satirlari). Satis gecmisi (Sold products) buradan turetilir.
- M:1: `ProductCategory`, `imageAttachmentId` (Attachment).

## 3. Polimorfik baglantilar - mevcut durum

`Attachment`, `Note`, `RecordTag`, `Post` ve `MailMessage` `(recordType, recordId)` ciftiyle baglanir. `RecordType` enum'u su an:

`COMPANY, CONTACT, OPPORTUNITY, QUOTE, ORDER, PRODUCT`

Eksik degerler: `CONTRACT`, `TICKET`, `ADDRESS` (gerekirse), `LEAD`.

Risk: Bu baglantilarda veritabani seviyesinde yabanci anahtar (FK) yoktur. Kayit silindiginde ozet kayitlar yetim kalabilir. Silme islemi uygulama katmaninda cascade edilmeli.

## 4. Onerilen degisiklikler (uygulama oncesi onay bekliyor)

### 4.1 Adres tablosu (yeni)
`crm_address`: `id`, `owner_type` (COMPANY/CONTACT/...), `owner_id`, `address_type` (BUSINESS, HOME, SHIPPING, BILLING, OTHER), `line1`, `line2`, `city`, `state`, `postal_code`, `country`, `is_primary`.
Company ve Contact icindeki `city/state/postalCode/country` alanlari bu tabloya tasinir (migrasyon ile).

### 4.2 Opportunity - yonlendiren kisi
`crm_opportunity.referrer_contact_id` (opsiyonel). "Yapan/saglayan kisi" ifadesinin "yonlendiren/kaynak kisi" anlamina geldigi varsayildi; farkli bir anlam ise bu madde degisir.

### 4.3 Sales order - contact
`crm_sales_order.contact_id` (opsiyonel) eklenmeli; Contact -> Orders iliskisi icin gerekli.

### 4.4 Mesaj ve e-posta baglantisi
- `crm_mail_message`: `record_type` + `record_id` (polimorfik) ya da `company_id`/`contact_id`.
- `crm_internal_message`: hangi kayda ait oldugunu tutan alan. Teamgram'da "Messages" sekmesinin ic mesaj mi musteri mesaji mi oldugu netlestirilmeli.

### 4.5 RecordType genisletme
`CONTRACT`, `TICKET`, `LEAD` eklenmeli. Enum degisikligi DB'de kolon tipini etkilemez, yalnizca uygulama tarafinda dogrulama gerektirir.

## 5. Acik sorular

1. Teamgram'da "Messages" ve "Emails" sekmeleri hangi kayda ait mesajlari gosteriyor? Bunu gormek icin Teamgram ekranlarinin (Messages, Emails, Addresses, Feeds) goruntuleri gerekli.
2. Bir contact birden fazla organization'da olabilir mi? Su an M:1 varsayildi.
3. "Contact (yapan yada saglayan kisi)" yonlendiren mi, yoksa Opportunity'nin sahibi mi?
4. Purchase Order icin ayri tablo mu, yoksa Sale Order ile ayni tablo + `direction` mi tercih edilir? Bu dokuman ikincisini onerir.

## 6. Uygulama notu

Veritabani degisiklikleri uzak Postgres'e `update` modunda uygulanmali; `create-drop` paylasilan kullanici tablolarini siler (bkz. memory: `feedback-never-restart-platform-with-create-drop`).
