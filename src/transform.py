
from extract import extract_csv
import pandas as pd


# 1. Transform Orders Dataset
orders_df = extract.py("olist_orders_dataset.csv")
def transform_orders(orders_df):

    orders_df = orders_df.copy()

    # Convert date columns into datetime
    date_columns = [
        'order_purchase_timestamp',
        'order_approved_at',
        'order_delivered_carrier_date',
        'order_delivered_customer_date',
        'order_estimated_delivery_date'
    ]

    for col in date_columns:
        orders_df[col] = pd.to_datetime(
            orders_df[col], errors='coerce'
        )

    # 2. Data Quality Checks
 
    # Check missing order IDs
    orders_df['missing_order_id'] = orders_df['order_id'].isna()

    # Check duplicate order IDs
    orders_df['duplicate_order_id'] = orders_df['order_id'].duplicated()

    # Check carrier delivered before approval
    orders_df['carrier_before_approval'] = (
        orders_df['order_delivered_carrier_date'].notna() &
        orders_df['order_approved_at'].notna() &
        (orders_df['order_delivered_carrier_date'] <
         orders_df['order_approved_at'])
    )

    # Check customer delivered before carrier
    orders_df['customer_before_carrier'] = (
        orders_df['order_delivered_customer_date'].notna() &
        orders_df['order_delivered_carrier_date'].notna() &
        (orders_df['order_delivered_customer_date'] <
         orders_df['order_delivered_carrier_date'])
    )

    # Check delivery after estimated date
    orders_df['late_delivery'] = (
        orders_df['order_delivered_customer_date'].notna() &
        orders_df['order_estimated_delivery_date'].notna() &
        (orders_df['order_delivered_customer_date'] >
         orders_df['order_estimated_delivery_date'])
    )

    return orders_df


# 3. Apply Transformation
orders_transformed = transform_orders(orders_df)


# 4. Display Results
print("Orders Transformation Completed!")

print("Total Records:", len(orders_transformed))

print("\nData Quality Results:")

quality_columns = [
    'missing_order_id',
    'duplicate_order_id',
    'carrier_before_approval',
    'customer_before_carrier',
    'late_delivery'
]

for col in quality_columns:
    print(col, ":", orders_transformed[col].sum())


1   
# ==================================
# CUSTOMERS DATASET TRANSFORMATION
# ==================================

def transform_customers(customers_df):

    customers_df = customers_df.copy()

    # 1. Convert ZIP code prefix to string
    customers_df['customer_zip_code_prefix'] = (
        customers_df['customer_zip_code_prefix']
        .astype(str)
        .str.zfill(5)
    )

    # 2. Remove duplicate customer IDs
    customers_df = customers_df.drop_duplicates(
        subset=['customer_id']
    )

    # 3. Check data quality
    print("\nCustomers Data Quality:")

    print(
        "Missing Customer IDs:",
        customers_df['customer_id'].isna().sum()
    )

    print(
        "Duplicate Customer IDs:",
        customers_df['customer_id'].duplicated().sum()
    )

    print(
        "Missing Customer States:",
        customers_df['customer_state'].isna().sum()
    )

    return customers_df


# ==================================
# APPLY CUSTOMERS TRANSFORMATION
# ==================================

customers_df = extract_csv("olist_customers_dataset.csv")

customers_transformed = transform_customers(customers_df)

print("\nCustomers Transformation Completed!")

print("Total Records:", len(customers_transformed))

print("\nFirst 5 Records:")
print(customers_transformed.head())

# ==================================
# PRODUCTS DATASET TRANSFORMATION
# ==================================

