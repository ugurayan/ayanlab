package com.ayanlab.core.constant;

/**
 * Per-service HTTP API root paths: {@code /{product}/api/...}
 * Platform identity + RBAC + business APIs all use {@link #CORE} ({@code /core/api}).
 */
public final class ApiPathPrefixes {

    public static final String CORE = "/core/api";

    /**
     * Alias for {@link #CORE}. Identity/auth endpoints use the same {@code /core/api} root
     * (legacy {@code /auth/api} prefix removed).
     */
    public static final String AUTH = CORE;

    public static final String VAULT = "/vault/api";
    public static final String CRM = "/crm/api";
    public static final String HRM = "/hrm/api";
    public static final String PMS = "/pms/api";
    public static final String BOOKING = "/booking/api";
    public static final String COMM = "/comm/api";

    private ApiPathPrefixes() {}
}
