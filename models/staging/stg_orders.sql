select
    cast(order_item_id as int64) as order_item_id,
    cast(order_id as int64) as order_id,
    cast(customer_id as int64) as customer_id,
    cast(store_id as int64) as store_id,
    cast(product_id as int64) as product_id,
    cast(quantity as int64) as quantity,
    cast(discount_amount as numeric) as discount_amount,
    cast(order_timestamp as timestamp) as order_timestamp,
    date(cast(order_timestamp as timestamp)) as order_date
from {{ ref('raw_orders') }}
