package com.ayanlab.core.dto.response;

import com.fasterxml.jackson.annotation.JsonInclude;
import lombok.*;

import java.io.Serializable;
import java.time.Instant;

/**
 * The standard envelope for every API reply: success flag, message, data, errors, status code,
 * duration, timestamp and correlation id.
 *
 * Why: clients and logs can read every endpoint the same way. The success flag and message are for
 * people, the data field is for code, and the correlation id ties the reply to the request logs.
 * durationMs and statusCode are filled automatically by ApiResponseTimingAdvice.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-12-15
 */
@Data
@Builder
@JsonInclude(JsonInclude.Include.NON_NULL)
public class ApiResponse<T> implements Serializable {

    private static final long serialVersionUID = 1L;    // For Serializable interface

    private String correlationId;               // end to end correlationId
    private boolean success;                    // Indicates if the operation was successful
    private String message;                     // A message describing the outcome (e.g., "User created", "Error occurred")
    private T data;                             // The actual data payload (e.g., a User object, a List of products)
    @Builder.Default
    private Instant timestamp = Instant.now();  // Timestamp executed
    private Object errors;
    private int statusCode;                     // HTTP status code of the response (200 for ok, 500 for error by default)
    private Long durationMs;                    // Time taken to process the request, in milliseconds (set via withDurationMs)


    public static <T> ApiResponse<T> ok(T data) {
        return ApiResponse.<T>builder()
                .success(true)
                .statusCode(200)
                .data(data)
                .build();
    }

    public static <T> ApiResponse<T> ok(T data, String message) {
        return ApiResponse.<T>builder()
                .success(true)
                .statusCode(200)
                .data(data)
                .message(message)
                .build();
    }

    public static <T> ApiResponse<T> ok(T data, String message, String correlationId) {
        return ApiResponse.<T>builder()
                .success(true)
                .statusCode(200)
                .data(data)
                .message(message)
                .correlationId(correlationId)
                .build();
    }

    public static <T> ApiResponse<T> error(String message) {
        return ApiResponse.<T>builder()
                .success(false)
                .statusCode(500)
                .message(message)
                .build();
    }

    public static <T> ApiResponse<T> error(String message, Object errors) {
        return ApiResponse.<T>builder()
                .success(false)
                .statusCode(500)
                .message(message)
                .errors(errors)
                .build();
    }

    public static <T> ApiResponse<T> error(String message, Object errors, String correlationId) {
        return ApiResponse.<T>builder()
                .success(false)
                .statusCode(500)
                .message(message)
                .errors(errors)
                .correlationId(correlationId)
                .build();
    }

    /** Sets the HTTP status code, e.g. {@code ApiResponse.error("Not found", null).withStatusCode(404)}. */
    public ApiResponse<T> withStatusCode(int statusCode) {
        this.statusCode = statusCode;
        return this;
    }

    /** Sets the processing duration in milliseconds, e.g. {@code ApiResponse.ok(data).withDurationMs(elapsed)}. */
    public ApiResponse<T> withDurationMs(long durationMs) {
        this.durationMs = durationMs;
        return this;
    }
}
