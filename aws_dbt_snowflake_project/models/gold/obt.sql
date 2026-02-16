{% set configs = [
    {
        "table": "AIRBNB.SILVER.SILVER_BOOKINGS",
        "COLUMNS" : "silver_bookings.*",
        "alias": "silver_bookings"
    },
    {
        "table": "AIRBNB.SILVER.SILVER_LISTINGS",
        "COLUMNS" : "silver_listings.PROPERTY_TYPE, silver_listings.ROOM_TYPE, silver_listings.CITY, silver_listings.COUNTRY, silver_listings.ACCOMMODATES, silver_listings.BEDROOMS, silver_listings.BATHROOMS, silver_listings.PRICE_PER_NIGHT, silver_listings.CREATED_AT as LISTING_CREATED_AT",
        "alias": "silver_listings",
        "join_condition": "silver_bookings.LISTING_ID = silver_listings.LISTING_ID"
    }  , 
    {
        "table": "AIRBNB.SILVER.SILVER_HOSTS",
        "COLUMNS" : "silver_hosts.HOST_ID,silver_hosts.HOST_NAME, silver_hosts.HOST_SINCE, silver_hosts.IS_SUPERHOST, silver_hosts.RESPONSE_RATE, silver_hosts.RESPONSE_RATE_QUALITY, silver_hosts.CREATED_AT as HOST_CREATED_AT",
        "alias": "silver_hosts",
        "join_condition": "silver_listings.HOST_ID = silver_hosts.HOST_ID"
    }
    
]%}

select 
    {% for item in configs %}
        {{ item.COLUMNS }}{% if not loop.last %}, {% endif %}
    {% endfor %}
from
    {% for item in configs %}
    {% if loop.first%}
        {{ item['table'] }} as {{ item['alias'] }}
    {% else %}
        left join {{ item['table'] }} as {{ item['alias'] }} on {{ item['join_condition'] }}
    {% endif %}
    {% endfor%}