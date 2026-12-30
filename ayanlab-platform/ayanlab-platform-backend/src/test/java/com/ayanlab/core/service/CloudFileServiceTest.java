package com.ayanlab.core.service;

import com.ayanlab.core.config.GcpStorageProperties;
import com.ayanlab.core.dto.CoreContext;
import com.ayanlab.core.dto.cloudfile.CloudFilePresignRequest;
import com.ayanlab.core.dto.cloudfile.CloudFileBatchItem;
import com.ayanlab.core.dto.cloudfile.CloudFileEntityFiles;
import com.ayanlab.core.dto.cloudfile.CloudFilePresignResult;
import com.ayanlab.core.dto.cloudfile.CloudFileStorageUsage;
import com.ayanlab.core.entity.CloudFile;
import com.ayanlab.core.enums.FileStatusEnum;
import com.ayanlab.core.exception.CoreException;
import com.ayanlab.core.repository.CloudFileRepository;
import com.ayanlab.core.service.impl.CloudFileService;
import com.ayanlab.core.upload.ExifCleanupPort;
import com.ayanlab.core.upload.PresignedUploadPort;
import org.junit.jupiter.api.Test;

import java.time.Duration;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.when;

class CloudFileServiceTest {

    private final UUID appId = UUID.randomUUID();
    private final UUID entityId = UUID.randomUUID();
    private final CloudFileRepository repository = mock(CloudFileRepository.class);
    private final PresignedUploadPort presign = mock(PresignedUploadPort.class);
    private final ExifCleanupPort exif = mock(ExifCleanupPort.class);
    private final GcpStorageProperties props = new GcpStorageProperties();
    private final CloudFileService service = new CloudFileService(repository, props, presign, exif);

    private CoreContext context() {
        CoreContext ctx = new CoreContext();
        ctx.setAppId(appId);
        ctx.setUserId(UUID.randomUUID());
        return ctx;
    }

    private CloudFilePresignRequest request(String entityType, String name, String contentType) {
        return new CloudFilePresignRequest(name, contentType, null, entityType, entityId, null, null,
                true, false, null, null, null, null, null);
    }

    @Test
    void presignBuildsAppEntityPathAndCreatesPendingRow() {
        props.setBucketName("bucket");
        props.setMaxUploadBytes(1000);
        when(presign.createUploadUrl(anyString(), anyString(), any(), any()))
                .thenAnswer(inv -> new PresignedUploadPort.PresignResult(
                        "https://signed", inv.getArgument(0), Duration.ofMinutes(30)));

        CloudFilePresignResult result = service.presign(request("Profile", "Me.JPG", "image/jpeg"), context());

        assertThat(result.cloudFilePath())
                .isEqualTo(appId + "/profile/" + entityId + "/" + result.fileId() + ".jpg");
        assertThat(result.headers()).containsEntry("Content-Type", "image/jpeg");
        assertThat(result.method()).isEqualTo("PUT");
        org.mockito.ArgumentCaptor<CloudFile> captor = org.mockito.ArgumentCaptor.forClass(CloudFile.class);
        org.mockito.Mockito.verify(repository).save(captor.capture());
        assertThat(captor.getValue().getStatus()).isEqualTo(FileStatusEnum.PENDING);
        assertThat(captor.getValue().getDownloadable()).isTrue();
    }

    @Test
    void presignRejectsInvalidEntityType() {
        props.setBucketName("bucket");
        assertThatThrownBy(() -> service.presign(request("bad-type!", "a.pdf", "application/pdf"), context()))
                .isInstanceOf(CoreException.class)
                .hasMessageContaining("entityType");
    }

    @Test
    void presignRejectsSizeAboveLimit() {
        props.setBucketName("bucket");
        props.setMaxUploadBytes(100);
        CloudFilePresignRequest big = new CloudFilePresignRequest("a.pdf", "application/pdf", 101L, "user",
                entityId, null, null, null, null, null, null, null, null, null);
        assertThatThrownBy(() -> service.presign(big, context())).isInstanceOf(CoreException.class);
    }

