# 📊 DataPulse Cloud — Big Data & Cloud Infrastructure Analytics (SQL Project)

**Author:** Davud Karimli  
**Tools:** SQL (PostgreSQL / MySQL / MS SQL Server)  
**Domain:** Big Data, Cloud Computing, Data Engineering  

---

## 📌 Project Overview
**DataPulse Cloud** is a relational database project designed to model, monitor, and analyze enterprise Big Data clusters and real-time data pipelines across multiple industries (Oil & Gas, FinTech, Supply Chain, Healthcare, and E-Commerce).

The project demonstrates end-to-end database design, relational modeling (`PRIMARY KEY` & `FOREIGN KEY` constraints), data population, complex multi-table `JOIN` operations, and analytical `VIEW` creation for executive reporting.

---

## 🗂️ Database Schema
The database consists of 3 normalized relational tables:
1. **`Clients`**: Stores enterprise customer profiles, industry sectors, and geographical locations.
2. **`Data_Clusters`**: Tracks allocated cloud storage capacity (TB), active usage, and Big Data processing engines (*Apache Spark, Snowflake, Apache Hadoop, Databricks, Apache Kafka*).
3. **`Data_Pipelines`**: Logs daily data ingestion volumes (GB), processing latency (seconds), data sources (*IoT Sensors, Financial Transactions, Web Clickstream, etc.*), and real-time streaming status.

---

## 📈 Key Analytical Features (`VIEWS` & Queries)
* **`vw_Cluster_Utilization_Report`**: Dynamically calculates storage utilization percentages across all enterprise clusters using `INNER JOIN` and arithmetic aggregations.
* **`vw_Pipeline_Performance_Summary`**: Aggregates total ingested data volume and average processing latency per company and processing engine using `GROUP BY` and multi-table joins.
* **Critical Threshold Detection**: Identifies clusters exceeding **80% storage capacity** to prevent bottlenecks.
* **High-Volume Real-Time Filtering**: Isolates real-time streaming pipelines processing over **1 TB (1,000 GB)** per batch.

---

## 🚀 How to Run
1. Clone this repository or download `datapulse_bigdata_project.sql`.
2. Open your SQL client (**pgAdmin**, **MySQL Workbench**, or **SSMS**).
3. Execute the script step-by-step to build the schema, populate sample data, and query the analytical views.
