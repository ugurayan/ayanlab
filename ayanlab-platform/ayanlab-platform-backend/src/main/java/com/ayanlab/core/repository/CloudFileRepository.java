package com.ayanlab.core.repository;

import com.ayanlab.core.entity.CloudFile;
import com.ayanlab.core.enums.FileStatusEnum;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.Collection;
import java.util.List;
import java.util.UUID;

/**
 * Database access for file metadata. Rows written before the status column existed have status and isDeleted
 * set to null; they count as uploaded and not deleted.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-12-20
 */
@Repository
public interface CloudFileRepository extends JpaRepository<CloudFile, UUID> {

    List<CloudFile> findByAppIdOrderByUpdatedAtDesc(UUID appId);

    @Query("""
            select f from CloudFile f
            where f.appId = :appId and f.entityType = :entityType and f.entityId = :entityId
              and (f.status is null or f.status = :uploaded)
              and (f.isDeleted is null or f.isDeleted = false)
            order by f.updatedAt desc
            """)
    List<CloudFile> findUploadedForEntity(@Param("appId") UUID appId,
                                          @Param("entityType") String entityType,
                                          @Param("entityId") UUID entityId,
                                          @Param("uploaded") FileStatusEnum uploaded);

    @Query("""
            select f from CloudFile f
            where f.appId = :appId and f.entityType = :entityType and f.entityId in :entityIds
              and (f.status is null or f.status = :uploaded)
              and (f.isDeleted is null or f.isDeleted = false)
            order by f.updatedAt desc
            """)
    List<CloudFile> findUploadedForEntities(@Param("appId") UUID appId,
                                            @Param("entityType") String entityType,
                                            @Param("entityIds") Collection<UUID> entityIds,
                                            @Param("uploaded") FileStatusEnum uploaded);

    @Query("""
            select coalesce(sum(f.sizeBytes), 0), count(f) from CloudFile f
            where f.appId = :appId
              and (f.status is null or f.status = :uploaded)
              and (f.isDeleted is null or f.isDeleted = false)
            """)
    List<Object[]> sumUploadedForApp(@Param("appId") UUID appId, @Param("uploaded") FileStatusEnum uploaded);

    @Query("""
            select f.entityId, coalesce(sum(f.sizeBytes), 0), count(f) from CloudFile f
            where f.appId = :appId and f.entityId in :entityIds
              and (f.status is null or f.status = :uploaded)
              and (f.isDeleted is null or f.isDeleted = false)
            group by f.entityId
            """)
    List<Object[]> sumUploadedByEntities(@Param("appId") UUID appId,
                                         @Param("entityIds") Collection<UUID> entityIds,
                                         @Param("uploaded") FileStatusEnum uploaded);

    List<CloudFile> findByEntityTypeAndEntityIdAndIsActiveTrue(String entityType, UUID entityId);
}
