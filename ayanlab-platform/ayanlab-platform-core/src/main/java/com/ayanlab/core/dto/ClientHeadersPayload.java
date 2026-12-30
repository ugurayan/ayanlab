package com.ayanlab.core.dto;

/**
 * The standard client headers of one request, as plain strings.
 *
 * Filled by ClientHeadersArgumentResolver from the @ClientHeaders parameter. Strings are kept as they arrive
 * so that validation and parsing happen once, in the code that needs them.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
public record ClientHeadersPayload(
        String correlationId,
        String appId,
        String clientType,
        String refreshToken,
        String token,
        String language,
        String profileId,
        String orgId
) {
}
