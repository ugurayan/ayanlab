package com.ayanlab.core.dto.response;

import com.fasterxml.jackson.annotation.JsonInclude;

import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * The authorization view the frontend needs after sign-in: role and permission codes, the primary
 * role, which modules and menus to show, and the frontend role. Stored on the client and used to decide
 * what to render. Null fields are left out of the JSON.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
@JsonInclude(JsonInclude.Include.NON_NULL)
public record AccessSummary(
    Set<String> roleCodes,
    Set<String> permissionCodes,
    String primaryRoleCode,
    String frontendRole,
    Map<String, List<String>> modules,
    List<String> menus,
    List<String> policies,
    List<String> capabilities,
    String redirectTo,
    String orgCode
) {}
