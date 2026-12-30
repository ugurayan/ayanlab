package com.ayanlab.core.exception;

import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.ResponseStatus;

/**
 * The request is malformed or breaks a business rule that the client can fix (HTTP 400).
 * The message is returned to the caller, so it should be readable and must not leak internals.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
@ResponseStatus(HttpStatus.BAD_REQUEST)
public class BadRequestException extends RuntimeException {
    public BadRequestException(String message) {
        super(message);
    }
}
