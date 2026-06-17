# log_issue

log_issue(
    "Orders",
    "Invalid datetime formats",
    "Converted invalid dates to NaT using pd.to_datetime",
    orders[date_cols].isnull().sum().sum()
)




# Data Cleaning Report

## Objective

The objective of this phase was to transform messy simulated enterprise datasets into reliable analytical datasets suitable for downstream analysis and reporting.

---




## Business-Aware Null Handling — Orders Dataset

Several timestamp columns contained missing values:
- order_approved_at
- order_delivered_carrier_date
- order_delivered_customer_date

These null values were preserved because they represent meaningful operational states such as:
- canceled orders
- unapproved transactions
- undelivered shipments
- logistics failures

Imputing artificial timestamps would distort delivery performance metrics and operational analysis.

Instead, analytical calculations were filtered contextually based on relevant order statuses.




# Business-Aware Missing Value Treatment

Missing values were handled based on business context rather than applying blanket imputation strategies.

Operational timestamp nulls in the orders dataset were preserved because they represented meaningful business states such as:
- canceled orders
- undelivered shipments
- approval failures

Product metadata fields were imputed using median values or categorical placeholders because they represented descriptive attributes rather than transactional states.


## Reviews Dataset — Missing Value Treatment

The reviews dataset contained substantial missing values in:
- review_comment_title
- review_comment_message

These missing values were preserved as valid customer behavior patterns because many users provide numerical ratings without textual feedback.

Instead of removing rows, missing textual fields were replaced with "Not Provided" to:
- preserve customer satisfaction records
- improve dashboard readability
- support future text analysis workflows

A binary feature (`has_review_comment`) was additionally created to analyze customer feedback engagement behavior.


# Cleaning Activities Performed

| Dataset | Issue | Cleaning Action |
|---|---|---|
| Orders | Duplicate records | Removed duplicates |
| Products | Inconsistent categories | Standardized text formatting |
| Payments | Missing payment values | Removed invalid records |
| Orders | Invalid delivery dates | Converted invalid dates to NaT |
| Customers | Leading spaces in IDs | Trimmed whitespace |

---

# Business Rules Applied

1. Delivery date cannot occur before purchase date
2. Payment values cannot be negative
3. Customer IDs must be standardized
4. Duplicate transactional records must be removed

---

# Data Quality Improvements

- Improved join consistency
- Reduced duplicate inflation risk
- Standardized categorical fields
- Improved analytical reliability
- Enhanced data integrity

---

# Output

Cleaned datasets were exported to:
data/cleaned/







## Outlier Treatment — Payment Values

### Business Context

The payment_value column contained extreme transaction amounts that could distort revenue analysis, average order value calculations, and customer spending metrics.

Extreme values in transactional systems may occur due to:
- Data entry errors
- Currency conversion issues
- Fraudulent transactions
- System integration failures
- Duplicate transaction processing

### Detection Method

The Interquartile Range (IQR) method was used to identify unusually high or low payment values.

IQR Formula:
- IQR = Q3 - Q1
- Lower Bound = Q1 - 1.5 × IQR
- Upper Bound = Q3 + 1.5 × IQR

### Cleaning Decision

Records outside the calculated IQR bounds were treated as statistical outliers and removed from the analytical dataset.

Negative payment values were considered logically invalid because transaction amounts cannot be negative in the business context.

### Business Impact

This treatment improves:
- Revenue accuracy
- Reliability of customer spending analysis
- KPI stability
- Dashboard trustworthiness
- Analytical consistency

### Risk Consideration

Outlier removal was performed cautiously because some high-value transactions may represent genuine premium purchases rather than errors.