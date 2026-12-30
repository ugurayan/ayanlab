package com.ayanlab.core.config;

import com.ayanlab.core.annotation.ClientHeaders;
import com.ayanlab.core.dto.ClientHeadersPayload;
import com.ayanlab.core.constant.ApiClientHeaders;
import jakarta.servlet.http.HttpServletRequest;
import org.springframework.core.MethodParameter;
import org.springframework.stereotype.Component;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.MissingRequestHeaderException;
import org.springframework.web.bind.support.WebDataBinderFactory;
import org.springframework.web.context.request.NativeWebRequest;
import org.springframework.web.method.support.HandlerMethodArgumentResolver;
import org.springframework.web.method.support.ModelAndViewContainer;

/**
 * Resolves parameters annotated with @ClientHeaders into a ClientHeadersPayload.
 *
 * What: reads the standard X-* headers (correlation id, app id, client type, tokens, profile,
 * org, language) from the request.
 * Why: keeps header parsing in one place and gives every endpoint the same validation rules.
 * How: supportsParameter() picks up parameters with the annotation. resolveArgument() reads the
 * annotation flags. It then requires the mandatory headers (throwing MissingRequestHeaderException
 * when missing) and reads the optional ones as empty or null. The tokens are required only when
 * requireTokens is true (the default).
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-12-15
 */
@Component
public class ClientHeadersArgumentResolver implements HandlerMethodArgumentResolver {

    @Override
    public boolean supportsParameter(MethodParameter parameter) {
        return parameter.hasParameterAnnotation(ClientHeaders.class)
                && ClientHeadersPayload.class.isAssignableFrom(parameter.getParameterType());
    }

    @Override
    public Object resolveArgument(
            MethodParameter parameter,
            ModelAndViewContainer mavContainer,
            NativeWebRequest webRequest,
            WebDataBinderFactory binderFactory) throws Exception {
        ClientHeaders annotation = parameter.getParameterAnnotation(ClientHeaders.class);
        boolean requireTokens = annotation == null || annotation.requireTokens();
        boolean requireAppId = annotation == null || annotation.requireAppId();

        HttpServletRequest request = webRequest.getNativeRequest(HttpServletRequest.class);
        if (request == null) {
            throw new IllegalStateException("HttpServletRequest is required to resolve client headers");
        }

        String correlationId = requireHeader(parameter, request, ApiClientHeaders.CORRELATION_ID);
        String appId = requireAppId
                ? requireHeader(parameter, request, ApiClientHeaders.APP_ID)
                : optionalHeader(request, ApiClientHeaders.APP_ID);
        String clientType = requireHeader(parameter, request, ApiClientHeaders.CLIENT_TYPE);
        String language = request.getHeader(ApiClientHeaders.CLIENT_LANGUAGE);

        String refreshToken = requireTokens
                ? requireHeader(parameter, request, ApiClientHeaders.CLIENT_REFRESH_TOKEN)
                : request.getHeader(ApiClientHeaders.CLIENT_REFRESH_TOKEN);
        String token = requireTokens
                ? requireHeader(parameter, request, ApiClientHeaders.CLIENT_TOKEN)
                : request.getHeader(ApiClientHeaders.CLIENT_TOKEN);

        String profileId = request.getHeader(ApiClientHeaders.PROFILE_ID);
        String orgId = request.getHeader(ApiClientHeaders.ORG_ID);

        return new ClientHeadersPayload(correlationId, appId, clientType, refreshToken, token, language, profileId, orgId);
    }

    /**
     * Missing required headers must carry the parameter: a null {@link MethodParameter} makes
     * {@code MissingRequestHeaderException} fail while building its message, which surfaces as a 403.
     */
    private static String requireHeader(MethodParameter parameter, HttpServletRequest request, String name)
            throws MissingRequestHeaderException {
        String value = request.getHeader(name);
        if (!StringUtils.hasText(value)) {
            throw new MissingRequestHeaderException(name, parameter);
        }
        return value;
    }

    private static String optionalHeader(HttpServletRequest request, String name) {
        String value = request.getHeader(name);
        return StringUtils.hasText(value) ? value : "";
    }
}
