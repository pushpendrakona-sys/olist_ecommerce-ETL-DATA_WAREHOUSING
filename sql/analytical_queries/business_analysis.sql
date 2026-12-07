-- =====================================================
-- OLIST E-COMMERCE DATA WAREHOUSE
-- BUSINESS ANALYSIS QUERIES
-- Database: olist_data_wh
-- =====================================================

USE olist_data_wh;


-- 1. Total number of orders
SELECT
    COUNT(*) AS total_orders
FROM fact_orders;


-- 2. Order distribution by status
SELECT
    dos.order_status,
    COUNT(*) AS total_orders
FROM fact_orders fo
JOIN dim_order_status dos
    ON fo.order_status_key = dos.order_status_key
GROUP BY dos.order_status
ORDER BY total_orders DESC;


-- 3. Monthly sales revenue
SELECT
    dd.year,
    dd.month,
    dd.month_name,
    ROUND(SUM(foi.total_item_amount), 2) AS monthly_revenue
FROM fact_order_items foi
JOIN dim_date dd
    ON foi.purchase_date_key = dd.date_key
GROUP BY
    dd.year,
    dd.month,
    dd.month_name
ORDER BY dd.year, dd.month;


-- 4. Top 10 product categories by revenue
SELECT
    dp.product_category_name_english AS product_category,
    ROUND(SUM(foi.total_item_amount), 2) AS total_revenue
FROM fact_order_items foi
JOIN dim_product dp
    ON foi.product_key = dp.product_key
GROUP BY dp.product_category_name_english
ORDER BY total_revenue DESC
LIMIT 10;


-- 5. Top 10 sellers by revenue
SELECT
    ds.seller_id,
    ROUND(SUM(foi.total_item_amount), 2) AS total_revenue
FROM fact_order_items foi
JOIN dim_seller ds
    ON foi.seller_key = ds.seller_key
GROUP BY ds.seller_id
ORDER BY total_revenue DESC
LIMIT 10;


-- 6. Revenue by customer state
SELECT
    dg.state,
    ROUND(SUM(foi.total_item_amount), 2) AS total_revenue
FROM fact_order_items foi
JOIN dim_customer dc
    ON foi.customer_key = dc.customer_key
JOIN dim_geography dg
    ON dc.geography_key = dg.geography_key
GROUP BY dg.state
ORDER BY total_revenue DESC;


-- 7. Payment method distribution
SELECT
    dpm.payment_type,
    COUNT(*) AS payment_records,
    ROUND(SUM(fp.payment_value), 2) AS total_payment_value
FROM fact_payments fp
JOIN dim_payment_method dpm
    ON fp.payment_method_key = dpm.payment_method_key
GROUP BY dpm.payment_type
ORDER BY total_payment_value DESC;


-- 8. Delivery performance
SELECT
    CASE
        WHEN late_delivery_flag = 1 THEN 'Late'
        ELSE 'On Time / Not Flagged'
    END AS delivery_status,
    COUNT(*) AS total_orders
FROM fact_orders
GROUP BY late_delivery_flag;


-- 9. Average customer review score
SELECT
    ROUND(AVG(review_score), 2) AS average_review_score,
    COUNT(*) AS total_reviews
FROM fact_reviews;


-- 10. Review score distribution
SELECT
    review_score,
    COUNT(*) AS total_reviews
FROM fact_reviews
GROUP BY review_score
ORDER BY review_score;


-- 11. Top 10 customers by item revenue
SELECT
    dc.customer_unique_id,
    ROUND(SUM(foi.total_item_amount), 2) AS total_spending
FROM fact_order_items foi
JOIN dim_customer dc
    ON foi.customer_key = dc.customer_key
GROUP BY dc.customer_unique_id
ORDER BY total_spending DESC
LIMIT 10;


-- 12. Average delivery duration
SELECT
    ROUND(AVG(delivery_days), 2) AS average_delivery_days
FROM fact_orders
WHERE delivery_days IS NOT NULL;


-- =====================================================
-- END OF BUSINESS ANALYSIS QUERIES
-- =====================================================
