-- CREATE FIRST DIMENSION TABLE
-- dim_customers
CREATE TABLE dim_customers (
    customer_id VARCHAR(50) PRIMARY KEY,
    customer_unique_id VARCHAR(50),
    customer_zip_code_prefix INT,
    customer_city VARCHAR(100),
    customer_state VARCHAR(10)
);


-- CREATE dim_products
CREATE TABLE dim_products (
    product_id VARCHAR(50) PRIMARY KEY,
    product_category_name VARCHAR(100),
    product_name_lenght FLOAT,
    product_description_lenght FLOAT,
    product_photos_qty FLOAT,
    product_weight_g FLOAT,
    product_length_cm FLOAT,
    product_height_cm FLOAT,
    product_width_cm FLOAT
);


-- CREATE dim_sellers
CREATE TABLE dim_sellers (
    seller_id VARCHAR(50) PRIMARY KEY,    
    seller_zip_code_prefix INT,
    seller_city VARCHAR(100),
    seller_state VARCHAR(10)
);


-- CREATE dim_product_category
CREATE TABLE dim_product_category (
    product_category_name VARCHAR(100) PRIMARY KEY,
    product_category_name_english VARCHAR(100)
);



-- CREATE dim_customer_geo
CREATE TABLE dim_customer_geo (
    geolocation_zip_code_prefix INT PRIMARY KEY,
    geolocation_lat FLOAT,
    geolocation_lng FLOAT,    
    geolocation_city VARCHAR(100),    
    geolocation_state VARCHAR(10)
);



-- CREATE dim_seller_geo
CREATE TABLE dim_seller_geo (
    geolocation_zip_code_prefix INT PRIMARY KEY,
    geolocation_lat FLOAT,    
    geolocation_lng FLOAT,
    geolocation_city VARCHAR(100),
    geolocation_state VARCHAR(10)
);


