package com.ayanlab.core.service.kafka;

/**
 * Sends a message to a Kafka topic. The key decides the partition, so messages with the same key
 * keep their order.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
public interface IKafkaProducerService {
    void send(String topic, String key, Object payload);
}
