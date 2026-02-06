with base as (

    select *
    from {{ source('raw','raw_orders') }}

),

deduped as (

    select
        *,
        row_number() over (
            partition by merchant_business_entity_id
            order by cancelled_at desc
        ) as rn
    from base

)

select
    merchant_business_entity_id as order_id,
    user_id,
    fulfillment_status,
    cancelled_at,
    cancel_reason,
    tax_shipping,
    duties_included,
    note

from deduped
where rn = 1
