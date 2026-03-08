with source as (
    select * from {{ ref('raw_orders') }}
),
shippers as (
    select * from {{ ref('raw_shippers') }}
)

select
    o.order_id,
    o.customer_id,
    o.order_date,
    lower(o.status) as order_status, -- Clean status
    s.shipper_name
from source o
left join shippers s on o.shipper_id = s.shipper_id