{{
    config(
        materialized='incremental',
        unique_key='order_item_id'
    )
}}

select
    order_item_id,
    order_id,
    customer_id,
    store_id,
    store_name,
    store_city,
    product_id,
    category,
    is_perishable,
    quantity,
    gross_revenue,
    discount_amount,
    net_revenue,
    total_cost,
    net_profit,
    order_timestamp,
    order_date
from {{ ref('int_order_items_enriched') }}

{% if is_incremental() %}
  where order_timestamp > (select max(order_timestamp) from {{ this }})
{% endif %}
