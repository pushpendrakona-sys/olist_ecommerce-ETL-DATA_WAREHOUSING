# Olist Data Warehouse — Data Dictionary

## 1. Overview

The Olist Data Warehouse uses a dimensional model consisting of:

- **7 Dimension Tables:** Store descriptive information about customers, sellers, products, geography, dates, order statuses and payment methods.
- **4 Fact Tables:** Store measurable business events related to orders, order items, payments and reviews.

Database: `olist_data_wh`

---

## 2. Dimension Tables

### 2.1 dim_geography

**Grain:** One row per ZIP code prefix.

Stores geographical information associated with customers and sellers.

| Column | Data Type | Description | Key |
|---|---|---|---|
| geography_key | INT AUTO_INCREMENT | Unique warehouse geography identifier | PK |
| zip_code_prefix | INT | ZIP code prefix | UNIQUE |
| city | VARCHAR(100) | City name | |
| state | VARCHAR(10) | State abbreviation | |
| latitude | DECIMAL(10,7) | Geographic latitude | |
| longitude | DECIMAL(10,7) | Geographic longitude | |

### 2.2 dim_customer

Stores customer identification and geographical information.

| Column | Data Type | Description | Key |
|---|---|---|---|
| customer_key | INT AUTO_INCREMENT | Unique warehouse customer identifier | PK |
| customer_id | VARCHAR(50) | Customer identifier from source data | UNIQUE |
| customer_unique_id | VARCHAR(50) | Unique customer identifier | |
| geography_key | INT | Reference to customer geography | FK |

### 2.3 dim_seller

Stores seller identification and geographical information.

| Column | Data Type | Description | Key |
|---|---|---|---|
| seller_key | INT AUTO_INCREMENT | Unique warehouse seller identifier | PK |
| seller_id | VARCHAR(50) | Seller identifier from source data | UNIQUE |
| geography_key | INT | Reference to seller geography | FK |

### 2.4 dim_product

Stores product descriptions, categories and physical attributes.

| Column | Data Type | Description | Key |
|---|---|---|---|
| product_key | INT AUTO_INCREMENT | Unique warehouse product identifier | PK |
| product_id | VARCHAR(50) | Product identifier from source data | UNIQUE |
| product_category_name | VARCHAR(100) | Original product category | |
| product_category_name_english | VARCHAR(100) | English product category | |
| product_name_length | INT | Product name character length | |
| product_description_length | INT | Product description character length | |
| product_photos_qty | INT | Number of product photos | |
| product_weight_g | INT | Product weight in grams | |
| product_length_cm | INT | Product length in centimeters | |
| product_height_cm | INT | Product height in centimeters | |
| product_width_cm | INT | Product width in centimeters | |

### 2.5 dim_date

Stores calendar attributes for analysing business events over time.

| Column | Data Type | Description | Key |
|---|---|---|---|
| date_key | INT | Date identifier used by fact tables | PK |
| full_date | DATE | Actual calendar date | UNIQUE |
| day | INT | Day of month | |
| day_name | VARCHAR(15) | Name of the day | |
| month | INT | Month number | |
| month_name | VARCHAR(15) | Month name | |
| quarter | INT | Calendar quarter | |
| year | INT | Calendar year | |
| week_of_year | INT | Week number of the year | |
| is_weekend | BOOLEAN | Indicates whether the date is a weekend | |

### 2.6 dim_order_status

Stores distinct order statuses.

| Column | Data Type | Description | Key |
|---|---|---|---|
| order_status_key | INT AUTO_INCREMENT | Unique warehouse status identifier | PK |
| order_status | VARCHAR(30) | Order status description | UNIQUE |

### 2.7 dim_payment_method

Stores distinct payment methods.

| Column | Data Type | Description | Key |
|---|---|---|---|
| payment_method_key | INT AUTO_INCREMENT | Unique warehouse payment method identifier | PK |
| payment_type | VARCHAR(30) | Payment method type | UNIQUE |

---

## 3. Fact Tables

### 3.1 fact_orders

**Grain:** One row per order.

Stores order-level information and delivery performance metrics.

| Column | Data Type | Description | Key |
|---|---|---|---|
| order_fact_key | BIGINT AUTO_INCREMENT | Unique warehouse order fact identifier | PK |
| order_id | VARCHAR(50) | Source order identifier | UNIQUE |
| customer_key | INT | Customer dimension reference | FK |
| order_status_key | INT | Order status dimension reference | FK |
| purchase_date_key | INT | Purchase date reference | FK |
| approved_date_key | INT | Approval date reference | FK |
| carrier_date_key | INT | Carrier handover date reference | FK |
| delivered_date_key | INT | Customer delivery date reference | FK |
| estimated_delivery_date_key | INT | Estimated delivery date reference | FK |
| delivery_days | INT | Delivery duration in days | |
| approval_hours | DECIMAL(10,2) | Approval duration in hours | |
| late_delivery_flag | TINYINT | Indicates late delivery (default 0) | |

