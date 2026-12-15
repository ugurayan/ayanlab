package com.ayanlab.crm.backend.repository;

import com.ayanlab.crm.backend.domain.ProductCategory;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface ProductCategoryRepository extends JpaRepository<ProductCategory, UUID> {
    List<ProductCategory> findByOrgIdOrderByNameAsc(UUID orgId);
}
