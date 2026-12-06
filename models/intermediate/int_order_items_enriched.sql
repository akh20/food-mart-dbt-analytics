with orders as (
    select * from {{ ref('stg_orders') }}
),
products as (
    select * from {{ ref('stg_products') }}
),
stores as (
    select * from {{ ref('stg_stores') }}
)

select
    o.order_item_id,
    o.order_id,
    o.customer_id,
    o.store_id,
    s.store_name,
    s.city as store_city,
    s.store_format,
    o.product_id,
    p.product_name,
    p.category,
    p.is_perishable,
    o.quantity,
    p.unit_cost,
    p.retail_price,
    o.discount_amount,
    round(o.quantity * p.retail_price, 2) as gross_revenue,
    round((o.quantity * p.retail_price) - o.discount_amount, 2) as net_revenue,
    round(o.quantity * p.unit_cost, 2) as total_cost,
    {{ calculate_net_margin('(o.quantity * p.retail_price) - o.discount_amount', 'o.quantity * p.unit_cost') }} as net_profit,
    o.order_timestamp,
    o.order_date
from orders o
left join products p on o.product_id = p.product_id
left join stores s on o.store_id = s.store_id
