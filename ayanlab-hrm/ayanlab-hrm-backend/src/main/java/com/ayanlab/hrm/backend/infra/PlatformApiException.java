package com.ayanlab.hrm.backend.infra;

import org.springframework.http.HttpStatusCode;

/**
 * Raised when a Core/platform HTTP call returns a non-2xx body.
 * Message is taken from platform {@code ApiResponse.message} when present.
 */
public class PlatformApiException extends RuntimeException {

    private final int status;
    private final Object errors;

    public PlatformApiException(HttpStatusCode status, String message, Object errors) {
        super(message != null && !message.isBlank() ? message : "Platform call failed (" + status.value() + ")");
        this.status = status.value();
        this.errors = errors;
    }

    public int getStatus() {
        return status;
    }

    public Object getErrors() {
        return errors;
    }
}
