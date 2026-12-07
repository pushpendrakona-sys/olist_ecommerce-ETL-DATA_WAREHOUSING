
import os
import pandas as pd

from pathlib import Path
from dotenv import load_dotenv
from sqlalchemy import create_engine
from sqlalchemy.engine import URL


# -----------------------------------------
# 1. PROJECT PATH
# -----------------------------------------

BASE_DIR = Path(__file__).resolve().parent.parent

PROCESSED_DIR = BASE_DIR / "data" / "processed"


# -----------------------------------------
# 2. LOAD ENVIRONMENT VARIABLES
# -----------------------------------------

load_dotenv(BASE_DIR / ".env")

MYSQL_USER = os.getenv("MYSQL_USER", "root")
MYSQL_PASSWORD = os.getenv("MYSQL_PASSWORD")

if not MYSQL_PASSWORD:
    raise ValueError("MYSQL_PASSWORD is missing in .env")


# -----------------------------------------
# 3. MYSQL CONNECTION
# -----------------------------------------

connection_url = URL.create(
    drivername="mysql+pymysql",
    username=MYSQL_USER,
    password=MYSQL_PASSWORD,
    host="localhost",
    port=3306,
    database="olist_datawarehouse"
)

engine = create_engine(connection_url)


# -----------------------------------------
# 4. NINE TRANSFORMED DATASETS
# -----------------------------------------

FILES = {
    "orders": "orders.csv",
    "order_items": "order_items.csv",
    "order_payments": "order_payments.csv",
    "order_reviews": "order_reviews.csv",
    "customers": "customers.csv",
    "products": "products.csv",
    "sellers": "sellers.csv",
    "geolocation": "geolocation.csv",
    "product_category_name_translation":
        "product_category_name_translation.csv"
}


# -----------------------------------------
# 5. LOAD DATA INTO MYSQL
# -----------------------------------------

def load_all():

    if not PROCESSED_DIR.exists():
        raise FileNotFoundError(
            f"Processed folder not found: {PROCESSED_DIR}"
        )

    try:

        with engine.begin() as connection:

            for table_name, file_name in FILES.items():

                file_path = PROCESSED_DIR / file_name

                if not file_path.exists():
                    raise FileNotFoundError(
                        f"File not found: {file_path}"
                    )

                df = pd.read_csv(file_path)

                print(f"\nLoading {table_name}")
                print(f"Rows: {len(df)}")

                # Safety: do not overwrite existing tables
                df.to_sql(
                    name=table_name,
                    con=connection,
                    if_exists="fail",
                    index=False,
                    chunksize=1000
                )

                print(f"{table_name} loaded successfully!")

        print("\nAll 9 datasets loaded successfully!")

    finally:
        engine.dispose()


# -----------------------------------------
# 6. MAIN EXECUTION
# -----------------------------------------

if __name__ == "__main__":
    load_all()
