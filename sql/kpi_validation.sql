-- VALIDATE TOTAL REVENUE
-- ============================================
-- KPI 1: TOTAL REVENUE
-- ============================================

SELECT
    ROUND(SUM(payment_value), 2) AS total_revenue
FROM fact_payments;







-- VALIDATE TOTAL ORDERS
-- ============================================
-- KPI 2: TOTAL ORDERS
-- ============================================

SELECT
    COUNT(order_id) AS total_orders
FROM fact_orders;




-- ============================================
-- KPI 3: UNIQUE CUSTOMERS
-- ============================================

SELECT
    COUNT(DISTINCT customer_unique_id)
        AS unique_customers
FROM dim_customers;




-- ============================================
-- KPI 4: PAYMENT CONVERSION INSIGHT
-- ============================================
SELECT
    COUNT(DISTINCT p.order_id)
        AS paid_orders,

    COUNT(DISTINCT o.order_id)
        AS total_orders,

    ROUND(
        COUNT(DISTINCT p.order_id)
        * 100.0
        /
        COUNT(DISTINCT o.order_id),
        2
    ) AS payment_conversion_rate
FROM fact_orders o
LEFT JOIN fact_payments p
    ON o.order_id = p.order_id;





-- ============================================
-- KPI 5: AVERAGE ORDER VALUE
-- Average Revenue Per Paid Order
-- ============================================

SELECT
    ROUND(
        SUM(payment_value)
        /
        COUNT(DISTINCT order_id),
        2
    ) AS average_order_value
FROM fact_payments;


-- ============================================
-- KPI 6: AVERAGE ORDER VALUE
-- Average Revenue Per Created Order
-- ============================================

select 
round(sum(p.payment_value)/count(distinct o.order_id),2) as avg_rev_per_order_created
from fact_orders o
left join fact_payments p
on o.order_id = p.order_id



-- ============================================
-- KPI 7: AVERAGE REVIEW SCORE
-- ============================================

SELECT
    ROUND(AVG(review_score), 2)
        AS avg_review_score
FROM fact_reviews;



-- ============================================
-- KPI 8: DELIVERED ORDERS
-- ============================================

SELECT
    COUNT(order_id) AS delivered_orders
FROM fact_orders
WHERE order_status = 'delivered';


-- ============================================
-- KPI 9: CANCELED ORDERS
-- ============================================

SELECT
    COUNT(order_id) AS canceled_orders
FROM fact_orders
WHERE order_status = 'canceled';




-- ============================================
-- KPI 10: AVG DELIVERY DAYS
-- ============================================

SELECT
    ROUND(
        AVG(
            DATEDIFF(
                order_delivered_customer_date,
                order_purchase_timestamp
            )
        ),
        2
    ) AS avg_delivery_days
FROM fact_orders
WHERE order_delivered_customer_date IS NOT NULL;




-- ============================================
-- KPI 11: CANCELLATION RATE
-- ============================================

select
count(distinct order_id)*100 /
(select count(order_id) from fact_orders) as cancellation_rate

from fact_orders
where order_status = "canceled"


-- ============================================
-- KPI 12: ON TIME DELIVERY RATE
-- ============================================

select
count(order_id)*100/
(select count(distinct order_id) from fact_orders
where order_delivered_customer_date is not null)
from fact_orders
where order_delivered_customer_date < order_estimated_delivery_date



-- ============================================
-- KPI 13: ORDER STATUS ANALYSIS RATE
-- ============================================

select
order_status,
round(count(distinct order_id)*100/(
select count(order_id) from fact_orders),2) as total_orders_%
from fact_orders
group by order_status



-- ============================================
-- ADVANCED BUSINESS INSIGHT VALIDATION
-- ============================================

-- ============================================
-- TOP REVENUE STATES
-- ============================================

SELECT
    c.customer_state,

    ROUND(
        SUM(p.payment_value),
        2
    ) AS total_revenue

FROM fact_payments p

JOIN fact_orders o
    ON p.order_id = o.order_id

JOIN dim_customers c
    ON o.customer_id = c.customer_id

GROUP BY c.customer_state

ORDER BY total_revenue DESC;





-- ============================================
-- TOP PRODUCT CATEGORIES
-- ============================================

SELECT
    pc.product_category_name_english,

    ROUND(
        SUM(oi.price),
        2
    ) AS total_sales

FROM fact_order_items oi

JOIN dim_products pr
    ON oi.product_id = pr.product_id


