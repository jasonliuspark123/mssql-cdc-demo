# MSSQL CDC → Debezium → Kafka → IRIS (ObjectScript)

This demo illustrates a complete Change Data Capture (CDC) pipeline:
1.  **MSSQL 2022**: Source database with CDC enabled.
2.  **Debezium**: Captures changes from MSSQL and streams them to Kafka.
3.  **Kafka (KRaft)**: Streaming platform.
4.  **IRIS**: InterSystems IRIS Community Edition acting as a consumer, ingesting data into persistent classes.
5.  **Kafka UI**: Web interface to inspect topics and messages.
6.  **Mock Data Generator**: Python script to simulate production traffic.

## Architecture

```mermaid
graph LR
    Mock[Mock Data Script] -->|Inserts| MSSQL[(SQL Server 2022 c/ CDC)]
    MSSQL -->|CDC Logs| Debezium
    Debezium -->|Push Change Events| Kafka
    Kafka -->|Topics| IRIS[IRIS Consumer]
    Kafka -->|Topics| UI[Kafka UI]
```

## Services

| Service | Address | Description |
| :--- | :--- | :--- |
| **SQL Server** | `localhost:1433` | Source DB. User: `sa`, Pass: `My_secure_password123` |
| **Kafka Broker** | `localhost:9092` | KRaft mode (no Zookeeper). |
| **Kafka UI** | `http://localhost:8080` | Web UI for Kafka. |
| **Debezium** | `http://localhost:8083` | Kafka Connect service. |
| **IRIS** | `localhost:19092` | Management Portal: `http://localhost:19092/csp/sys/UtilHome.csp` |

## Prerequisites

*   **Docker Desktop** (running)
*   **Python 3** (for the mock data generator) & `pip`

## Quick Start

### 1. Start the Environment
Run the startup script. This will launch all containers via Docker Compose, wait for SQL Server and Debezium to be healthy, and automatically register the Debezium connector.

```bash
./startup.sh
```

> **Note**: This process may take a minute as it waits for SQL Server and Debezium to be fully ready before registering the connector.

### 2. Verify Topics
Open **Kafka UI** at [http://localhost:8080](http://localhost:8080) and check the "Topics" section. You should see:
*   `cdc.demo.dbo.customers`
*   `cdc.demo.dbo.orders`
*   `cdc.demo.dbo.order_items`
*   `cdc.demo.dbo.products`

### 3. Start the IRIS Consumer
The IRIS Consumer code is pre-loaded into the `DEMO` namespace. You need to start the consumer loop manually.

Run the following command in a new terminal:
```bash
docker exec -it iris_main iris session IRIS -U DEMO "##class(Demo.KafkaConsumer).Run()"
```
*Keep this terminal open. You will see output as messages are processed.*

The Kafka consumer is also accessable via Demo.KafkaProduction

### 4. Generate Mock Data
In another terminal, use the mock script to generate random data into SQL Server.

```bash
./mock.sh --count 50
```
*This will insert 50 random records (customers, products, orders) into the MSSQL database.*

## Verification

### 1. Check Kafka Flow
Look at the **Kafka UI** ([http://localhost:8080](http://localhost:8080)). You should see the message count increasing in the `cdc.*` topics.

### 2. Check IRIS Data
You can verify the data ingestion in IRIS using SQL.
Open the [IRIS Management Portal](http://localhost:9091/csp/sys/UtilHome.csp) (User: `_SYSTEM` / Pass: `SYS`) or use the terminal:

```bash
docker exec -it iris_main iris session IRIS -U DEMO
```

Then run the following SQL commands:
```sql
SELECT count(*) FROM Demo.CdcCustomers
SELECT count(*) FROM Demo.CdcOrders
SELECT * FROM Demo.CdcProducts
```

## Consumer Logic

The IRIS consumer is defined in `iris/src/Demo/KafkaConsumer.cls`.
- It connects to Kafka (`kafka:9092`).
- Subscribes to the CDC topics.
- Deserializes JSON messages.
- Saves the data into `Demo.Cdc*` persistent classes.

## Cleaning Up

To stop all containers and **remove all data** (environment is ephemeral):

```bash
docker compose down
```
