{% snapshot customers_snapshot %}
{{
  config(
    target_schema = 'DEV',
    unique_key ='customer_id',
    strategy = 'timestamp',
    updated_at = 'updated_at',
    invalidate_hard_deletes = true
    )
}}

SELECT * FROM {{ref('stg_customers')}}

{% endsnapshot %}