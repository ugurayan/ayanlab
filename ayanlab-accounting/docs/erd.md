# Ayanlab Accounting — Entity Relationship Diagram

Veritabanı şeması (`accounting`) — Flyway migration V1–V6 ve entity sınıflarına göre.
Ayrıntılı kolonlar için `ayanlab-accounting-backend/src/main/resources/db/migration/` altındaki SQL dosyalarına bakın.

```mermaid
erDiagram
    BUSINESS ||--o{ BUSINESS_NEXUS_STATE : "nexus states"

    CUSTOMER ||--o{ INVOICE : "is billed"
    CUSTOMER ||--o{ QUOTE : "receives"
    CUSTOMER |o--o{ DELIVERY_NOTE : "receives (optional)"

    INVOICE ||--|{ INVOICE_LINE : "contains"
    PRODUCT |o--o{ INVOICE_LINE : "sold as (optional)"
    INVOICE ||--o{ PAYMENT : "is paid by"
    CASH_ACCOUNT |o--o{ PAYMENT : "receives (optional)"

    QUOTE ||--|{ QUOTE_LINE : "contains"
    PRODUCT |o--o{ QUOTE_LINE : "quoted as (optional)"
    QUOTE |o--o| INVOICE : "converted to"

    WAREHOUSE ||--o{ DELIVERY_NOTE : "ships from"
    DELIVERY_NOTE ||--|{ DELIVERY_NOTE_LINE : "contains"
    PRODUCT ||--o{ DELIVERY_NOTE_LINE : "moved"

    WAREHOUSE ||--o{ STOCK_TRANSFER : "transfers from"
    WAREHOUSE ||--o{ STOCK_TRANSFER : "transfers to"
    STOCK_TRANSFER ||--|{ STOCK_TRANSFER_LINE : "contains"
    PRODUCT ||--o{ STOCK_TRANSFER_LINE : "moved"

    PRODUCT ||--o{ STOCK_MOVEMENT : "moves"
    WAREHOUSE ||--o{ STOCK_MOVEMENT : "stored in"

    PRICE_LIST ||--|{ PRICE_LIST_LINE : "contains"
    PRODUCT ||--o{ PRICE_LIST_LINE : "priced in"

    TAX_JURISDICTION ||--o{ TAX_RATE : "has rates"

    BUSINESS {
        bigint id PK
        string name
        string state_code
    }
    CUSTOMER {
        bigint id PK
        string name
        string email
        string ship_state
        string locality_code
        string exemption_certificate
    }
    PRODUCT {
        bigint id PK
        string name
        decimal unit_price
        string sku
        string barcode
        string category
        string unit
        bool track_stock
        decimal purchase_price
        bool taxable
    }
    INVOICE {
        bigint id PK
        bigint customer_id FK
        string number
        date issue_date
        date due_date
        string status
        string ship_state
        bool exempt
        decimal subtotal
        decimal tax_total
        decimal total
        decimal amount_paid
    }
    INVOICE_LINE {
        bigint id PK
        bigint invoice_id FK
        bigint product_id FK
        string description
        decimal quantity
        decimal unit_price
        decimal amount
        bool taxable
    }
    PAYMENT {
        bigint id PK
        bigint invoice_id FK
        bigint account_id FK
        decimal amount
        date paid_on
        string method
    }
    CASH_ACCOUNT {
        bigint id PK
        string name
        string account_type
        string currency
        decimal opening_balance
        date opening_balance_date
        bool active
    }
    QUOTE {
        bigint id PK
        bigint customer_id FK
        bigint invoice_id FK
        string number
        string title
        date issue_date
        date valid_until
        string status
        decimal total
    }
    QUOTE_LINE {
        bigint id PK
        bigint quote_id FK
        bigint product_id FK
        string description
        decimal quantity
        decimal unit_price
        decimal amount
        bool taxable
    }
    WAREHOUSE {
        bigint id PK
        string name
        string address
        string state_code
        bool active
    }
    DELIVERY_NOTE {
        bigint id PK
        bigint warehouse_id FK
        bigint customer_id FK
        string number
        string direction
        string delivery_method
        date issue_date
    }
    DELIVERY_NOTE_LINE {
        bigint id PK
        bigint delivery_note_id FK
        bigint product_id FK
        decimal quantity
        string unit
    }
    STOCK_TRANSFER {
        bigint id PK
        bigint from_warehouse_id FK
        bigint to_warehouse_id FK
        string number
        date issue_date
    }
    STOCK_TRANSFER_LINE {
        bigint id PK
        bigint transfer_id FK
        bigint product_id FK
        decimal quantity
    }
    STOCK_MOVEMENT {
        bigint id PK
        bigint product_id FK
        bigint warehouse_id FK
        decimal quantity
        string movement_type
        string reference
        datetime moved_at
    }
    PRICE_LIST {
        bigint id PK
        string name
        string scope
        string category
        decimal bulk_discount_percent
    }
    PRICE_LIST_LINE {
        bigint id PK
        bigint price_list_id FK
        bigint product_id FK
        decimal base_price
        decimal discount_percent
        decimal new_price
    }
    TAX_JURISDICTION {
        bigint id PK
        string state_code
        string locality_code
        string name
        decimal economic_nexus_threshold
        bool verified
    }
    TAX_RATE {
        bigint id PK
        bigint jurisdiction_id FK
        decimal rate
        date effective_from
        date effective_to
        bool verified
    }
    BUSINESS_NEXUS_STATE {
        bigint business_id FK
        string state_code
    }
```

## Notlar

- **Bağımsız tablo:** `document_template` (fatura/teklif şablonu) hiçbir tabloya FK ile bağlı değil.
- **Tek işletme:** `business` tek kayıt olarak tasarlandı; diğer tablolarla FK yok.
- **Vergi referans verisi:** `tax_jurisdiction` / `tax_rate` oranları tutar. Fatura ve teklifler vergi tutarlarını kendi kolonlarında saklar; oran değişse de geçmiş belgeler değişmez.
- **Ödeme–kasa bağlantısı:** `payment.account_id` (V4) boş olabilir; eski ödemeler varsayılan kasaya bağlı sayılmaz.
- **Stok hareketi:** `stock_movement` teslimat ve transfer işlemlerinden üretilir; `reference` kaynak belgeyi tutar.
