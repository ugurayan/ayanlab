package com.ayanlab.core.config;

import lombok.Getter;
import lombok.Setter;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

/**
 * Kafka connection settings (prefix ayanlabs.kafka): bootstrap servers, and the consumer group id.
 * Defaults point at a local broker on localhost:9092.
 *
 * @createdDate 2026-11-14
 * @updateDate 2026-11-18
 */
@Getter
@Setter
@Component
@ConfigurationProperties(prefix = "ayanlabs.kafka")
public class KafkaPropertiesConfig {
    private String bootstrapServers = "localhost:9092";
    private Consumer consumer = new Consumer();

    @Getter
    @Setter
    public static class Consumer {
        private String groupId = "ayanlabs-group";
    }
}
