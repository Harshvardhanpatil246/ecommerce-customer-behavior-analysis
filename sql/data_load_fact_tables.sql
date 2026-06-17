-- Load Fact Tables

-- LOAD fact_orders
LOAD DATA LOCAL INFILE '[YOUR_PROJECT_PATH]/data/cleaned/orders_cleaned.csv'
INTO TABLE fact_orders
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
    order_id,
    customer_id,
    order_status,
    order_purchase_timestamp,
    @order_approved_at,
    @order_delivered_carrier_date,
    @order_delivered_customer_date,
    order_estimated_delivery_date
)
SET
    order_approved_at =
        NULLIF(@order_approved_at, ''),

    order_delivered_carrier_date =
        NULLIF(@order_delivered_carrier_date, ''),

    order_delivered_customer_date =
        NULLIF(@order_delivered_customer_date, '');
        


-- VALIDATE fact_orders
SELECT COUNT(*) FROM fact_orders;

-- CHECK NULL DELIVERY VALUES
select 
sum(case when order_id is null then 1 else 0 end) as null_order_id,
sum(case when customer_id is null then 1 else 0 end) as null_customer_id,
sum(case when order_status is null then 1 else 0 end) as null_status,
sum(case when order_purchase_timestamp is null then 1 else 0 end) as null_purchase_timestamp,
sum(case when order_approved_at is null then 1 else 0 end) as null_approved_at,
sum(case when order_delivered_carrier_date is null then 1 else 0 end) as null_delivered_carrier_date,
sum(case when order_delivered_customer_date is null then 1 else 0 end) as null_delivered_customer_date,
sum(case when order_estimated_delivery_date is null then 1 else 0 end) as null_estimated_deliver_date
from fact_orders;


-- LOAD fact_order_items
LOAD DATA LOCAL INFILE '[YOUR_PROJECT_PATH]/data/cleaned/order_items_cleaned.csv'
INTO TABLE fact_order_items
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

-- VALIDATE
SELECT COUNT(*) FROM fact_order_items;



-- LOAD fact_payments
LOAD DATA LOCAL INFILE '[YOUR_PROJECT_PATH]/data/cleaned/payments_cleaned.csv'
INTO TABLE fact_payments
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;
-- VALIDATE
SELECT COUNT(*) FROM fact_payments;


-- LOAD fact_reviews
LOAD DATA LOCAL INFILE '[YOUR_PROJECT_PATH]/data/cleaned/reviews_cleaned.csv'
INTO TABLE fact_reviews
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;
-- VALIDATE
SELECT COUNT(*) FROM fact_reviews;


-- CHECK NULL REVIEWS VALUES

select 
sum(case when order_id is null then 1 else 0 end) as null_order_id,
sum(case when review_score is null then 1 else 0 end) as null_review_score,
sum(case when review_comment_title is null then 1 else 0 end) as null_comment_title,
sum(case when review_comment_message is null then 1 else 0 end) as null_comment_message,
sum(case when review_creation_date is null then 1 else 0 end) as null_creation_date,
sum(case when review_answer_timestamp is null then 1 else 0 end) as null_answer_timestamp 
from fact_reviews;



/*
CSV rows: 99224
Loaded rows: 98408
Difference: 816 rows missing AND 1024 warnings
This means: some rows failed during loading

The issue is probably: duplicate primary keys
Because table definition was: PRIMARY KEY (review_id)
BUT:
in fact_reviews dataset review_id is NOT always unique

*/


-- VERIFY DUPLICATE review_id
SELECT
    review_id,
    COUNT(*) AS duplicate_count
FROM fact_reviews
GROUP BY review_id
HAVING COUNT(*) > 1
LIMIT 10;
/* duplicates exist
*/

/*
WHY MYSQL SKIPPED ROWS
Because: 
PRIMARY KEY (review_id) 
does NOT allow duplicates.

So MySQL: rejected conflicting rows
This is referential integrity enforcement
*/


/*
composite primary key
because:
review_id alone is insufficient.

Professional fix:
PRIMARY KEY (review_id, order_id)
*/

-- DROP EXISTING TABLE
DROP TABLE fact_reviews;


-- RECREATE TABLE CORRECTLY
CREATE TABLE fact_reviews (
    review_id VARCHAR(50),
    order_id VARCHAR(50),
    review_score INT,
    review_comment_title TEXT,
    review_comment_message TEXT,
    review_creation_date DATETIME,
    review_answer_timestamp DATETIME,
    PRIMARY KEY (review_id, order_id),
    FOREIGN KEY (order_id)
        REFERENCES fact_orders(order_id)
);


-- RELOAD DATA
LOAD DATA LOCAL INFILE '[YOUR_PROJECT_PATH]/data/cleaned/reviews_cleaned.csv'
INTO TABLE fact_reviews
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;
-- VALIDATE AGAIN
SELECT COUNT(*) FROM fact_reviews;

-- TEST RELATIONSHIP JOIN
SELECT
    o.order_id,
    c.customer_city,
    o.order_status
FROM fact_orders o
JOIN dim_customers c
    ON o.customer_id = c.customer_id
LIMIT 10;


-- VALIDATE REVENUE
select
round(sum(payment_value),2) as total_revenue
from fact_payments;