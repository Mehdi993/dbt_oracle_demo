{{ config(                             
    materialized='incremental',
    unique_key='product_id',
    on_schema_change='sync_all_columns'
) }}

select
    product_id,
    product_name,
    category,
    unit_price,
    currency,
    product_status,
    created_at,
    updated_at 
from {{ ref('stg_products') }}
