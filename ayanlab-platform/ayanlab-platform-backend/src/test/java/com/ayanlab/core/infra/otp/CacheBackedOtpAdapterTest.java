package com.ayanlab.core.infra.otp;

import com.ayanlab.core.exception.CoreException;
import com.ayanlab.core.infra.PlatformInfraProperties;
import com.ayanlab.core.infra.cache.InMemoryCachePort;
import com.ayanlab.core.otp.OtpPort;
import com.ayanlab.core.service.email.IEmailService;
import com.ayanlab.core.service.sms.ISmsService;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import java.time.Duration;
import java.util.concurrent.atomic.AtomicReference;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.Mockito.doAnswer;
import static org.mockito.Mockito.mock;

class CacheBackedOtpAdapterTest {

    private CacheBackedOtpAdapter otp;
    private ISmsService sms;
    private final AtomicReference<String> lastSmsBody = new AtomicReference<>();

    @BeforeEach
    void setUp() {
        PlatformInfraProperties.Otp props = new PlatformInfraProperties.Otp();
        props.setMaxRequestsPerWindow(2);
        props.setRateLimitWindow(Duration.ofMinutes(15));
        props.setChallengeTtl(Duration.ofMinutes(10));
        props.setLogCodeWhenUnsent(true);
        props.setMessageTemplate("Your verification code is {code}");

        sms = mock(ISmsService.class);
        doAnswer(invocation -> {
            lastSmsBody.set(invocation.getArgument(1));
            return null;
        }).when(sms).sendSms(anyString(), anyString());

        otp = new CacheBackedOtpAdapter(
                new InMemoryCachePort(new ObjectMapper()),
                props,
                sms,
                mock(IEmailService.class)
        );
    }

    @Test
    void requestAndVerifyRoundTrip() {
        OtpPort.OtpRequestResult requested = otp.request("sms", "+15551212", "login");
        assertTrue(requested.sent());
        String body = lastSmsBody.get();
        assertTrue(body != null && body.contains("Your verification code is "));
        String code = body.substring(body.lastIndexOf(' ') + 1);

        assertTrue(otp.verify(requested.challengeId(), code).valid());
        assertFalse(otp.verify(requested.challengeId(), code).valid());
    }

    @Test
    void rateLimitAfterMaxRequests() {
        otp.request("sms", "+1999", "login");
        otp.request("sms", "+1999", "login");
        CoreException ex = assertThrows(CoreException.class, () -> otp.request("sms", "+1999", "login"));
        assertEquals("OTP_RATE_LIMITED", ex.getCode());
    }
}
