package com.ayanlab.crm.backend.repository;

import com.ayanlab.crm.backend.domain.MailMessage;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface MailMessageRepository extends JpaRepository<MailMessage, UUID> {

    boolean existsByOrgIdAndFolderAndUidValue(UUID orgId, String folder, long uidValue);

    List<MailMessage> findTop100ByOrgIdOrderBySentAtDesc(UUID orgId);
}
