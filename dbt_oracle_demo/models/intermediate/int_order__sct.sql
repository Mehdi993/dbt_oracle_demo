{%  set env = target.name   %}

{{ log(' Running in environment :' ~ env ~ ', Using model : int_order__variable', info=True)}}


select * from {{ ref('int_order__variable') }}
