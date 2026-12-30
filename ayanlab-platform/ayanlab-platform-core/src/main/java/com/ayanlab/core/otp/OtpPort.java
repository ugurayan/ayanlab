package com.ayanlab.core.otp;

/**
 * Port for one-time passcodes (SMS or email) with rate limiting.
 *
 * request() starts a challenge for a channel and destination and returns a challengeId.
 * verify() checks the code the user typed against that challengeId.
 * Why: the same OTP rules (expiry, attempts, resend limits) apply everywhere, and business code
 * never handles codes itself.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
 */
public interface OtpPort {

    OtpRequestResult request(String channel, String destination, String purpose);

    OtpVerifyResult verify(String challengeId, String code);

    record OtpRequestResult(String challengeId, boolean sent, String message) {}

    record OtpVerifyResult(boolean valid, String message) {}
}
