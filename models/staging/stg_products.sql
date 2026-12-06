select
    cast(product_id as int64) as product_id,
    trim(product_name) as product_name,
    trim(category) as category,
    trim(sub_category) as sub_category,
    cast(unit_cost as numeric) as unit_cost,
    cast(retail_price as numeric) as retail_price,
    cast(is_perishable as bool) as is_perishable
from {{ ref('raw_products') }}
