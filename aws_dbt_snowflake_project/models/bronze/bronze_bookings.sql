{{
  config(
    materialized = 'incremental',
    )
}}


select * from {{ source('PUBLIC', 'bookings') }}
{% if is_incremental() %}
    where CREATED_AT > (select  COALESCE(MAX(CREATED_AT), '1900-01-01') from {{ this }})
{% endif %}