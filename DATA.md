# Waha data dictionary and provenance

Waha is a generated training dataset about a fictional Saudi retailer. The public course companion says that names were assembled from common names. This repo points to the course distribution and contains no customer names or row-level data.

| Companion table | Grain and coverage | Rows |
| --- | --- | ---: |
| branches | Fictional branch, with opening date, city, and region | 8 |
| categories | Product category | 6 |
| customers | Fictional customer and home branch | 1,552 |
| inventory_snapshots | Date, branch and product with on-hand quantity | 6,052 |
| monthly_targets | Branch/month and target sales in SAR | 94 |
| order_items | Order and line number, product, quantity, price, discount and cost | 95,281 |
| orders | Order header, branch, channel, payment and status | 31,474 |
| products | Product master and category | 34 |
| returns | Return linked to a sales line, with quantity and refund value | 2,788 |

| Power BI export | Grain and coverage | Rows |
| --- | --- | ---: |
| DimBranch | Branch ID, code, name and opening date | 8 |
| DimDate | Date and month, January through December 2025 | 365 |
| FactSalesLines | One completed line, identified by order ID and line number | 50,079 |

Monetary fields are in SAR. The Power BI exercise uses sales before returns. A filter before the Medina branch opened should have no eligible rows. The companion is a separate training database containing multiple statuses and a returns table. Dataset terms for republication were not stated in the published packages. The source downloads carry the original materials. The files under **model/** are limited to the already distributed exercise’s SQL, Power Query and DAX examples.

| Upstream package | Verified SHA-256 |
| --- | --- |
| SQL guide companion | 34f14f10a7fdbfd8a06e9d5823ab16a316fbd505e836c71cb07c5b06a0e70ae4 |
| SQL-to-Power BI exercise | 6d51d96aacfabc1e509f149e07556bed8d3aed999a67a7a853ce78180865b0af |
