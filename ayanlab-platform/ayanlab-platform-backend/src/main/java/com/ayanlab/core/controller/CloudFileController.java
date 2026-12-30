package com.ayanlab.core.controller;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.condition.CoreBusinessApi;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.dto.cloudfile.CloudFileBatchItem;
import com.ayanlab.core.dto.cloudfile.CloudFileBatchRequest;
import com.ayanlab.core.dto.cloudfile.CloudFileEntityBatchRequest;
import com.ayanlab.core.dto.cloudfile.CloudFileEntityFiles;
import com.ayanlab.core.dto.cloudfile.CloudFilePresignRequest;
import com.ayanlab.core.dto.cloudfile.CloudFilePresignResult;
import com.ayanlab.core.dto.cloudfile.CloudFileStorageUsage;
import com.ayanlab.core.dto.cloudfile.CloudFileUpdateRequest;
import com.ayanlab.core.dto.cloudfile.CloudFileView;
import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.core.entity.CloudFile;
import com.ayanlab.core.service.ICloudFileService;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import java.util.stream.Collectors;

/**
 * File endpoints. Upload: presign, PUT the bytes to the returned URL, then complete. Read: download-url (signed,
 * short-lived). Storage usage per entity: storage-usage.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-12-20
 */
@Slf4j
@CoreBusinessApi
@RestController
@RequestMapping("/core/api/files")
@Tag(name = "Core · CloudFileController", description = "Google Cloud Storage files: presigned upload, metadata, signed download, approval, storage usage")
@RequiredArgsConstructor
public class CloudFileController extends BaseController {

    private static final String BASE_PATH = "/core/api/files";

    private final ICloudFileService cloudFileService;

