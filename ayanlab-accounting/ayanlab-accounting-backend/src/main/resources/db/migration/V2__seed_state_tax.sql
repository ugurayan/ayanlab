-- Eyalet satış vergisi oranları (ÖRNEK, DOĞRULANMADI).
-- Kaynak: Tax Foundation "2026 sales tax rates" tablosu (https://taxfoundation.org/data/all/state/2026-sales-tax-rates/).
-- Üretime geçmeden önce her satır eyalet vergi dairesi kaynağından doğrulanmalı; doğrulanınca verified = TRUE yapılır.
-- Yerel (county/city) oranlar bu migration'da yok; TaxRate tablosu bunları locality_code ile destekler.
-- Ekonomik nexus eşikleri de doğrulanana kadar NULL bırakıldı.

INSERT INTO tax_jurisdiction (state_code, locality_code, name, economic_nexus_threshold, source_url, verified) VALUES
    ('CA', '', 'California', NULL, 'https://taxfoundation.org/data/all/state/2026-sales-tax-rates/', FALSE),
    ('TX', '', 'Texas',      NULL, 'https://taxfoundation.org/data/all/state/2026-sales-tax-rates/', FALSE),
    ('NY', '', 'New York',   NULL, 'https://taxfoundation.org/data/all/state/2026-sales-tax-rates/', FALSE),
    ('FL', '', 'Florida',    NULL, 'https://taxfoundation.org/data/all/state/2026-sales-tax-rates/', FALSE),
    ('WA', '', 'Washington', NULL, 'https://taxfoundation.org/data/all/state/2026-sales-tax-rates/', FALSE);

INSERT INTO tax_rate (jurisdiction_id, rate, effective_from, effective_to, source_url, verified)
SELECT id, rate, DATE '2026-01-01', NULL, 'https://taxfoundation.org/data/all/state/2026-sales-tax-rates/', FALSE
FROM (VALUES
    ('CA', 0.07250::numeric),
    ('TX', 0.06250::numeric),
    ('NY', 0.04000::numeric),
    ('FL', 0.06000::numeric),
    ('WA', 0.06500::numeric)
) AS r(state_code, rate)
JOIN tax_jurisdiction j ON j.state_code = r.state_code AND j.locality_code = '';
