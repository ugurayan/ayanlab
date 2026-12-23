package com.ayanlab.core.service.onboarding;

import com.ayanlab.core.enums.MembershipStatus;
import com.ayanlab.core.enums.OrganizationVerificationStatus;
import com.ayanlab.core.exception.ConflictException;

import java.util.EnumMap;
import java.util.EnumSet;
import java.util.Map;
import java.util.Set;

/**
 * Allowed state changes for organisation verification and membership. Any other move is rejected, so an
 * approval cannot be skipped and a rejected membership cannot silently become active.
 *
 * @createdDate 2026-12-21
 */
public final class OnboardingTransitions {

    private static final Map<OrganizationVerificationStatus, Set<OrganizationVerificationStatus>> ORG = new EnumMap<>(OrganizationVerificationStatus.class);
    private static final Map<MembershipStatus, Set<MembershipStatus>> MEMBERSHIP = new EnumMap<>(MembershipStatus.class);

    static {
        ORG.put(OrganizationVerificationStatus.DRAFT, EnumSet.of(OrganizationVerificationStatus.SUBMITTED));
        ORG.put(OrganizationVerificationStatus.SUBMITTED, EnumSet.of(OrganizationVerificationStatus.IN_REVIEW));
        ORG.put(OrganizationVerificationStatus.IN_REVIEW, EnumSet.of(
                OrganizationVerificationStatus.APPROVED,
                OrganizationVerificationStatus.REJECTED,
                OrganizationVerificationStatus.NEEDS_DOCUMENTS));
        ORG.put(OrganizationVerificationStatus.NEEDS_DOCUMENTS, EnumSet.of(OrganizationVerificationStatus.SUBMITTED));
        ORG.put(OrganizationVerificationStatus.APPROVED, EnumSet.noneOf(OrganizationVerificationStatus.class));
        ORG.put(OrganizationVerificationStatus.REJECTED, EnumSet.noneOf(OrganizationVerificationStatus.class));

        MEMBERSHIP.put(MembershipStatus.REQUESTED, EnumSet.of(MembershipStatus.ACTIVE, MembershipStatus.REJECTED));
        MEMBERSHIP.put(MembershipStatus.ACTIVE, EnumSet.of(MembershipStatus.SUSPENDED));
        MEMBERSHIP.put(MembershipStatus.SUSPENDED, EnumSet.of(MembershipStatus.ACTIVE));
        MEMBERSHIP.put(MembershipStatus.REJECTED, EnumSet.noneOf(MembershipStatus.class));
    }

    private OnboardingTransitions() {}

    public static boolean canMove(OrganizationVerificationStatus from, OrganizationVerificationStatus to) {
        return ORG.getOrDefault(from, Set.of()).contains(to);
    }

    public static boolean canMove(MembershipStatus from, MembershipStatus to) {
        return MEMBERSHIP.getOrDefault(from, Set.of()).contains(to);
    }

    public static void require(OrganizationVerificationStatus from, OrganizationVerificationStatus to) {
        if (!canMove(from, to)) {
            throw new ConflictException("Organisation verification cannot move from " + from + " to " + to);
        }
    }

    public static void require(MembershipStatus from, MembershipStatus to) {
        if (!canMove(from, to)) {
            throw new ConflictException("Membership cannot move from " + from + " to " + to);
        }
    }
}
