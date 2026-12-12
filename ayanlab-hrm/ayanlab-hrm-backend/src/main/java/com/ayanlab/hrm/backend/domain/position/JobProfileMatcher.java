package com.ayanlab.hrm.backend.domain.position;

import com.ayanlab.hrm.backend.domain.profile.ProfileJobRoleEntity;
import com.ayanlab.hrm.backend.domain.profile.ProfileJobRoleRepository;
import com.ayanlab.hrm.backend.domain.shift.MarketplaceShift;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Set;
import java.util.UUID;
import java.util.stream.Collectors;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

/**
 * Stage 1 of matching: does the worker's job profile satisfy the position's job definition?
 *
 * <p>Rule: a position with no {@code jobRoleId} is open to every profile. Otherwise the profile
 * must hold that job role. A missing profile sees only open positions (fail closed).
 */
@Component
@RequiredArgsConstructor
public class JobProfileMatcher {

    private final ProfileJobRoleRepository profileRoles;
    private final MarketplacePositionRepository positions;

    public Set<UUID> jobRoleIdsFor(UUID profileId) {
        if (profileId == null) {
            return Set.of();
        }
        return profileRoles.findByProfileIdOrderByCreatedAtDesc(profileId).stream()
                .map(ProfileJobRoleEntity::getJobRoleId)
                .collect(Collectors.toSet());
    }

    public static boolean allows(Set<UUID> profileJobRoleIds, UUID positionJobRoleId) {
        return positionJobRoleId == null || profileJobRoleIds.contains(positionJobRoleId);
    }

    public boolean allowsPosition(UUID profileId, MarketplacePosition position) {
        return allows(jobRoleIdsFor(profileId), position.getJobRoleId());
    }

    public boolean allowsPosition(UUID profileId, UUID positionId) {
        if (positionId == null) {
            return true;
        }
        return positions
                .findById(positionId)
                .map(p -> allowsPosition(profileId, p))
                .orElse(false);
    }

    /** Keeps only shifts whose position the profile may work. Preserves input order. */
    public List<MarketplaceShift> filterVisible(List<MarketplaceShift> shifts, UUID profileId) {
        Set<UUID> roles = jobRoleIdsFor(profileId);
        Set<UUID> positionIds = shifts.stream()
                .map(MarketplaceShift::getPositionId)
                .filter(Objects::nonNull)
                .collect(Collectors.toSet());
        Map<UUID, UUID> positionJobRole = new HashMap<>();
        if (!positionIds.isEmpty()) {
            positions.findAllById(positionIds).forEach(p -> positionJobRole.put(p.getId(), p.getJobRoleId()));
        }
        // Shift without a position: no job gate. Position missing from catalog: hidden (fail closed).
        return shifts.stream()
                .filter(s -> s.getPositionId() == null
                        || (positionJobRole.containsKey(s.getPositionId())
                                && allows(roles, positionJobRole.get(s.getPositionId()))))
                .toList();
    }
}