def transform_products(products_df):

    products_df = products_df.copy()

    # Convert product dimensions and weight to numeric
    numeric_columns = [
        'product_weight_g',
        'product_length_cm',
        'product_height_cm',
        'product_width_cm'
    ]

    for col in numeric_columns:
        products_df[col] = pd.to_numeric(
            products_df[col], errors='coerce'
        )

    # Clean category names
    products_df['product_category_name'] = (
        products_df['product_category_name']
        .str.strip()
        .str.lower()
    )

    # Data quality checks
    print("\nProducts Data Quality:")

    print(
        "Missing Product IDs:",
        products_df['product_id'].isna().sum()
    )

    print(
        "Duplicate Product IDs:",
        products_df['product_id'].duplicated().sum()
    )

    print(
        "Missing Categories:",
        products_df['product_category_name'].isna().sum()
    )

    return products_df


# Extract Products
products_df = extract_csv("olist_products_dataset.csv")

# Apply transformation
products_transformed = transform_products(products_df)

print("\nProducts Transformation Completed!")
print("Total Records:", len(products_transformed))

print("\nFirst 5 Records:")
print(products_transformed.head())

# ==================================
# GEOLOCATION TRANSFORMATION
# ==================================

def transform_geolocation(geolocation_df):

    geolocation_df = geolocation_df.copy()

    # Convert coordinates to numeric
    geolocation_df['geolocation_lat'] = pd.to_numeric(
        geolocation_df['geolocation_lat'],
        errors='coerce'
    )

    geolocation_df['geolocation_lng'] = pd.to_numeric(
        geolocation_df['geolocation_lng'],
        errors='coerce'
    )

    # Clean city names
    geolocation_df['geolocation_city'] = (
        geolocation_df['geolocation_city']
        .str.strip()
        .str.lower()
    )

    # Clean state names
    geolocation_df['geolocation_state'] = (
        geolocation_df['geolocation_state']
        .str.strip()
        .str.upper()
    )

    # Remove rows without coordinates
    geolocation_df = geolocation_df.dropna(
    subset=['geolocation_lat', 'geolocation_lng']
    )

    # Remove exact duplicate records
    geolocation_df = geolocation_df.drop_duplicates()
    # Data quality checks
    print("\nGeolocation Data Quality:")

    print(
        "Missing ZIP Prefix:",
        geolocation_df['geolocation_zip_code_prefix'].isna().sum()
    )

    print(
        "Missing Latitude:",
        geolocation_df['geolocation_lat'].isna().sum()
    )

    print(
        "Missing Longitude:",
        geolocation_df['geolocation_lng'].isna().sum()
    )

    print(
        "Duplicate Records:",
        geolocation_df.duplicated().sum()
    )

    return geolocation_df


# Extract Geolocation
geolocation_df = extract_csv(
    "olist_geolocation_dataset.csv"
)

# Apply transformation
geolocation_transformed = transform_geolocation(
    geolocation_df
)

print("\nGeolocation Transformation Completed!")
print("Total Records:", len(geolocation_transformed))

print("\nFirst 5 Records:")
print(geolocation_transformed.head())

# ============================
# SELLERS DATASET TRANSFORMATION
# ============================

def transform_sellers(sellers_df):

    sellers_df = sellers_df.copy()

    # Clean city names
    sellers_df['seller_city'] = (
        sellers_df['seller_city']
        .str.strip()
        .str.lower()
    )

    # Clean state names
    sellers_df['seller_state'] = (
        sellers_df['seller_state']
        .str.strip()
        .str.upper()
    )

    
    # Data quality checks
    print("\nSellers Data Quality:")

    print(
        "Missing Seller IDs:",
        sellers_df['seller_id'].isna().sum()
    )

    print(
        "Duplicate Seller IDs:",
        sellers_df['seller_id'].duplicated().sum()
    )

    print(
        "Missing Seller Cities:",
        sellers_df['seller_city'].isna().sum()
    )

    print(
        "Missing Seller States:",
        sellers_df['seller_state'].isna().sum()
    )

    return sellers_df


# Extract Sellers
sellers_df = extract_csv(
    "olist_sellers_dataset.csv"
)

# Apply Transformation
sellers_transformed = transform_sellers(
    sellers_df
)

