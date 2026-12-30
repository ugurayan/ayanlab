package com.ayanlab.core.exception;

import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.ResponseStatus;

/**
 * The caller is authenticated but not allowed to do this (HTTP 403). Thrown by the authorization
 * aspects (@RequirePermission, @RequireAppRole) and by services that check ownership.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
@ResponseStatus(HttpStatus.FORBIDDEN)
public class ForbiddenException extends RuntimeException {
    public ForbiddenException(String message) {
        super(message);
    }
}
