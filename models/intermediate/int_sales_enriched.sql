with stg as (
    select * from {{ ref('stage_sales') }}
),

enriched as (
    select
        order_id,
        customer_name,
        product,
        quantity,
        unit_price,
        order_date,
        region,
        quantity * unit_price           as total_order_value,
        DATE_TRUNC(order_date, MONTH)   as order_month
    from stg
)

select * from enriched