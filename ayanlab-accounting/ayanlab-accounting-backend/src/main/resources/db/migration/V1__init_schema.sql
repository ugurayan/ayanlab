-- ayanlab-accounting v1 şeması (ABD, tek işletme)

CREATE TABLE business (
    id           BIGINT PRIMARY KEY,
    name         VARCHAR(200) NOT NULL,
    state_code   VARCHAR(2)      NOT NULL,
    timezone     VARCHAR(64)  NOT NULL DEFAULT 'America/New_York',
    created_at   TIMESTAMP    NOT NULL DEFAULT now()
);

CREATE TABLE business_nexus_state (
    business_id  BIGINT  NOT NULL REFERENCES business (id),
    state_code   VARCHAR(2) NOT NULL,
    PRIMARY KEY (business_id, state_code)
);

CREATE TABLE customer (
    id                      BIGSERIAL PRIMARY KEY,
    name                    VARCHAR(200) NOT NULL,
    email                   VARCHAR(200),
    ship_state              VARCHAR(2),
    ship_city               VARCHAR(100),
    ship_zip                VARCHAR(10),
    locality_code           VARCHAR(64)  NOT NULL DEFAULT '',
    exemption_certificate   VARCHAR(100),
    created_at              TIMESTAMP    NOT NULL DEFAULT now()
);

CREATE TABLE product (
    id          BIGSERIAL PRIMARY KEY,
    name        VARCHAR(200)   NOT NULL,
    unit_price  NUMERIC(12, 2) NOT NULL,
    taxable     BOOLEAN        NOT NULL DEFAULT TRUE,
    active      BOOLEAN        NOT NULL DEFAULT TRUE
);

CREATE TABLE invoice (
    id              BIGSERIAL PRIMARY KEY,
    number          VARCHAR(32)    NOT NULL UNIQUE,
    customer_id     BIGINT         NOT NULL REFERENCES customer (id),
    status          VARCHAR(20)    NOT NULL,
    issue_date      DATE           NOT NULL,
    due_date        DATE,
    ship_state      VARCHAR(2),
    locality_code   VARCHAR(64)    NOT NULL DEFAULT '',
    exempt          BOOLEAN        NOT NULL DEFAULT FALSE,
    subtotal        NUMERIC(12, 2) NOT NULL,
    state_tax       NUMERIC(12, 2) NOT NULL,
    local_tax       NUMERIC(12, 2) NOT NULL,
    tax_total       NUMERIC(12, 2) NOT NULL,
    total           NUMERIC(12, 2) NOT NULL,
    amount_paid     NUMERIC(12, 2) NOT NULL DEFAULT 0,
    created_at      TIMESTAMP      NOT NULL DEFAULT now()
);

CREATE TABLE invoice_line (
    id           BIGSERIAL PRIMARY KEY,
    invoice_id   BIGINT         NOT NULL REFERENCES invoice (id),
    product_id   BIGINT         REFERENCES product (id),
    description  VARCHAR(255)   NOT NULL,
    quantity     NUMERIC(12, 3) NOT NULL,
    unit_price   NUMERIC(12, 2) NOT NULL,
    amount       NUMERIC(12, 2) NOT NULL,
    taxable      BOOLEAN        NOT NULL
);

CREATE TABLE payment (
    id          BIGSERIAL PRIMARY KEY,
    invoice_id  BIGINT         NOT NULL REFERENCES invoice (id),
    amount      NUMERIC(12, 2) NOT NULL,
    paid_on     DATE           NOT NULL,
    method      VARCHAR(30)    NOT NULL
);

-- locality_code boş string = eyalet seviyesi oran (unique için NULL yerine '')
CREATE TABLE tax_jurisdiction (
    id                         BIGSERIAL PRIMARY KEY,
    state_code                 VARCHAR(2)       NOT NULL,
    locality_code              VARCHAR(64)   NOT NULL DEFAULT '',
    name                       VARCHAR(200)  NOT NULL,
    economic_nexus_threshold   NUMERIC(14, 2),
    source_url                 VARCHAR(500),
    verified                   BOOLEAN       NOT NULL DEFAULT FALSE,
    UNIQUE (state_code, locality_code)
);

CREATE TABLE tax_rate (
    id               BIGSERIAL PRIMARY KEY,
    jurisdiction_id  BIGINT       NOT NULL REFERENCES tax_jurisdiction (id),
    rate             NUMERIC(7, 5) NOT NULL,
    effective_from   DATE         NOT NULL,
    effective_to     DATE,
    source_url       VARCHAR(500),
    verified         BOOLEAN      NOT NULL DEFAULT FALSE
);
