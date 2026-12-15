package com.ayanlab.crm.backend.service;

import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.crm.backend.domain.AppNotification;
import com.ayanlab.crm.backend.domain.NotificationSetting;
import com.ayanlab.crm.backend.repository.AppNotificationRepository;
import com.ayanlab.crm.backend.repository.NotificationSettingRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.Collection;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Objects;
import java.util.UUID;

/** In-app notifications for the top-right panel, plus the company-wide retention setting. */
@Service
@RequiredArgsConstructor
public class NotificationService {

    public static final int DEFAULT_RETENTION_DAYS = 7;
    public static final int MAX_RETENTION_DAYS = 365;

    private final AppNotificationRepository notifications;
    private final NotificationSettingRepository settings;

    /** Unread notifications that have not expired yet, newest first. Read ones never come back. */
    @Transactional(readOnly = true)
    public List<AppNotification> active(CrmScope s) {
        Instant now = Instant.now();
        return notifications.findByOrgIdAndRecipientProfileIdOrderByCreatedAtDesc(s.orgId(), s.profileId()).stream()
                .filter(n -> n.getReadAt() == null && n.getExpiresAt().isAfter(now))
                .toList();
    }

    @Transactional
    public AppNotification markRead(CrmScope s, UUID id) {
        AppNotification n = notifications.findById(id)
                .filter(x -> x.getOrgId().equals(s.orgId()) && x.getRecipientProfileId().equals(s.profileId()))
                .orElseThrow(() -> new ResourceNotFoundException("Notification", "id", id));
        if (n.getReadAt() == null) n.setReadAt(Instant.now());
        return notifications.save(n);
    }

    @Transactional
    public int markAllRead(CrmScope s) {
        List<AppNotification> open = active(s);
        Instant now = Instant.now();
        open.forEach(n -> n.setReadAt(now));
        notifications.saveAll(open);
        return open.size();
    }

    /** Creates one notification per distinct recipient. The expiry follows the company's retention setting. */
    @Transactional
    public void notify(UUID orgId, Collection<UUID> recipients, String kind, String title, String body, String link) {
        if (recipients == null || recipients.isEmpty()) return;
        Instant expires = Instant.now().plus(retentionDays(orgId), ChronoUnit.DAYS);
        for (UUID recipient : new LinkedHashSet<>(recipients.stream().filter(Objects::nonNull).toList())) {
            AppNotification n = new AppNotification();
            n.setOrgId(orgId);
            n.setOwnerProfileId(recipient);
            n.setRecipientProfileId(recipient);
            n.setKind(kind);
            n.setTitle(title.length() > 200 ? title.substring(0, 200) : title);
            n.setBody(body);
            n.setLink(link);
            n.setExpiresAt(expires);
            notifications.save(n);
        }
    }

    @Transactional(readOnly = true)
    public int retentionDays(UUID orgId) {
        return settings.findFirstByOrgId(orgId).map(NotificationSetting::getRetentionDays).orElse(DEFAULT_RETENTION_DAYS);
    }

    /** Company-wide properties. Any member may read them; updating needs crm:settings:update (checked by the controller). */
    @Transactional(readOnly = true)
    public int settings(CrmScope s) {
        return retentionDays(s.orgId());
    }

    @Transactional
    public int saveRetention(CrmScope s, Integer days) {
        if (days == null || days < 1 || days > MAX_RETENTION_DAYS) {
            throw new BadRequestException("Notification duration must be between 1 and " + MAX_RETENTION_DAYS + " days");
        }
        NotificationSetting setting = settings.findFirstByOrgId(s.orgId()).orElseGet(() -> {
            NotificationSetting created = new NotificationSetting();
            created.setOrgId(s.orgId());
            created.setOwnerProfileId(s.profileId());
            created.setCreatedBy(s.profileId());
            return created;
        });
        setting.setRetentionDays(days);
        setting.setUpdatedBy(s.profileId());
        settings.save(setting);
        return days;
    }
}
