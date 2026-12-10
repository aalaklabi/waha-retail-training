# Waha Stores · SQL and Power BI

**متاجر واحة · Fictional Saudi retail data for the SQL guide series**

Waha is the training retailer used in the SQL guides and the SQL-to-Power BI exercise. The original companion models branches, customers, products, orders, lines, inventory, targets and returns. The Power BI exercise isolates completed 2025 sales to show how one missing SQL filter changes the dashboard.

[SQL 01](https://aalaklabi.com/library/sql-01/) · [SQL 02](https://aalaklabi.com/library/sql-02/) · [SQL-to-Power BI guide](https://aalaklabi.com/en/library/sql-to-power-bi/)

![Original Power BI Desktop screenshot of the Waha 2025 sales dashboard](assets/dashboard.jpg)

## Model

~~~mermaid
flowchart LR
  A[PostgreSQL training database] --> B[2025 completed sales-line export]
  B --> C[FactSalesLines]
  D[DimDate] --> C
  E[DimBranch] --> C
  C --> F[Sales, orders and average order value]
~~~

The Power BI fact grain is one completed order line. The dashboard measures **SAR 1,702,418.67** sales before returns, **16,585** completed orders, and **SAR 102.65** average order value across **50,079** lines. Omitting the completed-order filter overstates sales by **SAR 38,729.53** in the training scenario.

| KPI | Definition |
| --- | --- |
| Sales before returns | Quantity × unit price − line discount, summed across eligible lines |
| Completed orders | Distinct completed order IDs represented by eligible lines |
| Average order value | Sales before returns ÷ completed orders |

## Reproduce

1. Download the [original SQL companion](https://aalaklabi.com/downloads/sql/sql-guide-companion.zip) for PostgreSQL 16 exercises and the complete data dictionary. The original schema is intended for a fresh training database.
2. Download the [original SQL-to-Power BI exercise](https://aalaklabi.com/downloads/sql-to-power-bi-exercise.zip) for the processed exports. Apply the original SQL, Power Query, and DAX files in this repository when building the report manually.
3. Verify the processed export using Python 3.10+:

~~~sh
python verify.py /path/to/sql-to-power-bi-exercise.zip
~~~

The validation reconciles totals, eight branches, twelve months, and the specific empty filter case with the original reference. The archive is read directly without extracting files.

[Data dictionary and distribution terms](DATA.md) · [Original model screenshot](assets/model.jpg)
