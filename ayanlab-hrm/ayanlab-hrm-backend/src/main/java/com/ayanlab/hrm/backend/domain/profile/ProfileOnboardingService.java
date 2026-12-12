package com.ayanlab.hrm.backend.domain.profile;

import java.util.List;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

@Slf4j
@Service
@RequiredArgsConstructor
public class ProfileOnboardingService {

    private final ProfileJobRoleRepository jobRoleRepository;
    private final ProfileExperienceRepository experienceRepository;
    private final ProfileNotificationRepository notificationRepository;

    @Transactional
    public void persistSignupExtras(
            UUID profileId,
            UUID industryId,
            List<UUID> jobRoleIds,
            List<ExperienceInput> experiences
    ) {
        if (profileId == null) return;

        if (jobRoleIds != null) {
            for (UUID jobRoleId : jobRoleIds) {
                if (jobRoleId == null) continue;
                ProfileJobRoleEntity row = new ProfileJobRoleEntity();
                row.setProfileId(profileId);
                row.setJobRoleId(jobRoleId);
                row.setIndustryId(industryId);
                jobRoleRepository.save(row);
            }
        }

        if (experiences != null) {
            for (ExperienceInput exp : experiences) {
                if (exp == null) continue;
                ProfileExperienceEntity row = new ProfileExperienceEntity();
                row.setProfileId(profileId);
                row.setJobRoleId(exp.jobRoleId());
                row.setYears(exp.years() != null ? exp.years() : 0);
                row.setMonths(exp.months() != null ? exp.months() : 0);
                row.setDays(exp.days() != null ? exp.days() : 0);
                row.setNotes(exp.notes());
                experienceRepository.save(row);
            }
        }
    }

    @Transactional
    public void notify(UUID profileId, String kind, String title, String body) {
        if (profileId == null || !StringUtils.hasText(kind)) return;
        ProfileNotificationEntity n = new ProfileNotificationEntity();
        n.setProfileId(profileId);
        n.setKind(kind);
        n.setTitle(title);
        n.setBody(body);
        notificationRepository.save(n);
        log.debug("[profile-notif] profileId={} kind={}", profileId, kind);
    }

    @Transactional(readOnly = true)
    public List<ProfileNotificationEntity> listNotifications(UUID profileId) {
        return notificationRepository.findByProfileIdOrderByCreatedAtDesc(profileId);
    }

    public record ExperienceInput(UUID jobRoleId, Integer years, Integer months, Integer days, String notes) {}
}
