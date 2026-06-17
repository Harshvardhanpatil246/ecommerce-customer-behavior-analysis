# 🛒 Ecommerce Customer Behavior & Business Intelligence Analytics Platform

## 📌 Project Overview

This project is an end-to-end Data Analytics and Business Intelligence solution built using the Brazilian Olist Ecommerce Dataset.

The objective was not only to create dashboards, but to simulate a real-world analytics workflow involving:

- Business Understanding
- Data Understanding
- Data Quality Assessment
- Data Cleaning & Validation
- Exploratory Data Analysis (EDA)
- Customer Segmentation (RFM Analysis)
- Geographic Market Analysis
- Dimensional Modeling
- Data Warehousing
- SQL KPI Validation
- Executive Dashboard Development

The project demonstrates the complete lifecycle of a Data Analyst / BI Analyst project from raw data to executive-level business insights.

---

# 🎯 Business Problem

An ecommerce company collects data across multiple operational systems:

- Customers
- Orders
- Products
- Sellers
- Payments
- Reviews
- Geolocation

Business stakeholders need answers to questions such as:

### Revenue Analytics

- How much revenue is generated?
- Which categories contribute the most?
- Which regions drive business growth?

### Customer Analytics

- Who are the most valuable customers?
- Are customers returning?
- Which customers are at risk of churn?

### Operations Analytics

- How efficient is the delivery process?
- Which regions experience delays?
- What is the delivery success rate?

### Customer Experience Analytics

- How satisfied are customers?
- Does delivery performance affect reviews?
- Which regions provide the best customer experience?

This project transforms raw transactional data into actionable business intelligence.

---

# 🏗 Project Workflow

```text
Business Understanding
        ↓
Data Understanding
        ↓
Data Quality Assessment
        ↓
Data Cleaning & Validation
        ↓
Exploratory Data Analysis
        ↓
Customer Segmentation (RFM)
        ↓
Geographic Market Analysis
        ↓
Dimensional Modeling
        ↓
MySQL Data Warehouse
        ↓
SQL KPI Validation
        ↓
Power BI Dashboarding
        ↓
Business Insights
```

---

# 📂 Dataset

Dataset:

Brazilian Ecommerce Public Dataset by Olist

Source:

https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

> Note: Raw, simulated, and cleaned datasets are excluded from this repository to reduce repository size. The project is fully reproducible using the notebooks provided and the publicly available Olist dataset from Kaggle.

### Datasets Used

| Dataset | Description |
|----------|------------|
| Customers | Customer information |
| Orders | Order lifecycle |
| Order Items | Purchased products |
| Products | Product catalog |
| Sellers | Seller information |
| Payments | Payment transactions |
| Reviews | Customer feedback |
| Geolocation | Geographic data |

---

# 📚 Project Structure

```text
Ecommerce-Customer-Behavior-Analysis
│
├── notebooks
│   ├── 01_business_understanding.ipynb
│   ├── 02_data_understanding.ipynb
│   ├── 03_data_quality_simulation.ipynb
│   ├── 04_data_cleaning.ipynb
│   ├── 05_eda.ipynb
│   ├── 06_customer_segmentation.ipynb
│   ├── 07_geographic_market_analysis.ipynb
│   └── 08_geolocation_dimension_creation.ipynb
│
├── visuals
│   ├── boxplot_payment_value.png
│   ├── customer_geographic_analysis.png
│   ├── customer_segments.png
│   ├── monthly_revenue_trend.png
│   ├── top_revenue_generating_categories.png
│   └── revenue_by_region.png
|
├── sql
│   ├── dimension_table_creation.sql
│   ├── fact_table_creation.sql
│   ├── data_load_dim_tables.sql
│   ├── data_load_fact_tables.sql
│   └── kpi_validation.sql
│
├── dashboard
│   ├── Ecommerce_Dashboard.pbix
│   └── dashboard_screenshots
│
├── data
│   ├── raw
│   |── modified_messy
│   └── cleaned
│
├── dashboard_docs
│
├── docs
│
├── requirements.txt
│
└── README.md
```

