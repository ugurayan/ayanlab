-- Müşteri: tüzel/gerçek kişi, EIN/SSN, telefon, adres, varsayılan para birimi ve kur tipi.
ALTER TABLE customer ADD COLUMN customer_type VARCHAR(12) NOT NULL DEFAULT 'BUSINESS';
ALTER TABLE customer ADD CONSTRAINT customer_type_chk CHECK (customer_type IN ('BUSINESS', 'INDIVIDUAL'));
ALTER TABLE customer ADD COLUMN company_name VARCHAR(200);
ALTER TABLE customer ADD COLUMN tax_id VARCHAR(9);
ALTER TABLE customer ADD COLUMN phone VARCHAR(30);
ALTER TABLE customer ADD COLUMN address_line1 VARCHAR(200);
ALTER TABLE customer ADD COLUMN foreign_address BOOLEAN NOT NULL DEFAULT FALSE;
ALTER TABLE customer ADD COLUMN currency_code VARCHAR(3) NOT NULL DEFAULT 'USD';
ALTER TABLE customer ADD COLUMN rate_type VARCHAR(4) NOT NULL DEFAULT 'SELL';
ALTER TABLE customer ADD CONSTRAINT customer_rate_type_chk CHECK (rate_type IN ('BUY', 'SELL'));

-- Teklif: belge para birimi, kur (1 birim para = kaç USD) ve USD karşılığı toplam.
ALTER TABLE quote ADD COLUMN currency_code VARCHAR(3) NOT NULL DEFAULT 'USD';
ALTER TABLE quote ADD COLUMN exchange_rate NUMERIC(12,6) NOT NULL DEFAULT 1;
ALTER TABLE quote ADD COLUMN total_usd NUMERIC(12,2) NOT NULL DEFAULT 0;
