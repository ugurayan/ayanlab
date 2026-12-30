package com.ayanlab.core.enums;

/**
 * How stored data is encrypted: none, AES-256, Google Cloud KMS, or a custom scheme.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-25
 */
public enum EncryptionTypeEnum {
    NONE,
    AES256,
    GCP_KMS,
    CUSTOM
}

