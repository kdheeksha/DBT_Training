select
    merchant_business_entity_id as order_id,
    s.*
from {{ source('raw','raw_orders') }},
unnest(shipping_lines) as s
