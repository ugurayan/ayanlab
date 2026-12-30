package com.ayanlab.core.repository;

import com.ayanlab.core.entity.InvoiceLineItem;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.UUID;

/**
 * Database access for invoice line items. Lists the items of an invoice in sort order, with an option to
 * return only active items.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
public interface InvoiceLineItemRepository extends JpaRepository<InvoiceLineItem, UUID> {

    List<InvoiceLineItem> findByInvoiceIdAndIsActiveTrueOrderBySortOrderAsc(UUID invoiceId);

    List<InvoiceLineItem> findByInvoiceIdOrderBySortOrderAsc(UUID invoiceId);
}
