
CREATE DATABASE IF NOT EXISTS olist_data_wh;

USE olist_data_wh;


-- 1. Geography Dimension
-- Grain: One row per ZIP code prefix

CREATE TABLE dim_geography (
    geography_key INT AUTO_INCREMENT PRIMARY KEY,
    zip_code_prefix INT NOT NULL UNIQUE,
    city VARCHAR(100),
    state VARCHAR(10),
    latitude DECIMAL(10,7),
    longitude DECIMAL(10,7)
);


-- 2. Customer Dimension

CREATE TABLE dim_customer (
    customer_key INT AUTO_INCREMENT PRIMARY KEY,
    customer_id VARCHAR(50) NOT NULL UNIQUE,
    customer_unique_id VARCHAR(50),
    geography_key INT,

    CONSTRAINT fk_customer_geography
        FOREIGN KEY (geography_key)
        REFERENCES dim_geography(geography_key)
);


-- 3. Seller Dimension

CREATE TABLE dim_seller (
    seller_key INT AUTO_INCREMENT PRIMARY KEY,
    seller_id VARCHAR(50) NOT NULL UNIQUE,
    geography_key INT,

    CONSTRAINT fk_seller_geography
        FOREIGN KEY (geography_key)
        REFERENCES dim_geography(geography_key)
);


-- 4. Product Dimension

CREATE TABLE dim_product (
    product_key INT AUTO_INCREMENT PRIMARY KEY,
    product_id VARCHAR(50) NOT NULL UNIQUE,
    product_category_name VARCHAR(100),
    product_category_name_english VARCHAR(100),
    product_name_length INT,
    product_description_length INT,
    product_photos_qty INT,
    product_weight_g INT,
    product_length_cm INT,
    product_height_cm INT,
    product_width_cm INT
);


-- 5. Date Dimension

CREATE TABLE dim_date (
    date_key INT PRIMARY KEY,
    full_date DATE NOT NULL UNIQUE,
    day INT,
    day_name VARCHAR(15),
    month INT,
    month_name VARCHAR(15),
    quarter INT,
    year INT,
    week_of_year INT,
    is_weekend BOOLEAN
);


-- 6. Order Status Dimension

CREATE TABLE dim_order_status (
    order_status_key INT AUTO_INCREMENT PRIMARY KEY,
    order_status VARCHAR(30) NOT NULL UNIQUE
);


-- 7. Payment Method Dimension

CREATE TABLE dim_payment_method (
    payment_method_key INT AUTO_INCREMENT PRIMARY KEY,
    payment_type VARCHAR(30) NOT NULL UNIQUE
);
