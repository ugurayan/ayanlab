package com.ayanlab.core.service.verification;

import com.ayanlab.core.cache.CachePort;
import com.ayanlab.core.entity.User;
import com.ayanlab.core.exception.BadRequestException;
import com.ayanlab.core.otp.OtpPort;
import com.ayanlab.core.otp.OtpPort.OtpRequestResult;
import com.ayanlab.core.otp.OtpPort.OtpVerifyResult;
import com.ayanlab.core.repository.UserRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import java.time.Duration;
import java.util.HashMap;
import java.util.Map;
import java.util.Optional;
import java.util.UUID;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.Mockito.*;

class SelfVerificationServiceTest {

    private final Map<String, Object> store = new HashMap<>();
    private OtpPort otp;
    private UserRepository users;
    private SelfVerificationService service;
    private UUID userId;
    private User user;

    @BeforeEach
    void setUp() {
        store.clear();
        CachePort cache = new CachePort() {
            @Override public <T> Optional<T> get(String key, Class<T> type) { return Optional.ofNullable(store.get(key)).map(type::cast); }
            @Override public void set(String key, Object value, Duration ttl) { store.put(key, value); }
            @Override public void invalidate(String key) { store.remove(key); }
            @Override public void invalidateByPrefix(String prefix) { store.keySet().removeIf(k -> k.startsWith(prefix)); }
        };
        otp = mock(OtpPort.class);
        users = mock(UserRepository.class);
        userId = UUID.randomUUID();
        user = new User();
        user.setId(userId);
        user.setEmail("ugur@example.com");
        user.setMobile("2125550205");
        when(users.findById(userId)).thenReturn(Optional.of(user));
        service = new SelfVerificationService(otp, cache, users);
    }

    @Test
    void emailCodeGoesToTheUsersOwnAddressAndVerifiesOnlyWithThatCode() {
        when(otp.request("email", "ugur@example.com", "verify-email")).thenReturn(new OtpRequestResult("c1", true, "OTP sent"));
        var sent = service.send(userId, "email");
        assertTrue(sent.sent());

        when(otp.verify("c1", "000000")).thenReturn(new OtpVerifyResult(false, "Invalid code"));
        assertFalse(service.confirm(userId, "email", "000000"));
        assertNotEquals(Boolean.TRUE, user.getIsEmailVerified());

        when(otp.verify("c1", "123456")).thenReturn(new OtpVerifyResult(true, "OK"));
        assertTrue(service.confirm(userId, "email", "123456"));
        assertTrue(user.getIsEmailVerified());
        assertNotNull(user.getEmailVerificationDate());
        verify(users).save(user);
    }

    @Test
    void smsCodeIsSentToTheStoredNumberInE164AndMarksMobileVerified() {
        when(otp.request("sms", "+12125550205", "verify-sms")).thenReturn(new OtpRequestResult("c2", true, "OTP sent"));
        service.send(userId, "sms");
        when(otp.verify("c2", "654321")).thenReturn(new OtpVerifyResult(true, "OK"));
        assertTrue(service.confirm(userId, "sms", "654321"));
        assertTrue(user.getIsMobileVerified());
        assertNotNull(user.getMobileVerificationDate());
    }

    @Test
    void confirmWithoutAPendingCodeIsRejectedAndNothingIsVerified() {
        assertFalse(service.confirm(userId, "email", "123456"));
        verifyNoInteractions(otp);
        assertNotEquals(Boolean.TRUE, user.getIsEmailVerified());
    }

    @Test
    void a_code_is_single_use() {
        when(otp.request(anyString(), anyString(), anyString())).thenReturn(new OtpRequestResult("c3", true, "OTP sent"));
        service.send(userId, "email");
        when(otp.verify("c3", "111111")).thenReturn(new OtpVerifyResult(true, "OK"));
        assertTrue(service.confirm(userId, "email", "111111"));
        assertFalse(service.confirm(userId, "email", "111111"), "pending code must be cleared after success");
    }

    @Test
    void channelWithoutAddressOnTheAccountIsRefused() {
        user.setMobile(null);
        assertThrows(BadRequestException.class, () -> service.send(userId, "sms"));
        verifyNoInteractions(otp);
    }

    @Test
    void unknownChannelIsRefused() {
        assertThrows(BadRequestException.class, () -> service.send(userId, "fax"));
        verify(otp, never()).request(any(), any(), any());
    }

    @Test
    void e164NormalisationCoversStoredFormats() {
        assertEquals("+12125550205", SelfVerificationService.toE164("2125550205"));
        assertEquals("+12125550205", SelfVerificationService.toE164("(212) 555-0205"));
        assertEquals("+10000009103", SelfVerificationService.toE164("+10000009103"));
        assertNull(SelfVerificationService.toE164(" "));
    }
}
