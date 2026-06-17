# Data Quality Issues Log

## Objective

This document tracks intentionally simulated real-world data quality issues introduced for analytical and cleaning practice.

---

# Introduced Data Issues

| Dataset | Issue Type | Description | Business Impact |
|---|---|---|---|
| Payments | Missing Values | Missing payment amounts | Incorrect revenue reporting |
| Orders | Duplicate Records | Duplicate order entries | Revenue inflation |
| Products | Text Inconsistency | Uppercase and spaced categories | Incorrect grouping |
| Orders | Invalid Dates | Delivery before purchase | Invalid operational metrics |
| Payments | Negative Values | Negative payment amounts | Financial inconsistency |
| Customers | ID Formatting Issues | Leading spaces in customer IDs | Broken joins |

---

# Purpose of Simulating Issues

The introduced issues simulate realistic enterprise data problems commonly encountered in:
- ETL pipelines
- Transaction systems
- User-generated inputs
- Third-party integrations
- Data migration processes

This simulation enables development of robust data cleaning and validation workflows.