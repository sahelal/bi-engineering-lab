# Data Dictionary — BI Engineering Lab

## Pipeline Overview


Google Forms → Google Sheets → Apps Script → GCS → BigQuery → dbt → Power BI


## Source Tables

### `raw.sales-gcs`
Raw sales data loaded from Google Cloud Storage.

| Column | Type | Description |
|---|---|---|
| order_id | INTEGER | Unique order identifier |
| customer_name | STRING | Full name of customer |
| product | STRING | Product purchased |
| quantity | INTEGER | Units ordered |
| unit_price | FLOAT | Price per unit in USD |
| order_date | DATE | Date order was placed |
| region | STRING | Geographic sales region |

---

## dbt Models

### Staging — `stage_sales`
**Materialization:** View  
**Description:** Cleaned and type-cast raw sales data. No business logic.

| Column | Type | Description |
|---|---|---|
| order_id | INT64 | Unique order identifier |
| customer_name | STRING | Trimmed customer name |
| product | STRING | Product purchased |
| quantity | INT64 | Units ordered |
| unit_price | FLOAT64 | Price per unit in USD |
| order_date | DATE | Date order was placed |
| region | STRING | Geographic sales region |

---

### Intermediate — `int_sales_enriched`
**Materialization:** View  
**Description:** Row-level business calculations added on top of staging.

| Column | Type | Description |
|---|---|---|
| order_id | INT64 | Unique order identifier |
| customer_name | STRING | Customer name |
| product | STRING | Product purchased |
| quantity | INT64 | Units ordered |
| unit_price | FLOAT64 | Price per unit in USD |
| order_date | DATE | Date order was placed |
| region | STRING | Geographic sales region |
| total_order_value | FLOAT64 | quantity * unit_price |
| order_month | DATE | First day of order month |

---

### Mart — `mart_sales_summary`
**Materialization:** Table  
**Description:** Aggregated sales summary. Primary Power BI data source.

| Column | Type | Description |
|---|---|---|
| order_month | DATE | First day of calendar month |
| region | STRING | Geographic sales region |
| product | STRING | Product name |
| total_orders | INT64 | Count of orders |
| total_units_sold | INT64 | Sum of quantity |
| total_revenue | FLOAT64 | Sum of total_order_value |
| avg_order_value | FLOAT64 | Average of total_order_value |

---

## Snapshot Tables

### `snapshots.snapshot_customers`
Tracks historical changes to customer region and pricing using SCD Type 2.

| Column | Type | Description |
|---|---|---|
| customer_id | INTEGER | Unique customer identifier |
| customer_name | STRING | Customer full name |
| region | STRING | Sales region at time of record |
| unit_price | FLOAT | Price at time of record |
| dbt_valid_from | TIMESTAMP | When this record became active |
| dbt_valid_to | TIMESTAMP | When this record was superseded (null = current) |
| dbt_scd_id | STRING | Unique hash for this snapshot record |