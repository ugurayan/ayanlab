package com.ayanlab.crm.backend.repository;

import com.ayanlab.crm.backend.domain.Post;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface PostRepository extends JpaRepository<Post, UUID> {
    List<Post> findByOrgIdOrderByCreatedAtDesc(UUID orgId);
}
