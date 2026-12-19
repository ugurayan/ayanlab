package com.ayanlab.accounting.api;

import com.ayanlab.core.provider.AppSecurityContext;
import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.http.HttpServletRequest;
import java.io.IOException;
import java.util.Arrays;
import java.util.Set;
import java.util.UUID;
import org.springframework.stereotype.Component;

/**
 * Test stand-in for the platform JWT filter: fills the platform's request context. By default the caller holds
 * every accounting permission; a test can narrow it with the {@code X-Test-Permissions} header (comma-separated).
 */
@Component
public class TestAccessFilter implements Filter {

    static final String HEADER = "X-Test-Permissions";

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain) throws IOException, ServletException {
        String header = ((HttpServletRequest) req).getHeader(HEADER);
        Set<String> perms = header == null ? Set.of("accounting:*:*") : Set.copyOf(Arrays.asList(header.split(",")));
        AppSecurityContext.set(AppSecurityContext.AppContext.builder()
                .userId(UUID.fromString("00000000-0000-0000-0000-000000000001"))
                .appKey("accounting")
                .permissions(perms)
                .build());
        try {
            chain.doFilter(req, res);
        } finally {
            AppSecurityContext.clear();
        }
    }
}
