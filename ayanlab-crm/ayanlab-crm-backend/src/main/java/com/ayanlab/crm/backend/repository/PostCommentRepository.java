package com.ayanlab.crm.backend.repository;

import com.ayanlab.crm.backend.domain.PostComment;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface PostCommentRepository extends JpaRepository<PostComment, UUID> {
    List<PostComment> findByOrgIdOrderByCreatedAtDesc(UUID orgId);
    List<PostComment> findByOrgIdAndPostIdOrderByCreatedAtAsc(UUID orgId, UUID postId);
    long countByOrgIdAndPostId(UUID orgId, UUID postId);
    void deleteByOrgIdAndPostId(UUID orgId, UUID postId);
}