---

# 🔍 Phase 1 — Business Understanding

Defined key business objectives and analytical questions.

### Objectives

- Analyze revenue performance
- Understand customer behavior
- Evaluate operational efficiency
- Measure customer satisfaction
- Identify regional market opportunities

---

# 🔍 Phase 2 — Data Understanding

Performed dataset profiling.

### Activities

- Dataset exploration
- Schema analysis
- Relationship identification
- Data type validation
- Null value assessment

---

# ⚠️ Phase 3 — Data Quality Simulation

To mimic real-world production systems, additional data quality issues were intentionally introduced.

### Simulated Issues

- Duplicate records
- Missing values
- Invalid delivery dates
- Business rule violations

Example:

```text
Delivery Date < Purchase Date
```

---

# 🧹 Phase 4 — Data Cleaning & Validation

Implemented a complete data cleaning pipeline.

### Data Quality Checks

- Missing value handling
- Duplicate removal
- Datatype correction
- Business rule validation
- Outlier investigation

### Geolocation Encoding Fixes

Corrected malformed city names:

```text
sÃ£o paulo → são paulo
carapicuÃ­ba → carapicuíba
```

### Logging Framework

Created data quality logs documenting:

- Issue identified
- Resolution applied
- Records impacted

---

# 📈 Phase 5 — Exploratory Data Analysis (EDA)

Performed business-focused exploratory analysis.

### Revenue Analysis

- Revenue distribution
- Monthly sales trends
- Category performance

### Order Analysis

- Order volume trends
- Order status distribution
- Delivery performance

### Customer Analysis

- Customer growth
- Purchase behavior
- State-wise customer distribution

### Seller Analysis

- Seller concentration
- Seller performance

### Review Analysis

- Review score distribution
- Customer feedback trends

---

# 👥 Phase 6 — Customer Segmentation (RFM Analysis)

Developed a customer segmentation model using:

### RFM Framework

#### Recency (R)

How recently a customer purchased.

#### Frequency (F)

How often a customer purchases.

#### Monetary (M)

How much revenue a customer generates.

---

### Segmentation Logic

| Condition | Segment |
|------------|----------|
| RFM Score = 444 | VIP Customers |
| Recency Score = 4 | Recent Customers |
| Frequency Score = 4 | Loyal Customers |
| Recency Score = 1 | At Risk Customers |
| Otherwise | Regular Customers |

---

### Business Value

The RFM model helps:

- Identify VIP customers
- Detect churn risk
- Improve customer retention
- Support targeted marketing campaigns

---

# 🌎 Phase 7 — Geographic Market Analysis

Analyzed customer and seller distributions geographically.

### Analysis Performed

- Customer concentration by state
- Seller concentration by state
- Revenue by region
- Geographic demand patterns

### Insights

- High-demand regions
- Strongest revenue markets
- Seller ecosystem distribution

---

# 🗺 Phase 8 — Geolocation Dimension Creation

Created dimensional tables for BI reporting.

### Generated Dimensions

#### dim_customer_geo

Contains:

- Customer city
- Customer state
- Latitude
- Longitude

#### dim_seller_geo

Contains:

- Seller city
- Seller state
- Latitude
- Longitude

These dimensions were later integrated into Power BI for geographic intelligence reporting.

---

# 🏛 Data Warehouse Design

Designed a Star Schema for reporting and analytics.

## Fact Tables

- fact_orders
- fact_order_items
- fact_payments
- fact_reviews

## Dimension Tables

- dim_customers
- dim_products
- dim_sellers
- dim_date
- dim_customer_geo
- dim_seller_geo

---

# 🗄 MySQL Data Warehouse

Created a reporting warehouse to support KPI validation.

### Benefits

- Centralized reporting
- KPI verification
- Analytical querying
- Dashboard validation

---

# ✅ SQL KPI Validation

