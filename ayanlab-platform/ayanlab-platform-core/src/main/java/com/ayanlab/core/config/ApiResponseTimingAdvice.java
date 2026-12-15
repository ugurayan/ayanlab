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
 * Fills {@code durationMs} and the real HTTP {@code statusCode} on every {@link ApiResponse} body
 * just before it is written, for both controller results and exception-handler results.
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
