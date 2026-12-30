package com.ayanlab.core.exception;

import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.ResponseStatus;

/**
 * The requested record does not exist, or the caller may not see it (HTTP 404).
 * The second constructor builds a consistent message, for example
 * "User not found with id: '...'".
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
@ResponseStatus(HttpStatus.NOT_FOUND)
public class ResourceNotFoundException extends RuntimeException {
    public ResourceNotFoundException(String message) {
        super(message);
    }
    /**
     * Builds the standard "<resource> not found with <field>: '<value>'" message, so all
     * not-found errors read the same in logs and API responses.
     *
     * @createdDate 2026-05-14
     * @updateDate 2026-11-18
     */
    public ResourceNotFoundException(String resource, String field, Object value) {
        super(String.format("%s not found with %s: '%s'", resource, field, value));
    }
}
