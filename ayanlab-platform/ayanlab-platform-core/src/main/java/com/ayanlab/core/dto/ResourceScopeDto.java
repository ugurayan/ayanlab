package com.ayanlab.core.dto;

import com.ayanlab.core.enums.ResourceScopeTypeEnum;
import lombok.*;

import java.util.UUID;

/**
 * A single resource the caller may access: its type (organisation, property, unit, ...), its id and
 * the owning organisation. Used for row-level access checks (AuthorizationScopeSupport).
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ResourceScopeDto {

    private ResourceScopeTypeEnum resourceType;
    private UUID resourceId;
    private UUID organizationId;
}
