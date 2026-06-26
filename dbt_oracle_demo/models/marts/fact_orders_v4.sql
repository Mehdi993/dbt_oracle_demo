{{ config(
    materialized='incremental',
    unique_key='snapshot_order_key',
    on_schema_change='sync_all_columns'
) }}

with orders as (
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
),

daily_snapshot as (
    select
        to_char(trunc(sysdate), 'YYYYMMDD') || '-' || order_key as snapshot_order_key,
        trunc(sysdate) as snapshot_date,
        order_key,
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
    from orders
)

select *
from daily_snapshot
