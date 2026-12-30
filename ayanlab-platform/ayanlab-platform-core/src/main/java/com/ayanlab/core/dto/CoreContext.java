package com.ayanlab.core.dto;

import com.ayanlab.core.enums.ClientTypeEnum;
import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.annotation.JsonInclude;
import com.fasterxml.jackson.annotation.JsonProperty;
import jakarta.validation.constraints.NotNull;
import lombok.*;

import java.util.UUID;

/**
 * Everything a service needs to know about the current request: who is calling (user, profile,
 * organisation), for which app, the tokens, the client type and language, the client IP, and the
 * correlation id.
 *
 * Why: services take one object instead of many parameters, and it is built the same way everywhere
 * (BaseController.buildContextFromHeaders). Defaults: client type Web.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-12-12
 */
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
@JsonInclude(JsonInclude.Include.NON_NULL)
@JsonIgnoreProperties(ignoreUnknown = true)
public class CoreContext {

    @JsonProperty("correlationId")
    private UUID correlationId;

    @NotNull
    @JsonProperty("appId")
    private UUID appId;

    @JsonProperty("clientType")
    @Builder.Default
    private ClientTypeEnum clientType = ClientTypeEnum.Web;

    @JsonProperty("userId")
    private UUID userId;

    @JsonProperty("profileId")
    private UUID profileId;

    @JsonProperty("orgId")
    private UUID orgId;

    @JsonProperty("token")
    private String token;

    @JsonProperty("refreshToken")
    private String refreshToken;

    /** From {@code X-Client-Ip} (request tracing / logging). */
    @JsonProperty("clientIp")
    private String clientIp;

    /** From {@code X-Client-Language} (e.g. tr, en). */
    @JsonProperty("language")
    private String language;
}
