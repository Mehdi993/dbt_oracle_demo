{{ config( materialized='table') }} 


/*  dim_customer_v1 = table complète, recréée à chaque run  */

select
    customer_id,
    first_name,
    last_name,
    email,
    created_at,
    updated_at
from {{ ref('stg_customers') }}
