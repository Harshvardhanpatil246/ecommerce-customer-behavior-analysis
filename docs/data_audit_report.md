# Data Audit Report

## Objective

The purpose of this audit is to assess the quality, consistency, and reliability of the raw e-commerce datasets before performing data cleaning and analysis.

---

# Dataset Summary

|  Dataset    |  Rows    | Columns |
|-------------|----------|---------|
| customers   |  99441   |   5     |
| orders      |  99441   |   8     |
| order_items |  112650  |   7     |
| payments    |  103886  |   5     |
| reviews     |  99224   |   7     |
| products    |  32951   |   9     |
| sellers     |  3095    |   4     |
| geolocation |  1000163 |   5     |
| translation |  71      |   2     |


# Initial Observations

## Customers Dataset
- No major missing values observed
- Customer city names may require standardization

## Orders Dataset
- Missing delivery dates observed
- Multiple order statuses detected
- Timestamp conversion required

## Payments Dataset
- Multiple payment records per order detected
- Payment value validation required

## Reviews Dataset
- Missing review comments observed
- Review score validation required

---

# Potential Data Quality Issues Identified

| Issue Type              |  Dataset | Description                        |
|-------------------------|----------|------------------------------------|
| Missing Values          | Orders   | Missing delivery dates             |
| Duplicates              | TBD      | To be investigated                 |
| Datatype Issues         | Orders   | Timestamp columns stored as object |
| Inconsistent Categories | Products | Category translation required      |
| Inconsistent Categories | Products | Category translation required      |



# Next Steps

1. Perform detailed data quality assessment
2. Introduce controlled real-world data inconsistencies
3. Begin structured data cleaning process