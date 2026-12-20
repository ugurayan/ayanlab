-- Stok modülü: ürün kartı alanları, depolar, irsaliyeler, depolar arası transfer, stok defteri, fiyat listeleri

ALTER TABLE product ADD COLUMN sku             VARCHAR(64);
ALTER TABLE product ADD COLUMN barcode         VARCHAR(64);
ALTER TABLE product ADD COLUMN category        VARCHAR(100);
ALTER TABLE product ADD COLUMN unit            VARCHAR(20)    NOT NULL DEFAULT 'Each';
ALTER TABLE product ADD COLUMN track_stock     BOOLEAN        NOT NULL DEFAULT TRUE;
ALTER TABLE product ADD COLUMN purchase_price  NUMERIC(12, 2) NOT NULL DEFAULT 0;
ALTER TABLE product ADD COLUMN critical_stock  NUMERIC(12, 3);
ALTER TABLE product ADD COLUMN critical_alert  BOOLEAN        NOT NULL DEFAULT FALSE;
CREATE UNIQUE INDEX product_sku_uq ON product (sku);

CREATE TABLE warehouse (
    id          BIGSERIAL PRIMARY KEY,
    name        VARCHAR(200) NOT NULL,
    address     VARCHAR(300),
    state_code  VARCHAR(2),
    active      BOOLEAN      NOT NULL DEFAULT TRUE
);

CREATE TABLE delivery_note (
    id              BIGSERIAL PRIMARY KEY,
    number          VARCHAR(32)  NOT NULL UNIQUE,
    direction       VARCHAR(3)   NOT NULL,
    title           VARCHAR(200),
    warehouse_id    BIGINT       NOT NULL REFERENCES warehouse (id),
    customer_id     BIGINT       REFERENCES customer (id),
    counterparty    VARCHAR(200),
    ship_address    VARCHAR(300),
    ship_city       VARCHAR(100),
    ship_zip        VARCHAR(10),
    ship_state      VARCHAR(2),
    delivery_method VARCHAR(20)  NOT NULL,
    driver_name     VARCHAR(100),
    vehicle_plate   VARCHAR(20),
    issue_date      DATE         NOT NULL,
    ship_at         TIMESTAMP,
    created_at      TIMESTAMP    NOT NULL DEFAULT now()
);

CREATE TABLE delivery_note_line (
    id               BIGSERIAL PRIMARY KEY,
    delivery_note_id BIGINT         NOT NULL REFERENCES delivery_note (id),
    product_id       BIGINT         NOT NULL REFERENCES product (id),
    quantity         NUMERIC(12, 3) NOT NULL,
    unit             VARCHAR(20)    NOT NULL
);

CREATE TABLE stock_transfer (
    id                 BIGSERIAL PRIMARY KEY,
    number             VARCHAR(32) NOT NULL UNIQUE,
    from_warehouse_id  BIGINT      NOT NULL REFERENCES warehouse (id),
    to_warehouse_id    BIGINT      NOT NULL REFERENCES warehouse (id),
    delivered_by       VARCHAR(100),
    received_by        VARCHAR(100),
    issue_date         DATE        NOT NULL,
    ship_at            TIMESTAMP,
    created_at         TIMESTAMP   NOT NULL DEFAULT now()
);

CREATE TABLE stock_transfer_line (
    id           BIGSERIAL PRIMARY KEY,
    transfer_id  BIGINT         NOT NULL REFERENCES stock_transfer (id),
    product_id   BIGINT         NOT NULL REFERENCES product (id),
    quantity     NUMERIC(12, 3) NOT NULL
);

-- Stok defteri: miktar işaretli (+ giriş, - çıkış). Stok seviyesi bu tablonun toplamıdır.
CREATE TABLE stock_movement (
    id             BIGSERIAL PRIMARY KEY,
    product_id     BIGINT         NOT NULL REFERENCES product (id),
    warehouse_id   BIGINT         NOT NULL REFERENCES warehouse (id),
    quantity       NUMERIC(12, 3) NOT NULL,
    movement_type  VARCHAR(20)    NOT NULL,
    reference      VARCHAR(64),
    counterparty   VARCHAR(200),
    moved_at       TIMESTAMP      NOT NULL
);

CREATE TABLE price_list (
    id                     BIGSERIAL PRIMARY KEY,
    name                   VARCHAR(200) NOT NULL,
    scope                  VARCHAR(20)  NOT NULL,
    category               VARCHAR(100),
    bulk_discount_percent  NUMERIC(5, 2),
    created_at             TIMESTAMP    NOT NULL DEFAULT now()
);

CREATE TABLE price_list_line (
    id               BIGSERIAL PRIMARY KEY,
    price_list_id    BIGINT        NOT NULL REFERENCES price_list (id),
    product_id       BIGINT        NOT NULL REFERENCES product (id),
    base_price       NUMERIC(12, 2) NOT NULL,
    discount_percent NUMERIC(5, 2) NOT NULL DEFAULT 0,
    new_price        NUMERIC(12, 2) NOT NULL
);
