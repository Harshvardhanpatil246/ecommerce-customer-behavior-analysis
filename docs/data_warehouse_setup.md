# Data Warehouse Setup Documentation

## Objective

To build a structured analytical data warehouse using MySQL for validating Power BI dashboard insights and simulating enterprise-grade analytics workflows.

The warehouse layer enables:
- centralized analytical storage
- SQL-based KPI validation
- business metric verification
- dimensional modeling
- downstream BI reporting

---

## Planned Architecture

Raw Data
→ Python Cleaning Pipeline
→ Cleaned CSV Exports
→ MySQL Data Warehouse
→ SQL Validation Layer
→ Power BI Dashboard

---

## Technology Stack

| Layer | Technology |
|---|---|
| Data Cleaning | Python (Pandas) |
| Data Warehouse | MySQL |
| SQL Validation | MySQL Queries |
| Visualization | Power BI |
| Documentation | Markdown |



## Database Initialization

A dedicated analytical warehouse database named `olist_dw` was created within MySQL Workbench.

The warehouse environment will serve as the centralized analytical storage layer for:
- cleaned transactional datasets
- dimensional modeling
- KPI validation
- SQL-based business analysis



---

# Warehouse Schema Design

The warehouse was designed using a dimensional modeling approach to support analytical reporting and business intelligence workflows.

The schema follows a star-schema-inspired architecture consisting of:

## Fact Tables

| Table | Description |
|---|---|
| fact_orders | Order-level transactional information |
| fact_order_items | Product-level order transactions |
| fact_payments | Customer payment transactions |
| fact_reviews | Customer review metrics |

## Dimension Tables

| Table | Description |
|---|---|
| dim_customers | Customer-related attributes |
| dim_products | Product-related attributes |
| dim_sellers | Seller-related attributes |
| dim_date | Calendar/date intelligence |
| dim_customer_geo | Customer geographic dimension |
| dim_seller_geo | Seller geographic dimension |
| dim_product_category | Product category translations |

This architecture improves:
- query performance
- BI reporting scalability
- KPI validation workflows
- dimensional analytics


## Dimension Table Creation

Dimension tables were created to provide descriptive business context for downstream analytical queries and Power BI reporting.

The warehouse follows enterprise naming conventions:
- `dim_` for dimensions
- `fact_` for transactional tables

This structure improves:
- analytical readability
- SQL maintainability
- BI scalability
- reporting consistency


---

# Fact Table Design

Fact tables were created to store measurable transactional business events for analytical processing and KPI validation.

The warehouse fact layer supports:
- revenue analysis
- operational analytics
- delivery monitoring
- customer satisfaction analysis
- SQL-based KPI validation

Fact tables were modeled with:
- primary keys
- foreign keys
- transactional timestamps
- business metrics


## Warehouse Relationship Modeling

Fact tables were connected with dimension tables using foreign key relationships to enforce analytical consistency and simulate enterprise-grade warehouse design.

The warehouse schema supports:
- transactional analytics
- dimensional reporting
- KPI validation
- drill-down analysis

Composite primary keys were implemented where required to correctly model:
- multi-item orders
- multi-payment transactions


---

# ETL Warehouse Loading Phase

Cleaned datasets generated from the Python data cleaning pipeline were loaded into the MySQL analytical warehouse.

The ETL loading process included:
- validated cleaned exports
- UTF-8 standardized encoding
- warehouse table population
- post-load row validation
- integrity verification

This phase simulates enterprise-grade analytical data ingestion workflows.


## Dimension Load Validation

Dimension datasets were successfully loaded into the MySQL warehouse and validated using SQL row-count and sample-record verification queries.

Validation checks confirmed:
- successful ingestion
- proper UTF-8 rendering
- dimensional integrity
- standardized geographic labels


## MySQL LOCAL INFILE Configuration

During warehouse ingestion, MySQL Workbench security restrictions initially blocked bulk CSV loading using `LOAD DATA LOCAL INFILE`.

The issue was resolved by:
- enabling `local_infile`
- configuring `OPT_LOCAL_INFILE=1` in MySQL Workbench connection settings

This enabled secure bulk ingestion of cleaned analytical datasets into the warehouse environment.


## Dimension Data Load Completion

All warehouse dimension tables were successfully populated using cleaned datasets exported from the Python ETL pipeline.

Post-load validation confirmed:
- successful ingestion
- dimensional consistency
- proper UTF-8 rendering
- correct row counts
- standardized geographic attributes

Dimension-first loading strategy was followed to maintain warehouse referential integrity before transactional fact loading.


---

# Fact Table Loading Phase

Transactional fact tables were loaded into the analytical warehouse after successful dimension population.

The loading sequence followed referential dependency rules to maintain:
- foreign key integrity
- transactional consistency
- warehouse reliability

Special handling considerations included:
- datetime parsing
- null timestamp management
- composite primary keys
- transaction-level validation



## Review Fact Table Key Redesign

During warehouse ingestion validation, row-count discrepancies were detected within the `fact_reviews` table.

Investigation revealed that `review_id` was not globally unique across the dataset, causing primary key conflicts and row rejection during loading.

To resolve this:
- the table schema was redesigned
- a composite primary key (`review_id`, `order_id`) was implemented

This ensured:
- transactional uniqueness
- complete data retention
- warehouse integrity


## Fact Table Load Validation

Transactional fact tables were successfully loaded into the warehouse and validated using SQL integrity checks.

Validation included:
- row-count verification
- null timestamp handling
- relationship join testing
- revenue aggregation checks
- foreign key dependency validation

Warehouse joins successfully connected transactional and dimensional datasets, enabling analytical query workflows.