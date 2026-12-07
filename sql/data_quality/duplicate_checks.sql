-- =================================================
-- OLIST DATA WAREHOUSE
-- DUPLICATE RECORD VALIDATION
-- Database: olist_data_wh
-- =================================================

USE olist_data_wh;

SELECT
    table_name,
    duplicate_groups,
    duplicate_records,
    CASE
        WHEN duplicate_groups = 0 THEN 'PASS'
        ELSE 'FAIL'
    END AS validation_status
FROM
(
    -- DIMENSION TABLES

    SELECT
        'dim_geography' AS table_name,
        COUNT(*) AS duplicate_groups,
        COALESCE(SUM(duplicate_count - 1), 0) AS duplicate_records
    FROM (
        SELECT zip_code_prefix, COUNT(*) AS duplicate_count
        FROM dim_geography
        GROUP BY zip_code_prefix
        HAVING COUNT(*) > 1
    ) d

    UNION ALL

    SELECT
        'dim_customer',
        COUNT(*),
        COALESCE(SUM(duplicate_count - 1), 0)
    FROM (
        SELECT customer_id, COUNT(*) AS duplicate_count
        FROM dim_customer
        GROUP BY customer_id
        HAVING COUNT(*) > 1
    ) d

    UNION ALL

    SELECT
        'dim_seller',
        COUNT(*),
        COALESCE(SUM(duplicate_count - 1), 0)
    FROM (
        SELECT seller_id, COUNT(*) AS duplicate_count
        FROM dim_seller
        GROUP BY seller_id
        HAVING COUNT(*) > 1
    ) d

    UNION ALL

    SELECT
        'dim_product',
        COUNT(*),
        COALESCE(SUM(duplicate_count - 1), 0)
    FROM (
        SELECT product_id, COUNT(*) AS duplicate_count
        FROM dim_product
        GROUP BY product_id
        HAVING COUNT(*) > 1
    ) d

    UNION ALL

    SELECT
        'dim_date',
        COUNT(*),
        COALESCE(SUM(duplicate_count - 1), 0)
    FROM (
        SELECT full_date, COUNT(*) AS duplicate_count
        FROM dim_date
        GROUP BY full_date
        HAVING COUNT(*) > 1
    ) d

    UNION ALL

    SELECT
        'dim_order_status',
        COUNT(*),
        COALESCE(SUM(duplicate_count - 1), 0)
    FROM (
        SELECT order_status, COUNT(*) AS duplicate_count
        FROM dim_order_status
        GROUP BY order_status
        HAVING COUNT(*) > 1
    ) d

    UNION ALL

    SELECT
        'dim_payment_method',
        COUNT(*),
        COALESCE(SUM(duplicate_count - 1), 0)
    FROM (
        SELECT payment_type, COUNT(*) AS duplicate_count
        FROM dim_payment_method
        GROUP BY payment_type
        HAVING COUNT(*) > 1
    ) d

    UNION ALL

    -- FACT TABLES

    SELECT
        'fact_orders',
        COUNT(*),
        COALESCE(SUM(duplicate_count - 1), 0)
    FROM (
        SELECT order_id, COUNT(*) AS duplicate_count
        FROM fact_orders
        GROUP BY order_id
        HAVING COUNT(*) > 1
    ) d

    UNION ALL

    SELECT
        'fact_order_items',
        COUNT(*),
        COALESCE(SUM(duplicate_count - 1), 0)
    FROM (
        SELECT order_id, order_item_id,
               COUNT(*) AS duplicate_count
        FROM fact_order_items
        GROUP BY order_id, order_item_id
        HAVING COUNT(*) > 1
    ) d

    UNION ALL

    SELECT
        'fact_payments',
        COUNT(*),
        COALESCE(SUM(duplicate_count - 1), 0)
    FROM (
        SELECT order_id, payment_sequential,
               COUNT(*) AS duplicate_count
        FROM fact_payments
        GROUP BY order_id, payment_sequential
        HAVING COUNT(*) > 1
    ) d

    UNION ALL

    SELECT
        'fact_reviews',
        COUNT(*),
        COALESCE(SUM(duplicate_count - 1), 0)
    FROM (
        SELECT review_id, order_id,
               COUNT(*) AS duplicate_count
        FROM fact_reviews
        GROUP BY review_id, order_id
        HAVING COUNT(*) > 1
    ) d

) AS duplicate_validation;

-- =================================================
-- END OF DUPLICATE VALIDATION
-- =================================================