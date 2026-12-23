package com.ayanlab.core.service.onboarding;

import com.ayanlab.core.entity.OrganizationVerification;
import com.ayanlab.core.entity.UserProfile;
import com.ayanlab.core.enums.MembershipRole;
import com.ayanlab.core.enums.MembershipStatus;
import com.ayanlab.core.enums.OrganizationVerificationStatus;
import com.ayanlab.core.repository.OrganizationMembershipRepository;
import com.ayanlab.core.repository.OrganizationRepository;
import com.ayanlab.core.repository.OrganizationUserRepository;
import com.ayanlab.core.repository.OrganizationVerificationRepository;
import com.ayanlab.core.repository.ProfileRoleRepository;
import com.ayanlab.core.repository.RoleRepository;
import com.ayanlab.core.repository.UserProfileRepository;
import com.ayanlab.core.entity.OrganizationMembership;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;
import java.util.UUID;

/**
 * Brings organisations and members that existed before onboarding into the new model: organisations become
 * APPROVED and their members ACTIVE, so no current user loses access. Idempotent: it only fills missing rows.
 * Members that hold the ORGANIZATION_ADMINISTRATOR role on their profile become ORGANIZATION_ADMIN.
 *
 * @createdDate 2026-12-21
 */
@Slf4j
@Component
@RequiredArgsConstructor
public class OrganizationOnboardingBackfill implements ApplicationRunner {

    static final String ORG_ADMIN_ROLE = "ORGANIZATION_ADMINISTRATOR";

    private final OrganizationRepository organizations;
    private final OrganizationUserRepository organizationUsers;
    private final OrganizationMembershipRepository memberships;
    private final OrganizationVerificationRepository verifications;
    private final UserProfileRepository profiles;
    private final ProfileRoleRepository profileRoles;
    private final RoleRepository roles;

    @Override
    public void run(ApplicationArguments args) {
        try {
            backfill();
        } catch (RuntimeException e) {
            // Startup must not fail because of a backfill; the gate fails closed until it succeeds on a later start.
            log.warn("[onboarding] backfill skipped: {}", e.getMessage());
        }
    }

    @Transactional
    public int backfill() {
        int changed = 0;
        for (var org : organizations.findAll()) {
            if (verifications.findByOrgId(org.getId()).isEmpty()) {
                var v = new OrganizationVerification();
                v.setId(UUID.randomUUID());
                v.markNew();
                v.setOrgId(org.getId());
                v.setStatus(OrganizationVerificationStatus.APPROVED);
                v.setDecidedAt(Instant.now());
                verifications.save(v);
                changed++;
            }
        }
        UUID adminRoleId = roles.findByCode(ORG_ADMIN_ROLE).map(r -> r.getId()).orElse(null);
        for (var link : organizationUsers.findAll()) {
            if (memberships.findByUserIdAndOrgId(link.getUserId(), link.getOrgId()).isPresent()) continue;
            var userProfiles = profiles.findByUserIdAndIsActiveTrueOrderByCreatedAtDesc(link.getUserId()).stream()
                    .filter(p -> link.getOrgId().equals(p.getOrganizationId()))
                    .toList();
            UUID appId = userProfiles.stream().map(UserProfile::getAppId).findFirst().orElse(null);
            boolean admin = adminRoleId != null && userProfiles.stream()
                    .anyMatch(p -> profileRoles.existsByProfileIdAndRoleId(p.getId(), adminRoleId));
            var m = new OrganizationMembership();
            m.setId(UUID.randomUUID());
            m.markNew();
            m.setUserId(link.getUserId());
            m.setOrgId(link.getOrgId());
            m.setAppId(appId);
            m.setStatus(MembershipStatus.ACTIVE);
            m.setRole(admin ? MembershipRole.ORGANIZATION_ADMIN : MembershipRole.MEMBER);
            memberships.save(m);
            changed++;
        }
        if (changed > 0) log.info("[onboarding] backfill created {} rows", changed);
        return changed;
    }
}
