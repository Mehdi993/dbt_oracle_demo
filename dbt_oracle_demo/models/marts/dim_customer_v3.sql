
/* dim_customer_v3 = incrémental basé sur date_creation/date_modification source */ 

{{ config(                           
    materialized='incremental',
    unique_key='customer_id',
    on_schema_change='sync_all_columns'
) }}

with source as (
    select
        customer_id,
        first_name,
        last_name,
        email,
        created_at as date_creation,
        updated_at as date_modification
    from {{ ref('stg_customers') }}
),

prepared as (
    select
        s.customer_id,
        s.first_name,
        s.last_name,
        s.email,
        s.date_creation,
        s.date_modification
    from source s

    {% if is_incremental() %}
    left join {{ this }} d
      on s.customer_id = d.customer_id
    where d.customer_id is null
       or s.date_modification > d.date_modification
    {% endif %}
)

select *
from prepared