print("\nSellers Transformation Completed!")
print("Total Records:", len(sellers_transformed))

print("\nFirst 5 Records:")
print(sellers_transformed.head())

# Extract Sellers
sellers_df = extract_csv(
    "olist_sellers_dataset.csv"
)

# Apply Transformation
sellers_transformed = transform_sellers(
    sellers_df
)

print("\nSellers Transformation Completed!")
print("Total Records:", len(sellers_transformed))

print("\nFirst 5 Records:")
print(sellers_transformed.head())


# ==============================
# ORDER ITEMS DATASET TRANSFORMATION
# ==============================

def transform_order_items(order_items_df):

    order_items_df = order_items_df.copy()

    # Convert date column
    order_items_df['shipping_limit_date'] = pd.to_datetime(
        order_items_df['shipping_limit_date'],
        errors='coerce'
    )

    # Convert numeric columns
    numeric_columns = [
        'order_item_id',
        'price',
        'freight_value'
    ]

    for col in numeric_columns:
        order_items_df[col] = pd.to_numeric(
            order_items_df[col],
            errors='coerce'
        )

    # Remove duplicate order items
    order_items_df = order_items_df.drop_duplicates(
        subset=['order_id', 'order_item_id']
    )

    # Data quality checks
    print("\nOrder Items Data Quality:")

    print(
        "Missing Order IDs:",
        order_items_df['order_id'].isna().sum()
    )

    print(
        "Missing Product IDs:",
        order_items_df['product_id'].isna().sum()
    )

    print(
        "Missing Seller IDs:",
        order_items_df['seller_id'].isna().sum()
    )

    print(
        "Duplicate Order Items:",
        order_items_df.duplicated(
            subset=['order_id', 'order_item_id']
        ).sum()
    )

    return order_items_df


# Extract Order Items
order_items_df = extract_csv(
    "olist_order_items_dataset.csv"
)

# Apply transformation
order_items_transformed = transform_order_items(
    order_items_df
)

print("\nOrder Items Transformation Completed!")

print(
    "Total Records:",
    len(order_items_transformed)
)

print("\nFirst 5 Records:")
print(order_items_transformed.head())


# ==============================
# ORDER PAYMENTS TRANSFORMATION
# ==============================

def transform_order_payments(order_payments_df):

    order_payments_df = order_payments_df.copy()

    # Convert numeric columns
    numeric_columns = [
        'payment_sequential',
        'payment_installments',
        'payment_value'
    ]

    for col in numeric_columns:
        order_payments_df[col] = pd.to_numeric(
            order_payments_df[col],
            errors='coerce'
        )

    # Remove duplicate payment records
    order_payments_df = order_payments_df.drop_duplicates()

    # Data quality checks
    print("\nOrder Payments Data Quality:")

    print(
        "Missing Order IDs:",
        order_payments_df['order_id'].isna().sum()
    )

    print(
        "Missing Payment Types:",
        order_payments_df['payment_type'].isna().sum()
    )

    print(
        "Missing Payment Values:",
        order_payments_df['payment_value'].isna().sum()
    )

    print(
        "Duplicate Records:",
        order_payments_df.duplicated().sum()
    )

    return order_payments_df


# Extract Order Payments
order_payments_df = extract_csv(
    "olist_order_payments_dataset.csv"
)

# Apply transformation
order_payments_transformed = transform_order_payments(
    order_payments_df
)

print("\nOrder Payments Transformation Completed!")

print(
    "Total Records:",
    len(order_payments_transformed)
)

print("\nFirst 5 Records:")
print(order_payments_transformed.head())
print("\nOrder Payments Data Types:")
print(order_payments_transformed.dtypes)


# ==============================
# ORDER REVIEWS TRANSFORMATION
# ==============================

