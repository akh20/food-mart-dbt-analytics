select
    cast(customer_id as int64) as customer_id,
    trim(first_name) as first_name,
    trim(last_name) as last_name,
    concat(trim(first_name), ' ', trim(last_name)) as full_name,
    lower(trim(email)) as email,
    trim(loyalty_tier) as loyalty_tier,
    cast(signup_date as date) as signup_date
from {{ ref('raw_customers') }}
