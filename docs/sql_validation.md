# SQL KPI Validation Documentation

## Objective

The purpose of this validation layer is to verify Power BI dashboard metrics against warehouse-level SQL calculations.

This validation process ensures:
- KPI accuracy
- analytical consistency
- metric reliability
- business trustworthiness

The SQL validation layer simulates enterprise-grade analytics verification workflows commonly used in BI and analytics engineering teams.


## KPI 1 — Total Revenue Validation

Business Definition:
Total monetary value received from customer payments.

Validation Logic:
Aggregated using payment transaction records from `fact_payments`.

Validation SQL:
```sql
SELECT
    ROUND(SUM(payment_value), 2) AS total_revenue
FROM fact_payments;


## KPI Reconciliation

| KPI | SQL Output | Power BI Output | Status |
|---|---|---|---|
| Total Revenue | | | |
| Total Orders | | | |
| Unique Customers | | | |
| Average Order Value | | | |
| Avg Review Score | | | |
| Delivered Orders | | | |
| Avg Delivery Days | | | |




## Advanced Business Insight Validation

Beyond KPI reconciliation, advanced analytical SQL queries were developed to validate business insights generated within the Power BI dashboard.

Validated business domains included:
- geographic revenue performance
- customer purchase behavior
- delivery efficiency
- customer satisfaction
- product category contribution
- customer lifetime value

This validation layer simulated enterprise-grade analytical QA processes commonly used in business intelligence and analytics engineering environments.



## Business Insight Reconciliation

| Insight | SQL Validation | Dashboard Match | Status |
|---|---|---|---|
| Top Revenue States | | | |
| Top Categories | | | |
| Repeat Customers | | | |
| Delayed Orders | | | |
| Avg Delivery Time | | | |
| Review Distribution | | | |
| High Value Customers | | | |
