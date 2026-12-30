package com.ayanlab.core.repository;

import com.ayanlab.core.entity.User;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.*;

/**
 * Database access for users. Finds a user by email, mobile, or email or mobile within an app, checks whether
 * an email or mobile is taken, and counts active users.
 * Note: findAllByAppId returns every user of the app without paging.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
public interface UserRepository extends JpaRepository<User, UUID> {
    Optional<User> findByEmail(String email);
    boolean existsByEmail(String email);

    Optional<User> findByEmailAndAppId(String email, UUID appId);
    Optional<User> findByMobileAndAppId(String mobile, UUID appId);

    @Query("SELECT u FROM User u WHERE (u.email = :email OR u.mobile = :mobile) AND u.appId = :appId")
    Optional<User> findByEmailOrMobileAndAppId(@Param("email") String email, @Param("mobile") String mobile, @Param("appId") UUID appId);

    @Query("SELECT u FROM User u WHERE (u.email = :email OR u.mobile = :mobile) AND u.appId = :appId and u.id != :id")
    Optional<User> findByEmailOrMobileAndAppIdNotId(@Param("email") String email, @Param("mobile") String mobile, @Param("appId") UUID appId, @Param("id") UUID id);

    List<User> findAllByAppId(UUID appId, Pageable pageable);

    Page<User> findPageByAppId(UUID appId, Pageable pageable);

    long countByAppIdAndIsActiveTrue(UUID appId);

    long countByAppIdAndIsActiveTrueAndLastLoginAtGreaterThanEqual(UUID appId, java.time.Instant since);

    long countByAppIdAndIsActiveTrueAndCreatedAtGreaterThanEqual(UUID appId, java.time.Instant since);

    boolean existsByEmailAndAppId(String email, UUID appId);

    boolean existsByMobileAndAppId(String mobile, UUID appId);

    @Query("SELECT COUNT(u) > 0 FROM User u WHERE (u.email = :email OR u.mobile = :mobile) AND u.appId = :appId")
    boolean existsByEmailAndMobileAndAppId(@Param("email") String email, @Param("mobile") String mobile, @Param("appId") UUID appId);
}
