{{ config(                             
    materialized='incremental',
    unique_key='customer_id',
    on_schema_change='sync_all_columns'
) }}

 /*  dim_customer_v2 = incrémental simple insert/update, type SCD 1
   */


   
with source as (
    select
        customer_id,
        first_name,
        last_name,
        email,
        created_at,
        updated_at
    from {{ ref('stg_customers') }}
)

select *
from source s


