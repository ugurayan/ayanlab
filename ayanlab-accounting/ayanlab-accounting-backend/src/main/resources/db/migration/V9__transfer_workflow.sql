-- Depolar arası transfer: başlık, onay akışı (IN_PROGRESS → APPROVED → COMPLETED, ayrıca CHANGES_REQUESTED / REJECTED) ve olay geçmişi.
ALTER TABLE stock_transfer ADD COLUMN title VARCHAR(120);
-- Mevcut transferler zaten stok hareketi yazılmış tamamlanmış kayıtlardır.
ALTER TABLE stock_transfer ADD COLUMN status VARCHAR(20) NOT NULL DEFAULT 'COMPLETED';
ALTER TABLE stock_transfer ALTER COLUMN status SET DEFAULT 'IN_PROGRESS';
ALTER TABLE stock_transfer ADD CONSTRAINT stock_transfer_status_chk
    CHECK (status IN ('IN_PROGRESS', 'CHANGES_REQUESTED', 'APPROVED', 'REJECTED', 'COMPLETED'));
ALTER TABLE stock_transfer ADD COLUMN status_note VARCHAR(1000);
ALTER TABLE stock_transfer ADD COLUMN created_by VARCHAR(100);
ALTER TABLE stock_transfer ADD COLUMN approved_by VARCHAR(100);
ALTER TABLE stock_transfer ADD COLUMN approved_at TIMESTAMP;
ALTER TABLE stock_transfer ADD COLUMN completed_by VARCHAR(100);
ALTER TABLE stock_transfer ADD COLUMN completed_at TIMESTAMP;

CREATE TABLE stock_transfer_event (
    id           BIGSERIAL PRIMARY KEY,
    transfer_id  BIGINT        NOT NULL REFERENCES stock_transfer (id),
    action       VARCHAR(30)   NOT NULL,
    actor        VARCHAR(100),
    note         VARCHAR(1000),
    created_at   TIMESTAMP     NOT NULL DEFAULT now()
);
CREATE INDEX stock_transfer_event_idx ON stock_transfer_event (transfer_id);
