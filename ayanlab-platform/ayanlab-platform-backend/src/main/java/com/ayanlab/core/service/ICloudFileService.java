package com.ayanlab.core.service;

import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.dto.cloudfile.CloudFileBatchItem;
import com.ayanlab.core.dto.cloudfile.CloudFilePresignRequest;
import com.ayanlab.core.dto.cloudfile.CloudFilePresignResult;
import com.ayanlab.core.dto.cloudfile.CloudFileEntityFiles;
import com.ayanlab.core.dto.cloudfile.CloudFileStorageUsage;
import com.ayanlab.core.dto.cloudfile.CloudFileUpdateRequest;
import com.ayanlab.core.dto.cloudfile.CloudFileView;
import com.ayanlab.core.entity.CloudFile;

import java.util.List;
import java.util.UUID;

/**
 * Contract for stored files. Upload is direct to Google Cloud Storage: presign creates the metadata row and a
 * signed PUT URL, complete verifies the object and marks the row UPLOADED. Downloads use short-lived signed
 * read URLs, created on request and never stored.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-12-20
 */
public interface ICloudFileService {

    CloudFilePresignResult presign(CloudFilePresignRequest request, CoreContext context);

    CloudFile complete(UUID fileId, CoreContext context);

    CloudFile get(UUID fileId, CoreContext context);

    List<CloudFileView> listForEntity(String entityType, UUID entityId, CoreContext context);

    List<CloudFile> listByApp(CoreContext context);

    String createDownloadUrl(UUID fileId, CoreContext context);

    List<CloudFileBatchItem> batchDownloadUrls(List<UUID> fileIds, CoreContext context);

    List<CloudFileEntityFiles> entityFiles(String entityType, List<UUID> entityIds, CoreContext context);

    CloudFile update(UUID fileId, CloudFileUpdateRequest request, CoreContext context);

    CloudFile approve(UUID fileId, String approvalDescription, CoreContext context);

    CloudFile reject(UUID fileId, String reason, CoreContext context);

    void delete(UUID fileId, CoreContext context);

    CloudFileStorageUsage storageUsage(List<UUID> entityIds, CoreContext context);

    CloudFileView toView(CloudFile file, CoreContext context, boolean withDownloadUrl);
}
