package com.ayanlab.crm.backend.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import com.ayanlab.crm.backend.domain.*;
import com.ayanlab.crm.backend.domain.CrmEnums.*;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

@Repository
public interface RecordTagRepository extends JpaRepository<RecordTag, UUID> {
    List<RecordTag> findByOrgIdAndRecordTypeAndRecordId(UUID orgId, RecordType recordType, UUID recordId);
    void deleteByOrgIdAndRecordTypeAndRecordId(UUID orgId, RecordType recordType, UUID recordId);

    @org.springframework.data.jpa.repository.Modifying
    @org.springframework.transaction.annotation.Transactional
    void deleteByOrgIdAndTagNameIgnoreCase(UUID orgId, String tagName);
    @Query("select distinct t.tagName from RecordTag t where t.orgId = :orgId order by t.tagName")
    List<String> findDistinctTagNames(@Param("orgId") UUID orgId);
}
