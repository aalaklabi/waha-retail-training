# Waha Stores · Retail Training

Reconcile a 2025 Power BI sales dashboard with source transactions from a fictional Saudi retailer.

![Original Waha Power BI dashboard showing completed orders, sales before returns, and branch performance](assets/dashboard.jpg)

**متاجر واحة · PostgreSQL and Power BI training data**

**Data preview · 2025 completed orders and sales before returns**

| Branch | Orders | Sales (SAR) |
| --- | ---: | ---: |
| RYD-01 | 2,778 | 284,948.58 |
| JED-01 | 2,661 | 270,755.79 |
| DMM-01 | 1,968 | 206,314.77 |

Three branches from the [Power BI reference results](model/qa/expected-results.csv). The training database follows transactions through sales, returns, inventory, reporting, and reconciliation. All records are generated for training. Customer names in the original source were assembled from common names.

## Download and start

Download the [standalone release ZIP](https://github.com/aalaklabi/waha-retail-training/releases/download/v1.0.0/waha-retail-training-v1.0.0.zip), or clone this repository with Git. The nine UTF-8 CSV source tables are in [dataset/csv](dataset/csv/). The ready-to-import Power BI model tables are in [model/data](model/data/).

From the repository root, use PostgreSQL 16 or later and a new training database:

~~~sh
createdb waha_training_demo
psql -X -d waha_training_demo --single-transaction -f setup.psql
psql -X -d waha_training_demo -c "SET search_path TO waha_training" -f sql-01/P01-01.sql
~~~

The installer creates a dedicated **waha_training** schema, loads the source CSVs, and checks the expected sample. It stops if that schema already exists. Use a fresh training database for repeated runs. The original course scripts are included, including the reset statements in the source schema.

## Relationships and documentation

~~~mermaid
erDiagram
    BRANCHES ||--o{ CUSTOMERS : home_branch
    CATEGORIES ||--o{ PRODUCTS : categorizes
    BRANCHES ||--o{ ORDERS : captures
    CUSTOMERS |o--o{ ORDERS : places
    ORDERS ||--o{ ORDER_ITEMS : contains
    PRODUCTS ||--o{ ORDER_ITEMS : sells
    ORDER_ITEMS ||--o{ RETURNS : references_order_and_line
    PRODUCTS ||--o{ INVENTORY_SNAPSHOTS : records
    BRANCHES ||--o{ INVENTORY_SNAPSHOTS : stocks
    BRANCHES ||--o{ MONTHLY_TARGETS : defines
~~~

[Full original Arabic data dictionary](dataset/DATA_DICTIONARY.md) · [PostgreSQL constraints](dataset/schema.sql) · [SQL 01 exercises](EXERCISES_SQL_01.md) · [SQL 02 exercises](EXERCISES_SQL_02.md)

## Build the Power BI exercise

Create a text parameter named **DataFolder** that points to the absolute local path of **model/data**. Paste the three [Power Query examples](model/power-query/) into separate queries named **DimDate**, **DimBranch**, and **FactSalesLines**. In Model view, relate the date and branch keys one-to-many into the fact from each dimension. Add the three published [DAX measures](model/dax/measures.dax). [Original relationship view](assets/model.jpg)

The fact has **50,079** completed 2025 sales lines and **16,585** distinct orders. Sales before returns are **SAR 1,702,418.67**. Run the [reconciliation queries](model/dax/reconcile.dax) against the [22 reference cases](model/qa/expected-results.csv). The original [SQL test for a missing status filter](model/sql/03_compare_missing_status_filter.sql) shows the effect of including non-completed orders.

Run **python verify_model.py** to independently check the 22 Power BI reference cases without opening Power BI.

## Provenance and release

The nine source CSVs are byte-identical across the published SQL companion and the canonical dataset inside the Power BI exercise. The three model tables are the actual course exports. Exact source archive paths and checksums are in the [source manifest](SOURCE_MANIFEST.csv). [Original course](https://aalaklabi.com/en/library/sql-to-power-bi/) · [Data and code licensing](LICENSE.md) · [English dataset overview](DATA.md)
