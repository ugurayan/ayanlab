package com.ayanlab.security.config;

import com.ayanlab.security.filter.CorrelationIdMdcFilter;
import com.ayanlab.security.filter.JwtAuthenticationFilter;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.*;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.config.Customizer;
import org.springframework.security.config.annotation.authentication.configuration.AuthenticationConfiguration;
import org.springframework.security.config.annotation.method.configuration.EnableMethodSecurity;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.config.annotation.web.configuration.EnableWebSecurity;
import org.springframework.security.config.http.SessionCreationPolicy;
import org.springframework.security.web.*;
import org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter;
import org.springframework.http.HttpMethod;
import org.springframework.web.cors.CorsConfiguration;
import org.springframework.web.cors.CorsConfigurationSource;
import org.springframework.web.cors.UrlBasedCorsConfigurationSource;

import java.util.Arrays;
import java.util.List;

/**
 * Web security rules for the platform: which URLs are public, how CORS works, and which filters run.
 *
 * What: requests are stateless (no HTTP session, so every call carries its tokens). Public endpoints
 * are listed explicitly: sign-in and registration, OTP, OAuth start, public catalogs, health checks,
 * and Swagger. Everything else must be authenticated.
 * Filters: the correlation id filter runs first, then the JWT filter, so both are set before the
 * controller runs.
 * CORS: origins come from AYANLAB_CORS_ALLOWED_ORIGINS (default: localhost ports). The allowed
 * headers and exposed headers match the ApiClientHeaders constants.
 *
 * @createdDate 2026-05-14
 * @updateDate 2026-12-15
 */
@Configuration
@EnableWebSecurity
@EnableMethodSecurity
@RequiredArgsConstructor
public class SecurityConfig {

    private final JwtAuthenticationFilter jwtFilter;
    private final CorrelationIdMdcFilter correlationIdMdcFilter;

    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        return http
            .csrf(csrf -> csrf.disable())
            .cors(Customizer.withDefaults())
            .sessionManagement(sm -> sm.sessionCreationPolicy(SessionCreationPolicy.STATELESS))
            .authorizeHttpRequests(auth -> auth
                // Spring's error dispatch (e.g. 400 missing header, 404, 415) must render, not become a silent 403
                .requestMatchers("/error").permitAll()
                .requestMatchers(HttpMethod.GET, "/core/api/apps/catalog").permitAll()
                .requestMatchers(HttpMethod.POST,
                        "/core/api/register",
                        "/core/api/user/register",
                        "/core/api/login",
                        "/core/api/refresh",
                        "/core/api/confirm-email",
                        "/core/api/confirm-sms",
                        "/core/api/forgot-password",
                        "/core/api/reset-password",
                        "/core/api/forgot-username",
                        "/core/api/infra/otp/request",
                        "/core/api/infra/otp/verify",
                        "/core/api/sms/textbelt/webhook",
                        "/core/api/availability").permitAll()
                .requestMatchers(HttpMethod.GET, "/core/api/places/autocomplete").permitAll()
                .requestMatchers(HttpMethod.GET, "/core/api/oauth/**").permitAll()
                .requestMatchers(
                        "/*/api/auth/**",
                        "/swagger-ui.html",
                        "/swagger-ui/**",
                        "/v3/api-docs",
                        "/v3/api-docs/**",
                        "/webjars/**",
                        "/actuator/**").permitAll()
                // HRM identity (product UI never hits Core directly)
                .requestMatchers(HttpMethod.POST,
                        "/hrm/api/user/register",
                        "/hrm/api/login",
                        "/hrm/api/refresh").permitAll()
                .requestMatchers(HttpMethod.GET, "/hrm/api/places/autocomplete").permitAll()
                // Signup wizard catalog (anonymous read before login)
                .requestMatchers(HttpMethod.GET,
                        "/hrm/api/job-role-categories",
                        "/hrm/api/job-role-categories/**",
                        "/hrm/api/job-roles",
                        "/hrm/api/job-roles/**").permitAll()
                // HRM ops (min version / feature flags) — public read
                .requestMatchers(HttpMethod.GET, "/hrm/api/ops/**").permitAll()
                // IPMS public signup + health
                .requestMatchers(HttpMethod.POST, "/pms/api/signup/step-1/register").permitAll()
                .requestMatchers(HttpMethod.GET, "/pms/api/signup/step-1/check-email").permitAll()
                .requestMatchers(HttpMethod.GET, "/pms/api/signup/step-1/check-phone").permitAll()
                .requestMatchers(HttpMethod.GET, "/pms/api/health").permitAll()
                .requestMatchers(HttpMethod.GET, "/pms/api/subscriptions/plans").permitAll()
                // public subscription catalog (core) — no JWT required for GET
                .requestMatchers(HttpMethod.GET, "/core/api/subscription-plans/**").permitAll()
                .requestMatchers(HttpMethod.GET, "/core/api/profile-subscriptions/catalog").permitAll()
                // service-to-service; the controller enforces X-Internal-Token
                .requestMatchers(HttpMethod.POST, "/core/api/internal/authorization-catalogs").permitAll()
                .requestMatchers(HttpMethod.GET, "/core/api/internal/authz-versions").permitAll()
                // allow CORS preflight
                .requestMatchers(HttpMethod.OPTIONS, "/**").permitAll()
                .anyRequest().authenticated())
            .addFilterBefore(correlationIdMdcFilter, UsernamePasswordAuthenticationFilter.class)
            .addFilterBefore(jwtFilter, UsernamePasswordAuthenticationFilter.class)
            .build();
    }

    /**
     * Local product UIs call platform auth cross-origin (e.g. HRM :3104 → API :8102).
     * Host port 8080 is never used for UIs.
     */
    @Bean
    public CorsConfigurationSource corsConfigurationSource(
            @Value("${AYANLAB_CORS_ALLOWED_ORIGINS:http://localhost:*,http://127.0.0.1:*,http://[::1]:*}") String allowedOrigins) {
        // Comma-separated origin patterns. Deployed apps set AYANLAB_CORS_ALLOWED_ORIGINS to their public UI origin.
        CorsConfiguration config = new CorsConfiguration();
        config.setAllowedOriginPatterns(Arrays.stream(allowedOrigins.split(","))
                .map(String::trim).filter(s -> !s.isEmpty()).toList());
        config.setAllowedMethods(List.of("GET", "POST", "PUT", "PATCH", "DELETE", "OPTIONS"));
        config.setAllowedHeaders(List.of(
                "Authorization",
                "Content-Type",
                "Accept",
                "Origin",
                "X-App-Id",
                "X-Client-Type",
                "X-Client-Language",
                "X-Client-Token",
                "X-Client-Refresh-Token",
                "X-Correlation-Id",
                "X-Correlation-ID",
                "X-Profile-Id"
        ));
        config.setExposedHeaders(List.of("Authorization", "X-Correlation-Id", "X-Authz-Stale"));
        config.setAllowCredentials(true);
        config.setMaxAge(3600L);

        UrlBasedCorsConfigurationSource source = new UrlBasedCorsConfigurationSource();
        source.registerCorsConfiguration("/**", config);
        return source;
    }

    @Bean
    public AuthenticationManager authenticationManager(AuthenticationConfiguration config) throws Exception {
        return config.getAuthenticationManager();
    }
}
