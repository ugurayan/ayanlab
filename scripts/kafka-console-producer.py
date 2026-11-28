from kafka import KafkaProducer
import json

producer = KafkaProducer(
    bootstrap_servers=['147.93.138.158:9092'],
    value_serializer=lambda v: json.dumps(v).encode('utf-8')
)

try:
    future = producer.send('test-topic', {'message': 'Hello Kafka'})
    record_metadata = future.get(timeout=10)
    
    print(f"✅ Başarılı!")
    print(f"Topic: {record_metadata.topic}")
    print(f"Partition: {record_metadata.partition}")
    print(f"Offset: {record_metadata.offset}")
    
except Exception as e:
    print(f"❌ Hata: {e}")
finally:
    producer.close()