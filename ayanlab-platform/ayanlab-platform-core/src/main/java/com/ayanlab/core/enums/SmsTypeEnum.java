package com.ayanlab.core.enums;

/**
 * Why an SMS was sent: PHONE_VALIDATION (verification code), INFORMATION (general message), NOTIFICATION
 * (app notification forwarded by SMS), ERROR (an error alert), OTHER (anything else).
 *
 * @createdDate 2027-01-01
 */
public enum SmsTypeEnum {
    PHONE_VALIDATION,
    INFORMATION,
    NOTIFICATION,
    ERROR,
    OTHER
}
