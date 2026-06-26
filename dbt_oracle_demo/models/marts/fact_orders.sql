{{ config(
    materialized='incremental',
    unique_key='order_key',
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
    left join {{ this }} f
      on o.order_key = f.order_key
    where f.order_key is null
       or o.updated_at > f.updated_at
    {% endif %}
)

select *
from final
