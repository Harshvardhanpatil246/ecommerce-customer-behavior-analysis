## Grain Validation

Before segmentation analysis, all analytical tables were validated to preserve correct transactional granularity.

Examples:
- orders → one row per order
- payments → one row per payment transaction
- order_items → one row per ordered product item

This approach prevents KPI inflation and analytical inconsistencies during customer analysis.





# Professional Customer Segmentation Report

## Objective

The objective of this analysis was to perform customer segmentation and retention analysis using normalized analytical tables while preserving transactional granularity and preventing aggregation inflation.

---

# Analytical Modeling Approach

Instead of using a single denormalized master dataset, customer analytics were built using separate fact and dimension tables.

This approach improved:
- KPI accuracy
- Revenue consistency
- Scalability
- Data integrity
- Analytical reliability

---

# Grain Validation

The following grains were validated:

| Table | Grain |
|---|---|
| Orders | One row per order |
| Payments | One row per payment |
| Order Items | One row per product item |

---

# RFM Segmentation

Customers were segmented using:
- Recency
- Frequency
- Monetary value

The segmentation identified:
- VIP customers
- Loyal customers
- Recent customers
- At-risk customers

---

# Key Insights

## Customer Distribution

- Most customers are low-frequency buyers.
- Revenue contribution is concentrated among higher-value customer segments.

## VIP Customers

- VIP customers contribute disproportionately to revenue.
- These customers are ideal targets for loyalty programs.

## Churn Risk

- Customers with long inactivity periods may require retention campaigns.

---

# Business Recommendations

1. Create targeted retention campaigns
2. Launch loyalty programs for VIP customers
3. Improve repeat purchase incentives
4. Monitor churn-risk customers regularly

---

# Technical Learning

Initial denormalized joins caused revenue duplication and aggregation inflation.

The analytical workflow was redesigned using star-schema principles and grain-aware KPI calculations to preserve analytical accuracy.