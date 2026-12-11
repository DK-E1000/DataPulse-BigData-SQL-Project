-- =========================================================================
-- PROJECT: DataPulse Cloud — Big Data & Cloud Cluster Management Database
-- AUTHOR: Davud Karimli
-- DESCRIPTION: Relational Schema, Sample Data, Analytical Views & Queries
-- =========================================================================

-- 1. DATABASE CREATION
CREATE DATABASE DataPulse_BigData_DB;
-- Note: Connect to DataPulse_BigData_DB before running the table scripts below.

-- 2. TABLE DEFINITIONS (DDL)
CREATE TABLE Clients (
    client_id INT PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    industry VARCHAR(50) NOT NULL,
    country VARCHAR(50) NOT NULL,
    registration_date DATE NOT NULL
);

CREATE TABLE Data_Clusters (
    cluster_id INT PRIMARY KEY,
    client_id INT NOT NULL,
    cluster_name VARCHAR(100) NOT NULL,
    storage_capacity_tb DECIMAL(10, 2) NOT NULL,
    used_storage_tb DECIMAL(10, 2) NOT NULL,
    processing_engine VARCHAR(50) NOT NULL,
    status VARCHAR(20) DEFAULT 'Active',
    FOREIGN KEY (client_id) REFERENCES Clients(client_id)
);

CREATE TABLE Data_Pipelines (
    pipeline_id INT PRIMARY KEY,
    cluster_id INT NOT NULL,
    data_source VARCHAR(50) NOT NULL,
    ingested_gb DECIMAL(10, 2) NOT NULL,
    processing_time_sec INT NOT NULL,
    pipeline_date DATE NOT NULL,
    is_realtime BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (cluster_id) REFERENCES Data_Clusters(cluster_id)
);

-- 3. SAMPLE DATA POPULATION (DML)
INSERT INTO Clients (client_id, company_name, industry, country, registration_date) VALUES
(1, 'Caspian Energy Tech', 'Oil & Gas', 'Azerbaijan', '2025-02-15'),
(2, 'EuroBank Digital', 'FinTech', 'Germany', '2025-05-10'),
(3, 'GlobalLogistics AI', 'Supply Chain', 'United States', '2025-08-22'),
(4, 'MedCore Analytics', 'Healthcare', 'United Kingdom', '2026-01-12'),
(5, 'RetailPulse Group', 'E-Commerce', 'Turkey', '2026-03-04');

INSERT INTO Data_Clusters (cluster_id, client_id, cluster_name, storage_capacity_tb, used_storage_tb, processing_engine, status) VALUES
(101, 1, 'Baku-SCADA-Cluster-01', 500.00, 412.50, 'Apache Spark', 'Active'),
(102, 2, 'Frankfurt-Fin-Node', 800.00, 690.00, 'Snowflake', 'Active'),
(103, 3, 'US-East-Fleet-BigData', 1200.00, 950.80, 'Apache Hadoop', 'Active'),
(104, 4, 'London-BioData-Vault', 400.00, 185.20, 'Databricks', 'Active'),
(105, 5, 'Istanbul-Clickstream-01', 300.00, 275.40, 'Apache Kafka', 'Warning');

INSERT INTO Data_Pipelines (pipeline_id, cluster_id, data_source, ingested_gb, processing_time_sec, pipeline_date, is_realtime) VALUES
(1001, 101, 'IoT Sensors', 1450.50, 12, '2026-12-01', TRUE),
(1002, 101, 'Seismic Logs', 3200.00, 85, '2026-12-02', FALSE),
(1003, 102, 'Financial Transactions', 980.25, 4, '2026-12-02', TRUE),
(1004, 103, 'GPS Telemetry', 4100.75, 18, '2026-12-03', TRUE),
(1005, 104, 'Genomic Datasets', 2600.00, 140, '2026-12-04', FALSE),
(1006, 105, 'Web Clickstream', 1890.40, 6, '2026-12-05', TRUE),
(1007, 102, 'Fraud Detection Stream', 1120.00, 3, '2026-12-06', TRUE);

-- 4. ANALYTICAL VIEWS
CREATE VIEW vw_Cluster_Utilization_Report AS
SELECT 
    c.company_name AS Company,
    c.industry AS Industry,
    dc.cluster_name AS Cluster_Name,
    dc.processing_engine AS Processing_Engine,
    dc.storage_capacity_tb AS Total_Capacity_TB,
    dc.used_storage_tb AS Used_Storage_TB,
    ROUND((dc.used_storage_tb / dc.storage_capacity_tb) * 100, 2) AS Utilization_Pct
FROM Clients c
INNER JOIN Data_Clusters dc ON c.client_id = dc.client_id;

CREATE VIEW vw_Pipeline_Performance_Summary AS
SELECT 
    c.company_name AS Company,
    dc.processing_engine AS Engine,
    COUNT(dp.pipeline_id) AS Total_Pipelines,
    SUM(dp.ingested_gb) AS Total_Ingested_GB,
    ROUND(AVG(dp.processing_time_sec), 1) AS Avg_Processing_Time_Sec
FROM Clients c
JOIN Data_Clusters dc ON c.client_id = dc.client_id
JOIN Data_Pipelines dp ON dc.cluster_id = dp.cluster_id
GROUP BY c.company_name, dc.processing_engine;

-- 5. BUSINESS INTELLIGENCE QUERIES
-- Query A: Identify critical clusters exceeding 80% storage threshold
SELECT * FROM vw_Cluster_Utilization_Report
WHERE Utilization_Pct > 80.00
ORDER BY Utilization_Pct DESC;

-- Query B: High-volume (>1000 GB) real-time streaming pipelines
SELECT 
    c.company_name,
    c.country,
    dp.data_source,
    dp.ingested_gb,
    dp.processing_time_sec
FROM Data_Pipelines dp
INNER JOIN Data_Clusters dc ON dp.cluster_id = dc.cluster_id
INNER JOIN Clients c ON dc.client_id = c.client_id
WHERE dp.is_realtime = TRUE AND dp.ingested_gb > 1000;
