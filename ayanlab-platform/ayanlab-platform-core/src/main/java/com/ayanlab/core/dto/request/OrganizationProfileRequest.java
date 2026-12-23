package com.ayanlab.core.dto.request;

/**
 * Company profile submitted by an organisation admin. Required fields and acceptances are checked by
 * OrganizationProfileRules; nullable here so every problem can be reported at once.
 *
 * @createdDate 2026-12-23
 */
public record OrganizationProfileRequest(
        String legalName,
        String dbaName,
        String entityType,
        String ein,
        String stateOfFormation,
        String addressLine1,
        String addressLine2,
        String city,
        String stateCode,
        String postalCode,
        String businessPhone,
        String businessEmail,
        String websiteUrl,
        String industry,
        String ownerName,
        String ownerTitle,
        Integer ownerOwnershipPercent,
        Boolean termsAccepted,
        Boolean privacyAccepted,
        Boolean eSignAccepted,
        Boolean communicationsAccepted,
        Boolean accuracyCertified) {}
