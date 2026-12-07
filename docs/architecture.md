# Olist E-Commerce Data Warehouse Architecture

## 1. Architecture Overview

The project follows an ETL-based data engineering architecture. It uses Python and Pandas for data processing and MySQL for source-data storage and dimensional data warehousing.

The solution contains two separate MySQL databases:

- `olist_datawarehouse`: Stores the transformed source datasets.
- `olist_data_wh`: Stores the dimensional data warehouse.

## 2. High-Level Data Flow

```text
Olist Raw CSV Datasets
          |
          v
    Python Extraction
       extract.py
          |
          v
   Python Transformation
      transform.py
          |
          v
    Processed CSV Files
      data/processed/
          |
          v
      Python Loading
        load.py
          |
          v
 MySQL: olist_datawarehouse
   (Transformed Source Data)
          |
          v
   Dimensional Data Loading
          |
          v
 MySQL: olist_data_wh
    (Data Warehouse)
          |
          v
 Analytical SQL Queries
```

## 3. ETL Components

### Extraction

The extraction component reads the nine Olist CSV datasets using Pandas.

### Transformation

The transformation component performs data cleaning, datatype conversion, duplicate checks, and data quality checks.

### Loading

The loading component uses SQLAlchemy and PyMySQL to load the processed datasets into the source MySQL database.

## 4. Source Database

Database: `olist_datawarehouse`

This database stores the nine transformed source datasets:

- customers
- geolocation
- orders
- order_items
- order_payments
- order_reviews
- products
- sellers
- product_category_name_translation

## 5. Data Warehouse

Database: `olist_data_wh`

This database contains the dimensional model, including dimension tables and fact tables.

The transformed source data is used to populate the warehouse tables.

Primary keys and foreign keys define relationships between dimensions and facts.

## 6. Data Quality

The project includes validation of:

- Source and warehouse row counts
- Duplicate records
- Missing values
- Foreign key relationships
- Data consistency

## 7. Future Architecture Enhancements

The next project version is planned to introduce:

- API-based data extraction
- Incremental data loading
- Automated ETL execution
- Workflow orchestration
