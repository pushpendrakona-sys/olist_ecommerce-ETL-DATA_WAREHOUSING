-- ================================================
-- OLIST DATA WAREHOUSE
-- ROW COUNT VALIDATION
-- Database: olist_data_wh
-- ================================================

USE olist_data_wh;

-- 1. Dimension table row counts

SELECT 'dim_geography' AS table_name, COUNT(*) AS total_rows
FROM dim_geography

UNION ALL

SELECT 'dim_customer', COUNT(*) FROM dim_customer

UNION ALL

SELECT 'dim_seller', COUNT(*) FROM dim_seller

UNION ALL

SELECT 'dim_product', COUNT(*) FROM dim_product

UNION ALL

SELECT 'dim_date', COUNT(*) FROM dim_date

UNION ALL

SELECT 'dim_order_status', COUNT(*) FROM dim_order_status

UNION ALL

SELECT 'dim_payment_method', COUNT(*) FROM dim_payment_method;


-- 2. Fact table row counts

SELECT 'fact_orders' AS table_name, COUNT(*) AS total_rows
FROM fact_orders

UNION ALL

SELECT 'fact_order_items', COUNT(*) FROM fact_order_items

UNION ALL

SELECT 'fact_payments', COUNT(*) FROM fact_payments

UNION ALL

SELECT 'fact_reviews', COUNT(*) FROM fact_reviews;

-- ================================================
-- END OF ROW COUNT VALIDATION
-- ================================================