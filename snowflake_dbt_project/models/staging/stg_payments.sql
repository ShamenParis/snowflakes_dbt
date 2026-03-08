select
    payment_id,
    order_id,
    payment_method,
    amount as payment_amount,
    status as payment_status
from {{ ref('raw_payments') }}