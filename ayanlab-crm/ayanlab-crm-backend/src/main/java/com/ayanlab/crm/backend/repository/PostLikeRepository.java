package com.ayanlab.crm.backend.repository;

import com.ayanlab.crm.backend.domain.PostLike;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface PostLikeRepository extends JpaRepository<PostLike, UUID> {
    List<PostLike> findByOrgIdOrderByCreatedAtDesc(UUID orgId);
    List<PostLike> findByOrgIdAndProfileId(UUID orgId, UUID profileId);
    Optional<PostLike> findByOrgIdAndPostIdAndProfileId(UUID orgId, UUID postId, UUID profileId);
    long countByOrgIdAndPostId(UUID orgId, UUID postId);
    boolean existsByOrgIdAndPostIdAndProfileId(UUID orgId, UUID postId, UUID profileId);
    void deleteByOrgIdAndPostId(UUID orgId, UUID postId);
}
