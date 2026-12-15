package com.ayanlab.crm.backend.repository;

import com.ayanlab.crm.backend.domain.InternalMessage;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface InternalMessageRepository extends JpaRepository<InternalMessage, UUID> {

    List<InternalMessage> findByOrgIdAndRecipientProfileIdAndHiddenByRecipientFalseOrderByCreatedAtDesc(UUID orgId, UUID recipientProfileId);

    List<InternalMessage> findByOrgIdAndSenderProfileIdAndHiddenBySenderFalseOrderByCreatedAtDesc(UUID orgId, UUID senderProfileId);

    long countByOrgIdAndRecipientProfileIdAndReadAtIsNullAndHiddenByRecipientFalse(UUID orgId, UUID recipientProfileId);

    @Query("select m from InternalMessage m where m.orgId = :org and "
            + "((m.senderProfileId = :me and m.recipientProfileId = :peer and m.hiddenBySender = false) or "
            + " (m.senderProfileId = :peer and m.recipientProfileId = :me and m.hiddenByRecipient = false)) "
            + "order by m.createdAt asc")
    List<InternalMessage> conversation(@Param("org") UUID org, @Param("me") UUID me, @Param("peer") UUID peer);

    List<InternalMessage> findByOrgIdAndRecipientProfileIdAndHiddenByRecipientTrueOrderByCreatedAtDesc(UUID orgId, UUID recipientProfileId);

    List<InternalMessage> findByOrgIdAndSenderProfileIdAndHiddenBySenderTrueOrderByCreatedAtDesc(UUID orgId, UUID senderProfileId);

    /** Unread message counts per sender, for the chat rail. Each row is {senderProfileId, count}. */
    @Query("select m.senderProfileId, count(m) from InternalMessage m where m.orgId = :org and m.recipientProfileId = :me "
            + "and m.readAt is null and m.hiddenByRecipient = false group by m.senderProfileId")
    List<Object[]> unreadBySender(@Param("org") UUID org, @Param("me") UUID me);
}
