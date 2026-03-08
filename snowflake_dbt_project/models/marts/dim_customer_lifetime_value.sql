with customers as (
    select * from {{ ref('stg_customers') }}
),
orders as (
    select * from {{ ref('fct_orders') }}
)

select
    c.customer_id,
    c.full_name,
    c.country,
    count(distinct o.order_id) as total_orders_placed,
    sum(case when o.order_status = 'completed' then o.total_order_value else 0 end) as lifetime_revenue,
    max(o.order_date) as last_order_date
from customers c
left join orders o on c.customer_id = o.customer_id
group by c.customer_id, c.full_name, c.country