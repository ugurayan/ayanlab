package com.ayanlab.accounting.authz;

import org.springframework.context.annotation.Configuration;
import org.springframework.web.servlet.config.annotation.InterceptorRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

@Configuration
public class AccountingWebConfig implements WebMvcConfigurer {

    private final AccountingAccessInterceptor access;

    public AccountingWebConfig(AccountingAccessInterceptor access) {
        this.access = access;
    }

    @Override
    public void addInterceptors(InterceptorRegistry registry) {
        registry.addInterceptor(access).addPathPatterns("/accounting/api/**");
    }
}
