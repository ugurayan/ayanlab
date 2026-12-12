package com.ayanlab.core.dto.request;

import lombok.Data;

@Data
public class LogoutRequest {
    /** When true, revoke every device session for the user. */
    private boolean allDevices;
}
