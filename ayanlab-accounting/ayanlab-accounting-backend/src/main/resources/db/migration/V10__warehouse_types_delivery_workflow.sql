-- Depo: kısa kod, tip, irtibat, negatif stok izni.
ALTER TABLE warehouse ADD COLUMN code VARCHAR(20);
UPDATE warehouse SET code = CONCAT('WH-', CAST(id AS VARCHAR(20))) WHERE code IS NULL;
CREATE UNIQUE INDEX warehouse_code_uk ON warehouse (code);
ALTER TABLE warehouse ADD COLUMN warehouse_type VARCHAR(20) NOT NULL DEFAULT 'OWN';
ALTER TABLE warehouse ADD CONSTRAINT warehouse_type_chk CHECK (warehouse_type IN ('OWN', 'WAREHOUSE_ONLY', 'THIRD_PARTY', 'TRANSIT'));
ALTER TABLE warehouse ADD COLUMN contact_name VARCHAR(100);
ALTER TABLE warehouse ADD COLUMN contact_phone VARCHAR(20);
ALTER TABLE warehouse ADD COLUMN allow_negative_stock BOOLEAN NOT NULL DEFAULT FALSE;

-- İrsaliye onay akışı. Mevcut irsaliyeler zaten stok hareketi yazmış tamamlanmış kayıtlardır.
ALTER TABLE delivery_note ADD COLUMN status VARCHAR(20) NOT NULL DEFAULT 'COMPLETED';
ALTER TABLE delivery_note ALTER COLUMN status SET DEFAULT 'IN_PROGRESS';
ALTER TABLE delivery_note ADD CONSTRAINT delivery_note_status_chk
    CHECK (status IN ('IN_PROGRESS', 'CHANGES_REQUESTED', 'APPROVED', 'REJECTED', 'COMPLETED'));
ALTER TABLE delivery_note ADD COLUMN status_note VARCHAR(1000);
ALTER TABLE delivery_note ADD COLUMN created_by VARCHAR(100);
ALTER TABLE delivery_note ADD COLUMN approved_by VARCHAR(100);
ALTER TABLE delivery_note ADD COLUMN approved_at TIMESTAMP;
ALTER TABLE delivery_note ADD COLUMN completed_by VARCHAR(100);
ALTER TABLE delivery_note ADD COLUMN completed_at TIMESTAMP;

CREATE TABLE delivery_note_event (
    id                BIGSERIAL PRIMARY KEY,
    delivery_note_id  BIGINT       NOT NULL REFERENCES delivery_note (id),
    action            VARCHAR(30)  NOT NULL,
    actor             VARCHAR(100),
    note              VARCHAR(1000),
    created_at        TIMESTAMP    NOT NULL DEFAULT now()
);
CREATE INDEX delivery_note_event_idx ON delivery_note_event (delivery_note_id);
