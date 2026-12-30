package com.ayanlab.core.constant;

/**
 * Names of the standard HTTP headers used by every AyanLab endpoint.
 *
 * Why: one list of header names avoids typos and keeps web, mobile and backend in sync.
 * The full contract is in CONTROLLER_API_HEADERS.md at the repository root.
 * Headers: X-Correlation-Id (trace id), X-App-Id (which product), X-Client-Type (for example Web),, X-Client-Token and X-Client-Refresh-Token (JWTs), X-Profile-Id and X-Org-Id (tenant
 * selection), X-Client-Language (locale).
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
public final class ApiClientHeaders {

    public static final String CORRELATION_ID = "X-Correlation-Id";
    public static final String APP_ID = "X-App-Id";
    public static final String CLIENT_LANGUAGE = "X-Client-Language";
    public static final String CLIENT_REFRESH_TOKEN = "X-Client-Refresh-Token";
    public static final String CLIENT_TOKEN = "X-Client-Token";
    public static final String CLIENT_TYPE = "X-Client-Type";
    public static final String PROFILE_ID = "X-Profile-Id";
    public static final String ORG_ID = "X-Org-Id";

    private ApiClientHeaders() {
    }
}
