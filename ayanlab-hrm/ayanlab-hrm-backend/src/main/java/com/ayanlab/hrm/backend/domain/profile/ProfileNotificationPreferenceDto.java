package com.ayanlab.hrm.backend.domain.profile;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;

public record ProfileNotificationPreferenceDto(
        @NotBlank String eventType,
        @NotNull Boolean sms,
        @NotNull Boolean email,
        @NotNull Boolean pullNotification,
        @NotNull Boolean internalMessage) {}
