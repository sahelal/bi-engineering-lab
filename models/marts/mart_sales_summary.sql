with int_sales as (
    select * from {{ ref('int_sales_enriched') }}
),

summary as (
    select
        order_month,
        region,
        product,
        COUNT(order_id)                     as total_orders,
        SUM(quantity)                       as total_units_sold,
        ROUND(SUM(total_order_value), 2)    as total_revenue,
        ROUND(AVG(total_order_value), 2)    as avg_order_value
    from int_sales
    group by order_month, region, product
)

select * from summary