All Power BI measures were validated using SQL.

Examples:

### Total Revenue

```sql
SELECT ROUND(SUM(price),2)
FROM fact_order_items;
```

### Total Orders

```sql
SELECT COUNT(DISTINCT order_id)
FROM fact_orders;
```

### Average Review Score

```sql
SELECT ROUND(AVG(review_score),2)
FROM fact_reviews;
```

---

# 📊 Power BI Dashboard

Developed a multi-page executive dashboard.

---

## Page 1 — Executive Overview

KPIs:

- Total Revenue
- Total Orders
- Unique Customers
- Average Order Value
- Delivery Success Rate
- Average Review Score

![Executive Overview](dashboard/dashboard_screenshots/executive_overview.png)

---

## Page 2 — Customer Analytics

KPIs:

- Unique Customers
- Repeat Customers
- Customer Segmentation
- Customer Revenue Contribution

![Customer Analytics](dashboard/dashboard_screenshots/customer_analytics.png)

---

## Page 3 — Operations Analytics

KPIs:

- Delivered Orders
- Cancelled Orders
- Delayed Orders
- Delivery Success Rate
- Average Delivery Days

![Operations Analytics](dashboard/dashboard_screenshots/operations_analytics.png)

---

## Page 4 — Customer Satisfaction

KPIs:

- Average Review Score
- Review Volume
- Review Distribution
- Delivery vs Satisfaction Analysis

![Customer Satisfaction](dashboard/dashboard_screenshots/customer_satisfaction.png)

---

## Page 5 — Geographic Intelligence

KPIs:

- Revenue by State
- Customer Distribution
- Seller Distribution
- Regional Delivery Performance

![Georaphic Intelligence](dashboard/dashboard_screenshots/geographic_intelligence.png)

---

# 💡 Key Business Insights

### Customer Insights

- Most customers are one-time purchasers.
- A small percentage of customers contribute a large share of revenue.
- At-risk customers can be identified using RFM segmentation.

### Operational Insights

- Delivery performance varies significantly across regions.
- Delayed deliveries negatively affect customer satisfaction.

### Geographic Insights

- Revenue is concentrated in a limited number of states.
- Seller distribution is uneven across Brazil.

### Customer Experience Insights

- Higher delivery times correlate with lower review scores.
- Customer reviews provide valuable service quality indicators.

---

# 🛠 Tech Stack

### Programming

- Python

### Libraries

- Pandas
- NumPy
- Matplotlib

### Database

- MySQL

### Business Intelligence

- Power BI

### Data Modeling

- Star Schema
- Dimensional Modeling

### Version Control

- Git
- GitHub

---

# 🎯 Skills Demonstrated

### Data Analytics

- Exploratory Data Analysis
- KPI Development
- Business Insight Generation

### Data Cleaning

- Missing Value Treatment
- Business Rule Validation
- Data Quality Assessment

### Customer Analytics

- RFM Segmentation
- Customer Profiling
- Retention Analysis

### SQL

- Data Warehousing
- KPI Validation
- Analytical Querying

### Power BI

- DAX Measures
- Interactive Dashboards
- Drillthrough Analysis
- Geographic Reporting

### Data Modeling

- Fact & Dimension Modeling
- Star Schema Design

---

# 🚀 What Makes This Project Different?

Most portfolio projects stop at:

```text
CSV → Dashboard
```

This project demonstrates:

```text
Business Understanding
→ Data Understanding
→ Data Quality Assessment
→ Data Cleaning
→ Exploratory Data Analysis
→ RFM Customer Segmentation
→ Geographic Analytics
→ Data Warehouse Design
→ SQL KPI Validation
→ Executive Dashboard Development
→ Business Storytelling
```

This mirrors how analytics solutions are developed in real-world organizations.

---

# 👨‍💻 Author

Harshvardhan Patil

Aspiring Data Analyst focused on:

- Python
- SQL
- Power BI
- Data Warehousing
- Business Intelligence
- Analytics Engineering