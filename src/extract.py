
import pandas as pd
from pathlib import Path

# Project folders
BASE_DIR = Path(__file__).resolve().parent.parent
RAW_DATA_DIR = BASE_DIR / "data" / "raw"

# All Olist datasets
DATASETS = {
    "customers": "olist_customers_dataset.csv",
    "geolocation": "olist_geolocation_dataset.csv",
    "order_items": "olist_order_items_dataset.csv",
    "order_payments": "olist_order_payments_dataset.csv",
    "order_reviews": "olist_order_reviews_dataset.csv",
    "orders": "olist_orders_dataset.csv",
    "products": "olist_products_dataset.csv",
    "sellers": "olist_sellers_dataset.csv",
    "translation": "product_category_name_translation.csv"
}


def extract_all():

    extracted_data = {}

    for name, filename in DATASETS.items():

        file_path = RAW_DATA_DIR / filename

        df = pd.read_csv(file_path)

        extracted_data[name] = df

        print(f"\nSuccessfully extracted: {filename}")
        print("Rows:", len(df))
        print("Columns:", len(df.columns))

    print("\nAll datasets extracted successfully!")

    return extracted_data


if __name__ == "__main__":

    data = extract_all()
