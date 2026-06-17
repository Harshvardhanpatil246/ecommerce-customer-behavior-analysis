# Warehouse-Powered Power BI Integration

## Objective

To integrate the MySQL analytical warehouse directly with Power BI and simulate enterprise-grade business intelligence architecture.

This integration enables:
- centralized analytics
- warehouse-driven reporting
- SQL-backed dashboarding
- scalable BI workflows
- KPI validation consistency

The dashboard now consumes data directly from the analytical warehouse layer rather than standalone CSV files.


## Warehouse Relationship Modeling in Power BI

The Power BI semantic layer was manually modeled using a star-schema-inspired architecture based on the MySQL analytical warehouse.

Relationships were explicitly configured to:
- avoid ambiguous joins
- eliminate many-to-many relationships
- optimize filter propagation
- improve analytical consistency

Single-direction one-to-many relationships were implemented between dimensions and fact tables following enterprise BI modeling practices.




## Enterprise KPI Measure Layer

A centralized DAX measure layer was implemented within Power BI following enterprise BI modeling practices.

Measures were:
- logically grouped into KPI domains
- validated against SQL warehouse outputs
- designed for reusable semantic analytics
- optimized to avoid duplication and relationship inflation

The KPI architecture ensured:
- consistent business definitions
- scalable dashboard development
- analytical integrity