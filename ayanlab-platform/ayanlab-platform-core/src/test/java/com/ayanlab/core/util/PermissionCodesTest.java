package com.ayanlab.core.util;

import org.junit.jupiter.api.Test;

import java.util.List;
import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThat;

class PermissionCodesTest {

    @Test
    void buildsThreeSegmentCode() {
        assertThat(PermissionCodes.of("hrm", "shifts", "read")).isEqualTo("hrm:shifts:read");
    }

    @Test
    void validatesConcreteCodes() {
        assertThat(PermissionCodes.isValid("hrm:shifts:read")).isTrue();
        assertThat(PermissionCodes.isValid("ipms:lease.document:read")).isTrue();
        assertThat(PermissionCodes.isValid("hrm:shifts:*")).isFalse();
        assertThat(PermissionCodes.isValid("hrm:shifts:fly")).isFalse();
        assertThat(PermissionCodes.isValid("Staffiq:shifts:read")).isFalse();
        assertThat(PermissionCodes.isValid("ipms:leasing:leasing:read")).isFalse();
        assertThat(PermissionCodes.isValid("MANAGE_USERS")).isFalse();
        assertThat(PermissionCodes.isValid(null)).isFalse();
    }

    @Test
    void validatesGrantsWithWildcards() {
        assertThat(PermissionCodes.isValidGrant("hrm:*:*")).isTrue();
        assertThat(PermissionCodes.isValidGrant("hrm:shifts:*")).isTrue();
        assertThat(PermissionCodes.isValidGrant("hrm:*:read")).isTrue();
        assertThat(PermissionCodes.isValidGrant("*:shifts:read")).isFalse();
    }

    @Test
    void convertsLegacyFourSegmentCodes() {
        assertThat(PermissionCodes.fromLegacy("ipms:leasing:leasing:read")).contains("ipms:leasing:read");
        assertThat(PermissionCodes.fromLegacy("hrm:shifts:read")).contains("hrm:shifts:read");
        assertThat(PermissionCodes.fromLegacy("MANAGE_USERS")).isEqualTo(Optional.empty());
    }

    @Test
    void exactGrantImpliesSameCode() {
        assertThat(PermissionCodes.implies("hrm:shifts:read", "hrm:shifts:read")).isTrue();
        assertThat(PermissionCodes.implies("hrm:shifts:read", "hrm:shifts:update")).isFalse();
    }

    @Test
    void wildcardsImplyActions() {
        assertThat(PermissionCodes.implies("hrm:*:*", "hrm:workers:update")).isTrue();
        assertThat(PermissionCodes.implies("hrm:shifts:*", "hrm:shifts:delete")).isTrue();
        assertThat(PermissionCodes.implies("hrm:*:read", "hrm:finance:read")).isTrue();
    }

    @Test
    void manageIsAnOrdinaryAction() {
        assertThat(PermissionCodes.implies("hrm:shifts:manage", "hrm:shifts:manage")).isTrue();
        assertThat(PermissionCodes.implies("hrm:shifts:manage", "hrm:shifts:delete")).isFalse();
    }

    @Test
    void grantsNeverCrossAppsOrResources() {
        assertThat(PermissionCodes.implies("hrm:*:*", "crm:clients:read")).isFalse();
        assertThat(PermissionCodes.implies("hrm:shifts:*", "hrm:workers:read")).isFalse();
        assertThat(PermissionCodes.implies("hrm:*:read", "hrm:finance:update")).isFalse();
    }

    @Test
    void anyImpliesAcceptsLegacyRequiredCode() {
        List<String> grants = List.of("ipms:leasing:read");
        assertThat(PermissionCodes.anyImplies(grants, "ipms:leasing:leasing:read")).isTrue();
        assertThat(PermissionCodes.anyImplies(grants, "ipms:leasing:update")).isFalse();
        assertThat(PermissionCodes.anyImplies(null, "ipms:leasing:read")).isFalse();
    }
}
