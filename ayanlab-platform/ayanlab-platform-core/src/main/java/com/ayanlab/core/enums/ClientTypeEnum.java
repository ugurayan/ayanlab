package com.ayanlab.core.enums;

/**
 * Where a request comes from: Web, Mobile, Desktop, API or System.
 * Sent by clients in the X-Client-Type header. Web is the default.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-11-25
 */
public enum ClientTypeEnum {
    Web,
    Mobile,
    Desktop,
    API,
    System
}
