package com.ayanlab.core.service;

import com.ayanlab.core.entity.InvoiceLineItem;

import java.util.List;
import java.util.UUID;

/**
 * Contract for invoice line-item operations. Implemented by InvoiceLineItemService.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
public interface IInvoiceLineItemService extends IBaseService<InvoiceLineItem> {

    List<InvoiceLineItem> listByInvoice(UUID invoiceId);
}
