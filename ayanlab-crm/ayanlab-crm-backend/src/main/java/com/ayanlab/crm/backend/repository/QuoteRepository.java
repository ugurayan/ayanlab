package com.ayanlab.crm.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import com.ayanlab.crm.backend.domain.*;
import com.ayanlab.crm.backend.domain.CrmEnums.*;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface QuoteRepository extends JpaRepository<Quote, UUID> {
    List<Quote> findByOrgIdOrderByCreatedAtDesc(UUID orgId);
    long countByOrgId(UUID orgId);
    List<Quote> findByOrgIdAndCompanyId(UUID orgId, UUID companyId);
}
