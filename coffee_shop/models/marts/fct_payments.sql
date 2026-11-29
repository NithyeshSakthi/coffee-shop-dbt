{{ config(
    materialized = 'incremental',
    incremental_strategy = 'merge',
    unique_key = 'payment_id',
    on_schema_change ='append_new_columns'
) }}

SELECT
    payment_id, 
    order_id, 
    payment_method, 
    amount, 
    created_at
from {{ ref('stg_payments') }}
{% if is_incremental()%}
WHERE created_at > (SELECT dateadd(day, -3, max(created_at)) FROM {{this}})
{% endif %}
--- Look at the latest date already loaded in the table and move back 3 days.