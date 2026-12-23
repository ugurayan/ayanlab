package com.ayanlab.core.service.onboarding;

import com.ayanlab.core.enums.OrganizationEntityType;
import com.ayanlab.core.dto.request.OrganizationProfileRequest;
import com.ayanlab.core.exception.BadRequestException;

import java.util.List;
import java.util.Set;
import java.util.regex.Pattern;

/**
 * Validation for the US company profile. Each rule matches a field the client collects, so a request that passes
 * here is complete enough for an approver to review. Acceptances must all be true.
 *
 * @createdDate 2026-12-23
 */
public final class OrganizationProfileRules {

    private static final Pattern EIN = Pattern.compile("^\\d{2}-\\d{7}$");
    private static final Pattern ZIP = Pattern.compile("^\\d{5}(-\\d{4})?$");
    private static final Pattern US_PHONE_E164 = Pattern.compile("^\\+1[2-9]\\d{2}[2-9]\\d{6}$");
    private static final Pattern EMAIL = Pattern.compile("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$");

    /** The 50 states and the District of Columbia. */
    public static final Set<String> US_STATES = Set.of(
            "AL","AK","AZ","AR","CA","CO","CT","DE","DC","FL","GA","HI","ID","IL","IN","IA","KS","KY","LA","ME",
            "MD","MA","MI","MN","MS","MO","MT","NE","NV","NH","NJ","NM","NY","NC","ND","OH","OK","OR","PA","RI",
            "SC","SD","TN","TX","UT","VT","VA","WA","WV","WI","WY");

    private OrganizationProfileRules() {}

    /** Throws BadRequestException listing every problem, so the form can show them together. */
    public static void validate(OrganizationProfileRequest r) {
        List<String> errors = new java.util.ArrayList<>();
        length(errors, "legalName", r.legalName(), 2, 120, true);
        length(errors, "dbaName", r.dbaName(), 1, 120, false);
        if (r.entityType() == null || r.entityType().isBlank()) {
            errors.add("entityType is required");
        } else if (!isEntityType(r.entityType())) {
            errors.add("entityType is not a supported type");
        }
        if (!matches(EIN, r.ein())) errors.add("ein must look like 12-3456789");
        if (!US_STATES.contains(upper(r.stateOfFormation()))) errors.add("stateOfFormation must be a US state code");
        length(errors, "addressLine1", r.addressLine1(), 3, 120, true);
        length(errors, "addressLine2", r.addressLine2(), 1, 120, false);
        length(errors, "city", r.city(), 2, 80, true);
        if (!US_STATES.contains(upper(r.stateCode()))) errors.add("stateCode must be a US state code");
        if (!matches(ZIP, r.postalCode())) errors.add("postalCode must be 5 digits or ZIP+4");
        if (!matches(US_PHONE_E164, r.businessPhone())) errors.add("businessPhone must be a valid US number");
        if (r.businessEmail() != null && !r.businessEmail().isBlank() && !matches(EMAIL, r.businessEmail())) {
            errors.add("businessEmail is not a valid email");
        }
        if (r.websiteUrl() != null && !r.websiteUrl().isBlank()
                && !(r.websiteUrl().startsWith("https://") || r.websiteUrl().startsWith("http://"))) {
            errors.add("websiteUrl must start with http:// or https://");
        }
        length(errors, "industry", r.industry(), 1, 80, false);
        length(errors, "ownerName", r.ownerName(), 2, 120, true);
        length(errors, "ownerTitle", r.ownerTitle(), 2, 80, true);
        if (r.ownerOwnershipPercent() == null || r.ownerOwnershipPercent() < 1 || r.ownerOwnershipPercent() > 100) {
            errors.add("ownerOwnershipPercent must be between 1 and 100");
        }
        if (!Boolean.TRUE.equals(r.termsAccepted())) errors.add("termsAccepted must be true");
        if (!Boolean.TRUE.equals(r.privacyAccepted())) errors.add("privacyAccepted must be true");
        if (!Boolean.TRUE.equals(r.eSignAccepted())) errors.add("eSignAccepted must be true");
        if (!Boolean.TRUE.equals(r.communicationsAccepted())) errors.add("communicationsAccepted must be true");
        if (!Boolean.TRUE.equals(r.accuracyCertified())) errors.add("accuracyCertified must be true");
        if (!errors.isEmpty()) throw new BadRequestException(String.join("; ", errors));
    }

    /** The five agreements a user accepts during sign-up. Every one must be true. */
    public static void requireAgreements(boolean terms, boolean privacy, boolean eSign, boolean communications, boolean accuracy) {
        List<String> errors = new java.util.ArrayList<>();
        if (!terms) errors.add("termsAccepted must be true");
        if (!privacy) errors.add("privacyAccepted must be true");
        if (!eSign) errors.add("eSignAccepted must be true");
        if (!communications) errors.add("communicationsAccepted must be true");
        if (!accuracy) errors.add("accuracyCertified must be true");
        if (!errors.isEmpty()) throw new BadRequestException(String.join("; ", errors));
    }

    private static void length(List<String> errors, String field, String value, int min, int max, boolean required) {
        if (value == null || value.isBlank()) {
            if (required) errors.add(field + " is required");
            return;
        }
        int len = value.trim().length();
        if (len < min || len > max) errors.add(field + " must be " + min + " to " + max + " characters");
    }

    private static boolean matches(Pattern p, String value) {
        return value != null && p.matcher(value.trim()).matches();
    }

    private static String upper(String value) {
        return value == null ? null : value.trim().toUpperCase(java.util.Locale.ROOT);
    }

    private static boolean isEntityType(String value) {
        try {
            OrganizationEntityType.valueOf(value.trim());
            return true;
        } catch (IllegalArgumentException e) {
            return false;
        }
    }
}
