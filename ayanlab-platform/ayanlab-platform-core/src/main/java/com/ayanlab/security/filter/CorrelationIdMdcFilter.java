package com.ayanlab.security.filter;

import com.ayanlab.core.constant.ApiClientHeaders;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.UUID;
import org.slf4j.MDC;
import org.springframework.core.Ordered;
import org.springframework.core.annotation.Order;
import org.springframework.stereotype.Component;
import org.springframework.web.filter.OncePerRequestFilter;

/**
 * Gives every request a correlation id and returns it to the caller.
 *
 * How: uses the X-Correlation-Id header from the client, or creates a UUID when it is missing. The id
 * is stored in the logging context (MDC), so every log line for this request carries it, and it is
 * echoed in the response header. It is removed from MDC in a finally block, so pooled threads do not
 * leak ids between requests.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
 */
@Component
@Order(Ordered.HIGHEST_PRECEDENCE + 20)
public class CorrelationIdMdcFilter extends OncePerRequestFilter {

    public static final String MDC_KEY = "correlationId";

    @Override
    protected void doFilterInternal(
            HttpServletRequest request, HttpServletResponse response, FilterChain chain)
            throws ServletException, IOException {
        String incoming = request.getHeader(ApiClientHeaders.CORRELATION_ID);
        String correlationId = (incoming == null || incoming.isBlank())
                ? UUID.randomUUID().toString()
                : incoming.trim();
        MDC.put(MDC_KEY, correlationId);
        response.setHeader(ApiClientHeaders.CORRELATION_ID, correlationId);
        try {
            chain.doFilter(request, response);
        } finally {
            MDC.remove(MDC_KEY);
        }
    }
}
