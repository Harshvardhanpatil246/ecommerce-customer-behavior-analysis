-- Load Cleaned Data


-- before run
-- Enables: CSV bulk loading
SET GLOBAL local_infile = 1;



-- VERIFY local_infile ENABLED
SHOW VARIABLES LIKE 'local_infile';


-- LOAD dim_customers
LOAD DATA LOCAL INFILE '[YOUR_PROJECT_PATH]/data/cleaned/customers_cleaned.csv'
INTO TABLE dim_customers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- VERIFY DATA LOADED
select count(*) from dim_customers;



-- LOAD dim_products
LOAD DATA LOCAL INFILE '[YOUR_PROJECT_PATH]/data/cleaned/products_cleaned.csv'
INTO TABLE dim_products
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- VERIFY DATA LOADED
select count(*) from dim_products;


-- LOAD dim_sellers
LOAD DATA LOCAL INFILE '[YOUR_PROJECT_PATH]/data/cleaned/sellers_cleaned.csv'
INTO TABLE dim_sellers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
-- VERIFY DATA LOADED
select count(*) from dim_sellers;


-- LOAD dim_product_category
LOAD DATA LOCAL INFILE '[YOUR_PROJECT_PATH]/data/raw/product_category_name_translation.csv'
INTO TABLE dim_product_category
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
-- VERIFY DATA LOADED
select count(*) from dim_product_category;



-- LOAD dim_customer_geo
LOAD DATA LOCAL INFILE '[YOUR_PROJECT_PATH]/data/cleaned/dim_customer_geo.csv'
INTO TABLE dim_customer_geo
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
-- VERIFY DATA LOADED
select count(*) from dim_customer_geo;


-- LOAD dim_seller_geo
LOAD DATA LOCAL INFILE '[YOUR_PROJECT_PATH]/data/cleaned/dim_seller_geo.csv'
INTO TABLE dim_seller_geo
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
-- VERIFY DATA LOADED
select count(*) from dim_seller_geo;



-- VERIFY DIMENSIONS LOADED
SHOW TABLES;

select * from dim_customers limit 5;
SELECT * FROM dim_products LIMIT 5;
SELECT * FROM dim_customer_geo LIMIT 5;
SELECT * FROM dim_seller_geo LIMIT 5;
SELECT * FROM dim_product_category LIMIT 5;
SELECT * FROM dim_sellers LIMIT 5;


-- CHECK FOR NULL ISSUES
select 
	sum(case when product_id is null then 1 else 0 end) as null_product_id,
    sum(case when product_name_lenght is null then 1 else 0 end) as null_name_length,
    sum(case when product_description_lenght is null then 1 else 0 end) as null_description_length,
    sum(case when product_photos_qty is null then 1 else 0 end) as null_photos_qty,
    sum(case when product_weight_g is null then 1 else 0 end) as null_weight_g,
    sum(case when product_length_cm is null then 1 else 0 end) as null_length_cm,
	sum(case when product_height_cm is null then 1 else 0 end) as null_height_cm,
	sum(case when product_width_cm is null then 1 else 0 end) as null_width_cm
from dim_products;

