
FROM confluentinc/cp-kafka-connect:8.1.1

# Install the Debezium PostgreSQL source connector
RUN confluent-hub install --no-prompt debezium/debezium-connector-postgresql:3.1.2

# Install the Elasticsearch sink connector
RUN confluent-hub install --no-prompt confluentinc/kafka-connect-elasticsearch:16.0.1
