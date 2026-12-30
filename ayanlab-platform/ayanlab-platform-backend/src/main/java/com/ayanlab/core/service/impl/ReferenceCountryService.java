package com.ayanlab.core.service.impl;

import com.ayanlab.core.entity.ReferenceCountry;
import com.ayanlab.core.repository.ReferenceCountryRepository;
import com.ayanlab.core.service.IReferenceCountryService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * Service for country reference data (read-only use).
 * Business logic for country reference data (read-only use): create, update, delete (soft and hard), set active, and find or list. Controllers call this class, and it calls the repository for the data. Validation errors use CoreException.
 * Access: this class does no app-scope or admin check. Access depends on the controller's permission annotation, and the controller has none for this area (see its security note).
 *
 * @createdDate 2026-11-26
 * @updateDate 2026-11-26
 */
@Service
@RequiredArgsConstructor
public class ReferenceCountryService implements IReferenceCountryService {

    private final ReferenceCountryRepository repository;

    @Override
    @Transactional(readOnly = true)
    public List<ReferenceCountry> listAll() {
        return repository.findByIsActiveTrueOrderByNameAsc();
    }

    @Override
    @Transactional(readOnly = true)
    public ReferenceCountry findByAlpha2(String alpha2) {
        if (alpha2 == null || alpha2.isBlank()) {
            return null;
        }
        return repository.findByAlpha2Code(alpha2.trim().toUpperCase()).orElse(null);
    }

    @Override
    @Transactional(readOnly = true)
    public List<ReferenceCountry> search(String query) {
        if (query == null || query.isBlank()) {
            return List.of();
        }
        String q = query.trim();
        if (q.length() == 2) {
            ReferenceCountry one = findByAlpha2(q);
            if (one != null) {
                return List.of(one);
            }
        }
        return repository.findTop50ByNameContainingIgnoreCaseAndIsActiveTrueOrderByNameAsc(q);
    }

    @Override
    @Transactional(readOnly = true)
    public List<ReferenceCountry> listByRegion(String region) {
        if (region == null || region.isBlank()) {
            return List.of();
        }
        return repository.findTop50ByRegionIgnoreCaseAndIsActiveTrueOrderByNameAsc(region.trim());
    }
}