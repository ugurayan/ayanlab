package com.ayanlab.security.authz;

import org.aspectj.lang.JoinPoint;
import org.aspectj.lang.reflect.MethodSignature;
import org.springframework.aop.support.AopUtils;
import org.springframework.core.annotation.AnnotatedElementUtils;

import java.lang.annotation.Annotation;
import java.lang.reflect.Method;

/**
 * Finds the authorization annotation for an intercepted call.
 *
 * A method-level annotation wins over a class-level one. This lets a class say "all endpoints need
 * X" and one method override it. Used by the role and permission aspects.
 *
 * @createdDate 2026-11-18
 * @updateDate 2026-11-18
 */
final class AuthzAnnotations {

    private AuthzAnnotations() {}

    /** Method-level annotation if present, otherwise the class-level one. */
    static <A extends Annotation> A effective(JoinPoint jp, Class<A> type) {
        Class<?> targetClass = jp.getTarget() != null ? jp.getTarget().getClass() : jp.getSignature().getDeclaringType();
        Method method = AopUtils.getMostSpecificMethod(((MethodSignature) jp.getSignature()).getMethod(), targetClass);
        A onMethod = AnnotatedElementUtils.findMergedAnnotation(method, type);
        return onMethod != null ? onMethod : AnnotatedElementUtils.findMergedAnnotation(targetClass, type);
    }
}
