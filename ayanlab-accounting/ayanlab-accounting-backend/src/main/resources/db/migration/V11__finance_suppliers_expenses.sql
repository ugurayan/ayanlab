-- Tedarikçi (supplier) ve yetkili kişiler
CREATE TABLE supplier (
    id              BIGSERIAL PRIMARY KEY,
    name            VARCHAR(200) NOT NULL,
    company_name    VARCHAR(200),
    supplier_type   VARCHAR(12)  NOT NULL DEFAULT 'BUSINESS',
    tax_id          VARCHAR(9),
    email           VARCHAR(200),
    phone           VARCHAR(20),
    fax             VARCHAR(20),
    address_line1   VARCHAR(200),
    city            VARCHAR(100),
    state_code      CHAR(2),
    postal_code     VARCHAR(10),
    country_code    VARCHAR(2)   NOT NULL DEFAULT 'US',
    routing_number  VARCHAR(9),
    account_number  VARCHAR(34),
    currency_code   VARCHAR(3)   NOT NULL DEFAULT 'USD',
    rate_type       VARCHAR(4)   NOT NULL DEFAULT 'BUY',
    opening_balance NUMERIC(12,2) NOT NULL DEFAULT 0,
    active          BOOLEAN      NOT NULL DEFAULT TRUE,
    created_at      TIMESTAMP    NOT NULL DEFAULT now(),
    CONSTRAINT supplier_type_chk CHECK (supplier_type IN ('BUSINESS', 'INDIVIDUAL'))
);

CREATE TABLE supplier_contact (
    id           BIGSERIAL PRIMARY KEY,
    supplier_id  BIGINT       NOT NULL REFERENCES supplier (id),
    name         VARCHAR(200) NOT NULL,
    email        VARCHAR(200),
    phone        VARCHAR(20),
    notes        VARCHAR(500)
);

-- Çalışanlar: SSN tam olarak saklanmaz, yalnızca son 4 hane.
CREATE TABLE employee (
    id              BIGSERIAL PRIMARY KEY,
    full_name       VARCHAR(200) NOT NULL,
    email           VARCHAR(200),
    ssn_last4       CHAR(4),
    routing_number  VARCHAR(9),
    account_number  VARCHAR(34),
    category        VARCHAR(100),
    active          BOOLEAN      NOT NULL DEFAULT TRUE,
    created_at      TIMESTAMP    NOT NULL DEFAULT now()
);

-- Giderler (fiş / fatura)
CREATE TABLE expense (
    id             BIGSERIAL PRIMARY KEY,
    number         VARCHAR(32)  NOT NULL UNIQUE,
    title          VARCHAR(200) NOT NULL,
    supplier_id    BIGINT REFERENCES supplier (id),
    employee_id    BIGINT REFERENCES employee (id),
    category       VARCHAR(100),
    tags           VARCHAR(200),
    expense_date   DATE         NOT NULL,
    due_date       DATE,
    tax_rate       NUMERIC(7,4) NOT NULL DEFAULT 0,
    subtotal       NUMERIC(12,2) NOT NULL DEFAULT 0,
    tax_amount     NUMERIC(12,2) NOT NULL DEFAULT 0,
    total          NUMERIC(12,2) NOT NULL DEFAULT 0,
    amount_paid    NUMERIC(12,2) NOT NULL DEFAULT 0,
    payment_status VARCHAR(20)  NOT NULL DEFAULT 'UNPAID',
    created_at     TIMESTAMP    NOT NULL DEFAULT now(),
    CONSTRAINT expense_status_chk CHECK (payment_status IN ('UNPAID', 'PAID', 'EMPLOYEE_PAID'))
);

CREATE TABLE expense_payment (
    id          BIGSERIAL PRIMARY KEY,
    expense_id  BIGINT        NOT NULL REFERENCES expense (id),
    account_id  BIGINT        REFERENCES cash_account (id),
    amount      NUMERIC(12,2) NOT NULL,
    paid_on     DATE          NOT NULL,
    method      VARCHAR(30)   NOT NULL DEFAULT 'OTHER'
);

-- Kasa / banka manuel hareketleri (nakit girişi / çıkışı)
CREATE TABLE cash_transaction (
    id           BIGSERIAL PRIMARY KEY,
    account_id   BIGINT        NOT NULL REFERENCES cash_account (id),
    direction    VARCHAR(3)    NOT NULL,
    amount       NUMERIC(12,2) NOT NULL,
    txn_date     DATE          NOT NULL,
    description  VARCHAR(300),
    source       VARCHAR(20)   NOT NULL DEFAULT 'MANUAL',
    CONSTRAINT cash_txn_dir_chk CHECK (direction IN ('IN', 'OUT'))
);

-- Çekler: alınan (RECEIVED) veya verilen (ISSUED)
CREATE TABLE check_item (
    id            BIGSERIAL PRIMARY KEY,
    direction     VARCHAR(8)    NOT NULL,
    check_number  VARCHAR(40)   NOT NULL,
    bank_name     VARCHAR(200),
    party_name    VARCHAR(200),
    amount        NUMERIC(12,2) NOT NULL,
    due_date      DATE          NOT NULL,
    account_id    BIGINT        REFERENCES cash_account (id),
    status        VARCHAR(12)   NOT NULL DEFAULT 'PENDING',
    cleared_on    DATE,
    CONSTRAINT check_dir_chk CHECK (direction IN ('RECEIVED', 'ISSUED')),
    CONSTRAINT check_status_chk CHECK (status IN ('PENDING', 'CLEARED', 'BOUNCED'))
);

-- Ürün fiyat geçmişi
CREATE TABLE product_price_history (
    id              BIGSERIAL PRIMARY KEY,
    product_id      BIGINT        NOT NULL REFERENCES product (id),
    unit_price      NUMERIC(12,2) NOT NULL,
    purchase_price  NUMERIC(12,2) NOT NULL,
    changed_at      TIMESTAMP     NOT NULL DEFAULT now(),
    actor           VARCHAR(100)
);
CREATE INDEX product_price_history_idx ON product_price_history (product_id);
