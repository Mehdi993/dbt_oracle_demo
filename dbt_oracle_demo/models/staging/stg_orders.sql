{{ config(materialized='view') }}

select
    order_id,
    customer_id,
    product_id,
    order_date,
    amount,
    order_status,
    payment_method,
    website,
    cast(null as number) as store_id,
    created_at,
    updated_at,
    'online' as order_channel
from {{ source('raw', 'orders_online') }}

union all

select
    order_id,
    customer_id,
    product_id,
    order_date,
    amount,
    order_status,
    payment_method,
    cast(null as varchar2(255)) as website,
    store_id,
    created_at,
    updated_at,
    'store' as order_channel
from {{ source('raw', 'orders_store') }}
