package com.ayanlab.crm.backend.repository;

import com.ayanlab.crm.backend.domain.LookupValue;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface LookupValueRepository extends JpaRepository<LookupValue, UUID> {
    List<LookupValue> findByOrgIdOrderByKindAscSortOrderAsc(UUID orgId);
}
