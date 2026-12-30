-- Depo kartı: görünen ad, adres 2 (oda/kat), posta kodu, ülke, koordinat, Google place id, açıklama, varsayılan depo.
ALTER TABLE warehouse ADD COLUMN display_name VARCHAR(200);
ALTER TABLE warehouse ADD COLUMN address_line2 VARCHAR(200);
ALTER TABLE warehouse ADD COLUMN city VARCHAR(100);
ALTER TABLE warehouse ADD COLUMN postal_code VARCHAR(10);
ALTER TABLE warehouse ADD COLUMN country_code VARCHAR(2) NOT NULL DEFAULT 'US';
ALTER TABLE warehouse ADD COLUMN foreign_address BOOLEAN NOT NULL DEFAULT FALSE;
ALTER TABLE warehouse ADD COLUMN latitude NUMERIC(9,6);
ALTER TABLE warehouse ADD COLUMN longitude NUMERIC(9,6);
ALTER TABLE warehouse ADD COLUMN place_id VARCHAR(256);
ALTER TABLE warehouse ADD COLUMN description VARCHAR(1000);
ALTER TABLE warehouse ADD COLUMN is_default BOOLEAN NOT NULL DEFAULT FALSE;
-- Mevcut en eski depo varsayılan olsun.
UPDATE warehouse SET is_default = TRUE WHERE id = (SELECT MIN(id) FROM warehouse);
