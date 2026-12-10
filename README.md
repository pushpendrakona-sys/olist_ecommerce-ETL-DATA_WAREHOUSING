# Olist E-Commerce Data Engineering & Data Warehouse Project

## Project Overview

This project implements an end-to-end data engineering and data warehousing solution using the Olist Brazilian E-Commerce dataset.

The project covers data extraction, transformation, loading (ETL), dimensional data modelling, data quality validation, and analytical SQL queries.

The objective is to transform raw e-commerce data into a structured data warehouse that supports business analysis and reporting.

## Architecture

The project uses two MySQL databases:

1. **olist_datawarehouse** – Stores the extracted, transformed, and cleaned source datasets.
2. **olist_data_wh** – Stores the dimensional data warehouse, including dimension and fact tables populated from the transformed source data.

### Data Flow

Raw CSV Datasets → Python ETL Pipeline → MySQL Source Database → Dimensional Modelling → MySQL Data Warehouse → Analytical SQL Queries

## Technologies Used

- Python
- Pandas
- MySQL
- MySQL Workbench
- SQLAlchemy
- PyMySQL
- VS Code
- Git and GitHub

## Dataset

The project uses nine Olist datasets:

- Customers
- Geolocation
- Orders
- Order Items
- Order Payments
- Order Reviews
- Products
- Sellers
- Product Category Name Translation

## ETL Process

### 1. Extraction

- Read the nine source CSV datasets using Python and Pandas.
- Inspect dataset structures and record counts.

### 2. Transformation

- Convert date columns into appropriate datetime formats.
- Handle missing values and duplicate records.
- Clean categorical and geographical information.
- Convert numeric columns into appropriate data types.
- Perform data quality checks.

### 3. Loading

- Load transformed datasets into the MySQL source database.
- Use SQLAlchemy and PyMySQL for database connectivity.

## Data Warehouse Design

A separate MySQL database, `olist_data_wh`, contains the dimensional warehouse.

The warehouse includes:

- Dimension tables for descriptive business entities.
- Fact tables for business events and measurable metrics.
- Primary key and foreign key relationships.
- Date dimensions for time-based analysis.

## Data Quality Validation

Validation is performed to check:

- Row counts
- Duplicate records
- Missing values
- Foreign key relationships
- Data consistency

## Power BI Business Dashboard

This dashboard provides an overview of Olist e-commerce business performance using key business metrics and visualizations.

### Dashboard Preview

![Olist E-Commerce Business Dashboard](screenshots/business_analysis/olist_dashboard.png)

### Key Performance Indicators
- Total Product Revenue
- Total Orders
- Average Order Value
- Average Review Score
- Late Delivery Orders
- Delivery Performance

### Business Analysis
- Revenue contribution by product category
- On-time vs. late delivery performance
- Annual revenue trends

### Interactive Dashboard
The Power BI report is available in the `powerbi/` folder.

Download `olist_business_dashboard.pbix` and open it using Power BI Desktop.
## Repository Structure

```text
olist-ecommerce-data-warehouse/
│
├── data/
│   ├── raw/
│   └── processed/
│
|
├── src/
│   ├── extract.py
│   ├── transform.py
│   └── load.py
│
├── sql/
│   ├── source_tables/
│   ├── warehouse_schema/
│   ├── analytical_queries/
│   └── data_quality/
│
├── docs/
├── screenshots/
│
├── README.md
├── requirements.txt
└── .gitignore
```

## Project Status

- [x] Raw dataset inspection
- [x] ETL development
- [x] Transformed source data loaded into MySQL
- [x] Dimensional schema creation
- [x] Fact and dimension data loading
- [x] Data warehouse validation
- [x] Repository documentation and screenshots
- [x] Complete ETL pipeline testing from the new repository

## Future Enhancements – Version 2

- API integration
- Incremental data loading
- Workflow automation
- ETL orchestration
- Advanced analytical reporting

## Learning Outcomes

This project demonstrates practical experience with:

- Python-based ETL development
- Data cleaning and transformation
- Relational database management
- Dimensional data modelling
- Fact and dimension table design
- SQL data validation
- Git and GitHub project management

