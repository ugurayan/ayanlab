package com.ayanlab.hrm.backend.infra;

import com.ayanlab.core.event.PlatformEventEnvelope;
import com.ayanlab.hrm.backend.config.HrmInfraProperties;
import java.util.Map;
import java.util.UUID;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.kafka.core.KafkaTemplate;
import org.springframework.stereotype.Component;

@Slf4j
@Component
@RequiredArgsConstructor
public class HrmDomainEventPublisher {

    private final KafkaTemplate<String, Object> kafkaTemplate;
    private final HrmInfraProperties props;

    public void publish(String type, UUID tenantId, String correlationId, String key, Map<String, Object> payload) {
        PlatformEventEnvelope envelope = PlatformEventEnvelope.of(type, tenantId, correlationId, payload);
        try {
            kafkaTemplate.send(props.getKafkaTopic(), key == null ? type : key, envelope);
            log.debug("Published {} key={} topic={}", type, key, props.getKafkaTopic());
        } catch (Exception e) {
            log.error("Failed to publish {} to {}: {}", type, props.getKafkaTopic(), e.getMessage());
        }
    }
}
