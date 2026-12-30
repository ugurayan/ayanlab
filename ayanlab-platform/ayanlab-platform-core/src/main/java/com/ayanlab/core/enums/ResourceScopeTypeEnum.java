package com.ayanlab.core.enums;

/**
 * Kinds of resource a row-level scope can point to: ORGANIZATION, PROPERTY, UNIT, ASSOCIATION, or
 * MODULE. Used in ResourceScopeDto and the JWT scopes claim.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
public enum ResourceScopeTypeEnum {
    ORGANIZATION,
    PROPERTY,
    UNIT,
    ASSOCIATION,
    MODULE
}
