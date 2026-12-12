package com.ayanlab.hrm.backend.domain.position;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.when;

import com.ayanlab.hrm.backend.domain.profile.ProfileJobRoleEntity;
import com.ayanlab.hrm.backend.domain.profile.ProfileJobRoleRepository;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceShift;
import java.util.List;
import java.util.Optional;
import java.util.Set;
import java.util.UUID;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

@ExtendWith(MockitoExtension.class)
class JobProfileMatcherTest {

    @Mock
    ProfileJobRoleRepository profileRoles;
    @Mock
    MarketplacePositionRepository positions;

    JobProfileMatcher matcher;

    @Test
    void openPositionAllowsAnyProfile() {
        matcher = new JobProfileMatcher(profileRoles, positions);
        assertTrue(JobProfileMatcher.allows(Set.of(), null));
    }

    @Test
    void restrictedPositionRequiresMatchingRole() {
        UUID barback = UUID.randomUUID();
        UUID server = UUID.randomUUID();
        assertTrue(JobProfileMatcher.allows(Set.of(barback), barback));
        assertFalse(JobProfileMatcher.allows(Set.of(server), barback));
        assertFalse(JobProfileMatcher.allows(Set.of(), barback));
    }

    @Test
    void missingProfileSeesOnlyOpenPositions() {
        matcher = new JobProfileMatcher(profileRoles, positions);
        assertEquals(Set.of(), matcher.jobRoleIdsFor(null));
    }

    @Test
    void filterVisibleHidesShiftsOutsideJobProfile() {
        matcher = new JobProfileMatcher(profileRoles, positions);
        UUID profileId = UUID.randomUUID();
        UUID barback = UUID.randomUUID();
        UUID server = UUID.randomUUID();
        UUID posBarback = UUID.randomUUID();
        UUID posServer = UUID.randomUUID();
        UUID posOpen = UUID.randomUUID();
        UUID posMissing = UUID.randomUUID();

        ProfileJobRoleEntity row = new ProfileJobRoleEntity();
        row.setProfileId(profileId);
        row.setJobRoleId(barback);
        when(profileRoles.findByProfileIdOrderByCreatedAtDesc(profileId)).thenReturn(List.of(row));

        MarketplacePosition pBarback = position(posBarback, barback);
        MarketplacePosition pServer = position(posServer, server);
        MarketplacePosition pOpen = position(posOpen, null);
        when(positions.findAllById(any())).thenReturn(List.of(pBarback, pServer, pOpen));

        MarketplaceShift sBarback = shift(posBarback);
        MarketplaceShift sServer = shift(posServer);
        MarketplaceShift sOpen = shift(posOpen);
        MarketplaceShift sMissing = shift(posMissing);

        List<MarketplaceShift> visible = matcher.filterVisible(
                List.of(sBarback, sServer, sOpen, sMissing), profileId);

        assertEquals(List.of(sBarback, sOpen), visible);
    }

    @Test
    void allowsPositionUsesProfileRoles() {
        matcher = new JobProfileMatcher(profileRoles, positions);
        UUID profileId = UUID.randomUUID();
        UUID role = UUID.randomUUID();
        ProfileJobRoleEntity row = new ProfileJobRoleEntity();
        row.setJobRoleId(role);
        when(profileRoles.findByProfileIdOrderByCreatedAtDesc(profileId)).thenReturn(List.of(row));
        UUID positionId = UUID.randomUUID();
        when(positions.findById(positionId)).thenReturn(Optional.of(position(positionId, role)));
        assertTrue(matcher.allowsPosition(profileId, positionId));
    }

    private static MarketplacePosition position(UUID id, UUID jobRoleId) {
        MarketplacePosition p = new MarketplacePosition();
        p.setId(id);
        p.setJobRoleId(jobRoleId);
        return p;
    }

    private static MarketplaceShift shift(UUID positionId) {
        MarketplaceShift s = new MarketplaceShift();
        s.setId(UUID.randomUUID());
        s.setPositionId(positionId);
        return s;
    }
}
