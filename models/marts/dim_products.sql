select
    product_id,
    product_name,
    category,
    sub_category,
    unit_cost,
    retail_price,
    round(retail_price - unit_cost, 2) as unit_margin,
    round(((retail_price - unit_cost) / retail_price) * 100, 1) as margin_pct,
    is_perishable
from {{ ref('stg_products') }}
