# Olist E-Commerce Data Engineering Project Workflow

## 1. Project Initialization

- Downloaded the Olist e-commerce datasets from Kaggle.
- Inspected the nine CSV datasets.
- Organized the project structure in VS Code.

## 2. Data Extraction

**Script:** `src/extract.py`

- Read the nine raw CSV datasets.
- Inspected dataset dimensions and structures.
- Prepared the extracted data for transformation.

## 3. Data Transformation

**Script:** `src/transform.py`

Performed transformations using Python and Pandas.

Key activities:

- Converted date columns into datetime format.
- Converted numeric columns into appropriate data types.
- Cleaned city, state and category names.
- Checked and handled duplicate records.
- Performed missing-value and data-quality checks.
- Generated transformed datasets.

## 4. Source Database Loading

**Script:** `src/load.py`

- Connected Python to MySQL using SQLAlchemy and PyMySQL.
- Loaded the nine transformed datasets into `olist_datawarehouse`.
- Verified the loaded source tables.

## 5. Data Warehouse Design

**Database:** `olist_data_wh`

- Identified business entities and measurable events.
- Designed dimension tables.
- Designed fact tables.
- Defined primary key and foreign key relationships.
- Implemented the dimensional schema.

## 6. Data Warehouse Loading

- Loaded dimension data from the transformed source database.
- Loaded fact data using the appropriate dimension keys.
- Maintained relationships between fact and dimension tables.

## 7. Data Quality Validation

Performed validation checks on the warehouse:

- Row count validation.
- Duplicate checks.
- Missing-value checks.
- Foreign key validation.
- Data consistency checks.

## 8. Analytical SQL

Planned analytical activities include:

- Sales and revenue analysis.
- Customer analysis.
- Product category analysis.
- Delivery performance analysis.
- Payment and review analysis.

## 9. Documentation and Version Control

- Organized source code and SQL scripts.
- Documented the project architecture and workflow.
- Prepared the repository for GitHub.
- Maintained project files using Git.

## 10. Future Enhancements — Version 2

- API integration.
- Incremental data loading.
- ETL automation.
- Workflow orchestration.
