package com.ayanlab.core.config;

import lombok.RequiredArgsConstructor;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.method.support.HandlerMethodArgumentResolver;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

import java.util.List;

/**
 * Registers the platform's MVC customisations.
 * Currently it adds ClientHeadersArgumentResolver so that @ClientHeaders parameters work in every
 * controller that imports this configuration.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
@Configuration
@RequiredArgsConstructor
public class WebMvcConfig implements WebMvcConfigurer {

    private final ClientHeadersArgumentResolver clientHeadersArgumentResolver;

    @Override
    public void addArgumentResolvers(List<HandlerMethodArgumentResolver> resolvers) {
        resolvers.add(clientHeadersArgumentResolver);
    }
}
