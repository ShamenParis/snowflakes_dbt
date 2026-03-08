with orders as (
    select * from {{ ref('stg_orders') }}
),
payments as (
    select * from {{ ref('stg_payments') }}
),
order_items as (
    select 
        order_id, 
        sum(total_item_amount) as total_order_value,
        count(order_item_id) as number_of_items
    from {{ ref('stg_order_items') }}
    group by order_id
)

select
    o.order_id,
    o.customer_id,
    o.order_date,
    o.order_status,
    o.shipper_name,
    coalesce(oi.total_order_value, 0) as total_order_value,
    coalesce(oi.number_of_items, 0) as number_of_items,
    p.payment_method,
    p.payment_status
from orders o
left join order_items oi on o.order_id = oi.order_id
left join payments p on o.order_id = p.order_id