### 3.2 fact_order_items

**Grain:** One row per order item.

Stores product-level sales and freight information for each order item.

| Column | Data Type | Description | Key |
|---|---|---|---|
| order_item_fact_key | BIGINT AUTO_INCREMENT | Unique order item fact identifier | PK |
| order_id | VARCHAR(50) | Source order identifier | |
| order_item_id | INT | Item sequence within an order | |
| customer_key | INT | Customer dimension reference | FK |
| product_key | INT | Product dimension reference | FK |
| seller_key | INT | Seller dimension reference | FK |
| purchase_date_key | INT | Purchase date reference | FK |
| shipping_limit_date_key | INT | Shipping limit date reference | FK |
| item_quantity | INT | Quantity of items (default 1) | |
| item_price | DECIMAL(10,2) | Item price | |
| freight_value | DECIMAL(10,2) | Freight charge | |
| total_item_amount | DECIMAL(10,2) | Total item amount | |

**Unique constraint:** `(order_id, order_item_id)`

### 3.3 fact_payments

**Grain:** One row per payment record.

Stores payment amounts, payment methods and installment information.

| Column | Data Type | Description | Key |
|---|---|---|---|
| payment_fact_key | BIGINT AUTO_INCREMENT | Unique payment fact identifier | PK |
| order_id | VARCHAR(50) | Source order identifier | |
| payment_sequential | INT | Payment sequence within an order | |
| customer_key | INT | Customer dimension reference | FK |
| payment_method_key | INT | Payment method dimension reference | FK |
| purchase_date_key | INT | Purchase date reference | FK |
| payment_installments | INT | Number of payment installments | |
| payment_value | DECIMAL(10,2) | Payment amount | |

**Unique constraint:** `(order_id, payment_sequential)`

### 3.4 fact_reviews

**Grain:** One row per review.

Stores customer review scores, comments and response duration.

| Column | Data Type | Description | Key |
|---|---|---|---|
| review_fact_key | BIGINT AUTO_INCREMENT | Unique review fact identifier | PK |
| review_id | VARCHAR(50) | Source review identifier | |
| order_id | VARCHAR(50) | Related order identifier | |
| customer_key | INT | Customer dimension reference | FK |
| review_creation_date_key | INT | Review creation date reference | FK |
| review_answer_date_key | INT | Review answer date reference | FK |
| review_score | INT | Customer review score | |
| response_days | INT | Duration to respond to review in days | |
| review_comment_title | TEXT | Review title | |
| review_comment_message | TEXT | Review comment | |

**Unique constraint:** `(review_id, order_id)`

---

## 4. Primary and Foreign Key Relationships

### Dimension relationships

- `dim_customer.geography_key` → `dim_geography.geography_key`
- `dim_seller.geography_key` → `dim_geography.geography_key`

### Fact relationships

- `fact_orders.customer_key` → `dim_customer.customer_key`
- `fact_orders.order_status_key` → `dim_order_status.order_status_key`
- `fact_orders` date keys → `dim_date.date_key`

- `fact_order_items.customer_key` → `dim_customer.customer_key`
- `fact_order_items.product_key` → `dim_product.product_key`
- `fact_order_items.seller_key` → `dim_seller.seller_key`
- `fact_order_items` date keys → `dim_date.date_key`

- `fact_payments.customer_key` → `dim_customer.customer_key`
- `fact_payments.payment_method_key` → `dim_payment_method.payment_method_key`
- `fact_payments.purchase_date_key` → `dim_date.date_key`

- `fact_reviews.customer_key` → `dim_customer.customer_key`
- `fact_reviews` review date keys → `dim_date.date_key`

---

## 5. Business Analysis Supported

The warehouse supports analysis such as:

1. Total orders and order status distribution.
2. Sales revenue and freight analysis.
3. Product and category performance.
4. Seller performance.
5. Customer purchasing behaviour.
6. Payment method distribution.
7. Delivery performance and late deliveries.
8. Customer review scores and response duration.
9. Monthly, quarterly and yearly business trends.
10. Geographical sales analysis.

---

## 6. Schema Design Notes

- Surrogate keys are used as primary keys for warehouse dimensions.
- Business identifiers are retained for source traceability.
- Fact table grains are explicitly defined.
- The date dimension is reused for multiple date roles.
- Foreign keys connect facts to their relevant dimensions.
- Unique constraints prevent duplicate business records at the defined grain.

