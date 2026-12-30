package com.ayanlab.core.dto.response;

import java.util.UUID;

/**
 * One product in the app catalog: its id, code and display name. Returned by the public catalog
 * endpoint, so the sign-up screens can list the products.
 *
 * @createdDate 2026-11-16
 * @updateDate 2026-11-25
 */
public record AppCatalogEntry(UUID id, String code, String name) {}