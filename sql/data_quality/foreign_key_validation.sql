-- =================================================
-- OLIST DATA WAREHOUSE
-- FOREIGN KEY VALIDATION - CONSOLIDATED
-- Database: olist_data_wh
-- =================================================

USE olist_data_wh;

SELECT
    relationship_name,
    total_records,
    orphan_records,
    CASE
        WHEN orphan_records = 0 THEN 'PASS'
        ELSE 'FAIL'
    END AS validation_status
FROM
(
    -- Dimension relationships

    SELECT
        'dim_customer -> dim_geography' AS relationship_name,
        COUNT(*) AS total_records,
        SUM(
            CASE WHEN dg.geography_key IS NULL
                 THEN 1 ELSE 0 END
        ) AS orphan_records
    FROM dim_customer dc
    LEFT JOIN dim_geography dg
        ON dc.geography_key = dg.geography_key
    WHERE dc.geography_key IS NOT NULL

    UNION ALL

    SELECT
        'dim_seller -> dim_geography',
        COUNT(*),
        SUM(CASE WHEN dg.geography_key IS NULL
                 THEN 1 ELSE 0 END)
    FROM dim_seller ds
    LEFT JOIN dim_geography dg
        ON ds.geography_key = dg.geography_key
    WHERE ds.geography_key IS NOT NULL

    UNION ALL

    -- Fact orders relationships

    SELECT
        'fact_orders -> dim_customer',
        COUNT(*),
        SUM(CASE WHEN dc.customer_key IS NULL
                 THEN 1 ELSE 0 END)
    FROM fact_orders fo
    LEFT JOIN dim_customer dc
        ON fo.customer_key = dc.customer_key

    UNION ALL

    SELECT
        'fact_orders -> dim_order_status',
        COUNT(*),
        SUM(CASE WHEN dos.order_status_key IS NULL
                 THEN 1 ELSE 0 END)
    FROM fact_orders fo
    LEFT JOIN dim_order_status dos
        ON fo.order_status_key = dos.order_status_key

    UNION ALL

    -- Fact order items relationships

    SELECT
        'fact_order_items -> dim_customer',
        COUNT(*),
        SUM(CASE WHEN dc.customer_key IS NULL
                 THEN 1 ELSE 0 END)
    FROM fact_order_items foi
    LEFT JOIN dim_customer dc
        ON foi.customer_key = dc.customer_key

    UNION ALL

    SELECT
        'fact_order_items -> dim_product',
        COUNT(*),
        SUM(CASE WHEN dp.product_key IS NULL
                 THEN 1 ELSE 0 END)
    FROM fact_order_items foi
    LEFT JOIN dim_product dp
        ON foi.product_key = dp.product_key

    UNION ALL

    SELECT
        'fact_order_items -> dim_seller',
        COUNT(*),
        SUM(CASE WHEN ds.seller_key IS NULL
                 THEN 1 ELSE 0 END)
    FROM fact_order_items foi
    LEFT JOIN dim_seller ds
        ON foi.seller_key = ds.seller_key

    UNION ALL

    -- Fact payments relationships

    SELECT
        'fact_payments -> dim_customer',
        COUNT(*),
        SUM(CASE WHEN dc.customer_key IS NULL
                 THEN 1 ELSE 0 END)
    FROM fact_payments fp
    LEFT JOIN dim_customer dc
        ON fp.customer_key = dc.customer_key

    UNION ALL

    SELECT
        'fact_payments -> dim_payment_method',
        COUNT(*),
        SUM(CASE WHEN dpm.payment_method_key IS NULL
                 THEN 1 ELSE 0 END)
    FROM fact_payments fp
    LEFT JOIN dim_payment_method dpm
        ON fp.payment_method_key = dpm.payment_method_key

    UNION ALL

    -- Fact reviews relationships

    SELECT
        'fact_reviews -> dim_customer',
        COUNT(*),
        SUM(CASE WHEN dc.customer_key IS NULL
                 THEN 1 ELSE 0 END)
    FROM fact_reviews fr
    LEFT JOIN dim_customer dc
        ON fr.customer_key = dc.customer_key

    UNION ALL

    -- Date dimension relationships

    SELECT
        'fact_orders -> dim_date (purchase)',
        COUNT(*),
        SUM(CASE WHEN dd.date_key IS NULL
                 THEN 1 ELSE 0 END)
    FROM fact_orders fo
    LEFT JOIN dim_date dd
        ON fo.purchase_date_key = dd.date_key
    WHERE fo.purchase_date_key IS NOT NULL

    UNION ALL

    SELECT
        'fact_orders -> dim_date (approved)',
        COUNT(*),
        SUM(CASE WHEN dd.date_key IS NULL
                 THEN 1 ELSE 0 END)
    FROM fact_orders fo
    LEFT JOIN dim_date dd
        ON fo.approved_date_key = dd.date_key
    WHERE fo.approved_date_key IS NOT NULL

    UNION ALL

    SELECT
        'fact_orders -> dim_date (carrier)',
        COUNT(*),
        SUM(CASE WHEN dd.date_key IS NULL
                 THEN 1 ELSE 0 END)
    FROM fact_orders fo
    LEFT JOIN dim_date dd
        ON fo.carrier_date_key = dd.date_key
    WHERE fo.carrier_date_key IS NOT NULL

    UNION ALL

    SELECT
        'fact_orders -> dim_date (delivered)',
        COUNT(*),
        SUM(CASE WHEN dd.date_key IS NULL
                 THEN 1 ELSE 0 END)
    FROM fact_orders fo
    LEFT JOIN dim_date dd
        ON fo.delivered_date_key = dd.date_key
    WHERE fo.delivered_date_key IS NOT NULL

    UNION ALL

    SELECT
        'fact_orders -> dim_date (estimated)',
        COUNT(*),
        SUM(CASE WHEN dd.date_key IS NULL
                 THEN 1 ELSE 0 END)
    FROM fact_orders fo
    LEFT JOIN dim_date dd
        ON fo.estimated_delivery_date_key = dd.date_key
    WHERE fo.estimated_delivery_date_key IS NOT NULL

    UNION ALL

    SELECT
        'fact_order_items -> dim_date (purchase)',
        COUNT(*),
        SUM(CASE WHEN dd.date_key IS NULL
                 THEN 1 ELSE 0 END)
    FROM fact_order_items foi
    LEFT JOIN dim_date dd
        ON foi.purchase_date_key = dd.date_key
    WHERE foi.purchase_date_key IS NOT NULL

    UNION ALL

    SELECT
        'fact_order_items -> dim_date (shipping limit)',
        COUNT(*),
        SUM(CASE WHEN dd.date_key IS NULL
                 THEN 1 ELSE 0 END)
    FROM fact_order_items foi
    LEFT JOIN dim_date dd
        ON foi.shipping_limit_date_key = dd.date_key
    WHERE foi.shipping_limit_date_key IS NOT NULL

    UNION ALL

    SELECT
        'fact_payments -> dim_date (purchase)',
        COUNT(*),
        SUM(CASE WHEN dd.date_key IS NULL
                 THEN 1 ELSE 0 END)
    FROM fact_payments fp
    LEFT JOIN dim_date dd
        ON fp.purchase_date_key = dd.date_key
    WHERE fp.purchase_date_key IS NOT NULL

    UNION ALL

    SELECT
        'fact_reviews -> dim_date (creation)',
        COUNT(*),
        SUM(CASE WHEN dd.date_key IS NULL
                 THEN 1 ELSE 0 END)
    FROM fact_reviews fr
    LEFT JOIN dim_date dd
        ON fr.review_creation_date_key = dd.date_key
    WHERE fr.review_creation_date_key IS NOT NULL

    UNION ALL

    SELECT
        'fact_reviews -> dim_date (answer)',
        COUNT(*),
        SUM(CASE WHEN dd.date_key IS NULL
                 THEN 1 ELSE 0 END)
    FROM fact_reviews fr
    LEFT JOIN dim_date dd
        ON fr.review_answer_date_key = dd.date_key
    WHERE fr.review_answer_date_key IS NOT NULL

) AS validation_results;

-- =================================================
-- END OF FOREIGN KEY VALIDATION
-- =================================================