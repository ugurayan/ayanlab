package com.ayanlab.core.service.impl;

import com.ayanlab.core.entity.ReferenceLanguage;
import com.ayanlab.core.repository.ReferenceLanguageRepository;
import com.ayanlab.core.service.IReferenceLanguageService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * Service for language reference data (read-only use).
 * Business logic for language reference data (read-only use): create, update, delete (soft and hard), set active, and find or list. Controllers call this class, and it calls the repository for the data. Validation errors use CoreException.
 * Access: this class does no app-scope or admin check. Access depends on the controller's permission annotation, and the controller has none for this area (see its security note).
 *
 * @createdDate 2026-11-26
 * @updateDate 2026-11-26
 */
@Service
@RequiredArgsConstructor
public class ReferenceLanguageService implements IReferenceLanguageService {

    private final ReferenceLanguageRepository repository;

    @Override
    @Transactional(readOnly = true)
    public List<ReferenceLanguage> listAll() {
        return repository.findByIsActiveTrueOrderByNameAsc();
    }

    @Override
    @Transactional(readOnly = true)
    public ReferenceLanguage findByCode(String code) {
        if (code == null || code.isBlank()) {
            return null;
        }
        return repository.findByCode(code.trim().toLowerCase()).orElse(null);
    }

    @Override
    @Transactional(readOnly = true)
    public List<ReferenceLanguage> search(String query) {
        if (query == null || query.isBlank()) {
            return List.of();
        }
        String q = query.trim();
        if (q.length() <= 3) {
            var byCode = repository.findTop50ByCodeStartingWithIgnoreCaseAndIsActiveTrueOrderByCodeAsc(q.toLowerCase());
            if (!byCode.isEmpty()) {
                return byCode;
            }
        }
        return repository.findTop50ByNameContainingIgnoreCaseAndIsActiveTrueOrderByNameAsc(q);
    }
}