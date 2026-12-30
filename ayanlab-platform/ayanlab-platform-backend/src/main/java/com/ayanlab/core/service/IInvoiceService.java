package com.ayanlab.core.service;

import com.ayanlab.core.enums.InvoiceStatusEnum;
import com.ayanlab.core.entity.Invoice;

import java.util.List;
import java.util.UUID;

/**
 * Contract (interface) for Invoice operations. Controllers depend on this interface, not on the class, so the implementation can change without touching the controller. The method list is the operations other code may call. See the implementation class for the rules.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
public interface IInvoiceService extends IBaseService<Invoice> {

    List<Invoice> listByApp(UUID appId, InvoiceStatusEnum status);

    List<Invoice> listByProfile(UUID profileId);

    List<Invoice> listByOrganization(UUID organizationId);
}
