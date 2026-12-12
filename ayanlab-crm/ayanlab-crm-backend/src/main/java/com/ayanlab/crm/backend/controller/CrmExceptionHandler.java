package com.ayanlab.crm.backend.controller;

import com.ayanlab.core.dto.response.ApiResponse;
import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.exception.ConflictException;
import com.ayanlab.core.exception.CoreException;
import com.ayanlab.core.exception.ForbiddenException;
import com.ayanlab.core.exception.ResourceNotFoundException;
import com.ayanlab.crm.backend.service.ModuleAccessDeniedException;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;
import org.springframework.web.multipart.MaxUploadSizeExceededException;

/** Maps CRM and platform-core exceptions to the standard ApiResponse envelope. */
@Slf4j
@RestControllerAdvice(basePackages = "com.ayanlab.crm.backend")
public class CrmExceptionHandler {

    @ExceptionHandler(ResourceNotFoundException.class)
    public ResponseEntity<ApiResponse<Object>> notFound(ResourceNotFoundException e) {
        return respond(HttpStatus.NOT_FOUND, e.getMessage());
    }

    @ExceptionHandler(ForbiddenException.class)
    public ResponseEntity<ApiResponse<Object>> forbidden(ForbiddenException e) {
        return respond(HttpStatus.FORBIDDEN, e.getMessage());
    }

    @ExceptionHandler(ModuleAccessDeniedException.class)
    public ResponseEntity<ApiResponse<Object>> moduleDenied(ModuleAccessDeniedException e) {
        return respond(HttpStatus.FORBIDDEN, e.getMessage());
    }

    @ExceptionHandler(ConflictException.class)
    public ResponseEntity<ApiResponse<Object>> conflict(ConflictException e) {
        return respond(HttpStatus.CONFLICT, e.getMessage());
    }

    @ExceptionHandler({BadRequestException.class, IllegalArgumentException.class})
    public ResponseEntity<ApiResponse<Object>> badRequest(RuntimeException e) {
        return respond(HttpStatus.BAD_REQUEST, e.getMessage());
    }

    @ExceptionHandler(MaxUploadSizeExceededException.class)
    public ResponseEntity<ApiResponse<Object>> tooLarge(MaxUploadSizeExceededException e) {
        return respond(HttpStatus.PAYLOAD_TOO_LARGE, "File exceeds the upload limit");
    }

    @ExceptionHandler(CoreException.class)
    public ResponseEntity<ApiResponse<Object>> core(CoreException e) {
        return respond(HttpStatus.BAD_REQUEST, e.getMessage());
    }

    @ExceptionHandler(org.springframework.dao.DataIntegrityViolationException.class)
    public ResponseEntity<ApiResponse<Object>> integrity(org.springframework.dao.DataIntegrityViolationException e) {
        log.warn("CRM data integrity violation: {}", e.getMostSpecificCause().getMessage());
        return respond(HttpStatus.CONFLICT, "The record conflicts with existing data");
    }

    private static ResponseEntity<ApiResponse<Object>> respond(HttpStatus status, String message) {
        return ResponseEntity.status(status).body(ApiResponse.error(message == null ? status.getReasonPhrase() : message));
    }
}
