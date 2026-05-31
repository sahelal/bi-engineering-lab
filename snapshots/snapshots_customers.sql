{% snapshot snapshot_customers %}

{{
    config(
        target_schema='snapshots',
        unique_key='customer_id',
        strategy='check',
        check_cols=['region', 'unit_price']
    )
}}

select
    customer_id,
    customer_name,
    region,
    unit_price
from {{ source('raw', 'customers') }}

{% endsnapshot %}