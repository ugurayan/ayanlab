-- Fatura ve teklif şablonları (yazdırma/başlık/not ayarları). Tür başına en fazla bir varsayılan.
CREATE TABLE document_template (
    id                  BIGSERIAL PRIMARY KEY,
    doc_type            VARCHAR(10)  NOT NULL CHECK (doc_type IN ('INVOICE', 'QUOTE')),
    name                VARCHAR(120) NOT NULL,
    document_title      VARCHAR(120) NOT NULL,
    header_note         VARCHAR(500),
    footer_note         VARCHAR(500),
    show_tax_breakdown  BOOLEAN      NOT NULL DEFAULT TRUE,
    is_default          BOOLEAN      NOT NULL DEFAULT FALSE,
    created_at          TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX document_template_type_idx ON document_template (doc_type);
