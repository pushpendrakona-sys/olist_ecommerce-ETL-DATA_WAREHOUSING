-- ================================================
-- OLIST DATA WAREHOUSE
-- NULL VALUE VALIDATION
-- Database: olist_data_wh
-- ================================================

USE olist_data_wh;


-- 1. Dimension table NULL checks

SELECT
    'dim_geography' AS table_name,
    SUM(geography_key IS NULL) AS null_primary_keys,
    SUM(zip_code_prefix IS NULL) AS null_zip_codes,
    SUM(city IS NULL) AS null_cities,
    SUM(state IS NULL) AS null_states
FROM dim_geography;


SELECT
    'dim_customer' AS table_name,
    SUM(customer_key IS NULL) AS null_primary_keys,
    SUM(customer_id IS NULL) AS null_customer_ids,
    SUM(geography_key IS NULL) AS null_geography_keys
FROM dim_customer;


SELECT
    'dim_seller' AS table_name,
    SUM(seller_key IS NULL) AS null_primary_keys,
    SUM(seller_id IS NULL) AS null_seller_ids,
    SUM(geography_key IS NULL) AS null_geography_keys
FROM dim_seller;


SELECT
    'dim_product' AS table_name,
    SUM(product_key IS NULL) AS null_primary_keys,
    SUM(product_id IS NULL) AS null_product_ids,
    SUM(product_category_name IS NULL) AS null_categories
FROM dim_product;


SELECT
    'dim_date' AS table_name,
    SUM(date_key IS NULL) AS null_date_keys,
    SUM(full_date IS NULL) AS null_full_dates
FROM dim_date;


SELECT
    'dim_order_status' AS table_name,
    SUM(order_status_key IS NULL) AS null_primary_keys,
    SUM(order_status IS NULL) AS null_statuses
FROM dim_order_status;


SELECT
    'dim_payment_method' AS table_name,
    SUM(payment_method_key IS NULL) AS null_primary_keys,
    SUM(payment_type IS NULL) AS null_payment_types
FROM dim_payment_method;


-- 2. Fact table NULL checks

SELECT
    'fact_orders' AS table_name,
    SUM(order_id IS NULL) AS null_order_ids,
    SUM(customer_key IS NULL) AS null_customer_keys,
    SUM(order_status_key IS NULL) AS null_status_keys
FROM fact_orders;


SELECT
    'fact_order_items' AS table_name,
    SUM(order_id IS NULL) AS null_order_ids,
    SUM(order_item_id IS NULL) AS null_item_ids,
    SUM(customer_key IS NULL) AS null_customer_keys,
    SUM(product_key IS NULL) AS null_product_keys,
    SUM(seller_key IS NULL) AS null_seller_keys
FROM fact_order_items;


SELECT
    'fact_payments' AS table_name,
    SUM(order_id IS NULL) AS null_order_ids,
    SUM(payment_sequential IS NULL) AS null_payment_sequences,
    SUM(customer_key IS NULL) AS null_customer_keys,
    SUM(payment_method_key IS NULL) AS null_payment_method_keys
FROM fact_payments;


SELECT
    'fact_reviews' AS table_name,
    SUM(review_id IS NULL) AS null_review_ids,
    SUM(order_id IS NULL) AS null_order_ids,
    SUM(customer_key IS NULL) AS null_customer_keys,
    SUM(review_score IS NULL) AS null_review_scores
FROM fact_reviews;


-- ================================================
-- END OF NULL VALUE VALIDATION
-- ================================================