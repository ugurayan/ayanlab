package com.ayanlab.core.repository;

import com.ayanlab.core.entity.Translation;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

/**
 * Database access for translations. Finds one message in one language, and lists an app's active
 * translations in a language.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-11-18
 */
public interface TranslationRepository extends JpaRepository<Translation, UUID> {
    Optional<Translation> findByAppIdAndLanguageAndMessageKey(UUID appId, String language, String messageKey);

    List<Translation> findByAppIdAndLanguageAndIsActiveTrue(UUID appId, String language);
}