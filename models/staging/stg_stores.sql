select
    cast(store_id as int64) as store_id,
    trim(store_name) as store_name,
    trim(city) as city,
    upper(trim(state)) as state,
    trim(store_format) as store_format
from {{ ref('raw_stores') }}
