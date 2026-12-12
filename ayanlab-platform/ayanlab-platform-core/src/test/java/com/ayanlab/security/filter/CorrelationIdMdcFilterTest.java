package com.ayanlab.security.filter;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;

import com.ayanlab.core.constant.ApiClientHeaders;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.concurrent.atomic.AtomicReference;
import org.junit.jupiter.api.Test;
import org.slf4j.MDC;
import org.springframework.mock.web.MockFilterChain;
import org.springframework.mock.web.MockHttpServletRequest;
import org.springframework.mock.web.MockHttpServletResponse;

class CorrelationIdMdcFilterTest {

    @Test
    void propagatesIncomingCorrelationId() throws ServletException, IOException {
        CorrelationIdMdcFilter filter = new CorrelationIdMdcFilter();
        MockHttpServletRequest request = new MockHttpServletRequest();
        request.addHeader(ApiClientHeaders.CORRELATION_ID, "corr-fixed-1");
        MockHttpServletResponse response = new MockHttpServletResponse();
        MockFilterChain chain = new MockFilterChain();

        filter.doFilter(request, response, chain);

        assertEquals("corr-fixed-1", response.getHeader(ApiClientHeaders.CORRELATION_ID));
        assertNull(MDC.get(CorrelationIdMdcFilter.MDC_KEY));
    }

    @Test
    void generatesWhenMissing() throws ServletException, IOException {
        CorrelationIdMdcFilter filter = new CorrelationIdMdcFilter();
        MockHttpServletRequest request = new MockHttpServletRequest();
        MockHttpServletResponse response = new MockHttpServletResponse();
        AtomicReference<String> during = new AtomicReference<>();
        MockFilterChain chain = new MockFilterChain(new HttpServlet() {
            @Override
            protected void service(HttpServletRequest req, HttpServletResponse res) {
                during.set(MDC.get(CorrelationIdMdcFilter.MDC_KEY));
            }
        });

        filter.doFilter(request, response, chain);

        assertNotNull(during.get());
        assertNotNull(response.getHeader(ApiClientHeaders.CORRELATION_ID));
        assertNull(MDC.get(CorrelationIdMdcFilter.MDC_KEY));
    }
}
