package com.ayanlab.hrm.backend.domain.profile;

import com.ayanlab.core.exception.BadRequestException;
import java.util.ArrayList;
import java.util.EnumMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
@RequiredArgsConstructor
public class ProfileNotificationPreferenceService {

    private final ProfileNotificationPreferenceRepository repository;

    @Transactional(readOnly = true)
    public List<ProfileNotificationPreferenceDto> listOrDefaults(UUID profileId) {
        Map<ProfileNotificationEventType, ProfileNotificationPreferenceEntity> byType =
                new EnumMap<>(ProfileNotificationEventType.class);
        for (ProfileNotificationPreferenceEntity row :
                repository.findByProfileIdOrderByEventTypeAsc(profileId)) {
            byType.put(row.getEventType(), row);
        }

        List<ProfileNotificationPreferenceDto> out = new ArrayList<>();
        for (ProfileNotificationEventType type : ProfileNotificationEventType.values()) {
            ProfileNotificationPreferenceEntity existing = byType.get(type);
            if (existing != null) {
                out.add(toDto(existing));
            } else {
                out.add(defaultDto(type));
            }
        }
        return out;
    }

    @Transactional
    public List<ProfileNotificationPreferenceDto> replaceAll(
            UUID profileId, List<ProfileNotificationPreferenceDto> body) {
        if (body == null || body.isEmpty()) {
            throw new BadRequestException("preferences required");
        }

        Map<ProfileNotificationEventType, ProfileNotificationPreferenceDto> incoming =
                new EnumMap<>(ProfileNotificationEventType.class);
        for (ProfileNotificationPreferenceDto item : body) {
            ProfileNotificationEventType type =
                    ProfileNotificationEventType.fromCode(item.eventType())
                            .orElseThrow(
                                    () ->
                                            new BadRequestException(
                                                    "Unknown eventType: " + item.eventType()));
            if (incoming.containsKey(type)) {
                throw new BadRequestException("Duplicate eventType: " + type.name());
            }
            incoming.put(type, item);
        }

        Map<ProfileNotificationEventType, ProfileNotificationPreferenceEntity> existing =
                new EnumMap<>(ProfileNotificationEventType.class);
        for (ProfileNotificationPreferenceEntity row :
                repository.findByProfileIdOrderByEventTypeAsc(profileId)) {
            existing.put(row.getEventType(), row);
        }

        List<ProfileNotificationPreferenceEntity> toSave = new ArrayList<>();
        for (ProfileNotificationEventType type : ProfileNotificationEventType.values()) {
            ProfileNotificationPreferenceDto dto =
                    incoming.getOrDefault(type, defaultDto(type));
            ProfileNotificationPreferenceEntity entity =
                    existing.getOrDefault(type, newEntity(profileId, type));
            apply(entity, dto);
            toSave.add(entity);
        }
        repository.saveAll(toSave);
        return listOrDefaults(profileId);
    }

    private static ProfileNotificationPreferenceEntity newEntity(
            UUID profileId, ProfileNotificationEventType type) {
        ProfileNotificationPreferenceEntity entity = new ProfileNotificationPreferenceEntity();
        entity.setProfileId(profileId);
        entity.setEventType(type);
        return entity;
    }

    private static void apply(
            ProfileNotificationPreferenceEntity entity, ProfileNotificationPreferenceDto dto) {
        entity.setSms(Boolean.TRUE.equals(dto.sms()));
        entity.setEmail(Boolean.TRUE.equals(dto.email()));
        entity.setPullNotification(Boolean.TRUE.equals(dto.pullNotification()));
        entity.setInternalMessage(Boolean.TRUE.equals(dto.internalMessage()));
    }

    private static ProfileNotificationPreferenceDto toDto(ProfileNotificationPreferenceEntity e) {
        return new ProfileNotificationPreferenceDto(
                e.getEventType().name(),
                e.isSms(),
                e.isEmail(),
                e.isPullNotification(),
                e.isInternalMessage());
    }

    /** Sensible defaults: security-ish → email+SMS+internal; marketplace → email+pull+internal. */
    static ProfileNotificationPreferenceDto defaultDto(ProfileNotificationEventType type) {
        return switch (type) {
            case LOGIN, PASSWORD_UPDATE, SECURITY_ALERTS ->
                    new ProfileNotificationPreferenceDto(type.name(), true, true, true, true);
            case DOCUMENT_VERIFICATION, PAYMENTS ->
                    new ProfileNotificationPreferenceDto(type.name(), true, true, false, true);
            case SHIFT_REMINDER, SHIFT_UPDATES, MESSAGES ->
                    new ProfileNotificationPreferenceDto(type.name(), false, true, true, true);
            case JOB_APPLICATION_UPDATES,
                    JOB_POSTING_REPLIES,
                    NEW_JOBS,
                    COMPANY_UPDATES,
                    SOMEONE_FOLLOWS_ME,
                    MENTIONS ->
                    new ProfileNotificationPreferenceDto(type.name(), false, true, true, true);
        };
    }
}
