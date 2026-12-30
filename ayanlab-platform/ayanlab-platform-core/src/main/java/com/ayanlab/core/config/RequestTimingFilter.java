package com.ayanlab.core.config;

import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import org.springframework.core.Ordered;
import org.springframework.core.annotation.Order;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

/**
 * Servlet filter that stores the request start time (System.nanoTime) as a request attribute.
 *
 * Why: ApiResponseTimingAdvice needs the start time to compute durationMs at response time.
 * How: runs first in the filter chain (HIGHEST_PRECEDENCE) so the measured time covers the
 * whole request. It is a OncePerRequestFilter, so forwards and includes do not reset it.
 *
 * @createdDate 2026-12-15
 * @updateDate 2026-12-15
 */
@Component
@Order(Ordered.HIGHEST_PRECEDENCE)
public class RequestTimingFilter extends OncePerRequestFilter {

    public static final String START_NANOS_ATTR = RequestTimingFilter.class.getName() + ".startNanos";

    @Override
    protected void doFilterInternal(HttpServletRequest request, HttpServletResponse response, FilterChain chain)
            throws ServletException, IOException {
        request.setAttribute(START_NANOS_ATTR, System.nanoTime());
        chain.doFilter(request, response);
    }
}
