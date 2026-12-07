

USE olist_data_wh;


-- 1. Fact Orders
-- Grain: One row per order

CREATE TABLE fact_orders (
    order_fact_key BIGINT AUTO_INCREMENT PRIMARY KEY,
    order_id VARCHAR(50) NOT NULL UNIQUE,

    customer_key INT NOT NULL,
    order_status_key INT NOT NULL,

    purchase_date_key INT,
    approved_date_key INT,
    carrier_date_key INT,
    delivered_date_key INT,
    estimated_delivery_date_key INT,

    delivery_days INT,
    approval_hours DECIMAL(10,2),
    late_delivery_flag TINYINT DEFAULT 0,

    FOREIGN KEY (customer_key)
        REFERENCES dim_customer(customer_key),

    FOREIGN KEY (order_status_key)
        REFERENCES dim_order_status(order_status_key),

    FOREIGN KEY (purchase_date_key)
        REFERENCES dim_date(date_key),

    FOREIGN KEY (approved_date_key)
        REFERENCES dim_date(date_key),

    FOREIGN KEY (carrier_date_key)
        REFERENCES dim_date(date_key),

    FOREIGN KEY (delivered_date_key)
        REFERENCES dim_date(date_key),

    FOREIGN KEY (estimated_delivery_date_key)
        REFERENCES dim_date(date_key)
);


-- 2. Fact Order Items
-- Grain: One row per order item

CREATE TABLE fact_order_items (
    order_item_fact_key BIGINT AUTO_INCREMENT PRIMARY KEY,

    order_id VARCHAR(50) NOT NULL,
    order_item_id INT NOT NULL,

    customer_key INT NOT NULL,
    product_key INT NOT NULL,
    seller_key INT NOT NULL,

    purchase_date_key INT,
    shipping_limit_date_key INT,

    item_quantity INT DEFAULT 1,
    item_price DECIMAL(10,2),
    freight_value DECIMAL(10,2),
    total_item_amount DECIMAL(10,2),

    UNIQUE KEY uq_order_item (order_id, order_item_id),

    FOREIGN KEY (customer_key)
        REFERENCES dim_customer(customer_key),

    FOREIGN KEY (product_key)
        REFERENCES dim_product(product_key),

    FOREIGN KEY (seller_key)
        REFERENCES dim_seller(seller_key),

    FOREIGN KEY (purchase_date_key)
        REFERENCES dim_date(date_key),

    FOREIGN KEY (shipping_limit_date_key)
        REFERENCES dim_date(date_key)
);


-- 3. Fact Payments
-- Grain: One row per payment record

CREATE TABLE fact_payments (
    payment_fact_key BIGINT AUTO_INCREMENT PRIMARY KEY,

    order_id VARCHAR(50) NOT NULL,
    payment_sequential INT NOT NULL,

    customer_key INT NOT NULL,
    payment_method_key INT NOT NULL,
    purchase_date_key INT,

    payment_installments INT,
    payment_value DECIMAL(10,2),

    UNIQUE KEY uq_order_payment
        (order_id, payment_sequential),

    FOREIGN KEY (customer_key)
        REFERENCES dim_customer(customer_key),

    FOREIGN KEY (payment_method_key)
        REFERENCES dim_payment_method(payment_method_key),

    FOREIGN KEY (purchase_date_key)
        REFERENCES dim_date(date_key)
);


-- 4. Fact Reviews
-- Grain: One row per review

CREATE TABLE fact_reviews (
    review_fact_key BIGINT AUTO_INCREMENT PRIMARY KEY,

    review_id VARCHAR(50) NOT NULL,
    order_id VARCHAR(50) NOT NULL,

    customer_key INT NOT NULL,

    review_creation_date_key INT,
    review_answer_date_key INT,

    review_score INT,
    response_days INT,

    review_comment_title TEXT,
    review_comment_message TEXT,

    UNIQUE KEY uq_review_order (review_id, order_id),

    FOREIGN KEY (customer_key)
        REFERENCES dim_customer(customer_key),

    FOREIGN KEY (review_creation_date_key)
        REFERENCES dim_date(date_key),

    FOREIGN KEY (review_answer_date_key)
        REFERENCES dim_date(date_key)
);
