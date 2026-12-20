package com.ayanlab.crm.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import com.ayanlab.crm.backend.domain.*;
import com.ayanlab.crm.backend.domain.CrmEnums.*;
import java.util.List;
import java.util.UUID;

@Repository
public interface RecordLinkRepository extends JpaRepository<RecordLink, UUID> {
    List<RecordLink> findByOrgIdAndSourceTypeAndSourceId(UUID orgId, RecordType sourceType, UUID sourceId);
    List<RecordLink> findByOrgIdAndTargetTypeAndTargetId(UUID orgId, RecordType targetType, UUID targetId);
}
