package com.ayanlab.core.repository;

import com.ayanlab.core.entity.UserType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

/**
 * Database access for user types. Finds one by code, and lists active user types by code.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
@Repository
public interface UserTypeRepository extends JpaRepository<UserType, UUID> {
    Optional<UserType> findByCode(String code);

    List<UserType> findByIsActiveTrueOrderByCodeAsc();
}

