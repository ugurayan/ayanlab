package com.ayanlab.security.oauth;

import lombok.Data;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

import java.util.HashMap;
import java.util.Map;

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