def transform_order_reviews(order_reviews_df):

    order_reviews_df = order_reviews_df.copy()

    # Convert review score to numeric
    order_reviews_df['review_score'] = pd.to_numeric(
        order_reviews_df['review_score'],
        errors='coerce'
    )

    # Convert review date columns
    date_columns = [
        'review_creation_date',
        'review_answer_timestamp'
    ]

    for col in date_columns:
        order_reviews_df[col] = pd.to_datetime(
            order_reviews_df[col],
            errors='coerce'
        )

    # Data quality checks
    print("\nOrder Reviews Data Quality:")

    print(
        "Missing Order IDs:",
        order_reviews_df['order_id'].isna().sum()
    )

    print(
        "Missing Review Scores:",
        order_reviews_df['review_score'].isna().sum()
    )

    print(
        "Duplicate Review IDs:",
        order_reviews_df['review_id'].duplicated().sum()
    )
    # Check duplicate review IDs
    print("Duplicate Review IDs:")
    print(order_reviews_df["review_id"].duplicated().sum())

# Check complete duplicate rows
    print("Duplicate Complete Rows:")
    print(order_reviews_df.duplicated().sum())

    return order_reviews_df


# Extract Order Reviews
order_reviews_df = extract_csv(
    "olist_order_reviews_dataset.csv"
)

# Apply transformation
order_reviews_transformed = transform_order_reviews(
    order_reviews_df
)

print("\nOrder Reviews Transformation Completed!")

print(
    "Total Records:",
    len(order_reviews_transformed)
)

print("\nFirst 5 Records:")
print(order_reviews_transformed.head())


# Transform Product Category Translation

def transform_product_category_translation(category_translation_df):

    # 1. Check missing values
    print("\nProduct Category Translation Data Quality:")

    print(
        "Missing Category Names:",
        category_translation_df["product_category_name"].isnull().sum()
    )

    print(
        "Missing English Names:",
        category_translation_df["product_category_name_english"].isnull().sum()
    )

    # 2. Remove duplicate records
    category_translation_df = category_translation_df.drop_duplicates()

    # 3. Clean text columns
    category_translation_df["product_category_name"] = (
        category_translation_df["product_category_name"].str.strip()
    )

    category_translation_df["product_category_name_english"] = (
        category_translation_df["product_category_name_english"].str.strip()
    )

    # 4. Check duplicate category names
    print(
        "Duplicate Category Names:",
        category_translation_df["product_category_name"].duplicated().sum()
    )

    # 5. Display data types
    print("\nProduct Category Translation Data Types:")
    print(category_translation_df.dtypes)

    # 6. Transformation completed
    print("\nProduct Category Translation Transformation Completed!")

    print("Total Records:", len(category_translation_df))

    print("\nFirst 5 Records:")
    print(category_translation_df.head())

    return category_translation_df

# Extract Product Category Translation

category_translation_df = extract_csv(
    "product_category_name_translation.csv"
)

# Apply Transformation

category_translation_transformed = (
    transform_product_category_translation(
        category_translation_df
    )
)


# ==========================================
# SAVE ALL 9 TRANSFORMED DATASETS
# ==========================================

import os

# Create processed_data folder if it doesn't exist
os.makedirs("processed_data", exist_ok=True)

# Save all transformed datasets
orders_transformed.to_csv(
    "processed_data/orders.csv", index=False
)

order_items_transformed.to_csv(
    "processed_data/order_items.csv", index=False
)

order_payments_df.to_csv(
    "processed_data/order_payments.csv", index=False
)

order_reviews_transformed.to_csv(
    "processed_data/order_reviews.csv", index=False
)

customers_transformed.to_csv(
    "processed_data/customers.csv", index=False
)

products_transformed.to_csv(
    "processed_data/products.csv", index=False
)

sellers_transformed.to_csv(
    "processed_data/sellers.csv", index=False
)

geolocation_transformed.to_csv(
    "processed_data/geolocation.csv", index=False
)

category_translation_transformed.to_csv(
    "processed_data/product_category_name_translation.csv",
    index=False
)

print("\nAll 9 transformed datasets saved successfully!")
