package com.ayanlab.core.service.kafka;

/**
 * Handles one message received from a Kafka topic. The payload is passed as an object, so the
 * handler decides how to read it.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
public interface IKafkaConsumerService {
    void handle(String topic, Object payload);
}
