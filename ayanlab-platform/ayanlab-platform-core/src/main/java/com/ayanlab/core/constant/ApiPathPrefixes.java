package com.ayanlab.core.constant;

/**
 * URL roots for each service's API, in the form /{product}/api.
 *
 * Why: every controller builds its paths from these constants, so a prefix change happens in one
 * place. CORE and AUTH are the same root, because the platform serves identity and business
 * endpoints under /core/api.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-12-12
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
