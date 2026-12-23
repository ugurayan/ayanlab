package com.ayanlab.core.service.onboarding;

import com.ayanlab.core.dto.request.OrganizationProfileRequest;
import com.ayanlab.core.exception.BadRequestException;
import org.junit.jupiter.api.Test;

import static org.assertj.core.api.Assertions.assertThatCode;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

class OrganizationProfileRulesTest {

    private static OrganizationProfileRequest valid() {
        return new OrganizationProfileRequest(
                "Ayan Labs LLC", null, "LLC", "12-3456789", "CA",
                "123 Market Street", null, "San Francisco", "CA", "94105",
                "+14155550123", "billing@example.com", null, null,
                "Ugur Ayan", "Managing Member", 100,
                true, true, true, true, true);
    }

    @Test
    void completeProfilePasses() {
        assertThatCode(() -> OrganizationProfileRules.validate(valid())).doesNotThrowAnyException();
    }

    @Test
    void rejectsMalformedEinAndUnknownState() {
        var r = new OrganizationProfileRequest(
                "Ayan Labs LLC", null, "LLC", "123456789", "ZZ",
                "123 Market Street", null, "San Francisco", "CA", "94105",
                "+14155550123", null, null, null,
                "Ugur Ayan", "Managing Member", 100,
                true, true, true, true, true);
        assertThatThrownBy(() -> OrganizationProfileRules.validate(r))
                .isInstanceOf(BadRequestException.class)
                .hasMessageContaining("ein must look like")
                .hasMessageContaining("stateOfFormation must be a US state code");
    }

    @Test
    void requiresEveryAcceptance() {
        var v = valid();
        var r = new OrganizationProfileRequest(v.legalName(), null, v.entityType(), v.ein(), v.stateOfFormation(),
                v.addressLine1(), null, v.city(), v.stateCode(), v.postalCode(), v.businessPhone(), null, null, null,
                v.ownerName(), v.ownerTitle(), v.ownerOwnershipPercent(),
                true, true, false, true, true);
        assertThatThrownBy(() -> OrganizationProfileRules.validate(r))
                .isInstanceOf(BadRequestException.class)
                .hasMessageContaining("eSignAccepted must be true");
    }

    @Test
    void rejectsPhoneWithInvalidAreaCode() {
        var v = valid();
        var r = new OrganizationProfileRequest(v.legalName(), null, v.entityType(), v.ein(), v.stateOfFormation(),
                v.addressLine1(), null, v.city(), v.stateCode(), v.postalCode(), "+11155550123", null, null, null,
                v.ownerName(), v.ownerTitle(), v.ownerOwnershipPercent(),
                true, true, true, true, true);
        assertThatThrownBy(() -> OrganizationProfileRules.validate(r))
                .isInstanceOf(BadRequestException.class)
                .hasMessageContaining("businessPhone must be a valid US number");
    }

    @Test
    void agreementsPassWhenAllAccepted() {
        assertThatCode(() -> OrganizationProfileRules.requireAgreements(true, true, true, true, true))
                .doesNotThrowAnyException();
    }

    @Test
    void agreementsRefuseAnyMissingAcceptance() {
        assertThatThrownBy(() -> OrganizationProfileRules.requireAgreements(true, true, true, false, true))
                .isInstanceOf(BadRequestException.class)
                .hasMessageContaining("communicationsAccepted must be true");
    }
}
