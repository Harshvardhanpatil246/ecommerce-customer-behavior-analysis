## Table Grain Validation

The analytical tables were validated before analysis to ensure KPI calculations were performed at the correct level of granularity.

Examples:
- orders → one row per order
- payments → one row per payment transaction
- order_items → one row per ordered product item

This validation prevents aggregation inflation during analysis.


## TOTAL REVENUE
Revenue metrics were calculated directly from the payments table to preserve transactional granularity and avoid duplication caused by joins with lower-grain tables such as order_items.


# Professional Exploratory Data Analysis Report

## Objective

The objective of this analysis was to perform business-oriented exploratory data analysis using normalized analytical tables while preserving data granularity and preventing aggregation inflation.

---

# Analytical Approach

Instead of using a single denormalized master table, analysis was performed using separate fact and dimension tables.

This approach improved:
- Metric accuracy
- Granularity control
- Analytical reliability
- Scalability
- Business consistency

---

# Grain Validation

The following table grains were validated before analysis:

| Table | Grain |
|---|---|
| Orders | One row per order |
| Payments | One row per payment |
| Order Items | One row per product item |
| Reviews | One row per review |

---

# Revenue Insights

- Revenue calculations were performed directly from the payments table.
- Monthly revenue trends showed seasonal fluctuations.
- Revenue concentration exists among major product categories.

---

# Customer Insights

- A significant percentage of customers are one-time buyers.
- Repeat customers contribute disproportionately to revenue.

---

# Delivery Insights

- Longer delivery times correlate with lower review scores.
- Certain regions experience higher delivery delays.

---

# Seller Insights

- Revenue contribution is concentrated among a subset of sellers.
- Seller performance varies significantly across the marketplace.

---

# Key Technical Learning

A denormalized master table initially caused aggregation inflation due to duplicated payment values during joins with lower-grain tables.

The analytical workflow was redesigned using star-schema principles to preserve data integrity and KPI accuracy.