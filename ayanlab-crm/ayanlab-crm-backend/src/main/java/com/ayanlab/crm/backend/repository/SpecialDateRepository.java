package com.ayanlab.crm.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import com.ayanlab.crm.backend.domain.*;
import com.ayanlab.crm.backend.domain.CrmEnums.*;
import java.util.List;
import java.util.UUID;

@Repository
public interface SpecialDateRepository extends JpaRepository<SpecialDate, UUID> {
    List<SpecialDate> findByOrgIdAndOwnerTypeAndOwnerIdOrderByDateValueAsc(UUID orgId, RecordType ownerType, UUID ownerId);
}