    @PostMapping(value = "/presign", consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<CloudFilePresignResult>> presign(
            @RequestBody CloudFilePresignRequest body,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "presign-cloud-file", "POST", BASE_PATH + "/presign", headers, body, null);
        try {
            CloudFilePresignResult data = cloudFileService.presign(body, call.context());
            call.trace().success(Map.of("fileId", data.fileId(), "success", true));
            return createdBody(data, "Upload URL created", call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(value = "/{id}/complete", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<CloudFileView>> complete(
            @PathVariable UUID id,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "complete-cloud-file", "POST", BASE_PATH + "/{id}/complete", headers, null, Map.of("id", id));
        try {
            CloudFile row = cloudFileService.complete(id, call.context());
            call.trace().success(Map.of("id", id, "success", true));
            return okBody(cloudFileService.toView(row, call.context(), false), "File uploaded", call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping(produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<List<CloudFileView>>> list(@ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "list-cloud-files", "GET", BASE_PATH, headers, null, null);
        try {
            List<CloudFileView> data = cloudFileService.listByApp(call.context()).stream()
                    .map(f -> cloudFileService.toView(f, call.context(), false))
                    .toList();
            call.trace().success(Map.of("count", data.size(), "success", true));
            return ok(data, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping(value = "/entity/{entityType}/{entityId}", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<List<CloudFileView>>> listForEntity(
            @PathVariable String entityType,
            @PathVariable UUID entityId,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "list-entity-files", "GET", BASE_PATH + "/entity/{entityType}/{entityId}", headers, null,
                Map.of("entityType", entityType, "entityId", entityId));
        try {
            List<CloudFileView> data = cloudFileService.listForEntity(entityType, entityId, call.context());
            call.trace().success(Map.of("count", data.size(), "success", true));
            return ok(data, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping(value = "/{id}", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<CloudFileView>> get(
            @PathVariable UUID id,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "get-cloud-file", "GET", BASE_PATH + "/{id}", headers, null, Map.of("id", id));
        try {
            CloudFile row = cloudFileService.get(id, call.context());
            call.trace().success(Map.of("id", id, "success", true));
            return ok(cloudFileService.toView(row, call.context(), false), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @GetMapping(value = "/{id}/download-url", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<Map<String, String>>> downloadUrl(
            @PathVariable UUID id,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "download-url-cloud-file", "GET", BASE_PATH + "/{id}/download-url", headers, null, Map.of("id", id));
        try {
            String url = cloudFileService.createDownloadUrl(id, call.context());
            call.trace().success(Map.of("id", id, "success", true));
            return okBody(Map.of("url", url), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PatchMapping(value = "/{id}", consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<CloudFileView>> update(
            @PathVariable UUID id,
            @RequestBody CloudFileUpdateRequest body,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "update-cloud-file", "PATCH", BASE_PATH + "/{id}", headers, body, Map.of("id", id));
        try {
            CloudFile row = cloudFileService.update(id, body, call.context());
            call.trace().success(Map.of("id", id, "success", true));
            return ok(cloudFileService.toView(row, call.context(), false), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(value = "/{id}/approve", consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<CloudFileView>> approve(
            @PathVariable UUID id,
            @RequestBody(required = false) Map<String, String> body,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "approve-cloud-file", "POST", BASE_PATH + "/{id}/approve", headers, body, Map.of("id", id));
        try {
            String description = body != null ? body.get("approvalDescription") : null;
            CloudFile row = cloudFileService.approve(id, description, call.context());
            call.trace().success(Map.of("id", id, "success", true));
            return ok(cloudFileService.toView(row, call.context(), false), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @PostMapping(value = "/{id}/reject", consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<CloudFileView>> reject(
            @PathVariable UUID id,
            @RequestBody(required = false) Map<String, String> body,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "reject-cloud-file", "POST", BASE_PATH + "/{id}/reject", headers, body, Map.of("id", id));
        try {
            String reason = body != null ? body.get("approvalDescription") : null;
            CloudFile row = cloudFileService.reject(id, reason, call.context());
            call.trace().success(Map.of("id", id, "success", true));
            return ok(cloudFileService.toView(row, call.context(), false), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    @DeleteMapping(value = "/{id}", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<Map<String, Object>>> delete(
            @PathVariable UUID id,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "delete-cloud-file", "DELETE", BASE_PATH + "/{id}", headers, null, Map.of("id", id));
        try {
            cloudFileService.delete(id, call.context());
            call.trace().success(Map.of("id", id, "success", true));
            return okBody(Map.of("id", id, "deleted", true), call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    /**
     * Signed download URLs for many files at once (up to 200). Each item is ok with a URL, or carries an error
     * (NOT_FOUND, FORBIDDEN) with a message. The batch itself succeeds even when some items fail.
     */
    @PostMapping(value = "/download-urls", consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<List<CloudFileBatchItem>>> batchDownloadUrls(
            @RequestBody CloudFileBatchRequest body,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "batch-download-urls-cloud-files", "POST", BASE_PATH + "/download-urls", headers, null, null);
        try {
            List<CloudFileBatchItem> data = cloudFileService.batchDownloadUrls(body.fileIds(), call.context());
            long ok = data.stream().filter(CloudFileBatchItem::ok).count();
            call.trace().success(Map.of("count", data.size(), "ok", ok, "success", true));
            return okBody(data, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    /**
     * Uploaded files of many entities of one type (for example the icons of a customer list). Every entity id is
     * returned, with an empty list when it has no files. Files that may be downloaded carry a downloadUrl valid
     * until downloadUrlsExpireAt.
     */
    @PostMapping(value = "/entities/download-urls", consumes = MediaType.APPLICATION_JSON_VALUE, produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<List<CloudFileEntityFiles>>> entityDownloadUrls(
            @RequestBody CloudFileEntityBatchRequest body,
            @ClientHeaders ClientHeadersPayload headers) {
        TracedCall call = tracedCall(log, "entity-download-urls-cloud-files", "POST", BASE_PATH + "/entities/download-urls", headers, null,
                Map.of("entityType", String.valueOf(body.entityType())));
        try {
            List<CloudFileEntityFiles> data = cloudFileService.entityFiles(body.entityType(), body.entityIds(), call.context());
            call.trace().success(Map.of("entities", data.size(), "success", true));
            return okBody(data, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }

    private static UUID parseUuid(String value) {
        try {
            return UUID.fromString(value);
        } catch (IllegalArgumentException e) {
            throw new com.ayanlab.core.exception.CoreException("VALIDATION_ERROR", "Invalid entityId: " + value);
        }
    }

    /**
     * Storage used by uploaded files. Without entityIds the total for the app is returned. With entityIds
     * (comma-separated UUIDs) the total and the split per entity are returned.
     */
    @GetMapping(value = "/storage-usage", produces = MediaType.APPLICATION_JSON_VALUE)
    public ResponseEntity<ApiResponse<CloudFileStorageUsage>> storageUsage(
            @RequestParam(value = "entityIds", required = false) String entityIds,
            @ClientHeaders ClientHeadersPayload headers) {
        List<UUID> ids = entityIds == null || entityIds.isBlank()
                ? List.of()
                : Arrays.stream(entityIds.split(","))
                .map(String::trim)
                .filter(s -> !s.isEmpty())
                .map(CloudFileController::parseUuid)
                .distinct()
                .collect(Collectors.toList());
        TracedCall call = tracedCall(log, "storage-usage-cloud-files", "GET", BASE_PATH + "/storage-usage", headers, null,
                Map.of("entityCount", ids.size()));
        try {
            CloudFileStorageUsage data = cloudFileService.storageUsage(ids, call.context());
            call.trace().success(Map.of("totalBytes", data.totalBytes(), "success", true));
            return okBody(data, call.context());
        } catch (Exception e) {
            call.trace().error(e);
            throw e;
        }
    }
}
