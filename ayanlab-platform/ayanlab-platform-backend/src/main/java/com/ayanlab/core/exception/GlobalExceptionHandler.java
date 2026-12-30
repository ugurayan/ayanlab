package com.ayanlab.core.exception;

import com.ayanlab.core.dto.response.ApiResponse;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.MissingRequestHeaderException;
import org.springframework.web.bind.annotation.*;
import java.util.*;
import java.util.stream.Collectors;

/**
 * Turns exceptions into HTTP responses with the standard ApiResponse body, in one place.
 *
 * Mapping: ResourceNotFoundException -> 404, ForbiddenException -> 403, BadRequestException -> 400,
 * ConflictException -> 409, CoreException -> by its code (NOT_FOUND 404, FORBIDDEN or UNAUTHORIZED 403,
 * conflict codes 409, INVALID_CREDENTIALS 401, anything else 400), validation errors -> 400 with the
 * field messages, missing header -> 400, anything else -> 500.
 *
 * Note: the catch-all handler currently returns the exception message to the client and prints the stack
 * trace. The comment in the code says it should not leak internals, so this behaviour should be reviewed.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-25
 */
@RestControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(ResourceNotFoundException.class)
    public ResponseEntity<ApiResponse<Void>> handleNotFound(ResourceNotFoundException ex) {
        return ResponseEntity.status(HttpStatus.NOT_FOUND)
            .body(ApiResponse.error(ex.getMessage()));
    }

    @ExceptionHandler(ForbiddenException.class)
    public ResponseEntity<ApiResponse<Void>> handleForbidden(ForbiddenException ex) {
        return ResponseEntity.status(HttpStatus.FORBIDDEN)
            .body(ApiResponse.error(ex.getMessage()));
    }

    @ExceptionHandler(BadRequestException.class)
    public ResponseEntity<ApiResponse<Void>> handleBadRequest(BadRequestException ex) {
        return ResponseEntity.status(HttpStatus.BAD_REQUEST)
            .body(ApiResponse.error(ex.getMessage()));
    }

    @ExceptionHandler(ConflictException.class)
    public ResponseEntity<ApiResponse<Void>> handleConflict(ConflictException ex) {
        return ResponseEntity.status(HttpStatus.CONFLICT)
            .body(ApiResponse.error(ex.getMessage()));
    }

    @ExceptionHandler(CoreException.class)
    public ResponseEntity<ApiResponse<Void>> handleCore(CoreException ex) {
        String code = ex.getCode() != null ? ex.getCode() : "";
        HttpStatus status = switch (code) {
            case "NOT_FOUND" -> HttpStatus.NOT_FOUND;
            case "FORBIDDEN", "UNAUTHORIZED" -> HttpStatus.FORBIDDEN;
            case "CONFLICT", "USER_CONFLICT", "USER_CONFLICT_EMAIL", "USER_CONFLICT_MOBILE" -> HttpStatus.CONFLICT;
            case "INVALID_CREDENTIALS" -> HttpStatus.UNAUTHORIZED;
            default -> HttpStatus.BAD_REQUEST;
        };
        return ResponseEntity.status(status).body(ApiResponse.error(ex.getMessage()));
    }

    @ExceptionHandler(MethodArgumentNotValidException.class)
    public ResponseEntity<ApiResponse<Void>> handleValidation(MethodArgumentNotValidException ex) {
        Map<String, String> errors = ex.getBindingResult().getFieldErrors().stream()
            .collect(Collectors.toMap(
                e -> e.getField(),
                e -> e.getDefaultMessage() != null ? e.getDefaultMessage() : "Invalid",
                (a, b) -> a
            ));
        return ResponseEntity.status(HttpStatus.BAD_REQUEST)
            .body(ApiResponse.error("Validation failed", errors));
    }

    @ExceptionHandler(MissingRequestHeaderException.class)
    public ResponseEntity<ApiResponse<Void>> handleMissingHeader(MissingRequestHeaderException ex) {
        return ResponseEntity.status(HttpStatus.BAD_REQUEST)
            .body(ApiResponse.error("Missing required header: " + ex.getHeaderName()));
    }

    /**
     * Catch-all for unexpected errors: returns HTTP 500 with the exception message in the body. The
     * stack trace is printed to the server log. See the class note about the message being exposed.
     *
     * @createdDate 2026-05-14
     * @updateDate 2026-11-25
     */
    @ExceptionHandler(Exception.class)
    public ResponseEntity<ApiResponse<Void>> handleGeneral(Exception ex) {
        // Keep server logs actionable; avoid leaking internals to clients.
        ex.printStackTrace();
        return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
            .body(ApiResponse.error("An unexpected error occurred: " + ex.getMessage()));
    }
}
