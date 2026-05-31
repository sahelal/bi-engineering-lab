# BI Engineering Lab

End-to-end BI pipeline built with Google Cloud Platform, dbt, and Power BI.

## Pipeline Architecture
Google Forms → Google Sheets → Apps Script → GCS → BigQuery → dbt → Power BI

## Stack
- **Google Forms** — data collection
- **Google Apps Script** — automated pipeline trigger
- **Google Cloud Storage (GCS)** — raw data landing zone
- **BigQuery** — cloud data warehouse
- **dbt Core 1.11** — data transformation and modeling
- **Power BI** — reporting and dashboards

## dbt Project Structure
models/
├── staging/         # Raw data cleaned and type-cast
├── intermediate/    # Business logic and calculations
└── marts/           # Aggregated tables for reporting
snapshots/           # SCD Type 2 historical tracking

## Models

| Model | Layer | Materialization | Description |
|---|---|---|---|
| stage_sales | Staging | View | Cleaned sales data from GCS |
| int_sales_enriched | Intermediate | View | Revenue calculations and month truncation |
| mart_sales_summary | Mart | Table | Aggregated by month, region and product |
| snapshot_customers | Snapshot | Table | SCD Type 2 tracking of customer changes |

## Data Quality
- 14 dbt tests covering null checks, uniqueness and accepted values
- Source freshness monitoring on all raw tables
- Failed test results stored as tables in BigQuery for inspection

## Pipeline Automation
- Google Form submission triggers Apps Script
- Apps Script pushes data to GCS automatically
- BigQuery Scheduled Query loads GCS data every 15 minutes
- Full pipeline runs end-to-end with zero manual steps

## Setup

1. Install dbt: `pip install dbt-bigquery`
2. Configure `profiles.yml` with your BigQuery credentials
3. Run `dbt debug` to verify connection
4. Run `dbt run` to build all models
5. Run `dbt test` to validate data quality
6. Run `dbt snapshot` to initialize snapshots
7. Run `dbt docs generate && dbt docs serve` to view documentation

## Data Dictionary
See [DATA_DICTIONARY.md](DATA_DICTIONARY.md) for full column-level documentation.
