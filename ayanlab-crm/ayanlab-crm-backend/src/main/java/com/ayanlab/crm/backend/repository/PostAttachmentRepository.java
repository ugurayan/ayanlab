package com.ayanlab.crm.backend.repository;

import com.ayanlab.crm.backend.domain.PostAttachment;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Collection;
import java.util.List;
import java.util.UUID;

@Repository
public interface PostAttachmentRepository extends JpaRepository<PostAttachment, UUID> {
    List<PostAttachment> findByOrgIdAndPostIdIn(UUID orgId, Collection<UUID> postIds);
    void deleteByOrgIdAndPostId(UUID orgId, UUID postId);
}
