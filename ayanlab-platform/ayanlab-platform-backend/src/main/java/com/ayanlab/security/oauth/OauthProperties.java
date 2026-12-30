package com.ayanlab.security.oauth;

import lombok.Data;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

/**
 * Settings for social sign-in (prefix platform.oauth): the public base URL used to build the redirect
 * URI, and for each provider (Google, Facebook, GitHub, LinkedIn) whether it is enabled, its client id and
 * secret, and its authorization, token and user-info URLs and scopes. Secrets come from configuration and
 * should not be committed.
 *
 * @createdDate 2026-12-12
 * @updateDate 2026-12-12
 */
@Data
@Component
@ConfigurationProperties(prefix = "platform.oauth")
public class OauthProperties {

    /** Public base URL of this API used to build redirect_uri (e.g. http://localhost:8102). */
    private String publicBaseUrl = "http://localhost:8102";

    private Map<String, ProviderConfig> providers = new HashMap<>();

    @Data
    public static class ProviderConfig {
        private boolean enabled = false;
        private String clientId = "";
        private String clientSecret = "";
        private String authorizationUri = "";
        private String tokenUri = "";
        private String userInfoUri = "";
        private String scope = "";
    }
}
