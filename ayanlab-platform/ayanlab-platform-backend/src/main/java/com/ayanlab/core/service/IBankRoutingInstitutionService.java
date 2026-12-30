package com.ayanlab.core.service;

import com.ayanlab.core.entity.BankRoutingInstitution;

import java.util.List;

/**
 * Contract for the routing-number reference data. Implemented by BankRoutingInstitutionService.
 *
 * @createdDate 2026-11-26
 * @updateDate 2026-11-26
 */
public interface IBankRoutingInstitutionService {

    BankRoutingInstitution lookupByRoutingNumber(String routingNumber);

    List<BankRoutingInstitution> search(String query);
}