package com.ayanlab.core.otp;

/**
 * OTP request/verify with rate limiting (HRM TODO P0-04).
 */
public interface OtpPort {

    OtpRequestResult request(String channel, String destination, String purpose);

    OtpVerifyResult verify(String challengeId, String code);

    record OtpRequestResult(String challengeId, boolean sent, String message) {}

    record OtpVerifyResult(boolean valid, String message) {}
}
