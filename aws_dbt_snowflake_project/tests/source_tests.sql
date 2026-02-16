{{config(
    severity = 'warn'
)}}

select 
    1
from
    {{ source('PUBLIC', 'bookings') }}

where
    BOOKING_AMOUNT < 200