    @Test
    void downloadIsBlockedWhenNotDownloadable() {
        CloudFile row = uploadedRow(false, false, false);
        when(repository.findById(row.getId())).thenReturn(Optional.of(row));
        assertThatThrownBy(() -> service.createDownloadUrl(row.getId(), context()))
                .isInstanceOf(CoreException.class)
                .hasMessageContaining("not downloadable");
    }

    @Test
    void downloadIsBlockedUntilApprovedWhenApprovalNeeded() {
        CloudFile row = uploadedRow(true, true, false);
        when(repository.findById(row.getId())).thenReturn(Optional.of(row));
        assertThatThrownBy(() -> service.createDownloadUrl(row.getId(), context()))
                .isInstanceOf(CoreException.class)
                .hasMessageContaining("not approved");
    }

    @Test
    void downloadIsBlockedWhilePending() {
        CloudFile row = uploadedRow(true, false, false);
        row.setStatus(FileStatusEnum.PENDING);
        when(repository.findById(row.getId())).thenReturn(Optional.of(row));
        assertThatThrownBy(() -> service.createDownloadUrl(row.getId(), context()))
                .isInstanceOf(CoreException.class)
                .hasMessageContaining("not uploaded");
    }

    @Test
    void storageUsageFillsZeroForEntitiesWithoutFiles() {
        UUID withFiles = UUID.randomUUID();
        UUID empty = UUID.randomUUID();
        when(repository.sumUploadedByEntities(eq(appId), any(), eq(FileStatusEnum.UPLOADED)))
                .thenReturn(List.<Object[]>of(new Object[]{withFiles, 300L, 2L}));

        CloudFileStorageUsage usage = service.storageUsage(List.of(withFiles, empty), context());

        assertThat(usage.totalBytes()).isEqualTo(300L);
        assertThat(usage.fileCount()).isEqualTo(2L);
        assertThat(usage.byEntity()).hasSize(2);
        assertThat(usage.byEntity().get(1).entityId()).isEqualTo(empty);
        assertThat(usage.byEntity().get(1).bytes()).isZero();
    }

    @Test
    void batchDownloadReportsUnknownIdsWithoutFailingTheBatch() {
        UUID missing = UUID.randomUUID();
        List<CloudFileBatchItem> items = service.batchDownloadUrls(List.of(missing), context());
        assertThat(items).hasSize(1);
        assertThat(items.get(0).ok()).isFalse();
        assertThat(items.get(0).error()).isEqualTo("NOT_FOUND");
        assertThat(items.get(0).downloadUrl()).isNull();
    }

    @Test
    void batchDownloadReportsBlockedFilesAsForbidden() {
        CloudFile row = uploadedRow(false, false, false);
        when(repository.findAllById(any())).thenReturn(List.of(row));
        List<CloudFileBatchItem> items = service.batchDownloadUrls(List.of(row.getId()), context());
        assertThat(items.get(0).ok()).isFalse();
        assertThat(items.get(0).error()).isEqualTo("FORBIDDEN");
        assertThat(items.get(0).message()).contains("not downloadable");
    }

    @Test
    void batchDownloadRejectsMoreThan200Ids() {
        List<UUID> ids = new java.util.ArrayList<>();
        for (int i = 0; i < 201; i++) ids.add(UUID.randomUUID());
        assertThatThrownBy(() -> service.batchDownloadUrls(ids, context())).isInstanceOf(CoreException.class);
    }

    @Test
    void entityFilesReturnsEveryRequestedEntityEvenWithoutFiles() {
        UUID withoutFiles = UUID.randomUUID();
        List<CloudFileEntityFiles> result = service.entityFiles("customer", List.of(withoutFiles), context());
        assertThat(result).hasSize(1);
        assertThat(result.get(0).entityId()).isEqualTo(withoutFiles);
        assertThat(result.get(0).files()).isEmpty();
    }

    private CloudFile uploadedRow(boolean downloadable, boolean approvalNeeded, boolean approved) {
        CloudFile row = CloudFile.builder()
                .originalFileName("a.pdf")
                .cloudFileName("x")
                .cloudFilePath("p")
                .appId(appId)
                .bucketName("bucket")
                .downloadable(downloadable)
                .approvalNeeded(approvalNeeded)
                .status(FileStatusEnum.UPLOADED)
                .build();
        row.setId(UUID.randomUUID());
        row.setIsApproved(approved);
        return row;
    }
}
