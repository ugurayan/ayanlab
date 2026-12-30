package com.ayanlab.core.exception;

import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.ResponseStatus;

/**
 * The request clashes with the current state, for example a duplicate code or a stale update
 * (HTTP 409). The client can retry after reloading the data.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
@ResponseStatus(HttpStatus.CONFLICT)
public class ConflictException extends RuntimeException {
    public ConflictException(String message) {
        super(message);
    }
}
