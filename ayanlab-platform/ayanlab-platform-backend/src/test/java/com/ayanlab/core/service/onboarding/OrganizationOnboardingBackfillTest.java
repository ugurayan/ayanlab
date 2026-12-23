package com.ayanlab.core.service.onboarding;

import com.ayanlab.core.entity.Organization;
import com.ayanlab.core.entity.OrganizationMembership;
import com.ayanlab.core.entity.OrganizationVerification;
import com.ayanlab.core.entity.OrganizationUser;
import com.ayanlab.core.entity.UserProfile;
import com.ayanlab.core.enums.MembershipRole;
import com.ayanlab.core.enums.MembershipStatus;
import com.ayanlab.core.enums.OrganizationVerificationStatus;
import com.ayanlab.core.entity.Role;
import com.ayanlab.core.repository.OrganizationMembershipRepository;
import com.ayanlab.core.repository.OrganizationRepository;
import com.ayanlab.core.repository.OrganizationUserRepository;
import com.ayanlab.core.repository.OrganizationVerificationRepository;
import com.ayanlab.core.repository.ProfileRoleRepository;
import com.ayanlab.core.repository.RoleRepository;
import com.ayanlab.core.repository.UserProfileRepository;
import org.junit.jupiter.api.Test;
import org.mockito.ArgumentCaptor;

import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

class OrganizationOnboardingBackfillTest {

    @Test
    void existingOrganisationsAndMembersBecomeApprovedAndActive() {
        var orgs = mock(OrganizationRepository.class);
        var orgUsers = mock(OrganizationUserRepository.class);
        var memberships = mock(OrganizationMembershipRepository.class);
        var verifications = mock(OrganizationVerificationRepository.class);
        var profiles = mock(UserProfileRepository.class);
        var profileRoles = mock(ProfileRoleRepository.class);
        var roles = mock(RoleRepository.class);

        UUID orgId = UUID.randomUUID();
        UUID userId = UUID.randomUUID();
        var organization = new Organization();
        organization.setId(orgId);
        var link = new OrganizationUser();
        link.setUserId(userId);
        link.setOrgId(orgId);
        var profile = new UserProfile();
        profile.setId(UUID.randomUUID());
        profile.setUserId(userId);
        profile.setOrganizationId(orgId);
        profile.setAppId(UUID.randomUUID());
        var adminRole = new Role();
        adminRole.setId(UUID.randomUUID());

        when(orgs.findAll()).thenReturn(List.of(organization));
        when(orgUsers.findAll()).thenReturn(List.of(link));
        when(verifications.findByOrgId(orgId)).thenReturn(Optional.empty());
        when(memberships.findByUserIdAndOrgId(userId, orgId)).thenReturn(Optional.empty());
        when(profiles.findByUserIdAndIsActiveTrueOrderByCreatedAtDesc(userId)).thenReturn(List.of(profile));
        when(roles.findByCode(OrganizationOnboardingBackfill.ORG_ADMIN_ROLE)).thenReturn(Optional.of(adminRole));
        when(profileRoles.existsByProfileIdAndRoleId(any(), any())).thenReturn(false);

        var backfill = new OrganizationOnboardingBackfill(orgs, orgUsers, memberships, verifications, profiles, profileRoles, roles);
        int changed = backfill.backfill();

        assertEquals(2, changed);
        var vc = ArgumentCaptor.forClass(OrganizationVerification.class);
        verify(verifications).save(vc.capture());
        assertEquals(OrganizationVerificationStatus.APPROVED, vc.getValue().getStatus());
        var mc = ArgumentCaptor.forClass(OrganizationMembership.class);
        verify(memberships).save(mc.capture());
        assertEquals(MembershipStatus.ACTIVE, mc.getValue().getStatus());
        assertEquals(MembershipRole.MEMBER, mc.getValue().getRole());
        assertEquals(profile.getAppId(), mc.getValue().getAppId());
    }
}
