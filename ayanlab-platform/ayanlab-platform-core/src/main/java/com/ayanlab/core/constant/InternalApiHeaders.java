package com.ayanlab.core.constant;

/**
 * Constants for service-to-service calls that are not made by end users.
 *
 * INTERNAL_TOKEN is the shared secret (set from PLATFORM_INTERNAL_TOKEN) sent in X-Internal-Token.
 * CATALOG_PATH receives authorization catalogs from products on startup. AUTHZ_VERSION_PATH is
 * the internal endpoint for authorization version checks.
 *
 * @createdDate 2026-11-18
 * @updateDate 2026-11-25
 */
public final class InternalApiHeaders {

    /** Shared secret for service-to-service calls ({@code PLATFORM_INTERNAL_TOKEN}). */
    public static final String INTERNAL_TOKEN = "X-Internal-Token";

    public static final String CATALOG_PATH = "/core/api/internal/authorization-catalogs";

    public static final String AUTHZ_VERSION_PATH = "/core/api/internal/authz-versions";

    private InternalApiHeaders() {}
}
