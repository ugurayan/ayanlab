-- Müşteri pasifleştirme. Yeni belgede pasif müşteriyi engelleyen kural henüz yok (TODO).
ALTER TABLE customer ADD COLUMN active BOOLEAN NOT NULL DEFAULT TRUE;
