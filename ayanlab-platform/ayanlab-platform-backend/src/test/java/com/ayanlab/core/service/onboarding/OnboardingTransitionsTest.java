package com.ayanlab.core.service.onboarding;

import com.ayanlab.core.enums.MembershipStatus;
import com.ayanlab.core.enums.OrganizationVerificationStatus;
import com.ayanlab.core.exception.ConflictException;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

class OnboardingTransitionsTest {

    @Test
    void organisationPathFromDraftToApproved() {
        assertTrue(OnboardingTransitions.canMove(OrganizationVerificationStatus.DRAFT, OrganizationVerificationStatus.SUBMITTED));
        assertTrue(OnboardingTransitions.canMove(OrganizationVerificationStatus.SUBMITTED, OrganizationVerificationStatus.IN_REVIEW));
        assertTrue(OnboardingTransitions.canMove(OrganizationVerificationStatus.IN_REVIEW, OrganizationVerificationStatus.APPROVED));
    }

    @Test
    void approvalCannotBeSkipped() {
        assertFalse(OnboardingTransitions.canMove(OrganizationVerificationStatus.DRAFT, OrganizationVerificationStatus.APPROVED));
        assertFalse(OnboardingTransitions.canMove(OrganizationVerificationStatus.SUBMITTED, OrganizationVerificationStatus.APPROVED));
        assertThrows(ConflictException.class, () -> OnboardingTransitions.require(OrganizationVerificationStatus.SUBMITTED, OrganizationVerificationStatus.APPROVED));
    }

    @Test
    void approvedAndRejectedAreTerminal() {
        for (var to : OrganizationVerificationStatus.values()) {
            assertFalse(OnboardingTransitions.canMove(OrganizationVerificationStatus.APPROVED, to), "APPROVED -> " + to);
            assertFalse(OnboardingTransitions.canMove(OrganizationVerificationStatus.REJECTED, to), "REJECTED -> " + to);
        }
    }

    @Test
    void documentRequestLoopsBackToSubmitted() {
        assertTrue(OnboardingTransitions.canMove(OrganizationVerificationStatus.IN_REVIEW, OrganizationVerificationStatus.NEEDS_DOCUMENTS));
        assertTrue(OnboardingTransitions.canMove(OrganizationVerificationStatus.NEEDS_DOCUMENTS, OrganizationVerificationStatus.SUBMITTED));
    }

    @Test
    void rejectedMembershipCannotBecomeActive() {
        assertFalse(OnboardingTransitions.canMove(MembershipStatus.REJECTED, MembershipStatus.ACTIVE));
        assertThrows(ConflictException.class, () -> OnboardingTransitions.require(MembershipStatus.REJECTED, MembershipStatus.ACTIVE));
    }

    @Test
    void membershipPathRequestedToActiveAndSuspendAndBack() {
        assertTrue(OnboardingTransitions.canMove(MembershipStatus.REQUESTED, MembershipStatus.ACTIVE));
        assertTrue(OnboardingTransitions.canMove(MembershipStatus.ACTIVE, MembershipStatus.SUSPENDED));
        assertTrue(OnboardingTransitions.canMove(MembershipStatus.SUSPENDED, MembershipStatus.ACTIVE));
        assertFalse(OnboardingTransitions.canMove(MembershipStatus.REQUESTED, MembershipStatus.SUSPENDED));
    }
}
