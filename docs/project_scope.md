# E-Commerce Customer Behavior & Data Quality Analysis

## Business Problem

The e-commerce company is facing issues with inconsistent transactional and customer data, making business reporting and customer behavior analysis unreliable.

The company wants to:
- Improve data quality
- Analyze customer purchasing behavior
- Identify high-value customers
- Detect operational inefficiencies
- Improve customer retention

## Project Objectives

This project aims to:
1. Assess data quality issues in raw e-commerce datasets
2. Perform end-to-end data cleaning using Python
3. Analyze customer purchasing patterns
4. Generate business KPIs and insights
5. Create dashboards for decision-making
6. Provide business recommendations based on findings

## Tools & Technologies

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Power BI
- SQL
- GitHub

## Expected Outcomes

- Cleaned and validated datasets
- Customer behavior analysis
- Revenue insights
- Customer segmentation
- Executive dashboard
- Business recommendations


......................................................
## Customers Table Understanding

Purpose:
Stores customer identification and location information.

Business Importance:
Used for customer behavior analysis, repeat purchase analysis, customer segmentation, and geographic analysis.

Possible Analysis:
- Repeat customers
- Customer distribution by state
- Customer retention
- High-value customers


## Orders Table Understanding

Purpose:
Stores transactional order-level information.

Business Importance:
Central transactional table used for order lifecycle tracking.

Possible Analysis:
- Order trends
- Cancellation analysis
- Delivery performance
- Purchase timing analysis



## Order Items Table Understanding

Purpose:
Stores product-level transactional details for each order.

Business Importance:
Enables product sales analysis, revenue analysis, and seller performance tracking.

Possible Analysis:
- Top-selling products
- Revenue contribution
- Freight analysis
- Seller analysis



## Payments Table Understanding

Purpose:
Contains payment transaction details for orders.

Business Importance:
Used for revenue tracking and payment behavior analysis.

Possible Analysis:
- Payment method trends
- Installment analysis
- Revenue calculation



## Reviews Table Understanding

Purpose:
Stores customer review and rating information.

Business Importance:
Measures customer satisfaction and service quality.

Possible Analysis:
- Review score trends
- Customer satisfaction
- Delivery impact on ratings



# UNDERSTAND TABLE RELATIONSHIPS
## Table Relationships

customers.customer_id
    ↓
orders.customer_id

orders.order_id
    ↓
order_items.order_id

orders.order_id
    ↓
payments.order_id

orders.order_id
    ↓
reviews.order_id

order_items.product_id
    ↓
products.product_id

order_items.seller_id
    ↓
sellers.seller_id



# Initial Business Understanding Summary

The dataset represents a multi-vendor e-commerce marketplace ecosystem involving customers, orders, payments, products, sellers, and customer reviews.

The transactional flow begins with customers placing orders, followed by payments, product fulfillment, delivery, and customer reviews.

The dataset supports multiple analytical domains:
- Customer Analytics
- Revenue Analytics
- Product Analytics
- Operational Analytics
- Seller Performance Analytics
- Customer Satisfaction Analysis