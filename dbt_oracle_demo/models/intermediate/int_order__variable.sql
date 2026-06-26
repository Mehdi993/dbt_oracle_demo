with source as 
(
select * from {{ref('stg_orders')}}
)


select * from source where customer_id = {{var('customer_id',2)}}