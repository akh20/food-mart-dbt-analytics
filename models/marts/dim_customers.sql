with customers as (
    select * from {{ ref('stg_customers') }}
),
customer_orders as (
    select
        customer_id,
        count(distinct order_id) as total_orders,
        sum(quantity) as total_items_purchased,
        sum(net_revenue) as lifetime_value,
        min(order_date) as first_order_date,
        max(order_date) as last_order_date
    from {{ ref('int_order_items_enriched') }}
    group by 1
)

select
    c.customer_id,
    c.full_name,
    c.email,
    c.loyalty_tier,
    c.signup_date,
    coalesce(co.total_orders, 0) as total_orders,
    coalesce(co.total_items_purchased, 0) as total_items_purchased,
    coalesce(co.lifetime_value, 0) as lifetime_value,
    co.first_order_date,
    co.last_order_date
from customers c
left join customer_orders co on c.customer_id = co.customer_id
