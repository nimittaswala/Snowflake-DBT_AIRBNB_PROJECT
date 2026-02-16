{{
  config(
    materialized = 'table',
    unique_key = 'LISTING_ID'
    )
}}
select
    LISTING_ID,
    HOST_ID,
    PROPERTY_TYPE,
    ROOM_TYPE,
    CITY,
    COUNTRY,
    ACCOMMODATES,
    BEDROOMS,
    BATHROOMS,
    PRICE_PER_NIGHT,

    {{ tag('PRICE_PER_NIGHT') }} as PRICE_PER_NIGHT_TAG,

    CREATED_AT

from 
    {{ ref('bronze_listings') }}
