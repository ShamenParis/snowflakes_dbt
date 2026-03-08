with items as (
    select * from {{ ref('raw_order_items') }}
),
products as (
    select * from {{ ref('raw_products') }}
),
categories as (
    select * from {{ ref('raw_categories') }}
)

select
    i.order_item_id,
    i.order_id,
    p.product_name,
    c.category_name,
    i.quantity,
    i.unit_price,
    (i.quantity * i.unit_price) as total_item_amount
from items i
left join products p on i.product_id = p.product_id
left join categories c on p.category_id = c.category_id