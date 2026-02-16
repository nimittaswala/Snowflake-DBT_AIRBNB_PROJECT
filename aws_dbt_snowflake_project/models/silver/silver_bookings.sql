
{{
  config(
    materialized = 'incremental',
    unique_key = 'BOOKING_ID'
  )
}}

select  BOOKING_ID,
        LISTING_ID,
        BOOKING_DATE,
        {{ multiply('NIGHTs_BOOKED', 'BOOKING_AMOUNT', 2) }}  as TOTAL_AMOUNT,
        SERVICE_FEE,
        CLEANING_FEE,
        BOOKING_STATUS,
        CREATED_AT

from
        {{ ref('bronze_bookings') }}