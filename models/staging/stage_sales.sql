with source as (
    select * from {{ source('raw', 'sales-gcs') }}
),

renamed as (
    select
        CAST(order_id AS INT64)          as order_id,
        TRIM(customer_name)              as customer_name,
        TRIM(product)                    as product,
        CAST(quantity AS INT64)          as quantity,
        CAST(unit_price AS FLOAT64)      as unit_price,
        CAST(order_date AS DATE)         as order_date,
        TRIM(region)                     as region
    from source
)

select * from renamed