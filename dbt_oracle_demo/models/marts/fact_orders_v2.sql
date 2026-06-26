{{ config(
    materialized='incremental',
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

final as (
    select o.*
    from orders o

    {% if is_incremental() %}
    where not exists (
        select 1
        from {{ this }} f
        where f.order_key = o.order_key
    )
    {% endif %}
)

select *
from final
