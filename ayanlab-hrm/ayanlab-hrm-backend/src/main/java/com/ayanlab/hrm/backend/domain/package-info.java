/**
 * HRM domain module boundaries (docs/06 §2, TODO B1-01).
 *
 * <p>Subpackages: {@code identity}, {@code shift}, {@code position}, {@code review},
 * {@code employer}, {@code skill}, {@code quiz}, {@code attire}, {@code notification},
 * {@code earnings}. Marketplace REST under {@code /hrm/api}; Kafka via
 * {@code HrmDomainEventPublisher}; OTP/presign via platform HTTP infra client.
 */
package com.ayanlab.hrm.backend.domain;
