package com.ayanlab.accounting.repository;

import com.ayanlab.accounting.domain.DocumentTemplate;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;

public interface DocumentTemplateRepository extends JpaRepository<DocumentTemplate, Long> {
    List<DocumentTemplate> findAllByDocTypeOrderByNameAsc(String docType);
    List<DocumentTemplate> findAllByDocTypeAndDefaultTemplateTrue(String docType);
    Optional<DocumentTemplate> findFirstByDocTypeAndDefaultTemplateTrueOrderByIdAsc(String docType);
}
