-- Bireysel tedarikçilerde tam SSN saklanmaz: yalnızca son 4 hane.
ALTER TABLE supplier ADD COLUMN tax_id_last4 CHAR(4);
UPDATE supplier SET tax_id_last4 = SUBSTRING(tax_id, 6, 4), tax_id = NULL
 WHERE supplier_type = 'INDIVIDUAL' AND tax_id IS NOT NULL;
