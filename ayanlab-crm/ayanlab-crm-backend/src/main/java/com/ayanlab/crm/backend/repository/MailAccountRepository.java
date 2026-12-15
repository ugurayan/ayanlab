package com.ayanlab.crm.backend.repository;

import com.ayanlab.crm.backend.domain.MailAccount;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface MailAccountRepository extends JpaRepository<MailAccount, UUID> {

    Optional<MailAccount> findFirstByOrgId(UUID orgId);

    /** Every enabled mailbox across organizations, for the background sync. */
    List<MailAccount> findByEnabledTrue();
}
