{{ config(materialized='table') }}

select
    order_channel || '-' || cast(order_id as varchar2(50)) as order_key,
    order_id,
    order_channel,
    customer_id,
    product_id,
    order_date,
    amount,
    order_status,
    payment_method,
    store_id,
    website,
    created_at,
    updated_at
from {{ ref('stg_orders') }}
