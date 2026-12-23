package com.ayanlab.core.enums;

/**
 * US legal entity types offered in the organisation profile. Stored by name on Organization.entityType.
 *
 * @createdDate 2026-12-23
 */
public enum OrganizationEntityType {
    LLC("Limited liability company (LLC)"),
    C_CORPORATION("C corporation"),
    S_CORPORATION("S corporation"),
    PARTNERSHIP("Partnership"),
    SOLE_PROPRIETORSHIP("Sole proprietorship"),
    NONPROFIT("Nonprofit organization");

    private final String label;

    OrganizationEntityType(String label) { this.label = label; }

    public String getLabel() { return label; }
}
