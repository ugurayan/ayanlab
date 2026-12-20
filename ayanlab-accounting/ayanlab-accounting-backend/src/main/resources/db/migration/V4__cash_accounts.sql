-- Kasa ve bankalar: nakit kasası ve banka hesapları. Ödemeler bir hesaba bağlanabilir.

CREATE TABLE cash_account (
    id                   BIGSERIAL PRIMARY KEY,
    name                 VARCHAR(120)  NOT NULL,
    account_type         VARCHAR(10)   NOT NULL DEFAULT 'CASH' CHECK (account_type IN ('CASH', 'BANK')),
    currency             VARCHAR(3)    NOT NULL DEFAULT 'USD',
    opening_balance      NUMERIC(14, 2) NOT NULL DEFAULT 0,
    opening_balance_date DATE          NOT NULL,
    active               BOOLEAN       NOT NULL DEFAULT TRUE,
    created_at           TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE payment ADD COLUMN account_id BIGINT REFERENCES cash_account (id);
CREATE INDEX payment_account_idx ON payment (account_id);
