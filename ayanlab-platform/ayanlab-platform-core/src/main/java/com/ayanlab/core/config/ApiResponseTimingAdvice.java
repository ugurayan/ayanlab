package com.ayanlab.core.config;

import com.ayanlab.core.dto.response.ApiResponse;
import java.util.concurrent.TimeUnit;
import org.springframework.core.MethodParameter;
import org.springframework.http.MediaType;
import org.springframework.http.server.ServerHttpRequest;
import org.springframework.http.server.ServerHttpResponse;
import org.springframework.http.converter.HttpMessageConverter;
import org.springframework.http.server.ServletServerHttpRequest;
import org.springframework.http.server.ServletServerHttpResponse;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.servlet.mvc.method.annotation.ResponseBodyAdvice;

/**
 * Fills two fields on every ApiResponse body just before it is written: durationMs (how long
 * the request took) and statusCode (the real HTTP status).
 *
 * Why: each response envelope should say how long the call took and what status was returned,
 * without every controller setting them by hand.
 * How: a ResponseBodyAdvice runs after the controller (or exception handler) produces the
 * body. It reads the start time stored by RequestTimingFilter and the status from the servlet
 * response. Bodies that are not ApiResponse are returned unchanged.
 *
 * @createdDate 2026-12-15
 * @updateDate 2026-12-15
 */
@ControllerAdvice
public class ApiResponseTimingAdvice implements ResponseBodyAdvice<Object> {

    @Override
    public boolean supports(MethodParameter returnType, Class<? extends HttpMessageConverter<?>> converterType) {
        return true;
    }

    @Override
    public Object beforeBodyWrite(
            Object body,
            MethodParameter returnType,
            MediaType selectedContentType,
            Class<? extends HttpMessageConverter<?>> selectedConverterType,
            ServerHttpRequest request,
            ServerHttpResponse response) {
        if (!(body instanceof ApiResponse<?> apiResponse)) {
            return body;
        }
        if (request instanceof ServletServerHttpRequest servletRequest) {
            Object start = servletRequest.getServletRequest().getAttribute(RequestTimingFilter.START_NANOS_ATTR);
            if (start instanceof Long startNanos) {
                long elapsedNanos = System.nanoTime() - startNanos;
                apiResponse.setDurationMs(TimeUnit.NANOSECONDS.toMillis(elapsedNanos));
            }
        }
        if (response instanceof ServletServerHttpResponse servletResponse) {
            apiResponse.setStatusCode(servletResponse.getServletResponse().getStatus());
        }
        return apiResponse;
    }
}
