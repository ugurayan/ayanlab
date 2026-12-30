package com.ayanlab.core.exception;

import java.util.Collections;
import java.util.Map;

/**
 * General runtime exception for the core module, with an optional machine-readable code
 * and optional metadata.
 *
 * What: a RuntimeException that carries code (for example INVALID_ARGUMENT), message, cause and
 * a read-only metadata map.
 * Why: callers and logs can branch on the code, and extra context (ids, field names) travels
 * with the error without string parsing.
 * How: constructors cover the common combinations. Metadata is wrapped as unmodifiable, so it
 * cannot change after the exception is created.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-18
 */
public class CoreException extends RuntimeException {
    private static final long serialVersionUID = 1L;

    // Optional machine-friendly error code
    private final String code;

    // Optional metadata for extra context
    private final Map<String, Object> metadata;

    public CoreException(String message) {
        this(null, message, null, null);
    }

    public CoreException(String message, Throwable cause) {
        this(null, message, cause, null);
    }

    public CoreException(String code, String message) {
        this(code, message, null, null);
    }

    public CoreException(String code, String message, Throwable cause) {
        this(code, message, cause, null);
    }

    public CoreException(String code, String message, Map<String, Object> metadata) {
        this(code, message, null, metadata);
    }

    public CoreException(String code, String message, Throwable cause, Map<String, Object> metadata) {
        super(message, cause);
        this.code = code;
        this.metadata = metadata == null ? Collections.emptyMap() : Collections.unmodifiableMap(metadata);
    }

    public String getCode() {
        return code;
    }

    public Map<String, Object> getMetadata() {
        return metadata;
    }

    /**
     * Converts any Throwable into a CoreException with a standard code:
     * IllegalArgumentException -> INVALID_ARGUMENT, IllegalStateException -> ILLEGAL_STATE,
     * NoSuchElementException -> NOT_FOUND, SecurityException -> FORBIDDEN,
     * NullPointerException -> NULL_POINTER. Other types use their simple class name as the code.
     * A CoreException is returned unchanged.
     *
     * @createdDate 2026-05-14
     * @updateDate 2026-11-18
     */
    public static CoreException wrap(Throwable t) {
        if (t == null) return new CoreException("UNKNOWN_ERROR", "Unknown error");
        if (t instanceof CoreException) return (CoreException) t;

        String code = t.getClass().getSimpleName();
        if (t instanceof IllegalArgumentException) code = "INVALID_ARGUMENT";
        else if (t instanceof IllegalStateException) code = "ILLEGAL_STATE";
        else if (t instanceof java.util.NoSuchElementException) code = "NOT_FOUND";
        else if (t instanceof SecurityException) code = "FORBIDDEN";
        else if (t instanceof NullPointerException) code = "NULL_POINTER";

        String msg = t.getMessage() != null ? t.getMessage() : t.getClass().getSimpleName();
        return new CoreException(code, msg, t);
    }
}
