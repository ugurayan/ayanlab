package com.ayanlab.core.repository;

import com.ayanlab.core.entity.ReferenceLanguage;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

/**
 * Database access for the language list. Finds a language by code, and lists active languages by name.
 *
 * @createdDate 2026-11-26
 * @updateDate 2026-11-26
 */
public interface ReferenceLanguageRepository extends JpaRepository<ReferenceLanguage, UUID> {

    Optional<ReferenceLanguage> findByCode(String code);

    List<ReferenceLanguage> findByIsActiveTrueOrderByNameAsc();

    List<ReferenceLanguage> findTop50ByNameContainingIgnoreCaseAndIsActiveTrueOrderByNameAsc(String namePart);

    List<ReferenceLanguage> findTop50ByCodeStartingWithIgnoreCaseAndIsActiveTrueOrderByCodeAsc(String codePrefix);
}