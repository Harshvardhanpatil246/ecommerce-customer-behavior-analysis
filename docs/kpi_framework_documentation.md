# KPI Framework Documentation

## Objective

The KPI framework was designed to provide executive-level business monitoring capabilities across revenue, customer behavior, operations, and customer satisfaction.

---

# Core KPIs

## Total Revenue
Measures total payment value generated across all completed transactions.

## Total Orders
Tracks transaction volume using distinct order counts.

## Total Customers
Measures unique customer base size using customer_unique_id.

## Average Order Value
Represents average customer spending per transaction.

## Average Delivery Days
Monitors logistics efficiency and delivery performance.

## Cancellation Rate
Measures operational order cancellation frequency.

## Repeat Customer Rate
Tracks customer retention and repeat purchasing behavior.

## Average Review Score
Measures customer satisfaction levels.

---

# Technical Design Principles

- Explicit DAX measures were used instead of implicit aggregations.
- Reusable measure architecture was implemented.
- Time intelligence functions were applied for trend analysis.
- Safe division logic was implemented using DIVIDE().
- Business-aware filtering logic was used for operational KPIs.