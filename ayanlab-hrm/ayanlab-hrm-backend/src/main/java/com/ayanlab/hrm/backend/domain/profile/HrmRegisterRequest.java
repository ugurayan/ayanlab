package com.ayanlab.hrm.backend.domain.profile;

import com.ayanlab.core.dto.request.RegisterRequest;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import java.util.List;
import java.util.UUID;

/**
 * HRM register body = Core {@link RegisterRequest} fields + profile-scoped signup extras.
 */
public record HrmRegisterRequest(
        @NotBlank @Email String email,
        @NotBlank @Size(min = 8) String password,
        @NotBlank String firstName,
        @NotBlank String lastName,
        @NotBlank String phone,
        String phoneCountryIso,
        String phoneCountryCode,
        Boolean sendEmail,
        Boolean sendSms,
        String emailTemplateCode,
        String smsTemplateCode,
        String profileType,
        UUID industryId,
        List<UUID> jobRoleIds,
        List<ExperienceDto> experiences
) {
    public RegisterRequest toCore() {
        return new RegisterRequest(
                email,
                password,
                firstName,
                lastName,
                phone,
                phoneCountryIso,
                phoneCountryCode,
                sendEmail,
                sendSms,
                emailTemplateCode,
                smsTemplateCode,
                profileType
        );
    }

    public record ExperienceDto(UUID jobRoleId, Integer years, Integer months, Integer days, String notes) {}
}
