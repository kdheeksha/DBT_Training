select
    merchant_business_entity_id as order_id,
    l.*
from {{ source('raw','raw_orders') }},
unnest(line_items) as l
