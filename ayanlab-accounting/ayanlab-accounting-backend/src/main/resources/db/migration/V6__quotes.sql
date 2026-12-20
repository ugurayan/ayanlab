-- Teklifler: müşteriye verilen fiyat teklifi. Kabul edilip faturaya dönüştürülebilir.
CREATE TABLE quote (
    id            BIGSERIAL PRIMARY KEY,
    number        VARCHAR(32)  NOT NULL UNIQUE,
    customer_id   BIGINT       NOT NULL REFERENCES customer(id),
    title         VARCHAR(120),
    issue_date    DATE         NOT NULL,
    valid_until   DATE,
    status        VARCHAR(12)  NOT NULL CHECK (status IN ('DRAFT', 'SENT', 'ACCEPTED', 'REJECTED', 'CONVERTED')),
    conditions    VARCHAR(1000),
    ship_state    VARCHAR(2),
    locality_code VARCHAR(64)  NOT NULL,
    exempt        BOOLEAN      NOT NULL DEFAULT FALSE,
    subtotal      NUMERIC(12,2) NOT NULL DEFAULT 0,
    state_tax     NUMERIC(12,2) NOT NULL DEFAULT 0,
    local_tax     NUMERIC(12,2) NOT NULL DEFAULT 0,
    tax_total     NUMERIC(12,2) NOT NULL DEFAULT 0,
    total         NUMERIC(12,2) NOT NULL DEFAULT 0,
    invoice_id    BIGINT REFERENCES invoice(id)
);
CREATE INDEX quote_customer_idx ON quote (customer_id);

CREATE TABLE quote_line (
    id          BIGSERIAL PRIMARY KEY,
    quote_id    BIGINT        NOT NULL REFERENCES quote(id) ON DELETE CASCADE,
    product_id  BIGINT        REFERENCES product(id),
    description VARCHAR(255)  NOT NULL,
    quantity    NUMERIC(12,3) NOT NULL,
    unit_price  NUMERIC(12,2) NOT NULL,
    amount      NUMERIC(12,2) NOT NULL,
    taxable     BOOLEAN       NOT NULL DEFAULT TRUE
);
CREATE INDEX quote_line_quote_idx ON quote_line (quote_id);