join dim_product_category pc
    on pr.product_category_name = pc.product_category_name

GROUP BY pr.product_category_name

ORDER BY total_sales DESC
LIMIT 10;



-- ============================================
-- CUSTOMER PURCHASE FREQUENCY
-- ============================================

SELECT

    customer_type,

    COUNT(*) AS customer_count

FROM (

    SELECT

        c.customer_unique_id,

        CASE
            WHEN COUNT(o.order_id) = 1
                THEN 'One-Time'

            ELSE 'Repeat'
        END AS customer_type

    FROM dim_customers c

    JOIN fact_orders o
        ON c.customer_id = o.customer_id

    GROUP BY c.customer_unique_id

) customer_segments

GROUP BY customer_type;




-- ============================================
-- DELIVERY DELAY ANALYSIS
-- ============================================

SELECT

    COUNT(*) AS delayed_orders

FROM fact_orders

WHERE order_delivered_customer_date
>
order_estimated_delivery_date;




-- ============================================
-- AVG DELIVERY DAYS BY STATE
-- ============================================

SELECT

    c.customer_state,

    ROUND(
        AVG(
            DATEDIFF(
                o.order_delivered_customer_date,
                o.order_purchase_timestamp
            )
        ),
        2
    ) AS avg_delivery_days

FROM fact_orders o

JOIN dim_customers c
    ON o.customer_id = c.customer_id

WHERE o.order_delivered_customer_date IS NOT NULL

GROUP BY c.customer_state

ORDER BY avg_delivery_days DESC;



-- ============================================
-- REVIEW SCORE DISTRIBUTION
-- ============================================

SELECT

    review_score,

    COUNT(*) AS total_reviews

FROM fact_reviews

GROUP BY review_score

ORDER BY review_score;


-- ============================================
-- TOP HIGH-VALUE CUSTOMERS
-- ============================================

SELECT

    c.customer_unique_id,

    ROUND(
        SUM(p.payment_value),
        2
    ) AS lifetime_value

FROM fact_payments p

JOIN fact_orders o
    ON p.order_id = o.order_id

JOIN dim_customers c
    ON o.customer_id = c.customer_id

GROUP BY c.customer_unique_id

ORDER BY lifetime_value DESC
LIMIT 10;





-- ============================================
-- REPEAT CUSTOMER RATE
-- ============================================
select
round(
count(distinct t.customer_unique_id) * 100
/ 
(select count(distinct order_id) from fact_orders ),2) as repeate_customer_rate
from
(
select
	c.customer_unique_id
from dim_customers c
join fact_orders o 
	on c.customer_id = o.customer_id
group by c.customer_unique_id
having count(o.order_id)>1
) t;




-- ============================================
-- ORDER STATUS DISTRIBUTION
-- ============================================
select
t.order_status,
round((t.total_orders) * 100 /(select count(distinct order_id) from fact_orders),2) as total_orders
from 
(
select
o.order_status as order_status,
count(distinct order_id) as total_orders
from fact_orders o
group by o.order_status
order by total_orders desc
)t



-- ============================================
-- MONTHLY REVENUE TREND
-- ============================================

select
year(o.order_purchase_timestamp) as order_year,
month(o.order_purchase_timestamp) as order_month,
round(sum(p.payment_value),2) as total_revenue
from fact_orders o
join fact_payments p
on o.order_id = p.order_id
group by year(order_purchase_timestamp) , month(order_purchase_timestamp)
order by order_year, order_month 



-- ============================================
-- Customer LIFETIME VALUE
-- ============================================

select 
round((
(select
sum(payment_value)
from fact_payments)
/
(select
count(distinct customer_unique_id)
from dim_customers)
),2) as customer_lifetime_value



-- ============================================
-- DELIVERY DELAY STATE
-- ============================================

select
c.customer_state,
round(avg(datediff(order_delivered_customer_date, order_purchase_timestamp)),2) as avg_delivery_days
from fact_orders o
join dim_customers c
on o.customer_id = c.customer_id
group by customer_state




-- ============================================
-- REVIEWS DISTRIBUTION (POSITIVE, NEUTRAL ,NEGATIVE)
-- ============================================
select
case 
	when review_score >=4 then "Positive"
    when review_score = 3 then  "Neutral"
    else "Negative"
end as review_category,
round(count(*)*100/(select count(*) from fact_reviews),2) as total_reviews
from fact_reviews
group by review_category