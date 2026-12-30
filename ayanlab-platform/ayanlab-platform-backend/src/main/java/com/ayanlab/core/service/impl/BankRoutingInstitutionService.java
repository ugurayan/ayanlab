package com.ayanlab.core.service.impl;

import com.ayanlab.core.entity.BankRoutingInstitution;
import com.ayanlab.core.repository.BankRoutingInstitutionRepository;
import com.ayanlab.core.service.IBankRoutingInstitutionService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * Service for routing-number reference data.
 * Business logic for routing-number reference data: create, update, delete (soft and hard), set active, and find or list. Controllers call this class, and it calls the repository for the data. Validation errors use CoreException.
 * Access: this class does no app-scope or admin check. Access depends on the controller's permission annotation, and the controller has none for this area (see its security note).
 *
 * @createdDate 2026-11-26
 * @updateDate 2026-11-26
 */
@Service
@RequiredArgsConstructor
public class BankRoutingInstitutionService implements IBankRoutingInstitutionService {

    private final BankRoutingInstitutionRepository repository;

    @Override
    @Transactional(readOnly = true)
    public BankRoutingInstitution lookupByRoutingNumber(String routingNumber) {
        if (routingNumber == null) {
            return null;
        }
        String normalized = routingNumber.replaceAll("\\D", "");
        if (normalized.length() != 9) {
            return null;
        }
        return repository.findByRoutingNumber(normalized).orElse(null);
    }

    @Override
    @Transactional(readOnly = true)
    public List<BankRoutingInstitution> search(String query) {
        if (query == null || query.isBlank()) {
            return List.of();
        }
        String q = query.trim();
        String digits = q.replaceAll("\\D", "");
        if (digits.length() >= 2) {
            return repository.findTop25ByRoutingNumberStartingWithAndIsActiveTrueOrderByRoutingNumberAsc(digits);
        }
        return repository.findTop25ByInstitutionNameContainingIgnoreCaseAndIsActiveTrueOrderByInstitutionNameAsc(q);
    }
}