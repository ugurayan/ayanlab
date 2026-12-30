package com.ayanlab.core.dto.request;

import lombok.Data;

/**
 * Body for sign-out. allDevices = true ends every session of the user, not just the current one.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
 */
@Data
public class LogoutRequest {
    /** When true, revoke every device session for the user. */
    private boolean allDevices;
}
